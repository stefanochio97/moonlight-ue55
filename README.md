# Moonlight UE55

Moonlight (NaCl) for the Samsung UE55MU7000 (2017, Tizen 3.0).

- C++ / streaming core: [parsawhh/moonlight-tizen-nacl](https://github.com/parsawhh/moonlight-tizen-nacl) at `bb12d89` (updated moonlight-common-c, Bluetooth controller fixes), with gamepad debug output turned off.
- UI: [brornski/moonlight-samsung-tv](https://github.com/brornski/moonlight-samsung-tv) (Back exits the stream, Play/Pause opens settings, 15 s no-video exit), plus: max 1080p, default 1080p60 20 Mbps, Italian messages, own app id `MLmu7000UE.Moonlight`.
- Upstream: [OneLiberty/moonlight-tizen-nacl](https://github.com/OneLiberty/moonlight-tizen-nacl), [moonlight-chrome](https://github.com/moonlight-stream/moonlight-chrome).

GitHub Actions builds the unsigned `app` folder and publishes it as a release (`MoonlightUE55-app.zip`). It is signed and installed on the PC with `installa.ps1` and Tizen Studio.
