# Operational Aspects of the Service Deployment Helm Chart

## Prerequisites
- The Helm chart assumes workload identity is enabled in the Google project and GKE cluster.
- The chart also assumes a standard GKE cluster is used.
- There is an existing KSA and GSA with the appropriate workload identity bindings and IAM roles.

## Deployment
- The service is deployed using a Helm chart.
- Helm templates are created for the following manifests:
  - Deployment
  - Service
  - PodDisruptionBudget
  - ScaledObject
- The Helm chart can be deployed with either FluxCD or ArgoCD.
- The deployment occurs in the namespace specified by .values.namespac`.
- The number of replicas is controlled by the replicas value in values.yaml and is also managed by KEDA autoscaling.
- A dedicated Kubernetes service account must be used.

## Maintenance
- Parameters are managed in values.yaml.
- Resources, probes, nodepools, node affinity, etc. can be updated by changing the values.
- PDB is configured to ensure zero downtime during maintenance.
- ScaledObject is configured to ensure smooth autoscaling.

## Observability
- Prometheus metrics are scraped.
- Probes for liveness, readiness, and startup are configured.
- Additional labels are added. More labels can be configured to ensure better visibility.

## Multi Cluster Scaling
- With ArgoCD the recommended way is to use cluster generator. It will automatically generate application resources for all the clusters that are registered with ArgoCD
- With FluxCD we can use hub sharding and horizontal scaling. With flux sharding you can have a primary hub cluster with multiple shard controllers each responsible for a subset of "spoke" clusters
