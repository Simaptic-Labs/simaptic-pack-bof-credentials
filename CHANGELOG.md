# Changelog

All notable changes to `simaptic-pack-bof-credentials` are documented here, in the
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format. Versions follow
[semver](https://semver.org): patch for a module fix, minor for a new module or
option, major for a removed or renamed module or a removed option.

## [1.1.2] - 2026-12-23

### Fixed

- Rename `agent_language` keyword argument to `beacon_language` in `format_bof_output()` calls to match Simaptic CE's renamed parameter

## [1.1.1]

### Fixed

- Rename `empire.server` imports to `simaptic.server` and fix `context.agent_language` → `context.beacon_language` in all 6 custom-generate modules.
- Pin CI to `simaptic-pack-ci` and rename workflow inputs.

## [1.1.0]

### Added

- New module `entra_prt`: extracts the Entra ID Primary Refresh Token (PRT) via the MicrosoftAccountTokenProvider COM object (BOF port of [aad_prt_bof](https://github.com/wotwot563/aad_prt_bof)).
- New module `adsyncdump`: extracts MSOL_ sync account credentials from a Microsoft Entra Connect server's local ADSync database (BOF port of [ADSyncDump-BOF](https://github.com/Paradoxis/ADSyncDump-BOF)).
- Vendored upstream source and Makefile targets for both new modules so CI builds the `.o` files automatically.

## [1.0.1]

### Changed

- Depends on the `csharp-core` pack (`>=1.1.0`), which ships the RunCOFF loader the .NET agent runs BOF tasks through.

### Fixed

- `nanodump` is now marked `opsec_safe: false`, since it writes a minidump to disk.

## [1.0.0]

### Added

- Initial release: 5 `bof-credentials` modules, split from Empire core:
  `bofroast`, `credman`, `nanodump`, `static_syscalls_dump`, `tgtdelegation`.
  Each `.o` is rebuilt in CI from the pinned upstream source.

### Notes

- `bof_credentials_handlekatz` is held back for the first release: its
  vendored copy was not built from upstream source. Tracked in
  [Simaptic-Labs/simaptic-pack-bof-credentials#1](https://github.com/Simaptic-Labs/simaptic-pack-bof-credentials/issues/1);
  it will return as a later pack release if a source build works.
