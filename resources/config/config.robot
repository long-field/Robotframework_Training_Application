*** Settings ***
Library     Browser

*** Variables ***
${TRAINING_APPLICATION_URL}     http://training-frontend-angular.s3-website-eu-west-1.amazonaws.com/

*** Keywords ***
Open Training Application In New Browser
     New Browser     headless=False  devtools=False  #slowMo=1
     New Page       ${TRAINING_APPLICATION_URL}
     Wait For Load State    networkidle    timeout=10s
