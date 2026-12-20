# Azure Enterprise AIOps Landing Zone

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.9.0-623CE4?logo=terraform)
![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure)
![Security](https://img.shields.io/badge/Security-SAST%20%7C%20SCA%20%7C%20DAST-success)

Production Azure AIOps platform integrating Azure OpenAI (`Cognitive Account`), Log Analytics, Monitor Action Groups for automated triage, and an AIOps Incident Triage API.

## Architecture

```mermaid
flowchart LR
    GHA[GitHub Actions / ADO] -->|OIDC| TF[Terraform]
    TF --> RG[rg-aiops-prod-eus2-001]
    RG --> AOAI[aoai-aiops-prod-eus2-001<br/>Azure OpenAI S0]
    RG --> LAW[law-aiops-prod-eus2-001]
    RG --> AG[ag-aiops-triage-prod]
    GHA -->|SAST/SCA/DAST| APP[AIOps Triage API]
```

## Zero-Trust & Compliance Baseline

| Control | Standard | Implementation |
|---|---|---|
| Log Retention | CIS Azure 5.1 | `retention_in_days = 90` |
| Automated Triage | AIOps Best Practice | Action Group + Triage API runbook routing |
| Governance Tags | CAF | Mandatory `ManagedBy`, `Environment`, `CostCenter`, `Owner` |

## Repository Structure

```text
├── .github/workflows/
│   ├── infra-cicd.yml          # Terraform fmt/validate, tfsec, checkov, OIDC plan/apply
│   └── app-cicd.yml            # pytest, bandit, semgrep, pip-audit, trivy, deploy, OWASP ZAP
├── pipelines/
│   ├── azure-pipelines-infra.yml
│   └── azure-pipelines-app.yml
├── infra/
│   ├── environments/
│   │   ├── dev/
│   │   └── prod/
│   └── modules/
└── app/                        # Hardened non-root FastAPI microservice + Dockerfile + tests
```
