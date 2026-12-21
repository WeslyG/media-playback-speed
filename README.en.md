# Media Playback Speed

[Русский](README.md)

An extension for desktop Firefox and Chromium-based browsers for changing HTML5 video and audio playback speed in the current tab. Speed through long recordings or slow down a video to catch the details. Pick a preset in the extension popup or use keyboard shortcuts while watching. The toolbar icon shows the current speed when it differs from 1×.

![Extension popup after setting playback speed to 1.7×](store/playback-faster.png)

## Installation

### Chromium

[Install from the Chrome Web Store](https://chromewebstore.google.com/detail/media-playback-speed/nogakpkmohhjejmlaeneehgchaghpbbn)

Download `media-playback-speed-<version>.zip` from [GitHub Releases](https://github.com/WeslyG/media-playback-speed/releases), extract it, and load the folder containing `manifest.json` with **Load unpacked** in developer mode at `chrome://extensions`.

### Desktop Firefox (142+)

For a temporary installation, build the Firefox ZIP below or download the `extension-firefox` artifact from [GitHub Actions](https://github.com/WeslyG/media-playback-speed/actions/workflows/release.yml) and extract the outer archive. Open `about:debugging#/runtime/this-firefox`, click **Load Temporary Add-on**, and select `media-playback-speed-firefox-<version>.zip`. The extension stays active until Firefox restarts. Permanent installation requires Mozilla signing.

## Controls

- The popup offers presets from 0.5× to 10× and a 1× reset button.
- **Alt + Shift + ← / →** decreases or increases speed by 0.1×.
- **Alt + Shift + ↓ / ↑** decreases or increases speed by 1×.
- The extension supports HTML5 players in accessible embedded frames, including players in open Shadow DOM.

## Development and builds

Linux is the primary build environment, including WSL. You need Node.js 24, npm, and `zip`. With the Dev Containers extension in VS Code, open the project with **Reopen in Container**. The container installs the tools and dependencies while the browser can run on the host.

```bash
npm ci
npm run lint
npm run build
npm run build:firefox
npm run lint:firefox
```

Both builds share the code in `extension/`. Run `npm run build` to create `dist/media-playback-speed-<version>.zip` for Chromium. During development, you can load `extension/` directly in Chromium.

Run `npm run build:firefox` to create `dist/media-playback-speed-firefox-<version>.zip` with Firefox background scripts. Rebuild the ZIP and reload the add-on after edits. Run `npm run lint:firefox` to check the packaged ZIP with `web-ext lint`. When bumping versions, update `extension/manifest.json`, `package.json`, and `package-lock.json` together.

GitHub Actions runs Oxlint, builds both ZIPs, and validates the Firefox package on pushes to `main` and pull requests. A `v<version>` tag publishes both ZIPs to GitHub Releases once the checks pass and the version matches the manifest.

Player state is processed locally. [Privacy policy](store/PRIVACY.md) · [Changelog](CHANGELOG.md)
