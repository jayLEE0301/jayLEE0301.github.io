# CV builder

LaTeX source (Awesome-CV template) for `data/sjlee_CV_final.pdf`, the CV linked from the homepage.

- `cv.tex`: header, personal info, and the order of sections
- `cv/*.tex`: one file per section (education, work experience, publications, projects, teaching, honors, committees)

## Update the CV

1. Edit the files under `cv/` (or the section order in `cv.tex`).
2. Run `./cv_builder/build.sh`. It builds the PDF and replaces `data/sjlee_CV_final.pdf`.
3. Commit and push; GitHub Pages serves the new PDF.

Requires [tectonic](https://tectonic-typesetting.github.io/) (`brew install tectonic`), or a full TeX Live install with `latexmk` and `xelatex`.
