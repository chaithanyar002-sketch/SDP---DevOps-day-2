# DevOps Starter

A small Flask app with the usual DevOps tooling around it.

## Folder layout
- `app/` - Flask app, tests, requirements
- `Dockerfile`, `docker-compose.yml` - containerization
- `.github/workflows/ci.yml` - GitHub Actions CI
- `Jenkinsfile` - Jenkins pipeline
- `k8s/` - Kubernetes Deployment and Service
- `ansible/` - playbook to install Docker and run the container
- `scripts/deploy.sh` - simple shell deploy script

## Quick commands

### Run locally
    pip install -r app/requirements.txt
    cd app && python app.py

### Test
    cd app && pytest

### Docker
    docker build -t devops-starter:latest .
    docker run -p 5000:5000 devops-starter:latest
    # or
    docker compose up --build

### Kubernetes (minikube)
    minikube start
    eval $(minikube docker-env)
    docker build -t devops-starter:latest .
    kubectl apply -f k8s/
    minikube service devops-starter

### Ansible
    ansible-playbook -i ansible/inventory.ini ansible/playbook.yml

### Git basics
    git init
    git add .
    git commit -m "initial commit"
    git branch -M main
    git remote add origin <repo-url>
    git push -u origin main
