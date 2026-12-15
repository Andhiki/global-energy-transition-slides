LATEXMK ?= latexmk
MAIN    := slides
TEMPLATE := template
FLAGS   := -xelatex -interaction=nonstopmode -halt-on-error

.PHONY: all slides pdf template clean distclean

all: slides

slides pdf:
	$(LATEXMK) $(FLAGS) $(MAIN).tex

template:
	$(LATEXMK) $(FLAGS) $(TEMPLATE).tex

clean:
	$(LATEXMK) -c $(MAIN).tex
	$(LATEXMK) -c $(TEMPLATE).tex

distclean:
	$(LATEXMK) -C $(MAIN).tex
	$(LATEXMK) -C $(TEMPLATE).tex
