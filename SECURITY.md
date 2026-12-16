If you discover a security issue in this repo, please submit it through the [GitHub Security Bug Bounty](https://hackerone.com/github)

Thanks for helping make GitHub Actions safe for everyone.
$ git fetch --quiet origin 10472f2a372d9028666fb7c7e7e50287944bd7a0 && git revert --no-edit 10472f2a372d9028666fb7c7e7e50287944bd7a0
CONFLICT (modify/delete): .github/workflows/basic-validation.yml deleted in HEAD and modified in parent of 10472f2 (Fix branch names in basic validation workflow).  Version parent of 10472f2 (Fix branch names in basic validation workflow) of .github/workflows/basic-validation.yml left in tree.
error: could not revert 10472f2... Fix branch names in basic validation workflow
hint: After resolving the conflicts, mark them with
hint: "git add/rm <pathspec>", then run
hint: "git revert --continue".
hint: You can instead skip this commit with "git revert --skip".
hint: To abort and get back to the state before "git revert",
hint: run "git revert --abort".
hint: Disable this message with "git config set advice.mergeConflict false"
<shellId: 3 completed with exit code 1>
