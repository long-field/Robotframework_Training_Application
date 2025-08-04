*** Settings ***
Library    Browser
Library    String
Library    DateTime


*** Variables ***
${COURSE_DATA_CONTAINER}    css=.course-data
${COURSE_NAME}              css=#course-name
${COURSE_DESCRIPTION}       css=#course-description
${COURSE_LOCATION}          css=#course-location p
${COURSE_TEACHER}           css=#course-teacher p
${COURSE_DATE}              css=#course-date p
${COURSE_TIME}              css=#course-time p
${COURSE_TYPE}              css=#course-type p
${COURSE_PHONE}             css=#course-phone p
${COURSE_EMAIL}             css=#course-email p
${ENROLL_BUTTON}            css=.course-bottom button.button-primary
${LEFT_COLUMN}              css=.left-column
${SUMMARY_HEADING}          css=#summary-heading
${SUMMARY_TEXT}             css=#summary-text
${APPROVE_BUTTON}           css=#button-approve
${EDIT_BUTTON}              css=#button-edit
${DISCARD_BUTTON}           css=#button-discard

*** Keywords ***
Wait For Summary Page To Load
    [Documentation]    Wait for the course summary page to fully load
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Wait For Elements State    ${COURSE_DATA_CONTAINER}    visible    timeout=20s
    Wait For Elements State    ${LEFT_COLUMN}    visible    timeout=20s
    Log To Console    Summary page loaded

Verify Summary Page Content
    [Documentation]    Verify the heading and text on the summary page
    Wait For Summary Page To Load
    Wait For Elements State    ${SUMMARY_HEADING}    visible    timeout=10s
    Get Text    ${SUMMARY_HEADING}    ==    Review course
    Get Text    ${SUMMARY_TEXT}    contains    Please confirm everything is correct.
    Log To Console    Summary page heading and text verified

Verify Course Details On Summary Page
    [Documentation]    Verify the course details displayed on the summary page
    [Arguments]    ${course}
    Wait For Summary Page To Load
    ${expected_time}=    Set Variable    ${course.course_start} - ${course.course_end}
    ${expected_date}=    Convert Date    ${course.course_date}    result_format=%d-%m-%Y
    Wait For Elements State    ${COURSE_NAME}    visible    timeout=10s
    Get Text    ${COURSE_NAME}    ==    ${course.course_name}
    Get Text    ${COURSE_DESCRIPTION}    ==    ${course.course_description}
    Get Text    ${COURSE_LOCATION}    ==    ${course.course_location}
    Get Text    ${COURSE_TEACHER}    ==    ${course.course_given_by}
    Get Text    ${COURSE_DATE}    ==    ${expected_date}
    Get Text    ${COURSE_TIME}    ==    ${expected_time}
    Get Text    ${COURSE_TYPE}    ==    ${course.course_type}
    Get Text    ${COURSE_EMAIL}    ==    ${course.course_email}
    Log To Console    Course details verified

Click Approve Button
    [Documentation]    Click the Approve button and wait for page load
    Wait For Summary Page To Load
    Wait For Elements State    ${APPROVE_BUTTON}    visible    timeout=10s
    Click    ${APPROVE_BUTTON}
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Log To Console    Approve button clicked, page load complete

Click Edit Button
    [Documentation]    Click the Edit button and wait for the create course page to load
    Wait For Summary Page To Load
    Wait For Elements State    ${EDIT_BUTTON}    visible    timeout=10s
    Click    ${EDIT_BUTTON}
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Wait For Elements State    css=#create-course-form-card    visible    timeout=20s
    Log To Console    Edit button clicked, create course page loaded

Click Discard Button
    [Documentation]    Click the Discard button and wait for page load
    Wait For Summary Page To Load
    Wait For Elements State    ${DISCARD_BUTTON}    visible    timeout=10s
    Click    ${DISCARD_BUTTON}
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Log To Console    Discard button clicked, page load complete

Verify Aprove Course On Summary Page
    [Documentation]    Verify and Add the course on the summary page
    [Arguments]    ${course}
    Verify Course Details On Summary Page    ${course}
    Click Approve Button
