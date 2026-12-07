"""demo-pipeline-test: a small web API created from the Backstage template."""
from fastapi import FastAPI

app = FastAPI(title="demo-pipeline-test")


@app.get("/")
def root():
    return {"service": "demo-pipeline-test", "status": "ok"}


@app.get("/healthz")
def healthz():
    return {"status": "healthy"}
