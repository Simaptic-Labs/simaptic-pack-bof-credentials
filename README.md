# simaptic-pack-bof-credentials

BOF credential modules (community)

This is an auto-generated Empire module pack. Its modules are generated from
Empire core; do not edit them by hand. See [CONTRIBUTING.md](CONTRIBUTING.md).

- The module list is in [`pack/README.md`](pack/README.md).
- The pack is installed through Empire's module marketplace and the plugin
  registry, not by cloning this repository. See [docs/INSTALLING.md](docs/INSTALLING.md).
- The modules are for authorized security testing, red-team engagements and
  research only. See [docs/SECURITY.md](docs/SECURITY.md).

Documentation: [docs/INSTALLING.md](docs/INSTALLING.md),
[docs/SECURITY.md](docs/SECURITY.md), [CONTRIBUTING.md](CONTRIBUTING.md).

## Sources and licenses

Every vendored source under `src/<tool>/` is pinned to an upstream commit in
[`UPSTREAM.yaml`](UPSTREAM.yaml). CI rebuilds each module's `.o` from that
pinned source. Where upstream ships a LICENSE, `src/<tool>/LICENSE` carries it
verbatim; where upstream has none, `src/<tool>/NOTICE` records the author and
upstream URL + commit.

<!-- sources:start -->
| Source | Upstream | Commit | License |
|---|---|---|---|
| `src/adsyncdump` | [Paradoxis/ADSyncDump-BOF](https://github.com/Paradoxis/ADSyncDump-BOF) | [`13dd5c9`](https://github.com/Paradoxis/ADSyncDump-BOF/tree/13dd5c90e16e25793c40510ebd00fe5b8090dc88) | MIT |
| `src/bofroast` | [sliverarmory/BofRoast](https://github.com/sliverarmory/BofRoast) | [`6354eee`](https://github.com/sliverarmory/BofRoast/tree/6354eeefc052d43ec61d2445f9e3b05ff40437d3) | none |
| `src/credman` | [sliverarmory/CredManBOF](https://github.com/sliverarmory/CredManBOF) | [`5e608ff`](https://github.com/sliverarmory/CredManBOF/tree/5e608ffa0c623b74bd54e4924504e48a07292693) | GPL-2.0 |
| `src/entra_prt` | [wotwot563/aad_prt_bof](https://github.com/wotwot563/aad_prt_bof) | [`822c495`](https://github.com/wotwot563/aad_prt_bof/tree/822c495e8f9bab6222aa9b80378833c7e53e10a0) | MIT |
| `src/nanodump` | [fortra/nanodump](https://github.com/fortra/nanodump) | [`450d5b2`](https://github.com/fortra/nanodump/tree/450d5b23aeba5e0f8f6e5fc826a08997b2237be9) | MIT |
| `src/static_syscalls_dump` | [ajpc500/BOFs](https://github.com/ajpc500/BOFs) | [`d02ee21`](https://github.com/ajpc500/BOFs/tree/d02ee21c5db16fb9504fa524f504a849afb552e5) | none |
| `src/tgtdelegation` | [connormcgarr/tgtdelegation](https://github.com/connormcgarr/tgtdelegation) | [`73a7ef7`](https://github.com/connormcgarr/tgtdelegation/tree/73a7ef77632cb9bd072ddcf2e2fd293fa1663cec) | none |
<!-- sources:end -->
