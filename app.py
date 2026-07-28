from flask import Flask, jsonify


def create_app() -> Flask:
    """Create the controlled Flask application."""
    app = Flask(__name__)

    @app.get("/")
    def index():
        return jsonify(message="Veyra controlled test repository"), 200

    @app.get("/ready")
    def ready():
        return jsonify(status="ready"), 200

    @app.get("/info")
    def info():
        return jsonify(service="veyra-flask-test", status="ok"), 200

    @app.get("/ping")
    def ping():
        return jsonify(message="pong"), 200

    return app


app = create_app()


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=False)
