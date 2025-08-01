*** Settings ***
Library    ../data/builders/CourseBuilder.py
Library    Browser
Library    String

*** Variables ***
${CREATE_COURSE_FORM_CARD}  css=#create-course-form-card
${INPUT_COURSE_NAME}        css=#input-course-name
${TEXTAREA_DESCRIPTION}     css=#textarea-description
${RADIO_COURSE_TYPE}        css=input[name="input-type"][value="{value}"]
${IMAGE_UPLOAD}             css=#image-upload
${MAX_FILE_SIZE_MESSAGE}    css=#max-file-size-message
${SELECT_LOCATION}          css=#select-location
${INPUT_DATE}               css=#input-date
${INPUT_TIME_START}         css=#input-time-start
${INPUT_TIME_END}           css=#input-time-end
${INPUT_TEACHER}            css=#input-teacher
${INPUT_CONTACT_PHONE}      css=#input-contact-phone
${INPUT_CONTACT_EMAIL}      css=#input-contact-email
${BUTTON_ADD_COURSE}        css=#button-add-course

*** Keywords ***
Wait For Create Course Page To Load
    [Documentation]    Wait for the create course page to fully load
    Wait For Load State    networkidle    timeout=20s
    Wait For Function    document.readyState === 'complete'    timeout=15s
    Wait For Elements State    ${CREATE_COURSE_FORM_CARD}    visible    timeout=15s

Fill Create Course Form
    [Documentation]    Fill the create course form with data from a Course object
    [Arguments]    ${course}
    Wait For Create Course Page To Load
    Fill Text    ${INPUT_COURSE_NAME}    ${course.course_name}
    Fill Text    ${TEXTAREA_DESCRIPTION}    ${course.course_description}
    Click    ${RADIO_COURSE_TYPE.replace("{value}", "${course.course_type}")}
    Upload File By Selector    ${IMAGE_UPLOAD}    ${course.course_image}
    Select Options By    ${SELECT_LOCATION}    value    ${course.course_location}
    Fill Text    ${INPUT_DATE}    ${course.course_date}
    Fill Text    ${INPUT_TIME_START}    ${course.course_start}
    Fill Text    ${INPUT_TIME_END}    ${course.course_end}
    Fill Text    ${INPUT_TEACHER}    ${course.course_given_by}
    Fill Text    ${INPUT_CONTACT_EMAIL}    ${course.course_email}

Click Add Course Button
    Click    ${BUTTON_ADD_COURSE}

Generate And Add Random Course in UI
    ${course}   Create Random Course
    Fill Create Course Form    ${course}
    Click Add Course Button
    RETURN    ${course}

Generate And Add Generated Course in UI
    ${course}   Create Faker Course
    Fill Create Course Form    ${course}
    Click Add Course Button
    RETURN    ${course}

