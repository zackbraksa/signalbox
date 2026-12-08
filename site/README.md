# Signalbox landing page

A responsive static page for https://signalbox.braksa.xyz/. Cloudflare Pages
project `signalbox` serves this directory directly, with no build step.
Keep `updates/appcast.xml` in the Pages deployment for Sparkle.

The download points to the notarized Signalbox 1.0.2 DMG on GitHub Releases, which supports macOS 14
or later on Apple silicon and Intel. The icon comes from the app assets. The
screenshot is the first-party `Assets/Screenshot.jpg` in the public Signalbox
repository, Git blob `dc335e1a9819abbe72239950a4e7c7a55d9af672`.

Preview locally from this directory.

```fish
python3 -m http.server 4184 --bind 127.0.0.1
```

Open http://127.0.0.1:4184. The page has no runtime dependencies, analytics, or
forms.
