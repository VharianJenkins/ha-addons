#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
# NetFusion Connect: koppelt einmalig mit dem Kopplungscode und hält danach den Tunnel offen.
set -e

STATE=/data/connect.json
API="$(bashio::config 'api_url' 'https://api.remote.net-fusion.eu')"
API="${API%/}"
CODE="$(bashio::config 'kopplungscode' '' | tr '[:lower:]' '[:upper:]' | tr -d '[:space:]')"

koppeln() {
    bashio::log.info "Kopple mit Code ${CODE:0:3}****-**** ..."
    local antwort status body
    antwort="$(curl -sS -m 30 -w '\n%{http_code}' -X POST "${API}/v1/connect/pair" \
        -H 'Content-Type: application/json' \
        -d "$(jq -n --arg c "${CODE}" '{code: $c}')")" || bashio::exit.nok "Server nicht erreichbar (${API})."
    status="$(tail -n1 <<<"${antwort}")"
    body="$(sed '$d' <<<"${antwort}")"
    if [ "${status}" != "200" ]; then
        bashio::exit.nok "Kopplung abgelehnt: $(jq -r '.detail // .' <<<"${body}" 2>/dev/null || echo "${body}")"
    fi
    umask 077
    jq --arg c "${CODE}" '. + {code: $c}' <<<"${body}" > "${STATE}"
    bashio::log.info "Kopplung erfolgreich."
}

# Neu koppeln, wenn ein neuer Code eingetragen wurde, sonst den gespeicherten Zugang nutzen
if [ -n "${CODE}" ] && { [ ! -s "${STATE}" ] || [ "$(jq -r '.code // ""' "${STATE}")" != "${CODE}" ]; }; then
    koppeln
fi
if [ ! -s "${STATE}" ]; then
    bashio::exit.nok "Bitte den Kopplungscode aus der Bestätigungs-E-Mail in der Konfiguration eintragen."
fi

TOKEN="$(jq -r '.token' "${STATE}")"
SUB="$(jq -r '.subdomain' "${STATE}")"
SERVER="$(jq -r '.server_addr' "${STATE}")"
PORT="$(jq -r '.server_port' "${STATE}")"
URL="$(jq -r '.url' "${STATE}")"
[[ "${SUB}" =~ ^[a-z0-9-]+$ ]] || bashio::exit.nok "Gespeicherter Zugang ist beschädigt – bitte neu koppeln."

# Hinweis zum Proxy-Eintrag. Das Add-on liest die Konfiguration von Home Assistant bewusst nicht.
bashio::log.info "Meldet Home Assistant 400 Bad Request, fehlt in configuration.yaml dieser Eintrag:"
bashio::log.info "http:"
bashio::log.info "  use_x_forwarded_for: true"
bashio::log.info "  trusted_proxies:"
bashio::log.info "    - 172.30.33.0/24"

umask 077
cat > /tmp/frpc.toml <<EOF
serverAddr = "${SERVER}"
serverPort = ${PORT}
loginFailExit = false
transport.protocol = "wss"
transport.tls.trustedCaFile = "/etc/ssl/certs/ca-certificates.crt"
transport.heartbeatInterval = 30
transport.heartbeatTimeout = 90
metadatas.token = "${TOKEN}"
log.to = "console"
log.level = "warn"

[[proxies]]
name = "${SUB}"
type = "http"
localIP = "127.0.0.1"
localPort = 8124
subdomain = "${SUB}"
EOF

nginx
bashio::log.info "Home Assistant ist erreichbar unter: ${URL}"
exec frpc -c /tmp/frpc.toml
