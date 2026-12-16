# Written answers

## Lab 1
1. A user-defined bridge provides automatic service-name DNS and isolates the application from other networks. Containers can communicate using stable names such as backend.
2. Nginx serves the frontend and forwards API requests to backend:3000. Host preserves the requested hostname, X-Real-IP identifies the client, X-Forwarded-For records the forwarding chain, and X-Forwarded-Proto records the original scheme.

## Lab 2
1. Build and tag the image with a registry address and version. Push it to the registry. Provision the VM, install Docker, configure secure access to the registry and allow SSH and web traffic. Pull the image on the VM, start its dependencies on a private network, and start the application with its environment settings. Check container health and open the VM web address.

## Lab 3
1. Terraform describes the desired infrastructure in configuration files. Providers translate resource operations into API calls. State maps configuration addresses to real resources and stores their attributes so Terraform can calculate changes.
2. Init prepares the working directory and installs providers. Plan compares configuration, state and live resources and proposes changes. Apply executes the approved plan. Destroy removes resources tracked by the configuration.

## Lab 4
1. apiVersion selects the Kubernetes API version. kind identifies the resource type. metadata contains names and labels. spec describes the desired configuration. replicas sets the desired Pod count. selector identifies matching Pods. template describes new Pods. Service type controls exposure. port is the Service listening port and targetPort is the destination Pod port.

## Lab 5
1. Install creates a release from a chart. Upgrade applies a new chart or values to the release. Rollback applies a previous revision's configuration as a new revision. Uninstall removes the release resources. Rolling back revision 2 to revision 1 creates revision 3.

## Lab 6
1. Prometheus scrapes and stores time-series metrics and evaluates alert rules. Grafana queries data sources and displays results in dashboards.
2. Metrics measure request volume, latency and failures. Alert rules evaluate these measurements and can trigger notifications through an alerting system. Dashboards show trends and correlated signals, helping operators investigate incidents.
