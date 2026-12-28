function __git_parent_worktree_path --description "path to folder containing the original clone of the repo"
    # Returns a path to the main clone of the repo.
    # - cwd is not a git repo => empty string
    # - cwd is a cloned git repo => repo root
    # - cwd is a worktree => path to the original clone
    set INITIAL_REPO_DIR (git worktree list --porcelain 2>/dev/null | sed -n '1s/^worktree //p')
    if test -n "$INITIAL_REPO_DIR"
        if test grealpath >/dev/null
            # for macos only
            echo (grealpath --relative-to=(pwd) $INITIAL_REPO_DIR)
        else
            echo $INITIAL_REPO_DIR
        end
    else
        echo $INITIAL_REPO_DIR
    end
end
