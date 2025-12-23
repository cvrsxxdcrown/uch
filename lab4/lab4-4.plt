reset
set encoding utf8

# 4.4 Линии тока диполя

M = 1
phi(x,y) = M*x/(x**2 + y**2)

Ex(x,y) = (x**2 - y**2)/(x**2 + y**2)**2
Ey(x,y) = (2*x*y)/(x**2 + y**2)**2

set samples 40
set isosamples 40
set size square
set view map

set title "4.4 Линии тока и эквипотенциалы диполя"
set xlabel "x"
set ylabel "y"

unset key
set contour base
set cntrparam levels 15

splot [-10:10][-10:10] \
      phi(x,y) with lines lw 1, \
      '+' using 1:2:(Ex($1,$2)):(Ey($1,$2)) with vectors head filled lw 1

pause -1 "Ok"
