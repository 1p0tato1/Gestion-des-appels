from flask import render_template, redirect, url_for, request, jsonify
from flask_login import login_user, logout_user, current_user, login_required
from sqlalchemy import select
from . import auth_bp
from .. import db
from..models import User


@auth_bp.route('/login', methods=['GET', 'POST'])
def login():
    if current_user.is_authenticated:
        return redirect(url_for('main.index'))
    
    if request.method == 'GET':
        return render_template('login.html')
    
    if request.method == 'POST':
        email = request.form.get('identifiant')
        password = request.form.get('password')
        user = db.session.execute(
            select(User).where(User.email == email)).scalars().first()
        
        if user and user.check_password(password):
            login_user(user)
            
            next_page = request.form.get('next')
            if not next_page or not next_page.startswith('/'):
                next_page = url_for('main.index')
            return jsonify({'next_page': next_page}), 200
        else:
            return jsonify({'status': 'error', 'message': 'Email ou mot de passe incorrect.'}), 401
    
@auth_bp.route('/logout')
@login_required
def logout():
    logout_user()
    return redirect(url_for('auth.login'))