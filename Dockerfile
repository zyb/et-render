
FROM ghcr.io/easytier/easytier:v2.6.4

ENV PORT=10000

ENTRYPOINT ["/sbin/tini", "--", "/bin/sh", "-c"]

# CMD ["exec easytier-core --no-tun --listeners \"ws://0.0.0.0:${PORT}\" --private-mode true --network-name \"${ET_NETWORK_NAME}\" --network-secret \"${ET_NETWORK_SECRET}\" --rpc-portal 127.0.0.1:15888"]
CMD ["printf 'listeners = [\"ws://0.0.0.0:%s\"]\n[network_identity]\nnetwork_name = \"%s\"\nnetwork_secret = \"%s\"\n[flags]\nno_tun = true\nrelay_network_whitelist = \"\"\nprivate_mode = true\ndisable_relay_data = true\n' \"$PORT\" \"$ET_NETWORK_NAME\" \"$ET_NETWORK_SECRET\" > /tmp/easytier.toml && exec easytier-core -c /tmp/easytier.toml --rpc-portal 127.0.0.1:15888"]
