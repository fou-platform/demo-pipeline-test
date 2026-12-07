# demo-pipeline-test

Test repo for the generated pipeline

Created from the Backstage "Simple Web App" template.

## What is in here

| Path | Purpose |
|---|---|
| `app/`, `tests/` | The service (FastAPI) and its unit tests |
| `Dockerfile` | Container image, runs as non-root uid 10001 |
| `.github/workflows/ci.yaml` | Pipeline: lint, test, secret scan, build, image scan, publish |
| `manifests/` | What ArgoCD deploys. CI updates the image tag here after each good build. |
| `catalog-info.yaml` | Puts this service in the Backstage catalog |

## How a change reaches the cluster

Open a pull request: CI lints, tests and scans it. Merge to `main`: CI publishes the image
and commits the new tag to `manifests/`. ArgoCD sees that commit and deploys it.

## Run it locally

    pip install -r requirements-dev.txt
    pytest -q
    uvicorn app.main:app --port 8080
