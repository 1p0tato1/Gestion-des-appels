from flask import request, jsonify
from sqlalchemy import select, join, update, insert
from flask_login import login_required
import os
from . import api_bp
from .. import db
from ..models import *


@api_bp.route('/api/appel/<int:course_id>', methods=["GET", "POST"])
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
    
    return jsonify({'message': 'Méthode non autorisée'}), 405

# API pour basculer le statut justifié/non justifié
@api_bp.route('/api/absences/<int:attendance_id>/toggle-justified', methods=['POST'])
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
@api_bp.route('/api/absences', methods=['GET'])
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


@api_bp.route('/api/appels/valider', methods=['POST'])
@login_required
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