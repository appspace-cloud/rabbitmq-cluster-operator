# rabbitmq-cluster-operator

Helm chart for the [official RabbitMQ Cluster Operator](https://github.com/rabbitmq/cluster-operator).
No Bitnami dependency. Chart version tracks the operator version.

## Helm repository

```bash
helm repo add appspace-rabbitmq https://appspace-cloud.github.io/rabbitmq-cluster-operator
helm repo update
```

## Install

```bash
helm install rabbitmq-cluster-operator appspace-rabbitmq/rabbitmq-cluster-operator \
  --namespace rabbitmq-system --create-namespace
```

## Upgrade

1. Update `version` + `appVersion` in `Chart.yaml`.
2. Download new `cluster-operator.yml` from [releases](https://github.com/rabbitmq/cluster-operator/releases).
3. Run `scripts/split-manifest.sh cluster-operator.yml`.
4. Re-apply Helm template variables to `templates/deployment-*.yaml`.
5. `helm lint . && git tag vX.Y.Z` — pipeline publishes automatically.

## Values

| Key | Default | Description |
|---|---|---|
| `operator.image.registry` | `ghcr.io` | Image registry |
| `operator.image.repository` | `rabbitmq/cluster-operator` | Image repository |
| `operator.image.tag` | `""` (uses appVersion) | Image tag |
| `operator.replicas` | `1` | Operator replicas |
| `operator.resources` | see values.yaml | CPU/memory |
