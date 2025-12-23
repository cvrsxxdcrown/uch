clear all;
clc;

% ПАРАМЕТРЫ ЗАДАЧИ 
q = 1;                  % величина зарядов
R = 1;                  % радиус треугольника

% координаты зарядов (правильный треугольник + центр)
x0 = [ R*cos(0), R*cos(2*pi/3), R*cos(4*pi/3), 0 ];
y0 = [ R*sin(0), R*sin(2*pi/3), R*sin(4*pi/3), 0 ];
Q  = [ q, q, q, q ];

nq = length(Q);

% ПОТЕНЦИАЛ
function z = phi(x,y,x0,y0,Q,nq)
  z = 0;
  for k = 1:nq
    r = sqrt((x-x0(k))^2 + (y-y0(k))^2);
    if r > 1e-3
      z += Q(k)/r;
    endif
  endfor
endfunction

% ===== СЕТКА =====
N = 120;
xmin = -3; xmax = 3;
ymin = -3; ymax = 3;

x = linspace(xmin, xmax, N);
y = linspace(ymin, ymax, N);

A = zeros(N,N);
for i = 1:N
  for j = 1:N
    A(i,j) = phi(x(i), y(j), x0, y0, Q, nq);
  endfor
endfor

% УРОВНИ ИЗОЛИНИЙ
NL = 8;
c = linspace(min(A(:))*0.6, max(A(:))*0.6, NL);

FID = fopen("lab6.txt","wt");

% 
for k = 1:NL
  for i = 1:N-1
    for j = 1:N-1

      a = A(i,j);
      b = A(i,j+1);
      c1 = A(i+1,j+1);
      d = A(i+1,j);

      code = 0;
      if (a > c(k)),  code += 1; endif
      if (b > c(k)),  code += 8; endif
      if (c1 > c(k)), code += 4; endif
      if (d > c(k)),  code += 2; endif

      xm = (x(i)+x(i+1))/2;
      ym = (y(j)+y(j+1))/2;

      switch (code)
        case {1,14}
          fprintf(FID,"%g %g %g\n%g %g %g\n\n", x(i), ym, c(k), xm, y(j), c(k));
        case {2,13}
          fprintf(FID,"%g %g %g\n%g %g %g\n\n", xm, y(j), c(k), x(i+1), ym, c(k));
        case {3,12}
          fprintf(FID,"%g %g %g\n%g %g %g\n\n", x(i), ym, c(k), x(i+1), ym, c(k));
        case {4,11}
          fprintf(FID,"%g %g %g\n%g %g %g\n\n", xm, y(j+1), c(k), x(i+1), ym, c(k));
        case {6,9}
          fprintf(FID,"%g %g %g\n%g %g %g\n\n", xm, y(j), c(k), xm, y(j+1), c(k));
        case {7,8}
          fprintf(FID,"%g %g %g\n%g %g %g\n\n", x(i), ym, c(k), xm, y(j+1), c(k));
      endswitch

    endfor
  endfor

  if k < NL
    fprintf(FID,"\n");
  endif
endfor

fclose(FID);

disp("Файл lab6.txt успешно создан");
