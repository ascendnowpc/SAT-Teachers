# Going live: 0124, 0125, 0126

- `build124.py`: builds the three migrations from the drafts, and small parts for the live database.
- `part_loader.sql`: the function each part starts with. It checks every question's checksum and skips one that was copied wrongly.
- `compare.sql`: run on both live and local; the results must match.
