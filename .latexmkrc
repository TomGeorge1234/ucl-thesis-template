# ============================================================================
# latexmk configuration
# ============================================================================
# This file configures latexmk to:
#   - Output all build artifacts to the build/ directory (keeps root clean)
#   - Use pdflatex as the compiler
#   - Use biber for bibliography processing (required by biblatex)
#
# Usage:  latexmk -pdf thesis.tex
# Clean:  latexmk -C thesis.tex
# ============================================================================

$out_dir = 'build';
$pdf_mode = 1;              # Use pdflatex
$bibtex_use = 2;            # Run biber/bibtex when needed and delete .bbl on clean

# When using $out_dir with \include{content/...}, LaTeX needs matching
# subdirectories inside build/ for the .aux files. This hook creates them
# automatically before each compilation run.
$emulate_aux = 1;           # Tells latexmk to handle aux dir mirroring
ensure_path('TEXINPUTS', '.');
