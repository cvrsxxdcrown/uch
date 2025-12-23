reset
set encoding utf8

set terminal pngcairo size 1000,900 enhanced font "Arial,14"
set output "lab6.png"

set title "Лабораторная работа №6, вариант 4\nЭквипотенциали методом маркированных квадратов"

set xlabel "x"
set ylabel "y"
set size square

unset key
set palette rgbformulae 33,13,10

plot [-3:3][-3:3] "lab6.txt" using 1:2:3 with lines lw 2 lc palette z

pause -1
