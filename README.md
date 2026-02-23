# Fleet Vehicle Diagnostics & Telematics Platform

An Advanced Remote Diagnostics (ARD) system for commercial fleet vehicles — demonstrating embedded systems development, containerization, Kubernetes deployment, vehicle diagnostics simulation, and IoT integration.

## Overview

This project simulates a full-stack fleet diagnostics platform inspired by Penske Truck Leasing's Advanced Remote Diagnostics initiative. It showcases:

- **Embedded Systems** — C++ vehicle ECU simulator with CAN bus protocol simulation
- **Edge Computing** — Python-based vehicle-side gateway with offline buffering
- **Cloud Backend** — RESTful APIs for data ingestion, diagnostics processing, and alerting
- **Real-Time Dashboard** — Web-based fleet monitoring with live telemetry
- **DevOps & Orchestration** — Docker containers deployed to Kubernetes with CI/CD

## Architecture

```
┌─────────────────┐     MQTT/gRPC     ┌─────────────────┐     REST/gRPC     ┌─────────────────┐
│  Vehicle ECU    │ ───────────────►  │  Edge Gateway   │ ──────────────►  │  Cloud Backend  │
│  Simulator (C++)│                   │  (Python)       │                   │  (Python/Go)    │
└─────────────────┘                   └─────────────────┘                   └────────┬────────┘
                                                                                     │
                                                                                     ▼
                                                                            ┌─────────────────┐
                                                                            │  Dashboard      │
                                                                            │  (React/Vue.js) │
                                                                            └─────────────────┘
```

### Components

| Service | Language | Description |
|---------|----------|-------------|
| **Vehicle Simulator** | C++/Python | Simulates ECU data, sensor readings, GPS, and CAN bus messages |
| **Edge Gateway** | Python | Collects, filters, and buffers vehicle data at the edge |
| **Cloud Backend** | Python/Go | Data ingestion API, diagnostics engine, alert generation |
| **Dashboard** | React/Vue.js | Real-time fleet monitoring, DTC display, technician tools |

### Infrastructure

- **Containerization:** Docker with multi-stage builds
- **Orchestration:** Kubernetes (Helm charts, HPA, service mesh)
- **CI/CD:** GitHub Actions
- **Monitoring:** Prometheus, Grafana, OpenTelemetry
- **Database:** PostgreSQL with TimescaleDB extension

## Technology Stack

| Category | Technologies |
|----------|-------------|
| Languages | C++17, Python 3.11+, Go, JavaScript/TypeScript |
| Protocols | CAN bus (J1939), MQTT, gRPC, REST, WebSockets |
| Containers | Docker, Docker Compose, Kubernetes, Helm |
| Databases | PostgreSQL/TimescaleDB, Redis, SQLite |
| Monitoring | Prometheus, Grafana, OpenTelemetry, Jaeger |
| CI/CD | GitHub Actions, ArgoCD |
| Frontend | React.js or Vue.js, Chart.js, Leaflet/OpenStreetMap |

## Project Structure

```
PenskeARDEmbeddedEngineerDemo/
├── README.md
├── WORKSPACE-PLAN.md
├── docs/                        # Documentation & diagrams
├── vehicle-simulator/           # C++ ECU simulator
├── edge-gateway/                # Python edge service
├── backend/                     # Backend APIs & diagnostics engine
├── dashboard/                   # Web frontend
├── kubernetes/                  # K8s manifests & Helm charts
├── ci-cd/                       # CI/CD workflows
├── scripts/                     # Utility scripts
└── docker-compose.yml           # Local development
```

## Getting Started

### Prerequisites

- Docker & Docker Compose
- Kubernetes cluster (minikube or k3s for local development)
- C++17 compiler (GCC 9+ or Clang 10+)
- Python 3.11+
- Node.js 18+
- CMake 3.20+

### Quick Start

```bash
# Clone the repository
git clone git@github.com:suhaimimansor/PenskeARDEmbeddedSoftwareEngineerDemo.git
cd PenskeARDEmbeddedSoftwareEngineerDemo

# Start all services locally
docker-compose up -d

# Access the dashboard
open http://localhost:3000
```

### Development Setup

```bash
# Vehicle Simulator (C++)
cd vehicle-simulator
mkdir build && cd build
cmake .. && make

# Edge Gateway (Python)
cd edge-gateway
python -m venv venv && source venv/bin/activate
pip install -r requirements.txt

# Backend
cd backend
python -m venv venv && source venv/bin/activate
pip install -r requirements.txt

# Dashboard
cd dashboard
npm install && npm run dev
```

## Key Features

- **CAN Bus Simulation** — Realistic J1939 protocol messages for heavy-duty vehicles
- **Diagnostic Trouble Codes (DTCs)** — Generation, detection, and alerting
- **Edge Computing** — Local data processing with offline buffering
- **Predictive Maintenance** — Basic ML-based anomaly detection
- **Fleet Visualization** — Real-time maps, charts, and health dashboards
- **Kubernetes-Native** — Fully orchestrated with Helm charts and autoscaling

## Skills Demonstrated

| Domain | Skills |
|--------|--------|
| Embedded Systems | C++ programming, CAN bus protocols, sensor integration |
| Software Engineering | Python, microservices, API design, testing |
| Vehicle Systems | J1939, DTCs, ECU communication, telematics |
| DevOps | Docker, Kubernetes, CI/CD, monitoring |
| Data Engineering | Time-series data, ETL pipelines, database design |
| Cloud/Edge | Edge computing patterns, offline-first design |

## Roadmap

- [x] Project planning and architecture design
- [ ] Phase 1: Vehicle simulator (C++ with CAN bus)
- [ ] Phase 2: Containerization (Docker)
- [ ] Phase 3: Edge gateway development
- [ ] Phase 4: Backend services
- [ ] Phase 5: Kubernetes deployment
- [ ] Phase 6: Monitoring & observability
- [ ] Phase 7: Dashboard & visualization
- [ ] Phase 8: CI/CD pipeline
- [ ] Phase 9: Advanced features (ML, security)
- [ ] Phase 10: Documentation & presentation

## Disclaimer

This project is provided **strictly for demonstration and educational purposes only**. It is not intended for production use, commercial deployment, or integration into any safety-critical, vehicle, or fleet management system.

The author makes no warranties, express or implied, regarding the accuracy, completeness, reliability, or suitability of this code for any purpose. Use of this code is entirely at your own risk.

**The author shall not be held liable for any damages, losses, claims, or consequences — direct, indirect, incidental, or otherwise — arising from the use, misuse, or inability to use this code or any derivative works.**

By using or referencing this project, you acknowledge and agree to this disclaimer.

## License

This project is for demonstration purposes only and is not licensed for production use.

## Author

Suhaimi Mansor
