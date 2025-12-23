reset
set encoding utf8

set terminal pngcairo size 1000,900 enhanced font "Arial,14"
set output "lab7.png"

set title "Лабораторная работа №7, вариант 4\nСиловые линии электрического поля"
set xlabel "x"
set ylabel "y"

set size square
set xrange [-3:3]
set yrange [-3:3]

unset key
set grid

plot "lab7.dat" with lines lw 2 lc rgb "blue"
