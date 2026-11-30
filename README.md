# sboxns.com

Source of [sboxns.com](https://sboxns.com), the website and docs for
[s&box Network Storage](https://github.com/sbox-cool/sbox-network-storage-server): an open source,
self-hosted game backend for s&box. Served by GitHub Pages from `main`.

- Server and `sbox-ns` CLI: [sbox-network-storage-server](https://github.com/sbox-cool/sbox-network-storage-server)
- Client library and Sync Tool: [sbox-network-storage](https://github.com/sbox-cool/sbox-network-storage)

## Layout

- `index.html`, `install/`, `contact/`, `privacy/`: hand-written pages. Shared header and footer
  live in `partials/` and are copied into pages between `shared:*:start` / `shared:*:end` markers.
- `docs/`: generated, commit-pinned server and library documentation. Do not edit by hand; the
  `Regenerate docs` workflow (`.github/workflows/docs.yml`, tooling in `tools/docs/`) rebuilds it.
- `site.css`, `site.js`, `images/`: assets. The `cache-bust.yml` workflow rewrites `?v=` hashes.

## Preview locally

```sh
python3 -m http.server 8000
```

Then open <http://localhost:8000>.

Bugs in the server or library belong in their own repositories; issues here are for the website.
