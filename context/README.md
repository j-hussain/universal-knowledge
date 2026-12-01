# Research references

Use this page as a small index. For project-specific literature, add a title, stable URL or revision, and a sentence about the question it informs. A section or figure reference is often enough to resume the investigation.

## Shared material

Keep a shared collection in one location outside the clone. For the Nanda collection, copy `.env.example` to `.env` and set `RESEARCH_CONTEXT_FILE` to the absolute path of `neelnanda_interp_context.md`. From the repository root, use ripgrep to locate the passages of interest. You can also open the file directly in an editor.

```sh
uv run --locked --env-file .env sh -c 'rg -n -i "^#.*(explore, understand|key mindsets|research taste|stochastic decision process|opinionated advice on how to write)" "$RESEARCH_CONTEXT_FILE"'
```

Use the matching line numbers to read just the relevant passage with a text editor. If the shared file is unavailable, the [methodology](../research/methodology.md) links to the original essays. Keep citations close to the ideas they support and identify project-specific adaptations in the discussion.

## Engineering references

The local installer borrows the pattern of synchronising dependencies and immediately checking that they work. Its dependency choices belong to this template. [Steering-vector-distillation repository](https://github.com/agu18dec/steering-vector-distillation) · [Reference installer](https://github.com/agu18dec/steering-vector-distillation/blob/main/install.sh)
