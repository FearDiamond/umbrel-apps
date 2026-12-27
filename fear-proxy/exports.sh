# The network card that faces the home network.
APP_FEAR_PROXY_INTERFACE="$( (ip -4 route show default 2>/dev/null || true) | awk '{for (i = 1; i < NF; i++) if ($i == "dev") {print $(i + 1); exit}}')"
export APP_FEAR_PROXY_INTERFACE="${APP_FEAR_PROXY_INTERFACE:-eth0}"
