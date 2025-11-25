import json
import urllib.request
import urllib.error
from app import create_app, db
from app.models import courses, attendance, students, course_groups, student_groups, groups
from sqlalchemy import select, join

# Configuration
BASE_URL = "http://localhost:5000"

def make_request(endpoint, data=None):
    url = f"{BASE_URL}{endpoint}"
    headers = {'Content-Type': 'application/json'}
    
    req = urllib.request.Request(url, headers=headers, method='POST')
    
    try:
        json_data = json.dumps(data).encode('utf-8')
        with urllib.request.urlopen(req, data=json_data) as response:
            return response.status, response.read().decode('utf-8')
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode('utf-8')
    except Exception as e:
        return 500, str(e)

def verify_validation():
    app = create_app()
    with app.app_context():
        # 1. Find a course to test
        course = db.session.execute(
            select(courses).where(courses.module_name == "Mathematiques")
        ).scalars().first()
        
        if not course:
            print("Course 'Mathematiques' not found. Please run add_courses.py first.")
            return

        course_id = course.id
        print(f"Testing with Course ID: {course_id}")

        # 2. Get all students in the course
        stmt = select(students).select_from(
            join(students, student_groups, students.id == student_groups.student_id)
            .join(groups, student_groups.group_id == groups.id)
            .join(course_groups, groups.id == course_groups.group_id)
        ).where(
            course_groups.course_id == course_id
        )
        all_students = db.session.execute(stmt).scalars().all()
        
        if not all_students:
            print("No students found in the course.")
            return
        
        print(f"Found {len(all_students)} students.")

        # 3. Set status for ALL students
        print("Setting status to 'Present' for all students...")
        for student in all_students:
            status, response_text = make_request(
                f"/api/appel/{course_id}",
                {"student_id": student.id, "status": "Present"}
            )
            if status != 200:
                print(f"Failed to set status for student {student.id}: {response_text}")
                return

        # 4. Validate the attendance
        print("Validating attendance...")
        status, response_text = make_request(
            "/api/appels/valider",
            {"course_id": course_id}
        )
        print(f"Validation Response: {status} - {response_text}")
        
        if status != 200:
            print("Validation failed.")
            return

        # 5. Verify database (Check first student)
        student_id = all_students[0].id
        att_record = db.session.execute(
            select(attendance).where(
                attendance.course_id == course_id,
                attendance.student_id == student_id
            )
        ).scalars().first()
        
        if att_record and att_record.is_validated:
            print("Database verification: SUCCESS (is_validated=True)")
        else:
            print(f"Database verification: FAILED (is_validated={att_record.is_validated if att_record else 'None'})")

        # 6. Try to modify attendance after validation
        print("Attempting to modify attendance after validation...")
        status, response_text = make_request(
            f"/api/appel/{course_id}",
            {"student_id": student_id, "status": "Absent"}
        )
        print(f"Modification Response: {status} - {response_text}")
        
        if status == 403:
            print("Modification correctly blocked.")
        else:
            print("Modification was NOT blocked (Unexpected).")

if __name__ == "__main__":
    verify_validation()
