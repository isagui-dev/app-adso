#!/bin/bash

mkdir -p tempdir/templates
mkdir -p tempdir/static

cp sample_app.py tempdir/
cp -r templates/* tempdir/templates/
cp -r static/* tempdir/static/

cat << DockerfileEOF > tempdir/Dockerfile
FROM python:3.9-slim
RUN pip install flask
COPY ./static /home/myapp/static/
COPY ./templates /home/myapp/templates/
COPY sample_app.py /home/myapp/
EXPOSE 5050
CMD python3 /home/myapp/sample_app.py
DockerfileEOF

cd tempdir
docker build -t sampleapp .
docker rm -f samplerunning 2>/dev/null
docker run -d -p 5050:5050 --name samplerunning sampleapp

docker ps -a
