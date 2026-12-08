#!/bin/sh
# Optional runtime secret injection from Bitwarden Secrets Manager.
#
# With BWS_ACCESS_TOKEN + BWS_PROJECT_ID set (e.g. the Proxmox deployment), every secret in that
# project is exported as an environment variable named after its key (JAMF_CLIENT_SECRET, ...)
# before the app starts. Without them (podman secrets / plain env), the image starts exactly as
# before via the base image's docker-entrypoint.sh.
set -e

if [ -n "${BWS_ACCESS_TOKEN:-}" ]; then
  : "${BWS_PROJECT_ID:?BWS_PROJECT_ID must be set together with BWS_ACCESS_TOKEN}"
  exec bws run --project-id "$BWS_PROJECT_ID" -- /usr/local/bin/docker-entrypoint.sh "$@"
fi

exec /usr/local/bin/docker-entrypoint.sh "$@"
