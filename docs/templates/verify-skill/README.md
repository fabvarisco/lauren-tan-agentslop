# Verification skill skeleton (reference only)

This folder shows the **shape** of a project verification skill. It is stored under `docs/` on purpose so Cursor does not register it as a real skill.

Do not fill it in by hand. Run pstack's generator in the target repository:

```text
/create-verification-skill
```

It reads the repo, writes `.cursor/skills/verify-<app>/SKILL.md` plus `features/`, and proves the skill once end to end (launch, doctor, drive one feature, capture evidence, clean up, confirm the evidence survived) before handing it over. A generated skill that was never executed is a draft.

Files here:

- `SKILL.md.skeleton`: the required frontmatter and the five source-article sections (Launch, Doctor, Drive, Evidence, Cleanup) plus pstack's Helpers section.
- `features/README.md.skeleton`: the feature-map index (baseline preconditions, driving conventions, proof rules).
- `features/FEATURE.md.skeleton`: one feature file with the four required H2s.

The structure follows `skills/create-verification-skill/SKILL.md` and its `feature-map-example/` in https://github.com/cursor/plugins/tree/main/pstack.
