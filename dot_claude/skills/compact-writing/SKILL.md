---
name: compact-writing
description: Use whenever the user explicitly asks for a document, README, spec, runbook, report, or summary to be short, concise, compact, dense, "no fluff," "tight," "to the point," or trimmed — or asks Claude to rewrite/edit an existing piece of writing to cut length, padding, or wordiness. Also trigger on cues like "make this shorter," "less verbose," "just the essentials," or when the user pushes back on a Claude document as too long, padded, or repetitive. Covers standalone documents the user or their team will read later — READMEs, specs, runbooks, reports, summaries, postmortems — not inline code comments or ordinary chat replies. Produces writing where every sentence carries information the reader doesn't already have; the result can still be long if the underlying content is genuinely complex, but nothing in it is padding.
---

# Compact Writing

Write for a reader who already knows the domain and is scanning under time pressure. A sentence
earns its place only if it tells them something they don't already know from the heading, the
previous sentence, or plain context. Everything else is a tax on the reader's attention.

Compact does not mean short — it means dense. A doc covering eight steps with real prerequisites
and a teardown procedure is going to be long, and that's fine. The failure mode this skill fixes
isn't length, it's padding: sentences that exist to sound thorough rather than to say something.

## Cut these on sight

- **Restated headings.** Don't open a section by re-describing what the heading already says
  ("This section covers the prerequisites for running the module").
- **Preamble and meta-commentary.** "In this document, we will...", "It's important to note
  that...", "As mentioned above...". The reader is already reading the document; they don't need
  it announced.
- **Summaries that repeat the body.** "In summary...", "To recap...". If the doc is well
  structured, the reader can re-scan the headings — they don't need the content said twice.
- **Hedges that carry no information.** "generally speaking," "in most cases," "it should be
  noted that" — either the exception matters (state it as a fact) or it doesn't (drop it).
- **Padding transitions.** "Now let's move on to...", "Next, we'll look at...". A heading is
  already the transition.
- **Vague abstractions when a concrete detail is available.** "the configuration file" when you
  mean `config/prod/env.hcl`; "run the script" when you mean the exact command. Specifics are
  shorter than descriptions of specifics, and more useful.

## Do these instead

- **Prefer structure over prose for enumerable content.** Steps, prerequisites, options, and
  verification criteria go in numbered lists, bullets, or tables — not paragraphs stitched
  together with "additionally" and "furthermore."
- **State facts flatly, including warnings.** "Wrong issuer fails silently at creation" beats
  "It's worth noting that if you happen to use the wrong issuer, it could potentially fail
  silently." A caveat is still just a fact — write it like one.
- **Cross-reference instead of re-explaining.** If another doc already covers the _why_, link it
  and move on. Don't restate context that lives elsewhere.
- **Front-load the actionable part.** Put the command, the value, the decision first; put caveats
  and edge cases after, not woven into every clause.
- **Group related facts under one heading** rather than spreading them across paragraphs with
  connective tissue between them.

### Example transformation

**Before** (prose, padded):

> Before you can run this module, you'll need to make sure you already have a hub subscription
> set up, along with a management group for it. Note that the hub needs to already be associated
> into that management group beforehand — this module does not create either of these, so they
> must be provisioned manually ahead of time by an operator with the appropriate permissions.

**After** (compact, structured):

> **Prerequisites** (manual, pre-existing — this module creates neither):
>
> - Hub subscription, already associated into its management group

Same information. The hedges, the restated setup, and the passive "must be provisioned" are gone;
what's left is the fact and the one qualifier that matters.

## When editing an existing doc down

Work sentence by sentence, not by deleting at random — an arbitrary cut can leave the doc
incoherent. For each sentence: cut it if it adds nothing, merge it into a neighbor if it's a
fragment of the same point, or compress it into a bullet if it's one of several similar facts.

## Before finishing

Re-read every sentence and ask: _if I deleted this, would the reader lose information, or just a
transition?_ Delete the ones that are only transitions, throat-clearing, or restatement.
