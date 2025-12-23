reset
set encoding utf8
set grid

set title "Задание 4. Поверхность по матрице"
set hidden3d
set pm3d
set view 0,0

splot 'matrix.dat' matrix with pm3d

pause -1 "Enter"
