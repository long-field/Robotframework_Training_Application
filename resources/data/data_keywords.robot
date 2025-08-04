*** Settings ***
Library     ../data/builders/CourseBuilder.py
Library     Collections

*** Keywords ***
Create Courses Test Data
    [Arguments]    ${count}=1   ${type}= "faker"
    [Documentation]    DEFAULT IS 1 and faker. ---> Creates multiple courses, arguments are (amount,type) type "faker" or "automated"
    @{courses}=    Create List
    FOR    ${index}    IN RANGE   ${count}
        ${course}=    Create Faker Course
        Append To List    ${courses}    ${course}
    END
    Log Many    ${courses}
    RETURN   ${courses}

