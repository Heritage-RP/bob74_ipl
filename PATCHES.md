# Patches

Upstream: https://github.com/Bob74/bob74_ipl (master)

Fork of bob74_ipl for the core of Heritage-RP/PRODUCTION-SERVER. Every patch is generic: a server sets its own values
through convars or other resources (Heritage-RP/PRODUCTION-SERVER docs/dev/forks.md).

| Patch | Kind | Upstream | Files |
|---|---|---|---|
| Villa lots switch: replicated convar `bob74_ipl_mansions` — `villas` (default, as upstream) or `original`: the villas of "A Safehouse in the Hills" are not loaded and the pre-DLC map comes back on their three lots, as the game's `building_controller` script does (no hole on build 3717+, PRODUCTION-SERVER#82, #332, #367) | generic | candidate | `client.lua`, `fxmanifest.lua`, `hrp/mansions.lua`, `tests/lua/mansions_spec.lua` |
| Far view of the pre-DLC lots: the `*_original_lod` maps are requested too; `hei_ch1_09_arc007_slod1.ydr` (the pre-DLC Tongva house at 500-1500 m) embeds the two textures the game no longer ships for it; in the 4 `*_occl_*` maps, 198 occlusion triangles that float over the pre-DLC ground are neutralised. The files are streamed in both modes: with `villas`, the house model is not used and those triangles only stop hiding what is behind them | generic | candidate | `hrp/mansions.lua`, `stream/mansions/**`, `tests/lua/mansions_spec.lua` |
| Look of Floyd's house (Vespucci beach): replicated convar `bob74_ipl_floyd` — `normal` (default, as upstream: the clean furniture) or `bare`: only the stains, for a map that redecorates the house with its own `v_int_61.ytyp` | generic | candidate | `gtav/floyd.lua`, `fxmanifest.lua`, `hrp/floyd.lua`, `tests/lua/floyd_spec.lua` |
| Logs through HrpLog (`@hrp-metrics/lib/log.lua`, first client script) instead of `print` | generic | no | `fxmanifest.lua`, `lib/common.lua`, `dlc_bikers/gang.lua`, `dlc_finance/office*.lua` |
| Tests: `tests/run.sh` runs every `tests/lua/*_spec.lua` in Lua 5.4 through docker (`just test`) | generic | no | `tests/**` |
| Documentation of the fork | generic | no | `README.md`, `PATCHES.md` |
