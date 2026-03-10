# hc-enterprise-kg-infra

Infrastructure as Code for the hc-enterprise-kg platform. Provides Docker Compose for local development, Kubernetes manifests for production, Terraform for cloud provisioning, and monitoring with Prometheus/Grafana.

## Standards

- **Docker Compose** for local full-stack development
- **Kubernetes** manifests following 12-factor app principles
- **Terraform** for cloud infrastructure (AWS/GCP)
- **Prometheus + Grafana** for observability
- **GitOps-ready** directory structure

## Architecture

```
hc-enterprise-kg-infra/
├── docker/          # Docker Compose + Dockerfiles for local dev
├── terraform/       # Cloud provisioning (AWS/GCP)
├── k8s/             # Kubernetes deployment manifests
├── monitoring/      # Prometheus + Grafana dashboards
└── .github/         # CI/CD workflows
```

## Services

| Service | Description | Port |
|---------|-------------|------|
| core | hc-enterprise-kg graph engine | 5000 |
| gateway | hc-enterprise-kg-gateway FastAPI API | 8000 |
| web | hc-enterprise-kg-web Next.js dashboard | 3000 |
| neo4j | Neo4j Community graph database | 7474 / 7687 |
| prometheus | Metrics collection | 9090 |
| grafana | Metrics visualization | 3001 |

## Local Development (Docker Compose)

```bash
# Start full stack
cd docker/
docker compose up -d

# View logs
docker compose logs -f gateway

# Tear down
docker compose down -v
```

## Kubernetes Deployment

```bash
# Apply all manifests
kubectl apply -f k8s/

# Check status
kubectl get pods -n hc-kg
```

## Terraform

```bash
cd terraform/
terraform init
terraform plan
terraform apply
```

## Integration

- **hc-enterprise-kg**: Core graph engine, built as `core` service
- **hc-enterprise-kg-gateway**: API gateway, depends on `core`
- **hc-enterprise-kg-web**: Web dashboard, depends on `gateway`
- **Neo4j**: Optional persistent graph backend (alternative to NetworkX file-based storage)
