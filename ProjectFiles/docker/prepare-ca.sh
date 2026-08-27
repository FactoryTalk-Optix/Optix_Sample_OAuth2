#!/bin/bash
# ===============================================================
#  RUN THIS ONLY ONCE, BEFORE DELIVERING THE PACKAGE.
#  Generates the CA inside ./ca and publishes the root in ./certs.
#  The client does NOT run this script: it only runs "docker compose up -d".
# ===============================================================
set -e

CA_NAME="${CA_NAME:-FactoryTalkOptix OAuth2 Demo Test CA}"

cd "$(dirname "$0")"

if [ -f ca/config/ca.json ]; then
	echo "The CA already exists in ./ca"
	echo "To regenerate it:  rm -rf ca certs/root_ca.crt  and run again."
	exit 1
fi

mkdir -p ca certs

# Key password. It ends up in the repo alongside the CA: it is
# required for automatic startup, so it does not add security.
# The value is still random and different for each package.
mkdir -p ca/secrets
head -c 24 /dev/urandom | base64 | tr -d '\n' > ca/secrets/password
chmod 600 ca/secrets/password

echo ">> Generating CA..."

docker run --rm \
	--user "$(id -u):$(id -g)" \
	-v "$PWD/ca:/home/step" \
	-e STEPPATH=/home/step \
	--entrypoint step \
	smallstep/step-ca:latest \
	ca init \
		--name "$CA_NAME" \
		--dns localhost \
		--dns step-ca \
		--address ":9000" \
		--provisioner admin \
		--deployment-type standalone \
		--acme \
		--password-file /home/step/secrets/password \
		--provisioner-password-file /home/step/secrets/password

# Certificate lifetime: the default is 24h, which is too short for a demo.
if command -v jq >/dev/null 2>&1; then
	jq '.authority.claims = {
	      "minTLSCertDuration": "5m",
	      "maxTLSCertDuration": "8760h",
	      "defaultTLSCertDuration": "2160h"
	    }' ca/config/ca.json > ca/config/ca.json.new
	mv ca/config/ca.json.new ca/config/ca.json
	echo ">> Maximum certificate lifetime set to 1 year."
else
	echo "[warn] jq not installed: certificates will last 24h."
	echo "       Install jq and rerun, or modify"
	echo "       authority.claims in ca/config/ca.json manually"
fi

cp ca/certs/root_ca.crt certs/root_ca.crt

echo
echo ">> Done."
echo "   CA                  : ./ca"
echo "   Client root        : ./certs/root_ca.crt"
echo
echo "   Fingerprint:"
docker run --rm -v "$PWD/certs:/c" --entrypoint step \
	smallstep/step-ca:latest certificate fingerprint /c/root_ca.crt
echo
echo "   Verify now with: docker compose up -d"
