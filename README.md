# Home Assistant apps

Add this repository in Home Assistant:<br>
Settings > Apps > App store > ⋮ >
Repositories > (+ Add)<br>
`https://github.com/tjakubo/ha-addons`

| App | Description | Source |
| --- | --- | --- |
| [WireGuard Client](wireguard_client) | Minimal WireGuard client: joins one server, routes only the networks you list. | [ha-wireguard-client](https://github.com/tjakubo/ha-wireguard-client) |

Apps here hold only metadata (config, docs, translations, icons). Their images
are built in each app's source repository; `sync.sh` copies a new release's
metadata over.

## License

[MIT License](LICENSE.md)
