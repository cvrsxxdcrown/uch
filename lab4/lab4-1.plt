reset
set encoding utf8

phi(x,y) = log(sqrt(x**2 + y**2))

set isosamples 50
splot phi(x,y)
pause -1 "Ok"

set contour both
replot
pause -1 "Ok"

set isosamples 100
replot
pause -1 "Ok"

unset surface
replot
pause -1 "Ok"

set view map
replot
pause -1 "Ok"

set key outside
set size square
replot
pause -1 "Ok"

set table "lab4.dat"
replot
unset table

# Диполь
reset
set encoding utf8

M = 1
phi_d(x,y) = M*x/(x**2 + y**2)

set contour both
set cntrparam levels incremental -2,0.2,2
set isosamples 200
unset surface
set view map
set size square

splot [-10:10][-10:10] phi_d(x,y)
pause -1 "Ok"
