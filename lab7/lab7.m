clear all
close all

# Параметры зарядов 
global N q x0 y0
N = 4;
q  = [1 1 1 1];

x0 = [ 0, -0.866,  0.866, 0 ];
y0 = [ 1, -0.5,   -0.5,   0 ];

# Область
xmin = -3; xmax = 3;
ymin = -3; ymax = 3;

# Параметры линий
NL = 12;          # число линий от каждого заряда
dl = 0.02;        # шаг интегрирования
R0 = 0.03;        # радиус начальной окружности
CNT_MAX = 2000;   # максимум шагов

# Поле
function [Ex, Ey] = Efield(x, y)
  global N q x0 y0
  Ex = 0; Ey = 0;
  for i = 1:N
    r = sqrt((x-x0(i))^2 + (y-y0(i))^2);
    Ex += q(i) * (x-x0(i)) / r^3;
    Ey += q(i) * (y-y0(i)) / r^3;
  endfor
endfunction

# йл
FID = fopen("lab7.dat", "wt");

for i = 1:N
  for j = 1:NL
    x = x0(i) + R0*cos(2*pi*j/NL);
    y = y0(i) + R0*sin(2*pi*j/NL);
    cnt = 0;

    while (cnt < CNT_MAX)
      fprintf(FID, "%g %g\n", x, y);

      [Ex, Ey] = Efield(x, y);
      E = sqrt(Ex^2 + Ey^2);
      if (E < 1e-6) break; endif

      x += dl * Ex / E;
      y += dl * Ey / E;

      cnt++;

      # условия остановки
      if (x < xmin || x > xmax || y < ymin || y > ymax)
        break;
      endif

      for k = 1:N
        if (sqrt((x-x0(k))^2 + (y-y0(k))^2) < R0)
          cnt = CNT_MAX;
        endif
      endfor
    endwhile

    fprintf(FID, "\n");
  endfor
endfor

fclose(FID);
disp("lab7.dat создан");
