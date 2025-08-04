*** Settings ***
Library    Browser
Library    String
Library    DateTime

*** Variables ***
${UNENROLL_BUTTON}          css=.course-bottom button.button-danger
${NO_COURSES_MESSAGE}       css=#no-courses-message
${NO_COURSES_HEADING}       css=#no-courses-message h3
${NO_COURSES_TEXT}          css=#no-courses-message p

*** Keywords ***
Wait For Enrolled Page To Load
    [Documentation]    Wait for the enrolled course page to fully load
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Log To Console    Enrolled page loaded

Click Unenroll Button
    [Documentation]    Click the Unenroll button and wait for page load
    Wait For Enrolled Page To Load
    Wait For Elements State    ${UNENROLL_BUTTON}    visible    timeout=10s
    Click    ${UNENROLL_BUTTON}
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Log To Console    Unenroll button clicked, page load complete

Verify No Courses Message On Enrolled Page
    [Documentation]    Verify the no courses message displayed after unenrolling
    Wait For Enrolled Page To Load
    Wait For Elements State    ${NO_COURSES_MESSAGE}    visible    timeout=10s
    Get Text    ${NO_COURSES_HEADING}    ==    Not enrolled in any courses yet
    Get Text    ${NO_COURSES_TEXT}    ==    Have a look at 'Enroll' to find a course that suits you
    Log To Console    No courses message verified