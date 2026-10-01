# Changelog

## v0.9.1.4-ls126

- fully merged with [v0.9.1.4-ls126](https://github.com/linuxserver/docker-kavita/releases/tag/v0.9.1.4-ls126) release of Kavita docker container.
- Upstream jemalloc (`LD_PRELOAD` of `libjemalloc.so.2`) is intentionally not ported: it targets glibc allocator fragmentation, while this app runs on Alpine (musl), which is not affected.

## v0.9.1.4-ls123

- fully merged with [v0.9.1.4-ls123](https://github.com/linuxserver/docker-kavita/releases/tag/v0.9.1.4-ls123) release of Kavita docker container.
- Notable upstream changes: Hardcover recommendations and OAuth support, Mangabaka URL structure update, and a batch of bugfixes (settings not saving, chapter/series age rating derivation, single-page chapter progress, reader breakpoint update, fullscreen icon, audit log search, and more). Full details: [Kareadita/Kavita v0.9.1.4 release notes](https://github.com/Kareadita/Kavita/releases/tag/v0.9.1.4).

## v0.9.1.0-ls122

- fully merged with [v0.9.1.0-ls122](https://github.com/linuxserver/docker-kavita/releases/tag/v0.9.1.0-ls122) release of Kavita docker container.

## v0.9.0.2-ls120

- Initial release of the Kavita Home Assistant app.
- fully merged with [v0.9.0.2-ls120](https://github.com/linuxserver/docker-kavita/releases/tag/v0.9.0.2-ls120) release of Kavita docker container.
- Optional `ssl` support using `/ssl/certfile` and `/ssl/keyfile`.
