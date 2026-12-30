# OpenJDK 11 and Maven (Ubuntu based)
FROM maven:3-eclipse-temurin-11

# Metadata
LABEL maintainer="Nick Ruest <ruestn@gmail.com>"
LABEL description="Docker image for the Archives Unleashed Toolkit."
LABEL website="http://archivesunleashed.org/"

## Build variables
#######################
# aut 2.x needs Apache Spark 3.5.x, built for Hadoop 3.
ARG SPARK_VERSION=3.5.9

# git and wget for the downloads below, python3 for PySpark.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git wget python3 \
    && rm -rf /var/lib/apt/lists/*

# Sample resources
RUN git clone https://github.com/archivesunleashed/aut-resources.git

# Archives Unleashed Toolkit
RUN git clone https://github.com/archivesunleashed/aut.git /aut \
    && cd /aut \
    && export JAVA_OPTS=-Xmx512m \
    && mvn clean install

# Spark shell
RUN mkdir /spark \
    && cd /tmp \
    && wget -q "https://archive.apache.org/dist/spark/spark-$SPARK_VERSION/spark-$SPARK_VERSION-bin-hadoop3.tgz" \
    && tar -xf "/tmp/spark-$SPARK_VERSION-bin-hadoop3.tgz" -C /spark --strip-components=1 \
    && rm "/tmp/spark-$SPARK_VERSION-bin-hadoop3.tgz"

ENV PYSPARK_PYTHON=python3

CMD /spark/bin/spark-shell --jars /aut/target/aut-2.0.1-SNAPSHOT-fatjar.jar
