from functools import wraps
from flask import redirect, url_for, flash
from flask_login import current_user

def role_required(*roles):
    def decorator(f):
        @wraps(f)
        def wrapper(*args, **kwargs):
            if current_user.role not in roles:
                flash("Vous n'avez pas la permission d'accéder à cette page.", "danger")
                return redirect(url_for('main.index'))

            return f(*args, **kwargs)
        return wrapper
    return decorator