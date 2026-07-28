# Contributing

## Guidelines

The site aims to capture the most relevant Java for Education resources for developers, newbies, coding clubs, etc.
General resources are not included, only those that are specific to Java developers.
We aim to include resources that are relevent to learn Java and experiment with tools to understand how to write and execute Java code.
The people who are included should be helping those developers learn how to learn and use Java with public projects, presentations, code examples, libraries, tools, etc.

## Process

1. Make changes to `SPEC.md`
2. Have your AI code assistant update the website from the `SPEC.md` file
3. Validate the changes locally
4. Send a PR

## Testing locally

The site is a single `index.html` with inline CSS — no build step. Open the file directly in a browser to preview:

```bash
xdg-open index.html   # macOS: open index.html
```

Or serve it over HTTP (useful for testing `sitemap.xml` and relative links):

```bash
python3 -m http.server 8000
# then visit http://localhost:8000
```

### Regenerating `index.html` from `SPEC.md` without an AI assistant

You can run the same script the `/generate` PR command uses. You need a GitHub token with the **Models: Read-only** permission (create one at https://github.com/settings/tokens):

```bash
export GITHUB_TOKEN=ghp_your_token_here
bash .github/scripts/generate-html.sh
git diff index.html
```

The script calls GitHub Models and rewrites `index.html` in place. Review the diff before committing.
