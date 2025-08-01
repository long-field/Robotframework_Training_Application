*** Settings ***
Resource    ../resources/config/config.robot
Resource    ../resources/keywords/training_application_keywords.robot
Resource    ../resources/ui_components/training_application_resources.robot
Library     ../resources/data/builders/CourseBuilder.py
Library     Collections
Library     OperatingSystem
Test Setup    Setup Test Environment
Test Teardown    Cleanup Test Environment
Suite Setup    Open Training Application In New Browser  Login To Training Application
Suite Teardown    Close Browser

*** Variables ***
${NUMBER_OF_COURSES}

*** Test Cases ***
Verify Course Creation and Enrollment Workflow
    [Documentation]    Tests the E2E flow of creating, enrolling, and unenrolling from a course
    [Tags]    E2E    CourseCreation    Enrollment
    ${course}=    Create Faker Course
    Create Course    ${course}
    Verify Course Details On Summary Page    ${course}
    Approve Course    ${course}
    Verify Course In Overview    ${course}
    Enroll In Course    ${course.course_name}
    Verify Course On Enrolled Page    ${course}
    Unenroll From Course    ${course.course_name}
    Verify No Courses Message On Enrolled Page

Add Multiple Courses and Enroll in One
    [Documentation]    Creates multiple courses and enrolls in a random one
    [Tags]    E2E    CourseCreation    Enrollment
    ${courses}=    Add Multiple Courses    ${NUMBER_OF_COURSES}
    ${random_course}=    Select Random Course    ${courses}
    Enroll In Course    ${random_course.course_name}
    Verify Course On Enrolled Page    ${random_course}
    Unenroll From Course    ${random_course.course_name}
    Verify No Courses Message On Enrolled Page

*** Keywords ***
Setup Test Environment
    [Documentation]    Sets up the test environment
    Log    Setting up test environment

Cleanup Test Environment
    [Documentation]    Cleans up test data and captures screenshot on failure
    Run Keyword If Test Failed    Capture Page Screenshot
    # Add logic to delete created courses

Add Multiple Courses
    [Arguments]    ${count}
    [Documentation]    Creates and approves multiple courses
    @{courses}=    Create List
    FOR    ${index}    IN RANGE    ${count}
        ${course}=    Generate Random Course
        Append To List    ${courses}    ${course}
        Create Course    ${course}
        Verify Course Details On Summary Page    ${course}
        Approve Course    ${course}
    END
    [Return]    ${courses}

Select Random Course
    [Arguments]    ${courses}
    ${list_length}=    Get Length    ${courses}
    ${random_index}=    Evaluate    random.randint(0, ${list_length}-1)    modules=random
    ${random_course}=    Get From List    ${courses}    ${random_index}
    [Return]    ${random_course}