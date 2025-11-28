from flask import render_template, request, redirect, url_for
from flask_login import login_required, current_user
from . import main_bp
from datetime import datetime
from ..models import *
from .. import db
from ..auth.authorization import role_required

@main_bp.route('/') # Page d'accueil différente selon le rôle
@login_required
def home():
    if current_user.has_role("admin"):
        return redirect(url_for('main.admin_absences'))
    elif current_user.has_role("teacher"):
        return redirect(url_for('main.teacher'))
    else:
        return "Accès non autorisé"


@main_bp.route('/teacher')
@login_required
@role_required('teacher')
def teacher():
    teacher = Teacher.query.filter_by(user_id=current_user.id).first()
    teacher_id = teacher.id if teacher else None
    my_courses = Course.query.filter_by(teacher_id=teacher_id).order_by(Course.start_time).all()
    return render_template(
        'index.html',
        courses=my_courses,
        now=datetime.now()
    )
    
@main_bp.route('/teacher/appel/<int:course_id>', methods=["GET"])
@login_required
@role_required('teacher')
def appel(course_id):
    course = Course.query.get_or_404(course_id)
    # --- SÉCURITÉ TEMPORELLE ---
    # if datetime.now() > course.end_time:
        # return redirect(url_for('main.home')) DESACTIVE POUR TEST
    
    # --- SÉCURITÉ VALIDATION ---
    if course.is_validated():
        return redirect(url_for('main.recap', course_id=course_id))
    # ---------------------------
    return render_template('appel.html', course_id=course_id)

@main_bp.route('/teacher/appel/<int:course_id>/recap', methods=["GET"])
@login_required
@role_required('teacher')
def recap(course_id):
    course = Course.query.get_or_404(course_id)
    return render_template('recap.html', course_id=course_id, is_validated=course.is_validated())

# Interface administrateur pour visualiser les absences
@main_bp.route('/admin/absences')
@login_required
@role_required('admin')
def admin_absences():
    # Récupération des paramètres de filtrage
    etudiant_search = request.args.get('etudiant', '').strip()
    date_filter = request.args.get('date', '')
    cours_filter = request.args.get('cours', '')
    groupe_filter = request.args.get('groupe', '')
    professeur_filter = request.args.get('professeur', '')
    statut_filter = request.args.get('statut', '')

    # --- Requête de base (sélection seulement des colonnes nécessaires) ---
    query = db.session.query(
        Attendance.id.label('attendance_id'),
        Attendance.status,
        Student.id.label('student_id'),
        Student.first_name,
        Student.last_name,
        Course.module_name,
        Course.start_time,
        Course.end_time,
        Teacher.first_name.label('teacher_first'),
        Teacher.last_name.label('teacher_last'),
        Group.name.label('group_name')
    ).join(Student, Attendance.student_id == Student.id)\
     .join(Course, Attendance.course_id == Course.id)\
     .join(Teacher, Course.teacher_id == Teacher.id)\
     .join(student_groups, Student.id == student_groups.c.student_id)\
     .join(Group, student_groups.c.group_id == Group.id)\
     .filter(Attendance.is_validated.is_(True))

    # --- Filtres ---
    if etudiant_search:
        query = query.filter(
            (Student.first_name.ilike(f'%{etudiant_search}%')) |
            (Student.last_name.ilike(f'%{etudiant_search}%'))
        )
    if date_filter:
        date_obj = datetime.strptime(date_filter, '%Y-%m-%d').date()
        query = query.filter(db.func.date(Course.start_time) == date_obj)
    if cours_filter:
        query = query.filter(Course.module_name == cours_filter)
    if groupe_filter:
        query = query.filter(Group.name == groupe_filter)
    if professeur_filter:
        parts = professeur_filter.split(' ', 1)
        if len(parts) == 2:
            query = query.filter(
                Teacher.first_name == parts[0],
                Teacher.last_name == parts[1]
            )
    if statut_filter:
        query = query.filter(Attendance.status == statut_filter)

    # --- Tri ---
    query = query.order_by(
        Course.start_time.desc(),
        Student.last_name.asc(),
        Student.first_name.asc()
    )

    results = query.all()

    # --- Liste d’absences ---
    absences = [
        {
            'attendance_id': r.attendance_id,
            'student': f"{r.last_name.upper()} {r.first_name}",
            'student_id': r.student_id,
            'date': r.start_time.strftime('%d-%m-%Y'),
            'time': f"{r.start_time.strftime('%H:%M')} - {r.end_time.strftime('%H:%M')}",
            'course': r.module_name,
            'group': r.group_name,
            'teacher': f"{r.teacher_first} {r.teacher_last}",
            'status': r.status
        }
        for r in results
    ]

    # --- Dropdowns ---
    all_courses = [c[0] for c in db.session.query(Course.module_name).distinct().order_by(Course.module_name).all()]
    all_groups = [g[0] for g in db.session.query(Group.name).distinct().order_by(Group.name).all()]
    all_teachers = [f"{t[0]} {t[1]}" for t in db.session.query(Teacher.first_name, Teacher.last_name).distinct().order_by(Teacher.last_name, Teacher.first_name).all()]

    return render_template(
        'absences.html',
        absences=absences,
        courses_list=all_courses,
        groups_list=all_groups,
        teachers_list=all_teachers,
        filters={
            'etudiant': etudiant_search,
            'date': date_filter,
            'cours': cours_filter,
            'groupe': groupe_filter,
            'professeur': professeur_filter,
            'statut': statut_filter
        }
    )