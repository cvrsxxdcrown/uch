reset
set encoding utf8
set grid

# Задание 2. Аппроксимация экспериментальных данных (вариант 4)

$data << EOD
1 7.5
2 6.2
3 5.5
4 3.5
5 3.0
EOD

f(x) = a*x + b
fit f(x) $data via a,b

set title "Задание 2. Аппроксимация МНК"
set xlabel "x"
set ylabel "y"
set key outside

plot [0:6] \
$data using 1:2 with points pt 7 ps 1.5 title "экспериментальные данные", \
f(x) with lines lw 2 title sprintf("y = %.2fx %+ .2f", a, b)

pause -1 "Enter"
