from flask import request, jsonify
from sqlalchemy import select, join, update
from sqlalchemy.orm import joinedload
from flask_login import login_required
import os
from . import api_bp
from .. import db
from ..models import *


@api_bp.route('/api/appel/<int:course_id>', methods=["GET", "POST"])
def appel_api(course_id):
    if request.method == "GET":

        # --- 1. Requête des étudiants ayant un statut (validé ou non) ---
        rows = db.session.execute(
            select(Attendance.student_id, Attendance.status)
            .where(Attendance.course_id == course_id)
        ).all()
        statuses = {student_id: status for student_id, status in rows}

        # --- 2. Requête des étudiants du cours via les relations ORM ---
        course = db.session.get(Course, course_id)
        students = {student for group in course.groups for student in group.students}
        students_list = sorted(students, key=lambda s: s.last_name.lower())

        # --- 3. Création du résultat final ---
        students_data = []
        for student in students_list:
            img_path = f"app/static/img/{student.user_id}.png"
            photo_url = f"/static/img/{student.user_id}.png" if os.path.exists(img_path) else "/static/img/default.png"

            students_data.append({
                'id': student.id,
                'last_name': student.last_name,
                'first_name': student.first_name,
                'current_status': statuses.get(student.id),
                'photo_url': photo_url
            })

        return jsonify(students_data), 200
    
    # Changer le statut 
    elif request.method == "POST":
        data = request.get_json() #Format : {"student_id" : id, "status" : status}
        if not data or 'student_id' not in data or 'status' not in data:
            return jsonify({'message': 'Données (student_id ou status) manquantes dans la requête POST.'}), 400
        if data["status"] not in ['present', 'absent']:
            return jsonify({'message': 'Status invalide.'}), 400
        try:
        # --- 1. Chercher si une ligne existe déjà ---
            attendance = Attendance.query.filter_by(
            student_id=data["student_id"],
            course_id=course_id,
            is_validated=False
            ).first()

            # --- 2. Si elle existe -> modifier ---
            if attendance:
                attendance.status = data["status"]

            # --- 3. Sinon -> créer une nouvelle ligne ---
            else:
                attendance = Attendance(
                student_id=data["student_id"],
                course_id=course_id,
                status=data["status"],
                is_validated=False
            )
            db.session.add(attendance)

            db.session.commit()
            return jsonify({'message': "Status changed."}), 200
        
        except Exception as e:
            db.session.rollback()
            return jsonify({'message': f"Erreur serveur lors de la mise à jour: {str(e)}"}), 500
    
    return jsonify({'message': 'Méthode non autorisée'}), 405


# API pour récupérer les données d'absence
@api_bp.route('/api/absences', methods=['GET'])
def api_absences():
    attendances = Attendance.query.options(
        joinedload(Attendance.student),
        joinedload(Attendance.course).joinedload(Course.teacher)
    ).all()

    absences_data = [
        {
            'date': att.course.start_time.strftime('%Y-%m-%d'),
            'course': att.course.module_name,
            'student': f"{att.student.first_name} {att.student.last_name}",
            'teacher': f"{att.course.teacher.first_name} {att.course.teacher.last_name}"
        }
        for att in attendances
    ]

    return jsonify(absences_data), 200


@api_bp.route('/api/appels/valider', methods=['POST'])
@login_required
def valider_appel():
    data = request.get_json()
    course_id = data.get('course_id')

    if not course_id:
        return jsonify({'message': 'Course ID is required'}), 400

    course = Course.query.get(course_id)
    if not course:
        return jsonify({'message': 'Cours introuvable'}), 404

    # 🔹 Récupérer tous les étudiants du cours via les groupes
    all_students = {student for group in course.groups for student in group.students.all()}

    # 🔹 Vérifier que tous les étudiants ont un statut
    missing_students = any(
    not any(att.student_id == s.id and att.status is not None for att in course.attendances)
    for s in all_students)

    # 🔹 Si tous n'ont pas de statut, on renvoie l'état sans erreur HTTP
    if missing_students:
        return jsonify({
            'validable': False,
            'message': 'Certains étudiants n’ont pas encore de statut.',
        }), 200  

    # 🔹 Sinon, on valide l'appel
    try:
        for att in course.attendances:
            att.is_validated = True
        db.session.commit()
        return jsonify({
            'validable': True,
            'message': 'Appel validé avec succès.'
        }), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({'message': f'Erreur lors de la validation: {str(e)}'}), 500