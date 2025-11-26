from flask import render_template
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