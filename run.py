from flask import Flask
from app.models import db
from app.config import Config
from app.auth import auth_bp
from app.routes import api_bp

app = Flask(__name__)
app.config.from_object(Config)

db.init_app(app)

app.register_blueprint(auth_bp)
app.register_blueprint(api_bp)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
