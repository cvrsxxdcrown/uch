reset
set encoding utf8
set terminal pngcairo size 800,800
set output "orbital_s.png"

P0(x) = 1
Y0(t) = sqrt(1/(4*pi))*abs(P0(cos(t)))

set parametric
set isosamples 60,60
set hidden3d
set view equal xyz
unset key

splot [0:pi][0:2*pi] \
Y0(u)*sin(u)*cos(v), \
Y0(u)*sin(u)*sin(v), \
Y0(u)*cos(u)

set output
