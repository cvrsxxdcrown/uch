reset
set encoding utf8
set grid

set title "Задание 1. Табличные данные (вариант 4)"
set xlabel "x"
set ylabel "y"

plot \
'data2d.dat' index 3 using 1:2 with lines title "y(x)", \
'data2d.dat' index 3 every 10 using 1:2 with points pt 7 ps 1.2 title "каждая 10-я точка", \
'data2d.dat' index 3 using 1:(abs($2)) with lines title "|y(x)|", \
'data2d.dat' index 3 every 10 using 1:2 smooth bezier title "кривая Безье"

pause -1 "Enter"
