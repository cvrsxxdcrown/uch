reset
set encoding utf8

# 4.3 Потенциал диполя

M = 1
phi_d(x,y) = M*x/(x**2 + y**2)

set isosamples 300
set view map
set size square

set title "4.3 Потенциал диполя"
set xlabel "x"
set ylabel "y"

set palette rgbformulae 33,13,10
set cbrange [-2:2]

splot [-10:10][-10:10] phi_d(x,y) with pm3d

pause -1 "Ok"
