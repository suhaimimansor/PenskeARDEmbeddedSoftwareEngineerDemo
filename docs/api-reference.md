# API Reference

## Overview

This document describes the REST and gRPC APIs exposed by the Fleet Vehicle Diagnostics & Telematics Platform.

*TODO: Populate with API endpoints as they are developed.*

## Backend REST API

### Base URL
```
http://localhost:8000/api/v1
```

### Endpoints

#### Vehicles
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/vehicles` | List all vehicles |
| GET | `/vehicles/{id}` | Get vehicle details |
| POST | `/vehicles` | Register a new vehicle |

#### Diagnostics
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/diagnostics/{vehicle_id}` | Get diagnostics for a vehicle |
| GET | `/diagnostics/dtc/{code}` | Look up a DTC code |
| POST | `/diagnostics/alerts` | Create a diagnostic alert |

#### Telemetry
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/telemetry/ingest` | Ingest telemetry data batch |
| GET | `/telemetry/{vehicle_id}/latest` | Get latest telemetry |
| GET | `/telemetry/{vehicle_id}/history` | Get historical telemetry |

## Authentication

*TODO: Document JWT/OAuth2 authentication scheme.*
