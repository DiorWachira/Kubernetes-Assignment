# Kubernetes Labs Report

## Student Information
- Name:
- Course:
- Semester:
- Submission Date:

## Introduction
This report summarizes my work across the Kubernetes course labs. The labs progressed from core Kubernetes concepts to production operations and finally a capstone-style hackathon. The final hackathon was the most important part because it required combining all skills into one complete Kubernetes delivery workflow.

## Objectives
- Understand core Kubernetes objects and how they interact.
- Model and deploy containerized applications in a maintainable way.
- Apply production best practices for reliability, security, and scalability.
- Implement observability and CI/CD for real-world operations.
- Complete a full end-to-end hackathon deployment as a capstone exercise.

## Environment Setup
- Kubernetes runtime: local cluster
- CLI tools used: kubectl, helm, argocd, k3d
- OS: Windows
- Repository: courselabs/kubernetes

## Lab Summaries

### 1. Nodes
**Focus:** inspecting cluster nodes and understanding capacity.

**What I did:**
- Listed nodes and viewed detailed node metadata.
- Checked CPU/memory capacity and allocatable resources.
- Queried node runtime and labels using jsonpath.

**Key learning:**
Node-level metadata drives scheduling and cluster health visibility.

**Evidence to include (screenshot/snippet):**
- kubectl get nodes
- kubectl describe node <node-name>
- kubectl get node <node-name> -o jsonpath=...

### 2. Pods
**Focus:** running and debugging containers in Pods.

**What I did:**
- Deployed simple Pods and validated status, logs, and exec access.
- Tested Pod-to-Pod communication using Pod IP and DNS/service behavior.
- Observed restart behavior with a failing container image.

**Key learning:**
Pods are ephemeral; Kubernetes restarts failed containers and manages availability.

**Evidence to include:**
- kubectl get pods -o wide
- kubectl logs <pod>
- kubectl exec <pod> -- <command>
- restart count and backoff output

### 3. Services
**Focus:** stable networking abstraction over Pods.

**What I did:**
- Deployed ClusterIP, NodePort, and LoadBalancer services.
- Verified DNS-based service discovery from another Pod.
- Recreated backend Pods and confirmed service continuity.
- Tested zero-match and multi-match selector scenarios.

**Key learning:**
Services decouple clients from Pod lifecycle and route traffic using label selectors.

**Evidence to include:**
- kubectl get svc
- kubectl describe svc <service>
- kubectl get endpoints <service>

### 4. Deployments
**Focus:** scalable, updatable workload management.

**What I did:**
- Created Deployment from YAML and scaled replicas.
- Performed rolling update and rollback.
- Observed ReplicaSet behavior during updates.
- Implemented blue-green traffic switching using Service selector change.

**Key learning:**
Deployments provide safe release workflows and reproducible scaling.

**Evidence to include:**
- kubectl get deploy
- kubectl rollout history deploy/<name>
- kubectl rollout undo deploy/<name>
- before/after service endpoint switch for blue-green

### 5. ConfigMaps
**Focus:** externalized app configuration.

**What I did:**
- Applied config through Pod env vars and ConfigMaps.
- Mounted file-based config via volume mounts.
- Verified config precedence between env vars and files.
- Completed lab by creating ConfigMaps directly via CLI without YAML.

**Key learning:**
Config must be externalized and modeled according to application precedence rules.

**Evidence to include:**
- kubectl get configmap
- kubectl describe configmap <name>
- kubectl exec deploy/<name> -- printenv
- kubectl exec deploy/<name> -- cat <config-file>

### 6. Secrets
**Focus:** handling sensitive configuration securely.

**Most relevant point:**
Use Secrets for credentials and sensitive values, and avoid hardcoding secrets in images or plain manifests.

### 7. PersistentVolumes
**Focus:** durable storage for stateful components.

**Most relevant point:**
Use PVC/PV modeling to persist critical data beyond Pod restarts and rescheduling.

### 8. Namespaces
**Focus:** workload isolation and organization.

**Most relevant point:**
Namespaces provide logical separation for teams, environments, and policy boundaries.

### 9. RBAC
**Focus:** least-privilege access control.

**Most relevant point:**
Service accounts and role bindings should grant only the exact API permissions required.

### 10. DaemonSets
**Focus:** one Pod per node pattern.

**Most relevant point:**
DaemonSets are ideal for node-level agents like logging and monitoring collectors.

### 11. Ingress
**Focus:** HTTP routing and external access.

**Most relevant point:**
Ingress centralizes host/path routing and is the production entrypoint for web APIs.

### 12. Jobs and CronJobs
**Focus:** batch and scheduled workloads.

**Most relevant point:**
Use Jobs for one-off execution and CronJobs for recurring tasks with completion semantics.

### 13. StatefulSets
**Focus:** stable identity and ordered stateful deployment.

**Most relevant point:**
StatefulSets are required when stable network identity and persistent storage ordering matter.

### 14. Productionizing
**Focus:** readiness, liveness, and autoscaling behavior.

**Most relevant point:**
Production readiness requires health probes, resource controls, and safer runtime settings.

### 15. Monitoring
**Focus:** metrics collection and dashboards.

**Most relevant point:**
Prometheus and Grafana provide operational visibility and trend-based troubleshooting.

### 16. Logging
**Focus:** centralized log aggregation.

**Most relevant point:**
EFK enables cross-component search and root-cause analysis in distributed systems.

### 17. Docker Optimization
**Focus:** image quality and efficiency.

**Most relevant point:**
Multi-stage builds reduce image size, improve security posture, and speed delivery.

### 18. BuildKit
**Focus:** modern image build pipeline.

**Most relevant point:**
BuildKit improves build performance and reproducibility for CI workflows.

### 19. Helm
**Focus:** packaging and release management.

**Most relevant point:**
Helm charts make deployments reusable, configurable, and environment-aware.

### 20. Rollouts
**Focus:** controlled release strategies.

**Most relevant point:**
Staged rollout patterns reduce release risk and limit blast radius.

### 21. Jenkins
**Focus:** CI/CD pipeline orchestration.

**Most relevant point:**
Automated pipelines are essential for repeatable build, test, and deploy processes.

### 22. ArgoCD
**Focus:** GitOps deployment model.

**Most relevant point:**
Git as source of truth improves consistency, traceability, and drift control.

### 23. NetworkPolicy
**Focus:** internal traffic security.

**Most relevant point:**
Network policies enforce explicit east-west communication boundaries.

### 24. Admission
**Focus:** policy enforcement at object admission.

**Most relevant point:**
Validating/mutating controls enforce guardrails before workloads enter the cluster.

### 25. Operators
**Focus:** custom controllers and domain automation.

**Most relevant point:**
Operators encode operational knowledge for complex stateful systems.

### 26. Clusters
**Focus:** node topology, taints, tolerations, selectors.

**Most relevant point:**
Cluster architecture directly influences scheduling, resilience, and performance.

### 27. Affinity
**Focus:** workload placement policy.

**Most relevant point:**
Affinity/anti-affinity supports high availability and workload isolation goals.

### 28. Tools
**Focus:** operational productivity.

**Most relevant point:**
Dashboard and CLI tooling significantly improve visibility and troubleshooting speed.

### 29. Troubleshooting
**Focus:** practical fault diagnosis.

**Most relevant point:**
Structured debugging with events, logs, describe output, and metrics is critical.

### 30. Troubleshooting 2
**Focus:** modeling and integration faults.

**Most relevant point:**
Many failures come from incorrect object modeling rather than platform issues.

### 31. Troubleshooting 3
**Focus:** advanced component diagnosis.

**Most relevant point:**
Deep Kubernetes troubleshooting requires understanding interactions between controllers and add-ons.

## Hackathon (Most Important Capstone)

### Why It Matters Most
The hackathon is the final integrated exercise. It combines architecture modeling, secure configuration, storage strategy, networking, production hardening, observability, and CI/CD into one real deployment workflow.

### Part-by-Part Highlights

#### Part 1: Baseline Modeling
- Deployed a multi-component app from architecture requirements.
- Established core connectivity and service discovery.

#### Part 2: Configuration
- Replaced insecure defaults with proper runtime configuration.
- Used Secrets for sensitive data and ConfigMaps for non-sensitive settings.

#### Part 3: Storage
- Modeled cache and persistent database storage appropriately.
- Updated API/database connectivity for replicated data topology.

#### Part 4: Ingress
- Published app and API through domain-based Ingress routing.
- Standardized access through clean hostnames and HTTP ports.

#### Part 5: Productionizing
- Added probes, resource controls, and security improvements.
- Tuned manifests for realistic large-cluster expectations.

#### Part 6: Observability
- Added metrics monitoring (Prometheus/Grafana).
- Added centralized logging (EFK/Kibana), including sidecar-based file log collection.

#### Part 7: CI/CD
- Packaged app with Helm supporting multiple release configs.
- Integrated Jenkins + BuildKit + registry + deployment flow.
- Implemented deployment to test namespace using latest built images.

### Final Hackathon Talking Points for Viva/Presentation
- I implemented an end-to-end Kubernetes delivery lifecycle, not just isolated object deployment.
- I moved from static manifests to production-operable platform patterns.
- I validated reliability through health checks, rollout control, observability, and automation.
- I demonstrated practical DevOps maturity through GitOps/CI/CD-ready deployment architecture.

## Challenges and Troubleshooting Lessons
- Service discovery depends on correct selectors and endpoints.
- Rolling updates require readiness signals to avoid downtime.
- Config source precedence (env over files) can cause unexpected behavior.
- Storage class/PVC mismatches can block stateful workloads.
- Ingress and service port naming mismatches are common root causes.

## Conclusion
The labs built my skills progressively from Kubernetes basics to real production operations. The hackathon was the strongest learning milestone because it required integrating deployment modeling, security, storage, networking, observability, and CI/CD into one coherent solution.

## Appendix: Suggested Evidence Checklist
- Node describe and resource capacity output
- Pod logs/exec and restart behavior
- Service DNS and endpoints before/after Pod replacement
- Deployment rollout and rollback outputs
- ConfigMap and Secret verification outputs
- PVC/PV binding status
- Ingress host routing checks
- Monitoring dashboard screenshots
- Logging dashboard/search screenshots
- CI/CD pipeline run screenshot
- Hackathon architecture + part-wise deployment proof
