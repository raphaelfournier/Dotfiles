#!/usr/bin/env bash

# Nom de la session : répertoire courant
SESSION="tex"

# Évite de créer une nouvelle session si on est déjà dans tmux
if [ -n "$TMUX" ]; then
    echo "Déjà dans tmux."
    exit 1
fi

# Premier onglet : vim
tmux new-session -d -s "$SESSION" -n vim

# Si un fichier est fourni, on l'ouvre dans vim
if [ -n "$1" ]; then
    tmux send-keys -t "$SESSION:vim" "vim \"$1\"" C-m
fi

# Deuxième onglet : make
tmux new-window -t "$SESSION" -n make

# Troisième onglet : pdf
tmux new-window -t "$SESSION" -n pdf

# Quatrième onglet : shell (nom par défaut)
tmux new-window -t "$SESSION" -n zsh

# Se positionner sur vim
tmux select-window -t "$SESSION:vim"

# Attacher la session
tmux attach-session -t "$SESSION"

