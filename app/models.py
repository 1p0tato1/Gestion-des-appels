# app/models.py
from . import db # Importe l'instance 'db' créée dans __init__.py

# Exemple de modèles (à adapter)
class Student(db.Model):
 # On force le nom de la table pour qu'il corresponde à votre SQL
    __tablename__ = 'Students'

    # On mappe les colonnes de la BDD (gauche) vers les variables Python (droite)
    id = db.Column("ID", db.Integer, primary_key=True) # "ID" dans SQL -> id en Python
    
    first_name = db.Column("prenom", db.String(100))   # "prenom" dans SQL -> first_name en Python
    last_name = db.Column("nom", db.String(100))       # "nom" dans SQL -> last_name en Python
    
    status = db.Column(db.String(20), default='non_defini')
    photo = db.Column(db.String(120), default='katenkyokotsu.jpg')

    def __repr__(self):
        return f'<Student {self.first_name} {self.last_name}>'

class Session(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    course_name = db.Column(db.String(140))
    # ... autres infos
