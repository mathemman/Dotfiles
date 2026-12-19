# NeoVim Configuration Cheatsheet

This file will serve as a quick-reference guide in this configuration's key mappings. It
tries to follow a similar mapping style to VSCode in its own way.

While `init.lua` is fairly commented, this file can provide a quick lookup in case it is
needed.

From this point on in the document, the `<leader>` key is the Space (' ') button. The plus
sign (`+`) is used to define sequential use of the keys defined and is not actually
mapping that key. If at some point it is, we will define it otherwise. Assume that most
combination can be used in 'Normal' mode unless otherwise stated. 

### Buffers

| Action | Mapping |
| --- | --- |
| Save buffer | `<leader> + s` |
| Quit buffer | `<leader> + q` |
| Open new buffer | `<leader + o` |
| Open new vertical buffer | `<leader> + d` |
| Open new horizontal buffer | `<leader> + Shift + d` |
| Delete current buffer | `<leader> + w` |
| Focus to first buffer | `<leader> + a` |
| Focus to last buffer | `<leader> + e` |

### Windows

| Action | Mapping |
| --- | --- |
| Jump to left window | `<leader> + h` |
| Jump to right window | `<leader> + l` |
| Jump to upper window | `<leader> + k` |
| Jump to lower window | `<leader> + j` |
| Iterate windows | `<leader> + Tab` |
| Increase window height | `Shift + Up` |
| Decrease window height | `Shift + Down` |
| Increase window width | `Shift + Right` |
| Decrease window width | `Shift + Left` |
| Equalize open windows | `<leader> + w + e` |

### Filetree

| Action | Mapping |
| --- | --- |
| Toggle filetree | `<leader> + b` |
| Focus on filetree | `<leader> + r` |
| More filetree commands | `g + ?` |

### Terminal

| Action | Mapping |
| --- | --- |
| Create horizontal terminal (current buffer path) | `<leader> + t + h` |
| Create vertical terminal (current buffer path) | `<leader> + t + v` |
| Kill open terminal (requires focus on terminal) | `<leader> + t + k` |
| Escape from terminal to normal mode (requires terminal mode first) | `Esc` |

### Telescope

| Action | Mapping |
| --- | --- |
| Find files | `<leader> + f + f` |
| Find words in files | `<leader> + f + g` |
| Find buffers | `<leader> + f + b` |
| Find previously opened files | `<leader> + f + r` |
