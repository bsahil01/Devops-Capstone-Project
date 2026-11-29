# System Architecture & Flowchart
### DevOps & Automation Lab (ENSP461) - Capstone Project

---

## 1. End-to-End Pipeline Architecture Diagram

As specified in the Project Assignment (Section 3), the end-to-end pipeline flows seamlessly from the developer workstation through version control, automated testing, containerization, orchestration, and continuous observability to the end user:

```mermaid
flowchart TD
    DEV["🧑‍💻 Developer"] -->|"1. git push"| GH["🐙 GitHub Repository\n(main / develop)"]
    GH -->|"2. Webhook / SCM Poll"| JENKINS["⚙️ Jenkins CI Server\n(Jenkinsfile)"]
    
    subgraph CI["Continuous Integration (Jenkins Pipeline)"]
        B["Automatic Build\n(npm ci)"] --> T["Automatic Testing\n(21 Tests / npm test)"]
        T --> S["Security Analysis\n(SonarQube & Trivy)"]
        S --> P["Automatic Packaging\n(tar.gz Release)"]
        P --> D["Docker Image Build\n(Multi-Stage Alpine)"]
    end
    
    JENKINS --> CI
    D -->|"3. Container Registry / Local Engine"| K8S["☸️ Kubernetes Cluster\n(devops-capstone)"]
    
    subgraph ORCHESTRATION["Cloud-Native Orchestration & Infrastructure"]
        TF["🌍 Terraform\n(Infra as Code)"] -.->|"Provisions"| K8S
        ANS["📜 Ansible\n(Config Management)"] -.->|"Configures"| K8S
        ARGO["🐙 ArgoCD (GitOps)"] -->|"Continuous Sync & Reconcile"| K8S
    end
    
    K8S -->|"4. Metrics Scrape (/metrics)"| MON["📊 Monitoring\n(Prometheus + Grafana)"]
    K8S -->|"5. Log Forwarding (JSON)"| LOG["📝 Centralized Logging\n(Fluentd / ELK Stack)"]
    
    K8S -->|"6. HTTP / NodePort (Port 3000 / 30080)"| USER["👥 End User / Web Browser"]
    MON -->|"Dashboards & Alerts"| ADMIN["🛡️ DevOps Admin"]
    LOG -->|"Search & Analytics"| ADMIN
```

---

## 2. Kubernetes Cluster Topology Diagram

```mermaid
graph TD
    subgraph K8S_CLUSTER["Kubernetes Cluster (Namespace: devops-capstone)"]
        ING["Ingress Controller\n(employee.local)"] --> SVC["Service: employee-app-service\n(NodePort: 30080)"]
        
        SVC --> POD1["Pod: employee-app-1\n(Port: 3000)"]
        SVC --> POD2["Pod: employee-app-2\n(Port: 3000)"]
        
        POD1 --> DB_SVC["Service: postgres-service\n(ClusterIP: 5432)"]
        POD2 --> DB_SVC
        
        DB_SVC --> DB_POD["Pod: postgres-1\n(PostgreSQL 16)"]
        DB_POD --> PVC["PersistentVolumeClaim\n(postgres-pvc: 5Gi)"]
        PVC --> PV["PersistentVolume\n(HostPath / Local Storage)"]
        
        CM["ConfigMap\n(app-config)"] -.->|Env| POD1
        CM -.->|Env| POD2
        SEC["Secret\n(app-secrets)"] -.->|Credentials| POD1
        SEC -.->|Credentials| POD2
        SEC -.->|Credentials| DB_POD
        
        HPA["HorizontalPodAutoscaler\n(Target: CPU 70%, Min: 2, Max: 10)"] -.->|Autoscales| POD1
    end
```

---

## 3. Component Interaction Matrix

| Phase | Component | Role & Functionality |
|---|---|---|
| **Phase 1** | **Git & GitHub** | Source code management, semantic commit history, and branching strategy (`main`, `develop`). |
| **Phase 2** | **Jenkins CI** | Automated build (`npm ci`), test (`npm test`), packaging (`package.sh`), and artifact archiving. |
| **Phase 3** | **Docker & Docker Compose** | Multi-stage image build (`node:22-alpine`, non-root user, ~66MB) and local multi-container orchestration. |
| **Phase 4** | **Kubernetes** | Declarative orchestration: Deployment, Service, ConfigMap, Secret, PersistentVolume, Scaling, and Rolling Updates. |
| **Phase 5** | **Ansible** | Automated configuration management and playbooks for Docker, K8s, App, and Security hardening. |
| **Phase 6** | **Terraform** | Reproducible Infrastructure as Code (IaC) utilizing Variables, Outputs, and reusable Modules. |
| **Phase 7** | **Prometheus & Grafana** | Metrics collection (`/metrics`), container health monitoring, and interactive Grafana dashboards. |
| **Phase 8** | **Fluentd & ELK Stack** | Structured JSON log aggregation collecting application, container, and cluster logs. |
| **Phase 9** | **DevSecOps** | SonarQube static analysis, Trivy image vulnerability scanning, K8s RBAC, and secure credentials. |
| **Phase 10** | **Blue-Green Strategy** | Zero-downtime deployment mechanism with live service selector switching and instant rollback. |
| **Phase 11** | **GitOps (ArgoCD)** | Continuous reconciliation of cluster state directly from the GitHub repository source of truth. |
