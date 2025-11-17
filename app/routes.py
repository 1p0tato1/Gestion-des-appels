from flask import Blueprint, render_template

main = Blueprint('main', __name__)

@main.route('/')
def index():
    return render_template('index.html')

@main.route('/appel')
def appel():
    etudiants = []  # pour l'instant, liste vide
    return render_template('appel.html', etudiants=etudiants)