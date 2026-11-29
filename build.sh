#!/bin/bash

# Configuration
APP_NAME="DigitalVotingSystem"
SRC_DIR="src/main/java"
WEB_DIR="src/main/webapp"
BUILD_DIR="build"
CLASSES_DIR="$BUILD_DIR/WEB-INF/classes"
LIB_DIR="$WEB_DIR/WEB-INF/lib"
WAR_FILE="$APP_NAME.war"

# Clean build directory
rm -rf $BUILD_DIR $WAR_FILE
mkdir -p $CLASSES_DIR

# Copy Web Content
cp -r $WEB_DIR/* $BUILD_DIR/

# Compile Java Classes
echo "Compiling Java sources..."
# Note: We assume the Servlet API and MySQL Driver are in WEB-INF/lib or provided by Tomcat
# For compilation, we need the servlet-api.jar. 
# Since we don't know where it is, we might fail here if not provided.
# I will try to compile with a classpath that includes the lib dir.

# Find all java files
find $SRC_DIR -name "*.java" > sources.txt

if [ -s sources.txt ]; then
    javac -d $CLASSES_DIR -cp "$LIB_DIR/*" @sources.txt
    if [ $? -eq 0 ]; then
        echo "Compilation successful."
    else
        echo "Compilation failed. Make sure you have 'servlet-api.jar' (or 'tomcat-api.jar') in $LIB_DIR or your CLASSPATH."
        rm sources.txt
        exit 1
    fi
    rm sources.txt
else
    echo "No Java sources found."
fi

# Create WAR file
echo "Creating WAR file..."
cd $BUILD_DIR
jar -cvf ../$WAR_FILE *
cd ..

echo "Build complete: $WAR_FILE"
echo "Deploy this WAR file to your Tomcat 'webapps' directory."
