/**
 * DOM Shim for LynxJS
 *
 * Provides fake DOM objects that translate standard DOM API calls
 * (createElement, appendChild, setAttribute, etc.) to LynxJS PAPI calls.
 * This allows Elm's compiled JS to work unmodified on LynxJS's PrimJS runtime.
 */

// --- Helpers ---

function camelToKebab(str) {
  return str.replace(/[A-Z]/g, (m) => "-" + m.toLowerCase());
}

function kebabToCamel(str) {
  return str.replace(/-([a-z])/g, (_, c) => c.toUpperCase());
}

let nextNodeId = 1;

// --- LynxTextNode ---

export class LynxTextNode {
  constructor(text) {
    this.nodeType = 3;
    this.nodeValue = text;
    this.parentNode = null;
    this.nextSibling = null;
    this.previousSibling = null;
    this._papiElement = null;
  }

  get textContent() {
    return this.nodeValue;
  }

  set textContent(v) {
    this.nodeValue = v;
    this._syncText();
  }

  /** Called by Elm's VirtualDom for text updates */
  replaceData(offset, length, data) {
    const before = this.nodeValue.substring(0, offset);
    const after = this.nodeValue.substring(offset + length);
    this.nodeValue = before + data + after;
    this._syncText();
  }

  _syncText() {
    if (this._papiElement) {
      __SetAttribute(this._papiElement, "value", this.nodeValue);
    }
  }

  _ensurePapi(parentPapi) {
    if (!this._papiElement) {
      this._papiElement = __CreateTextElement("text", this.nodeValue);
      if (parentPapi) {
        __AppendElement(parentPapi, this._papiElement);
      }
    }
  }
}

// --- Style Proxy ---

function createStyleProxy(node) {
  return new Proxy(
    {},
    {
      set(target, prop, value) {
        target[prop] = value;
        const cssProp = camelToKebab(prop);
        node._setStyleProperty(cssProp, value);
        return true;
      },
      get(target, prop) {
        if (prop === "cssText") {
          return node.getAttribute("style") || "";
        }
        if (prop === "setProperty") {
          return (p, v) => {
            target[kebabToCamel(p)] = v;
            node._setStyleProperty(p, v);
          };
        }
        if (prop === "removeProperty") {
          return (p) => {
            const camel = kebabToCamel(p);
            const old = target[camel];
            delete target[camel];
            node._setStyleProperty(p, "");
            return old || "";
          };
        }
        if (prop === "getPropertyValue") {
          return (p) => target[kebabToCamel(p)] || "";
        }
        return target[prop];
      },
    }
  );
}

// --- LynxNode ---

export class LynxNode {
  constructor(tagName) {
    this.nodeType = 1;
    this.tagName = tagName.toUpperCase();
    this.nodeName = this.tagName;
    this._tagLower = tagName.toLowerCase();
    this._id = nextNodeId++;
    this._papiElement = null;
    this._attrs = {};
    this._children = [];
    this._eventListeners = {};
    this._styleMap = {};
    this.parentNode = null;
    this.nextSibling = null;
    this.previousSibling = null;
    this.style = createStyleProxy(this);
  }

  // --- Child access ---

  get childNodes() {
    return this._children;
  }

  get firstChild() {
    return this._children[0] || null;
  }

  get lastChild() {
    return this._children[this._children.length - 1] || null;
  }

  // --- className ---

  get className() {
    return this._attrs["class"] || "";
  }

  set className(v) {
    this.setAttribute("class", v);
  }

  // --- namespaceURI (Elm checks this) ---

  get namespaceURI() {
    return "http://www.w3.org/1999/xhtml";
  }

  // --- Attribute methods ---

  setAttribute(name, value) {
    this._attrs[name] = String(value);
    if (name === "style") {
      this._parseAndApplyStyleString(value);
    } else if (this._papiElement) {
      __SetAttribute(this._papiElement, name, String(value));
    }
  }

  getAttribute(name) {
    return this._attrs[name] !== undefined ? this._attrs[name] : null;
  }

  removeAttribute(name) {
    delete this._attrs[name];
    if (this._papiElement) {
      __SetAttribute(this._papiElement, name, "");
    }
  }

  // --- Style handling ---

  _parseAndApplyStyleString(cssText) {
    if (!this._papiElement) return;
    const pairs = cssText.split(";");
    for (const pair of pairs) {
      const colon = pair.indexOf(":");
      if (colon === -1) continue;
      const prop = pair.substring(0, colon).trim();
      const val = pair.substring(colon + 1).trim();
      if (prop) {
        this._setStyleProperty(prop, val);
      }
    }
  }

  _setStyleProperty(prop, value) {
    this._styleMap[prop] = value;
    if (this._papiElement) {
      __SetAttribute(this._papiElement, prop, value);
    }
  }

  // --- Child mutation ---

  appendChild(child) {
    if (child.nodeType === 11) {
      // DocumentFragment
      const kids = child._children.slice();
      for (const k of kids) {
        this.appendChild(k);
      }
      return child;
    }

    this._removeFromParent(child);
    this._children.push(child);
    child.parentNode = this;
    this._updateSiblings();

    if (this._papiElement) {
      this._attachChild(child);
    }

    return child;
  }

  insertBefore(newChild, refChild) {
    if (newChild.nodeType === 11) {
      const kids = newChild._children.slice();
      for (const k of kids) {
        this.insertBefore(k, refChild);
      }
      return newChild;
    }

    this._removeFromParent(newChild);

    if (!refChild) {
      return this.appendChild(newChild);
    }

    const idx = this._children.indexOf(refChild);
    if (idx === -1) {
      return this.appendChild(newChild);
    }

    this._children.splice(idx, 0, newChild);
    newChild.parentNode = this;
    this._updateSiblings();

    if (this._papiElement) {
      this._attachChildBefore(newChild, refChild);
    }

    return newChild;
  }

  removeChild(child) {
    const idx = this._children.indexOf(child);
    if (idx === -1) return child;

    this._children.splice(idx, 1);
    child.parentNode = null;
    this._updateSiblings();

    if (this._papiElement && child._papiElement) {
      __RemoveElement(this._papiElement, child._papiElement);
    }

    return child;
  }

  replaceChild(newChild, oldChild) {
    if (newChild.nodeType === 11) {
      const kids = newChild._children.slice();
      const idx = this._children.indexOf(oldChild);
      if (idx === -1) return oldChild;

      // Insert all fragment children in place of oldChild
      this._children.splice(idx, 1, ...kids);
      for (const k of kids) {
        k.parentNode = this;
      }
      oldChild.parentNode = null;
      this._updateSiblings();

      if (this._papiElement) {
        for (const k of kids) {
          this._attachChildBefore(k, oldChild.nextSibling);
        }
        if (oldChild._papiElement) {
          __RemoveElement(this._papiElement, oldChild._papiElement);
        }
      }

      return oldChild;
    }

    const idx = this._children.indexOf(oldChild);
    if (idx === -1) return oldChild;

    this._removeFromParent(newChild);
    this._children[idx] = newChild;
    newChild.parentNode = this;
    oldChild.parentNode = null;
    this._updateSiblings();

    if (this._papiElement) {
      this._attachChildBefore(newChild, oldChild.nextSibling);
      if (oldChild._papiElement) {
        __RemoveElement(this._papiElement, oldChild._papiElement);
      }
    }

    return oldChild;
  }

  // --- Events ---

  addEventListener(type, handler, options) {
    if (!this._eventListeners[type]) {
      this._eventListeners[type] = [];
    }
    this._eventListeners[type].push(handler);

    if (this._papiElement) {
      __AddEvent(this._papiElement, "bind", type, (papiEvent) => {
        const domEvent = {
          type,
          target: this,
          currentTarget: this,
          detail: papiEvent?.detail || papiEvent || {},
          preventDefault() {},
          stopPropagation() {},
        };
        handler(domEvent);
      });
    }
  }

  removeEventListener(type, handler, options) {
    const listeners = this._eventListeners[type];
    if (!listeners) return;
    const idx = listeners.indexOf(handler);
    if (idx !== -1) {
      listeners.splice(idx, 1);
    }
    if (this._papiElement) {
      __RemoveEvent(this._papiElement, "bind", type);
    }
  }

  // --- Internal helpers ---

  _removeFromParent(child) {
    if (child.parentNode) {
      child.parentNode.removeChild(child);
    }
  }

  _updateSiblings() {
    for (let i = 0; i < this._children.length; i++) {
      const child = this._children[i];
      child.previousSibling = this._children[i - 1] || null;
      child.nextSibling = this._children[i + 1] || null;
    }
  }

  _ensurePapi() {
    if (!this._papiElement) {
      this._papiElement = __CreateElement(this._tagLower);

      // Apply buffered attributes
      for (const [k, v] of Object.entries(this._attrs)) {
        if (k === "style") {
          this._parseAndApplyStyleString(v);
        } else {
          __SetAttribute(this._papiElement, k, v);
        }
      }

      // Apply buffered style properties
      for (const [prop, val] of Object.entries(this._styleMap)) {
        __SetAttribute(this._papiElement, prop, val);
      }

      // Re-bind events
      for (const [type, handlers] of Object.entries(this._eventListeners)) {
        for (const handler of handlers) {
          __AddEvent(this._papiElement, "bind", type, (papiEvent) => {
            const domEvent = {
              type,
              target: this,
              currentTarget: this,
              detail: papiEvent?.detail || papiEvent || {},
              preventDefault() {},
              stopPropagation() {},
            };
            handler(domEvent);
          });
        }
      }
    }
  }

  _attachChild(child) {
    if (child.nodeType === 3) {
      child._ensurePapi(this._papiElement);
    } else {
      child._ensurePapi();
      if (child._papiElement) {
        __AppendElement(this._papiElement, child._papiElement);
      }
    }
    // Recursively attach grandchildren
    if (child._children) {
      for (const grandchild of child._children) {
        child._attachChild(grandchild);
      }
    }
  }

  _attachChildBefore(newChild, refChild) {
    if (newChild.nodeType === 3) {
      newChild._ensurePapi(this._papiElement);
    } else {
      newChild._ensurePapi();
    }

    if (!newChild._papiElement) return;

    if (refChild && refChild._papiElement) {
      __InsertBefore(this._papiElement, newChild._papiElement, refChild._papiElement);
    } else {
      __AppendElement(this._papiElement, newChild._papiElement);
    }

    // Recursively attach grandchildren
    if (newChild._children) {
      for (const grandchild of newChild._children) {
        newChild._attachChild(grandchild);
      }
    }
  }
}

// --- LynxDocumentFragment ---

export class LynxDocumentFragment {
  constructor() {
    this.nodeType = 11;
    this._children = [];
    this.parentNode = null;
    this.nextSibling = null;
    this.previousSibling = null;
  }

  get childNodes() {
    return this._children;
  }

  get firstChild() {
    return this._children[0] || null;
  }

  appendChild(child) {
    if (child.parentNode) {
      child.parentNode.removeChild(child);
    }
    this._children.push(child);
    child.parentNode = this;
    return child;
  }
}

// --- LynxDocument ---

export class LynxDocument {
  constructor() {
    this.body = new LynxNode("body");
    this.body._papiElement = __CreatePage("page", 0);
    this._nextId = 1;
  }

  createElement(tagName) {
    return new LynxNode(tagName);
  }

  createTextNode(text) {
    return new LynxTextNode(text);
  }

  createDocumentFragment() {
    return new LynxDocumentFragment();
  }

  createComment(_text) {
    // Comments are no-ops in LynxJS; return a minimal object
    return new LynxTextNode("");
  }

  getElementById(_id) {
    return null;
  }

  createElementNS(_ns, tagName) {
    return this.createElement(tagName);
  }
}
