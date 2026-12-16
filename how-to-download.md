# Altogether reForged 客户端整合包 — 下载说明

服务器地址：`cried-possibility.tun.ply.gg` : `25565`
游戏版本：Minecraft **1.20.1** + Forge **47.3.10**

---

## 一、下载

| 文件 | 大小 | 说明 |
|---|---|---|
| `Altogether-reForged-Client.zip.part1` | 1.60 GB | 第 1 卷 |
| `Altogether-reForged-Client.zip.part2` | 1.53 GB | 第 2 卷 |
| `merge-parts.bat` | 3 KB | 合并脚本 |
| `install.bat` | 3 KB | 安装脚本（备用，正常解压包里自带） |

> 之所以分两卷：GitHub Release 单个附件上限为 2 GiB，而整合包压缩后有 3.13 GB。

### 国内下载建议走镜像

GitHub 直连在国内经常很慢，下面这些前缀加在下载链接前面即可走加速（任选其一，失效了就换下一个）：

```
https://ghfast.top/
https://gh-proxy.com/
https://ghproxy.net/
https://gh.llkk.cc/
```

例如：

```
https://ghfast.top/https://github.com/ccjjfdyqlhy/altogether-reforged-client/releases/download/v1.0.0/Altogether-reForged-Client.zip.part1
```

直连地址（备用）：

```
https://github.com/ccjjfdyqlhy/altogether-reforged-client/releases/download/v1.0.0/Altogether-reForged-Client.zip.part1
https://github.com/ccjjfdyqlhy/altogether-reforged-client/releases/download/v1.0.0/Altogether-reForged-Client.zip.part2
```

用支持多线程下载的工具（IDM / 浏览器多线程插件）会更快。

---

## 二、合并

把 **part1、part2、merge-parts.bat** 三个文件放在**同一个文件夹**，双击 `merge-parts.bat`。

脚本会：

1. 把两卷拼成完整的 `Altogether-reForged-Client.zip`
2. 校验体积与 SHA256
3. 提示成功

### 不想用 .bat 的话

在 CMD 里执行：

```cmd
copy /b Altogether-reForged-Client.zip.part1+Altogether-reForged-Client.zip.part2 Altogether-reForged-Client.zip
```

或者用 7-Zip 的「合并分卷」功能。

### 校验用的 SHA256

当前版本（**推荐**，包内 `安装.bat` 已修好换行符，Windows 上双击可用）：

```
593514a95422aecbcc148714ba62c6b9310fe5556c356d0c47f601e2bd38a850
```

旧版本（**不要用**，包内 `安装.bat` 是 Unix 换行符，在 Windows 上双击会报错）：

```
a5c41d11560a2d347cd6f4143b312453f999d781c8e60590c30efded75950104
```

体积：当前版本 `3133036612` 字节，旧版本 `3133036584` 字节。

> 如果你手上已经是旧的两卷，**不用重新下载 3 GB**：合并脚本会认旧版本并通过校验，然后只要另外下 3 KB 的 `install.bat`，把它复制覆盖到解压出来的文件夹里即可。

---

## 三、安装

1. 把合并出来的 `Altogether-reForged-Client.zip` **完整解压**。
2. 双击里面的 **`安装.bat`**（若用的是旧包，请用上面说的 `install.bat` 覆盖它）。
3. 脚本会建好 PrismLauncher 实例、复制 1.5 GB 整合包、并启动启动器。
4. 在 PrismLauncher 里添加/登录 Minecraft 账号（离线账号也行）→ 选中 `Altogether reForged` 实例 → 点启动。
5. 首次启动会下载 Minecraft 与 Forge，需要几分钟。
6. 进游戏后打开多人游戏，点列表里的 `Altogether reForged` 即可进服。

包内 `README.md` 有更详细的说明和常见问题。

---

## 四、注意事项

- **服务器开着白名单**：新玩家要把自己的游戏 ID 交给服主加白名单，否则进不去。
- 客户端**必须**是本整合包（带 AutoModpack 与 Forge），用原版客户端会被服务器直接拒绝。
- 整合包里 89 个服务端模组已经内置，AutoModpack 联网同步失败也不影响进服。
- 磁盘：解压后约 3 GB，首次启动下载完 Minecraft/Forge 约 3.5 GB。
