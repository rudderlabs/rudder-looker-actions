# Changelog

## [1.6.3](https://github.com/rudderlabs/rudder-looker-actions/compare/1.6.2...1.6.3) (2026-12-23)


### Miscellaneous

* encode action icons without datauri ([#109](https://github.com/rudderlabs/rudder-looker-actions/issues/109)) ([b0817fb](https://github.com/rudderlabs/rudder-looker-actions/commit/b0817fb1acd4aba0913cee60ee38f67e7ffe4ee7))

## [1.6.2](https://github.com/rudderlabs/rudder-looker-actions/compare/1.6.1...1.6.2) (2026-12-16)


### Bug Fixes

* pin release-please-action to the allowed v5.0.0 ([#101](https://github.com/rudderlabs/rudder-looker-actions/issues/101)) ([c4cb2a6](https://github.com/rudderlabs/rudder-looker-actions/commit/c4cb2a619ffda920027ec5ed0f2e8cfa59614843))
* resolve critical dependency alerts ([#104](https://github.com/rudderlabs/rudder-looker-actions/issues/104)) ([df4586e](https://github.com/rudderlabs/rudder-looker-actions/commit/df4586e6db5ea51a7e08d084fe606b907ab357a8))


### Miscellaneous

* **deps:** bump body-parser from 1.20.5 to 1.20.9 ([#91](https://github.com/rudderlabs/rudder-looker-actions/issues/91)) ([380a45e](https://github.com/rudderlabs/rudder-looker-actions/commit/380a45e05b7aad7b42d2cc5c35a3ab3847c68695))
* **deps:** bump googleapis/release-please-action ([#96](https://github.com/rudderlabs/rudder-looker-actions/issues/96)) ([c64a27c](https://github.com/rudderlabs/rudder-looker-actions/commit/c64a27c5683e817246fa5a846bb5e09eb9a5ac2e))
* **deps:** bump node from 24.22.1-alpine3.24 to 24.24.0-alpine3.24 in the docker-base group across 1 directory ([#74](https://github.com/rudderlabs/rudder-looker-actions/issues/74)) ([ad5ae11](https://github.com/rudderlabs/rudder-looker-actions/commit/ad5ae116d38ef747a7faa29a8ff7da94959f1e72))
* **deps:** bump the actions group across 3 directories with 7 updates ([#94](https://github.com/rudderlabs/rudder-looker-actions/issues/94)) ([7f7c84c](https://github.com/rudderlabs/rudder-looker-actions/commit/7f7c84c136a3fbcbc73b46cca082eeab79dec904))
* **deps:** bump the actions group across 3 directories with 9 updates ([#78](https://github.com/rudderlabs/rudder-looker-actions/issues/78)) ([a7a7fc5](https://github.com/rudderlabs/rudder-looker-actions/commit/a7a7fc5646c6748e985cc03afc09827430ed7ada))
* **deps:** bump the npm-production group across 1 directory with 2 updates ([#99](https://github.com/rudderlabs/rudder-looker-actions/issues/99)) ([e2270c7](https://github.com/rudderlabs/rudder-looker-actions/commit/e2270c74f4b70f26ad6a1e29c4a924ceb836dac3))
* **deps:** bump the npm-security group across 1 directory with 2 updates ([#98](https://github.com/rudderlabs/rudder-looker-actions/issues/98)) ([6e84931](https://github.com/rudderlabs/rudder-looker-actions/commit/6e849312722c32c9efe4039bc24ed3298d8fcff5))
* **deps:** bump the npm-security group across 1 directory with 5 updates ([#103](https://github.com/rudderlabs/rudder-looker-actions/issues/103)) ([da7f598](https://github.com/rudderlabs/rudder-looker-actions/commit/da7f598970f0d38e084c61abff60c18ba225388a))
* drop package managers from the action hub runtime image ([#89](https://github.com/rudderlabs/rudder-looker-actions/issues/89)) ([648c3f5](https://github.com/rudderlabs/rudder-looker-actions/commit/648c3f57259c35471a42387dd53acd2696b123e1))
* remove unused actions and dependencies ([#97](https://github.com/rudderlabs/rudder-looker-actions/issues/97)) ([006ef4c](https://github.com/rudderlabs/rudder-looker-actions/commit/006ef4cb002e076f32452148f2ee24e7f182b67b))

## [1.6.1](https://github.com/rudderlabs/rudder-looker-actions/compare/1.6.0...1.6.1) (2026-11-03)


### Bug Fixes

* **server:** remove the shared-secret check and cap POST bodies at 10 MB ([#83](https://github.com/rudderlabs/rudder-looker-actions/issues/83)) ([554b617](https://github.com/rudderlabs/rudder-looker-actions/commit/554b617657433c52047b3477c77bab672115ba29))

## [1.6.0](https://github.com/rudderlabs/rudder-looker-actions/compare/1.5.2...1.6.0) (2026-10-28)


### Features

* **hub:** make the execute process timeout configurable ([#79](https://github.com/rudderlabs/rudder-looker-actions/issues/79)) ([154f62b](https://github.com/rudderlabs/rudder-looker-actions/commit/154f62b6f7212f3d79b20f91e6f45d35fa67a92e))

## [1.5.2](https://github.com/rudderlabs/rudder-looker-actions/compare/1.5.1...1.5.2) (2026-10-27)


### Bug Fixes

* **rudderstack:** add delivery backpressure and normalize data plane URL ([#71](https://github.com/rudderlabs/rudder-looker-actions/issues/71)) ([596fa07](https://github.com/rudderlabs/rudder-looker-actions/commit/596fa071443c87083b667bd0811c89c664912195))
* **server:** authenticate before parsing and prevent unauthenticated DoS crashes ([#68](https://github.com/rudderlabs/rudder-looker-actions/issues/68)) ([42f9ed3](https://github.com/rudderlabs/rudder-looker-actions/commit/42f9ed3a13d21578f4afb6a96b6b208226dee25d))


### Miscellaneous

* apply security best practices from step security ([#57](https://github.com/rudderlabs/rudder-looker-actions/issues/57)) ([76e9cbf](https://github.com/rudderlabs/rudder-looker-actions/commit/76e9cbf7430c2b1903641630376fe9db524f2c2e))
* **build:** move the action hub image to Node 24.22.1 ([#73](https://github.com/rudderlabs/rudder-looker-actions/issues/73)) ([301a0ca](https://github.com/rudderlabs/rudder-looker-actions/commit/301a0ca80ac2c9a81ed78e3b03aa9265a3e379b5))
* **ci:** move codecov-action to v7.1.1 ([#72](https://github.com/rudderlabs/rudder-looker-actions/issues/72)) ([c4f7973](https://github.com/rudderlabs/rudder-looker-actions/commit/c4f7973875b9d12438645bc8be5f5116606301a0))

## [1.5.1](https://github.com/rudderlabs/rudder-looker-actions/compare/1.5.0...1.5.1) (2026-07-14)


### Bug Fixes

* **deps:** upgrade axios to ^1.18.1 and stop tracking generated lib/ ([#59](https://github.com/rudderlabs/rudder-looker-actions/issues/59)) ([af006cd](https://github.com/rudderlabs/rudder-looker-actions/commit/af006cd18d2ac56dc4bceaee6ea68d1a017ea94d))

## [1.5.0](https://github.com/rudderlabs/rudder-looker-actions/compare/1.4.1...1.5.0) (2026-07-13)


### Features

* **ci:** push images to AWS ECR alongside Docker Hub ([#62](https://github.com/rudderlabs/rudder-looker-actions/issues/62)) ([b3c58fc](https://github.com/rudderlabs/rudder-looker-actions/commit/b3c58fca5cedef38bb5ea8a44f6baafc95cd80c5))

## [1.4.1](https://github.com/rudderlabs/rudder-looker-actions/compare/1.4.0...1.4.1) (2026-07-10)


### Miscellaneous

* **ci:** onboard repo to release-please ([#60](https://github.com/rudderlabs/rudder-looker-actions/issues/60)) ([1320586](https://github.com/rudderlabs/rudder-looker-actions/commit/1320586e12b5819d928ff1479c9d3714c511f3f4))
