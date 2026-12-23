# Makes the picture in the README: shot examples/demo.tape

Output examples/demo.gif

Set Shell bash
Set Theme "Catppuccin Mocha"
Set FontSize 24
Set Width 1000
Set Height 560
Set Padding 30
Set Margin 24
Set MarginFill "#8c1c2f"
Set WindowBar Colorful
Set BorderRadius 10
Set TypingSpeed 45ms

Hide
Type `swatch() { for i in 1 2 3 4 5 6; do printf "\e[4${i}m    \e[0m \e[1;3${i}m%s\e[0m " "$1"; done; echo; }`
Enter
Type `bar() { b=; for i in $(seq 5 5 100); do b+=█; printf "\r%3d%% \e[31m%s\e[0m" $i "$b"; sleep 0.05; done; echo; }`
Enter
Type "clear"
Enter
Sleep 300ms
Show

Sleep 500ms
Type "# Bloodshot plays VHS tapes, in Blood."
Sleep 700ms
Enter
Type "swatch ink"
Sleep 300ms
Enter
Sleep 800ms
Type "bar"
Enter
Wait
Sleep 500ms
Type "printf '╭───────────╮\n│ 漢字 é 🩸 │\n╰───────────╯\n'"
Sleep 300ms
Enter
Sleep 3s
