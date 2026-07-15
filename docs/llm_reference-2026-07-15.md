# LLM Reference - 2026-07-15

## Session Summary

Explored the problem space and defined the common abstraction layer between Linux and macOS network
interfaces.

## Key Decisions

- Common subset defined in `docs/ideas.md`: name, index, state, flags, MTU, MAC, IPv4/IPv6 addresses
- Output format designed: header line with name/state/mtu/index, indented address lines with inline
  tags
- Field reference completed with proper ### headings for each category
- CIDR prefix notation used for both platforms (macOS hex netmask converts to prefix length)

## Implementation Notes

- macOS `dynamic` detection: check `autoconf` flag for IPv6, no explicit DHCP marker for IPv4
- macOS state derived from `RUNNING` flag presence, Linux has explicit `state` field
- `ratatui` is for full-screen TUI apps; consider `colored` or `owo-colors` for simple colored text
- User wants table-based output with borders (details TBD)
- User wants JSON output and possibly nushell support

## Missing Considerations

- Error handling for non-existent interfaces, permission denied, no addresses
- Color auto-disable when piped (no TTY)
- Interface ordering in `--all`
- Exit codes for different error conditions

## User Context

- Learning Rust, wants mentorship not solutions
- Focus on readability over comprehensiveness
- Security risk is low (read-only, same info as ifconfig/ip addr)
