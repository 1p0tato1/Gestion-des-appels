from app import create_app, db
from app.models import courses
from datetime import datetime

app = create_app()
with app.app_context():
    # 25/11/2025 16:00
    start = datetime(2025, 11, 25, 16, 0, 0)
    end = datetime(2025, 11, 25, 18, 0, 0)
    
    c = courses(
        teacher_id=1,
        module_name="Cours Spécifique 16h",
        start_time=start,
        end_time=end
    )
    db.session.add(c)
    db.session.commit()
    print("Course added successfully")
