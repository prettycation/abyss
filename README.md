<h1 align="center"><a href="https://abyss.abgox.com">abyss</a></h1>

<p align="center">
    <span>English</span> |
    <a href="README.zh-CN.md">简体中文</a> |
    <a href="https://github.com/prettycation/abyss">GitHub</a> |
    <a href="https://atomgit.com/abgox/abyss">AtomGit</a> |
    <a href="https://gitee.com/abgox/abyss">Gitee</a>
</p>

<p align="center">
    <a href="https://github.com/prettycation/abyss">
        <img src="https://img.shields.io/github/stars/prettycation/abyss" alt="github stars" />
    </a>
    <a href="https://github.com/prettycation/abyss/blob/main/LICENSE">
        <img src="https://img.shields.io/github/license/prettycation/abyss" alt="license" />
    </a>
    <a href="https://github.com/prettycation/abyss">
        <img src="https://img.shields.io/github/created-at/prettycation/abyss" alt="created" />
    </a>
</p>

<p align="center">
    <a href="https://www.microsoft.com/windows">
        <img src="https://img.shields.io/badge/platform-Windows%2010+-blue" alt="platform" />
    </a>
    <a href="https://abyss.abgox.com/manifests">
        <img src="https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fprettycation%2Fabyss%2Frefs%2Fheads%2Findex%2Fmanifests.json&query=%24.count&label=manifests" alt="manifests" />
    </a>
    <a href="https://github.com/prettycation/abyss/commits">
        <img src="https://img.shields.io/github/commit-activity/m/prettycation/abyss" alt="commit activity" />
    </a>
</p>

---

<p align="center">
  <strong>Just like abyss — limitless, mysterious, and filled with treasures.</strong>
</p>
<p align="center">
  <strong>Just like abyss — always building your stable source.</strong>
</p>
<p align="center">
  <strong>Star ⭐️ or <a href="https://me.abgox.com/donate">Donate 💰</a> if you like it!</strong>
</p>

> [!IMPORTANT]
>
> - [abyss is an engineered and opinionated Scoop bucket.](https://abyss.abgox.com/docs/why-abyss)
> - Its [manifests](https://abyss.abgox.com/manifests) are written with [util](./util/) and [a unique bucket name](https://abyss.abgox.com/docs/bucket-name), making them unusable for other buckets.

## Switch an existing Abyss installation to this fork

This is a continuation of the original Abyss bucket by abgox, with the original package identifiers, hooks and persistence namespace kept intact. The old installation must have been registered locally as `abyss`.

```powershell
# Replace <Scoop root> with your actual Scoop installation root.
$bucketPath = '<Scoop root>\buckets\abyss'
git -C $bucketPath remote set-url origin https://github.com/prettycation/abyss.git
git -C $bucketPath pull --ff-only origin main
scoop update
scoop status
# Update installed applications when the displayed versions are appropriate:
scoop update -a
```

Keep the bucket name **abyss** (not prettycation/abyss). Do not uninstall or purge installed packages; keep your existing Scoop core, configuration, and `persist/@abgox.abyss` directory. The fork restores bucket maintenance; it cannot revive a vanished upstream application release or guarantee every individual package update. The preferred method changes only the remote URL and fast-forwards the existing main branch. If the histories have diverged, do not reset or force-pull: back up any local edits, then fall back to `scoop bucket rm abyss` and `scoop bucket add abyss https://github.com/prettycation/abyss`.


## Features

> [!TIP]
>
> Unlike standard buckets, [abyss](https://abyss.abgox.com) includes extra features.

- [Better Data Persistence](https://abyss.abgox.com/docs/features/data-persistence)
- [Explicit Manifest Status Control](https://abyss.abgox.com/docs/features/manifest-status-control)
- [Flexible App Installation Solution](https://abyss.abgox.com/docs/features/install-solution)
- [Extra Features via Scoop Configuration](https://abyss.abgox.com/docs/features/extra-features)
- Multilingual support powered by [scoop-i18n](https://scoop-i18n.abgox.com).
- Standardized directory structure and manifest name.
  - Inspired by: [winget-pkgs](https://github.com/microsoft/winget-pkgs)
  - Name Format: **Publisher.PackageIdentifier**

## Manifests

**View, search, and filter manifests**: https://abyss.abgox.com/manifests

## Demo

![Demo](https://abyss.abgox.com/demo.gif)

## If you have never used Scoop

> [!TIP]
>
> - It is recommended to use the [scoop-installer-mirrors](https://atomgit.com/scoop-installer-mirrors) if you cannot access GitHub.
> - It allows you to install and use Scoop normally without accessing GitHub.

- [Scoop](https://scoop.sh)
- [Scoop - GitHub Wiki](https://github.com/ScoopInstaller/Scoop/wiki)

## If you are currently using Scoop

1. Add the [abyss](https://abyss.abgox.com) bucket.

   ```shell
   scoop bucket add abyss https://github.com/prettycation/abyss
   ```

   ```shell
   scoop bucket add abyss https://atomgit.com/abgox/abyss
   ```

   ```shell
   scoop bucket add abyss https://gitee.com/abgox/abyss
   ```

2. Add `scoop` completion via [PSCompletions](https://pscompletions.abgox.com).

   ```shell
   psc add scoop
   ```

3. Install [scoop-i18n](https://scoop-i18n.abgox.com) to provide multilingual support.

   ```shell
   scoop install abyss/abgox.scoop-i18n
   ```

## If you cannot access GitHub resources

[scoop-tools](https://scoop-tools.abgox.com) allows you to temporarily use the replaced proxy URL to download app packages.

```shell
scoop install abyss/abgox.scoop-install
```

```shell
scoop install abyss/abgox.scoop-update
```

## License

[MIT](./LICENSE) © [abgox](https://me.abgox.com)
