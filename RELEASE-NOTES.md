# Altogether reForged 客户端整合包 v1.0.0

服务器地址：`cried-possibility.tun.ply.gg` : `25565`
游戏版本：Minecraft **1.20.1** + Forge **47.3.10**

整合包共 3.13 GB。GitHub Release 单附件上限 2 GiB，所以拆成两卷。

## 下载

| 文件 | 大小 | 说明 |
|---|---|---|
| `Altogether-reForged-Client.zip.part1` | 1.60 GB | 第 1 卷 |
| `Altogether-reForged-Client.zip.part2` | 1.53 GB | 第 2 卷 |
| `merge-parts.bat` | 3 KB | 合并脚本（双击即可） |
| `install.bat` | 3 KB | 安装脚本（备用） |
| `how-to-download.md` | 4 KB | 完整下载说明 |
| `pack-readme.md` | 8 KB | 整合包内容说明 |

### 国内加速

把下面任一前缀加在下载链接前面即可（失效就换下一个）：

```
https://ghfast.top/
https://gh-proxy.com/
https://ghproxy.net/
https://gh.llkk.cc/
```

直链：

```
https://github.com/ccjjfdyqlhy/altogether-reforged-client/releases/download/v1.0.0/Altogether-reForged-Client.zip.part1
https://github.com/ccjjfdyqlhy/altogether-reforged-client/releases/download/v1.0.0/Altogether-reForged-Client.zip.part2
```

## 合并

三个文件放同一文件夹，双击 `merge-parts.bat`（会校验体积和 SHA256）。

不想用脚本的话，CMD 里执行：

```
copy /b Altogether-reForged-Client.zip.part1+Altogether-reForged-Client.zip.part2 Altogether-reForged-Client.zip
```

当前版本 SHA256：

```
3eff169a2263d8215d3630f77fad3071064f2f6bee5789aebe501ff2c6bab79a
```

体积 `3133036609` 字节。

> 合并脚本同时兼容两个历史版本的校验值。如果你手上的两卷是旧版，它照样会通过校验 —— 这时另外下 3 KB 的 `install.bat`，解压后用它覆盖包里的安装脚本即可（旧版自带的安装脚本有换行符 bug）。

## 安装

1. 完整解压 `Altogether-reForged-Client.zip`
2. 双击里面的 `安装.bat`
3. 脚本自动建 PrismLauncher 实例、复制 1.5 GB 整合包、启动启动器
4. 在 PrismLauncher 添加/登录账号（离线账号也行）→ 选 `Altogether reForged` 实例 → 启动
5. 首次启动下载 Minecraft + Forge，需几分钟
6. 进游戏 → 多人游戏 → 点列表里的 `Altogether reForged`

## 注意事项

- **服务器开着白名单**：新玩家要把游戏 ID 交给服主加白名单才能进服
- 客户端**必须**用本整合包（带 AutoModpack + Forge），原版客户端会被服务器拒绝
- 89 个服务端模组已内置，AutoModpack 联网同步失败也不影响进服
- 磁盘：解压后约 3 GB，装完 Minecraft/Forge 约 3.5 GB
