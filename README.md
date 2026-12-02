# resume

Chris Lansing's resume, written in [Typst](https://typst.app).

- `resume-content.typ` - all resume text (contact, summary, skills, experience, education)
- `resume.typ` - layout template; imports the content file
- `resume.pdf` - the built resume
- `bank.md` - spare bullets to swap in for a specific job posting

## Build

Install Typst (`brew install typst`). The template uses the Avenir Next font.

```sh
typst compile resume.typ resume.pdf
```
