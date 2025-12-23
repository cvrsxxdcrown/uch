reset
set encoding utf8

set terminal cairolatex pdf
set output "lab3-2.tex"

set title "$y=\sin x$"
set xlabel "$x$"
set ylabel "$y$"
set key top right

plot [-2*pi:2*pi] sin(x) lw 2 title "$\sin x$"

set output
set terminal qt
