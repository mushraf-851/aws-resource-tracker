#!/bin/bash

#############################
# Author:Mushuraf
# Date:30-06-2026
# version: v1
# This script will report the AWS resource usage
# ###############################################
set -x
#Tracks the:
#AWS S3
#AWS EC2
#AWS LAMBDA
#AWS IAM USERS

# list s3 bucket
echo "Print list of s3 Bucket"
aws s3 ls

#list EC2 instance
echo "print list of EC2 instances"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'

#list lambda
echo "print list of lambda"
aws lambda list-functions

#list IAM user
echo "print list of Iam user"
aws iam list-users


