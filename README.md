# AI Supply Chain Control Tower (SCCT)

An enterprise-grade, cognitive **AI Supply Chain Control Tower** providing end-to-end (E2E) multi-tier visibility, predictive disruption detection, digital twin What-If simulation, and autonomous prescriptive execution.

---

## Architecture Overview

```
                      +---------------------------------------+
                      |   Interactive Command Center (React)   |
                      |   - Global Geospatial Digital Twin    |
                      |   - Disruption Triage & RCA Feed      |
                      |   - What-If Scenario Simulator        |
                      |   - Multi-Echelon Demand Sensing Area |
                      |   - Natural Language AI Copilot       |
                      +-------------------+-------------------+
                                          | REST / WebSockets
                                          v
                      +---------------------------------------+
                      |       FastAPI Backend Engine          |
                      |   - Agentic Triage & RCA Attributor   |
                      |   - Multi-Objective Optimizer (Cost,  |
                      |     Delay, Scope 3 Carbon, OTIF)      |
                      |   - 14-Day Demand Sensing ML Forecast |
                      |   - ERP Write-Back Payload Generator  |
                      +-------------------+-------------------+
                                          |
                      +-------------------+-------------------+
                      |      Data Layer & Network Graph       |
                      |   - Nodes (Suppliers, Ports, Plants)  |
                      |   - Corridors (Ocean, Air, Rail, Road)|
                      |   - Real-Time Shipments & Telematics  |
                      +---------------------------------------+
```

---

## Core Capabilities & SCOR Model Use Cases

1. **PLAN (Demand Sensing & Dynamic Buffer Management)**:
   - Ingests macroeconomic trends, point-of-sale signals, and promotional lifts.
   - Computes probabilistic forecasts with P10, P50, and P90 confidence intervals.
   - Dynamic safety stock calculation across Central (CDC) and Regional (RDC) distribution centers.

2. **SOURCE (Multi-Tier Supplier Risk Intelligence)**:
   - Maps Tier-1, Tier-2, and Tier-3 supplier dependencies (e.g. semiconductor foundries and chemical precursors).
   - Monitors lead-time drift and supplier yield anomalies before shortages impact final assembly.

3. **MAKE (Manufacturing & Capacity Optimization)**:
   - Synchronizes shop floor assembly capacity with incoming component shipments.
   - Calculates runout days remaining (e.g., Austin Giga Assembly) to prevent production halt.

4. **DELIVER (Logistics & Multimodal Orchestration)**:
   - Real-time GPS and AIS tracking across ocean container vessels, air cargo charters, intermodal freight rail, and linehaul road trucking.
   - Dynamic port congestion monitoring and anchorage dwell-time alerts (e.g. Long Beach berths).

5. **EXCEPTION TRIAGE & DIGITAL TWIN SIMULATION**:
   - **Cognitive Root Cause Analysis (RCA)**: Automatically correlates weather anomalies, port strikes, and upstream yield drops.
   - **What-If Scenario Simulator**: Stress-tests external variables (port delays, air freight expediting percentage, supplier capacity shocks, demand surges) to plot trade-off curves for **Total Cost vs. Delay vs. Carbon vs. OTIF**.
   - **Human-in-the-Loop (HITL) Prescriptive Execution**: Generates one-click authorized ERP/TMS write-back payloads (compatible with SAP S/4HANA and Manhattan WMS).

---

## Directory Structure

```
AI Supply Chain Control Tower/
├── backend/
│   ├── app.py                      # FastAPI server with REST endpoints & Copilot logic
│   ├── models/schemas.py           # Pydantic domain models (Nodes, Lanes, Shipments, Disruptions)
│   ├── engine/
│   │   ├── agentic_triage.py       # Multi-agent cognitive RCA & mitigation solver
│   │   └── demand_sensing.py       # Probabilistic demand forecasting & anomaly engine
│   ├── requirements.txt            # Python dependencies
│   └── powershell.bat              # Environment wrapper
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── GlobalMap.jsx       # Geospatial interactive network map (Leaflet)
│   │   │   ├── DisruptionFeed.jsx  # Active incident triage & 1-click ERP approval
│   │   │   ├── WhatIfSimulator.jsx # Digital twin scenario builder & trade-off curves
│   │   │   ├── InventoryMatrix.jsx # Multi-echelon stock health & demand forecasting
│   │   │   ├── CopilotChat.jsx     # Conversational AI Supply Chain Copilot
│   │   │   ├── KpiHeader.jsx       # Real-time OTIF, At-Risk Value & MTTD/MTTR bar
│   │   │   └── ShipmentDrawer.jsx  # Slide-out telematics & BOM detail inspector
│   │   ├── data/mockData.js        # Seed supply chain graph and telemetry
│   │   ├── App.jsx                 # Master application controller
│   │   ├── index.css               # Tailwind directives & control room themes
│   │   └── main.jsx                # React 19 entry point
│   ├── package.json
│   ├── vite.config.js
│   └── tailwind.config.js
└── README.md
```

---

## How to Run

### 1. Launch Frontend (UI Command Center)
```powershell
cd frontend
npm run dev
```
Open your browser at: `http://localhost:5173`

### 2. (Optional) Launch Python FastAPI Backend
```powershell
cd backend
pip install -r requirements.txt
python -m uvicorn app:app --reload --port 8000
```
API Documentation will be available at: `http://localhost:8000/docs`

> **Note**: The frontend is architected with a dual-mode engine. It connects automatically to the FastAPI backend when running, and gracefully falls back to local real-time simulation if running standalone!
