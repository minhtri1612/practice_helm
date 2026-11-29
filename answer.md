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

## e. Query data through the service port
```bash
SVC=$(kubectl get svc -l app.kubernetes.io/instance=demo-minhtri -o jsonpath='{.items[0].metadata.name}')
PORT=$(kubectl get svc $SVC -o jsonpath='{.spec.ports[0].port}')
echo "$SVC:$PORT"
```

```bash
~/practice_helm$ kubectl port-forward svc/$SVC 8080:$PORT
Forwarding from 127.0.0.1:8080 -> 80
Forwarding from [::1]:8080 -> 80
Handling connection for 8080
# in another terminal (or the Windows browser):
~/practice_helm$ curl http://127.0.0.1:8080
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
    body {
        width: 35em;
        margin: 0 auto;
        font-family: Tahoma, Verdana, Arial, sans-serif;
    }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, the nginx web server is successfully installed and
working. Further configuration is required.</p>

<p>For online documentation and support please refer to
<a href="http://nginx.org/">nginx.org</a>.<br/>
Commercial support is available at
<a href="http://nginx.com/">nginx.com</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>
~/practice_helm$ 
```

### f.1 Add the function to `templates/_helpers.tpl`
 
```yaml
{{/*
Decide replicas from service.port:
  80-90   -> 1 pod
  443-445 -> 2 pods
  else    -> fail and stop the deployment
Also fail if the port is a float (e.g. 443.5) or not a number.
*/}}
{{- define "helm-chart-demo-minhtri.replicasByPort" -}}
{{- $raw := .Values.service.port -}}
{{- if not (or (kindIs "int" $raw) (kindIs "int64" $raw) (kindIs "float64" $raw)) -}}
{{- fail (printf "ERROR: service.port=%v is not an integer number. Deployment aborted." $raw) -}}
{{- end -}}
{{- if ne (float64 $raw) (float64 (int64 $raw)) -}}
{{- fail (printf "ERROR: service.port=%v is a float value. Port must be an integer. Deployment aborted." $raw) -}}
{{- end -}}
{{- $port := int $raw -}}
{{- if and (ge $port 80) (le $port 90) -}}
1
{{- else if and (ge $port 443) (le $port 445) -}}
2
{{- else -}}
{{- fail (printf "ERROR: service.port=%d is invalid. Allowed ranges: 80-90 (1 pod) or 443-445 (2 pods). Deployment aborted." $port) -}}
{{- end -}}
{{- end -}}
```


### f.2 Use the function in `templates/deployment.yaml`
 
Replace
 
```yaml
  {{- if not .Values.autoscaling.enabled }}
  replicas: {{ .Values.replicaCount }}
  {{- end }}
```
 
with
 
```yaml
  {{- if not .Values.autoscaling.enabled }}
  replicas: {{ include "helm-chart-demo-minhtri.replicasByPort" . }}
  {{- end }}
```
 
Then decouple the container port from the service port, so nginx (port 80) stays reachable when the service uses 443:
 
```yaml
# templates/deployment.yaml (inside the container's ports section)
            - name: http
              containerPort: {{ .Values.containerPort }}
              protocol: TCP
```
 
```yaml
# values.yaml
containerPort: 80
```



```yaml
~/practice_helm$ helm upgrade demo-minhtri helm-chart-demo-minhtri-2.1.0.tgz \
  --set service.port=8080
Error: non-absolute URLs should be in form of repo_name/path_to_chart, got: helm-chart-demo-minhtri-2.1.0.tgz
~/practice_helm$ helm upgrade demo-minhtri helm-chart-demo-minhtri-2.1.0.tgz   --set service.port=443.4
Error: non-absolute URLs should be in form of repo_name/path_to_chart, got: helm-chart-demo-minhtri-2.1.0.tgz
```

```yaml
~/practice_helm$ cd ~/practice_helm/helm-chart-demo-minhtri
~/practice_helm/helm-chart-demo-minhtri$ helm template t . --set service.port=80    | grep replicas   
  replicas: 1
~/practice_helm/helm-chart-demo-minhtri$ helm template t . --set service.port=443   | grep replicas  
  replicas: 2
^Cnhtri@DESKTOP-61B223D:~/practice_helm/helm-chart-demo-minhtri$ 
~/practice_helm/helm-chart-demo-minhtri$ ^C
~/practice_helm/helm-chart-demo-minhtri$ ^C
~/practice_helm/helm-chart-demo-minhtri$ helm template t . --set service.port=8080                    # ERROR: ... invalid
Error: execution error at (helm-chart-demo-minhtri/templates/deployment.yaml:9:15): ERROR: service.port=8080 is invalid. Allowed ranges: 80-90 (1 pod) or 443-445 (2 pods). Deployment aborted.

Use --debug flag to render out invalid YAML
~/practice_helm/helm-chart-demo-minhtri$ helm template t . --set service.port=443.5                   # ERROR: ... not an integer
Error: execution error at (helm-chart-demo-minhtri/templates/deployment.yaml:9:15): ERROR: service.port=443.5 is not an integer number. Deployment aborted.

Use --debug flag to render out invalid YAML
~/practice_helm/helm-chart-demo-minhtri$ 
```


### f.3 Package 2.1.0 and upgrade
```yaml

~/practice_helm$ helm package helm-chart-demo-minhtri --version 2.1.0
Successfully packaged chart and saved it to: /home/minhtri/practice_helm/helm-chart-demo-minhtri-2.1.0.tgz
~/practice_helm$ helm upgrade demo-minhtri helm-chart-demo-minhtri-2.1.0.tgz --set service.port=443
Release "demo-minhtri" has been upgraded. Happy Helming!
NAME: demo-minhtri
LAST DEPLOYED: Sun Nov 29 19:40:17 2026
NAMESPACE: default
STATUS: deployed
REVISION: 4
NOTES:
1. Get the application URL by running these commands:
  export POD_NAME=$(kubectl get pods --namespace default -l "app.kubernetes.io/name=helm-chart-demo-minhtri,app.kubernetes.io/instance=demo-minhtri" -o jsonpath="{.items[0].metadata.name}")
  export CONTAINER_PORT=$(kubectl get pod --namespace default $POD_NAME -o jsonpath="{.spec.containers[0].ports[0].containerPort}")
  echo "Visit http://127.0.0.1:8080 to use your application"
  kubectl --namespace default port-forward $POD_NAME 8080:$CONTAINER_PORT
~/practice_helm$ kubectl get pods
NAME                                                    READY   STATUS    RESTARTS   AGE
demo-minhtri-helm-chart-demo-minhtri-6c78c664c9-gf7lh   1/1     Running   0          6s
demo-minhtri-helm-chart-demo-minhtri-6c78c664c9-m9k5g   1/1     Running   0          6s
~/practice_helm$ helm upgrade demo-minhtri helm-chart-demo-minhtri-2.1.0.tgz --set service.port=8080
Error: UPGRADE FAILED: execution error at (helm-chart-demo-minhtri/templates/deployment.yaml:9:15): ERROR: service.port=8080 is invalid. Allowed ranges: 80-90 (1 pod) or 443-445 (2 pods). Deployment aborted.
~/practice_helm$ helm history demo-minhtri
REVISION        UPDATED                         STATUS          CHART                           APP VERSION     DESCRIPTION     
1               Sun Nov 29 15:17:53 2026        superseded      helm-chart-demo-minhtri-1.1.0   1.16.0          Install complete
2               Sun Nov 29 19:01:42 2026        superseded      helm-chart-demo-minhtri-1.1.0   1.16.0          Upgrade complete
3               Sun Nov 29 19:05:30 2026        superseded      helm-chart-demo-minhtri-1.1.0   1.16.0          Upgrade complete
4               Sun Nov 29 19:40:17 2026        deployed        helm-chart-demo-minhtri-2.1.0   1.16.0          Upgrade complete
~/practice_helm$ 

```














## g. Add Prometheus and Tomcat as sub-charts (disabled by default)



```yaml
~/practice_helm$ helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
"prometheus-community" has been added to your repositories
~/practice_helm$ helm repo update
Hang tight while we grab the latest from your chart repositories...
...Successfully got an update from the "prometheus-community" chart repository
Update Complete. ⎈Happy Helming!⎈
~/practice_helm$ helm show chart prometheus-community/prometheus | grep '^version'
version: 31.0.0
~/practice_helm$ helm show chart oci://registry-1.docker.io/bitnamicharts/tomcat | grep '^version'
    
Pulled: registry-1.docker.io/bitnamicharts/tomcat:13.6.44
Digest: sha256:b300b56ce346eb8285b10596a1bc3d0e99cb872ab6eccf785e6c85dc21ef8fe6
version: 13.6.44
~/practice_helm$ 
~/practice_helm$ helm dependency update helm-chart-demo-minhtri   # downloads .tgz files into charts/
Hang tight while we grab the latest from your chart repositories...
...Successfully got an update from the "prometheus-community" chart repository
Update Complete. ⎈Happy Helming!⎈
Saving 2 charts
Downloading prometheus from repo https://prometheus-community.github.io/helm-charts
Downloading tomcat from repo oci://registry-1.docker.io/bitnamicharts
Pulled: registry-1.docker.io/bitnamicharts/tomcat:13.6.44
Digest: sha256:b300b56ce346eb8285b10596a1bc3d0e99cb872ab6eccf785e6c85dc21ef8fe6
Deleting outdated charts
~/practice_helm$ helm lint helm-chart-demo-minhtri
==> Linting helm-chart-demo-minhtri
[INFO] Chart.yaml: icon is recommended

1 chart(s) linted, 0 chart(s) failed
~/practice_helm$ helm package helm-chart-demo-minhtri --version 3.1.0
Successfully packaged chart and saved it to: /home/minhtri/practice_helm/helm-chart-demo-minhtri-3.1.0.tgz
~/practice_helm$ helm upgrade demo-minhtri helm-chart-demo-minhtri-3.1.0.tgz --set service.port=443
Release "demo-minhtri" has been upgraded. Happy Helming!
NAME: demo-minhtri
LAST DEPLOYED: Sun Nov 29 19:59:59 2026
NAMESPACE: default
STATUS: deployed
REVISION: 5
NOTES:
1. Get the application URL by running these commands:
  export POD_NAME=$(kubectl get pods --namespace default -l "app.kubernetes.io/name=helm-chart-demo-minhtri,app.kubernetes.io/instance=demo-minhtri" -o jsonpath="{.items[0].metadata.name}")
  export CONTAINER_PORT=$(kubectl get pod --namespace default $POD_NAME -o jsonpath="{.spec.containers[0].ports[0].containerPort}")
  echo "Visit http://127.0.0.1:8080 to use your application"
  kubectl --namespace default port-forward $POD_NAME 8080:$CONTAINER_PORT
~/practice_helm$ helm upgrade demo-minhtri helm-chart-demo-minhtri-3.1.0.tgz \
  --set service.port=443 \
  --set prometheus.enabled=true \
  --set prometheus.server.replicaCount=1 \
  --set tomcat.enabled=true \
  --set tomcat.replicaCount=2
Error: UPGRADE FAILED: execution error at (helm-chart-demo-minhtri/charts/tomcat/templates/secrets.yaml:19:22): 
PASSWORDS ERROR: You must provide your current passwords when upgrading the release.
                 Note that even after reinstallation, old credentials may be needed as they may be kept in persistent volume claims.
                 Further information can be obtained at https://docs.bitnami.com/general/how-to/troubleshoot-helm-chart-issues/#credential-errors-while-upgrading-chart-releases

    'tomcatPassword' must not be empty, please add '--set tomcatPassword=$TOMCAT_PASSWORD' to the command. To get the current value:

        export TOMCAT_PASSWORD=$(kubectl get secret --namespace "default" demo-minhtri-tomcat -o jsonpath="{.data.tomcat-password}" | base64 -d)

~/practice_helm$ kubectl get pods
NAME                                                  READY   STATUS    RESTARTS   AGE
demo-minhtri-helm-chart-demo-minhtri-7c8c8bdb-vhj5b   1/1     Running   0          12s
demo-minhtri-helm-chart-demo-minhtri-7c8c8bdb-xth4h   1/1     Running   0          12s
```
