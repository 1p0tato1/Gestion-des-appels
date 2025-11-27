from functools import wraps
from flask import redirect, url_for, flash
from flask_login import current_user

def role_required(*required_roles):
    def decorator(f):
        @wraps(f)
        def wrapper(*args, **kwargs):
            
            # Liste des noms de rôles de l'utilisateur
            user_role_names = [role.name for role in current_user.roles]

            # Vérifie si l'utilisateur possède AU MOINS un des rôles requis
            if not any(required in user_role_names for required in required_roles):
                flash("Vous n'avez pas la permission d'accéder à cette page.", "danger")
                return redirect(url_for('main.index'))

            return f(*args, **kwargs)
        return wrapper
    return decorator
