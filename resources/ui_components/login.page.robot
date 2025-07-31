*** Settings ***
Library    String
Library    Browser
Resource   ../data/login_data.robot

*** Variables ***
${LOGIN_CARD}               css=.login-card
${LOGIN_USERNAME_FIELD}     css=#input-username
${LOGIN_PASSWORD_FIELD}     css=#input-password
${LOGIN_CONFIRM_BUTTON}     css=#button-login

*** Keywords ***
Training_Application login
    [Documentation]    Perform login on the training site, [Argument]{username} {password}
    [Arguments]  ${username}=${TESTUSER.username}  ${password}=${TESTUSER.password}
    Set Log Level    NONE
    Wait For Load State    networkidle    timeout=20s
    Wait For Function    document.readyState === 'complete'    timeout=15s
    Wait For Elements State    ${LOGIN_CARD}    visible    timeout=15s
    Fill Text    ${LOGIN_USERNAME_FIELD}    ${username}
    Fill Text    ${LOGIN_PASSWORD_FIELD}    ${password}
    Set Log Level    INFO
    Click    ${LOGIN_CONFIRM_BUTTON}