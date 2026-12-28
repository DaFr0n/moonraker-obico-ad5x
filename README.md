# Moonraker-Obico for FlashForge AD5X + Z-Mod

[Moonraker-Obico](https://github.com/TheSpaghettiDetective/moonraker-obico) as a
container image, with the changes a FlashForge AD5X running
[Z-Mod](https://github.com/ghzserg/zmod) needs.

**Image:** `ghcr.io/dafr0n/moonraker-obico-ad5x:latest`

This is an unofficial community project, not affiliated with Obico, FlashForge or Z-Mod.

## What it changes

| Change | Why |
|---|---|
| Does not request or send a Moonraker API key | Z-Mod's Moonraker has API-key authentication turned off and rejects the key |
| Lowers the webcam's `bandwidth_throttle` from `0.004` to `0.0005` | Raises the AD5X webcam from about 1-2 FPS to near its limit of 8-9 |

Everything else is the upstream image. Nothing on the printer is modified.

The changes are made in [`zmod-entrypoint.sh`](zmod-entrypoint.sh) while the image is
built. If upstream changes that code, the build fails and `latest` stays on the last
working version.

## Setup on Unraid

1. Copy [`moonraker-obico.cfg.example`](moonraker-obico.cfg.example) to
   `/mnt/cache/appdata/moonraker-obico/config/moonraker-obico.cfg` and fill in the
   Obico address, the printer address and the linked printer's token.
2. The container runs as user 1000, which must own both folders:

   ```bash
   mkdir -p /mnt/cache/appdata/moonraker-obico/{config,logs}
   chown -R 1000:1000 /mnt/cache/appdata/moonraker-obico/{config,logs}
   ```

3. Install the [Unraid template](Moonraker-Obico-AD5X.xml).

For the whole setup (Obico, this image and the TURN relay), see
[obico-ad5x-unraid](https://github.com/DaFr0n/obico-ad5x-unraid).

## Tags

- `latest`: built from `main`, and again every Monday to pick up upstream releases
- Dated versions, such as `2.2.8-20261228`: to stay on, or return to, a known version
- Branch names: test builds

Every image must pass [`test.sh`](test.sh) before it is published.

## Security

`moonraker-obico.cfg` contains the printer's authentication token. Never publish it.

## Licence

Moonraker-Obico is licensed under the AGPL-3.0, and so is this image. See
[LICENSE](LICENSE). The image labels record the exact upstream image it was built from.
