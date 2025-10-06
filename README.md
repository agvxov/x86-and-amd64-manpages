# x86 and amd64 instruction reference manpages
> Pipeline to generate manpages from Félix Cloutier's HTML instruction reference.

## "I'm only here for the rendered pages!"
For those who wish not to generate their own pages,
I maintain a ready-made archive:
[https://anon.xolatile.top/x86\_and\_amd64\_instruction\_reference\_manpages.tar.gz](https://anon.xolatile.top/x86_and_amd64_instruction_reference_manpages.tar.gz).

Alternatively you could add my overlay to install using emerge:
[https://bis64wqhh3louusbd45iyj76kmn4rzw5ysawyan5bkxwyzihj67c5lid.onion/anon/agvxov-overlay.git](https://bis64wqhh3louusbd45iyj76kmn4rzw5ysawyan5bkxwyzihj67c5lid.onion/anon/agvxov-overlay.git)

## Dependencies
You may swap out the following to equivalents within `main.sh`.
* an instruction reference mirror (default: [https://www.felixcloutier.com/x86/](https://www.felixcloutier.com/x86/))
* html to markdown converter (default: `html-to-markdown`, [https://pypi.org/project/html-to-markdown/](https://pypi.org/project/html-to-markdown/))
* markdown to groff (man) converter (default: `ts-md2man`, [https://github.com/agvxov/ts-md2man/](https://github.com/agvxov/ts-md2man/); alternative: `go-md2man`, [https://pkg.go.dev/github.com/cpuguy83/go-md2man/v2](https://pkg.go.dev/github.com/cpuguy83/go-md2man/v2))

## Alternatives
[https://github.com/ttmo-O/x86-manpages](https://github.com/ttmo-O/x86-manpages).
This repo performs the same task.
However:
* it doesn't handle downloading
* converts html to markdown using a sloppy bash script
* duplicates identical pages
