from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_root_names_the_service():
    response = client.get("/")
    assert response.status_code == 200
    assert response.json()["service"] == "demo-pipeline-test"


def test_healthz_reports_healthy():
    response = client.get("/healthz")
    assert response.status_code == 200
    assert response.json() == {"status": "healthy"}
