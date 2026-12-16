# Tmux Shortcuts

## Copy & Buffers

`Prefix`+`[`: Enter copy mode

| Command                 | Description                                                            |
| :---------------------- | :--------------------------------------------------------------------- |
| Prefix [                | Enter copy mode                                                        |
| hjkl                    | Move around in copy mode                                               |
| enter                   | Leave copy mode                                                        |
| &lt;C-b&gt;             | Move up one page                                                       |
| &lt;C-f&gt;             | Move down one page                                                     |
| g                       | Move to the top of the buffer's history                                |
| G                       | Move to the bottom of the buffer's history                             |
| ?                       | Search through buffer (first occurrence) / `/` = Last occurrence       |
| Space                   | Start selecting text in Copy mode                                      |
| Prefix ]                | Paste content                                                          |
| Prefix : capture-pane   | Enter command mode and capture the visible content of the current pane |
| Prefix : choose-buffers | Shows all buffers and you can select which one you want to paste       |

## Window/Pane Management

| Command              | Description                                                          |
| :------------------- | :------------------------------------------------------------------- |
| Prefix !             | Pop-out pane                                                         |
| join-pane -s panes:1 | Take window 1 from the panes session and join it with current window |
| Prefix z             | Zoom current pane                                                    |

## Sessions

| Command    | Description                               |
| :--------- | :---------------------------------------- |
| Prefix (/) | Use ( or ) to move to a different session |
