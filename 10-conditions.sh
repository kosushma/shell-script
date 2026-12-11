#!/bin/bash
NUMBER=$1

if [ $NUMBER -gt 20 ] 
then
    echo "Given Number: $Number is greater than 20"
else
    echo "Given Number: $Number is less than 20"
fi