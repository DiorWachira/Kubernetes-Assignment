# 5. Config Maps - Presentation Evidence

Use these checkpoints as screenshots or snippets for the report.

## 1) Baseline app config with no external config
Commands:

kubectl run configurable --image=sixeyed/configurable:21.04 --labels='kubernetes.courselabs.co=configmaps'
kubectl wait --for=condition=Ready pod/configurable
kubectl port-forward pod/configurable 8080:80
curl http://localhost:8080

Evidence captured:
- App defaults from image file:
  - Configurable:Environment=DEV
  - Configurable:Release=21.04
  - Features:Caching=False

## 2) Config set directly in Deployment env
Commands:

kubectl apply -f labs/configmaps/specs/configurable/
kubectl rollout status deploy/configurable
kubectl exec deploy/configurable -- sh -c "printenv | grep __"
kubectl get svc -l app=configurable

Evidence captured:
- Configurable__Release=24.01.1
- Service objects created: configurable-lb and configurable-np

## 3) Config from ConfigMap as environment variables
Commands:

kubectl apply -f labs/configmaps/specs/configurable/config-env/
kubectl rollout status deploy/configurable
kubectl exec deploy/configurable -- sh -c "printenv | grep __"

Evidence captured:
- Configurable__Release=24.01.2
- Configurable__Environment=uat

## 4) Config from ConfigMap as mounted file
Commands:

kubectl apply -f labs/configmaps/specs/configurable/config-json/
kubectl rollout status deploy/configurable
kubectl exec deploy/configurable -- ls /app/config/
kubectl exec deploy/configurable -- cat /app/config/override.json
kubectl exec deploy/configurable -- sh -c "printenv | grep __"

Evidence captured:
- Mounted file present at /app/config/override.json
- File content includes:
  - Configurable.Release=21.04.03
  - Features.Caching=true
- Env vars still include Configurable__Release=24.01.2 (higher precedence than file)

## 5) Service access check from inside cluster
Commands:

kubectl run cm-curl --image=curlimages/curl:8.8.0 --restart=Never --command -- sleep 3600
kubectl wait --for=condition=Ready pod/cm-curl
kubectl exec cm-curl -- curl -s http://configurable-np
kubectl exec cm-curl -- curl -s http://configurable-lb:8010
kubectl delete pod cm-curl

Evidence captured:
- Both services returned app config output

## 6) Lab task: create ConfigMaps without YAML
Goal values:
- Environment variable Configuration__Release=21.04-lab
- JSON setting Features.DarkMode=true

Commands used:

kubectl create configmap configurable-env-lab --from-literal=Configuration__Release=21.04-lab
kubectl create configmap configurable-override-lab --from-file=labs/configmaps/specs/configurable/lab/override-lab.json
kubectl describe configmap configurable-env-lab
kubectl describe configmap configurable-override-lab
kubectl apply -f labs/configmaps/specs/configurable/lab/deployment-lab.yaml
kubectl rollout status deploy/configurable
kubectl exec deploy/configurable -- sh -c "printenv | grep -E 'Configuration__|Configurable__'"
kubectl exec deploy/configurable -- cat /app/config/override-lab.json

Evidence captured:
- Pod environment includes Configuration__Release=21.04-lab
- Mounted JSON includes Features.DarkMode=true

## 7) Cleanup
Commands:

kubectl delete configmap,deploy,svc,pod -l kubernetes.courselabs.co=configmaps
kubectl delete configmap configurable-env-lab configurable-override-lab --ignore-not-found
kubectl get pods

Evidence captured:
- No lab resources remain
