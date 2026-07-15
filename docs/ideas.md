# oxip Ideas

## Linux vs. macOS

Linux and macOS have different abstractions for networking, but this tool is for basic usage so we
are going to present a common subset.

## Common Subset

Fields both platforms can provide, mapped from their native formats:

| Field      | Linux source                        | macOS source                                          |
| ---------- | ----------------------------------- | ----------------------------------------------------- |
| Name       | `enp0s31f6`                         | `en0`                                                 |
| Index      | `2:` (leading number)               | derived from interface name                           |
| State      | `state UP` / `state DOWN`           | `RUNNING` flag or `status: active`                    |
| Flags      | `<BROADCAST,MULTICAST,UP,LOWER_UP>` | `flags=8863<UP,BROADCAST,...>`                        |
| MTU        | `mtu 1500`                          | `mtu 1500`                                            |
| MAC        | `link/ether 6c:4b:...`              | `ether a0:9a:...`                                     |
| IPv4 addrs | `inet 192.168.1.232/24 ... brd ...` | `inet 192.168.1.238 netmask 0xffffff00 broadcast ...` |
| IPv6 addrs | `inet6 addr/prefix scope ...`       | `inet6 addr prefixlen 64 scopeid ...`                 |

### Platform-specific fields dropped (for now)

- Linux: `qlen`, `qdisc`, `group`, `altname`, `valid_lft`/`preferred_lft`, `metric`
- macOS: `options` (TSO4, TSO6...), `nd6 options`, `media`, `status`, `secured`, `scopeid`

### Translation Notes

- Linux prefix `/24` and macOS hex `0xffffff00` both normalize to CIDR prefix length for display.
- Linux `state` is explicit; on macOS derive it from the `RUNNING` flag presence.
- Both give MAC in `xx:xx:xx:xx:xx:xx` — no conversion needed.
- Index on Linux is the leading `2:`; on macOS it must be looked up from the name.
- IPv6 link-local scope maps to `fe80::/10` or the explicit `scope link`/`scopeid` field.

## Suggested Screen Output

### Single Interface

```text
enp0s31f6  UP  mtu 1500  index 2
  mac   6c:4b:90:4f:be:d4
  ipv4  192.168.1.232/24  brd 192.168.1.255  dynamic
  ipv6  2604:3d09:676:2d40:8e4d:771:d950:5015/64  global  dynamic
  ipv6  2604:3d09:676:2d40:6e4b:90ff:fe4f:bed4/64  global  dynamic
  ipv6  fe80::6e4b:90ff:fe4f:bed4/64  link
```

### Multiple Interfaces

All interfaces with (`--all`) or using (`--search`) to search for interfaces with matching subnets
or IP's:

```text
lo         UP  mtu 65536  index 1
  ipv4  127.0.0.1/8
  ipv6  ::1/128  host

enp0s31f6  UP  mtu 1500  index 2
  mac   6c:4b:90:4f:be:d4
  ipv4  192.168.1.232/24  brd 192.168.1.255  dynamic
  ipv6  2604:3d09:676:2d40:8e4d:771:d950:5015/64  global  dynamic
  ipv6  fe80::6e4b:90ff:fe4f:bed4/64  link

docker0    DOWN  mtu 1500  index 3
  mac   02:42:ac:11:00:01
  ipv4  172.17.0.1/16  brd 172.17.255.255
```

### Design Notes

- Header line: name, state, mtu, index — all on one line, separated by whitespace.
- MAC, IPv4, and IPv6 each get their own indented line.
- Multiple addresses of the same type stack vertically.
- Tags like `dynamic`, `deprecated`, `global`, `link` appear inline after the address.
- Colour (later): interface name bold, state green/red, address type labels dimmed, addresses
  bright.

## Field Reference

This is a basic list of what each field in our app will mean.

### Header fields

| Field         | Meaning                   | Notes                                                           |
| ------------- | ------------------------- | --------------------------------------------------------------- |
| `name`        | Interface name            | e.g. `en0`, `enp0s31f6`, `lo`, `docker0`                        |
| `UP` / `DOWN` | Interface state           | Derived from `RUNNING` flag on macOS, explicit `state` on Linux |
| `mtu`         | Maximum Transmission Unit | Largest packet size in bytes the interface can send             |
| `index`       | Interface index           | Kernel-assigned numeric identifier                              |

### Address types

| Field  | Meaning                | Notes                                                 |
| ------ | ---------------------- | ----------------------------------------------------- |
| `mac`  | Hardware (MAC) address | 48-bit Ethernet address in `xx:xx:xx:xx:xx:xx` format |
| `ipv4` | IPv4 address           | Shown with CIDR prefix length (e.g. `/24`)            |
| `ipv6` | IPv6 address           | Shown with prefix length (e.g. `/64`)                 |

### IPv4 fields

| Field | Meaning           | Notes                                 |
| ----- | ----------------- | ------------------------------------- |
| `brd` | Broadcast address | The broadcast address for this subnet |

### IPv4 tags

| Tag       | Meaning              | Notes                                                |
| --------- | -------------------- | ---------------------------------------------------- |
| `dynamic` | Dynamically assigned | Address obtained via DHCP, not statically configured |

### IPv6 tags

| Tag          | Meaning              | Notes                                                             |
| ------------ | -------------------- | ----------------------------------------------------------------- |
| `global`     | Global scope         | Routable on the public internet                                   |
| `link`       | Link-local scope     | Only valid on the local network segment (`fe80::/10`)             |
| `host`       | Host scope           | Loopback or host-only address (`::1`)                             |
| `dynamic`    | Dynamically assigned | Address obtained via SLAAC or DHCPv6                              |
| `deprecated` | Deprecated           | Address is still valid but should not be used for new connections |
