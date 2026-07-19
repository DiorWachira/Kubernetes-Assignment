# 4. Deployments - Presentation Evidence

Use these as screenshot points for the lab report/slides.

## 1) Deployment created from YAML
Command:

kubectl apply -f labs/deployments/specs/deployments/whoami-v1.yaml
kubectl get deployments -o wide

Key evidence captured:
- Deployment name: whoami
- Image: sixeyed/whoami:21.04
- Selector: app=whoami

## 2) Imperative vs declarative scaling
Commands:

kubectl scale deploy whoami --replicas 3
kubectl get pods -l app=whoami
kubectl apply -f labs/deployments/specs/deployments/whoami-v1-scale.yaml
kubectl get pods -l app=whoami

Key evidence captured:
- Imperative scale moved replicas to 3
- Declarative apply from YAML returned desired replicas to 2

## 3) Rolling update and rollback
Commands:

kubectl apply -f labs/deployments/specs/deployments/whoami-v2.yaml
kubectl rollout status deploy/whoami
kubectl rollout history deploy/whoami
kubectl rollout undo deploy/whoami
kubectl rollout status deploy/whoami

Key evidence captured:
- Rolling update completed successfully
- Rollout history showed revisions 1 and 2
- Rollback returned deployment to previous pod template

## 4) ReplicaSet behavior
Command:

kubectl get replicaset -l app=whoami

Key evidence captured:
- Two ReplicaSets observed (v1 active, v2 scaled to 0 after undo)

## 5) Blue-green lab setup (2 blue + 2 green)
Commands:

kubectl apply -f labs/deployments/specs/lab/whoami-blue.yaml -f labs/deployments/specs/lab/whoami-green.yaml -f labs/deployments/specs/lab/whoami-bg-service.yaml
kubectl get pods -l app=whoami -o wide --show-labels
kubectl get endpoints whoami-bg -o wide

Key evidence captured:
- Blue pods: track=blue, replicas=2
- Green pods: track=green, replicas=2
- Service selector initially: app=whoami,track=blue
- Endpoints initially: blue pod IPs only

## 6) Traffic switch without deployment changes
Commands:

# before switch (expected blue hostnames)
kubectl run curl-client --image=curlimages/curl:8.8.0 --restart=Never --command -- sleep 3600
kubectl exec curl-client -- curl -s http://whoami-bg

# switch only service selector to green (PowerShell)
@"
apiVersion: v1
kind: Service
metadata:
  name: whoami-bg
spec:
  selector:
    app: whoami
    track: green
  ports:
    - name: http
      port: 80
      targetPort: 80
"@ | kubectl apply -f -

kubectl describe svc whoami-bg | findstr "Selector Endpoints"

# after switch (expected green hostnames)
kubectl exec curl-client -- curl -s http://whoami-bg
kubectl delete pod curl-client

Key evidence captured:
- Selector changed from track=blue to track=green
- Endpoints changed from 10.42.0.29/31 to 10.42.0.30/32
- Hostnames before switch: whoami-blue-...
- Hostnames after switch: whoami-green-...

## 7) Cleanup
Command:

kubectl delete deploy,svc -l kubernetes.courselabs.co=deployments

Key evidence captured:
- All lab deployments/services removed
