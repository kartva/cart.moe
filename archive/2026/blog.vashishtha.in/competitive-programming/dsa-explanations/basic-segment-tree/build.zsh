#!/bin/zsh

if test ! -f "segtree-change-diagram-social.checksum" || ! md5sum -c "segtree-change-diagram-social.checksum" < "segtree-change-diagram.tex" &> /dev/null ; then
	echo "generating socials preview..."
	pdflatex segtree-change-diagram.tex -quiet || (echo "pdflatex failed"; return 1) && \
	convert -density 500 -background white -alpha background -alpha off segtree-change-diagram.pdf -background white -crop 1200x950+1520+500 segtree-change-diagram.png || (echo "convert failed"; return 1) && \
	md5sum "segtree-change-diagram.tex" > "segtree-change-diagram-social.checksum" || (echo "FAILED to update file checksum"; return 1)
fi