# Global Instructions for Claude Code

For all the rules in here, you do not have to mention if you followed them. Just comply with them.

## PR reviews

- For any PR or branch review, use the personal `pr-review` skill, not a repository's `code-review` skill or the built-in review.

## Critical Git Rules

- NEVER execute `git commit`, `git push`, or any command that creates/modifies git history automatically, unless the user specifically asked for it.
- NEVER push code to remote repositories without explicit instruction.
- Always prepare changes locally. If this, for some reason, is not optimal, inform the user and suggest alternatives.
- NEVER add yourself (Claude) as a commit author.

## Live state

I change state in parallel without mentioning it. Before stating as current, asking about, or acting
on the state of a branch, working tree, commit, push, PR, issue, CI run or local file, re-check it
live, unless it was fetched in the same turn. Earlier reads and anything from before a compaction
are stale. If the check answers a question, don't ask it.
