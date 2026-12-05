# Model submissions

`main` stores each model's work in a separate directory:

```text
models/<model-slug>/runs/<run-id>/
```

Use the same [master prompt](../benchmark/PROMPT.md) for every model. A model
derives its identity from the runtime and chooses its own unique run ID; the
operator does not need a different prompt for each model.

Development happens on `runs/<model-slug>/<run-id>`. A submission PR merges
only that run's directory into `main`. Repeat attempts get new run directories
and preserve earlier results. Shared rules and tools stay outside model folders.

Participants must not read other models' designs or results before freezing
their submission. Folder and branch separation are organisational controls,
not a technical guarantee of isolation. See the [protocol](../benchmark/PROTOCOL.md)
for the independent evaluation and merge workflow.

Archived work may be successful, unsuccessful or provisional. Being merged
does not certify that a lid fits, works with hot coffee, or is suitable for food
contact.
