# Final Labs Short Notes (Copy/Paste for Word)

## Core Kubernetes
### Nodes
- Learned node inspection (`get`, `describe`, `jsonpath`) for capacity and runtime metadata.
- Key outcome: can map workload pressure and node architecture quickly.

### Pods
- Deployed/inspected pods, ran `logs` and `exec`, tested pod-to-pod traffic.
- Key outcome: observed restart behavior and Kubernetes self-healing basics.

### Services
- Built ClusterIP/NodePort/LoadBalancer routing with selector-based backends.
- Key outcome: validated endpoint behavior for zero-match and multi-match selectors.

### Deployments
- Used declarative scaling, rolling updates, rollback, and ReplicaSet tracking.
- Key outcome: implemented blue-green traffic switch via service selector.

## Application Modelling
### ConfigMaps
- Applied env + file configuration and verified precedence.
- Key outcome: externalized runtime config and validated in-container values.

### Secrets
- Modeled sensitive settings separately from app images/manifests.
- Key outcome: secure config injection via secrets.

### PersistentVolumes
- Used StatefulSet/PVC storage model for durable data.
- Key outcome: data survives pod recreation.

### Namespaces
- Applied logical isolation and environment scoping.
- Key outcome: cleaner operations and policy boundaries.

## Advanced Application Modelling
### RBAC
- Applied service accounts and role bindings.
- Key outcome: least-privilege access model.

### DaemonSets
- Ran node-level agents.
- Key outcome: one replica per node pattern.

### Ingress
- Exposed host-based routes for app/API.
- Key outcome: production-like HTTP entrypoint.

### Jobs/CronJobs
- Modeled one-off and scheduled workloads.
- Key outcome: correct controller choice for batch tasks.

### StatefulSets
- Stable identities + ordered startup + persistent volumes.
- Key outcome: stateful app reliability patterns.

## Operating Kubernetes
### Productionizing
- Added probes and resource constraints.
- Key outcome: improved reliability and controlled failure behavior.

### Monitoring
- Deployed Prometheus + Grafana.
- Key outcome: metrics visibility for workload health.

### Logging
- Deployed EFK + Fluent Bit.
- Key outcome: centralized log collection and querying.

## CI/CD
### Docker Optimization / BuildKit / Helm / Rollouts / Jenkins / ArgoCD
- Built the release pipeline path from image build to deployment automation.
- Key outcome: reproducible packaging and delivery workflows.

## Hackathon (Capstone)
- Completed parts 1-6 with concrete validation.
- Completed part 7 to practical local limit:
  - Helm releases installed (`widg-uat`, `widg-smoke`)
  - Build infra deployed (`buildkitd`, `gogs`, `jenkins`)
  - Jenkins fixed and rolled out by creating missing `build-config` ConfigMap.
- Main challenge: local single-node resource limits caused some pods to remain pending/restarting with production-like replica counts.

## Conclusion
The labs and hackathon demonstrate end-to-end Kubernetes capability: modeling, secure configuration, storage, ingress, production hardening, observability, and CI/CD integration, including realistic troubleshooting under resource constraints.
