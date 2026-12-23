# Bloodshot

Records terminal sessions from [VHS](https://github.com/charmbracelet/vhs) `.tape` files, written in
[Blood](https://github.com/anomalyco/blood). The command is `shot`.

![A terminal in which commands are typed and run](examples/demo.gif)

That is [`examples/demo.tape`](examples/demo.tape). To make it again:

```sh
./shot examples/demo.tape
```

`shot` runs the tape's commands in a real shell on a pseudo-terminal, emulates the terminal, draws it,
and has FFmpeg make the video. **A tape runs with your permissions, so read one before you play it.**

## Build

You need Blood 0.0.19, Pango (which brings Cairo and HarfBuzz) and FFmpeg:

```sh
brew install pango ffmpeg
blood build bloodshot.main -o shot
```

Homebrew may cause linker warnings about the macOS version its libraries were built for. They are harmless.

## Use

```sh
shot demo.tape                  # run a tape
shot demo.tape -o other.mp4     # write this instead of the tape's videos
shot < demo.tape                # read it from standard input
shot new demo                   # start a new demo.tape
shot validate *.tape            # check tapes without running them
shot themes                     # list the 348 themes
```

A tape is a list of commands, one after the other:

```elixir
Output demo.gif                 # also .mp4, .webm, a directory/ of frames, or .txt
Set FontSize 28
Set Width 1000
Set Height 400
Set Theme "Dracula"

Hide                            # set up without showing it
Type "cd $(mktemp -d); clear" Enter
Show

Type "sleep 1; echo done" Enter
Wait+Screen /(?m)^done/         # or until the prompt is back: Wait
Screenshot done.png
Sleep 2s
```

The [VHS README](https://github.com/charmbracelet/vhs#vhs-command-reference) describes every command
and setting. With `Output golden.txt`, a tape can also serve as a test of a command-line program.

## Compatibility

All commands and settings of VHS 2.0.1 are there, and a tape gets the same grid, size and key presses.
What differs:

- There is no `record`, `serve`, `publish` or `man`.
- `shot` stops with an error where VHS carries on: if the shell or the `MarginFill` image is missing,
  or if a number makes no sense, as in `Set Framerate 0`.
- Characters missing from the chosen font can come from a different fallback font.
- After a program resets the cursor style (`CSI 0 SP q`), the cursor no longer blinks.
- Only macOS has been tested, with bash and zsh. The other shells of VHS are set up the same way but
  untried. On Linux it should build, but nobody has tried. Windows is not supported.

## Test

```sh
blood test
```

The tests need bash and FFmpeg. They only run commands of their own, in a temporary directory.

## Licence

[MIT](LICENSE). Bloodshot is a port of VHS, by Charmbracelet, and is not affiliated with them. See
[THIRD_PARTY.md](THIRD_PARTY.md) for what else it builds on, and [THEME_CREDITS.md](THEME_CREDITS.md)
for the authors of the themes.
