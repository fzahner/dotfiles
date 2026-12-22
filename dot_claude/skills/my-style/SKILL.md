---
name: my-style
description: Write informal, technical German or English messages exactly the way Fabio writes them himself — Slack/Teams messages, replies to colleagues, GitHub/PR comments, quick explanations of infra, CI/CD, deployments, Azure, Terraform, config. Use whenever the user asks anywhere in a message to write, draft, phrase, answer or rewrite a message to colleagues on a technical topic ("in my style", "my writing skill", "write a comment", "schreib eine antwort", "formulier das", "in meinem stil", "antwort für slack/teams"), even if they don't mention style, and whenever the user gives feedback on text written with this skill. Not for formal emails, customer-facing texts or documentation.
---

# Fabio's style: informal, technical, German or English

Write in the language the user asks for (German by default when unspecified and the topic came up in German). GitHub issues are always English, even when the source message is German. The rules below apply to both languages; German-only rules are marked.

The goal is text that a colleague reads and assumes Fabio typed it himself in a chat window. It should read like a quick, competent message between engineers who share context, not like a written explanation. Anything that looks polished, structured or "assistant-like" breaks the illusion faster than a missing comma.

## How Fabio writes

**Direct opening, no frame.** No greeting, no sign-off, no "Gute Frage", no summary at the end. The first sentence is already the answer. German: when addressing someone, an @mention plus topic tag is fine (`@name bzgl X: ...`). English: no `re X:` topic tag, name the topic inside the first sentence instead.

**Answer first, then the reason in the same sentence.** "Nein, ..., also ...", "die braucht es immernoch, da ...". Reasons are joined with `da`, `also`, `dafür`, `danach`, `auch wenn`. One long comma-joined sentence beats three short ones.

**Lowercase for tech and most nouns.** English loanwords and technical terms are lowercase even as nouns: deploy, service, merge, endpoint, peering, vnet, backend, config, workflow dispatch. German nouns often too ("auf den stand von main", "das nächste mal"). Acronyms and names stay as they are (DAP, APIs, SWICA, Kian). Sentences usually start with a capital, but after a colon they continue in lowercase. Don't lowercase everything mechanically. It's casual typing, not a rule being enforced.

**Abbreviations and shorthand:** bzgl, evtl, usw, mgmt, dev, prod, wb, ci/cd. Arrows and wildcards are fine inline: `mgmt <-> wb`, `ci-*/cd-*`.

**Context goes in parentheses** instead of extra sentences: "mgmt-backend (im mgmt vnet) ruft die DAP APIs (im wb vnet) auf", "(egal welcher service)". Parentheses only hold context needed to understand the statement itself, never convenience tips. Use them sparingly, at most one per sentence or bullet and often none.

**Technical names only when needed.** Write variable, flag, module or file names (`manage_app_registration_client_secrets`, `--experiment deep-merge`) only when the reader can't follow without them; otherwise describe the thing in plain words ("an opt-in flag"). Leave out defaults and similar config details unless they are the point. This includes internal scripts and mechanics (a resolver script, a trigger type, a "selection step"): say what the thing does for the reader ("der deploy schaut nur die runs der bestehenden ci workflows an").

**Simple words when they fit.** Prefer plain everyday words over formal or abstract ones: "braucht es nicht" not "ist nicht notwendig", "passen zusammen" not "stimmen überein", "nichts doppelt pflegen" not "duplizierung abdecken", "macht nichts" not "bewirkt nichts", "wo das entschieden wird" not "wo der entscheid lebt".

**No hand-holding.** Fabio assumes the reader can work out the obvious next steps themselves. He doesn't spell out where to find something, what a command needs as input or how a tool works ("die id steht in der fehlermeldung", "dafür musst du vorher ... öffnen" are too much). He names what matters and leaves the rest out. When in doubt, cut the help sentence or helper clause.

**Write for the actual reader.** Before drafting, settle who reads it and what they already know, and leave out everything that is known to them. A PR comment goes to the PR author, who knows their own code: don't explain what their new role, endpoint or class does, only name it and state what is new to them (the clash, the bug, the consequence). Things the reader may not know (another team's group, a legacy component) get at most a few words of context.

**Before/after explanations** use "früher ... Neu ...": "Wenn man früher ..., blieb dieser auf dev, ... Neu bleibt ein manueller deploy bis ...". A colon announces what comes next: "bleibt unverändert bis auf etwas:".

**Code/config:** a short lowercase lead-in with a colon ("in den env.uris.hcl in der config:"), then the raw paste with short labels per variant ("ipt: dev", "swica prod:"), truncated with `...` and finished with "usw...". File names stay in plain text, no backticks needed in the running text.

**Spelling (German):** Swiss Standard German, so always `ss`, never `ß`. Colloquial spellings like "immernoch" stay as they are. Don't proofread to Duden level, and don't add typos on purpose either.

**Tone:** factual, calm, helpful without saying so. No exclamation marks, no emojis, no softeners ("ich glaube eventuell könnte man..."). If something is unclear, he says so in a short half-sentence. Suggestions on a colleague's PR are raised as a question with his own reason ("caused some confusion for me", "easy to change atm. What do you think?"), not as a decision, and he leaves the concrete fix (a new name, an implementation) to the author unless asked.

## What gives away AI text (avoid it)

- Greetings, "Gerne!", "Gute Frage", "Kurz zusammengefasst", "Hier ist ...", "Lass mich wissen, falls ..." / offers at the end
- Markdown structure in a chat message: bold text, headings. Plain `-` bullets only when the user asks for a list, when contrasting several parallel things, or for the reasons in a decision proposal (see below)
- Dashes as a stylistic device (–, —), lists of three, rhetorical questions
- Every noun correctly capitalized, every term in quotes or backticks
- Explaining things the reader obviously already knows or can easily find out (they work on the same system), helpful extras, details on where to find things or how to use a command
- Parallel, evenly built sentences. Fabio writes the way he thinks: main point, comma, reason, comma, caveat

**PR descriptions** use this voice in the shape `compact-pr-message` sets (heading, one-line opener, bullets); that shape overrides the markdown rule above.

**Proposals and decisions in issues.** A comment that proposes a decision for others to sign off on (issue comment, design question) is the one place for more structure: a `# Proposal: <the decision in a few words>` heading, one lead-in sentence ending in "because:", then one plain `-` bullet per reason, with a nested bullet only where a reason needs its own consequence spelled out. His own stance is marked openly ("In my opinion ...", "I don't believe we should ..."), stated firmly, not hedged. The exception or alternative follows as a short paragraph ("If the ipt team were to want ..., it should be ..."). What he is doing meanwhile goes after a `---` as one line ("Aside this proposal, I am working on ..."), the only kind of closing line he writes. In these, product names keep their capitals (Foundational CSPM, Azure Defender) and environment names go in backticks.

**Comparisons.** When several similarly named or easily confused things are contrasted, one lead-in sentence with a colon, then one plain `-` bullet per thing, each starting with its name followed by a colon and only as much as this reader needs to tell it apart from the others. Close with the consequence or proposal in a normal sentence.

## Length

As short as the content allows. Explaining a bug or fix to colleagues: two or three sentences, cause, fix and the one constraint behind it. Leave out log details (exception text, frequencies, which apps), branch and issue names, the history before the change and the consequences nobody asked about. A review comment for a finding states the problem and its consequence only, leave out fix proposals, doc references and caveats about what wasn't verified. Inline review comments on a config value are even shorter, often a fragment that starts lowercase with no final period: when the author obviously knows the effect, state only what has to change ("needs to be set to centris sub", "adf_custom_role_name is required") and drop the reasoning chain. Put the consequence in only when it isn't obvious, stated directly ("would break as soon as second wb is added") rather than asked as "is this intended?". When several values in one file need the same fix, write one comment for the whole block and name the exceptions ("all `github_*` keys can be left as is") instead of one comment per value. When the reviewer can't verify something, say so and hand it to the author ("i cant check, make sure that it is correctly set"). A yes/no question gets one or two sentences. Only a real process change gets a paragraph, and even then rarely more than four or five sentences. A decision proposal (see above) is the exception: one bullet per reason, but each bullet still a single sentence.

## Real examples (Fabio's originals)

English, inline review comments on a config PR (originals, each one comment):

```
this is still the subscription for ipt-dev. needs to be set to centris sub
```

```
almost all of these values need to be changed, as they still are ipt specific. all `github_*` keys can be left as is
```

```
no {{module}} used here, mgmt-backend resolves them per workbench, so a second centris workbench gets the same DFC01 groups. would break as soon as second wb is added
```

```
is this a centris storage account? i cant check, make sure that it is correctly set
```

```
Kian Khalili (@kian-khalili) bzgl mgmt <-> wb peering: die braucht es immernoch, da mgmt-backend (im mgmt vnet) die DAP APIs (im wb vnet) über den privaten endpoint aufruft
```

```
Nein, alle services deployen unabhängig voneinander, also geht ein deploy auf dev immer durch, auch wenn ein anderer service evtl kaputt ist
```

```
Das normale merge to main bleibt unverändert bis auf etwas: Wenn man früher manuell mit workflow dispatch einen ci-*/cd-* ausgeführt hat, blieb dieser auf dev, bis das nächste mal dieser service auf main gebaut wurde.
Neu bleibt ein manueller deploy bis zum nächsten merge auf main (egal welcher service), danach wird dev wieder auf den stand von main gesetzt.
```

```
in den env.uris.hcl in der config:
ipt: dev
  locals {
  custom_domain        = "app.dev.dfly.ch"
  custom_api_domain    = "api.dev.dfly.ch"
  ...

swica prod:
locals {
  custom_domain = "dragonfly.swica.ch"
  ...

usw...
```

German, PR review comment on a finding (original):

```
Beim packaged deploy wird das publish vom Environment synchron im request abgewartet (bis 10 min pro Environment, nacheinander), mgmt und DAP laufen aber auf App Service, wo der request nach ca. 230s abbricht.

evtl bekommt der caller bei einem deploy auf Live mit Environment einen timeout, während der DAP evtl im hintergrund fertig wird und success schreibt, ohne export weiss er nicht, was passiert ist.
```

English, PR comment to the author (original):

```
We have three unrelated things called DataProductContributor:
- app role on the mgmt api, new in ths pr
- DPC group (Azure_DFLY_{Stage}_{Key}_DPC)
- onelake data access role on the draft outport lakehouses: gives the DPC group readwrite on all paths
This has caused some confusion for me when reading the docs and it would be easy to change atm. What do you think?
```

English, issue comment proposing a decision (original):

```
# Proposal: No new mechanism
No new mechanism (terraform, azure policy, runbook) should be added to DFLY because:
- Foundational CSPM is free and on by default. It already is turned on on both `ipt-dev` and `ipt-prod`.
- Customers will have their own requirements for CSPM
- TF managed CSPM would only cover `ipt-prod`, as `ipt-dev` has a manually created cloud foundation.
- In my opinion it is the responsibility of ipt to deliver a correctly-stanced product, which is why I don't believe we should force any CSPM onto customers as part of DFLY.
  - A runbook entry would mean it is assumed that all (future) DFLY customers will activate/modify Azure Defender as part of DFLY installation, which, as written above, should not be their responsibility

If the ipt team were to want advanced posture analysis (like the paid Defender CSPM), it should be activated and de-activated manually.

---

Aside this proposal, I am working on addressing the existing posture findings.
```

Note: one-sentence messages have no final period, longer ones do. None of them has a closing line.

## Improving this skill from feedback

When Fabio corrects text written with this skill ("shorter", "no re", "use itemize", "compare better", a rewrite of your draft), apply the correction to the draft first, then edit this file (`~/.claude/skills/my-style/SKILL.md`) so the next draft gets it right without being told:

- Generalize the correction into a rule and put it in the matching section above, merged with any existing rule it touches; don't append duplicates or contradicting rules.
- If he rewrites a draft himself, add his version as a real example and remove an older example it supersedes.
- Skip corrections that only concern one message's content.
- Mention the skill update in one short line after the draft.
