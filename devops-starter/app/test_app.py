from app import app

def test_home():
    client = app.test_client()
    res = client.get("/")
    assert res.status_code == 200
    assert res.get_json()["status"] == "ok"

def test_health():
    client = app.test_client()
    assert client.get("/health").status_code == 200
