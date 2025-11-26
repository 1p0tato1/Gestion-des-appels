from flask import render_template, request
from flask_login import login_required
from sqlalchemy import select
from . import main_bp
from datetime import datetime
from ..models import *
from .. import db


@main_bp.route('/')
@login_required
def index():
    current_teacher_id = 1
    stmt = select(courses).where(
        courses.teacher_id == current_teacher_id
    ).order_by(courses.start_time)
    
    my_courses = db.session.execute(stmt).scalars().all()
    return render_template('index.html', 
                           courses=my_courses, 
                           now=datetime.now())

@main_bp.route('/appel/<int:course_id>', methods=["GET"])
@login_required
def appel(course_id):
    course = courses.query.get_or_404(course_id)
    return render_template('appel.html', course_id=course_id)
    # --- SÉCURITÉ TEMPORELLE ---
    # Si l'heure actuelle est supérieure à l'heure de fin du cours
    if datetime.now() > course.end_time:
        # C'est fini ! On empêche l'accès.
        print(f"⚠️ Tentative d'accès à un cours terminé (ID: {course_id})")
        return redirect(url_for('main.index'))
    # ---------------------------

    # 2. Calculer le Précédent et le Suivant (Navigation)
    # ... (votre code existant de navigation) ...

    # 3. Gestion du POST (Enregistrement)
    if request.method == 'POST':
        # ... (votre code existant d'enregistrement) ...
        pass

    # 4. Affichage

    return render_template('appel.html', course_id=course_id)

@main_bp.route('/appel/<int:course_id>/recap', methods=["GET"])
@login_required
def recap(course_id):
    return render_template('recap.html', course_id=course_id)

# Interface administrateur pour visualiser les absences
@main_bp.route('/admin/absences')
@login_required
def admin_absences():
    # Récupération des paramètres de filtrage
    etudiant_search = request.args.get('etudiant', '').strip()
    date_filter = request.args.get('date', '')
    cours_filter = request.args.get('cours', '')
    groupe_filter = request.args.get('groupe', '')
    professeur_filter = request.args.get('professeur', '')
    statut_filter = request.args.get('statut', '')

    # Construction de la requête de base
    query = db.session.query(attendance, students, courses, teachers, groups)\
        .join(students, attendance.student_id == students.id)\
        .join(courses, attendance.course_id == courses.id)\
        .join(teachers, courses.teacher_id == teachers.id)\
        .join(student_groups, students.id == student_groups.student_id)\
        .join(groups, student_groups.group_id == groups.id)\
        .filter(attendance.is_validated == True)

    # Application des filtres
    if etudiant_search:
        query = query.filter(
            (students.first_name.ilike(f'%{etudiant_search}%')) |
            (students.last_name.ilike(f'%{etudiant_search}%'))
        )
    
    if date_filter:
        # Convertir la date du format HTML (YYYY-MM-DD) en objet date
        from datetime import datetime as dt
        date_obj = dt.strptime(date_filter, '%Y-%m-%d').date()
        query = query.filter(db.func.date(courses.start_time) == date_obj)
    
    if cours_filter:
        query = query.filter(courses.module_name == cours_filter)
    
    if groupe_filter:
        query = query.filter(groups.name == groupe_filter)
    
    if professeur_filter:
        teacher_parts = professeur_filter.split(' ', 1)
        if len(teacher_parts) == 2:
            query = query.filter(
                teachers.first_name == teacher_parts[0],
                teachers.last_name == teacher_parts[1]
            )
    
    if statut_filter:
        query = query.filter(attendance.status == statut_filter)

    # Tri par ordre alphabétique (Nom, Prénom)
    query = query.order_by(
        courses.start_time.desc(),
        students.last_name.asc(),
        students.first_name.asc()
    )

    results = query.all()

    # Récupération des listes pour les dropdowns
    all_courses = db.session.query(courses.module_name).distinct().order_by(courses.module_name).all()
    all_groups = db.session.query(groups.name).distinct().order_by(groups.name).all()
    all_teachers = db.session.query(teachers.first_name, teachers.last_name)\
        .distinct().order_by(teachers.last_name, teachers.first_name).all()

    absences = []
    for att, stu, crs, tch, grp in results:
        absences.append({
            'attendance_id': att.id,
            'student': f"{stu.last_name.upper()} {stu.first_name}",
            'student_id': stu.id,
            'date': crs.start_time.strftime('%d-%m-%Y'),
            'time': f"{crs.start_time.strftime('%H:%M')} - {crs.end_time.strftime('%H:%M')}",
            'course': crs.module_name,
            'group': grp.name,
            'teacher': f"{tch.first_name} {tch.last_name}",
            'status': att.status
        })

    return render_template('absences.html', 
                         absences=absences,
                         courses_list=[c[0] for c in all_courses],
                         groups_list=[g[0] for g in all_groups],
                         teachers_list=[f"{t[0]} {t[1]}" for t in all_teachers],
                         filters={
                             'etudiant': etudiant_search,
                             'date': date_filter,
                             'cours': cours_filter,
                             'groupe': groupe_filter,
                             'professeur': professeur_filter,
                             'statut': statut_filter
                         })