*** Settings ***
Library     Browser
Library     OperatingSystem
Library     Process
Library     Collections
Library     String

*** Variables ***
${TRAINING_APPLICATION_URL}     http://training-frontend-angular.s3-website-eu-west-1.amazonaws.com/

*** Keywords ***
Open Training Application In New Browser
    [Arguments]    ${headless}=False    ${devtools}=False    ${slowMo}=0    ${maximize}=True
    Log To Console    🛠️ Setting up browser with headless=${headless}, devtools=${devtools}, slowMo=${slowMo}, maximize=${maximize} 🛠️
    New Browser    browser=chromium    headless=${headless}    devtools=${devtools}    slowMo=${slowMo}    args=["--start-maximized"]
    New Context    viewport=${None}
    New Page       ${TRAINING_APPLICATION_URL}
    Wait For Load State    domcontentloaded    timeout=30s
    Log To Console    🚀 Browser launched at ${TRAINING_APPLICATION_URL}!  🚀
    ${page_state}=    Get Page State
    Log To Console    🧪 Page state: ${page_state} 🧪

Get Page State
    ${url}=    Get Url
    ${title}=    Get Title
    [Return]    ${{{"url": "${url}", "title": "${title}"}}}