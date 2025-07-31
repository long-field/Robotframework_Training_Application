*** Settings ***
Resource    ../resources/config/config.robot
Resource    ../resources/ui_components/training_application_resources.robot

*** Test Cases ***
Training Application E2E Scenario
    [Documentation]    Trainin app E2E scenario
    [Tags]    E2E
    Open Training Application In New Browser
    Training_Application login
    Click Create Course Button
    ${course}=    Generate And Add Random Course in UI
    Verify Course Details On Summary Page  ${course}
    Click Edit Button
    Click Add Course Button
    Verify Course Details On Summary Page  ${course}
    Click Approve Button
    Verify Course Details On Overview   ${course}
    Click Course Enroll Button    ${course.course_name}
    Click Enrolled Button
    Verify Course Details On Enrolled Page    ${course}
    Click Unenroll Button
    Verify No Courses Message On Enrolled Page

