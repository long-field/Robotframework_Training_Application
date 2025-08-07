*** Settings ***
Resource        ../resources/config/config.robot
Test Setup      Open Training Application In New Browser
Test Teardown   Close Browser
Default Tags    regressie
Metadata        Suite   Training Applicatie: Regressie Testen

*** Test Cases ***
Training Application E2E
    [Documentation]    E2E scenario Login Create enroll
    [Tags]    E2E
    Training_Application login
    ${courses}   Create Courses Test Data
    FOR    ${course}    IN    @{courses}
    Click Create Course Button
    Fill And Add Course on Create Course Page   ${course}
    Verify Aprove Course On Summary Page    ${course}
    END
    Verify Courses Are Displayed On Overview    ${courses}
    ${list_length}=    Get Length    ${courses}
    ${random_index}=    Evaluate    random.randint(0, ${list_length}-1)
    ${random_course}=    Get From List    ${courses}    ${random_index}
    Click Course Enroll Button    ${random_course.course_name}
    Click Enrolled Button
    Click Unenroll Button
    Verify No Courses Message On Enrolled Page

Add 10 Courses
    [Documentation]    Training app E2E scenario
    [Tags]    E2E
    Training_Application login
    ${courses}   Create Courses Test Data   10
    FOR    ${course}    IN    @{courses}
        Click Create Course Button
        Fill Create Course Form    ${course}
        Click Add Course Button
        Verify Course Details On Summary Page    ${course}
        Click Approve Button
    END
    Verify Courses Are Displayed On Overview    ${courses}