#!/bin/sh

# Set default sleep interval to 3600 seconds (1 hour) if not provided
SLEEP_INTERVAL=${SLEEP_INTERVAL:-3600}

while true; do
  # Get the IP address of the host using wget and extract the IP using regex
  # URL: http://api64.ipify.org/?format=json (HTTP instead of HTTPS)
  # Example response: {"ip":"1.2.3.4"}
  IP=$(wget -qO- http://api64.ipify.org/?format=json | grep -oE "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+")

  # Log the current UTC timestamp in ISO format and the IP address to stdout
  echo "$(date -u +"%Y-%m-%dT%H:%M:%SZ") $IP"

  # Sleep for the configured interval
  sleep $SLEEP_INTERVAL
done
