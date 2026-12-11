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

## Deploy

A push to `main` does not deploy. Automatic builds are stopped in all four Netlify projects, because each
production deploy costs Netlify credits (15 each) and the four projects share this repository. Deploy a site by
hand with the script at the root:

```sh
scripts/deploy.sh koko-legal            # publish one site to production
scripts/deploy.sh 133studio koko-brain  # several at once: each one is a production deploy
scripts/deploy.sh --draft koko-spaces   # a draft with its own preview URL; the live site is untouched
```

It refuses a site with uncommitted changes, since it uploads the files on disk. For `koko-legal` it first builds
with the local Hugo (`hugo --cleanDestinationDir`) and uploads `public/`; the others are uploaded as they are. It
needs the Netlify CLI (`netlify`), logged in to the account, and Hugo for `koko-legal` (the version pinned in
`koko-legal/netlify.toml`).
