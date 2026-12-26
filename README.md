<p align="center">
  <img src="browser/OnePageFocus/icons/128.png" width="64" alt="">
</p>
<h1 align="center">OnePage Focus</h1>
<p align="center">Go straight to search. Stay on the tab you chose.</p>
<p align="center">
  <a href="https://github.com/YiningWang32/OnePageFocus/releases/latest/download/OnePageFocus-Chrome-Edge.zip">Download for Chrome or Edge</a>
  · <a href="#safari-on-mac">Safari on Mac</a>
  · <a href="README.zh-CN.md">中文说明</a>
</p>

During finals, I opened Bilibili to look up a probability lecture. A recommendation caught my eye before I could type a single word. I wanted to keep the lectures and lose the feed.

Here’s what the homepage looks like with OnePage Focus.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/search-dark.png">
    <img src="docs/search-light.png" width="520" alt="A single search box on Bilibili with the Chinese term for conditional probability">
  </picture>
</p>

## Two ways to use it

**Search without the feed.** The desktop homepages of Bilibili and Xiaohongshu open with just a search box. Search results, Bilibili episode lists and playback controls stay available. The extension also hides some ad placements.

**Stay on one tab.** Open a lecture, an AI chat or any other page and select **Focus on this tab**. If you switch tabs or open a new one in that window, the browser takes you back. Your other tabs stay open.

Select **End focus** when you need to look something up. You can still follow links in the focused tab and use other windows.

## Install on Chrome or Edge

1. [Download the ZIP](https://github.com/YiningWang32/OnePageFocus/releases/latest/download/OnePageFocus-Chrome-Edge.zip) and unzip it somewhere you can leave it. The archive includes an illustrated guide in `Start.html`.
2. Open `chrome://extensions` or `edge://extensions`. Turn on **Developer mode** and disable any older copy of OnePage Focus.
3. Choose **Load unpacked** and select the `OnePageFocus` folder containing `manifest.json`. Pin the extension and refresh any open Bilibili or Xiaohongshu pages.

The simpler homepages appear automatically. Tab focus starts only when you choose it.

## Safari on Mac

The stylesheet and menu bar app work independently.

- **Search only.** Save [Safari.css](https://github.com/YiningWang32/OnePageFocus/releases/latest/download/Safari.css) in a permanent location. In Safari, open **Settings → Advanced → Style sheet → Other** and choose the file. Refresh the homepage. To undo this, restore your previous stylesheet.
- **Tab focus.** Install the Xcode Command Line Tools, [download and unzip the source](https://github.com/YiningWang32/OnePageFocus/archive/refs/heads/main.zip) and run `sh macOS/src/build.sh` from the project root. Open `macOS/一页专注.app`, select a Safari tab and choose **专注 → 专注当前标签页** in the menu bar. Allow Safari control when prompted. Choose **结束专注** to stop.

The Mac app tracks the web process and tab position. Avoid dragging tabs that share a process. If a reload ends focus, start it again. [Mac instructions in Chinese](macOS/README.md)

## Privacy

The Chrome and Edge extension keeps window and tab IDs in session storage and applies styles only on Bilibili and Xiaohongshu. It runs locally, does not read your chats and does not upload searches or browsing history.

[MIT license](LICENSE)
