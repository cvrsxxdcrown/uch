reset
set encoding utf8

# Лабораторная работа №1
# Построение аналитических функций
# Задание 1. Двумерные графики
# Вариант 4

set grid
set samples 500

# 1.1 Явное задание функции
set title "1.1 Синус"
set xlabel "x"
set ylabel "y"
unset xrange
unset yrange
plot sin(x) lc rgb "blue" lw 2
pause -1 "Enter"

# 1.2 Различные стили графиков
set title "1.2 Различные стили графиков"
unset xrange
unset yrange
plot sin(x) lc rgb "red" lw 3 title "sin(x)", \
     sin(x)/x lc rgb "blue" lw 2 dt 2 title "sin(x)/x", \
     sin(x**3/100) with points pt 5 ps 2 lc rgb "green" title "sin(x^3/100)"
pause -1 "Enter"

# 1.3 Параметрическое задание
set title "1.3 Параметрический график"
unset xrange
unset yrange
set parametric
set trange [0:2*pi/3]
set size ratio -1
plot sin(3*t), cos(3*t)
unset parametric
pause -1 "Enter"

# 1.4 Полярная система координат
set title "1.4 8-лепестковая роза"
unset xrange
unset yrange

set polar
set angles radians
set samples 2000

plot 3*sin(4*t)*sin(4*t)

unset polar
pause -1 "Enter"

# 1.5 Режим multiplot
set title "1.5 y = ln(1 + cos(x))"
unset xrange
unset yrange

set samples 3000
set yrange [-15:1]

set multiplot layout 1,3 margins 0.06,0.98,0.20,0.85 spacing 0.07,0.02

set xrange [0:10]
plot log(1+cos(x)) title "[0;10]"

set xrange [0:100]
plot log(1+cos(x)) title "[0;100]"

set xrange [0:1000]
plot log(1+cos(x)) title "[0;1000]"

unset multiplot
unset yrange
pause -1 "Enter"


# 1.6 Задание выражения (вариант 4)
set title "1.6 Вариант 4"
unset xrange
unset yrange

f(x) = (4.1*x**3 - 3.25*x)/(4*x**4 - 1)

set xrange [-2:2]
set yrange [-10:10]

plot f(x)
pause -1 "Конец работы"

