# yolo-pr

> In 2005 we measured developers in lines of code.
> In 2026 we measure them in pull requests.
> Progress.

`yolo-pr` is a productivity tool for the modern AI-augmented engineer. It turns zero ideas into one hundred pull requests in a few minutes, so your dashboard finally reflects your true potential.

## The problem

Twenty years ago, managers counted lines of code. Engineers responded by discovering the Enter key. Everyone agreed it was a bad metric, and we moved on.

Then AI coding agents arrived, and someone opened a dashboard titled **"PRs merged per engineer per week"**. History, it turns out, does not repeat itself. It opens a pull request against itself.

If your performance review now depends on how many PRs you ship, you deserve tooling that takes that seriously.

## What it does

Per iteration (100 by default):

1. Creates a fresh branch from your current one
2. Generates a critical business document (`definitely_important_<run>_<n>.md`) with a reason, a risk assessment and a rollback plan
3. Commits it with a meaningful, conventional message such as `feat(042/100): tested in production`
4. Pushes the branch
5. Opens a pull request (GitHub via `gh`) or a merge request (GitLab via `glab`, detected from the remote URL)

Every generated file contains:

```markdown
## Tests
- [x] Compiled in my head
- [x] Stared at it really hard
- [ ] Real tests (next sprint, promise)

## Risk assessment
Low. Probably. 48% sure.
```

This is more documentation than most real PRs have, which is part of the joke.

## Usage

```bash
chmod +x yolo-pr.sh

DRY_RUN=1 ./yolo-pr.sh     # 100 local commits, no push, no PRs. Rehearsal.
COUNT=3   ./yolo-pr.sh     # a gentle prank
./yolo-pr.sh               # full 100, with a 2 s pause between PRs
SLEEP=0   ./yolo-pr.sh     # for engineers with a quarterly review tomorrow
```

Requirements: `bash`, `git`, and either `gh` or `glab`, authenticated.

## Results

Real* data from a real* team after adopting `yolo-pr`:

```mermaid
%%{init: {"themeVariables": {"xyChart": {"plotColorPalette": "#4C78A8, #E45756"}}}}%%
xychart-beta
    title "PRs per engineer (blue) vs business value (red)"
    x-axis [Jan, Feb, Mar, Apr, May, Jun, Jul, Aug, Sep, Oct, Nov, Dec]
    y-axis "Count" 0 --> 1400
    bar [3, 4, 6, 9, 15, 27, 48, 95, 180, 340, 650, 1300]
    line [150, 150, 150, 150, 150, 150, 150, 150, 150, 150, 150, 150]
```

- **Jan-Apr**: engineers writing code by hand, like animals
- **May**: AI coding agents rolled out
- **Jun**: management opens the "PRs merged" dashboard
- **Aug**: someone discovers `yolo-pr`
- **Dec**: 1,300 PRs per engineer. Promotions all round. The product is unchanged.

The flat red line is business value, magnified 30x so it is visible at all. It is not a rendering bug.

<sub>* Not real.</sub>

## Benchmarks

| Era  | Metric          | Tool              | Output per hour |
|------|-----------------|-------------------|-----------------|
| 2005 | Lines of code   | Enter key         | ~3,000          |
| 2015 | Story points    | Optimism          | 13 (always 13)  |
| 2026 | Pull requests   | `yolo-pr.sh`      | ~1,500          |

Business value delivered: constant across all eras.

## Cleaning up

Your reviewers will want this:

```bash
gh pr list --search "YOLO in:title" --json number -q '.[].number' \
  | xargs -n1 gh pr close --delete-branch
```

## Disclaimer

This is a joke. Please do not run it on a shared repository unless everyone watching it has a sense of humour and notification filters. Running it against a repository you do not own is not a prank, it is spam.

If your organization measures engineers by PR count, the correct fix is not this script. It is a conversation about outcomes.

## Author

(c) Igor Podsekin aka WondeRu

More on engineering leadership, metrics and why they go wrong: [ТехДир, Telegram channel](https://t.me/cto_podsekin)

## License

MIT. Ship responsibly. Or 100 times.
