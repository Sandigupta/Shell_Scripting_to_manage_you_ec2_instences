#!/bin/bash

<<COMMENT

Author: Sandeep Gupta 
Date: 15 Aug
Version: V1

Description: This script will report the aws resouce uses

AWS EC2
AWS S3
AWS Lambda
AWS IAM User
COMMENT

# List of s3 buckets
echo "Print the list of s3 Bucket"
/snap/bin/aws s3 ls

# List all the EC2 running instences
echo "Print the list of EC2 instences"
aws ec2 describe-instances 
#/snap/bin/aws ec2 describe-instances | /usr/bin/jq '.Reservations[].Instances[].InstanceId'

# List the lambda function
echo "Print the list of Lambda function"
/snap/bin/aws lambda list-functions

# List the IAM Users
echo "Print the list of IAM Users"
/snap/bin/aws iam list-users

