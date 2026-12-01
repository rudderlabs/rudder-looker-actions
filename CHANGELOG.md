# Changelog

## [1.6.2](https://github.com/rudderlabs/rudder-looker-actions/compare/1.6.1...1.6.2) (2026-12-01)


### Miscellaneous

* **deps:** bump the actions group across 3 directories with 9 updates ([#78](https://github.com/rudderlabs/rudder-looker-actions/issues/78)) ([a7a7fc5](https://github.com/rudderlabs/rudder-looker-actions/commit/a7a7fc5646c6748e985cc03afc09827430ed7ada))
* drop package managers from the action hub runtime image ([#89](https://github.com/rudderlabs/rudder-looker-actions/issues/89)) ([648c3f5](https://github.com/rudderlabs/rudder-looker-actions/commit/648c3f57259c35471a42387dd53acd2696b123e1))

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
