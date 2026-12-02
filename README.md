# `awesome-os/github-hooks`

Org-wide **GitHub push whitelist** and **local-forge → GitHub mirror hooks** for the AwesomeOs ecosystem (paired with [`awesome-os/github-runner`](https://github.com/awesome-os/github-runner)).

> **Why `github-hooks` (not `git-hooks`)?**  
> These hooks specifically govern the **GitHub publication boundary** — keeping private/internal local `git-hooks` cleanly separated.

## What It Enforces

1. **Whitelist-Only GitHub Publication (`forge-mirror.conf`):**
   - Only refs explicitly listed in `forge-mirror.conf` (`<local-forge-ref> <github-url> <github-target-ref>`) are mirrored to GitHub by `hooks/post-receive` or allowed to be pushed directly to `github.com` by `hooks/pre-push`.
   - Experimental, private, archive, and scratch branches stay **100% local** in the sovereign forge (`E:\awesome-os.git`).
   - Branch deletions are never auto-forwarded to GitHub.
2. **Text-Pointer-Only LFS Boundary (`GIT_LFS_SKIP_PUSH=1`):**
   - Binary assets stay in the sovereign LFS store (`E:\awesome-os.lfs`); GitHub receives only commits and tiny text LFS pointers.
3. **Reusable Across Workstations, Bare Forges & `awesome-os/github-runner`:**
   - **Bare Local Forge (server-side mirror):**
     ```powershell
     .\install-hooks.ps1 -Forge E:\awesome-os.git
     ```
   - **Client / `github-runner` (pre-push whitelist guard):**
     ```powershell
     .\install-hooks.ps1 -Global
     ```
     ```sh
     ./install-hooks.sh --global
     ```

## Environment Variables

| Variable | Effect |
| :--- | :--- |
| `GIT_FORGE_NO_GITHUB=1` | Skip GitHub mirroring during offline/batch pushes to the local forge. |
| `GIT_FORGE_MIRROR_CONF=<path>` | Override the path to `forge-mirror.conf`. |
| `GIT_GITHUB_HOOKS_ALLOW=1` | Explicit one-shot override for `hooks/pre-push`. |
