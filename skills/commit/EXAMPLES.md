Commit message template and examples

---

Template (replace placeholders):

```
feat(parser): improve error recovery for malformed inputs

Previously the parser would abort on certain malformed tokens, causing
unexpected crashes in the importer. This change adds fallback paths that
skip bad tokens and log warnings so imports continue.

Testing:
- Ran importer against fixtures/legacy/*.json
- Verified no crash and imported 98% of records

Closes #23
QA: #56
```

Example without issue tracking:

```
fix(ui): prevent button double-click from submitting twice

Add debounce to form submit handler to ignore subsequent clicks
within 500ms. This prevents duplicate submissions in slow networks.

Testing:
- Manual: rapid-click submit button; verify single request
```

Example with issue but no QA ticket:

```
refactor(api): simplify request validation middleware

Consolidate validation into a single middleware to reduce duplication
and improve error messages.

Closes #89
```

Notes:

- `Closes #NN` will typically auto-close the referenced issue on merge or push.
- `QA: #NN` indicates a separate QA issue created to validate this change.
