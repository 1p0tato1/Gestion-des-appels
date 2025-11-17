from flask import Blueprint, render_template

main = Blueprint('main', __name__)

@main.route('/')
def index():
    return render_template('index.html')

@main.route('/appel')
def appel():
    etudiants = [ # exemple d'étudiants
        {
        'nom': 'TRALALERO',
         'prenom': 'Tralala',
         'photo': 'tralalero.png',
         'groupe': 'Brainrotland'
        }
    ]

    return render_template('appel.html', etudiants=etudiants)