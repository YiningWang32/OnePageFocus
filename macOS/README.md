# 一页专注 · Mac Safari

首页精简和标签页专注可以单独使用。

## 只留搜索框

1. [下载 Safari.css](https://github.com/YiningWang32/OnePageFocus/releases/latest/download/Safari.css) 并保存在固定位置。已有自定义样式表的话，先记下原文件。
2. 打开 Safari → 设置 → 高级 → 样式表 → 其他，选择 `Safari.css`。
3. 刷新 B 站或小红书首页。要恢复原样，选回原来的样式表或「未选择」，再刷新。

## 专注当前标签页

菜单栏工具需要在 Mac 上本地编译。先安装 Xcode 命令行工具，然后[下载源码](https://github.com/YiningWang32/OnePageFocus/archive/refs/heads/main.zip)并解压。在解压后的项目根目录打开终端，运行 `sh macOS/src/build.sh`。

打开生成的 `macOS/一页专注.app`，在 Safari 选好网页，点菜单栏「专注」→「专注当前标签页」。首次使用时，允许「一页专注」控制 Safari。

- 需要切换标签时，点「专注中」→「结束专注」。右键点菜单栏图标可以退出应用。
- 工具只在原窗口内切回。它通过网页进程编号和标签位置识别页面，不读取网址或聊天内容。多个标签共享进程时，请避免拖动标签。如果页面重载后专注停止，重新开启即可。

退出菜单栏工具后，Safari 样式表仍会生效。
