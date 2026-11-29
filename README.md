# Helm Chart Practice

Show commands to do the examples below:

a. Create a default Helm chart with name `helm-chart-demo-<your-name-id>` by `helm create`

b. Package the chart directory into a chart archive with version 1.1.0 (`helm-chart-demo-<your-name-id>-1.1.0.tgz`)

c. Install `helm-chart-demo-<your-name-id>-1.1.0.tgz` with default values

d. Show 2 ways to upgrade this Helm chart with `replicaCount` to 2 and port to 443

e. Show the way to query data via the service port in the Helm chart

f. Write a function to check and set a dynamic number of pods with these conditions:

- If the port is in range 80-90, the number of pods will be 1. If the port is in range 443-445, the number of pods will be 2.
- Show a failed message and interrupt the deployment if the port is out of these ranges or is set to a float value.
- Package to a new version `helm-chart-demo-<your-name-id>-2.1.0.tgz` and upgrade to this new version.

g. Add 2 new Helm charts: Prometheus & Tomcat (*). They are disabled by default. Expose new parameters to enable them and set their number of pods. Package to a new version `helm-chart-demo-<your-name-id>-3.1.0.tgz`

h. Take the Helm chart back to the default values (version 1.1.0)

i. Take the Helm chart with the same parameters as in #d