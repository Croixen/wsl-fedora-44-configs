if status is-interactive
    # Commands to run in interactive sessions can go here
    set -gx PYENV_ROOT "$HOME/.pyenv"

    if test -d $PYENV_ROOT/bin
        fish_add_path $PYENV_ROOT/bin
    end

    pyenv init - | source
    status --is-interactive; and pyenv virtualenv-init - | source
end

# uv
fish_add_path "/home/mihaly/.local/bin"
