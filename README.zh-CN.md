<h1 align="center"><a href="https://abyss.abgox.com">abyss</a></h1>

<p align="center">
    <a href="README.md">English</a> |
    <span>简体中文</span> |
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
  <strong>喜欢这个项目？请给它 Star ⭐️ 或 <a href="https://me.abgox.com/donate">赞赏 💰</a></strong>
</p>

> [!IMPORTANT]
>
> - [abyss 是一个精心设计、自成体系的 Scoop bucket](https://abyss.abgox.com/docs/why-abyss)
> - 它的 [清单](https://abyss.abgox.com/manifests) 使用 [util](./util/) 和 [唯一的 bucket 名称](https://abyss.abgox.com/docs/bucket-name) 进行编写，其他 bucket 无法使用

## 已安装 abyss 的用户：切换到本 fork

本仓库延续原作者 abgox 的 Abyss，保留原有应用标识、生命周期和持久化命名空间。原 bucket 在本地的名称必须是 `abyss`。

```powershell
# 将 <Scoop root> 替换为你的实际 Scoop 安装目录。
$bucketPath = '<Scoop root>\buckets\abyss'
git -C $bucketPath remote set-url origin https://github.com/prettycation/abyss.git
git -C $bucketPath pull --ff-only origin main
scoop update
scoop status
# 确认待更新版本无误后：
scoop update -a
```

本地 bucket 名称仍须是 **abyss**，不要卸载或清理原有应用，不要更改现有 Scoop core、配置或 `persist/@abgox.abyss` 目录。此修复恢复 bucket 维护能力，但无法恢复已删除的第三方安装包，也不保证每一个应用都能立即更新。推荐直接更换 remote URL 并快进本地 main 分支，不删除 bucket。如果 Git 历史已经分叉，不要强制 reset 或 pull；先备份本地修改，再使用 `scoop bucket rm abyss` 和 `scoop bucket add abyss https://github.com/prettycation/abyss` 作为备选方案。


## 特性

> [!TIP]
>
> 与标准的 bucket 不同，[abyss](https://abyss.abgox.com) 包含了额外的特性

- [优秀的数据持久化](https://abyss.abgox.com/docs/features/data-persistence)
- [显式的清单状态控制](https://abyss.abgox.com/docs/features/manifest-status-control)
- [灵活的应用安装方案](https://abyss.abgox.com/docs/features/install-solution)
- [基于 Scoop 配置的其他功能](https://abyss.abgox.com/docs/features/extra-features)
- 由 [scoop-i18n](https://scoop-i18n.abgox.com) 提供多语言支持
- 标准化的目录结构和应用清单名称
  - 参考: [winget-pkgs](https://github.com/microsoft/winget-pkgs)
  - 格式: **Publisher.PackageIdentifier**

## 清单

**查看、搜索、筛选清单**: https://abyss.abgox.com/manifests

## 演示

![演示](https://abyss.abgox.com/demo.zh-CN.gif)

## 如果没有用过 Scoop

> [!TIP]
>
> - 如果你无法访问 GitHub ，建议使用 [scoop-installer-mirrors](https://atomgit.com/scoop-installer-mirrors)
> - 它可以让你正常安装并使用 Scoop，无需访问 GitHub

- [Scoop](https://scoop.sh)
- [Scoop - GitHub Wiki](https://github.com/ScoopInstaller/Scoop/wiki)

## 如果正在使用 Scoop

1. 添加 [abyss](https://abyss.abgox.com) bucket

   ```shell
   scoop bucket add abyss https://github.com/prettycation/abyss
   ```

   ```shell
   scoop bucket add abyss https://atomgit.com/abgox/abyss
   ```

   ```shell
   scoop bucket add abyss https://gitee.com/abgox/abyss
   ```

2. 使用 [PSCompletions](https://pscompletions.abgox.com) 添加 `scoop` 命令补全

   ```shell
   psc add scoop
   ```

3. 安装 [scoop-i18n](https://scoop-i18n.abgox.com) 以提供多语言支持

   ```shell
   scoop install abyss/abgox.scoop-i18n
   ```

## 如果无法访问 GitHub 资源

[scoop-tools](https://scoop-tools.abgox.com) 允许你临时使用替换之后的代理 url 来下载安装包

```shell
scoop install abyss/abgox.scoop-install
```

```shell
scoop install abyss/abgox.scoop-update
```

## License

[MIT](./LICENSE) © [abgox](https://me.abgox.com)
