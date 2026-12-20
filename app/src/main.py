from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(title="Azure AIOps Incident Triage API", version="1.0.0")

class IncidentAlert(BaseModel):
    service: str
    severity: str
    message: str

@app.get("/health")
def health():
    return {"status": "healthy", "domain": "aiops"}

@app.post("/api/v1/triage")
def triage(alert: IncidentAlert):
    return {
        "service": alert.service,
        "recommended_runbook": "restart-unhealthy-pod",
        "auto_remediation": alert.severity.lower() != "sev0"
    }
