# Boundaries drafts (live since 30 December 2026, migration 0125)

- `bou_raw.txt`: OnePrep's text exactly as sent.
- `bou_expl.txt`: our explanations.
- `bou_fix.py`: applies the corrections and checks the format. It writes `bou.txt` (the finished draft) and `bou_corr.txt` (the changes).
- `bou_checks.txt`: what was looked up for each question, and what was not.

To add questions, extend the first two files and the list in `bou_fix.py`, then run `python3 bou_fix.py`.
