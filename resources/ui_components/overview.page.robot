*** Settings ***
Library    Browser
Library    String
Library    DateTime
Library    Collections

*** Variables ***
${COURSE_NAME}                      css=#course-name

*** Keywords ***
Verify Courses Are Displayed On Overview
    [Documentation]    Verify all course details displayed on the overview page for a list of courses
    [Arguments]    ${courses}
    ${course_elements}=    Get Elements    ${COURSE_NAME}
    ${course_count}=    Get Length    ${course_elements}
    ${expected_count}=    Get Length    ${courses}
    Should Be Equal As Integers    ${course_count}    ${expected_count}    msg=Number of course elements (${course_count}) does not match expected (${expected_count})
    Log To Console    Found ${course_count} course elements: ${course_elements}
    ${index}=    Set Variable    0
    FOR    ${course}    IN    @{courses}
    ${course_list_item}=    Get Element    css=.list-item[id^="enroll-"] >> nth=${index}
    ${course_id}=    Get Attribute    ${course_list_item}    id
    Should Be Equal As Strings    ${course_id}    enroll-${course.course_name}    msg=Course ID mismatch for course ${index}, expected enroll-${course.course_name}, got ${course_id}
    Log To Console    Course ${course.course_name} verification complete
    ${index}=    Evaluate    ${index} + 1
    END

Click Course Enroll Button
    [Documentation]    Click the Enroll button for a specific course and confirm it changes to Already Enrolled
    [Arguments]    ${course_name}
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