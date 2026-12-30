# docker-aut
[![LICENSE](https://img.shields.io/badge/license-Apache-blue.svg?style=flat-square)](./LICENSE)
[![Contribution Guidelines](http://img.shields.io/badge/CONTRIBUTING-Guidelines-blue.svg)](./CONTRIBUTING.md)

## Attention

The `main` branch aligns with the `main` branch of [The Archives Unleashed Toolkit](https://github.com/archivesunleashed/aut). It can be unstable at times. Stable [branches](https://github.com/archivesunleashed/docker-aut/branches) are available for each [AUT release](https://github.com/archivesunleashed/aut/releases).

## Introduction

This is the Docker image for [Archives Unleashed Toolkit](https://github.com/archivesunleashed/aut). [AUT](https://github.com/archivesunleashed/aut) documentation can be found [here](https://aut.docs.archivesunleashed.org/docs/home). If you need a hand installing Docker, check out our [Docker Install Instructions](https://github.com/archivesunleashed/docker-aut/wiki/Docker-Install-Instructions), and if you want a quick tutorial, check out our [Toolkit Lesson](https://aut.docs.archivesunleashed.org/docs/toolkit-walkthrough).

The Archives Unleashed Toolkit is part of the broader [Archives Unleashed Project](http://archivesunleashed.org/).

## Requirements

Install the following dependencies:

1. [Docker](https://www.docker.com/get-docker)

## Use

### Build and Run

You can build and run this Docker image locally with the following steps:

1. `git clone https://github.com/archivesunleashed/docker-aut.git`
2. `cd docker-aut`
3. `docker build -t aut .`
4. `docker run --rm -it aut`

### Overrides

You can add any Spark flags to the build if you need too.

```
docker run --rm -it aut /spark/bin/spark-shell --jars /aut/target/aut-2.0.1-SNAPSHOT-fatjar.jar --conf spark.network.timeout=100000000 --conf spark.executor.heartbeatInterval=6000s
```

To read from or write to S3 with `s3a://` paths, add Hadoop's S3A connector (see [Reading and Writing Data in S3](https://aut.docs.archivesunleashed.org/docs/aut-at-scale#reading-and-writing-data-in-s3)):

```
docker run --rm -it aut /spark/bin/spark-shell --jars /aut/target/aut-2.0.1-SNAPSHOT-fatjar.jar --packages org.apache.hadoop:hadoop-aws:3.3.4
```

Once the build finishes, you should see:

```bash
26/12/30 06:29:48 WARN NativeCodeLoader: Unable to load native-hadoop library for your platform... using builtin-java classes where applicable
Setting default log level to "WARN".
To adjust logging level use sc.setLogLevel(newLevel). For SparkR, use setLogLevel(newLevel).
Spark context Web UI available at http://6c027055787e:4040
Spark context available as 'sc' (master = local[*], app id = local-1798612190934).
Spark session available as 'spark'.
Welcome to
      ____              __
     / __/__  ___ _____/ /__
    _\ \/ _ \/ _ `/ __/  '_/
   /___/ .__/\_,_/_/ /_/\_\   version 3.5.9
      /_/
         
Using Scala version 2.12.18 (OpenJDK 64-Bit Server VM, Java 11.0.33.1)
Type in expressions to have them evaluated.
Type :help for more information.

scala> 
```

### PySpark

It is also possible to start an interactive PySpark console. This requires specifying Python bindings and the `aut` package, both of which are included in the Docker image under `/aut/target`.

To lauch an interactive PySpark console:

```
docker run --rm -it aut /spark/bin/pyspark --py-files /aut/target/aut.zip --jars /aut/target/aut-2.0.1-SNAPSHOT-fatjar.jar
```

Once the build finishes you should see:

```bash
Python 3.14.4 (main, Aug 20 2026, 10:41:58) [GCC 15.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
26/12/30 06:30:49 WARN NativeCodeLoader: Unable to load native-hadoop library for your platform... using builtin-java classes where applicable
Setting default log level to "WARN".
To adjust logging level use sc.setLogLevel(newLevel). For SparkR, use setLogLevel(newLevel).
Welcome to
      ____              __
     / __/__  ___ _____/ /__
    _\ \/ _ \/ _ `/ __/  '_/
   /__ / .__/\_,_/_/ /_/\_\   version 3.5.9
      /_/

Using Python version 3.14.4 (main, Aug 20 2026 10:41:58)
Spark context Web UI available at http://1d2120675ee3:4040
Spark context available as 'sc' (master = local[*], app id = local-1798612250510).
SparkSession available as 'spark'.
>>> 
```

## Example


### Spark Shell (Scala)

When the image is running, you will be brought to the Spark Shell interface. Try running the following command.

Type

```
:paste
```

And then paste the following script in:

```scala
import io.archivesunleashed._

RecordLoader.loadArchives("/aut-resources/Sample-Data/*.gz", sc).webgraph().show(10)
```

Press Ctrl+D in order to execute the script. You should then see the following:

```
+--------------+--------------------+--------------------+--------------------+
|    crawl_date|                 src|                dest|              anchor|
+--------------+--------------------+--------------------+--------------------+
|20091218231727|http://www.equalv...|http://www.equalv...|         Equal Voice|
|20091218231727|http://www.equalv...|http://www.equalv...|                HOME|
|20091218231727|http://www.equalv...|http://www.equalv...|             ENGLISH|
|20091218231727|http://www.equalv...|http://www.equalv...|              FRENCH|
|20091218231727|http://www.equalv...|http://www.equalv...|                    |
|20091218231727|http://www.equalv...|http://www.equalv...|       RSS SUBSCRIBE|
|20091218231727|http://www.equalv...|http://www.equalv...|            About Us|
|20091218231727|http://www.equalv...|http://www.equalv...|             Mission|
|20091218231727|http://www.equalv...|http://www.equalv...|      Advisory Board|
|20091218231727|http://www.equalv...|http://www.equalv...|Board of Director...|
+--------------+--------------------+--------------------+--------------------+
only showing top 10 rows
```

In this case, things are working! Try substituting your own data (mounted using the command above).

To quit Spark Shell, you can exit using <kbd>CTRL</kbd>+<kbd>c</kbd>.

### PySpark

When the images is running, you will be brought to the PySpark interface. Try running the following commands:

```python
from aut import *
WebArchive(sc, sqlContext, "/aut-resources/Sample-Data/*.gz").webgraph().show(10)
```

You should then see the following:

```
+--------------+--------------------+--------------------+--------------------+
|    crawl_date|                 src|                dest|              anchor|
+--------------+--------------------+--------------------+--------------------+
|20091218231727|http://www.equalv...|http://www.equalv...|         Equal Voice|
|20091218231727|http://www.equalv...|http://www.equalv...|                HOME|
|20091218231727|http://www.equalv...|http://www.equalv...|             ENGLISH|
|20091218231727|http://www.equalv...|http://www.equalv...|              FRENCH|
|20091218231727|http://www.equalv...|http://www.equalv...|                    |
|20091218231727|http://www.equalv...|http://www.equalv...|       RSS SUBSCRIBE|
|20091218231727|http://www.equalv...|http://www.equalv...|            About Us|
|20091218231727|http://www.equalv...|http://www.equalv...|             Mission|
|20091218231727|http://www.equalv...|http://www.equalv...|      Advisory Board|
|20091218231727|http://www.equalv...|http://www.equalv...|Board of Director...|
+--------------+--------------------+--------------------+--------------------+
only showing top 10 rows
```

In this case, things are working! Try substituting your own data (mounted using the command above).

To quit the PySpark console, you can exit using <kbd>CTRL</kbd>+<kbd>c</kbd>.

## Resources

This build also includes the [aut resources](https://github.com/archivesunleashed/aut-resources) repository, which contains NER libraries as well as sample data from the University of Toronto (located in `/aut-resources`).

The ARC and WARC file are drawn from the [Canadian Political Parties & Political Interest Groups Archive-It Collection](https://archive-it.org/collections/227), collected by the University of Toronto. We are grateful that they've provided this material to us.

If you use their material, please cite it along the following lines:

- University of Toronto Libraries, Canadian Political Parties and Interest Groups, Archive-It Collection 227, Canadian Action Party, http://wayback.archive-it.org/227/20051.2.191340/http://canadianactionparty.ca/Default2.asp

You can find more information about this collection at [WebArchives.ca](http://webarchives.ca/about).

## Acknowlegements

This work is primarily supported by the [Andrew W. Mellon Foundation](https://uwaterloo.ca/arts/news/multidisciplinary-project-will-help-historians-unlock). Additional funding for the Toolkit has come from the U.S. National Science Foundation, Columbia University Library's Mellon-funded Web Archiving Incentive Award, the Natural Sciences and Engineering Research Council of Canada, the Social Sciences and Humanities Research Council of Canada, and the Ontario Ministry of Research and Innovation's Early Researcher Award program. Any opinions, findings, and conclusions or recommendations expressed are those of the researchers and do not necessarily reflect the views of the sponsors.
