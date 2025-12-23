reset
set encoding utf8
set parametric
unset key
set size square

A1 = 1
A2 = 1
omega1 = 1
omega2 = 2
phi1 = 0
phi2 = 0

x(t) = A1*sin(omega1*t + phi1)
y(t) = A2*sin(omega2*t + phi2)

set terminal gif animate
set output "lissagu.gif"

unset border
unset tics

N = 60
k = 0

while (k < N) {
    plot x(t), y(t) lw 2 lc rgb "red"
    phi1 = phi1 + 2*pi/N
    k = k + 1
}

set output
set terminal qt
