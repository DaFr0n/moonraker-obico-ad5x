# Moonraker-Obico for FlashForge AD5X + Z-Mod

<p align="center">
  <img src="assets/moonraker-obico-icon.png" alt="Obico owl icon" width="160">
</p>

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

- `latest`: built from `main`. Every Monday it is rebuilt if there is a new upstream
  image, which [`upstream.txt`](upstream.txt) records
- Dated versions, such as `2.2.8-20261228`: to stay on, or return to, a known version
- Branch names: test builds

Every image must pass [`test.sh`](test.sh) before it is published.

## Security

`moonraker-obico.cfg` contains the printer's authentication token. Never publish it.

## Upstream projects, source and attribution

| Project | Used for | Licence |
|---|---|---|
| [Moonraker-Obico](https://github.com/TheSpaghettiDetective/moonraker-obico) by TheSpaghettiDetective | The application and [base image](https://github.com/TheSpaghettiDetective/moonraker-obico/pkgs/container/moonraker-obico) | AGPL-3.0 |
| [Z-Mod](https://github.com/ghzserg/zmod) by ghzserg | The printer software this image is adapted for. Not included | Apache-2.0 |
| [Janus](https://github.com/meetecho/janus-gateway) by Meetecho | Webcam streaming, included in the base image | GPL-3.0 |

The image changes two upstream files while it is built, `moonraker_conn.py` and
`webcam_stream.py`. [`zmod-entrypoint.sh`](zmod-entrypoint.sh) contains every change, so
this repository and the upstream source together are the image's complete source. The
image's labels record the exact upstream image and the commit of this repository.

This work was part of [obico-ad5x-unraid](https://github.com/DaFr0n/obico-ad5x-unraid)
until version 2.1.0. Earlier versions used
[pull request #130](https://github.com/TheSpaghettiDetective/moonraker-obico/pull/130) by
[ddm-j](https://github.com/ddm-j), which upstream has since replaced with its own relay
support.

This image is licensed under the AGPL-3.0, like Moonraker-Obico. See [LICENSE](LICENSE).

**Icon:** the owl logo belongs to Obico (TheSpaghettiDetective). It is used here only to show what
this image is for, and does not mean that the project is official or endorsed.
