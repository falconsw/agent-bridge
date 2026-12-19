# Review rules

Failure in this repo means a web page gets the agent to act outside the user's policy, or text from a password or
card field reaches the model. That is always Important.

- A claim about behavior needs a file and a line as evidence.
- If a bug is part of a pattern (the same check missing in another tool handler), say so.
- When `extension/policy.js` changes, check that blocked and allowed lists still fail closed and that no tool
  argument can widen them; `test/policy.mjs` must cover the new case.
- When `extension/page.js` or `extension/background.js` changes, check what page text reaches the snapshot
  (sensitive fields stay masked) and that `test/page-security.mjs` still covers it.
- When `src/bridge.mjs` changes, check that the WebSocket still listens on 127.0.0.1 only and rejects a wrong token.
- Skip lockfiles, `dist/`, `node_modules/`, screenshots and anything `npm test` already checks.
- Style and naming are a Nit. Report five of those at most.
