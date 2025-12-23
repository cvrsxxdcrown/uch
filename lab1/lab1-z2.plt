reset
set encoding utf8
set grid

# Лабораторная работа №1
# Построение аналитических функций
# Задание 2. Трёхмерные графики

# 2.1a Гиперболический параболоид z = x^2 - y^2
set title "2.1a Гиперболический параболоид z = x^2 - y^2"
set xlabel "x"
set ylabel "y"
set zlabel "z"

set xrange [-3:3]
set yrange [-3:3]
set isosamples 5,20

splot x**2 - y**2 with lines
pause -1 "Enter"

# 2.1b Поверхность z = sin(xy) cos(xy)
set title "2.1b z = sin(xy) cos(xy)"
set xrange [-3:3]
set yrange [-3:3]
set isosamples 60,60
set hidden3d

splot sin(x*y)*cos(x*y)

unset hidden3d
pause -1 "Enter"

# 2.1c Функция Розенброка
set title "2.1c Функция Розенброка"
set xrange [-2:2]
set yrange [-1:3]

f(x,y) = (1-x)**2 + 100*(y-x**2)**2
set isosamples 80,80
set pm3d
unset surface

splot f(x,y)

unset pm3d
set surface
pause -1 "Enter"

# 2.2 Параметрическая поверхность
set title "2.2 Параметрическая поверхность"
set parametric
set urange [0:pi]
set vrange [0:2*pi]
set isosamples 40,40

splot sin(u)*cos(v), sin(u)*sin(v), cos(u)

unset parametric
pause -1 "Enter"

# 2.3 Пространственная кривая (винтовая линия)
set title "2.3 Винтовая линия"
set parametric
set urange [0:6*pi]

set xrange [-2:2]
set yrange [-2:2]
set zrange [0:20]

splot cos(u), sin(u), u with lines lw 2

unset parametric
pause -1 "Enter"

# 2.4 Обмотка тора
set title "2.4 Обмотка тора"
set parametric
set urange [0:2*pi]

set xrange [-15:15]
set yrange [-15:15]
set zrange [-3:3]

set view 60,30
set isosamples 200

splot (10+3*sin(15*u))*cos(u), \
      (10+3*sin(15*u))*sin(u), \
      2*cos(15*u) with lines lw 2

unset parametric
pause -1 "Конец работы"

