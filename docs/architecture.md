# System Architecture

## Overview

The Fleet Vehicle Diagnostics & Telematics Platform follows a microservices architecture with edge computing capabilities.

## Architecture Diagram

*TODO: Add system architecture diagram*

## Components

### Vehicle ECU Simulator (C++)
- Simulates commercial vehicle Engine Control Unit data
- Generates realistic CAN bus messages using J1939 protocol
- Produces sensor data: engine RPM, coolant temp, oil pressure, GPS coordinates

### Edge Gateway (Python)
- Vehicle-side data collection and filtering
- Local buffering for offline scenarios
- MQTT broker integration for pub/sub messaging
- Data validation and preprocessing

### Cloud Backend (Python/Go)
- RESTful API for data ingestion
- Diagnostics processing engine
- Alert generation for fault codes
- Historical data storage with TimescaleDB

### Dashboard (React/Vue.js)
- Real-time fleet monitoring via WebSockets
- Diagnostic Trouble Code (DTC) display
- Fleet health overview with maps
- Technician diagnostic tools

## Communication Protocols

| Path | Protocol | Purpose |
|------|----------|---------|
| Simulator → Edge Gateway | MQTT | Real-time sensor data streaming |
| Edge Gateway → Backend | gRPC/REST | Batched data ingestion |
| Backend → Dashboard | WebSocket | Real-time updates |
| Dashboard → Backend | REST | User actions and queries |

## Data Flow

1. Vehicle simulator generates ECU data and CAN bus messages
2. Edge gateway collects, validates, and buffers data locally
3. Batched data is sent to the cloud backend when connectivity is available
4. Backend processes data, runs diagnostics, and generates alerts
5. Dashboard displays real-time and historical fleet data
