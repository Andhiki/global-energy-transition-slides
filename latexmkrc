# latexmk configuration for the UGM Beamer template.
# Build with `latexmk` (or `make`); clean with `latexmk -c` (or `make clean`).
@default_files = ('slides.tex');
$pdf_mode = 5;                 # XeLaTeX (required by fontspec + Gama Sans)
$pdf_previewer = '';           # never launch a PDF viewer from the build
$clean_ext = 'nav snm vrb sbm xdv';
ensure_path('TEXINPUTS', './themes//');
