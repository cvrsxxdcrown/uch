reset
set encoding utf8
set grid

set title "Задание 3. Поверхность по табличным данным"
set xlabel "x"
set ylabel "y"
set zlabel "z"

set dgrid3d 10,10
set hidden3d
set pm3d
set view 60,30

splot 'data3d.dat' using 1:2:3 with pm3d

pause -1 "Enter"
