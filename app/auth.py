from flask import Blueprint, request, jsonify
from .models import Users, db
from .security import hash_password, verify_password, generate_token

auth_bp = Blueprint("auth", __name__)

@auth_bp.route("/register", methods=["POST"])
def register():
    data = request.json
    hashed = hash_password(data["password"])
    user = Users(username=data["username"], password_hash=hashed, role=data["role"])
    db.session.add(user)
    db.session.commit()
    return jsonify({"message": "User created"})

@auth_bp.route("/login", methods=["POST"])
def login():
    data = request.json
    user = Users.query.filter_by(username=data["username"]).first()
    if user and verify_password(data["password"], user.password_hash):
        token = generate_token(user)
        return jsonify({"token": token})
    return jsonify({"message": "Invalid credentials"}), 401
