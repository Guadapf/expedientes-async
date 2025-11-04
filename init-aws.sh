#!/bin/bash

echo "Inicializando recursos de AWS en LocalStack"

awslocal sqs create-queue --queue-name liquidaciones-solicitadas
awslocal sqs create-queue --queue-name liquidaciones-procesadas

awslocal s3 mb s3://liquidaciones

echo "Recursos creados:"
echo " - Cola SQS: liquidaciones-solicitadas"
echo " - Cola SQS: liquidaciones-procesadas"
echo " - Bucket S3: liquidaciones"
