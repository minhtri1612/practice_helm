## a. Create a default Helm chart
 
```bash
~/practice_helm$ helm create helm-chart-demo-minhtri
Creating helm-chart-demo-minhtri
~/practice_helm$ tree helm-chart-demo-minhtri
helm-chart-demo-minhtri
├── Chart.yaml
├── charts
├── templates
│   ├── NOTES.txt
│   ├── _helpers.tpl
│   ├── deployment.yaml
│   ├── hpa.yaml
│   ├── httproute.yaml
│   ├── ingress.yaml
│   ├── service.yaml
│   ├── serviceaccount.yaml
│   └── tests
│       └── test-connection.yaml
└── values.yaml

4 directories, 11 files
```


## b. Package the chart with version 1.1.0
```bash
~/practice_helm$ helm lint helm-chart-demo-minhtri
==> Linting helm-chart-demo-minhtri
[INFO] Chart.yaml: icon is recommended

1 chart(s) linted, 0 chart(s) failed
~/practice_helm$ helm package helm-chart-demo-minhtri --version 1.1.0
Successfully packaged chart and saved it to: /home/minhtri/practice_helm/helm-chart-demo-minhtri-1.1.0.tgz
```

## c. Install 1.1.0 with default values
```bash
~/practice_helm$ helm install demo-minhtri helm-chart-demo-minhtri-1.1.0.tgz
NAME: demo-minhtri
LAST DEPLOYED: Sun Nov 29 15:17:53 2026
NAMESPACE: default
STATUS: deployed
REVISION: 1
NOTES:
1. Get the application URL by running these commands:
  export POD_NAME=$(kubectl get pods --namespace default -l "app.kubernetes.io/name=helm-chart-demo-minhtri,app.kubernetes.io/instance=demo-minhtri" -o jsonpath="{.items[0].metadata.name}")
  export CONTAINER_PORT=$(kubectl get pod --namespace default $POD_NAME -o jsonpath="{.spec.containers[0].ports[0].containerPort}")
  echo "Visit http://127.0.0.1:8080 to use your application"
  kubectl --namespace default port-forward $POD_NAME 8080:$CONTAINER_PORT
~/practice_helm$ helm list
NAME            NAMESPACE       REVISION        UPDATED                                 STATUS          CHART                         APP VERSION
demo-minhtri    default         1               2026-11-29 15:17:53.709412861 +0700 +07 deployed        helm-chart-demo-minhtri-1.1.0 1.16.0     
~/practice_helm$ helm get values demo-minhtri --all
COMPUTED VALUES:
affinity: {}
autoscaling:
  enabled: false
  maxReplicas: 100
  minReplicas: 1
  targetCPUUtilizationPercentage: 80
fullnameOverride: ""
httpRoute:
  annotations: {}
  enabled: false
  hostnames:
  - chart-example.local
  parentRefs:
  - name: gateway
    sectionName: http
  rules:
  - matches:
    - path:
        type: PathPrefix
        value: /headers
image:
  pullPolicy: IfNotPresent
  repository: nginx
  tag: ""
imagePullSecrets: []
ingress:
  annotations: {}
  className: ""
  enabled: false
  hosts:
  - host: chart-example.local
    paths:
    - path: /
      pathType: ImplementationSpecific
  tls: []
livenessProbe:
  httpGet:
    path: /
    port: http
nameOverride: ""
nodeSelector: {}
podAnnotations: {}
podLabels: {}
podSecurityContext: {}
readinessProbe:
  httpGet:
    path: /
    port: http
replicaCount: 1
resources: {}
securityContext: {}
service:
  port: 80
  type: ClusterIP
serviceAccount:
  annotations: {}
  automount: true
  create: true
  name: ""
tolerations: []
volumeMounts: []
volumes: []
~/practice_helm$ kubectl get pods,svc
NAME                                                        READY   STATUS    RESTARTS   AGE
pod/demo-minhtri-helm-chart-demo-minhtri-5c9cdd98f6-7dtm5   1/1     Running   0          77s

NAME                                           TYPE        CLUSTER-IP     EXTERNAL-IP   PORT(S)   AGE
service/demo-minhtri-helm-chart-demo-minhtri   ClusterIP   10.109.34.74   <none>        80/TCP    77s
service/kubernetes                             ClusterIP   10.96.0.1      <none>        443/TCP   2d16h

```


## c. Install 1.1.0 with default values

**Way 1 – `--set` on the command line**
```bash

~/practice_helm$ helm get values demo-minhtri      # replicaCount: 2, service.port: 443
USER-SUPPLIED VALUES:
null
~/practice_helm$ helm list
NAME            NAMESPACE       REVISION        UPDATED                                 STATUS          CHART                         APP VERSION
demo-minhtri    default         1               2026-11-29 15:17:53.709412861 +0700 +07 deployed        helm-chart-demo-minhtri-1.1.0 1.16.0     
~/practice_helm$ kubectl get pods,svc
NAME                                                        READY   STATUS    RESTARTS   AGE
pod/demo-minhtri-helm-chart-demo-minhtri-5c9cdd98f6-7dtm5   1/1     Running   0          3h43m

NAME                                           TYPE        CLUSTER-IP     EXTERNAL-IP   PORT(S)   AGE
service/demo-minhtri-helm-chart-demo-minhtri   ClusterIP   10.109.34.74   <none>        80/TCP    3h43m
service/kubernetes                             ClusterIP   10.96.0.1      <none>        443/TCP   2d20h
~/practice_helm$ helm upgrade demo-minhtri helm-chart-demo-minhtri-1.1.0.tgz \
  --set replicaCount=2 \
  --set service.port=443
Release "demo-minhtri" has been upgraded. Happy Helming!
NAME: demo-minhtri
LAST DEPLOYED: Sun Nov 29 19:01:42 2026
NAMESPACE: default
STATUS: deployed
REVISION: 2
NOTES:
1. Get the application URL by running these commands:
  export POD_NAME=$(kubectl get pods --namespace default -l "app.kubernetes.io/name=helm-chart-demo-minhtri,app.kubernetes.io/instance=demo-minhtri" -o jsonpath="{.items[0].metadata.name}")
  export CONTAINER_PORT=$(kubectl get pod --namespace default $POD_NAME -o jsonpath="{.spec.containers[0].ports[0].containerPort}")
  echo "Visit http://127.0.0.1:8080 to use your application"
  kubectl --namespace default port-forward $POD_NAME 8080:$CONTAINER_PORT
~/practice_helm$ kubectl get pods,svc
NAME                                                        READY   STATUS    RESTARTS   AGE
pod/demo-minhtri-helm-chart-demo-minhtri-5c9cdd98f6-7dtm5   1/1     Running   0          3h43m
pod/demo-minhtri-helm-chart-demo-minhtri-5c9cdd98f6-pfqrw   1/1     Running   0          6s
pod/demo-minhtri-helm-chart-demo-minhtri-646d8cc6d5-7mtqc   0/1     Running   0          6s

NAME                                           TYPE        CLUSTER-IP     EXTERNAL-IP   PORT(S)   AGE
service/demo-minhtri-helm-chart-demo-minhtri   ClusterIP   10.109.34.74   <none>        443/TCP   3h43m
service/kubernetes                             ClusterIP   10.96.0.1      <none>        443/TCP   2d20h


```
**Way 2 – a custom values file (`-f`)**
```bash

~/practice_helm$ cat > values-d.yaml <<'EOF'
replicaCount: 3
service:
  port: 443
EOF
 
helm upgrade demo-minhtri helm-chart-demo-minhtri-1.1.0.tgz -f values-d.yaml
 : command not found
Release "demo-minhtri" has been upgraded. Happy Helming!
NAME: demo-minhtri
LAST DEPLOYED: Sun Nov 29 19:05:30 2026
NAMESPACE: default
STATUS: deployed
REVISION: 3
NOTES:
1. Get the application URL by running these commands:
  export POD_NAME=$(kubectl get pods --namespace default -l "app.kubernetes.io/name=helm-chart-demo-minhtri,app.kubernetes.io/instance=demo-minhtri" -o jsonpath="{.items[0].metadata.name}")
  export CONTAINER_PORT=$(kubectl get pod --namespace default $POD_NAME -o jsonpath="{.spec.containers[0].ports[0].containerPort}")
  echo "Visit http://127.0.0.1:8080 to use your application"
  kubectl --namespace default port-forward $POD_NAME 8080:$CONTAINER_PORT
~/practice_helm$ kubectl get pods,svc              # 2 pods, service port 443
NAME                                                        READY   STATUS    RESTARTS     AGE
pod/demo-minhtri-helm-chart-demo-minhtri-5c9cdd98f6-74bsr   1/1     Running   0            9s
pod/demo-minhtri-helm-chart-demo-minhtri-5c9cdd98f6-7dtm5   1/1     Running   0            3h47m
pod/demo-minhtri-helm-chart-demo-minhtri-5c9cdd98f6-pfqrw   1/1     Running   0            3m58s
pod/demo-minhtri-helm-chart-demo-minhtri-646d8cc6d5-7mtqc   0/1     Running   6 (7s ago)   3m58s

NAME                                           TYPE        CLUSTER-IP     EXTERNAL-IP   PORT(S)   AGE
service/demo-minhtri-helm-chart-demo-minhtri   ClusterIP   10.109.34.74   <none>        443/TCP   3h47m
service/kubernetes                             ClusterIP   10.96.0.1      <none>        443/TCP   2d20h
~/practice_helm$ 
```
