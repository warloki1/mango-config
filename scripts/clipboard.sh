#!/bin/bash
# ~/.local/bin/clipboard.sh

# Lista o histórico, substituindo o conteúdo binário de imagens por um rótulo
# e mantendo o ID (primeira coluna) para o decode.
list_items() {
    cliphist list | awk -F'\t' '
        $2 ~ /^\[\[ binary data/ { print $1 "\t[Imagem]" ; next }
        { print $0 }
    '
}

# Menu principal
choice=$(printf 'Copiar\nDeletar\nLimpar Tudo' | fuzzel --dmenu --prompt="Clipboard > ")

case "$choice" in
    Copiar)
        item=$(list_items | fuzzel --dmenu --with-nth 2 --prompt="Copiar > ")
        [ -n "$item" ] && printf '%s' "$item" | cliphist decode | wl-copy
        ;;
    Deletar)
        item=$(list_items | fuzzel --dmenu --with-nth 2 --prompt="Deletar > ")
        [ -n "$item" ] && printf '%s' "$item" | cliphist delete
        ;;
    "Limpar Tudo")
        confirm=$(printf 'Sim\nNão' | fuzzel --dmenu --prompt="Limpar todo o histórico? ")
        [ "$confirm" = "Sim" ] && cliphist wipe
        ;;
esac
