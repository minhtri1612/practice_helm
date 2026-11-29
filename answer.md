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
