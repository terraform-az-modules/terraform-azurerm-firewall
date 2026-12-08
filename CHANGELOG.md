# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [v1.0.2] - 2026-12-08
### :sparkles: New Features
- [`adfe892`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/adfe892f3d251173837ad7abe617db4ef45477d7) - add wrapper module for multi-instance Terragrunt support *(commit by [@anmolnagpal](https://github.com/anmolnagpal))*

### :bug: Bug Fixes
- [`cca1fb9`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/cca1fb9af6a22285c29b9406c7e7bd15330a7244) - consolidate versions.tf, remove provider_meta, upgrade to azurerm >= 4.0 *(commit by [@anmolnagpal](https://github.com/anmolnagpal))*
- [`d2864c3`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/d2864c35e936d175545fc6ee3043b518f2233093) - terraform fmt on wrappers *(commit by [@anmolnagpal](https://github.com/anmolnagpal))*
- [`db83ea8`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/db83ea8a4616f71e467888cbd828d156ea7ab27d) - updated skip check to avoid secure scan *(PR [#38](https://github.com/terraform-az-modules/terraform-azurerm-firewall/pull/38) by [@rmalvia-cd](https://github.com/rmalvia-cd))*
- [`2c2136a`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/2c2136a9e0e3192a4d40ba435a08e62391efe2fa) - raise azurerm floor to 4.31.0 for enabled_metric *(PR [#48](https://github.com/terraform-az-modules/terraform-azurerm-firewall/pull/48) by [@tf-bot](https://github.com/tf-bot))*
  - :arrow_lower_right: *fixes issue [#47](https://github.com/terraform-az-modules/terraform-azurerm-firewall/issues/47) opened by [@tf-bot](https://github.com/tf-bot)*

### :wrench: Chores
- [`bb049ec`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/bb049ecad2d397b086faf42aa6ae7e6ab340ce1a) - **deps**: bump actions/checkout from 4 to 6 *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`d031a14`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/d031a144f28f44a84f855afad75993b1250006a6) - **deps**: bump hashicorp/setup-terraform from 3 to 4 *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`218915d`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/218915d38802515ad52e78bfa27b9ddc1c8e0f47) - **deps**: bump terraform-linters/setup-tflint from 4 to 6 *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`c086d2c`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/c086d2c12d361abe38961b54a5673e3bccca6f10) - add provider_meta for API usage tracking *(PR [#17](https://github.com/terraform-az-modules/terraform-azurerm-firewall/pull/17) by [@clouddrove-ci](https://github.com/clouddrove-ci))*
- [`be19562`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/be19562ce56e577ce42a478f6cd64ab76cb40bbe) - **deps**: bump terraform-az-modules/vnet/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`a96a203`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/a96a203fddd70b8bfc63c7e3ad8ae28f55a4e693) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`2759114`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/27591144694dbe22b01c13c7c082d249623461a6) - **deps**: bump terraform-az-modules/subnet/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`34d88aa`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/34d88aa0e3c9599d3492489a8e06713fa0d30eac) - **deps**: bump terraform-az-modules/vnet/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`c005f60`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/c005f606834c7dbff4626a465272136dd11b20ec) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`65af779`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/65af7797561030538f47744ec562cab44b50cd9b) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`9d5449e`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/9d5449eee84f264ebafafffe907150a40d727dcf) - **deps**: bump terraform-az-modules/resource-group/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`37506a1`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/37506a1fef1e5af9cdf513de5bad633845ce270b) - **deps**: bump terraform-az-modules/subnet/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`65008df`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/65008df79eaf65713344e7ce31e9f2608e1aabbb) - **deps**: bump terraform-az-modules/vnet/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`30aeb50`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/30aeb501d9d1751eacccf3566226a4ffb1190f9c) - polish module with basic example, changelog, and version fixes *(PR [#18](https://github.com/terraform-az-modules/terraform-azurerm-firewall/pull/18) by [@clouddrove-ci](https://github.com/clouddrove-ci))*
- [`4c0d0b8`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/4c0d0b899f7c553e065594a30cb8b884d611484e) - **deps**: bump terraform-az-modules/resource-group/azurerm *(PR [#28](https://github.com/terraform-az-modules/terraform-azurerm-firewall/pull/28) by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`08d35e8`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/08d35e82d1cc1fc0f245fc6b8a7ca11cdb06707a) - **deps**: bump terraform-az-modules/subnet/azurerm *(PR [#29](https://github.com/terraform-az-modules/terraform-azurerm-firewall/pull/29) by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`eec8f08`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/eec8f08bcd8b8249a5546023a2edd8972dd32948) - **deps**: bump terraform-az-modules/resource-group/azurerm *(PR [#30](https://github.com/terraform-az-modules/terraform-azurerm-firewall/pull/30) by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`807069e`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/807069e810751219208f7215376ee53f55f32419) - **deps**: bump actions/checkout from 3 to 6 *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`dd5ff19`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/dd5ff192aef0d80da4dfaced6d76a773a2c5a7d7) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`fdab5aa`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/fdab5aab7cb4048a8bfa8c2c7cabffe538ec47f3) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`4f52e87`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/4f52e875e18fc1354884575720e35a32768e6466) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`00ec300`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/00ec300cfb427d176ea4d5777c8d685e792036d0) - **deps**: bump actions/checkout from 6 to 7 *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`b44083c`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/b44083cfcbc4faa05c67567c2576ab2db0b4fd54) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`3f6cb09`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/3f6cb09bd0388d4782f80f459434aea93f1a40c7) - **deps**: bump terraform-az-modules/subnet/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`22c4d3c`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/22c4d3c7b772b02cb70097f543c018c00c00bf23) - **deps**: bump terraform-az-modules/subnet/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`b4f96f8`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/b4f96f8c05490a38d2b74406d3ce55c6bb5fe71e) - **deps**: bump terraform-az-modules/subnet/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`ce82e1f`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/ce82e1f791ce27fbae3a3ebc4ee10ebab4740003) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*
- [`aee15c7`](https://github.com/terraform-az-modules/terraform-azurerm-firewall/commit/aee15c7f4b5b8ebb8c2f602ea751dddcc32bdd2b) - **deps**: bump terraform-az-modules/log-analytics/azurerm *(commit by [@dependabot[bot]](https://github.com/apps/dependabot))*


## [1.0.1] - 2026-03-20

### Changes
- Add provider_meta for API usage tracking
- Add terraform tests and pre-commit CI workflow
- Add SECURITY.md, CONTRIBUTING.md, .releaserc.json
- Standardize pre-commit to antonbabenko v1.105.0
- Set provider: none in tf-checks for validate-only CI
- Bump required_version to >= 1.10.0
[v1.0.2]: https://github.com/terraform-az-modules/terraform-azurerm-firewall/compare/v1.0.1...v1.0.2
