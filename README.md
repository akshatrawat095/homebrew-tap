# AgentGuard Homebrew tap

Install the prebuilt [AgentGuard release](https://github.com/akshatrawat095/AgentGuard/releases) from this third-party tap.

```sh
brew install akshatrawat095/tap/agentguard
agentguard --version
```

Apple Silicon Macs get the CLI and desktop console. Linux x86_64 gets the headless CLI. For terminal approvals, run `agentguard run --interactive --no-ui -- codex` from your project root.

To update, run `brew update` followed by `brew upgrade akshatrawat095/tap/agentguard`. To remove the package, run `brew uninstall akshatrawat095/tap/agentguard`.

See the [project README](https://github.com/akshatrawat095/AgentGuard#quickstart) for setup and coverage limits.
