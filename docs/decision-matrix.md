# Migration Decision Matrix

| Tier / Component | Target Azure Service | Region Scope | Strategy |
| :--- | :--- | :--- | :--- |
| Global Edge | Azure Front Door | Global | Active-Active DNS & Geo-Routing |
| Regional Ingress | Application Gateway + WAF_v2 | India & USA | Re-platform with OWASP 3.2 |
| Frontend Tier | 2x Frontend VMs + ILB | India & USA | Lift & Shift behind ILB |
| Backend Tier | 2x Backend VMs | India & USA | NSG-isolated private subnet |
| Database Tier | Database VM | India & USA | Private subnet + Key Vault secrets |
| Admin Access | Azure Bastion | India & USA | Zero-trust browser-based RDP/SSH |
