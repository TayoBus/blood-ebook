This is a Blood package (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.
Run `blood check` and `blood test` after edits (both auto-sync disk).

`blood lint` must report 0 findings too.

The input is a stranger's file: every parser change needs a hostile
or malformed case in the matching `*_tests.blood`, failing first.

Release: bump `version` in `package.blood`, add to `CHANGELOG.md`,
commit, then `git tag -a vX.Y.Z -m vX.Y.Z` and push `main` with the
tag. Tags are permanent; ask before pushing one. Users pin the tag
and run `blood pkg lock`.
