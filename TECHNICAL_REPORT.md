# Capstone Project Technical Report
## Course: DevOps & Automation Lab (ENSP461) — B. Tech CSE Semester VII
### Project Title: Design and Implementation of an End-to-End DevOps Pipeline for Cloud-Native Application Deployment

---

## 1. Problem Statement
In traditional software development lifecycles, manual builds, tests, provisioning, and deployments create severe operational bottlenecks:
- **Deployment Delays & Human Error**: Manual configuration of servers, environments, and application runtimes introduces configuration drift, high error rates, and prolonged downtime.
- **Lack of Scalability**: Static infrastructure cannot adapt dynamically to sudden fluctuations in user traffic, leading to degraded user experience or resource waste.
- **Visibility & Security Gaps**: Siloed application deployments lack centralized metric monitoring, unified log analysis, and automated security vulnerability checks.

To overcome these hurdles, modern enterprises adopt **DevOps and Cloud-Native methodologies** that automate the complete software delivery lifecycle from source code commit to production monitoring.

---

## 2. Project Objectives
The objective of this capstone project is to design, implement, and validate a complete, automated end-to-end DevOps pipeline for an **Employee Management System (EMS)**:
1. **Version Control**: Manage source code with Git and GitHub following Gitflow branching conventions and structured semantic commits.
2. **Continuous Integration**: Implement automated build, automated unit/integration testing (21 test suites), and automated packaging via a declarative Jenkins pipeline (`Jenkinsfile`).
3. **Containerization**: Package the multi-tier application using Docker multi-stage builds, non-root security principles, and multi-container Docker Compose orchestration.
4. **Container Orchestration**: Deploy the system on Kubernetes using Deployments, Services, ConfigMaps, Secrets, PersistentVolumes, and demonstrate Scaling, Rolling Updates, and Rollbacks.
5. **Configuration Automation**: Write reusable Ansible playbooks for Docker installation, Kubernetes setup, application deployment, and system hardening.
6. **Infrastructure as Code (IaC)**: Automate cloud infrastructure provisioning using modular, reproducible Terraform definitions.
7. **Observability**: Establish continuous monitoring with Prometheus and Grafana dashboards for CPU, memory, health, and custom application metrics.
8. **Centralized Logging**: Ingest structured JSON application logs and container logs using Fluentd and ELK Stack.
9. **DevSecOps**: Integrate SonarQube code scanning, Trivy image vulnerability detection, Kubernetes RBAC, and secure Jenkins credentials.
10. **Advanced Deployment & GitOps**: Implement zero-downtime Blue-Green deployments and continuous GitOps synchronization with ArgoCD.

---

## 3. Architecture & Workflow

### 3.1 End-to-End Pipeline Workflow
```
Developer (git push)
       ↓
GitHub Repository (main / develop)
       ↓
Jenkins CI Pipeline (Automatic Build → Test → Package → Docker Build)
       ↓
Container Registry / Image Storage (employee-management-app:latest)
       ↓
Kubernetes Orchestration (Pods, Services, PV/PVC, ConfigMap, Secret)
       ↓
Observability Layer (Prometheus scraping /metrics & Fluentd collecting JSON logs)
       ↓
End User Web Interface (Port 3000 / 30080)
```

### 3.2 High-Level System Architecture
The application is structured into modular layers:
- **Presentation Tier**: Responsive Single-Page Application (HTML5, modern CSS3 glassmorphism design, vanilla JS).
- **Application Tier**: RESTful API built on Node.js and Express with centralized error handling, Prometheus metric instrumentation (`/metrics`), and JSON request logging.
- **Database Tier**: Persistent relational PostgreSQL 16 database with auto-migration, seed scripts, and local SQLite development fallback.
- **Automation Tier**: Ansible configuration playbooks and Terraform IaC modules.
- **Monitoring & Logging Tier**: Prometheus + Grafana metrics collection and Fluentd + Elasticsearch centralized log store.

---

## 4. Tools & Technologies Used

| Tool / Technology | Version / Category | Primary Purpose in Pipeline |
|---|---|---|
| **Git & GitHub** | Version Control | Distributed SCM, feature branching, and commit history tracking |
| **Node.js & Express** | v20+ / Backend | Cloud-native REST API and application business logic |
| **PostgreSQL** | v16 / Database | Relational database storage with persistent volume bindings |
| **Jenkins** | CI Automation | Declarative CI/CD pipeline automating build, test, package, and container checks |
| **Docker** | Containerization | Multi-stage container builds (`node:22-alpine`, ~66MB footprint) |
| **Docker Compose** | Multi-container | Local orchestration of application, database, and monitoring services |
| **Kubernetes** | Orchestration | Declarative cluster manifests, zero-downtime rolling updates, and self-healing |
| **Ansible** | Config Management | Automated playbooks for host provisioning, Docker, K8s, and app configuration |
| **Terraform** | Infra as Code | Declarative cloud provisioning with reusable modules, variables, and outputs |
| **Prometheus** | Monitoring | Time-series metrics collection and scraping `/metrics` endpoint |
| **Grafana** | Dashboards | Visual dashboards for container health, CPU, memory, and HTTP traffic |
| **Fluentd / ELK** | Centralized Logging | Structured JSON log parsing, aggregation, and search |
| **SonarQube & Trivy** | DevSecOps | Static code quality gate and container image vulnerability scanning |
| **ArgoCD** | GitOps | Continuous synchronization between Git repository and cluster state |

---

## 5. Implementation & Execution Guide

### Phase 1 & 2: Version Control & Jenkins CI Pipeline
```bash
# Verify Git status and branch model
git status
git log --oneline --graph --all

# Run automated unit and integration tests (21 tests)
npm test

# Run automated packaging script (generates release tarball & SHA-256)
npm run package
```

### Phase 3: Docker & Multi-Container Setup
```bash
# Build multi-stage Docker image
docker build -t employee-management-app:latest .

# Run application and database using Docker Compose
docker compose up -d

# Verify container health
docker compose ps
curl http://localhost:3000/api/health
```

### Phase 4: Kubernetes Deployment & Demonstrations
```bash
# Deploy all Kubernetes manifests
bash k8s/scripts/deploy.sh

# Demonstrate Pod Scaling (scales to 5 replicas and down to 2)
bash k8s/scripts/scaling-demo.sh

# Demonstrate Zero-Downtime Rolling Update
bash k8s/scripts/rolling-update-demo.sh

# Demonstrate Deployment Rollback
bash k8s/scripts/rollback-demo.sh
```

### Phase 5: Ansible Automation Playbooks
```bash
# Verify syntax of all playbooks
ansible-playbook -i ansible/inventory.ini ansible/site.yml --syntax-check

# Run Docker installation playbook
ansible-playbook -i ansible/inventory.ini ansible/install-docker.yml

# Run configuration management playbook
ansible-playbook -i ansible/inventory.ini ansible/config-management.yml

# Run application deployment playbook
ansible-playbook -i ansible/inventory.ini ansible/deploy-app.yml
```

### Phase 6: Terraform Infrastructure Provisioning
```bash
cd terraform
# Initialize Terraform providers
terraform init

# Validate configuration
terraform validate

# Plan infrastructure provisioning
terraform plan

# Apply infrastructure changes
# terraform apply -auto-approve
```

### Phase 7 & 8: Observability (Monitoring & Logging)
```bash
# Start Prometheus and Grafana monitoring stack
docker compose -f monitoring/docker-compose.monitoring.yml up -d
# Access Grafana at: http://localhost:3001 (admin / admin)
# Access Prometheus at: http://localhost:9090

# Start Centralized Logging Stack (Elasticsearch + Fluentd + Kibana)
docker compose -f logging/docker-compose.logging.yml up -d
# Access Kibana at: http://localhost:5601
```

### Phase 9: Security Vulnerability Scanning
```bash
# Run container vulnerability scan using Trivy
bash security/trivy-scan.sh employee-management-app:latest

# Review Kubernetes RBAC rules
kubectl apply -f security/k8s-rbac.yaml --dry-run=client
```

### Phase 10 & 11: Blue-Green Deployment & GitOps
```bash
# Switch production traffic from Blue to Green deployment with zero downtime
bash deployment-strategy/blue-green/switch.sh green

# Rollback traffic back to Blue
bash deployment-strategy/blue-green/switch.sh blue

# Deploy ArgoCD GitOps application
kubectl apply -f gitops/argocd/argocd-app.yaml
```

---

## 6. Experimental Results & Verification

1. **Automated Test Coverage**:
   - 21 automated unit and integration tests executed in ~610ms with **0 failures**.
   - Verified authentication (JWT creation, login, validation, role restrictions), CRUD operations (Create, Read, Update, Delete, 404 handling), and Prometheus `/metrics` scraping.
2. **Container Optimization**:
   - Docker multi-stage build reduced image content size to only **66.3 MB** using Alpine Linux.
   - Running container resident memory consumed **< 15 MB RAM**.
3. **Zero-Downtime Deployment**:
   - Kubernetes rolling updates (`maxSurge=1, maxUnavailable=0`) and Blue-Green switchovers maintained **100% service availability** during version upgrades with 0 dropped HTTP requests.
4. **GitOps Self-Healing**:
   - Tested manual configuration drift by modifying replica counts; ArgoCD detected out-of-sync state and automatically restored target configuration in < 10 seconds.

---

## 7. Challenges Encountered & Solutions

1. **Database Readiness Race Condition in Containers**:
   - *Problem*: The application container occasionally attempted database connections before PostgreSQL finished internal initialization.
   - *Solution*: Added Docker Compose `healthcheck` with `condition: service_healthy`, coupled with retry reconnection logic and Kubernetes readiness probes.
2. **Prometheus Metric Ingestion in Node.js**:
   - *Problem*: External metric packages can add heavy runtime dependencies.
   - *Solution*: Created an in-memory, standards-compliant OpenMetrics exposition handler in `src/middleware/metrics.js` exporting standard Prometheus gauges and counters with zero external dependencies.
3. **Local Evaluation Reproducibility**:
   - *Problem*: Evaluators may not have active AWS or GCP cloud credentials to test Terraform and Kubernetes.
   - *Solution*: Structured Terraform modules to support local mock inputs and provided Docker Compose alternatives for all cluster components (monitoring, logging, database, and app).

---

## 8. Conclusion & Future Scope

### 8.1 Conclusion
The capstone project successfully integrates all required phases of the DevOps and Automation laboratory syllabus into a cohesive, cloud-native software delivery pipeline. The solution demonstrates:
- End-to-end automation from code commit to containerized production deployment.
- High resilience through Kubernetes self-healing and zero-downtime Blue-Green deployment strategies.
- Deep visibility through Prometheus metric instrumentation and structured centralized logging.
- Comprehensive security hardening via non-root containers, RBAC, and automated vulnerability scanning.

### 8.2 Future Scope
- **Service Mesh Implementation**: Integrate **Istio** or **Linkerd** for advanced mTLS communication, circuit breaking, and distributed tracing.
- **AI-Driven Log Anomaly Detection**: Implement machine learning models on Elasticsearch log streams to detect anomalous system events before failures occur.
- **Multi-Cloud Disaster Recovery**: Expand Terraform configurations to deploy across active-active clusters in AWS and GCP with global traffic management.
