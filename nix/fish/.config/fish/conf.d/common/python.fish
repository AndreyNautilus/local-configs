# Disable built-in venv prompt, rely on fish theme
set -x VIRTUAL_ENV_DISABLE_PROMPT 1


function abbr_python_venv --description "create (optionally) and activate venv"
    set INITIAL_REPO_DIR (__git_parent_worktree_path)
    if test -z "$INITIAL_REPO_DIR" -o "$INITIAL_REPO_DIR" = "$PWD"
        set INITIAL_REPO_DIR "."
    end
    set VENV_HOME "$INITIAL_REPO_DIR/.venv"
    if test -d "$VENV_HOME"
        echo ". $VENV_HOME/bin/activate.fish"
    else
        echo "python3 -m venv $VENV_HOME && . $VENV_HOME/bin/activate.fish"
    end
end
abbr -a venv --function abbr_python_venv
