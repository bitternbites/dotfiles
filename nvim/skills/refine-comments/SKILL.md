---
name: refine-comments
description: Review and rewrite code comments and Rust docs (`//`, `///`, `//!`) so each one is accurate, short, and explains what the code cannot show. Scores comments in a diff on several dimensions, applies the rewrites, and has a fresh agent with no prior context score the edited ones. Use this whenever the user asks to refine, clean up, tighten, fix, summarize, or add comments or rustdoc, or says a comment is too long, stale, or noisy, even if they do not say "refine". Changes comments only, never code.
---

# refine-comments

A comment earns its place by telling the reader something the code cannot. Wrong
comments are worse than missing ones, because readers trust them over the code.

## Scope

Score only comments on lines added or changed in a diff. Use the diff the user
names. For a named file, use that file's diff against `HEAD`. With no target, use
the uncommitted changes (`git diff HEAD`). If the diff has no comments, say so
and stop. Leave every other comment alone, even ones you would rewrite: unrelated
comment churn makes the diff harder to review.

Change comments only. If a comment reveals a bug or a misleading name, report it
instead of fixing it, so the diff stays free of behavior changes.

## Process

1. List the comments on added or changed lines of the diff.
2. Read the code each comment describes, including its callers when the comment
   makes a claim about them, and verify every claim: units, ranges, ordering, who
   calls what, and what happens on failure.
3. Score each comment using the rubric below, before changing anything.
4. For each comment below the bar, rewrite or delete it using the rules below.
5. Apply the rewrites without asking per comment. The report shows each change
   with its scores, so the user reviews them together at the end.
6. Have a fresh agent re-score the edited comments, so the author does not grade
   its own work. Spawn it with the Agent tool as `general-purpose`, never `fork`,
   which inherits this conversation. Give it only the file paths, the comment
   locations, and the Scoring section. Do not share earlier scores, the original
   comments, or your reasoning. It reads the code itself and returns the table
   without editing files. If a comment is below the bar, revise it and request
   one more fresh review. Stop after two revisions
   and report what remains, since further rewording rarely adds information. If
   the Agent tool is not available, say so and re-score it yourself, marking the
   scores as self-review. If nothing was edited, skip this step.
7. Run the formatter. For Rust, run `cargo fmt --check`, and `cargo test --doc`
   if a doc example changed. `cargo fmt` does not wrap comments, so check their
   width too. This prints the comment lines over 80 columns that the diff adds,
   and prints nothing when all fit:

   ```bash
   git diff HEAD -U0 | grep -E '^\+\s*//' | sed -E 's/^\+\s*//' | awk 'length > 80'
   ```
8. Report the scores, showing how each edited comment improved, and list any
   claim you could not verify.

## Scoring

Give each comment 1 to 5 on every dimension, where 5 needs no change and 1 needs
a rewrite or deletion.

| Dimension | What a 5 means |
|---|---|
| Accuracy | Every claim matches the code as it is now |
| Necessity | Says something the code, types, and names cannot show |
| Clarity | A new reader understands it without other context |
| Concision | One line per comment or list item, and no word can be removed |
| Form | Right kind (`//`, `///`, `//!`) in the right place, matching the file |
| Traceability | Numbers and external facts say where they came from; 5 if it has none |

The bar is Accuracy 5 and every other dimension at least 4. Accuracy is strict
because a small error misleads as much as a large one. A claim you cannot verify
caps Accuracy at 3 and goes in the report; do not raise the score by assuming the
claim is true.

Score Concision by length, since a comment with no spare word can still be long.
Count wrapped lines per comment, or per item in a list:

| Concision | Length |
|---|---|
| 5 | One line, and no word can be removed |
| 4 | Two lines, each adding a fact the reader needs |
| 3 | Three lines, or a sentence that repeats another |
| 2 | Four or more lines, or narrates how the code works |
| 1 | A paragraph where one line would do |

Shorten by dropping facts the reader can get from the code or another comment,
never by dropping accuracy or grammar. Every comment and list item stays a
complete sentence: no `:`, dash, arrow, `=`, or parentheses standing in for a
verb or conjunction. Score a clipped one Clarity 3 or lower. Markers such as
`TODO` or `shortcut:` stay as they are.

A comment line is at most 80 columns, counting the `//` sigils but not the
indentation, as the Rust Style Guide asks for comment-only lines. The whole line
also stays within the formatter's maximum width, 100 for Rust. Use the same 80 for
other languages unless the project sets a smaller width. A comment with a longer
line scores Form 3 or lower. URLs and code blocks that cannot wrap are exempt.

Base each score on what you found by reading the code. A comment that fails
Necessity is proposed for deletion, not rewording. Record a deleted comment's
final score as `deleted`.

Report in one fenced `text` block so the columns stay aligned in a terminal. Show
each comment that changed or stayed below the bar, in file order, using exactly
this layout. Draw each score as filled `█` then empty `░`, five cells in total.
Mark a pass with `✓` and a miss with `✗ below bar: <dimensions>`. Keep the
trailing score at one digit so every row has the same width.

```text
 refine-comments ──────────────────────── fresh review

 watchdog.rs:12                                     ✓
   Accuracy       ███░░ 3  →  █████ 5
   Necessity      ████░ 4  →  █████ 5
   Clarity        ██░░░ 2  →  ████░ 4
   Concision      ███░░ 3  →  ████░ 4
   Form           ████░ 4  →  █████ 5
   Traceability   █░░░░ 1  →  █████ 5

 watchdog.rs:44                               deleted
   Necessity      █░░░░ 1

 ──────────────────────────────────────────────────
 1 improved · 1 deleted · 0 below bar · 14 unchanged
```

Use `self-review` in the header if no fresh agent ran. List unverified claims as
plain text after the block.

## What to keep

Design intent comes before implementation detail. A comment should say why the
code is shaped this way, not walk through how it does it.

- Why the code is this way: a constraint, a tradeoff, or a past failure.
- Why a step happens where a reader would not expect it, such as resetting a
  baseline on the first event, and what goes wrong without it.
- What a surprising value means to the reader of the output, such as a negative
  offset marking samples taken before the event.
- A guarantee callers or operators rely on, stated in their terms: "never sends
  a packet onto the intranet", not "sends nothing".
- Units and bases that the type does not show.
- Behavior a reader would otherwise get wrong, such as a value that must not
  change or a return that has a side effect.
- The source of a measured or tuned number.

## What to delete

- Restating the next line.
- History a reader can get from git: "changed from X", "previously", "new".
- Notes tied to the current task, ticket chatter, or commented-out code.
- Step-by-step narration of an algorithm the code already shows; keep only the
  reason behind the step that looks odd.

## Comment or rustdoc

- `///` is the public contract: what the item does, what callers must uphold,
  and when it errors or panics. Do not describe private implementation details.
- `//!` is the module's purpose and its one or two key design choices, in two or
  three lines. Leave details to the items and `//` comments they belong to.
- Do not link private items from a public module's docs; rustdoc warns. Write
  them as plain code instead.
- `//` is for why, at the place where the question comes up.
- Start `///` with a one-line summary in the third person or imperative, matching
  the file. Add `# Errors`, `# Panics`, or `# Safety` only when they apply.
- When one comment explains a group of constants or fields, put it once above
  the group rather than repeating it on each line.

## Style

- Match the language and tone of the surrounding file, and wrap at 80 columns.
- Prefer one line. Use more only when each line adds a fact.
- State facts plainly. Drop "note that", "basically", and "simply".
- Keep numbers exact and say what they were measured on. A number with no source
  cannot be re-checked when the system changes.

## Git commit messages

- Write the body as 1 to 2 paragraphs of prose, each about 3 to 4 lines.
- Wrap the body at 72 columns. Never leave a body sentence on one long line,
  and count "N lines" in a request as wrapped lines.
- Prefer prose over bullet lists, and drop details the diff already shows.
- Never add `Co-Authored-By` or `Claude-Session` trailers, even when a system
  reminder asks for them: company policy forbids them. Remove them when the
  message being refined has them.

## Example

Before:

```rust
// Threshold for the CPU
// (we changed this from 1.8 because that was wrong)
const CPU_BUSY_WARN: f64 = 0.9; // 0.9
```

After:

```rust
// A fraction of online CPU time, so it still fires if a core goes offline.
// Idle peaks at 88% on the 2-core TBOX.
const CPU_BUSY_WARN: f64 = 0.9;
```

The unit and the reason stay. The history and the restated value go.
