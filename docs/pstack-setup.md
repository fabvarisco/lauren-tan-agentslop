# Setting up pstack in Cursor

pstack is Lauren Tan's ("poteto") Cursor plugin: https://github.com/cursor/plugins/tree/main/pstack (MIT, version 0.15.43 when this template was written). This repo does **not** copy it. You install it, and this repo adds the project-local pieces around it.

The steps below come from pstack's own guide (`docs/guide/01-setup.md` in that repo).

## 1. Install the plugin

In a Cursor chat:

```text
/add-plugin pstack
```

## 2. Pick models and budget

```text
/setup-pstack
```

It detects the models you can use, asks for a reasoning budget (`large`, `medium` or `small`), lets you override roles, and writes `~/.cursor/rules/pstack-models.mdc`. That is a **user-level** rule, so it is not part of this repo. Start a new chat afterwards; the rule applies to new sessions. Setting a role to `auto` or `inherit-parent` runs it on the parent chat's model.

The source article says you cannot assume the model: "a successful run alone does not confirm Opus 5.5 was used". Record the model from the cloud agent's launch configuration, or report "not exposed".

## 3. Generate the project verification skill

```text
/create-verification-skill
```

Writes `.cursor/skills/verify-<app>/SKILL.md` and `features/` (see `docs/templates/verify-skill/` for the shape) and proves it once end to end. Review the generated skill before merging the PR that adds it: check the run evidence and confirm the files describe commands that actually executed. Commit it so every later cloud-agent run can use it.

Keep it honest as the app changes:

```text
/maintain-verification-skill
```

## 4. Run a first task

```text
/poteto-mode <goal, and how to check it>
```

pstack's rule of thumb: give the agent a goal and a way to check it, in your own words. Use `/poteto-help <question>` if you cannot tell which skill fits.

## Optional: Claude Code

pstack also installs in Claude Code (`/plugin marketplace add cursor/plugins`, then `/plugin install pstack@cursor-plugins`). That is outside this Cursor-only template.
