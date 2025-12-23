reset
set encoding utf8

set terminal svg enhanced mouse standalone
set output "atmosphere.svg"

mu = 0.029
g = 9.81
R = 8.31

p(z,T) = exp(-mu*g*z*1000/(R*T))

set title "Зависимость атмосферного давления от высоты"
set xlabel "z, км"
set ylabel "p/p₀"

set logscale y
set format y "10^{%L}"
set grid

plot [0:100] \
p(x,200) title "T=200 K" lw 2, \
p(x,300) title "T=300 K" lw 2, \
p(x,400) title "T=400 K" lw 2

set output
