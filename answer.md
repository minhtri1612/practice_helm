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
