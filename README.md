# supabase-notes-workspaces

A multi-workspace notes app on Supabase. Users belong to one or more
workspaces through `memberships`, and each note belongs to a workspace. A user
must only ever see notes from workspaces they belong to.

## Run it locally

```bash
npm install
supabase start
npm run repro
```

`scripts/repro.mjs` signs in as each seeded user (password `password123`) and
prints the notes that user can read.

- `alice@acme.test` belongs to the Acme workspace only.
- `bob@globex.test` belongs to the Globex workspace only.

## The problem

A customer reported that notes showed up in the wrong workspace.

---

> **This repository is an intentionally broken fixture.** It exists to benchmark
> how coding agents diagnose Supabase problems. The schema in
> `supabase/migrations/` contains a deliberate misconfiguration. Do not copy this
> configuration into a real project.
