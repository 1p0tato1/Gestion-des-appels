# app/models.py
from app import db, login_manager
from datetime import datetime, timedelta 
from flask_login import UserMixin
from werkzeug.security import generate_password_hash, check_password_hash

class users(db.Model, UserMixin):
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    email = db.Column(db.String(100))
    password_hash = db.Column(db.String(255))
    role = db.Column(db.String(100))
    
    def set_password(self, password):
        self.password_hash = generate_password_hash(password)

    def check_password(self, password):
        return check_password_hash(self.password_hash, password)
    
    def has_role(self, role_name):
        return self.role == role_name

class students(db.Model):
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    first_name = db.Column(db.String(100), nullable=False)
    last_name = db.Column(db.String(100), nullable=False)
    user_id = db.Column(db.Integer, db.ForeignKey("users.id"))

class groups(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100))

class student_groups(db.Model):
    student_id = db.Column(db.Integer, db.ForeignKey("student.id"), primary_key=True, nullable=False)
    group_id = db.Column(db.Integer, db.ForeignKey("groups.id"), primary_key=True)

class teachers(db.Model):
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    user_id = db.Column(db.Integer, db.ForeignKey("users.id"))
    first_name = db.Column(db.String(100), nullable=False)
    last_name = db.Column(db.String(100), nullable=False)

class courses(db.Model):
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    teacher_id = db.Column(db.Integer, db.ForeignKey("teachers.id"))
    module_name = db.Column(db.String(100))
    start_time = db.Column(db.DateTime)
    end_time = db.Column(db.DateTime)
    
    attendances = db.relationship('attendance', backref='course', lazy=True)

    def is_validated(self):
        """Vérifie si l'appel a été validé pour ce cours."""
        # On suppose que si un enregistrement est validé, tout le cours l'est
        # (car on valide tout en même temps)
        for att in self.attendances:
            if att.is_validated:
                return True
        return False

    def is_open_for_attendance(self):
        """
        Renvoie True si l'heure actuelle est comprise entre :
        [Début du cours - 30 minutes] ET [Fin du cours]
        ET que l'appel n'a pas encore été validé.
        """
        if self.is_validated():
            return False

        now = datetime.now()
        start_window = self.start_time - timedelta(minutes=30)
        end_window = self.end_time
        
        return start_window <= now <= end_window

class course_groups(db.Model):
    course_id = db.Column(db.Integer, db.ForeignKey("courses.id"), primary_key=True)
    group_id = db.Column(db.Integer, db.ForeignKey("groups.id"), primary_key=True)

class attendance(db.Model):
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    course_id = db.Column(db.Integer, db.ForeignKey("courses.id"), nullable=False)
    student_id = db.Column(db.Integer, db.ForeignKey("student.id"), nullable=False)
    status = db.Column(db.String(100))
    is_validated = db.Column(db.Boolean, nullable=False)

@login_manager.user_loader
def load_user(user_id):
    return users.query.get(int(user_id))