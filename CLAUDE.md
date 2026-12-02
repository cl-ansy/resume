# CLAUDE.md

## What this repo is

A public resume written in Typst. The repo is public, so everything committed here is visible to anyone.

## Files

- `resume-content.typ` - contact, summary, skills, and every role's bullets. Edit resume text here only.
- `resume.typ` - layout template. Change it only for layout.
- `resume.pdf` - built output. Rebuild after any change to either `.typ` file.
- `bank.md` - spare bullets that aren't on the resume, to swap in for a specific posting.
- `tailored/`, `notes.md`, `CLAUDE.local.md` - local working files, gitignored. Never commit them.

## Build

```sh
typst compile resume.typ resume.pdf
```

Requires Typst and the Avenir Next font.

## Typst escaping

Inside content blocks (`[...]`):

- `\$` for a dollar sign
- Escape `#`, `*`, `_`, `@`, and `<` with a backslash
- `--` for an en dash in date ranges

## Sources

Bullets are drawn from the author's private work notes, which are not in this repo. Never copy from them verbatim; translate internal names for an outside reader:

- Replace internal service and project names with what the thing is ("a browser-based web scraping service").
- Drop ticket keys, internal URLs, channel names, and people's names.
- Prefer ratios over internal dollar figures ("cut cost two-thirds").
- For security work, name the vulnerability class and the outcome, never the exploit path.

Use only facts from this repo, the author's notes, or the author. Never invent numbers, scope, or outcomes; ask. Keep numbers exactly as written.

## Titles

Keep each role's title exactly as it appears in `resume-content.typ`. Change a title only when the author says to.

The summary pitches the level the author works at (Staff/Principal IC) without claiming a title, and names no employer.

## Bullet rules

- Shape: past-tense verb, the design decision in a clause, measured result. About 30 words at most.
- 5-9 bullets for the current role.
- Claim the author's part only: "led", "designed", or "specified" when others built it or it hasn't shipped.
- No single bug fix gets its own bullet. A fix counts only as evidence inside a larger body of work.
- Describe designs by what they do, not by what was wrong before, unless the starting baseline is the point (a success rate going from 46% to 81%).
- No em dashes.
- No hype words: seamless, robust, leverage, spearheaded, passionate.
- No template colons ("Designed X: a, b, and c").
- No "not just X but Y".

## Before committing

- Rebuild `resume.pdf`.
- Grep committed files for internal codenames, ticket keys, internal hostnames, dollar figures, and names of people other than the author.
- Show the author the diff. Never commit or push without asking.
