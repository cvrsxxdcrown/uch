reset
set encoding utf8

set terminal svg enhanced size 800,800
set output "lab4-2.svg"

set title "4.2 Потенциал точечного источника"
set size square
set view map
set grid

phi(x,y) = log(sqrt(x**2 + y**2))

set isosamples 200
set cbrange [-2:3]

set palette defined ( \
 -2 "black", \
 -1 "blue", \
  0 "green", \
  1 "yellow", \
  2 "red" )

splot [-10:10][-10:10] phi(x,y) with pm3d, \
      "lab4.dat" with lines notitle

unset output
set terminal qt
pause -1 "Ok"
