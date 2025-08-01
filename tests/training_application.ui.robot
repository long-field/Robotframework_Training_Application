*** Settings ***
Resource    ../resources/config/config.robot
Resource    ../resources/ui_components/training_application_resources.robot
Library     ../resources/data/builders/CourseBuilder.py
Library     Collections

*** Keywords ***


Add Multiple Courses
    [Arguments]    ${count}=8   ${type}= "faker"
    [Documentation]    Creates and approves multiple courses
    @{courses}=    Create List
    FOR    ${index}    IN RANGE    ${count}
        ${course}=    Create Course with ${type}
        Append To List    ${courses}    ${course}
    END
    [Return]    ${courses}

*** Test Cases ***
tet
    ${courses}  Add Multiple Courses    5   faker
    Log To Console  Get Length    ${courses}

Add Multiple Courses

    [Documentation]    Creates amultiple courses
    ${type}  S
    @{courses}=    Create List
    FOR    ${index}    IN RANGE    5
        ${course}=    Create Course with ${type}
        Append To List    ${courses}    ${course}
    END

Training Application E2E
    [Documentation]    E2E scenario Login Create enroll unenroll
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
    Verify Courses Are Displayed On Overview   ${course}
    Click Course Enroll Button    ${course.course_name}
    Click Enrolled Button
    Verify Course Details On Enrolled Page    ${course}
    Click Unenroll Button
    Verify No Courses Message On Enrolled Page

Add 10 Courses
    [Documentation]    Training app E2E scenario
    [Tags]    E2E
    Open Training Application In New Browser
    Training_Application login
    @{courses}=    Create List
    FOR    ${index}    IN RANGE    10
        ${course}=    Create Faker Course
        Append To List    ${courses}    ${course}
    END
    FOR    ${course}    IN    @{courses}
        Click Create Course Button
        Fill Create Course Form    ${course}
        Click Add Course Button
        Verify Course Details On Summary Page    ${course}
        Click Approve Button
    END
    ${list_length}=    Get Length    ${courses}
    ${random_index}=    Evaluate    random.randint(0, ${list_length}-1)
    ${random_course}=    Get From List    ${courses}    ${random_index}
    Click Course Enroll Button    ${random_course.course_name}
    Click Enrolled Button
    Verify Course Details On Enrolled Page    ${random_course}
    Click Unenroll Button
    Verify No Courses Message On Enrolled Page