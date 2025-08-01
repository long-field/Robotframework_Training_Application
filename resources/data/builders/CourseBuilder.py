import enum
import random
import uuid
from datetime import datetime, timedelta
from faker import Faker
from robot.api.deco import keyword

def get_random_image():
    """Returns a random image path from a predefined list."""
    image_paths = [
        "resources/data/images/343Guilty.webp",
        "resources/data/images/C-3PO.webp",
        "resources/data/images/gunslinger.jpg",
        "resources/data/images/major.jpeg",
        "resources/data/images/Mona_Lisa.jpg",
        "resources/data/images/R2D2.webp",
        "resources/data/images/roy.jpg",
        "resources/data/images/south-park-awesom-o-robot-mens-tri-blend-t-shirt-759731_1445x.webp",
        "resources/data/images/terminator.webp",
        "resources/data/images/walle.jpg"
    ]
    return random.choice(image_paths)

class CourseBuilder:

    @keyword("Create Course with ${course_source}")
    def create_course(self, course_source):
        if course_source.lower() not in ["faker", "random"]:
            raise ValueError("course_source must be 'faker' or 'random'")
        if course_source.lower() == "faker":
            return self.create_faker_course()
        else:
            return self.create_automated_course()

    @keyword("Create Faker Course")
    def create_faker_course(self):
        fake = Faker()
        course_uuid = uuid.uuid4().hex[:8]
        course_data = {
            "uuid":  course_uuid,
            "name": fake.name(),
            "description": fake.text(50),
            "course_type": random.choice(list(CourseType)).value,
            "image": get_random_image(),
            "location": random.choice(list(CourseLocation)).value,
            "date": fake.date_between(datetime.now().year, datetime.now().year+1),
            "start": fake.time(),
            "end": fake.time(),  # Using fake.time() again to allow different end time
            "given_by": fake.name(),
            "phonenumber": fake.phone_number(),
            "email": fake.email(),
        }
        return Course(**course_data)

    @keyword("Create Automated Course")
    def create_automated_course(self):
        course_uuid= uuid.uuid4().hex[:8],
        course_data = {
            "uuid":  course_uuid,
            "name": "auto" + course_uuid,
            "description": "Automation",
            "course_type": random.choice(list(CourseType)).value,
            "image": get_random_image(),
            "location": random.choice(list(CourseLocation)).value,
            "date": (datetime.now() + timedelta(days=7)).strftime('%Y-%m-%d'),
            "start": "10:00",
            "end": "18:00",
            "given_by": "Automated user",
            "phonenumber": "0496364635",
            "email": course_uuid + "@Test.be",
        }
        return Course(**course_data)


class Course:
    def __init__(self, **kwargs):
        self.course_uuid = kwargs.get ("uuid")
        self.course_name = kwargs.get("name")
        self.course_description = kwargs.get("description")
        self.course_type = kwargs.get("course_type")
        self.course_image = kwargs.get("image")
        self.course_location = kwargs.get("location")
        self.course_date = kwargs.get("date")
        self.course_start = kwargs.get("start")
        self.course_end = kwargs.get("end")
        self.course_given_by = kwargs.get("given_by")
        self.course_phonenumber = kwargs.get("phonenumber")
        self.course_email = kwargs.get("email")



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
