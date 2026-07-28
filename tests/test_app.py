import pytest

from app import create_app


@pytest.fixture()
def client():
    app = create_app()
    app.config.update(TESTING=True)

    with app.test_client() as test_client:
        yield test_client


def test_index_returns_controlled_repository_message(client):
    response = client.get("/")

    assert response.status_code == 200
    assert response.get_json() == {
        "message": "Veyra controlled test repository"
    }


def test_ready_returns_ready_status(client):
    response = client.get("/ready")

    assert response.status_code == 200
    assert response.get_json() == {"status": "ready"}


def test_info_returns_service_information(client):
    response = client.get("/info")

    assert response.status_code == 200
    assert response.get_json() == {
        "service": "veyra-flask-test",
        "status": "ok",
    }


def test_ping_returns_pong_message(client):
    response = client.get("/ping")

    assert response.status_code == 200
    assert response.get_json() == {"message": "pong"}
