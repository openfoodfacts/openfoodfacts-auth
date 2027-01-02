# Changelog

## [1.0.0](https://github.com/openfoodfacts/openfoodfacts-auth/compare/v0.3.0...v1.0.0) (2027-01-02)


### ⚠ BREAKING CHANGES

* **deps:** every realm where the OFF client is used to call the Admin REST API must assign the kc-admin-api client scope (optional is sufficient). Without it, Keycloak 26.8.2+ rejects the client-credentials token on Admin API requests.

### Bug Fixes

* Add translations for password reset actions ([#466](https://github.com/openfoodfacts/openfoodfacts-auth/issues/466)) ([5189fd6](https://github.com/openfoodfacts/openfoodfacts-auth/commit/5189fd6d02e34af893aa0d62b64737e69864122b))
* **deps:** Bump Keycloak from 26.8.3 to 26.8.4 ([#497](https://github.com/openfoodfacts/openfoodfacts-auth/issues/497)) ([d41d13c](https://github.com/openfoodfacts/openfoodfacts-auth/commit/d41d13c6af65f8d213c3cb740501fe4804230e0f))
* Incorrect PostgreSQL IP address for production ([#451](https://github.com/openfoodfacts/openfoodfacts-auth/issues/451)) ([fb42965](https://github.com/openfoodfacts/openfoodfacts-auth/commit/fb42965861ba8a0a6d5e5bba6d0bd65b9aad7910))
* **Makefile:** quote `DEPS_DIR` etc. ([#455](https://github.com/openfoodfacts/openfoodfacts-auth/issues/455)) ([ebf7674](https://github.com/openfoodfacts/openfoodfacts-auth/commit/ebf7674fe2b5ef5bea0e8daec3d2c12e05ad5bce))
* Run migrations as a specfic user rather than using the default root user ([#461](https://github.com/openfoodfacts/openfoodfacts-auth/issues/461)) ([1c43b7d](https://github.com/openfoodfacts/openfoodfacts-auth/commit/1c43b7d12664a80988326a11e21b41e07c880a2b))


### Translations

* New Crowdin translations to review and merge ([#474](https://github.com/openfoodfacts/openfoodfacts-auth/issues/474)) ([4e5a7c2](https://github.com/openfoodfacts/openfoodfacts-auth/commit/4e5a7c2c492bc166594a52c7bb2c2ee3609749ba))
* New Crowdin translations to review and merge ([#491](https://github.com/openfoodfacts/openfoodfacts-auth/issues/491)) ([764a521](https://github.com/openfoodfacts/openfoodfacts-auth/commit/764a521f08a97697a0a683948304e9d08c6de95f))


### Technical

* Add language mappings to crowdin.yml ([#368](https://github.com/openfoodfacts/openfoodfacts-auth/issues/368)) ([6e15112](https://github.com/openfoodfacts/openfoodfacts-auth/commit/6e15112686edb6d99f584c53fdc7273e48434d16))
* add Verify Actions Lock workflow and update actions.lock ([#494](https://github.com/openfoodfacts/openfoodfacts-auth/issues/494)) ([f51d2ac](https://github.com/openfoodfacts/openfoodfacts-auth/commit/f51d2acd957ad0c9bf9e274349701a6e484c8364))
* **deps-dev:** bump @babel/runtime from 7.29.10 to 7.29.16 ([#484](https://github.com/openfoodfacts/openfoodfacts-auth/issues/484)) ([deb9a8c](https://github.com/openfoodfacts/openfoodfacts-auth/commit/deb9a8c56dac2ef799af057fc9c50b42f6677dca))
* **deps-dev:** bump cross-spawn from 7.0.6 to 7.1.2 ([#487](https://github.com/openfoodfacts/openfoodfacts-auth/issues/487)) ([dbbd55b](https://github.com/openfoodfacts/openfoodfacts-auth/commit/dbbd55b217bfa7e91d333993ad36b62eb4b3a020))
* **deps-dev:** bump fast-uri from 3.1.8 to 3.1.9 ([#468](https://github.com/openfoodfacts/openfoodfacts-auth/issues/468)) ([395d7b5](https://github.com/openfoodfacts/openfoodfacts-auth/commit/395d7b546f5b8c2022f04cbc2e90bb64bc6fa76b))
* **deps-dev:** bump fast-xml-parser from 5.11.2 to 5.12.1 ([#479](https://github.com/openfoodfacts/openfoodfacts-auth/issues/479)) ([b849814](https://github.com/openfoodfacts/openfoodfacts-auth/commit/b8498149d19dc05b1e60d24739cee39b39cf0456))
* **deps-dev:** bump org.apache.maven.plugins:maven-surefire-plugin ([#496](https://github.com/openfoodfacts/openfoodfacts-auth/issues/496)) ([5afdca3](https://github.com/openfoodfacts/openfoodfacts-auth/commit/5afdca319b015baf0de5c1a18d04a433e12e388c))
* **deps-dev:** bump qs from 6.16.0 to 6.17.1 ([#469](https://github.com/openfoodfacts/openfoodfacts-auth/issues/469)) ([1c79ac7](https://github.com/openfoodfacts/openfoodfacts-auth/commit/1c79ac7d3a56b510c05ac19b0365660d8d468e8b))
* **deps-dev:** bump the maven-dev group with 3 updates ([#471](https://github.com/openfoodfacts/openfoodfacts-auth/issues/471)) ([960240b](https://github.com/openfoodfacts/openfoodfacts-auth/commit/960240bae407ee7c4d7e41c6b0995e8d7934050f))
* **deps-dev:** bump the npm-dev group across 1 directory with 34 updates ([#488](https://github.com/openfoodfacts/openfoodfacts-auth/issues/488)) ([30d3835](https://github.com/openfoodfacts/openfoodfacts-auth/commit/30d3835a20a61c0a50f3f58ca78e99865b2a2677))
* **deps-dev:** bump the npm-dev group with 26 updates ([#473](https://github.com/openfoodfacts/openfoodfacts-auth/issues/473)) ([08b7c4f](https://github.com/openfoodfacts/openfoodfacts-auth/commit/08b7c4f4d1b2528c144d92586a9dfe82ecab132e))
* **deps-dev:** bump the npm-dev group with 3 updates ([#502](https://github.com/openfoodfacts/openfoodfacts-auth/issues/502)) ([4f5cb58](https://github.com/openfoodfacts/openfoodfacts-auth/commit/4f5cb582474aafe4632b4ebeba29d9f3b2a9821b))
* **deps-dev:** bump the npm-dev group with 31 updates ([#501](https://github.com/openfoodfacts/openfoodfacts-auth/issues/501)) ([a3db9e5](https://github.com/openfoodfacts/openfoodfacts-auth/commit/a3db9e5e23892a738aec85bfa835149aa309d695))
* **deps:** bump ip-address from 10.7.3 to 10.7.5 ([#464](https://github.com/openfoodfacts/openfoodfacts-auth/issues/464)) ([9e486a2](https://github.com/openfoodfacts/openfoodfacts-auth/commit/9e486a2fedfa94df349784192dfa61b5051a6ae3))
* **deps:** bump postcss-selector-parser from 7.1.6 to 7.2.1 ([#499](https://github.com/openfoodfacts/openfoodfacts-auth/issues/499)) ([cca08cf](https://github.com/openfoodfacts/openfoodfacts-auth/commit/cca08cf02ef62d5459fc4d0365966795acd6af73))
* **deps:** bump the github-actions group with 2 updates ([#472](https://github.com/openfoodfacts/openfoodfacts-auth/issues/472)) ([6b6f60b](https://github.com/openfoodfacts/openfoodfacts-auth/commit/6b6f60bea93477b10c4a27f126fa9dc60f0f0529))
* **deps:** bump the github-actions group with 6 updates ([#500](https://github.com/openfoodfacts/openfoodfacts-auth/issues/500)) ([b01c638](https://github.com/openfoodfacts/openfoodfacts-auth/commit/b01c6389466ad00989a32d41ddf8592b1cd4d198))
* **deps:** bump the github-actions group with 7 updates ([#482](https://github.com/openfoodfacts/openfoodfacts-auth/issues/482)) ([8220138](https://github.com/openfoodfacts/openfoodfacts-auth/commit/8220138ef1de8cc220989eed05077a12210cb222))
* **deps:** bump the maven-production group across 1 directory with 7 updates ([#481](https://github.com/openfoodfacts/openfoodfacts-auth/issues/481)) ([5dea0d2](https://github.com/openfoodfacts/openfoodfacts-auth/commit/5dea0d279776332cc1e703c1ecba6a728aa6cc3c))
* **deps:** bump undici from 6.28.1 to 6.29.1 ([#465](https://github.com/openfoodfacts/openfoodfacts-auth/issues/465)) ([4d841fb](https://github.com/openfoodfacts/openfoodfacts-auth/commit/4d841fb9f2e260d811b661ceee1129598e27191f))
* fall back to GITHUB_TOKEN for Keycloak version check checkout and limit workflow ([#485](https://github.com/openfoodfacts/openfoodfacts-auth/issues/485)) ([d670d97](https://github.com/openfoodfacts/openfoodfacts-auth/commit/d670d974030a426bfe71cba16988abf6ae35058b))
* gh actions-lock ([#477](https://github.com/openfoodfacts/openfoodfacts-auth/issues/477)) ([86e19cc](https://github.com/openfoodfacts/openfoodfacts-auth/commit/86e19ccdb03e62540c304581f5b0582f105d95b2))
* harden workflows and reduce pull_request_target usage ([#489](https://github.com/openfoodfacts/openfoodfacts-auth/issues/489)) ([4434396](https://github.com/openfoodfacts/openfoodfacts-auth/commit/44343961a47db369fa39a3e8e9ba4c35e4fa7eb4))
* replace pull_request_target with pull_request ([#486](https://github.com/openfoodfacts/openfoodfacts-auth/issues/486)) ([f95bda1](https://github.com/openfoodfacts/openfoodfacts-auth/commit/f95bda14a2f05cfc867d2582e85869f7ebed30d9))
* run PR author auto-assign on a daily schedule ([#490](https://github.com/openfoodfacts/openfoodfacts-auth/issues/490)) ([dfedaa0](https://github.com/openfoodfacts/openfoodfacts-auth/commit/dfedaa034e01ed3e65e6b98fd90bd9e907c09fbc))
* run PR automation on twice-daily schedule instead of pull_request_target ([#493](https://github.com/openfoodfacts/openfoodfacts-auth/issues/493)) ([7167771](https://github.com/openfoodfacts/openfoodfacts-auth/commit/71677717f8d01812a660a3fc5028c9a935168da9))
* use actions/github-script for pull request auto-assignment ([#492](https://github.com/openfoodfacts/openfoodfacts-auth/issues/492)) ([4135715](https://github.com/openfoodfacts/openfoodfacts-auth/commit/41357153d8b0b25ed43ff94d4f6d8d3364df2aef))

## [0.3.0](https://github.com/openfoodfacts/openfoodfacts-auth/compare/v0.2.2...v0.3.0) (2026-10-12)


### Features

* live username availability feedback during signup ([#373](https://github.com/openfoodfacts/openfoodfacts-auth/issues/373)) ([15175a6](https://github.com/openfoodfacts/openfoodfacts-auth/commit/15175a6a84093f6e375bb3de115cd938f9b98114))


### Bug Fixes

* **ci:** correct tag handling in Docker image digest resolution ([#371](https://github.com/openfoodfacts/openfoodfacts-auth/issues/371)) ([e17114e](https://github.com/openfoodfacts/openfoodfacts-auth/commit/e17114e02f803deb43215207e0983c1ff6ebb933))
* **deps:** Update Keycloak version to 26.5.7 ([#351](https://github.com/openfoodfacts/openfoodfacts-auth/issues/351)) ([fdf0421](https://github.com/openfoodfacts/openfoodfacts-auth/commit/fdf0421ebdc0535fd9426588c267ae5be3bd5edc))
* **deps:** Update Keycloak version to 26.6.1 ([#364](https://github.com/openfoodfacts/openfoodfacts-auth/issues/364)) ([fc808a6](https://github.com/openfoodfacts/openfoodfacts-auth/commit/fc808a6b30239ed491c737bf9bccf9a08e4baf42))
* update Redis URL in container deployment workflow ([#333](https://github.com/openfoodfacts/openfoodfacts-auth/issues/333)) ([5e8f4ef](https://github.com/openfoodfacts/openfoodfacts-auth/commit/5e8f4efab1ccebf8b57bdb9a9c307c0583a01a9d))


### Translations

* New Crowdin translations to review and merge ([#324](https://github.com/openfoodfacts/openfoodfacts-auth/issues/324)) ([b9abd25](https://github.com/openfoodfacts/openfoodfacts-auth/commit/b9abd25545ab8d31bbd6dcef50e209d985a68586))
* New Crowdin translations to review and merge ([#355](https://github.com/openfoodfacts/openfoodfacts-auth/issues/355)) ([5ff7635](https://github.com/openfoodfacts/openfoodfacts-auth/commit/5ff763541544bf75a8b61dc673caa38f7c537dfa))
* New Crowdin translations to review and merge ([#372](https://github.com/openfoodfacts/openfoodfacts-auth/issues/372)) ([443b3b9](https://github.com/openfoodfacts/openfoodfacts-auth/commit/443b3b9f7e58a7b0ea444c0e42157bccd22fb5ae))
* New Crowdin translations to review and merge ([#392](https://github.com/openfoodfacts/openfoodfacts-auth/issues/392)) ([caae32d](https://github.com/openfoodfacts/openfoodfacts-auth/commit/caae32dcfab49cef2f90ea6a12d116cfa681ad4e))
* New Crowdin translations to review and merge ([#415](https://github.com/openfoodfacts/openfoodfacts-auth/issues/415)) ([84a778e](https://github.com/openfoodfacts/openfoodfacts-auth/commit/84a778e76b144cb529bedfcfc5a92316d808350b))
* New Crowdin translations to review and merge ([#431](https://github.com/openfoodfacts/openfoodfacts-auth/issues/431)) ([4e5c3dd](https://github.com/openfoodfacts/openfoodfacts-auth/commit/4e5c3dda94b3697a7242b8554d72906f267958e1))
* New Crowdin translations to review and merge ([#434](https://github.com/openfoodfacts/openfoodfacts-auth/issues/434)) ([0ec84f1](https://github.com/openfoodfacts/openfoodfacts-auth/commit/0ec84f11fd41261cadda85f0c62fb4e91a2c429c))
* New Crowdin translations to review and merge. ([#411](https://github.com/openfoodfacts/openfoodfacts-auth/issues/411)) ([2d0d48e](https://github.com/openfoodfacts/openfoodfacts-auth/commit/2d0d48e7f37985f2c1c58363c5d484d8bd649bc9))


### Technical

* **deps-dev:** bump @aws-sdk/util-arn-parser from 3.972.3 to 3.972.39 ([#424](https://github.com/openfoodfacts/openfoodfacts-auth/issues/424)) ([10542cc](https://github.com/openfoodfacts/openfoodfacts-auth/commit/10542ccbb6ab1d229968fd0b962ba745fac4bd6e))
* **deps-dev:** bump @protobufjs/fetch from 1.1.0 to 1.1.1 ([#423](https://github.com/openfoodfacts/openfoodfacts-auth/issues/423)) ([cd7668c](https://github.com/openfoodfacts/openfoodfacts-auth/commit/cd7668c738f69598301879fd59b969fb513a846c))
* **deps-dev:** bump @smithy/util-config-provider from 4.2.2 to 4.5.2 ([#422](https://github.com/openfoodfacts/openfoodfacts-auth/issues/422)) ([e54dcfb](https://github.com/openfoodfacts/openfoodfacts-auth/commit/e54dcfb5312e7b47d4e5bc159ab3aa31857006d9))
* **deps-dev:** bump @smithy/util-uri-escape from 4.2.2 to 4.5.2 ([#425](https://github.com/openfoodfacts/openfoodfacts-auth/issues/425)) ([6b0c239](https://github.com/openfoodfacts/openfoodfacts-auth/commit/6b0c2395d818962a1958787aac968f03760cfde6))
* **deps-dev:** bump browserslist from 4.28.2 to 4.28.8 ([#428](https://github.com/openfoodfacts/openfoodfacts-auth/issues/428)) ([07b3eb9](https://github.com/openfoodfacts/openfoodfacts-auth/commit/07b3eb999c81e6ec1df44a513654198a30e4d73d))
* **deps-dev:** bump com.redis:testcontainers-redis ([#449](https://github.com/openfoodfacts/openfoodfacts-auth/issues/449)) ([d6e9f03](https://github.com/openfoodfacts/openfoodfacts-auth/commit/d6e9f033d59981f67aba299a7af91e7990713a5a))
* **deps-dev:** bump dompurify from 3.3.1 to 3.3.3 ([#339](https://github.com/openfoodfacts/openfoodfacts-auth/issues/339)) ([f243e8d](https://github.com/openfoodfacts/openfoodfacts-auth/commit/f243e8db2be0d278aaefdc56d96a69dbc7e6e7ee))
* **deps-dev:** bump dompurify from 3.3.3 to 3.4.0 ([#352](https://github.com/openfoodfacts/openfoodfacts-auth/issues/352)) ([f781942](https://github.com/openfoodfacts/openfoodfacts-auth/commit/f781942097419caedabe7f80c7a0c35e2a822813))
* **deps-dev:** bump dompurify from 3.4.11 to 3.4.12 ([#401](https://github.com/openfoodfacts/openfoodfacts-auth/issues/401)) ([6b06a14](https://github.com/openfoodfacts/openfoodfacts-auth/commit/6b06a14a1fecab3c989252058d7673f561716006))
* **deps-dev:** bump dompurify from 3.4.12 to 3.4.13 ([#413](https://github.com/openfoodfacts/openfoodfacts-auth/issues/413)) ([461299e](https://github.com/openfoodfacts/openfoodfacts-auth/commit/461299ed31acf316af6401b82a46151b1b5d804b))
* **deps-dev:** bump dompurify from 3.4.2 to 3.4.11 ([#385](https://github.com/openfoodfacts/openfoodfacts-auth/issues/385)) ([107bdc3](https://github.com/openfoodfacts/openfoodfacts-auth/commit/107bdc340014d4ad429768fe8445c32b1778a893))
* **deps-dev:** bump fast-uri from 3.1.0 to 3.1.2 ([#362](https://github.com/openfoodfacts/openfoodfacts-auth/issues/362)) ([a162b13](https://github.com/openfoodfacts/openfoodfacts-auth/commit/a162b13414108021a5b3d3d2099a974d47752629))
* **deps-dev:** bump fast-uri from 3.1.2 to 3.1.4 ([#402](https://github.com/openfoodfacts/openfoodfacts-auth/issues/402)) ([235cfa1](https://github.com/openfoodfacts/openfoodfacts-auth/commit/235cfa1a573e4b36026519f3a1dff9df1c9eeede))
* **deps-dev:** bump fast-uri from 3.1.4 to 3.1.5 ([#410](https://github.com/openfoodfacts/openfoodfacts-auth/issues/410)) ([9817871](https://github.com/openfoodfacts/openfoodfacts-auth/commit/981787170ae76f3186c6eb65b7eabdc94625e261))
* **deps-dev:** bump fast-uri from 3.1.5 to 3.1.7 ([#427](https://github.com/openfoodfacts/openfoodfacts-auth/issues/427)) ([b357467](https://github.com/openfoodfacts/openfoodfacts-auth/commit/b357467de81518243b725f859ba0268fa3afdba2))
* **deps-dev:** bump fast-xml-builder from 1.1.4 to 1.2.0 ([#361](https://github.com/openfoodfacts/openfoodfacts-auth/issues/361)) ([79a45e2](https://github.com/openfoodfacts/openfoodfacts-auth/commit/79a45e2c0738cf4347879ac321dc9d528e4cb2db))
* **deps-dev:** bump mermaid from 11.14.0 to 11.15.0 ([#365](https://github.com/openfoodfacts/openfoodfacts-auth/issues/365)) ([0d82822](https://github.com/openfoodfacts/openfoodfacts-auth/commit/0d82822a367296c8559ee167046d67c19f11f900))
* **deps-dev:** bump mermaid from 11.15.0 to 11.16.1 ([#412](https://github.com/openfoodfacts/openfoodfacts-auth/issues/412)) ([b30df78](https://github.com/openfoodfacts/openfoodfacts-auth/commit/b30df78e850f7d53ab7ffe9299154c44add0e44d))
* **deps-dev:** bump org.junit.jupiter:junit-jupiter-api ([#405](https://github.com/openfoodfacts/openfoodfacts-auth/issues/405)) ([2969cd9](https://github.com/openfoodfacts/openfoodfacts-auth/commit/2969cd9500d1bdde227bd8039f62a589ff7f91ec))
* **deps-dev:** bump org.junit.jupiter:junit-jupiter-api from 6.1.2 to 6.1.3 ([#418](https://github.com/openfoodfacts/openfoodfacts-auth/issues/418)) ([0304f16](https://github.com/openfoodfacts/openfoodfacts-auth/commit/0304f1639353435694af77bf5dfdca4c9b23206c))
* **deps-dev:** bump org.testcontainers:testcontainers ([#345](https://github.com/openfoodfacts/openfoodfacts-auth/issues/345)) ([8e31a45](https://github.com/openfoodfacts/openfoodfacts-auth/commit/8e31a458c426ae06efa1d342103e21110f2240d0))
* **deps-dev:** bump org.testcontainers:testcontainers ([#358](https://github.com/openfoodfacts/openfoodfacts-auth/issues/358)) ([08bf47b](https://github.com/openfoodfacts/openfoodfacts-auth/commit/08bf47bd8af5ead2a0d68ff476e641c5e5c1fc62))
* **deps-dev:** bump protobufjs from 7.5.4 to 7.5.5 ([#353](https://github.com/openfoodfacts/openfoodfacts-auth/issues/353)) ([05b2c4e](https://github.com/openfoodfacts/openfoodfacts-auth/commit/05b2c4e4e7a12c492b51d8088d7bf8a128f484c6))
* **deps-dev:** bump qs from 6.14.1 to 6.15.0 ([#327](https://github.com/openfoodfacts/openfoodfacts-auth/issues/327)) ([18919ee](https://github.com/openfoodfacts/openfoodfacts-auth/commit/18919eeab33681508fda217e04c54a2261f26f44))
* **deps-dev:** bump qs from 6.15.1 to 6.15.2 ([#370](https://github.com/openfoodfacts/openfoodfacts-auth/issues/370)) ([af0515e](https://github.com/openfoodfacts/openfoodfacts-auth/commit/af0515e02b691fe8c391983cedfc59faa4076c27))
* **deps-dev:** bump simple-git from 3.30.0 to 3.33.0 ([#338](https://github.com/openfoodfacts/openfoodfacts-auth/issues/338)) ([46149a6](https://github.com/openfoodfacts/openfoodfacts-auth/commit/46149a6ebaea61c5131278615b121c8b59c0b828))
* **deps-dev:** bump the maven-dev group with 2 updates ([#387](https://github.com/openfoodfacts/openfoodfacts-auth/issues/387)) ([4869cb8](https://github.com/openfoodfacts/openfoodfacts-auth/commit/4869cb83bcb03f7792db94dc4cfb44c8d94fd701))
* **deps-dev:** bump the maven-dev group with 2 updates ([#435](https://github.com/openfoodfacts/openfoodfacts-auth/issues/435)) ([275d290](https://github.com/openfoodfacts/openfoodfacts-auth/commit/275d2903595a6293c6908023de3f22aec371fdbf))
* **deps-dev:** bump the maven-dev group with 3 updates ([#329](https://github.com/openfoodfacts/openfoodfacts-auth/issues/329)) ([738d5d0](https://github.com/openfoodfacts/openfoodfacts-auth/commit/738d5d02873387f089d8f8ffbc0a9dfff912d610))
* **deps-dev:** bump the maven-dev group with 3 updates ([#377](https://github.com/openfoodfacts/openfoodfacts-auth/issues/377)) ([79c2017](https://github.com/openfoodfacts/openfoodfacts-auth/commit/79c201777c057d44c1998c934edfc4d79d134d70))
* **deps-dev:** bump the npm-dev group across 1 directory with 37 updates ([#348](https://github.com/openfoodfacts/openfoodfacts-auth/issues/348)) ([db102c1](https://github.com/openfoodfacts/openfoodfacts-auth/commit/db102c19a4415cdab37362db548c55dd4a6a891b))
* **deps-dev:** bump the npm-dev group across 1 directory with 5 updates ([#350](https://github.com/openfoodfacts/openfoodfacts-auth/issues/350)) ([68da717](https://github.com/openfoodfacts/openfoodfacts-auth/commit/68da717b93e688d50e1dfae979fa0d2a1c9d3313))
* **deps-dev:** bump the npm-dev group across 1 directory with 62 updates ([#341](https://github.com/openfoodfacts/openfoodfacts-auth/issues/341)) ([ec79f6f](https://github.com/openfoodfacts/openfoodfacts-auth/commit/ec79f6ffd932a5df873df8ad141245248ebb898b))
* **deps-dev:** bump the npm-dev group across 1 directory with 95 updates ([#363](https://github.com/openfoodfacts/openfoodfacts-auth/issues/363)) ([ccacf40](https://github.com/openfoodfacts/openfoodfacts-auth/commit/ccacf40615f7be81dc9eb7b5f79785fa0da11e32))
* **deps-dev:** bump the npm-dev group with 21 updates ([#445](https://github.com/openfoodfacts/openfoodfacts-auth/issues/445)) ([6173329](https://github.com/openfoodfacts/openfoodfacts-auth/commit/6173329b3e27ec562a1f2ddd1b992e89012edc06))
* **deps-dev:** bump the npm-dev group with 33 updates ([#347](https://github.com/openfoodfacts/openfoodfacts-auth/issues/347)) ([b36dafc](https://github.com/openfoodfacts/openfoodfacts-auth/commit/b36dafcc931c14357a1f36fdf3f993fa47ce2919))
* **deps-dev:** bump the npm-dev group with 33 updates ([#450](https://github.com/openfoodfacts/openfoodfacts-auth/issues/450)) ([1e8696a](https://github.com/openfoodfacts/openfoodfacts-auth/commit/1e8696a372c517d28381228f347e2991e039fc46))
* **deps-dev:** bump the npm-dev group with 6 updates ([#442](https://github.com/openfoodfacts/openfoodfacts-auth/issues/442)) ([67c4b7a](https://github.com/openfoodfacts/openfoodfacts-auth/commit/67c4b7ac4d060c56226db5dce9b839fbfd5658ce))
* **deps-dev:** bump the npm-dev group with 8 updates ([#437](https://github.com/openfoodfacts/openfoodfacts-auth/issues/437)) ([dc5fc76](https://github.com/openfoodfacts/openfoodfacts-auth/commit/dc5fc7631f96d3449ffaba81f6314ba8ebd6e727))
* **deps-dev:** bump ws from 8.20.0 to 8.21.1 ([#397](https://github.com/openfoodfacts/openfoodfacts-auth/issues/397)) ([507bf5d](https://github.com/openfoodfacts/openfoodfacts-auth/commit/507bf5dbdaf153a7acbd8974d43347f27618bcf1))
* **deps:** bump @sigstore/core from 3.2.0 to 3.2.1 ([#395](https://github.com/openfoodfacts/openfoodfacts-auth/issues/395)) ([406aa19](https://github.com/openfoodfacts/openfoodfacts-auth/commit/406aa1938f7154fd510c8fcea44d2844776fa2f8))
* **deps:** Bump a number of Node.js deps ([#417](https://github.com/openfoodfacts/openfoodfacts-auth/issues/417)) ([df2fcac](https://github.com/openfoodfacts/openfoodfacts-auth/commit/df2fcac6a272f71da45d864cf043de36b2ce2c0f))
* **deps:** bump brace-expansion ([#408](https://github.com/openfoodfacts/openfoodfacts-auth/issues/408)) ([7b809fa](https://github.com/openfoodfacts/openfoodfacts-auth/commit/7b809fa35e8f64de341b9a1f1c797900f8b960cf))
* **deps:** bump codecov/codecov-action in the github-actions group ([#346](https://github.com/openfoodfacts/openfoodfacts-auth/issues/346)) ([5811086](https://github.com/openfoodfacts/openfoodfacts-auth/commit/58110861031425031496ebb33de2ae902a635b83))
* **deps:** bump ghcr.io/devcontainers/features/docker-in-docker ([#378](https://github.com/openfoodfacts/openfoodfacts-auth/issues/378)) ([19b4e1d](https://github.com/openfoodfacts/openfoodfacts-auth/commit/19b4e1dae3e84fda80b83513d06c0003eed62aa5))
* **deps:** bump ghcr.io/devcontainers/features/docker-in-docker ([#386](https://github.com/openfoodfacts/openfoodfacts-auth/issues/386)) ([1529c4f](https://github.com/openfoodfacts/openfoodfacts-auth/commit/1529c4fb70b1504189589ad35cd560fd00e3563d))
* **deps:** bump ghcr.io/devcontainers/features/node ([#356](https://github.com/openfoodfacts/openfoodfacts-auth/issues/356)) ([d96523e](https://github.com/openfoodfacts/openfoodfacts-auth/commit/d96523e7cd36e4b70f0f45115cd3b253d3a00bd4))
* **deps:** bump glob from 10.4.5 to 10.5.0 ([#430](https://github.com/openfoodfacts/openfoodfacts-auth/issues/430)) ([c8186d4](https://github.com/openfoodfacts/openfoodfacts-auth/commit/c8186d42067918bc4d96d0e762529eee0e6e4b9d))
* **deps:** bump http-cache-semantics from 4.2.0 to 4.3.0 ([#447](https://github.com/openfoodfacts/openfoodfacts-auth/issues/447)) ([0fb9129](https://github.com/openfoodfacts/openfoodfacts-auth/commit/0fb9129d40ae1084134c40c705253141163b9888))
* **deps:** bump ip-address from 10.2.0 to 10.4.0 ([#409](https://github.com/openfoodfacts/openfoodfacts-auth/issues/409)) ([4479025](https://github.com/openfoodfacts/openfoodfacts-auth/commit/4479025b31c87a2fc348c1950d86faabea9bc313))
* **deps:** bump ip-address from 10.7.0 to 10.7.3 ([#446](https://github.com/openfoodfacts/openfoodfacts-auth/issues/446)) ([1f4701f](https://github.com/openfoodfacts/openfoodfacts-auth/commit/1f4701fb4c6792bd9ed3144aae7d8ae4c3182595))
* **deps:** bump js-yaml ([#429](https://github.com/openfoodfacts/openfoodfacts-auth/issues/429)) ([859a395](https://github.com/openfoodfacts/openfoodfacts-auth/commit/859a3958db2d60d3beb8a35ed8f191fa6c3cb27e))
* **deps:** bump jsonpath-plus from 7.2.0 to 10.3.0 ([#343](https://github.com/openfoodfacts/openfoodfacts-auth/issues/343)) ([21a1b17](https://github.com/openfoodfacts/openfoodfacts-auth/commit/21a1b17d799038f0dd24745be622742667fe2f65))
* **deps:** bump keycloak.version from 26.6.3 to 26.6.4 ([#390](https://github.com/openfoodfacts/openfoodfacts-auth/issues/390)) ([06941fa](https://github.com/openfoodfacts/openfoodfacts-auth/commit/06941fa6a271fd54e9372eb34cd97f8810ce8b0c))
* **deps:** bump org.keycloak:keycloak-services from 26.6.1 to 26.6.2 ([#369](https://github.com/openfoodfacts/openfoodfacts-auth/issues/369)) ([3226f44](https://github.com/openfoodfacts/openfoodfacts-auth/commit/3226f445e7693cb3f9fe08020c932d13aa3c9284))
* **deps:** bump org.keycloak:keycloak-services from 26.6.2 to 26.6.3 ([#381](https://github.com/openfoodfacts/openfoodfacts-auth/issues/381)) ([3b494af](https://github.com/openfoodfacts/openfoodfacts-auth/commit/3b494aff7b3041de6c6dac254764728d01431ecd))
* **deps:** bump org.keycloak:keycloak-services from 26.6.4 to 26.7.3 ([#394](https://github.com/openfoodfacts/openfoodfacts-auth/issues/394)) ([72270be](https://github.com/openfoodfacts/openfoodfacts-auth/commit/72270be6ae2259447c391857139adb0c991997b4))
* **deps:** bump picomatch ([#344](https://github.com/openfoodfacts/openfoodfacts-auth/issues/344)) ([cb61fe9](https://github.com/openfoodfacts/openfoodfacts-auth/commit/cb61fe90d00a44d429b4468af719e61f8e414ece))
* **deps:** bump postcss-selector-parser ([#426](https://github.com/openfoodfacts/openfoodfacts-auth/issues/426)) ([9dca42c](https://github.com/openfoodfacts/openfoodfacts-auth/commit/9dca42cba36a02391a30f273d7d85b99780491e7))
* **deps:** bump redis.clients:jedis ([#391](https://github.com/openfoodfacts/openfoodfacts-auth/issues/391)) ([2292dc4](https://github.com/openfoodfacts/openfoodfacts-auth/commit/2292dc464f35e635e0cafe34daf4da31ccf6c8da))
* **deps:** bump redis.clients:jedis ([#432](https://github.com/openfoodfacts/openfoodfacts-auth/issues/432)) ([f43f365](https://github.com/openfoodfacts/openfoodfacts-auth/commit/f43f365c6d4322dc1c0d7782a331c940f527fef3))
* **deps:** bump redis.clients:jedis in the maven-production group ([#376](https://github.com/openfoodfacts/openfoodfacts-auth/issues/376)) ([92697cf](https://github.com/openfoodfacts/openfoodfacts-auth/commit/92697cf67c87e9a2c3a6bf94e2f04f7389bfec02))
* **deps:** bump sigstore from 4.1.0 to 4.1.1 ([#396](https://github.com/openfoodfacts/openfoodfacts-auth/issues/396)) ([93103e6](https://github.com/openfoodfacts/openfoodfacts-auth/commit/93103e6b41c08a3ba2e069cebde206df9f811110))
* **deps:** bump the github-actions group across 1 directory with 8 updates ([#336](https://github.com/openfoodfacts/openfoodfacts-auth/issues/336)) ([e2c8c93](https://github.com/openfoodfacts/openfoodfacts-auth/commit/e2c8c93a42d0b51098bea63e9a6563fd32bb4542))
* **deps:** bump the github-actions group with 2 updates ([#359](https://github.com/openfoodfacts/openfoodfacts-auth/issues/359)) ([400f8d8](https://github.com/openfoodfacts/openfoodfacts-auth/commit/400f8d85227959de779fe590b65587a0c8c99fd0))
* **deps:** bump the github-actions group with 2 updates ([#444](https://github.com/openfoodfacts/openfoodfacts-auth/issues/444)) ([0d1a9cd](https://github.com/openfoodfacts/openfoodfacts-auth/commit/0d1a9cd277a116122c6a8eeffe46645085149399))
* **deps:** bump the github-actions group with 3 updates ([#389](https://github.com/openfoodfacts/openfoodfacts-auth/issues/389)) ([8445ca3](https://github.com/openfoodfacts/openfoodfacts-auth/commit/8445ca34897e5c0ac08526be7e8b4606863e4b72))
* **deps:** bump the github-actions group with 3 updates ([#420](https://github.com/openfoodfacts/openfoodfacts-auth/issues/420)) ([72ff8b1](https://github.com/openfoodfacts/openfoodfacts-auth/commit/72ff8b1108a330c307fd1d8754fb76918a60a935))
* **deps:** bump the github-actions group with 4 updates ([#379](https://github.com/openfoodfacts/openfoodfacts-auth/issues/379)) ([efc8878](https://github.com/openfoodfacts/openfoodfacts-auth/commit/efc887833bb4afc2df078c01d44a7d661db3920a))
* **deps:** bump the github-actions group with 4 updates ([#406](https://github.com/openfoodfacts/openfoodfacts-auth/issues/406)) ([6e01efd](https://github.com/openfoodfacts/openfoodfacts-auth/commit/6e01efd2405c626f03a24c6a7fb8b48d1386c419))
* **deps:** bump the github-actions group with 4 updates ([#436](https://github.com/openfoodfacts/openfoodfacts-auth/issues/436)) ([04a56b9](https://github.com/openfoodfacts/openfoodfacts-auth/commit/04a56b9edb1fa058bdbf424ed225a383496cf604))
* **deps:** bump the maven-production group with 6 updates ([#443](https://github.com/openfoodfacts/openfoodfacts-auth/issues/443)) ([49e1a4a](https://github.com/openfoodfacts/openfoodfacts-auth/commit/49e1a4aa102d737ada803cbaf3dad3ee7c04b434))
* **deps:** bump the maven-production group with 7 updates ([#328](https://github.com/openfoodfacts/openfoodfacts-auth/issues/328)) ([d9c8ef2](https://github.com/openfoodfacts/openfoodfacts-auth/commit/d9c8ef22b3ed0802b1f6635f25f9d6cd94fa2455))
* **deps:** bump the maven-production group with 7 updates ([#448](https://github.com/openfoodfacts/openfoodfacts-auth/issues/448)) ([011b6b7](https://github.com/openfoodfacts/openfoodfacts-auth/commit/011b6b7a9575f44d4c54597ddf9eba8a34758c22))
* **deps:** bump undici from 6.25.0 to 7.29.0 ([#400](https://github.com/openfoodfacts/openfoodfacts-auth/issues/400)) ([9c92ef3](https://github.com/openfoodfacts/openfoodfacts-auth/commit/9c92ef38b3e768a70016308b4889c5c251e4bc72))
* **deps:** bump undici from 7.24.7 to 7.28.0 ([#398](https://github.com/openfoodfacts/openfoodfacts-auth/issues/398)) ([2467435](https://github.com/openfoodfacts/openfoodfacts-auth/commit/2467435e550402997e725e74b3de9a7db6bb9f5f))
* More clarity on supported re-user authentication methods ([#380](https://github.com/openfoodfacts/openfoodfacts-auth/issues/380)) ([1f2d614](https://github.com/openfoodfacts/openfoodfacts-auth/commit/1f2d614b8add3db0eafa523d8dbd438c9116b0a2))
* Refactor Docker image build process and add docker-bake configuration ([#349](https://github.com/openfoodfacts/openfoodfacts-auth/issues/349)) ([a4b2156](https://github.com/openfoodfacts/openfoodfacts-auth/commit/a4b2156e2392577c7ccf41ea15e15b789a420ffe))
* support workflow runs on fork PRs ([#374](https://github.com/openfoodfacts/openfoodfacts-auth/issues/374)) ([9bd47c7](https://github.com/openfoodfacts/openfoodfacts-auth/commit/9bd47c774351825e54df48df3e150d078296c11d))
* Update checkName for deployment job ([#375](https://github.com/openfoodfacts/openfoodfacts-auth/issues/375)) ([daf8da4](https://github.com/openfoodfacts/openfoodfacts-auth/commit/daf8da474efa347b5e29d94e9ca9c4b40c3d35a2))

## [0.2.2](https://github.com/openfoodfacts/openfoodfacts-auth/compare/v0.2.1...v0.2.2) (2026-02-09)


### Bug Fixes

* Better dark mode colours ([#323](https://github.com/openfoodfacts/openfoodfacts-auth/issues/323)) ([b51b98c](https://github.com/openfoodfacts/openfoodfacts-auth/commit/b51b98ca84abfb7c57c4d93882f0aa32543dcbf1))
* Replace escaped HTML characters with literals in messages ([#318](https://github.com/openfoodfacts/openfoodfacts-auth/issues/318)) ([49a9f83](https://github.com/openfoodfacts/openfoodfacts-auth/commit/49a9f83baf0c8d19f740518c8d3919f6a59fb94a))
* Staging and dev colours make it difficult to test theming ([#321](https://github.com/openfoodfacts/openfoodfacts-auth/issues/321)) ([867b9d9](https://github.com/openfoodfacts/openfoodfacts-auth/commit/867b9d9889c155eb5988de1116b88f11bc88e00b))


### Translations

* New Crowdin translations to review and merge ([#303](https://github.com/openfoodfacts/openfoodfacts-auth/issues/303)) ([d803c8f](https://github.com/openfoodfacts/openfoodfacts-auth/commit/d803c8f616e11d31e18f9259101c701096e06193))
* New Crowdin translations to review and merge ([#304](https://github.com/openfoodfacts/openfoodfacts-auth/issues/304)) ([89b32e0](https://github.com/openfoodfacts/openfoodfacts-auth/commit/89b32e06ffc2cde45b4b4390eb147720c5dfd86d))
* New Crowdin translations to review and merge ([#306](https://github.com/openfoodfacts/openfoodfacts-auth/issues/306)) ([2dde3e8](https://github.com/openfoodfacts/openfoodfacts-auth/commit/2dde3e86b88f129a62fcf39db4c4adb7ebdccc82))
* New Crowdin translations to review and merge ([#307](https://github.com/openfoodfacts/openfoodfacts-auth/issues/307)) ([1f136a8](https://github.com/openfoodfacts/openfoodfacts-auth/commit/1f136a8868736883c52d47d54374772cce5d431a))
* New Crowdin translations to review and merge ([#309](https://github.com/openfoodfacts/openfoodfacts-auth/issues/309)) ([a842232](https://github.com/openfoodfacts/openfoodfacts-auth/commit/a8422326d84e51e676cedca577a8a2dd8e4a03ac))
* New Crowdin translations to review and merge ([#320](https://github.com/openfoodfacts/openfoodfacts-auth/issues/320)) ([23eb3e2](https://github.com/openfoodfacts/openfoodfacts-auth/commit/23eb3e2e0ae32de53ee1920b6c1d440e710ace9e))


### Technical

* **deps-dev:** bump lodash from 4.17.21 to 4.17.23 ([#310](https://github.com/openfoodfacts/openfoodfacts-auth/issues/310)) ([95a842d](https://github.com/openfoodfacts/openfoodfacts-auth/commit/95a842da1c23651c77fce2081fb57ef39c14c627))
* **deps-dev:** bump the maven-dev group with 2 updates ([#298](https://github.com/openfoodfacts/openfoodfacts-auth/issues/298)) ([a331ae6](https://github.com/openfoodfacts/openfoodfacts-auth/commit/a331ae64920e77142e15450ee0c01b0ae34c41d8))
* **deps-dev:** bump the maven-dev group with 2 updates ([#312](https://github.com/openfoodfacts/openfoodfacts-auth/issues/312)) ([07e1d61](https://github.com/openfoodfacts/openfoodfacts-auth/commit/07e1d610d52ff61e463cfe0c5aebe7134db41c71))
* **deps-dev:** bump the npm-dev group with 17 updates ([#313](https://github.com/openfoodfacts/openfoodfacts-auth/issues/313)) ([7ec0521](https://github.com/openfoodfacts/openfoodfacts-auth/commit/7ec0521dd66cc5f41e9b6e791c2fff7053542986))
* **deps-dev:** bump the npm-dev group with 30 updates ([#300](https://github.com/openfoodfacts/openfoodfacts-auth/issues/300)) ([584d053](https://github.com/openfoodfacts/openfoodfacts-auth/commit/584d0530331d7c4b73b821d7962ec9d2f0c55c04))
* **deps:** bump keycloak.version from 26.5.0 to 26.5.1 ([#308](https://github.com/openfoodfacts/openfoodfacts-auth/issues/308)) ([e4aebd9](https://github.com/openfoodfacts/openfoodfacts-auth/commit/e4aebd9d07ab81406d6dcac6ce4a7666a4feb556))
* **deps:** bump org.keycloak:keycloak-services from 26.4.7 to 26.5.0 ([#305](https://github.com/openfoodfacts/openfoodfacts-auth/issues/305)) ([965a6ee](https://github.com/openfoodfacts/openfoodfacts-auth/commit/965a6ee532ad771afa14b0de2ef946fa88f8f5e9))
* **deps:** bump the github-actions group with 4 updates ([#299](https://github.com/openfoodfacts/openfoodfacts-auth/issues/299)) ([5c6c56b](https://github.com/openfoodfacts/openfoodfacts-auth/commit/5c6c56b67511badae55f380e84704313647a3d02))
* **deps:** bump the maven-production group with 7 updates ([#311](https://github.com/openfoodfacts/openfoodfacts-auth/issues/311)) ([21afb9d](https://github.com/openfoodfacts/openfoodfacts-auth/commit/21afb9d22093224c7784fa8d29c7d5ad47d2678a))
* **deps:** bump the maven-production group with 8 updates ([#289](https://github.com/openfoodfacts/openfoodfacts-auth/issues/289)) ([fe3869a](https://github.com/openfoodfacts/openfoodfacts-auth/commit/fe3869a322e10c13594e21f81f742126f8620481))

## [0.2.1](https://github.com/openfoodfacts/openfoodfacts-auth/compare/v0.2.0...v0.2.1) (2025-12-15)


### Bug Fixes

* Ensure events are emitted when users updated by admin or API ([#296](https://github.com/openfoodfacts/openfoodfacts-auth/issues/296)) ([7a81e80](https://github.com/openfoodfacts/openfoodfacts-auth/commit/7a81e80f443ddddcc95caabb696160e7468757be))


### Technical

* **deps-dev:** bump org.testcontainers:testcontainers ([#290](https://github.com/openfoodfacts/openfoodfacts-auth/issues/290)) ([c470c78](https://github.com/openfoodfacts/openfoodfacts-auth/commit/c470c78361ed8c31874889410e2c262ce21e5472))
* **deps-dev:** bump the npm-dev group with 51 updates ([#292](https://github.com/openfoodfacts/openfoodfacts-auth/issues/292)) ([3e444e1](https://github.com/openfoodfacts/openfoodfacts-auth/commit/3e444e1203154e20b32ee20f6be77d6782b10e1f))
* **deps:** bump the github-actions group with 2 updates ([#291](https://github.com/openfoodfacts/openfoodfacts-auth/issues/291)) ([37eef14](https://github.com/openfoodfacts/openfoodfacts-auth/commit/37eef14bf16c22acf2a7647325cde9b8f1121d78))
* **deps:** bump the maven-production group with 6 updates ([#286](https://github.com/openfoodfacts/openfoodfacts-auth/issues/286)) ([85b5364](https://github.com/openfoodfacts/openfoodfacts-auth/commit/85b53648ca7a3b20742ca8fe60f330fe330adc50))
* Fix relative URIs to begin with forward slash ([#295](https://github.com/openfoodfacts/openfoodfacts-auth/issues/295)) ([541049f](https://github.com/openfoodfacts/openfoodfacts-auth/commit/541049f075c3c9b776e4f36d2daab3bd70f2149f))

## [0.2.0](https://github.com/openfoodfacts/openfoodfacts-auth/compare/v0.1.0...v0.2.0) (2025-11-03)


### Features

* Include name in standard profile ([#254](https://github.com/openfoodfacts/openfoodfacts-auth/issues/254)) ([9ba3239](https://github.com/openfoodfacts/openfoodfacts-auth/commit/9ba323957e4667a815af3a102560891ebd1c4ac6))


### Translations

* New Crowdin translations to review and merge ([#263](https://github.com/openfoodfacts/openfoodfacts-auth/issues/263)) ([c97739d](https://github.com/openfoodfacts/openfoodfacts-auth/commit/c97739dd8d363663e87dab08fcb8ba07e5cfb2fa))


### Technical

* Add Docker package ecosystem to Dependabot config ([#255](https://github.com/openfoodfacts/openfoodfacts-auth/issues/255)) ([4f58586](https://github.com/openfoodfacts/openfoodfacts-auth/commit/4f58586eebbad5362d37950f7dec8cd21cb3d0eb))
* Add release please manifest ([#277](https://github.com/openfoodfacts/openfoodfacts-auth/issues/277)) ([914b6b7](https://github.com/openfoodfacts/openfoodfacts-auth/commit/914b6b7742ddc90f6bc413a8cdbfe7050eea8f55))
* Adding sequence diagrams ([#262](https://github.com/openfoodfacts/openfoodfacts-auth/issues/262)) ([060460b](https://github.com/openfoodfacts/openfoodfacts-auth/commit/060460baa62a276295910ae2165357a57d4a1cb1))
* **deps-dev:** bump nwsapi from 2.2.21 to 2.2.22 ([#268](https://github.com/openfoodfacts/openfoodfacts-auth/issues/268)) ([a80fcb8](https://github.com/openfoodfacts/openfoodfacts-auth/commit/a80fcb80e02c1bdf8ca6e784435cd9bf769785c2))
* **deps-dev:** bump org.junit.jupiter:junit-jupiter-api ([#265](https://github.com/openfoodfacts/openfoodfacts-auth/issues/265)) ([e7ef857](https://github.com/openfoodfacts/openfoodfacts-auth/commit/e7ef8573a27c49ceb80185ec90207caa98b49ab7))
* **deps-dev:** bump org.junit.jupiter:junit-jupiter-api ([#281](https://github.com/openfoodfacts/openfoodfacts-auth/issues/281)) ([e32f2bd](https://github.com/openfoodfacts/openfoodfacts-auth/commit/e32f2bd09b1a267d9ed420c829d6bd4560771c8a))
* **deps-dev:** bump org.testcontainers:testcontainers ([#272](https://github.com/openfoodfacts/openfoodfacts-auth/issues/272)) ([1e18ee0](https://github.com/openfoodfacts/openfoodfacts-auth/commit/1e18ee0630c579fd39dd9daf805c446fa7b55294))
* **deps-dev:** bump the npm-dev group across 1 directory with 53 updates ([#269](https://github.com/openfoodfacts/openfoodfacts-auth/issues/269)) ([28ca503](https://github.com/openfoodfacts/openfoodfacts-auth/commit/28ca503216b909aea96deb50686c4a0a655f281d))
* **deps-dev:** bump the npm-dev group with 36 updates ([#275](https://github.com/openfoodfacts/openfoodfacts-auth/issues/275)) ([4a6b849](https://github.com/openfoodfacts/openfoodfacts-auth/commit/4a6b849171911e4098d96f69c4ae1ec81d01fe24))
* **deps-dev:** bump the npm-dev group with 44 updates ([#283](https://github.com/openfoodfacts/openfoodfacts-auth/issues/283)) ([aafd316](https://github.com/openfoodfacts/openfoodfacts-auth/commit/aafd316d6f51fb182e9f9ec9a98122d315cfde43))
* **deps:** bump the github-actions group with 3 updates ([#282](https://github.com/openfoodfacts/openfoodfacts-auth/issues/282)) ([cd1499b](https://github.com/openfoodfacts/openfoodfacts-auth/commit/cd1499bf26f30c4095d472af370e3b068267decd))
* **deps:** bump the github-actions group with 4 updates ([#266](https://github.com/openfoodfacts/openfoodfacts-auth/issues/266)) ([ef74f4f](https://github.com/openfoodfacts/openfoodfacts-auth/commit/ef74f4f55c7326646db3578003b3120266eda8a0))
* **deps:** bump the github-actions group with 4 updates ([#273](https://github.com/openfoodfacts/openfoodfacts-auth/issues/273)) ([477a383](https://github.com/openfoodfacts/openfoodfacts-auth/commit/477a383b7eec94fca7aa01b831de88c1ee52d08c))
* **deps:** bump the maven-production group with 11 updates ([#284](https://github.com/openfoodfacts/openfoodfacts-auth/issues/284)) ([c247f4e](https://github.com/openfoodfacts/openfoodfacts-auth/commit/c247f4ece5aea7937f9c2576db58ce5c0bced3bd))
* Fix release-please-config.json file name ([#276](https://github.com/openfoodfacts/openfoodfacts-auth/issues/276)) ([493c288](https://github.com/openfoodfacts/openfoodfacts-auth/commit/493c288b8f3106ec99f7b49b6c2dc5da6400d37a))
* Initialise release please version ([#278](https://github.com/openfoodfacts/openfoodfacts-auth/issues/278)) ([8bd9085](https://github.com/openfoodfacts/openfoodfacts-auth/commit/8bd908576b4e1aca53db35d4492f87fa12266c78))
* Update github-projects.yml ([#228](https://github.com/openfoodfacts/openfoodfacts-auth/issues/228)) ([9a24264](https://github.com/openfoodfacts/openfoodfacts-auth/commit/9a24264107ffcc94f06a2e3c057e7b27bf2fb70e))

## [0.1.0](https://github.com/openfoodfacts/openfoodfacts-auth/compare/v0.0.8...v0.1.0) (2025-09-12)


### Features

* Add deployment for staging ([#220](https://github.com/openfoodfacts/openfoodfacts-auth/issues/220)) ([d48e396](https://github.com/openfoodfacts/openfoodfacts-auth/commit/d48e39631e7752ecce8bf7a01a2d680cad6c2223))
* Add support for user update events and corresponding Redis integration ([#256](https://github.com/openfoodfacts/openfoodfacts-auth/issues/256)) ([93e3c20](https://github.com/openfoodfacts/openfoodfacts-auth/commit/93e3c20bf5056deed9e376e6ecbf18e3785fd777))


### Bug Fixes

* Default the country from the passed in cc parameter ([#261](https://github.com/openfoodfacts/openfoodfacts-auth/issues/261)) ([a06b383](https://github.com/openfoodfacts/openfoodfacts-auth/commit/a06b383f71da5411684a0a474994b3633db33e68))
* Deploy on merge to main ([#223](https://github.com/openfoodfacts/openfoodfacts-auth/issues/223)) ([20b42cf](https://github.com/openfoodfacts/openfoodfacts-auth/commit/20b42cfbe11dd96c80eb7e26dcd0cf527f7c81e2))
* Increase build wait time and fix smtp server ([#226](https://github.com/openfoodfacts/openfoodfacts-auth/issues/226)) ([5a5fdb4](https://github.com/openfoodfacts/openfoodfacts-auth/commit/5a5fdb42255d71b97b46ba6456ad5e68b04cf9c5))
* Should build the test image before running Playwright actions ([#243](https://github.com/openfoodfacts/openfoodfacts-auth/issues/243)) ([f5081db](https://github.com/openfoodfacts/openfoodfacts-auth/commit/f5081db4797915531940e30f5c4eed3621f6211d))
* Staging deployment fixes ([#225](https://github.com/openfoodfacts/openfoodfacts-auth/issues/225)) ([d8f48c5](https://github.com/openfoodfacts/openfoodfacts-auth/commit/d8f48c59a48a7f46bcb2c8e3f54202e658a51ff5))
