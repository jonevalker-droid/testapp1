# testapp1

A tiny Node app (no dependencies) that displays **hello**.

```bash
npm start      # http://localhost:3000
npm test
```

## Auto version tagging

Every push to `main` runs `.github/workflows/tag.yml`: it runs the tests, then
creates and pushes a semver tag (`vX.Y.Z`) based on the commit messages since
the last tag ([Conventional Commits](https://www.conventionalcommits.org/)):

| Commit message                         | Bump  |
|----------------------------------------|-------|
| `feat!: ...` or body has `BREAKING CHANGE` | major |
| `feat: ...`                            | minor |
| anything else (`fix:`, `chore:`, ...)  | patch |

The first tag is cut from `v0.0.0`. Preview the next tag locally with
`./scripts/next-version.sh`.

The git tag is the source of truth; `package.json` `version` is not bumped.
