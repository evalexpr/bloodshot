# Makes the picture in the README. Run it from the top of the repository, after building:
#
#     ./shot examples/demo.tape

Output examples/demo.gif

Set Shell bash
Set Theme "Catppuccin Mocha"
Set FontSize 24
Set Width 1000
Set Height 690
Set Padding 30
Set Margin 24
Set MarginFill "#ed2645"
Set WindowBar Colorful
Set BorderRadius 10
Set TypingSpeed 45ms

# Work in a temporary directory, with a tape to play and a program for it to run.
Hide
Type@1ms `PATH="$PWD:$PATH"; d=$(mktemp -d); cd "$d"`
Enter
Type@1ms `printf '%s\n' 'Output hello.gif' 'Set FontSize 32' '' 'Type "echo Hello, tape!"' 'Enter' 'Sleep 1s' > hello.tape`
Enter
Type@1ms `rainbow() { for i in 1 2 3 4 5 6; do printf "\e[4${i}m   \e[0m \e[1;3${i}m%s\e[0m " "$1"; done; echo; }`
Enter
Type "clear"
Enter
Sleep 300ms
Show

Sleep 500ms
Type "cat hello.tape"
Sleep 300ms
Enter
Sleep 1.5s
Type "shot hello.tape"
Sleep 300ms
Enter
Wait@30s
Sleep 1.5s
Type "rainbow 漢字"
Sleep 300ms
Enter
Sleep 3s

Hide
Type@1ms `cd /; rm -r "$d"`
Enter
Wait
