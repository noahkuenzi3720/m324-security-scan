# m324-security-scan

Basis ist die Pipeline aus `m324-github-workflows-2`, hier erweitert um einen Security-Scan mit Trivy.

This template should help get you started developing with Vue 3 in Vite.

## Recommended IDE Setup

[VS Code](https://code.visualstudio.com/) + [Vue (Official)](https://marketplace.visualstudio.com/items?itemName=Vue.volar) (and disable Vetur).

## Recommended Browser Setup

- Chromium-based browsers (Chrome, Edge, Brave, etc.):
  - [Vue.js devtools](https://chromewebstore.google.com/detail/vuejs-devtools/nhdogjmejiglipccpnnnanhbledajbpd)
  - [Turn on Custom Object Formatter in Chrome DevTools](http://bit.ly/object-formatters)
- Firefox:
  - [Vue.js devtools](https://addons.mozilla.org/en-US/firefox/addon/vue-js-devtools/)
  - [Turn on Custom Object Formatter in Firefox DevTools](https://fxdx.dev/firefox-devtools-custom-object-formatters/)

## Customize configuration

See [Vite Configuration Reference](https://vite.dev/config/).

## Project Setup

```sh
npm install
```

### Compile and Hot-Reload for Development

```sh
npm run dev
```

### Compile and Minify for Production

```sh
npm run build
```

### Run Unit Tests with [Vitest](https://vitest.dev/)

```sh
npm run test:unit
```

### Run End-to-End Tests with [Playwright](https://playwright.dev)

```sh
# Install browsers for the first run
npx playwright install

# When testing on CI, must build the project first
npm run build

# Runs the end-to-end tests
npm run test:e2e
# Runs the tests only on Chromium
npm run test:e2e -- --project=chromium
# Runs the tests of a specific file
npm run test:e2e -- tests/example.spec.ts
# Runs the tests in debug mode
npm run test:e2e -- --debug
```

## test
## test 2

## Git Hook Setup

Nach dem Klonen des Repositories muss der Git-Hook aktiviert werden:

```bash
git config core.hooksPath .githooks
```

## GitHub Actions: Tests, Lint, Tagging

Der Workflow `.github/workflows/ci.yml` startet bei Pull Requests auf `main` und bei Pushes auf `main`.
Unit-Tests, E2E-Tests, Lint und Security-Scan laufen parallel als unabhaengige Jobs.
Der Build startet nur, wenn alle vier erfolgreich sind. Nur erfolgreiche Push-Pipelines auf
`main` erstellen einen neuen Tag mit `scripts/version.sh`.

Lokale Vorbereitung (Node 24 und Git werden empfohlen):

```sh
npm install
npx playwright install
npm run test:unit
npm run build
npm run test:e2e
npm run lint
```

**Wichtig:** Nach dem ersten `npm install` das aktualisierte `package-lock.json`
committen. In den GitHub-Repository-Einstellungen `main` als Hauptbranch verwenden.
Der lokale Branch wurde in dieser Projektkopie von `master` auf `main` umbenannt.

## Security-Scan mit Trivy

Der Job `security` prueft alle `package-lock.json` im Repository auf bekannte Schwachstellen,
inklusive `devDependencies`. Bei `HIGH` oder `CRITICAL` schlaegt er fehl, dann werden `build`
und `tag` uebersprungen. Der Report steht im Job-Log und in der Job Summary des Laufs.

`security-test/` enthaelt ein separates Test-Lockfile fuer den Funktionsnachweis und wird
von der App nicht verwendet:

| Lauf | `minimist` | Ergebnis |
| --- | --- | --- |
| fehlgeschlagen | 1.2.5 | CVE-2021-44906 (CRITICAL), Build und Tag uebersprungen |
| erfolgreich | 1.2.8 | keine HIGH/CRITICAL-Befunde |
