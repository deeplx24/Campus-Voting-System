FROM tomcat:10.1-jdk17

# Download MySQL Connector/J
ADD https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.0.33/mysql-connector-j-8.0.33.jar /usr/local/tomcat/lib/

# Copy source and build the WAR inside the container
WORKDIR /app
COPY src ./src
RUN mkdir -p build/WEB-INF/classes \
    && cp -r src/main/webapp/* build/ \
    && rm -f build/WEB-INF/lib/servlet-api.jar \
    && find src/main/java -name "*.java" > sources.txt \
    && javac -d build/WEB-INF/classes -cp "/usr/local/tomcat/lib/*" @sources.txt \
    && jar -cf /usr/local/tomcat/webapps/ROOT.war -C build .

EXPOSE 8080
CMD ["catalina.sh", "run"]
