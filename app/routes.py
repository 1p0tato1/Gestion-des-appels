# app/routes.py
from flask import render_template, request, jsonify, redirect, url_for
from flask import Blueprint
from sqlalchemy import select, join, distinct, update, insert
from datetime import datetime
from . import db
from .models import *


# ROUTES POUR L'APPEL DES ÉTUDIANTS
main = Blueprint('main', __name__)

@main.route('/')
def index():
    current_teacher_id = 1
    stmt = select(courses).where(
        courses.teacher_id == current_teacher_id
    ).order_by(courses.start_time)
    
    my_courses = db.session.execute(stmt).scalars().all()
    return render_template('index.html', 
                           courses=my_courses, 
                           now=datetime.now())

@main.route('/login')
def login():
    return render_template('login.html')

@main.route('/appel/<int:course_id>', methods=["GET"])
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


@main.route('/api/appel/<int:course_id>', methods=["GET", "POST"])
def appel_api(course_id):
    if request.method == "GET":
        
    # --- 1. Requête des étudiants ayant un statut non validés

        statuses = {
            att.student_id: att.status 
            for att in db.session.execute(
                select(attendance)
                .where(attendance.course_id == course_id, attendance.is_validated == False)
            ).scalars().all()
            }

    # --- 2. Requête des étudiants du cours ---
    
        stmt = select(students).select_from(
            join(students, student_groups, students.id == student_groups.student_id)
            .join(groups, student_groups.group_id == groups.id)
            .join(course_groups, groups.id == course_groups.group_id)
        ).where(
            course_groups.course_id == course_id
        ).distinct(students.id).order_by(students.last_name)
    
        students_list = db.session.execute(stmt).scalars().all()

    # --- 3. Création du résultat final ---
    
        students_data = [
            {
                'id': student.id,
                'lastName': student.last_name,
                'firstName': student.first_name,
                'currentStatus': statuses.get(student.id, None) # Le statut par défaut est None
            }
            for student in students_list
        ]
        
        return jsonify(students_data), 200
    
    elif request.method == "POST":
        data = request.get_json() #Format : {"student_id" : id, "status" : status}
        print(f"DEBUG POST: data={data}, course_id={course_id}")  # DEBUG
        if not data or 'student_id' not in data or 'status' not in data:
            return jsonify({'message': 'Données (student_id ou status) manquantes dans la requête POST.'}), 400
        
        try:
            update_stmt = (
                update(attendance)
                .where(
                    attendance.student_id == data["student_id"],
                    attendance.course_id == course_id,
                    attendance.is_validated == False
                )
                .values(status=data["status"])
            )
            result = db.session.execute(update_stmt)
            print(f"DEBUG UPDATE: rowcount={result.rowcount}")  # DEBUG
            
            if result.rowcount == 0:    # Si la ligne n'existe pas on la créée dans la BDD.
                insert_stmt = insert(attendance).values(
                    student_id=data["student_id"],
                    course_id=course_id,
                    status=data["status"],
                    is_validated=False
                )
                db.session.execute(insert_stmt)
                print(f"DEBUG INSERT: new record created")  # DEBUG
            db.session.commit()
            return 200
        
        except Exception as e:
            db.session.rollback()
            print(f"DEBUG ERROR: {str(e)}")  # DEBUG
            return jsonify({'message': f"Erreur serveur lors de la mise à jour: {str(e)}"}), 500
    
    return "Méthode non autorisée.", 405


# ROUTE 3 : Fin de l'appel
@main.route('/appel/<int:course_id>/recap', methods=["GET"])
def recap(course_id):
    return render_template('recap.html', course_id=course_id)

# Interface administrateur pour visualiser les absences
@main.route('/admin/absences')
def admin_absences():
    results = db.session.query(attendance, students, courses, teachers, groups)\
        .join(students, attendance.student_id == students.id)\
        .join(courses, attendance.course_id == courses.id)\
        .join(teachers, courses.teacher_id == teachers.id)\
        .join(student_groups, students.id == student_groups.student_id)\
        .join(groups, student_groups.group_id == groups.id)\
        .filter(attendance.is_validated == True)\
        .all()

    absences = []
    for att, stu, crs, tch, grp in results:
        absences.append({
            'student': f"{stu.first_name} {stu.last_name}",
            'student_id': stu.id,
            'date': crs.start_time.strftime('%d-%m-%Y'),
            'time': f"{crs.start_time.strftime('%H:%M')} - {crs.end_time.strftime('%H:%M')}",
            'course': crs.module_name,
            'group': grp.name,
            'teacher': f"{tch.first_name} {tch.last_name}",
            'status': att.status
        })

    return render_template('absences.html', absences=absences)



# API pour récupérer les données d'absence
@main.route('/api/absences', methods=['GET'])
def api_absences():
    results = db.session.query(attendance, students, courses, teachers)\
        .join(students, attendance.student_id == students.id)\
        .join(courses, attendance.course_id == courses.id)\
        .join(teachers, courses.teacher_id == teachers.id)\
        .all()

    absences_data = []
    for att, stu, crs, tch in results:
        absences_data.append({
            'date': crs.start_time.strftime('%Y-%m-%d'),
            'course': crs.module_name,
            'student': f"{stu.first_name} {stu.last_name}",
            'teacher': f"{tch.first_name} {tch.last_name}"
        })

    return jsonify(absences_data), 200