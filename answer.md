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