# LLM Reference - 2026-07-15

## Session Summary

Explored the problem space and defined the common abstraction layer between Linux and macOS network
interfaces.

## Implementation Notes

- macOS `dynamic` detection: check `autoconf` flag for IPv6, no explicit DHCP marker for IPv4
- `ratatui` is for full-screen TUI apps; consider `colored` or `owo-colors` for simple colored text

## Missing Considerations

- Error handling for non-existent interfaces, permission denied, no addresses
- Color auto-disable when piped (no TTY)
- Interface ordering in `--all`
- Exit codes for different error conditions

## User Context

- Focus on readability over comprehensiveness
- Security risk is low (read-only, same info as ifconfig/ip addr)
