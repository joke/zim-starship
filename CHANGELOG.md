# Changelog

## [2.0.0](https://github.com/joke/zim-starship/compare/v1.3.0...v2.0.0) (2026-12-23)


### ⚠ BREAKING CHANGES

* the module now loads only if the tool is on PATH when the shell starts. Setups that rely on asdf with direnv, without asdf shims on PATH, no longer get completions or init scripts.

### Features

* remove the asdf fallback ([1b6e7f6](https://github.com/joke/zim-starship/commit/1b6e7f689ca13ef8557de092e46612209b68a6bf))


### Bug Fixes

* regenerate cached files reliably ([c82fe06](https://github.com/joke/zim-starship/commit/c82fe061c75c57a4554a11a5ec4a9a057690219e))
* skip dotfiles in the zsh hooks ([3a67d79](https://github.com/joke/zim-starship/commit/3a67d79c6f9aece25ac322ed9369984aa3035c95))

## [1.3.0](https://github.com/joke/zim-starship/compare/v1.2.0...v1.3.0) (2023-03-12)


### Features

* cache starship initfile ([e9e6055](https://github.com/joke/zim-starship/commit/e9e6055e56a4df59e27c6404ce4a95de94b6092a))


### Bug Fixes

* new version detection message ([62928be](https://github.com/joke/zim-starship/commit/62928beafe389169f72ec11d9294f347266bbf1c))

## [1.2.0](https://github.com/joke/zim-starship/compare/v1.1.1...v1.2.0) (2022-09-17)


### Features

* check dumpfile after completion update ([3ada6b6](https://github.com/joke/zim-starship/commit/3ada6b6f67250a3f3187e772b43778afdf5722b3))

### [1.1.1](https://github.com/joke/zim-starship/compare/v1.1.0...v1.1.1) (2022-09-16)


### Bug Fixes

* asdf handling ([818d3d8](https://github.com/joke/zim-starship/commit/818d3d808977a665185c7235a558c176231c4531))
* init sourcing ([f4a1c7d](https://github.com/joke/zim-starship/commit/f4a1c7df75a05b9a7e381513fa7c9e69d6c95153))

## [1.1.0](https://github.com/joke/zim-starship/compare/v1.0.0...v1.1.0) (2022-09-15)


### Features

* improve loading and completions ([5a3816d](https://github.com/joke/zim-starship/commit/5a3816d96d416c28537d3708aa3d12644caeac8b))


### Bug Fixes

* added functions directory ([50791b1](https://github.com/joke/zim-starship/commit/50791b14755ed5d5e08b95f09a5028d30b64e76a))
* init source command args ([42d0d64](https://github.com/joke/zim-starship/commit/42d0d6489b75e1c3502beec2ece83dc33917ffcc))

## 1.0.0 (2022-04-02)


### Miscellaneous Chores

* release 1.0.0 ([8f52bbc](https://github.com/joke/zim-starship/commit/8f52bbcfe69a6c74d6482ca3fab98c3327d95d01))
