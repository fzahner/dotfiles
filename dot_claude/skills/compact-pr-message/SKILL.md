---
name: compact-pr-message
description: Write a short, paste-ready pull request description from the current branch's changes. Use whenever the user asks for a PR message, PR description, PR body or PR text, or when you are about to open a pull request and need its body, even if they don't say "compact".
---

# Compact PR message

Reviewers skim PR descriptions. A short one gets read; a long one gets scrolled past. The target
is what a reviewer needs before opening the diff: what changed, in the user's own voice.

## Gather the change

1. Find the base: the branch's upstream PR base if one exists, else the repository's default
   branch. Fetch it first so the comparison is current.
2. Read `git log <base>..HEAD` and `git diff --stat <base>...HEAD`. Commit subjects are often
   vague ("fix", "update skill"), so open the diff for any file whose purpose the subject doesn't
   explain.
3. Note uncommitted changes separately. They are not part of the PR; mention them to the user
   outside the message if they look like they belong in it.

## Write it

Load the `my-style` skill and write in its voice, in English, for a reviewer who knows the repo
but not this branch. This skill sets only the shape, and the shape wins where `my-style` speaks
about markdown or bullets:

```markdown
# Pull Request

<Verb> <the main thing>. <Optional short fact, e.g. the new name: `name`>
- <optional: only when there are separate things to itemize>
- <at most 4 bullets; merge related changes into one>
```

A change that does one thing is the opener alone, with no bullets:

```markdown
# Pull Request

Fixes the Fabric linter paths from #3534 in 20 swica workbench roots, they pointed at `wb-infra/tf-modules` and `wb-infra/devops_assets` instead of `azure-infra/`, so `terraform init` failed.
```

The user's own PR message, the reference for shape and voice together:

```markdown
# Pull Request

Adds a skill for creating release notes for helper libraries. Name: `dragonfly-helper-release-notes`
- checks version, proposes bump, ensures version consistency across all occurrences (version.py, changelog.md, customer docs, ...)
- adds changelog entry (changelog.md is technical, customer docs for end users)
- updated conventions to match
```

A larger one, with sub-bullets and a limitations section:

```markdown
# Pull Request

Adds a lease for test targets, so a branch deployed on e.g. ipt-prod stays there for 4h instead of being reverted by the next deploy run.
- `lease-environment` workflow:
  - records the lease as a github deployment
  - refuses it while another branch holds the target
  - same branch renews
  - release from any branch ends it and triggers deploy
- deploy skips a leased target, after expiry the next deploy run restores the pin (maybe make deploy job run on schedule to reset? lets see)
- versions.yaml entries can be a mapping with `pin` and `leasable`
- run-ci-cd skill + runbook gives agents context to work in developers interest

## Known limitations

- migrations from the branch stay in the db when the pin comes back
```

- Open with a verb ("Adds", "Fixes", "Makes"); any bullets follow the opener directly.
- Bullets describe what the change does, not how the diff looks.
- Bullets are for itemizing: add them only when the PR has several features or behaviours to
  list, and only as many as there are. When the opener already says everything, stop there; never
  pad to a bullet count or restate the opener as a bullet.
- When there are bullets, the opener gives a general overview and every feature, including the
  main one, gets a bullet. Aspects of one feature share its bullet (e.g. secret creation and
  rotation); when a feature has several distinct behaviours, list them as short sub-bullets under
  it instead of a comma chain.
- Each bullet names the behaviour only. Leave out mechanics a reviewer sees in the diff (record
  task names, fallback rules, summary contents).
- Leave out routine supporting work (tests, comments, docstrings): reviewers expect it with any
  change. Give supporting work a closing bullet only when it is a deliverable in its own right
  (a skill, runbook or convention update), saying what it is for rather than listing files.
- Fewer bullets beat completeness: keep only the ones that tell the reviewer something new.
- An idea not yet decided goes inline in parentheses on its bullet ("maybe ...? lets see").
- When the user asks for problems, add a `## Known limitations` section with only the
  limitations that ship by design. Fixable issues, gaps in comments and security notes for the
  team stay out: fix them or tell the user outside the message.
- Add an `- open: ...` bullet only for a real decision the reviewer must make.
- Add `Closes #<n>` only when the user asks for it.
- The message is the opener and bullets alone: templates, checklists, testing narratives (what
  was run or validated), expected rollout or plan output, file lists and change history stay out.

Return the message in one fenced `markdown` block, ready to paste. Write only the message; create
or edit the PR itself only when the user asks for that.

If the user says it's still too long, drop bullets rather than shortening every line.

## Feedback

Voice corrections ("sounds like AI", wording, tone) go into `my-style` through its own feedback
rule. Shape corrections (sections, bullet count, what belongs in a PR body) go into this file.
