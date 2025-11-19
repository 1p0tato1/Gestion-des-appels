# app/routes.py
from flask import render_template, request, jsonify, url_for, redirect
from flask import Blueprint
from . import db
from .models import Student

# ... (vos autres routes comme index, login...)

# -----------------------------------------------
# LOGIQUE D'APPEL (votre nouvelle fonctionnalité)
main = Blueprint('main', __name__)

@main.route('/')
def index():
    return render_template('index.html')

#
# --- ROUTE 1 : Démarrer l'appel ---
#
@main.route('/appel')
def start_appel():
    # Optionnel : Remettre tout le monde à 'non_defini' avant de commencer
    # Student.query.update({Student.status: 'non_defini'})
    # db.session.commit()

    # Trouver le premier étudiant par son ID
    first_student = Student.query.order_by(Student.id.asc()).first()
    
    if first_student:
        # Rediriger vers la page d'appel du premier étudiant
        return redirect(url_for('main.appel', student_id=first_student.id))
    
    return "Il n'y a aucun étudiant dans la base de données.", 404

#
# --- ROUTE 2 : La page d'appel (GET et POST) ---
#
@main.route('/appel/<int:student_id>', methods=['GET', 'POST'])
def appel(student_id):
    # 1. Trouver l'étudiant actuel, ou afficher une erreur 404
    student = Student.query.get_or_404(student_id)

    # 2. Si le formulaire est soumis (clic sur un bouton)
    if request.method == 'POST':
        # Récupérer la valeur du bouton cliqué ('présent' ou 'absent')
        status_clique = request.form.get('status')
        
        # Mettre à jour l'étudiant dans la base de données
        student.status = status_clique
        db.session.commit()
        
        # 3. Trouver l'étudiant SUIVANT
        # On cherche un étudiant avec un ID plus grand que l'actuel
        next_student = Student.query.filter(Student.id > student_id).order_by(Student.id.asc()).first()
        
        if next_student:
            # S'il y a un étudiant suivant, rediriger vers sa page
            return redirect(url_for('main.appel', student_id=next_student.id))
        else:
            # S'il n'y a pas de suivant, l'appel est terminé
            return redirect(url_for('main.roll_call_finished'))
        
    previous_student = Student.query.filter(Student.id < student_id).order_by(Student.id.desc()).first()
    next_student = Student.query.filter(Student.id > student_id).order_by(Student.id.asc()).first()
    # 4. Si c'est une requête GET (simple affichage de la page)
    # On affiche simplement le template avec l'étudiant actuel
    return render_template('appel.html', student=student,previous_student=previous_student,next_student=next_student)

#
# --- ROUTE 3 : Fin de l'appel ---
#
@main.route('/appel/termine')
def roll_call_finished():
    # Vous pouvez créer un template "termine.html"
    # ou juste retourner du texte.
    all_students = Student.query.all()
    return render_template('termine.html', students=all_students)