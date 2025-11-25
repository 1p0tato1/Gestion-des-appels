# app/routes.py
from flask import render_template, request, jsonify, redirect, url_for
from flask import Blueprint
from sqlalchemy import select, join, distinct, update, insert
import os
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
    # --- SÉCURITÉ TEMPORELLE ---
    # Si l'heure actuelle est supérieure à l'heure de fin du cours
    if datetime.now() > course.end_time:
        # C'est fini ! On empêche l'accès.
        print(f"⚠️ Tentative d'accès à un cours terminé (ID: {course_id})")
        return redirect(url_for('main.index'))
    
    # --- SÉCURITÉ VALIDATION ---
    if course.is_validated():
        return redirect(url_for('main.recap', course_id=course_id))
    # ---------------------------
    return render_template('appel.html', course_id=course_id)


@main.route('/api/appel/<int:course_id>', methods=["GET", "POST"])
def appel_api(course_id):
    if request.method == "GET":
        
    # --- 1. Requête des étudiants ayant un statut (validé ou non)
        statuses = {
            att.student_id: att.status 
            for att in db.session.execute(
                select(attendance)
                .where(attendance.course_id == course_id)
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
                'last_name': student.last_name,
                'first_name': student.first_name,
                'current_status': statuses.get(student.id, None),
                'photo_url' : f"/static/img/{student.user_id}.png" if os.path.exists(f"app/static/img/{student.user_id}.png") else "/static/img/default.png"
            }
            for student in students_list
        ]
        
        return jsonify(students_data), 200
    
    elif request.method == "POST":
        data = request.get_json() #Format : {"student_id" : id, "status" : status}
        print(f"DEBUG POST: data={data}, course_id={course_id}")  # DEBUG
        if not data or 'student_id' not in data or 'status' not in data:
            return jsonify({'message': 'Données (student_id ou status) manquantes dans la requête POST.'}), 400
        
        # Check if already validated
        existing_validated = db.session.execute(
            select(attendance).where(
                attendance.student_id == data["student_id"],
                attendance.course_id == course_id,
                attendance.is_validated == True
            )
        ).scalars().first()
        
        if existing_validated:
             return jsonify({'message': 'L\'appel a déjà été validé pour cet étudiant.'}), 403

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
            return jsonify({'message': "Status changed."}), 200
        
        except Exception as e:
            db.session.rollback()
            print(f"DEBUG ERROR: {str(e)}")  # DEBUG
            return jsonify({'message': f"Erreur serveur lors de la mise à jour: {str(e)}"}), 500


@main.route('/api/appels/valider', methods=['POST'])
def valider_appel():
    data = request.get_json()
    course_id = data.get('course_id')
    
    if not course_id:
        return jsonify({'message': 'Course ID is required'}), 400

    # 1. Récupérer tous les étudiants du cours
    stmt_students = select(students.id).select_from(
        join(students, student_groups, students.id == student_groups.student_id)
        .join(groups, student_groups.group_id == groups.id)
        .join(course_groups, groups.id == course_groups.group_id)
    ).where(
        course_groups.course_id == course_id
    )
    all_student_ids = db.session.execute(stmt_students).scalars().all()
    
    # 2. Récupérer les statuts existants
    stmt_attendance = select(attendance).where(attendance.course_id == course_id)
    attendance_records = db.session.execute(stmt_attendance).scalars().all()
    attendance_map = {att.student_id: att.status for att in attendance_records}
    
    # 3. Vérifier que tous les étudiants ont un statut
    missing_students = []
    for student_id in all_student_ids:
        if student_id not in attendance_map or not attendance_map[student_id]:
            missing_students.append(student_id)
            
    if missing_students:
        return jsonify({'message': 'Tous les étudiants doivent avoir un statut avant de valider.'}), 400

    # 4. Valider l'appel (is_validated = True)
    try:
        update_stmt = (
            update(attendance)
            .where(attendance.course_id == course_id)
            .values(is_validated=True)
        )
        db.session.execute(update_stmt)
        db.session.commit()
        return jsonify({'message': 'Appel validé avec succès'}), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'message': f'Erreur lors de la validation: {str(e)}'}), 500


# ROUTE 3 : Fin de l'appel
@main.route('/appel/<int:course_id>/recap', methods=["GET"])
def recap(course_id):
    course = courses.query.get_or_404(course_id)
    return render_template('recap.html', course_id=course_id, is_validated=course.is_validated())

# Interface administrateur pour visualiser les absences
@main.route('/admin/absences')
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
    query = query.order_by(students.last_name, students.first_name)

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



# API pour basculer le statut justifié/non justifié
@main.route('/api/absences/<int:attendance_id>/toggle-justified', methods=['POST'])
def toggle_justified(attendance_id):
    try:
        # Récupérer l'enregistrement d'absence
        att = db.session.query(attendance).filter(attendance.id == attendance_id).first()
        
        if not att:
            return jsonify({'error': 'Absence non trouvée'}), 404
        
        # Basculer entre Absent et Absent Justifie
        if att.status == 'Absent':
            att.status = 'Absent Justifie'
        elif att.status == 'Absent Justifie':
            att.status = 'Absent'
        else:
            return jsonify({'error': 'Le statut doit être Absent ou Absent Justifie'}), 400
        
        db.session.commit()
        
        return jsonify({
            'success': True,
            'new_status': att.status
        }), 200
        
    except Exception as e:
        db.session.rollback()
        return jsonify({'error': str(e)}), 500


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