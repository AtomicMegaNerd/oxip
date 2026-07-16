# oxip - Colorful (and oxidized) network interface information on macOS and Linux

This is a very basic command-line utility that is a replacement for tools like `ifconfig` that has
beautiful coloured output.

## Vision

The primary goal for this tool to help me learn Rust. However, I also really hate `ifconfig` on the
Mac so I am scratching my own itch to build something better.

- The tool will have full support for IPv4 and IPv6.
- Use [nix](https://github.com/nix-rust/nix/) crate for network syscall abstractions.
- Use [clap](https://github.com/clap-rs/clap) for cli parsing?
- Eventually have basic theme support with hex codes in a TOML config (hello catppuccin!)
- Work on macOS and Linux
- Focus on readability over being comprehensive
- Maybe a nice way to output as a table visually with borders
- Output as JSON, and maybe nushell?
- Release to nixpkgs
- Also release a Docker image to Docker Hub
- Draw a nice logo (it has to have an Ox of some kind)

## Usage

### All Interfaces

All of these are equivalent and display all interfaces available to the command:

```bash
oxip --all
oxip
```

### Search

Displays the information for a given interface.

```bash
oxip <IFACE_NAME>
```

#### Match against any interface in the specified Subnet

```bash
oxip "192.168.1.0/32"
```

#### Match against any interface with a specific IP

```bash
oxip "192.168.1.232"
```

In all cases where there is no match an error will be returned to the shell along with an error
message.

## LLM

I am using an LLM to help me learn but not to write any code for me here. See
[AGENTS.md](./AGENTS.md) for the specific guidance I am giving to the bots.
