# Prompts & Decisions — Build and Deploy Artifact

## Key Questions & Decisions
- **Service lifecycle management:** Instead of running `./main &` over SSH, I configured a `systemd` unit (`myapp.service`) on `target` so the service survives SSH disconnects and restarts cleanly.
- **Idempotent deploy stretch:**
  - *Question asked to spot the non-idempotent line:* What happens on a second run if `scp` tries to overwrite `/home/laborant/main` while the binary is actively executing, or if `systemctl stop` runs before the unit is loaded?
  - *One-line fix that made it safe to re-run:* Added `sudo systemctl stop myapp.service || true` in the `Jenkinsfile` `Deploy` stage before `scp` overwrites the binary, ensuring the file is unlocked and port `4444` is freed before `systemctl start myapp.service` brings it back up.
