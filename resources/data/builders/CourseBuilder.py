import random
import uuid
from datetime import datetime, timedelta
from robot.api.deco import keyword
import enum

class CourseBuilder:

    @keyword("Generate Course")
    def create_course(self,name, description, course_type, location, date, start, end, given_by, phonenumber, email):
        course_name =name
        course_description = description
        course_type = course_type
        course_image = "resources/data/images/Mona_Lisa.jpg"
        course_location = location
        course_date = date
        course_start = start
        course_end = end
        course_given_by = given_by
        course_phonenumber = phonenumber
        course_email = email
        return Course(course_type, course_name, course_description, course_image, course_location, course_date, course_start, course_end, course_given_by, course_phonenumber, course_email)


    @keyword("Generate Random Course")
    def create_random_course(self):
        course_name = f"Automatische_test_{uuid.uuid4().hex[:8]}"
        course_description = "Automatische_test"
        course_type = random.choice(list(CourseType)).value
        course_image = "resources/data/images/Mona_Lisa.jpg"
        course_location = random.choice(list(CourseLocation)).value
        course_date = (datetime.now() + timedelta(days=7)).strftime('%Y-%m-%d')
        course_start = "10:00"
        course_end = "18:00"
        course_given_by = "Automatische_test"
        course_phonenumber = "0496364635"
        course_email = "Automatische@test.be"
        return Course(course_type, course_name, course_description, course_image, course_location, course_date, course_start, course_end, course_given_by, course_phonenumber, course_email)

class Course:
    def __init__(self, course_type, name, description, image, location, date, start, end, given_by, phonenumber, email):
        self.course_name = name
        self.course_description = description
        self.course_type = course_type
        self.course_image = image
        self.course_location = location
        self.course_date = date
        self.course_start = start
        self.course_end = end
        self.course_given_by = given_by
        self.course_phonenumber = phonenumber
        self.course_email = email


class CourseLocation(enum.Enum):
    ANTWERPEN = "Antwerpen"
    LEUVEN = "Leuven"
    BRUSSELS = "Brussels"
    GENT = "Gent"

class CourseType(enum.Enum):
    WORKSHOP = "Workshop"
    HANDS_ON = "Hands On"
    DISCUSSION = "Discussion"
    THEORY = "Theory"
