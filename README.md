# koko-ecosystem-websites

Websites for the Koko ecosystem, one folder per site. Each folder is its own
Netlify project, with that folder set as the project's base directory and its
own `netlify.toml`.

| Folder | URL | Netlify project |
| --- | --- | --- |
| `koko-legal/` | https://koko.legal | `koko-legal` |
| `133studio/` | https://133studio.koko.legal | `koko-133studio` |
| `koko-spaces/` | https://spaces.koko.legal | `koko-spaces` |
| `koko-brain/` | https://brain.koko.legal | `koko-brain` |

`koko-legal/` uses a git submodule for its Hugo theme, so clone with
`git clone --recurse-submodules` (or run `git submodule update --init`).
