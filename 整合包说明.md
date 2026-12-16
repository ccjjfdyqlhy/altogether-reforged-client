# Altogether reForged —— 客户端整合包 + Windows 启动器

这是一个**自包含**的 Windows 客户端包：解压即用，不需要自己装 Java、不需要自己装 Forge、不需要自己装模组。

| 项目 | 内容 |
|---|---|
| 服务器地址 | `cried-possibility.tun.ply.gg` : `25565` |
| 游戏版本 | Minecraft **1.20.1** |
| 模组加载器 | Minecraft **Forge 47.3.10** |
| 启动器 | PrismLauncher **12.0.0** 便携版（自带 portable 模式，无需安装） |
| Java | Eclipse Temurin **JRE 17**（已随包附带，无需自行安装） |
| 模组数量 | 89 个服务端模组（AutoModpack 下发）+ 20 个客户端专属模组 |
| 主页素材 | fancymenu 主页（assets 60 MB + slideshows 198 MB）已完整包含 |
| 光影 / 资源包 | 156 MB 光影 + 9 MB 资源包，均已包含并与配置对应 |

---

## 一、服务器信息

| 项 | 值 |
|---|---|
| 地址 | `cried-possibility.tun.ply.gg` |
| 端口 | `25565` |
| 人数上限 | 20 |
| 视距 | 12 |
| 白名单 | **已开启**（`enforce-whitelist=true`） |

> ⚠️ **白名单**：服务器开启了白名单，新玩家无法直接进入。
> 请把你的 Minecraft 游戏 ID（不是登录邮箱）发给服主，由服主加入白名单后再连接。
> 本包已把该地址预置进游戏的多人游戏列表（列表里只有一个条目，名为 `Altogether reForged`）。

---

## 二、系统要求

- **Windows 10 / 11 64 位**
- 磁盘：压缩包约 3 GB；解压后约 3 GB；首次启动再下载 Minecraft 与 Forge 约 0.5 GB
- 内存：建议在启动器里给实例分配 **4 GB 以上**（默认 2 GB 一般能跑，但会卡）
- 网络：首次启动需要联网下载 Minecraft 1.20.1、Forge 47.3.10 及依赖库（约 300–500 MB）

---

## 三、安装方式 A：`安装.bat`（推荐）

1. 把压缩包**完整解压**到任意目录（不要只解压其中一部分）。
   目录中应当出现 `Modpack\`、`Launcher\`、`安装.bat`、`README.md`、`Altogether-reForged.mrpack`。
2. 双击 **`安装.bat`**。
3. 脚本会自动完成 4 件事：
   - 在 `Launcher\instances\altogether-reforged\` 建立实例目录
   - 写入 `instance.cfg`（实例类型、名称）与 `mmc-pack.json`（Minecraft 1.20.1 + Forge 47.3.10）
   - 把 `Modpack\` 里的 1.5 GB 模组 / 配置 / 素材复制到实例的游戏目录
   - 启动 PrismLauncher
4. 在 PrismLauncher 里添加或登录一个 Minecraft 账号（**离线账号也可以**）。
5. 在左侧实例列表选中 **`Altogether reForged`**，点击 **启动（Launch）**。
6. 首次启动会下载 Minecraft 与 Forge，需要几分钟，属正常现象。
7. 进入游戏后打开多人游戏，列表第一个就是 **`Altogether reForged`**，点它即可连接。

> 脚本可以重复运行：再次运行会刷新实例内容，不会产生重复文件。

---

## 四、安装方式 B：导入 `.mrpack`

如果你更喜欢用启动器的导入功能：

1. 打开 PrismLauncher。
2. 菜单 → **实例 → 导入 → 导入实例**，选择 `Altogether-reForged.mrpack`（Modrinth 整合包格式）。
3. 导入完成后同样会生成 `Altogether reForged` 实例，点击启动即可。

> `.mrpack` 里的 `files` 为空，所有内容都在 `overrides/` 里，因此导入**不需要**额外联网下载模组，
> 但仍需下载 Minecraft 与 Forge 本体。

---

## 五、目录结构说明

```
Altogether-reForged-Client/
├── README.md                    本文件
├── 安装.bat                     一键安装脚本
├── Altogether-reForged.mrpack   Modrinth 格式整合包（导入用）
├── Modpack/                     整合包内容（= 游戏目录）
│   ├── mods/                    客户端专属模组 + .connector 重映射缓存
│   ├── automodpack/
│   │   ├── automodpack-client.json
│   │   └── modpacks/
│   │       └── cried-possibility-tun-ply-gg-25565-automodpack-/
│   │           ├── automodpack-content.json   服务端模组清单（89 条）
│   │           ├── workaround.json
│   │           └── mods/                      服务端下发的 89 个模组
│   ├── config/                  全部模组配置（含 fancymenu 主页素材 259 MB）
│   ├── resourcepacks/           资源包 9 MB
│   ├── shaderpacks/             光影包 156 MB
│   ├── kubejs/ defaultconfigs/ modernfix/ ESM/ data/
│   ├── options.txt
│   └── servers.dat              服务器列表（已写入公网地址）
└── Launcher/                    PrismLauncher 12.0.0 便携版
    ├── prismlauncher.exe
    ├── portable.txt             便携模式：所有数据都存在 Launcher\ 里
    └── java/jre/                随包附带的 Temurin JRE 17
```

### 为什么模组不在 `Modpack\mods\` 里？

服务器开启了 AutoModpack 的 `requireAutoModpackOnClient`，客户端必须携带**服务端同款模组**，
而这些模组是由 AutoModpack 从服务端下发并缓存到 `automodpack\modpacks\<包名>\mods\` 的，
启动时由 AutoModpack 自己挂载到类路径。

`Modpack\mods\` 里放的是**只有客户端才需要**的模组（Oculus 光影、Axiom、ImmediatelyFast、
BetterF3、Xaero 地图等 20 个），以及 Sinytra Connector 把 Fabric 模组重映射成 SRG 后的缓存
（`mods\.connector\`，444 MB）。

两者缺一不可：

- 少了 `automodpack\...\mods\` → 客户端模组列表与服务端对不上，服务器直接拒绝连接
- 少了 `mods\` → 客户端侧渲染/小地图/按键等客户端模组失效

---

## 六、常见问题

**Q：连不上服务器，提示 `This server has mods that require Forge to be installed on the client`**
A：说明客户端的模组没装全（或用了原版客户端）。请重新运行 `安装.bat`，
确认 `Launcher\instances\altogether-reforged\minecraft\automodpack\modpacks\cried-possibility-tun-ply-gg-25565-automodpack-\mods\`
里有 89 个 jar。

**Q：提示找不到 Java / "Java path is not valid"**
A：包内已附带 JRE 17，正常不会发生。若发生，请打开 PrismLauncher →
**设置 → Java**，选择 `Launcher\java\jre\bin\javaw.exe`；或在实例的
**设置 → Java** 里取消“使用全局设置”并手动指定该路径。

**Q：第一次启动卡在下载**
A：首次启动需要下载 Minecraft 1.20.1 与 Forge 47.3.10，国内网络可能较慢，属正常。

**Q：启动时 AutoModpack 报 `Couldn't connect to modpack server`**
A：可以忽略。本包已内置完整模组副本，AutoModpack 会直接用本地副本；
这条信息只是它尝试联网同步服务端清单失败。

**Q：进不去，提示不在白名单**
A：服务器白名单已开启，把你的游戏 ID 交给服主添加。

**Q：想换个地址进服**
A：游戏内多人游戏界面直接输入 `cried-possibility.tun.ply.gg` 即可；
也可以编辑 `Launcher\instances\altogether-reforged\minecraft\servers.dat`。

**Q：能不能只把 `Modpack\` 发给别人，不带启动器？**
A：可以，但对方必须自己准备 **Forge 47.3.10 + Java 17** 的启动器，
并保证 `automodpack\modpacks\...` 目录名与服务器地址一致，否则 AutoModpack 会尝试重新下载模组。

---

## 七、附：包内文件清单校验

- `Modpack\automodpack\modpacks\...\mods\`：89 个 jar，与服务端 `automodpack-content.json`
  的 sha1 **逐个校验通过**（打包时已验证）
- `Modpack\mods\`：17 个 `.jar` + 3 个 `.jar.disabled`（客户端专属，含 `ModLoader.jar`
  与 `automodpack` 本体）
- `Modpack\config\fancymenu\`：主页素材完整包含（assets 60 MB、slideshows 198 MB）
- `Modpack\servers.dat`：已写入 `cried-possibility.tun.ply.gg:25565` 并附带图标
