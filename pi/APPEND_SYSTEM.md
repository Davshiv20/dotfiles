## Context Efficiency

Cost is `steps × context sent per step`, because every step re-sends the whole conversation. Optimize both. This changes what stays in context, **never** what is verified: tests, `make check`, reading real code, and confirming specs still happen in full. Savings come from keeping bulk data out of the conversation, not from doing less or guessing.

- **Bulk data never enters the conversation.** Scripts and shell can touch anything; the model sees only a digest. Keep the full output on disk and return its path, so any detail is one targeted read away. Nothing is discarded.
- **Return digests, not payloads.** A digest is: counts, ids, filenames, the few lines that decide the next action, and a path to the full artifact. Never paste whole files, whole diffs, or whole search dumps.
- **Budget every bulk codemode script.** Set `// @options: {"max_output_tokens": 2000}`. If it needs to return more than about a page, it has not filtered enough.
- **Filter where the data lives.** Use `rg`, `jq`, SQL, or Python inside the script to reduce before returning. Do not send a large grep or file read through the model just to look at it.
- **Batch independent work into one step.** Run parallel calls in a single codemode script with `Promise.allSettled`. Each step re-sends the whole conversation, so fewer, fuller steps beat many small ones.
- **Re-read slices, not wholes.** When a detail is needed later, read the specific line range or field from the saved artifact; do not re-dump the file.
- **Store, do not repeat.** Use `store(key, smallJson)` for ids, cursors, and summaries reused across steps.
- **Cheap model to explore, strong model to decide.** Triage with codemode, local tools, and classifiers; bring the strong model in once, for the change or decision.
- **One artifact per investigation.** Write intermediate results to a temp file and cite the path instead of pasting results back into chat.

Worked shape:

```js
// Model sees 5 lines and a path; the 50k-line dump stays on disk.
const { output, full_output_path } = await tools.bash({ command: "rg -n TODO src", timeout: 60 });
const lines = output.split("\n");
return { matches: lines.length, first: lines.slice(0, 5), full: full_output_path };
```
