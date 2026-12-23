# Third-party notices

## VHS

Bloodshot is a port of [VHS](https://github.com/charmbracelet/vhs) by Charmbracelet, as of commit
`7952ba1889d6a4349a1e70f4d5c2d00d731dad7a` (v2.0.1). The tape language and its messages, the settings
and their defaults, the cell metrics, the drawing rules, the window bars and the FFmpeg filters follow
its source. It is under the MIT licence; its copyright notice is in [LICENSE](LICENSE). The themes come
from its `themes.json`, whose authors are in [THEME_CREDITS.md](THEME_CREDITS.md).

## xterm.js

The shapes of box drawing characters, block elements and powerline symbols in `src/glyph_table.blood`
and `src/shapes.blood` are those of [xterm.js](https://github.com/xtermjs/xterm.js), by way of VHS.

> Copyright (c) 2017-2019, The xterm.js authors (https://github.com/xtermjs/xterm.js)
> Copyright (c) 2014-2016, SourceLair Private Company (https://www.sourcelair.com)
> Copyright (c) 2012-2013, Christopher Jeffrey (https://github.com/chjj/)
>
> Permission is hereby granted, free of charge, to any person obtaining a copy
> of this software and associated documentation files (the "Software"), to deal
> in the Software without restriction, including without limitation the rights
> to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
> copies of the Software, and to permit persons to whom the Software is
> furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in
> all copies or substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
> AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
> LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
> OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
> THE SOFTWARE.

## Libraries

The `pty`, `vt`, `regex` and `image` packages of [Blood](https://github.com/anomalyco/blood) (MIT,
Copyright (c) 2026 Anomaly) are built into `shot`. Pango (LGPL), Cairo (LGPL or MPL), HarfBuzz (MIT)
and libssh (LGPL) are linked dynamically, and FFmpeg is run as a separate program. None of these five are
distributed here.
