*** Settings ***
Resource   ../config/config.robot

*** Variables ***
${NAVBAR}                   css=#navBar
${ENROLL_BUTTON}            css=#enroll-button
${ENROLLED_BUTTON}          css=#enrolled-button
${CREATE_COURSE_BUTTON}     css=#create-course-button

*** Keywords ***
Wait For Navbar to load
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Wait For Elements State    ${NAVBAR}    visible    timeout=20s

Click Enroll Button
    [Documentation]    Click the generic Enroll button on the overview page
    Wait For Navbar to load
    Wait For Elements State    ${ENROLL_BUTTON}    visible    timeout=10s
    Click    ${ENROLL_BUTTON}
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Log To Console    Generic Enroll button clicked

Click Enrolled Button
    [Documentation]    Click the Enrolled button on the overview page
    Wait For Navbar to load
    Wait For Elements State    ${ENROLLED_BUTTON}    visible    timeout=10s
    Click    ${ENROLLED_BUTTON}
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Log To Console    Enrolled button clicked

Click Create Course Button
    [Documentation]    Click the Create Course button on the overview page
    Wait For Navbar to load
    Wait For Elements State    ${CREATE_COURSE_BUTTON}    visible    timeout=10s
    Click    ${CREATE_COURSE_BUTTON}
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Log To Console    Create Course button clicked