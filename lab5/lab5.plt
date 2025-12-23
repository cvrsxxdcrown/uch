reset
set encoding utf8

set terminal pngcairo size 1000,900 enhanced font "Arial,14"
set output "lab5.png"

set title "Лабораторная работа №5, вариант 4\nИзолинии поля четырёх одинаковых зарядов"
set xlabel "x"
set ylabel "y"
set size square

set xrange [-4:4]
set yrange [-4:4]

set view map
set pm3d map
set dgrid3d 200,200
set palette rgb 33,13,10
set cbrange [0.7:5]

unset key
set grid

splot "lab5.dat" using 1:2:3
