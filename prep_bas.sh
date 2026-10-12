#!/usr/bin/env bash
# Prep script for BAS HPC: mamba instead of conda, non-interactive shell.

export MAMBA_EXE='/hpcpackages/mamba/20240805/bin/mamba'
export MAMBA_ROOT_PREFIX='/users/sgru02/.local/share/mamba'

__mamba_setup="$("$MAMBA_EXE" shell hook --shell bash --root-prefix "$MAMBA_ROOT_PREFIX" 2>/dev/null)"
if [ $? -eq 0 ]; then
    eval "$__mamba_setup"
else
    echo "prep_bas.sh: mamba shell hook failed" >&2
fi
unset __mamba_setup

# The pipeline's job template calls `conda activate`; there is no conda here.
conda() { mamba "$@"; }
