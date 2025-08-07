*** Settings ***
Library     Browser
Library     OperatingSystem
Library     Process
Library     Collections
Library     String
Library     DateTime
Library     ../data/builders/CourseBuilder.py
Resource    ../ui_components/login.page.robot
Resource    ../ui_components/overview.page.robot
Resource    ../ui_components/create-course.page.robot
Resource    ../ui_components/summary.page.robot
Resource    ../ui_components/enrolled.page.robot
Resource    ../ui_components/navbar.page.robot
Resource    ../data/data_keywords.robot

*** Variables ***
${TRAINING_APPLICATION_URL}     http://training-frontend-angular.s3-website-eu-west-1.amazonaws.com/

*** Keywords ***
Open Training Application In New Browser
    [Arguments]    ${headless}=False    ${devtools}=False    ${slowMo}=0    ${maximize}=True
    Log To Console    🛠️ Setting up browser with headless=${headless}, devtools=${devtools}, slowMo=${slowMo}, maximize=${maximize} 🛠️
    New Browser    browser=chromium    headless=${headless}    devtools=${devtools}    slowMo=${slowMo}    args=["--start-maximized"]  timeout=30s
    Set Browser Timeout  timeout=40s
    New Context    viewport=${None}
    New Page       ${TRAINING_APPLICATION_URL}
    Wait For Load State    domcontentloaded    timeout=30s
    Log To Console    🚀 Browser launched at ${TRAINING_APPLICATION_URL}!  🚀
    ${page_state}=    Get Page State
    Log To Console    🧪 Page state: ${page_state} 🧪

Get Page State
    ${url}=    Get Url
    ${title}=    Get Title
    RETURN    ${{{"url": "${url}", "title": "${title}"}}}