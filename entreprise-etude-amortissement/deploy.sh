#!/bin/bash

APP_NAME="immobilisation"

SRC_DIR="src/main"
WEB_DIR="src/main/webapp"
BUILD_DIR="build"
LIB_DIR="lib"

TOMCAT_WEBAPPS="/opt/tomcat/webapps"

SERVLET_API_JAR="$LIB_DIR/servlet-api.jar"
POSTGRES_JAR="$LIB_DIR/postgresql-42.7.3.jar"
GSON_JAR="$LIB_DIR/gson-2.11.0.jar"

rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR/WEB-INF/classes
mkdir -p $BUILD_DIR/WEB-INF/lib

find $SRC_DIR -name "*.java" > sources.txt

javac -cp "$SERVLET_API_JAR:$POSTGRES_JAR:$GSON_JAR" \
-d "$BUILD_DIR/WEB-INF/classes" \
@sources.txt

if [ $? -ne 0 ]; then
    echo "Erreur de compilation"
    exit 1
fi

rm sources.txt

cp -r "$WEB_DIR/"* $BUILD_DIR/

cp "$POSTGRES_JAR" $BUILD_DIR/WEB-INF/lib/
cp "$GSON_JAR" $BUILD_DIR/WEB-INF/lib/

cd $BUILD_DIR || exit
jar -cvf $APP_NAME.war *
cd ..

cp -f $BUILD_DIR/$APP_NAME.war $TOMCAT_WEBAPPS/

echo ""
echo "Déploiement terminé."
echo "Redémarre Tomcat si nécessaire."