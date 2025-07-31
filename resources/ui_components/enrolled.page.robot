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

Verify Course Details On Enrolled Page
    [Documentation]    Verify the course details displayed on the enrolled page
    [Arguments]    ${course}
    Wait For Enrolled Page To Load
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