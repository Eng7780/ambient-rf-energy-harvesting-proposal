# Build this project with XeLaTeX and rerun automatically until references,
# contents, lists, and page numbers are stable.
$pdf_mode = 5;
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$max_repeat = 8;
$clean_ext .= ' bcf run.xml nav snm xdv';
