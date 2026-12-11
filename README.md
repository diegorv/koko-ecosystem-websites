# koko-ecosystem-websites

Websites for the Koko ecosystem, one folder per site. Each folder is its own
Vercel project, with that folder set as the project's root directory.

| Folder | URL | Vercel project |
| --- | --- | --- |
| `koko-legal/` | https://koko.legal | `koko-legal` |
| `133studio/` | https://133studio.koko.legal | `koko-133studio` |
| `koko-spaces/` | https://spaces.koko.legal | `koko-spaces` |
| `koko-brain/` | https://brain.koko.legal | `koko-brain` |

`koko-legal/` uses a git submodule for its Hugo theme, so clone with
`git clone --recurse-submodules` (or run `git submodule update --init`).

## Deploy

Every push to `main` builds and publishes all four sites to production; a failed build leaves that site as it was.
A push to any other branch gets preview URLs and does not touch the live sites.

- `koko-legal/` is built with Hugo using the settings in `koko-legal/vercel.json`. The Hugo version is the
  `HUGO_VERSION` environment variable of the Vercel project; change it there when you update Hugo locally.
- The other folders are plain static files, published as they are.
