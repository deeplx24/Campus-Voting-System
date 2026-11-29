#!/bin/bash
set -e # Exit on error

TOMCAT_VERSION="10.1.50"
TOMCAT_URL="https://dlcdn.apache.org/tomcat/tomcat-10/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz"
# archive.apache.org is safer for specific versions.

MYSQL_JAR_URL="https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.0.33/mysql-connector-j-8.0.33.jar"

# Directories
PROJECT_DIR=$(pwd)
SERVER_DIR="$PROJECT_DIR/server"
TOMCAT_DIR="$SERVER_DIR/tomcat"
LIB_DIR="$PROJECT_DIR/src/main/webapp/WEB-INF/lib"
BUILD_DIR="$PROJECT_DIR/build"
WAR_FILE="DigitalVotingSystem.war"

echo "=== Antigravity Setup & Run (Tomcat 10) ==="

# 1. Setup Directories
# Only clean if specific force flag is set or directory is corrupted (manual check)
if [ -d "$TOMCAT_DIR" ]; then
    echo "Tomcat found. Skipping download/reinstall."
else
    echo "Tomcat not found. Installing..."
    mkdir -p $SERVER_DIR
    mkdir -p $LIB_DIR
fi

# 2. Download Tomcat
if [ ! -d "$TOMCAT_DIR" ]; then
    echo "Downloading Apache Tomcat ${TOMCAT_VERSION}..."
    cd $SERVER_DIR
    curl -L -o tomcat.tar.gz $TOMCAT_URL
    
    # Check if download was successful (not 404)
    if [ ! -s tomcat.tar.gz ] || grep -q "<title>404 Not Found</title>" tomcat.tar.gz; then
        echo "Failed to download Tomcat. URL: $TOMCAT_URL"
        cat tomcat.tar.gz
        exit 1
    fi

    tar -xzf tomcat.tar.gz
    mv apache-tomcat-* tomcat
    rm tomcat.tar.gz
    cd $PROJECT_DIR
    echo "Tomcat installed."
else
    echo "Tomcat already installed."
fi

# 3. Download MySQL Connector
if [ ! -f "$LIB_DIR/mysql-connector-j.jar" ]; then
    echo "Downloading MySQL Connector..."
    curl -L -o "$LIB_DIR/mysql-connector-j.jar" $MYSQL_JAR_URL
    echo "MySQL Connector downloaded."
else
    echo "MySQL Connector already present."
fi

# 4. Copy Servlet API
echo "Copying Servlet API..."
# Tomcat 10 structure: lib/servlet-api.jar (it is actually named servlet-api.jar in Tomcat 10 too, but contains jakarta packages)
if [ -f "$TOMCAT_DIR/lib/servlet-api.jar" ]; then
    cp "$TOMCAT_DIR/lib/servlet-api.jar" "$LIB_DIR/"
    echo "Copied servlet-api.jar"
else
    echo "Error: servlet-api.jar not found in $TOMCAT_DIR/lib"
    ls "$TOMCAT_DIR/lib"
    exit 1
fi

# 5. Build
echo "Building Project..."
rm -rf $BUILD_DIR
mkdir -p "$BUILD_DIR/WEB-INF/classes"
cp -r "$PROJECT_DIR/src/main/webapp/"* "$BUILD_DIR/"

# Compile
echo "Compiling..."
find "$PROJECT_DIR/src/main/java" -name "*.java" > sources.txt
javac -d "$BUILD_DIR/WEB-INF/classes" -cp "$LIB_DIR/*" @sources.txt
rm sources.txt

# Package
cd $BUILD_DIR
jar -cf "../$WAR_FILE" *
cd $PROJECT_DIR
echo "Build Successful: $WAR_FILE"

# 6. Deploy
echo "Deploying to Tomcat..."
rm -rf "$TOMCAT_DIR/webapps/DigitalVotingSystem*"
cp "$WAR_FILE" "$TOMCAT_DIR/webapps/DigitalVotingSystem.war"

# 7. Start
echo "Starting Tomcat..."
echo "Access the app at: http://localhost:8080/DigitalVotingSystem"
chmod +x "$TOMCAT_DIR/bin/catalina.sh"
"$TOMCAT_DIR/bin/catalina.sh" run
