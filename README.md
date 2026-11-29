# Cloud-Native Employee Management System
### Capstone Project: End-to-End DevOps Pipeline for Cloud-Native Application Deployment
**Course:** DevOps & Automation Lab (ENSP461) | **B. Tech CSE — Semester VII** | **Maximum Marks: 100**

---

## 📌 Project Overview & Scope

This repository contains the complete implementation of the **End-to-End DevOps Pipeline for Cloud-Native Application Deployment** designed directly from the official laboratory syllabus. It integrates **Git, Jenkins, Docker, Kubernetes, Ansible, Terraform, Monitoring, Logging, Security, Deployment Strategies, and GitOps** into one cohesive solution.

- 📖 **[Full Architecture Diagram & Flowchart](ARCHITECTURE.md)**
- 📄 **[Technical Report (Rubric Compliant)](TECHNICAL_REPORT.md)**

---

## 📂 Repository Directory Structure

```
├── .github/workflows/ci.yml       # GitHub Actions CI workflow
├── Jenkinsfile                    # Phase 2 & 9: Declarative Jenkins CI/CD pipeline
├── Dockerfile                     # Phase 3: Multi-stage lightweight production image (~66MB)
├── docker-compose.yml             # Phase 3: App + PostgreSQL container orchestration
├── ARCHITECTURE.md                # Section 3: Architecture Diagram & Flowchart
├── TECHNICAL_REPORT.md            # Section 2: Technical Report (Max 20 pages structure)
├── README.md                      # Master project documentation
│
├── src/                           # Backend Application Source Code
│   ├── app.js                     # Express app with logging & metrics middleware
│   ├── server.js                  # Entrypoint with graceful shutdown
│   ├── config/db.js               # PostgreSQL & SQLite dual database layer
│   ├── controllers/               # Auth & Employee CRUD controllers
│   ├── middleware/                # JWT auth, structured logger, metrics collector
│   └── routes/                    # REST API endpoints (/api/auth, /api/employees, /api/health)
│
├── public/                        # Frontend User Interface
│   ├── index.html                 # Responsive single-page dashboard
│   ├── css/style.css              # Custom modern dark design system (glassmorphism)
│   └── js/app.js                  # Dynamic CRUD, JWT handling, search, & modal logic
│
├── tests/                         # Automated Unit & Integration Tests (21 tests)
│   ├── unit/validation.test.js
│   └── integration/               # Auth, CRUD, and Health integration test suites
│
├── k8s/                           # Phase 4: Kubernetes Manifests & Demonstrations
│   ├── namespace.yaml             # Namespace: devops-capstone
│   ├── configmap.yaml             # Application configuration
│   ├── secret.yaml                # Base64/Opaque secrets
│   ├── pv-pvc.yaml                # PersistentVolume & PersistentVolumeClaim (5Gi)
│   ├── postgres-deployment.yaml   # PostgreSQL Deployment & Volume Mount
│   ├── postgres-service.yaml      # PostgreSQL ClusterIP Service (Port 5432)
│   ├── app-deployment.yaml        # App Deployment (Replicas: 2, Probes, Resource limits)
│   ├── app-service.yaml           # App NodePort Service (Port 3000 / 30080)
│   ├── ingress.yaml               # Ingress routing resource
│   ├── hpa.yaml                   # HorizontalPodAutoscaler (CPU 70%, Min: 2, Max: 10)
│   └── scripts/                   # Demonstrations: deploy, scaling, rolling update, rollback
│
├── ansible/                       # Phase 5: Ansible Configuration Playbooks
│   ├── ansible.cfg                # Ansible configuration file
│   ├── inventory.ini              # Host inventory definitions
│   ├── site.yml                   # Master playbook orchestrating all tasks
│   ├── install-docker.yml         # Playbook: Docker CE installation & user setup
│   ├── install-k8s.yml            # Playbook: Kubernetes (kubeadm, kubelet, kubectl) setup
│   ├── config-management.yml      # Playbook: System security limits, env files, UFW firewall
│   └── deploy-app.yml             # Playbook: Application deployment & health check
│
├── terraform/                     # Phase 6: Terraform Infrastructure as Code
│   ├── main.tf                    # Root configuration invoking modules
│   ├── variables.tf               # Infrastructure input variables
│   ├── outputs.tf                 # Output variables (VPC ID, IPs, URLs)
│   ├── terraform.tfvars.example   # Example parameter values
│   └── modules/app_infra/         # Reusable infrastructure module (VPC, Subnets, SG, EC2, RDS)
│
├── monitoring/                    # Phase 7: Prometheus & Grafana Monitoring
│   ├── docker-compose.monitoring.yml # Runnable Prometheus + Grafana stack
│   ├── prometheus/prometheus.yml  # Scrape configs for /metrics, cAdvisor, Node-Exporter
│   ├── prometheus/alert.rules.yml # Alerting rules for ServiceDown, HighCPU, HighMemory
│   └── grafana/                   # Dashboard JSON & automated Prometheus datasource
│
├── logging/                       # Phase 8: Centralized Logging (Fluentd & ELK Stack)
│   ├── docker-compose.logging.yml # Runnable Elasticsearch + Kibana + Fluentd stack
│   ├── fluentd/fluent.conf        # Fluentd log aggregation & parser rules
│   ├── logstash/logstash.conf     # Logstash filter and Elasticsearch output
│   └── k8s/fluentd-daemonset.yaml # DaemonSet collecting container and pod logs
│
├── security/                      # Phase 9: DevSecOps Implementation
│   ├── sonar-project.properties   # SonarQube code quality & security rules
│   ├── trivy-scan.sh              # Container vulnerability scanning script
│   ├── k8s-rbac.yaml              # Kubernetes RBAC (ServiceAccount, Role, RoleBinding)
│   └── secret-management.md       # Secret management guide (Vault & K8s Secrets)
│
├── deployment-strategy/           # Phase 10: Advanced Deployment Strategies
│   └── blue-green/                # Blue deployment, Green deployment, Service, Switchover script
│
├── gitops/                        # Phase 11: GitOps with ArgoCD
│   ├── argocd/argocd-app.yaml     # ArgoCD Application manifest (continuous sync & self-heal)
│   └── gitops-guide.md            # Comprehensive GitOps guide & demonstration
│
└── helm/                          # Bonus Feature: Helm Chart Packaging
    └── employee-management/       # Production Helm chart (Chart.yaml, values.yaml, templates)
```

---

## 🚀 Quick Execution Guide

### 1. Run Unit & Integration Tests (21 Tests)
```bash
npm test
```

### 2. Run via Docker Compose (Phase 3)
```bash
# Start Node.js application + PostgreSQL database
docker compose up -d

# Verify health status
curl http://localhost:3000/api/health

# Open browser at: http://localhost:3000
# Demo Admin credentials: admin / AdminPassword123!
```

### 3. Deploy on Kubernetes (Phase 4)
```bash
# Apply all manifests in order
bash k8s/scripts/deploy.sh

# Run demonstration scripts:
bash k8s/scripts/scaling-demo.sh          # Pod scaling (2 -> 5 -> 2)
bash k8s/scripts/rolling-update-demo.sh   # Zero-downtime rolling update
bash k8s/scripts/rollback-demo.sh         # Rollback to prior revision
```

### 4. Run Ansible Playbooks (Phase 5)
```bash
# Syntax check
ansible-playbook -i ansible/inventory.ini ansible/site.yml --syntax-check

# Execute playbooks
ansible-playbook -i ansible/inventory.ini ansible/install-docker.yml
ansible-playbook -i ansible/inventory.ini ansible/config-management.yml
ansible-playbook -i ansible/inventory.ini ansible/deploy-app.yml
```

### 5. Provision Infrastructure with Terraform (Phase 6)
```bash
cd terraform
terraform init
terraform validate
terraform plan
```

### 6. Start Monitoring Stack (Phase 7)
```bash
# Start Prometheus & Grafana
docker compose -f monitoring/docker-compose.monitoring.yml up -d
# Access Grafana: http://localhost:3001 (admin / admin)
# Access Prometheus: http://localhost:9090
# Application metrics: http://localhost:3000/metrics
```

### 7. Start Logging Stack (Phase 8)
```bash
docker compose -f logging/docker-compose.logging.yml up -d
# Access Kibana: http://localhost:5601
```

### 8. Run Security Scans (Phase 9)
```bash
bash security/trivy-scan.sh employee-management-app:latest
```

### 9. Blue-Green Zero-Downtime Deployment (Phase 10)
```bash
# Cut over traffic to green deployment
bash deployment-strategy/blue-green/switch.sh green

# Rollback to blue deployment
bash deployment-strategy/blue-green/switch.sh blue
```

### 10. Deploy via GitOps (Phase 11)
```bash
kubectl apply -f gitops/argocd/argocd-app.yaml
```

---

## 🔑 Demo Credentials

| Role | Username | Email | Password |
|---|---|---|---|
| **Administrator** | `admin` | `admin@techcorp.io` | `AdminPassword123!` |
| **Manager** | `manager` | `manager@techcorp.io` | `ManagerPassword123!` |
| **Employee** | `developer` | `dev@techcorp.io` | `DevPassword123!` |

---

## 📊 Summary of Evaluation Rubric Coverage

| Component | Marks | Implementation in Project |
|---|---|---|
| **Application Development** | 15 | Responsive Single-Page UI, Node.js REST API, SQLite & PostgreSQL dual database layer |
| **Git Repository Management** | 10 | Clean Git branching (`main`, `develop`), semantic commits, pull request history |
| **Jenkins CI/CD Pipeline** | 10 | `Jenkinsfile` with automatic build, test, packaging, Docker build, and smoke test |
| **Docker Implementation** | 10 | Multi-stage `Dockerfile` (Alpine ~66MB, non-root user), `docker-compose.yml` |
| **Kubernetes Deployment** | 15 | Deployment, Service, ConfigMap, Secret, PV/PVC, Scaling, Rolling Update, Rollback |
| **Ansible Automation** | 10 | Playbooks for Docker, Kubernetes, Config Management, App Deployment, and `site.yml` |
| **Terraform Infrastructure** | 10 | Modular IaC (`modules/app_infra`), Variables, Outputs, reproducible cloud architecture |
| **Monitoring & Logging** | 5 | Prometheus `/metrics`, Grafana dashboards, Fluentd, and ELK centralized logging |
| **Security Implementation** | 5 | SonarQube rules, Trivy image scan, Kubernetes RBAC, and Jenkins credentials binding |
| **GitOps / Deployment Strategy** | 5 | ArgoCD continuous sync application, Blue-Green cutover & rollback scripts |
| **Documentation** | 3 | Master `README.md`, `ARCHITECTURE.md` flowchart, and `TECHNICAL_REPORT.md` |
| **Bonus Features** | Up to +10 | Helm Chart, Horizontal Pod Autoscaler (HPA), Kubernetes Ingress, and Security Scanners |
| **Total** | **100+** | **Comprehensive Full Marks Coverage** |
