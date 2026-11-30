# sboxns.com

The source for [sboxns.com](https://sboxns.com), the landing page, install guide, privacy page and documentation site for the self-hosted s&box Network Storage server.

The site is static HTML, CSS and JavaScript served by GitHub Pages from the `main` branch. There is no build server and no runtime dependency beyond the browser.

## Related repositories

- [sbox-cool/sbox-network-storage-server](https://github.com/sbox-cool/sbox-network-storage-server): the server that this site documents.
- [sbox-cool/sbox-network-storage](https://github.com/sbox-cool/sbox-network-storage): the frontend library for s&box games.

## What is in this repo

- `index.html`, `install/`, `privacy/`, `contact/`, `404.html`: hand-written pages.
- `partials/`: the shared header and footer. `tools/build-pages.mjs` injects them into the hand-written pages between the `shared:header` and `shared:footer` markers.
- `site.css`, `site.js`, `theme.js`: shared styling and behavior.
- `images/`: icons and images. Icons live in one SVG sprite, `images/icons.svg`.
- `docs/`, `sitemap.xml`, `llms.txt`: generated documentation output. Do not edit by hand.
- `tools/docs/`: the documentation generator, which reads the server and library sources and writes the generated output.
- `tools/cache-bust.mjs`: rewrites the `?v=` hashes on local CSS, JS and SVG references so browsers fetch new assets after a change.

## Updating the hand-written pages

After editing a partial, a hand-written page or any shared asset:

```sh
node tools/build-pages.mjs
node tools/cache-bust.mjs
```

Commit the result. Do not edit the injected header or footer copies directly, and do not edit the `?v=` hashes by hand.

## Documentation regeneration

The `docs.yml` workflow regenerates the documentation daily at 05:23 UTC. It also runs on manual dispatch and on pull requests that touch `tools/docs/`. The workflow installs dependencies, checks the revisions and versions, checks links, runs the tests, cache-busts the output and commits `docs/`, `sitemap.xml`, `llms.txt`, `tools/docs/sbox-revisions.json`, `index.html`, `install` and `discord-invite` back to `main`.

To refresh the generated output locally:

```sh
cd tools/docs
npm ci
npm run build
npm run check:links
npm test
```

Then run `node tools/cache-bust.mjs` from the repo root and commit the changes.

## Previewing locally

Run a static server from the repo root. The pages use absolute paths such as `/site.css`, so the server must start at the root of the repo:

```sh
python3 -m http.server 8000
```

Open `http://localhost:8000/`.

## Contributing

Open an issue or a pull request. Keep copy plain and specific, avoid em and en dashes, and keep one accent color across the site.
