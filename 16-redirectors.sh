#!/bin/bash

LOGS_FOLDER="/var/log/shell-script"
SCRIPT_NAME=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%)
mkdir -p $LOGS_FOLDER
LOG_FILE="$LOGS_FOLDER/$SCRIPT_NAME-$TIMESTAMP.log"


USERID=$(id -u)
R="\e[31m"
G="\e[32m"
N="\e[0m"
Y="\e[33m"

CHECK_ROOT(){
    if [ $USERID -ne 0 ]
    then
        echo -e "$R Please run this script with root priveleges $N" &>>$LOG_FILE
        exit1
    fi
}

VALIDATE(){
    if [ $1 -ne 0 ]
    then
        echo -e "$2 is... $R FAILED $N" &>>$LOG_FILE
        exit1
    else
        echo -e "$2 is... $G Success $N" &>>$LOG_FILE
    fi
}

#  USAGE(){
#     echo -e "$R USAGE:: $N sudo sh 16-redirectors.sh package1, package2..." 
#     exit 1

#  }

#  if [ $# -eq 0 ]
#  then
#     USAGE
# fi

# echo "Script started executing at: " $(date)" &>>$LOG_FILE
 CHECK_ROOT

# for package in $@
# do
#    dnf list installed $package &>>$LOG_FILE
#    if [ $? -ne 0 ]
#    then
#         echo "$package is not installed.. going to install"  &>>$LOG_FILE
#         dnf install $package -y &>>$LOG_FILE
#         VALIDATE $? "Installing $package"
#    else
#         echo -e "$Y package is already installed... nothing to do $N" &>>$LOG_FILE
#    fi
# done