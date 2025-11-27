from functools import wraps
from flask import redirect, url_for, request, jsonify, abort
from flask_login import current_user

def role_required(*required_roles):
    def decorator(f):
        @wraps(f)
        def wrapper(*args, **kwargs):
            # Liste des noms de rôles de l'utilisateur
            user_role_names = current_user.roles_list()

            # Vérifie si l'utilisateur possède AU MOINS un des rôles requis
            if not any(required in user_role_names for required in required_roles):
                if request.path.startswith("/api/"):
                    return jsonify({"error": "Forbidden"}), 403
                return abort(403)  
            
            return f(*args, **kwargs)
        return wrapper
    return decorator