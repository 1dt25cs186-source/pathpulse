# SafeMap: Safety-Aware Navigation & Route Risk Evaluation System

> **A 100% Software-Based Desktop Engineering Application for PBL Project Work Phase 1**  
> **Institution:** Dayananda Sagar Academy of Technology and Management (DSATM)  
> **Department:** Department of Computer Science & Engineering  
> **Subject Code:** BCS306 • Academic Year 2026–27  
> **Section:** CSE 3C • **Group No:** C3  
> **Project Guide:** Dr. Kavitha C  

---

## 👥 Team Members

| Name | USN | Role & Contributions |
| :--- | :--- | :--- |
| **Goswami Meghavi** | `1DT25CS103` | Route Navigation Algorithms & Multi-Factor Scoring Architecture |
| **Nikhil S Shetty** | `1DT25CS186` | JavaFX Desktop UI, Car Radar Scope & Visual Map Rendering |
| **Misba Mehaboob** | `1DT25CS161` | SQLite JDBC Database Layer, Transactions & Saved Corridors |
| **Mowlya** | `1DT25CS171` | Incident Reporting Subsystem, Safety Testing & SOS Alert Dispatch |

---

## 🧭 Project Concept & Central Question

Traditional navigation engines optimize solely for distance, estimated travel time, and vehicular traffic congestion. A route that saves 2 or 3 minutes may divert commuters into poorly lit alleys, unmonitored railway underpasses, or deserted dead-ends.

SafeMap answers the critical commuter question:

$$\textbf{“How safely can I get there?”}$$

SafeMap evaluates and contrasts route alternatives by balancing travel efficiency with multi-factor environmental and behavioral safety indicators.

> [!IMPORTANT]
> **100% Software Engineering Architecture:**  
> SafeMap is strictly software-based. It requires **no custom hardware development**, Arduino boards, Raspberry Pis, or custom physical sensors. Any camera intelligence refers to software API integration with public municipal smart-city feeds (e.g. Bangalore Traffic Police BTP surveillance networks).

---

## 📐 Multi-Factor Safety Scoring Algorithm

The safety score $S(e)$ for each route stretch/segment is calculated using the weighted equation:

$$S(e) = \alpha \cdot L(e) + \beta \cdot A(e) + \gamma \cdot V(e) - \delta \cdot I(e)$$

Where:
* **$L(e) \in [0, 100]$ — Street Illumination Factor:** Evaluates ambient and streetlight fixtures (`WELL_LIT` = 95, `PARTIALLY_LIT` = 65, `POORLY_LIT` = 30, `UNLIT` = 10).
* **$A(e) \in [0, 100]$ — Footfall & Pedestrian Activity Factor:** Measures natural bystander presence and open storefronts (`HIGH` = 90, `MODERATE` = 75, `LOW` = 45, `DESERTED` = 15).
* **$V(e) \in [0, 100]$ — Car Radar Proximity Factor:** Inverse of nearby vehicle risk ($100 - \text{Risk}$), tracking distance, speed, and lingering/trailing behavior.
* **$I(e) \in [0, 100]$ — Community Incident Deduction:** Historical and community hazard logs with severity penalties.
* **Weights ($\alpha, \beta, \gamma, \delta$):**
  * $\alpha = 0.40$ (Lighting)
  * $\beta = 0.30$ (Activity)
  * $\gamma = 0.30$ (Vehicle Proximity)
  * $\delta = 0.50$ (Incident Deduction Multiplier)
  * Configurable via the in-app Settings screen.

Route composite scores are computed via **distance-weighted averaging**:

$$S_{\text{route}} = \frac{\sum_{i} \text{Length}_i \cdot S_i}{\sum_{i} \text{Length}_i}$$

---

## 🛠️ Technology Stack (Java Only)

* **Programming Language:** Java 21+ (`Oracle JDK 26.0.2.1` verified)
* **Frontend GUI:** JavaFX (Controls, Graphics, FXML, 2D Canvas rendering)
* **Local Storage / Database:** Embedded SQLite (`safemap.db`)
* **Data Connectivity:** SQLite JDBC (`sqlite-jdbc:3.45.2.0`)
* **Build System:** Apache Maven (`3.9.8`)
* **Testing:** JUnit Jupiter 5 (`5.10.2`)
* **Serialization:** Google Gson (`2.10.1`)

---

## 📦 Application Modules

1. **Module 0 — Core Foundation & Schema (`com.safemap.database`):**
   * SQLite embedded database manager with WAL journal mode.
   * Tables: `user_preferences`, `incident_records`, `saved_routes`, `route_segments`.
2. **Module 1 — Model & Domain Entities (`com.safemap.model`):**
   * `GeoPoint` (Haversine formula & bearing calculations), `Route`, `RouteSegment`, `SafetyWeights`, `SafetyScoreBreakdown`, `VehicleIndicator`, `IncidentRecord`.
3. **Module 2 — Repository Layer (`com.safemap.repository`):**
   * `IncidentRepository`, `RouteRepository`, `UserPreferenceRepository`.
4. **Module 3 — Algorithm & Service Layer (`com.safemap.service`):**
   * `SafetyScoringService`, `RouteNavigationService`, `RadarTrackingService`, `IncidentService`, `BenchmarkRouteSeeder`.
5. **Module 4 — Graphical User Interface (`com.safemap.ui`):**
   * **Dashboard View:** Situational awareness KPI cards, quick corridor launcher, one-touch SOS beacon.
   * **Route Planner View:** Visual interactive canvas map, side-by-side alternative route comparison (Safest vs Fastest vs Balanced), segment breakdown table.
   * **Car Radar View:** 360° circular radar with concentric 50m, 100m, 150m range rings, animated sweep cone, trailing pattern detection.
   * **Hazard & SOS View:** Community hazard submission form, SQLite hazard feed, simulated SMS/dispatch telemetry.
   * **Saved Routes View:** Inspect and manage saved corridors from SQLite.
   * **Settings View:** Dynamic formula weight sliders, personal emergency contacts, and DSATM attribution.

---

## 🚀 How to Run the Application

### Option 1: One-Click Launcher (Windows)
Double-click `run-safemap.bat` inside the `SafeMap` folder.

### Option 2: Run Executable Standalone JAR
```powershell
java -jar target/safemap-core-1.0.0-SNAPSHOT-standalone.jar
```

### Option 3: Run via Maven JavaFX Runner
```powershell
.\mvn.cmd javafx:run
```

### Option 4: Run Tests
```powershell
.\mvn.cmd test
```

---

## 🗺️ Benchmark Test Corridors (Bangalore)

1. **DSATM Kanakapura Road Corridor:**
   * Origin: *DSATM Campus (Kanakapura Road)*
   * Destination: *Banashankari Metro Station*
   * **Safest Recommended Route (88.0/100 - Grade A):** Arterial NH 948 along Namma Metro Green Line. 6.2 km, well-lit, continuous footfall.
   * **Fastest Shortcut (48.0/100 - Grade D):** Yelachenahalli Railway Culvert cut. Saves 2 minutes, but unlit and flagged with 2 reported harassment incidents.
   * **Balanced Alternative (74.0/100 - Grade B):** Vajarahalli Market Connecting Road. 6.0 km.
2. **Silk Board to Koramangala Corridor:**
   * Hosur Main Road & 80 Feet Boulevard (Safest: 86.0) vs. Madiwala Alley Cut (Fastest: 52.0).
3. **MG Road to Indiranagar Corridor:**
   * Old Airport Road & 100ft Promenade (Safest: 91.0) vs. Defense Colony Cut (Fastest: 62.0).
