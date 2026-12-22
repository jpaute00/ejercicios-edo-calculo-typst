// bloques/06_sistemas_tap14.typ

= Sistemas de ecuaciones diferenciales e integro-diferenciales
== Método del operador diferencial

#show math.equation: math.display
#set enum(numbering: "1.", start: 1, spacing: 1.6em)

Resolver al menos *2* de los siguientes sistemas:

+ $cases(
    x_1' = x_1 - 2x_2,
    x_2' = 3x_1 - 4x_2
  ), quad x_1(0) = -1, quad x_2(0) = 2$

+ $cases(
    x''(t) + y(t) = 1,
    x(t) + y''(t) = -1
  ), quad x(0) = x'(0) = y(0) = 1, quad y'(0) = -1$

+ $cases(
    x' = 3x - 2y,
    y' = 2x - 2y
  ), quad x(0) = 3, quad y(0) = 1/2$

+ $cases(
    x'(t) = y(t) + sin(t),
    y'(t) = x(t) + 2 cos(t)
  ), quad x(0) = 2, quad y(0) = 0$

+ $cases(
    x'(t) + x(t) + y'(t) - e^(4t) = 0,
    2x(t) + y''(t) = 0
  )$

+ $cases(
    x'(t) - 2x(t) + 5y(t) = -cos(t),
    y'(t) - x(t) + 2y(t) = sin(t)
  )$

+ $cases(
    x_1'(t) - x_1(t) - x_2(t) = e^(-2t),
    x_2'(t) - 4x_1(t) + 2x_2(t) = -2e^t
  )$

+ $cases(
    (D - 1)x + y = t,
    D x + D^2 y = 1
  ), quad x(0) = 0, quad y(0) = 1, quad y'(0) = -1$

+ $cases(
    2x'(t) + y'(t) - x(t) - y(t) = e^(-t),
    x'(t) + y'(t) + 2x(t) + y(t) = e^t
  )$

== Método de la transformada de Laplace

En los problemas 1 a 12 aplique la transformada de Laplace para resolver el sistema respectivo de ecuaciones diferenciales:

#v(0.8em)
#grid(
  columns: (1fr, 1fr),
  row-gutter: 2.2em,
  column-gutter: 2em,
  [
    *1.* $cases(
      (dif x) / (dif t) = -x + y,
      (dif y) / (dif t) = 2x
    )$ \
    #h(1.4em) $x(0) = 0, quad y(0) = 1$
  ],
  [
    *2.* $cases(
      (dif x) / (dif t) = 2y + e^t,
      (dif y) / (dif t) = 8x - t
    )$ \
    #h(1.4em) $x(0) = 1, quad y(0) = 1$
  ],
  [
    *3.* $cases(
      (dif x) / (dif t) = x - 2y,
      (dif y) / (dif t) = 5x - y
    )$ \
    #h(1.4em) $x(0) = -1, quad y(0) = 2$
  ],
  [
    *4.* $cases(
      (dif x) / (dif t) + 3x + (dif y) / (dif t) = 1,
      (dif x) / (dif t) - x + (dif y) / (dif t) - y = e^t
    )$ \
    #h(1.4em) $x(0) = 0, quad y(0) = 0$
  ],
  [
    *5.* $cases(
      2 (dif x) / (dif t) + (dif y) / (dif t) - 2x = 1,
      (dif x) / (dif t) + (dif y) / (dif t) - 3x - 3y = 2
    )$ \
    #h(1.4em) $x(0) = 0, quad y(0) = 0$
  ],
  [
    *6.* $cases(
      (dif x) / (dif t) + x - (dif y) / (dif t) + y = 0,
      (dif x) / (dif t) + (dif y) / (dif t) + 2y = 0
    )$ \
    #h(1.4em) $x(0) = 0, quad y(0) = 1$
  ],
  [
    *7.* $cases(
      (dif^2 x) / (dif t^2) + x - y = 0,
      (dif^2 y) / (dif t^2) + y - x = 0
    )$ \
    #h(1.4em) $x(0) = 0, quad x'(0) = -2$ \
    #h(1.4em) $y(0) = 0, quad y'(0) = 1$
  ],
  [
    *8.* $cases(
      (dif^2 x) / (dif t^2) + (dif x) / (dif t) + (dif y) / (dif t) = 0,
      (dif^2 y) / (dif t^2) + (dif y) / (dif t) - 4 (dif x) / (dif t) = 0
    )$ \
    #h(1.4em) $x(0) = 1, quad x'(0) = 0$ \
    #h(1.4em) $y(0) = -1, quad y'(0) = 5$
  ],
  [
    *9.* $cases(
      (dif^2 x) / (dif t^2) + (dif^2 y) / (dif t^2) = t^2,
      (dif^2 x) / (dif t^2) - (dif^2 y) / (dif t^2) = 4t
    )$ \
    #h(1.4em) $x(0) = 8, quad x'(0) = 0$ \
    #h(1.4em) $y(0) = 0, quad y'(0) = 0$
  ],
  [
    *10.* $cases(
      (dif x) / (dif t) - 4x + (dif^3 y) / (dif t^3) = 6 sin t,
      (dif x) / (dif t) + 2x - 2 (dif^3 y) / (dif t^3) = 0
    )$ \
    #h(1.4em) $x(0) = 0, quad y(0) = 0$ \
    #h(1.4em) $y'(0) = 0, quad y''(0) = 0$
  ],
  [
    *11.* $cases(
      (dif^2 x) / (dif t^2) + 3 (dif y) / (dif t) + 3y = 0,
      (dif^2 x) / (dif t^2) + 3y = t e^(-t)
    )$ \
    #h(1.4em) $x(0) = 0, quad x'(0) = 2, quad y(0) = 0$
  ],
  [
    *12.* $cases(
      (dif x) / (dif t) = 4x - 2y + 2 cal(U)(t - 1),
      (dif y) / (dif t) = 3x - y + cal(U)(t - 1)
    )$ \
    #h(1.4em) $x(0) = 0, quad y(0) = 1/2$
  ],
)

#v(1em)
Resolver al menos *1* de los siguientes sistemas integro-diferenciales:

#set enum(numbering: "1.", start: 1, spacing: 1.6em)

+ $cases(
    x' - 2x + 3y = 4 - 2t,
    y' + 2y - x = 2 - t
  ), quad x(0) = -1, quad y(0) = 0$

+ $cases(
    x' + y + 3 integral_0^t x(u) dif u = cases(1 & 0 < t < 1, 0 & t >= 1),
    y' - x = 0
  ), quad x(0) = 0, quad y(0) = 0$

+ $cases(
    9x' - 32y' - 32y = cases(0 & 0 < t < 1, 1 & t >= 1),
    -2x' + integral_0^t x(u) dif u + 8y' + 8y = 0
  ), quad x(0) = 32, quad y(0) = 9$

+ $cases(
    x' + 2x + 6 integral_0^t y(u) dif u = -2,
    x' + y' + y = 0
  ), quad x(0) = -5, quad y(0) = 6$

= Continuación: Sistemas de ecuaciones diferenciales e integro-diferenciales (TAP 14)
== Método de los valores y vectores propios

En cada uno de los problemas 1 a 6, encuentre la solución general del sistema dado. Trace algunas trayectorias y describa el comportamiento de las soluciones cuando $t -> oo$:

#v(0.8em)
#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  column-gutter: 2em,
  [*1.* $bold(x)' = mat(3, -2; 2, -2) bold(x)$],
  [*2.* $bold(x)' = mat(1, -2; 3, -4) bold(x)$],
  [*3.* $bold(x)' = mat(2, -1; 3, -2) bold(x)$],
  [*4.* $bold(x)' = mat(1, 1; 4, -2) bold(x)$],
  [*5.* $bold(x)' = mat(-2, 1; 1, -2) bold(x)$],
  [*6.* $bold(x)' = mat(5/4, 3/4; 3/4, 5/4) bold(x)$],
)

#v(1.2em)
En los problemas 7 a 9 encuentre la solución general y trace algunas trayectorias (la matriz de coeficientes tiene un eigenvalor cero):

#v(0.8em)
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 1.5em,
  [*7.* $bold(x)' = mat(4, -3; 8, -6) bold(x)$],
  [*8.* $bold(x)' = mat(2, 10; -1, -5) bold(x)$],
  [*9.* $bold(x)' = mat(3, 6; -1, -2) bold(x)$],
)

#v(1.2em)
En cada uno de los problemas 16 a 19, resuelva el problema con valor inicial dado y describa el comportamiento cuando $t -> oo$:

#v(0.8em)
#grid(
  columns: (1fr, 1fr),
  row-gutter: 2em,
  column-gutter: 2em,
  [*16.* $bold(x)' = mat(5, -1; 3, 1) bold(x), quad bold(x)(0) = vec(2, -1)$],
  [*17.* $bold(x)' = mat(-2, 1; -5, 4) bold(x), quad bold(x)(0) = vec(1, 3)$],
  [*18.* $bold(x)' = mat(1, 1, 2; 0, 2, 2; -1, 1, 3) bold(x), quad bold(x)(0) = vec(2, 0, 1)$],
  [*19.* $bold(x)' = mat(0, 0, -1; 2, 0, 0; -1, 2, 4) bold(x), quad bold(x)(0) = vec(7, 5, 5)$],
)

#v(1.2em)
En cada uno de los problemas 1 a 8 (valores propios complejos), exprese la solución general en términos de funciones reales. En los problemas 1 a 6, trace algunas trayectorias y describa el comportamiento cuando $t -> oo$:

#v(0.8em)
#grid(
  columns: (1fr, 1fr),
  row-gutter: 2em,
  column-gutter: 2em,
  [*1.* $bold(x)' = mat(3, -2; 4, -1) bold(x)$],
  [*2.* $bold(x)' = mat(-1, -4; 1, -1) bold(x)$],
  [*3.* $bold(x)' = mat(2, -5; 1, -2) bold(x)$],
  [*4.* $bold(x)' = mat(2, -5/2; 9/5, -1) bold(x)$],
  [*5.* $bold(x)' = mat(1, -1; 5, -3) bold(x)$],
  [*6.* $bold(x)' = mat(1, 2; -5, -1) bold(x)$],
  [*7.* $bold(x)' = mat(1, 0, 0; 2, 1, -2; 3, 2, 1) bold(x)$],
  [*8.* $bold(x)' = mat(-3, 0, 2; 1, -1, 0; -2, -1, 0) bold(x)$],
)

#v(1.2em)
En los problemas 9 y 10 resuelva el problema con valor inicial y describa su comportamiento cuando $t -> oo$:

#v(0.8em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 2em,
  [*9.* $bold(x)' = mat(1, -5; 1, -3) bold(x), quad bold(x)(0) = vec(1, 1)$],
  [*10.* $bold(x)' = mat(-3, 2; -1, -1) bold(x), quad bold(x)(0) = vec(1, -2)$],
)