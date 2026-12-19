const api = globalThis.browser ?? chrome;
const session = api.storage.session;

// Each browser window has its own target. Tab IDs survive reordering within it.
async function clearTarget(tabId, windowId) {
  const key = String(windowId);
  if ((await session.get(key))[key] !== tabId) return;
  await session.remove(key);
}

api.tabs.onRemoved.addListener((id, info) => clearTarget(id, info.windowId));
api.tabs.onDetached?.addListener((id, info) => clearTarget(id, info.oldWindowId));

async function restore({tabId, windowId}) {
  const key = String(windowId);
  const target = (await session.get(key))[key];
  if (target == null || target === tabId) return;
  for (let attempt = 0; attempt < 30; attempt++) {
    const tab = await api.tabs.get(target).catch(() => null);
    if (!tab) return; // onRemoved handles a closed tab.
    if (tab.windowId !== windowId) return clearTarget(target, windowId);
    if (tab.active || (await session.get(key))[key] !== target) return;
    try {
      await api.tabs.update(target, {active: true});
      return;
    } catch {
      // Chrome can temporarily lock the tab strip while the mouse is down.
      await new Promise(resolve => setTimeout(resolve, 50));
    }
  }
}

api.tabs.onActivated.addListener(restore);
api.tabs.onCreated.addListener(tab => {
  if (tab.active) setTimeout(() => restore({tabId: tab.id, windowId: tab.windowId}), 60);
});
