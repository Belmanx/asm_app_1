from flask import redirect, url_for, flash
from flask_login import current_user
from functools import wraps

def role_required(role):
    def decorator(view_function):
        @wraps(view_function)
        def wrapped_view(*args, **kwargs):
            if current_user.role != role:
                flash("Acceso no autorizado.")
                return redirect(url_for('dashboard'))
            return view_function(*args, **kwargs)
        return wrapped_view
    return decorator
