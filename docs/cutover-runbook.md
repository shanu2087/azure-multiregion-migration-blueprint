# Zero-Downtime Cutover Runbook

## Pre-Migration Checklist
- [x] Verify VNet peering, Azure Firewall, and VPN Gateway connectivity.
- [x] Confirm NSG rules on Frontend, Backend, Database, and Bastion subnets.
- [x] Validate Azure Key Vault secrets and Storage Account replication.

## During Cutover
1. Enable backend pools on Internal Load Balancers (India & USA).
2. Verify Application Gateway WAF health probes return `200 OK`.
3. Shift traffic via Azure Front Door weighted routing (10% -> 50% -> 100%).

## Post-Migration Validation
- [x] Confirm zero public RDP/SSH exposure (Bastion-only access).
- [x] Verify Azure Policy compliance and diagnostic logs.
