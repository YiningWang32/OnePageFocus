const api = globalThis.browser ?? chrome;
const button = document.querySelector('#focus');
const closeButton = document.querySelector('#close');
const message = key => api.i18n.getMessage(key);

document.documentElement.lang = api.i18n.getUILanguage();
document.title = document.querySelector('h1').textContent = message('name');
closeButton.setAttribute('aria-label', message('close'));
closeButton.addEventListener('click', () => window.close());

async function render(toggle = false) {
  button.disabled = true;
  try {
    const [tab] = await api.tabs.query({active: true, currentWindow: true});
    const key = String(tab.windowId);
    const session = api.storage.session;
    let active = (await session.get(key))[key] != null;
    if (toggle) {
      if (active) await session.remove(key);
      else await session.set({[key]: tab.id});
      active = !active;
      if (active) window.close();
    }
    button.setAttribute('aria-pressed', String(active));
    button.textContent = message(active ? 'endFocus' : 'startFocus');
    button.onclick = () => render(true);
  } catch {
    button.textContent = message('retry');
    button.onclick = () => render();
  } finally {
    button.disabled = false;
  }
}

render();
