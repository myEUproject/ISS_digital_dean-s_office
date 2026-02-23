from flask import Blueprint, jsonify
from .models import Grades

api_bp = Blueprint("api", __name__)

@api_bp.route("/grades/<int:student_id>")
def get_grades(student_id):
    grades = Grades.query.filter_by(student_id=student_id).all()
    return jsonify([g.grade for g in grades])
