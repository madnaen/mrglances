# mrglances

A fast, lightweight native system monitor inspired by **`glances`**, written **100% in [Mora](https://github.com/MuaraAI/Mora) (`.mr`)**.

- **Built with**: `mora build --native` (**89 KB** native binary, zero Python runtime)
- **Startup (`--version`)**: **2.54 ms** (average of 20 runs on Apple Silicon macOS)
- **License**: MIT

## Benchmark vs `glances` (Python)

Measured on macOS Apple Silicon (`--version` startup latency):

![mrglances vs glances benchmark](docs/benchmark.svg)

| Tool | Startup (`--version`) | Size | Comparison |
| :--- | :---: | :---: | :--- |
| **`mrglances`** *(100% Mora)* | **3.03 ms** | **89 KB** (zero runtime) | **~175x faster** |
| **`glances 5.0.0`** *(Python)* | **530.38 ms** | **14.9 MB** (+ Python 80.3 MB) | baseline |

## Features

- Host, OS, uptime, and load average summary
- CPU brand, core count, and load average (`--cpu`)
- Memory summary (`--mem`)
- Root disk usage (`--disk`)
- Top processes by CPU (`--procs`, `--top <N>`)
- Compact JSON output (`--json`) for scripts & agents

## Build & Install

```bash
make            # compiles src/main.mr -> ./mrglances
make test       # runs smoke tests (tests/smoke.sh)
make install    # installs mrglances to ~/.local/bin
```

## Usage

```bash
mrglances              # full system summary
mrglances --cpu        # CPU & load average only
mrglances --mem        # memory summary only
mrglances --disk       # disk usage only
mrglances --procs      # top processes only
mrglances --top 10     # show top 10 processes
mrglances --json       # compact JSON output
mrglances --version    # version info
mrglances --help       # help message
```

## Repository Structure

```text
mrglances/
├── src/
│   └── main.mr           # 100% Mora source code
├── tests/
│   └── smoke.sh          # Automated CLI smoke tests
├── docs/
│   └── benchmark.svg     # Startup & binary profile card
├── Makefile
├── mora.toml
├── .gitignore
├── LICENSE
└── README.md
```

## License

MIT — see [LICENSE](LICENSE).
