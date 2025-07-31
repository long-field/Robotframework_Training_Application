*** Settings ***
Library    Browser
Library    String
Library    DateTime

*** Variables ***
${CARD_COMPONENT_CONTAINER}         css=#card-component-container
${NO_COURSES_MESSAGE}               css=#no-courses-message
${NO_COURSES_TITLE}                 css=#no-courses-title
${NO_COURSES_SUBTITLE}              css=#no-courses-subtitle
${COURSE_DATA_CONTAINER}            css=.course-data
${COURSE_NAME}                      css=#course-name
${COURSE_DESCRIPTION}               css=#course-description
${COURSE_LOCATION}                  css=#course-location p
${COURSE_TEACHER}                   css=#course-teacher p
${COURSE_DATE}                      css=#course-date p
${COURSE_TIME}                      css=#course-time p
${COURSE_TYPE}                      css=#course-type p
${COURSE_PHONE}                     css=#course-phone p
${COURSE_EMAIL}                     css=#course-email p
${COURSE_ENROLL_BUTTON}             css=[id$="-course-button"]

*** Keywords ***
Wait For Overview Page To Load
    [Documentation]    Wait for the overview page to load
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s

Verify Course Details On Overview
    [Documentation]    Verify the course details displayed on the overview page
    [Arguments]    ${course}
    Wait For Overview Page To Load
    Wait For Elements State    ${COURSE_DATA_CONTAINER}    visible    timeout=10s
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
    Log To Console    Course details verified on overview page

Click Course Enroll Button
    [Documentation]    Click the Enroll button for a specific course and confirm it changes to Already Enrolled
    [Arguments]    ${course_name}
    Wait For Overview Page To Load
    ${lowercase_course_name}=    Convert To Lower Case    ${course_name}
    ${enroll_button}=    Set Variable    css=[id="${lowercase_course_name}-course-button"]
    Wait For Elements State    ${enroll_button}    visible    timeout=10s
    Get Text    ${enroll_button}    ==    Enroll
    Click    ${enroll_button}
    Wait For Load State    networkidle    timeout=30s
    Wait For Function    document.readyState === 'complete'    timeout=20s
    Wait For Elements State    ${enroll_button}    disabled    timeout=10s
    Get Text    ${enroll_button}    ==    Already Enrolled
    Log To Console    Course Enroll button clicked and confirmed for ${course_name}