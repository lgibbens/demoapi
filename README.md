# demoapi
## Build image locally
podman build -t demoapi:test .

## Create container and run
podman run --pull=never localhost/demoapi:test -p 8085:8080

NOTE: app inside container runs on port 8080
