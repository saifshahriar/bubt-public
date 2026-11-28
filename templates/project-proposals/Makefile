LATEXMK ?= latexmk
TARGET   := main
ENGINE   ?= -lualatex
FLAGS    := $(ENGINE) -interaction=nonstopmode -file-line-error -halt-on-error

WATCHEXEC ?= watchexec
# Source extensions that should trigger a rebuild: text sources plus images.
# SVG is intentionally absent; see the watch target.
WATCH_EXTS ?= tex,cls,sty,bib,png,jpg,jpeg,pdf
# Build outputs must never trigger a rebuild, or the loop never settles.
WATCH_IGNORE := -i $(TARGET).pdf -i '*.aux' -i '*.log' -i '*.out' \
                -i '*.fls' -i '*.fdb_latexmk' -i '*.toc' -i '*.synctex.gz'

RSVG ?= rsvg-convert

# Vector assets are authored as SVG and converted to PDF for \includegraphics.
# Only the SVG is tracked in git; the PDF is a derived artefact that is ignored.
# The build regenerates it only when it is missing (a fresh clone), never on a
# plain source edit, so watch keeps using one logo for the whole session.
SVG_ASSETS := $(wildcard assets/*.svg)
SVG_PDFS   := $(SVG_ASSETS:.svg=.pdf)

# SVG sources are excluded: they are inputs to `make logo`, not to the PDF.
ASSETS  := $(filter-out $(SVG_ASSETS),$(wildcard assets/*))
SOURCES := $(TARGET).tex bubtproposal.cls $(wildcard sections/*.tex) $(ASSETS)

.PHONY: all logo watch clean distclean

all: $(TARGET).pdf

# One-off: regenerate assets/*.pdf from assets/*.svg. Run by hand after editing
# an SVG. Deliberately a direct recipe rather than a pattern rule, so `make`
# never rebuilds the logo on its own.
logo:
	@test -n "$(SVG_ASSETS)" || { echo "no SVG assets in assets/"; exit 1; }
	@for f in $(SVG_ASSETS); do \
	  out="$${f%.svg}.pdf"; \
	  echo "$(RSVG) -f pdf -o $$out $$f"; \
	  $(RSVG) -f pdf -o "$$out" "$$f" || exit 1; \
	done

# The logo PDF is untracked, so generate it once if a fresh clone lacks it.
# An existing PDF is never touched, which is what keeps watch stable.
$(TARGET).pdf: $(SOURCES)
	@for f in $(SVG_ASSETS); do \
	  out="$${f%.svg}.pdf"; \
	  if [ ! -f "$$out" ]; then \
	    echo "$(RSVG) -f pdf -o $$out $$f"; \
	    $(RSVG) -f pdf -o "$$out" "$$f" || exit 1; \
	  fi; \
	done
	$(LATEXMK) $(FLAGS) $(TARGET).tex

# Rebuild on every source change. Runs once immediately, then watches.
# `svg` is deliberately absent from WATCH_EXTS: editing an SVG must not
# regenerate the logo mid-session. Run `make logo` to pick up SVG changes.
watch:
	$(WATCHEXEC) -e $(WATCH_EXTS) $(WATCH_IGNORE) \
	  --on-busy-update=queue \
	  $(MAKE) --no-print-directory all

clean:
	$(LATEXMK) -c $(TARGET).tex
	rm -f sections/*.aux

distclean:
	$(LATEXMK) -C $(TARGET).tex
