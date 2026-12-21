# vim:number
include ./guidednotes/Makefile

.PHONY: all clean

.DEFAULT_GOAL := all
all: main-final.pdf slides-final.pdf polls-final.pdf

clean:
	@latexmk -C -silent -rc-report- -jobname=final >/dev/null
	@latexmk -C -silent -rc-report- -jobname=draft >/dev/null
	@latexmk -C -silent -rc-report- >/dev/null
	@cd lessons && latexmk -C -silent -rc-report- >/dev/null
	@cd exercises && latexmk -C -silent -rc-report- >/dev/null
	rm -rf .aux lessons/.aux exercises/.aux build
