# Hackathon Final Report (Word-Ready)

## Overview
This section documents my execution of the Kubernetes Hackathon (Widgetario), using the provided solution parts and validating each stage with rollout, service, ingress, and workload checks.

## Environment
- Cluster: k3d (`k3d-lab1`)
- OS: Windows
- Tools: `kubectl`, `helm`, `k3d`, Docker Desktop

## Part 1 - Welcome to Widgetario
### What was done
- Deployed:
  - `hackathon/solution-part-1/products-db`
  - `hackathon/solution-part-1/products-api`
  - `hackathon/solution-part-1/stock-api`
  - `hackathon/solution-part-1/web`
- Verified rollouts for all 4 deployments.
- Verified services and endpoints were created.

### Evidence captured
- Deployments up:
  - `products-db`, `products-api`, `stock-api`, `web`
- Services up:
  - `products-db`, `products-api`, `stock-api`, `widgetario-web-lb`, `widgetario-web-np`

### Note
- In this k3d environment, direct host access via `localhost:<NodePort>` was inconsistent; in-cluster checks were used when needed.

## Part 2 - Configuration
### What was done
- Applied `hackathon/solution-part-2/*` for all components.
- Verified key config in runtime:
  - `Widgetario__Theme=dark`
  - `POSTGRES_PASSWORD=h4ckkath0n`
  - stock API connection string from env (`POSTGRES_CONNECTION_STRING`)
  - web secret file `/app/secrets/api.json` with FQDN service URLs

### Evidence captured
- Secrets/configmaps created and consumed.
- Pod env/file checks succeeded with expected values.

## Part 3 - Storage
### What was done
- Removed old DB deployment/service.
- Applied `hackathon/solution-part-3/*`.
- Switched DB to StatefulSet with replication image.
- Restarted API deployments to load new config.

### Evidence captured
- StatefulSet `products-db` reached `2/2`.
- PVCs created and bound:
  - `data-products-db-0`
  - `data-products-db-1`
- `products-db` headless service created (`CLUSTER-IP None`).

## Part 4 - Ingress
### What was done
- Applied ingress controller and app manifests from `hackathon/solution-part-4/*`.
- Ingress resources created:
  - `widgetario.local`
  - `api.widgetario.local`

### Evidence captured
- Ingress objects and service topology were present.
- Ingress class `nginx` and controller resources deployed.

### Note
- One command attempted `daemonset/ingress-nginx` (wrong name); correct daemonset name is `ingress-nginx-controller`.

## Part 5 - Productionizing
### What was done
- Applied `hackathon/solution-part-5/*`.
- Verified production hardening in manifests at runtime:
  - liveness probes
  - readiness probes
  - CPU limits

### Evidence captured
- `products-api` and `products-db` showed expected probe + resource settings in `kubectl describe`.

### Note
- On this single-node local cluster, some replicas had delayed readiness due to resource pressure and restarts.

## Part 6 - Observability
### What was done
- Applied:
  - `hackathon/solution-part-6/monitoring`
  - `hackathon/solution-part-6/logging`
  - `hackathon/solution-part-6/ingress-controller`
  - `hackathon/solution-part-6/widgetario`
- Verified monitoring/logging components by namespace.

### Evidence captured
- Monitoring namespace:
  - `grafana` Running
  - `prometheus` Running
- Logging namespace:
  - `elasticsearch` Running
  - `kibana` Running
  - `fluent-bit` DaemonSet Running
- Services exposed:
  - Grafana NodePort/LB
  - Kibana NodePort/LB

## Part 7 - CI/CD
### What was done
- Deployed Helm chart releases:
  - `widg-uat` in namespace `widg-uat`
  - `widg-smoke` in namespace `widg-smoke`
- Deployed CI/CD infra:
  - `buildkitd`, `gogs`, `jenkins` (`hackathon/solution-part-7/infrastructure/*`)
- Created required secret and fixed missing config for Jenkins:
  - `registry-creds` secret
  - `build-config` ConfigMap (`REGISTRY`, `REPOSITORY`)
- Restarted Jenkins and confirmed rollout success.

### Evidence captured
- Helm releases listed as `deployed`.
- Infra pods running:
  - `buildkitd` Running
  - `gogs` Running
  - `jenkins` Running (after `build-config` fix)

### Limitations observed
- UAT/smoke app replicas from sample values were heavy for local capacity (pending/restarts on some pods).
- Web logger sidecar (`alpine:3.14`) had restart/backoff events in some pods.

## Final Status Summary
### Completed
- Parts 1, 2, 3, 4, 5, 6 executed and validated.
- Part 7 executed to practical completion on local cluster:
  - Helm releases installed
  - CI/CD infrastructure deployed
  - Jenkins fixed and running

### Constraints
- Final phase experienced intermittent API handshake timeouts (`TLS handshake timeout`) under high local load.
- This affected late-stage live probing but not earlier captured rollout/config evidence.

## Screenshot Checklist (for Word doc)
Use these exact screenshots/snippets:

1. Cluster readiness
- `kubectl cluster-info`
- `kubectl get nodes`

2. Part 1 baseline
- `kubectl get deploy,svc,pods -l kubernetes.courselabs.co=hackathon -o wide`

3. Part 2 config proof
- `kubectl exec deploy/web -- printenv | findstr Widgetario__Theme`
- `kubectl exec deploy/products-db -- printenv | findstr POSTGRES_PASSWORD`
- `kubectl exec deploy/web -- cat /app/secrets/api.json`

4. Part 3 storage proof
- `kubectl get sts,svc,pvc -l app=widgetario -o wide`

5. Part 4 ingress proof
- `kubectl get ingress -A`
- `kubectl get svc -A | findstr ingress`

6. Part 5 productionizing proof
- `kubectl describe deploy products-api` (show liveness/readiness/limits)
- `kubectl describe sts products-db` (show probes/limits)

7. Part 6 observability proof
- `kubectl get pods -n monitoring`
- `kubectl get pods -n logging`
- `kubectl get svc -A | findstr grafana`
- `kubectl get svc -A | findstr kibana`

8. Part 7 helm + infra proof
- `helm list -A`
- `kubectl get deploy,svc,pods -n infra -o wide`
- `kubectl rollout status deploy/jenkins -n infra`

9. Known-issues evidence (optional but useful)
- pending/restart examples in `widg-uat` / `widg-smoke` pods due to local resource constraints

## Short Reflection (ready to paste)
The hackathon successfully integrated all major Kubernetes skills: workload modeling, secure configuration, storage, ingress, production hardening, observability, and CI/CD infrastructure. The biggest real-world lesson was operational constraint handling: a single-node local cluster can run the architecture, but higher-replica production-like values cause scheduling and probe instability. Troubleshooting and tuning under resource pressure were key outcomes of the capstone.
