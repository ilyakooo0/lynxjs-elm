/**
 * Bootstrap for LynxJS Elm apps.
 *
 * Installs DOM shim globals (document, window, navigator, requestAnimationFrame)
 * so that Elm's compiled JS works on PrimJS without modification.
 */

import { LynxDocument } from "./dom-shim.mjs";

// --- Install globals ---

const doc = new LynxDocument();

globalThis.document = doc;

globalThis.window = globalThis;

globalThis.navigator = {
  userAgent: "LynxJS/Elm",
};

// --- requestAnimationFrame polyfill ---

const _rafQueue = [];
let _rafId = 0;

globalThis.requestAnimationFrame = function (callback) {
  const id = ++_rafId;
  _rafQueue.push({ id, callback });

  // Schedule a microtask to flush
  Promise.resolve().then(flushRAF);

  return id;
};

globalThis.cancelAnimationFrame = function (id) {
  const idx = _rafQueue.findIndex((entry) => entry.id === id);
  if (idx !== -1) {
    _rafQueue.splice(idx, 1);
  }
};

function flushRAF() {
  // Process all queued callbacks
  while (_rafQueue.length > 0) {
    const entry = _rafQueue.shift();
    try {
      entry.callback(Date.now());
    } catch (e) {
      console.error("rAF callback error:", e);
    }
  }

  // Flush PAPI element tree after all mutations
  if (typeof __FlushElementTree === "function") {
    __FlushElementTree();
  }
}

// --- Elm app initialization helper ---

/**
 * Initialize an Elm app on the LynxJS shim document.
 *
 * @param {object} elmModule - The Elm module (e.g., `Elm.Main`)
 * @param {object} [flags] - Flags to pass to the Elm app
 * @returns {object} The Elm app instance
 *
 * @example
 * import { initElmApp } from "lynxjs-elm/runtime";
 * import { Elm } from "./elm.js";
 * const app = initElmApp(Elm.Main, { startCount: 0 });
 */
export function initElmApp(elmModule, flags) {
  const app = elmModule.init({
    node: document.body,
    flags: flags,
  });

  // Flush after initial render
  if (typeof __FlushElementTree === "function") {
    __FlushElementTree();
  }

  return app;
}

export { doc as document };
