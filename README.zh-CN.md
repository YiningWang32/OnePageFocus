[English](README.md)

<p align="center">
  <img src="browser/OnePageFocus/icons/128.png" width="64" alt="">
</p>
<h1 align="center">一页专注 · OnePage Focus</h1>
<p align="center">留一页，专心学。</p>
<p align="center">
  <a href="https://github.com/YiningWang32/OnePageFocus/releases/latest/download/OnePageFocus-Chrome-Edge.zip">下载 Chrome / Edge 版</a>
  · <a href="macOS/README.md">在 Mac 上使用 Safari 版</a>
</p>

期末复习时，我打开 B 站想搜一节概率课。还没来得及打字，就被首页的视频吸引走了。

所以我把首页变成了这样。

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/search-dark.png">
    <img src="docs/search-light.png" width="520" alt="B 站首页只留下搜索框，正在搜索条件概率">
  </picture>
</p>

**先搜，再看。** B 站和小红书的电脑网页版首页只留搜索框。搜索结果照常显示，B 站课程选集和播放控件也都保留，部分广告位会隐藏。

**切走了，自动回来。** 打开网课、ChatGPT 对话或任意网页，点「专注当前标签页」。在同一窗口切换或新建标签时，你会自动回到这一页，其他标签都还在。

## 安装到 Chrome 或 Edge

1. [下载安装包](https://github.com/YiningWang32/OnePageFocus/releases/latest/download/OnePageFocus-Chrome-Edge.zip)，解压到固定位置。图文说明在 `Start.html` 里。
2. 在地址栏输入 `chrome://extensions` 或 `edge://extensions`，开启「开发者模式」。已装旧版请先停用。
3. 点「加载已解压的扩展程序」，选中含有 `manifest.json` 的 `OnePageFocus` 文件夹。将扩展固定到工具栏，刷新已打开的网页。

首页精简会自动生效。想切到别的标签查资料，点「结束专注」即可。你也可以直接打开另一个窗口，或在当前标签内访问其他网址。

## 隐私

一页专注在本机运行。扩展只在本次浏览器会话里暂存窗口和标签编号，只在 B 站与小红书加载样式。它不读取聊天内容，也不上传搜索词或浏览记录。

[MIT 许可证](LICENSE)
