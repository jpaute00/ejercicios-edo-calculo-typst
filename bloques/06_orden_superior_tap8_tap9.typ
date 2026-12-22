// bloques/04_orden_superior_tap8_tap9.typ
#import "../template.typ": nota-correlacion
= EDO lineales de orden superior homogéneas (TAP 8)
== Principio de superposición de soluciones, Wronskiano de $N$ funciones y forma de la solución general

#show math.equation: math.display
#set enum(numbering: "1.", start: 1, spacing: 1.8em)

En cada uno de los problemas 13 a 18, compruebe que las funciones dadas son soluciones de la ecuación diferencial y determine su wronskiano:

#grid(
  columns: (auto, auto),
  column-gutter: 1.5em,
  row-gutter: 0.8em,
  [13. $y''' + y' = 0;$], [$1, quad cos x, quad sin x$],
  [14. $y^("iv") + y'' = 0;$], [$1, quad x, quad cos x, quad sin x$],
  [15. $y''' + 2y'' - y' - 2y = 0;$], [$e^x, quad e^(-x), quad e^(-2x)$],
  [16. $y^("iv") + 2y''' + y'' = 0;$], [$1, quad x, quad e^(-x), quad x e^(-x)$],
  [17. $x y''' - y'' = 0;$], [$1, quad x, quad x^3$],
  [18. $x^3 y''' + x^2 y'' - 2x y' + 2y = 0;$], [$x, quad x^2, quad 1/x$],
)

#set enum(numbering: "1.", start: 19, spacing: 1.8em)

+ Demuestre que $W(5, sin^2 x, cos 2x) = 0$ para toda $x$. ¿Es posible establecer este resultado sin necesidad de evaluar directamente el wronskiano?

+ Compruebe que el operador diferencial definido por
  $ L[y] = y^((n)) + p_1(x)y^((n - 1)) + dots.c + p_n (x)y $
  es un operador diferencial lineal, es decir, demuestre que
  $ L[c_1 y_1 + c_2 y_2] = c_1 L[y_1] + c_2 L[y_2], $
  donde $y_1, y_2$ son $n$ veces diferenciables y $c_1, c_2$ son constantes arbitrarias. Deduzca que si $y_1, dots.c, y_n$ son soluciones de $L[y] = 0$, entonces $c_1 y_1 + dots.c + c_n y_n$ también lo es.

+ Sea $L[y] = a_0 y^((n)) + a_1 y^((n - 1)) + dots.c + a_n y$ con $a_0, dots.c, a_n$ constantes reales:
  #set enum(numbering: "a)", start: 1, spacing: 1.0em)
  + Halle $L[x^n]$.
  + Halle $L[e^(r x)]$.
  + Determine cuatro soluciones de $y^("iv") - 5y'' + 4y = 0$. ¿Forman un conjunto fundamental de soluciones? ¿Por qué?

+ *Generalización del teorema de Abel.* Para la ecuación de tercer orden $y''' + p_1(x)y'' + p_2(x)y' + p_3(x)y = 0$ con soluciones $y_1, y_2, y_3$ sobre un intervalo $I$: <tap8-abel-gen>
  #set enum(numbering: "a)", start: 1, spacing: 1.0em)
  + Si $W = W(y_1, y_2, y_3)$, demuestre que
    $ W' = mat(delim: "|", y_1, y_2, y_3; y'_1, y'_2, y'_3; y'''_1, y'''_2, y'''_3). $
  + Sustituya $y'''_1, y'''_2, y'''_3$ usando la EDO y sume $p_3$ veces la primera fila y $p_2$ veces la segunda a la última fila para obtener $W' = -p_1(x) W$.
  + Demuestre que $W(y_1, y_2, y_3)(x) = c exp(-integral p_1(x) dif x)$, concluyendo que $W$ es idénticamente cero o nunca se anula en $I$.
  + Generalice el argumento a orden $n$: $W(y_1, dots.c, y_n)(x) = c exp(-integral p_1(x) dif x)$.

+ Demuestre la equivalencia entre independencia lineal y no anulación del wronskiano para soluciones de $L[y] = y^((n)) + p_1(x)y^((n - 1)) + dots.c + p_n (x)y = 0$ sobre $I$:
  #set enum(numbering: "a)", start: 1, spacing: 1.0em)
  + Si $W(y_1, dots.c, y_n)(x_0) != 0$ para algún $x_0 in I$ y $c_1 y_1 + dots.c + c_n y_n = 0$ en $I$, demuestre derivando hasta orden $n - 1$ en $x_0$ que $c_1 = dots.c = c_n = 0$.
  + Si $y_1, dots.c, y_n$ son soluciones L.I. de $L[y] = 0$, demuestre por contradicción (usando unicidad con condiciones iniciales nulas) que $W(y_1, dots.c, y_n)(x_0) != 0$ para todo $x_0 in I$.

+ Demuestre que si $y_1$ es una solución de $y''' + p_1(x)y'' + p_2(x)y' + p_3(x)y = 0$, la sustitución $y = y_1(x) v(x)$ produce la ecuación de segundo orden para $v'$: <tap8-red-orden-24>
  $ y_1 v''' + (3y'_1 + p_1 y_1)v'' + (3y''_1 + 2p_1 y'_1 + p_2 y_1)v' = 0. $

+ $(2 - x)y''' + (2x - 3)y'' - x y' + y = 0, quad x < 2; quad y_1(x) = e^x$
  #nota-correlacion[Aplique el método de reducción de orden deducido en #link(<tap8-red-orden-24>)[reducción de orden].]

+ $x^2(x + 3)y''' - 3x(x + 2)y'' + 6(1 + x)y' - 6y = 0, quad x > 0; quad y_1(x) = x^2, quad y_2(x) = x^3$
  #nota-correlacion[Aplique el método de reducción de orden de #link(<tap8-red-orden-24>)[reducción de orden].]

Compruebe si las siguientes funciones son linealmente independientes o dependientes en $(-oo, oo)$ (y verifique el conjunto fundamental en los dos últimos casos):

#grid(
  columns: (auto, auto, auto, auto),
  column-gutter: 1.5em,
  row-gutter: 0.7em,
  [15.], [$f_1(x) = x,$], [$f_2(x) = x^2,$], [$f_3(x) = 4x - 3x^2$],
  [16.], [$f_1(x) = 0,$], [$f_2(x) = x,$], [$f_3(x) = e^x$],
  [17.], [$f_1(x) = 5,$], [$f_2(x) = cos^2 x,$], [$f_3(x) = sin^2 x$],
  [18.], [$f_1(x) = cos 2x,$], [$f_2(x) = 1,$], [$f_3(x) = cos^2 x$],
  [19.], [$f_1(x) = x,$], [$f_2(x) = x - 1,$], [$f_3(x) = x + 3$],
)

#grid(
  columns: (auto, auto, auto),
  column-gutter: 1.5em,
  row-gutter: 0.7em,
  [29.], [$x^3 y''' + 6x^2 y'' + 4x y' - 4y = 0;$], [$x, quad x^(-2), quad x^(-2) ln x, quad (0, oo)$],
  [30.], [$y^((4)) + y'' = 0;$], [$1, quad x, quad cos x, quad sin x, quad (-oo, oo)$],
)

== Ecuaciones de coeficientes constantes

Determine la solución general de cada ecuación diferencial (problemas 11 a 22):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [11. $y''' - y'' - y' + y = 0$], [12. $y''' - 3y'' + 3y' - y = 0$],
  [13. $2y''' - 4y'' - 2y' + 4y = 0$], [14. $y^("iv") - 4y''' + 4y'' = 0$],
  [15. $y^("vi") + y = 0$], [16. $y^("iv") - 5y'' + 4y = 0$],
  [17. $y^("vi") - 3y^("iv") + 3y'' - y = 0$], [18. $y^("vi") - y'' = 0$],
  [19. $y^("v") - 3y^("iv") + 3y''' - 3y'' + 2y' = 0$], [20. $y^("iv") - 8y' = 0$],
  [21. $y^("viii") + 8y^("iv") + 16y = 0$], [22. $y^("iv") + 2y'' + y = 0$],
)

Halle la solución del problema con valor inicial dado (problemas 23 a 26):

#grid(
  columns: (auto, auto),
  column-gutter: 1.5em,
  row-gutter: 0.7em,
  [23. $y''' + y' = 0;$], [$y(0) = 0, quad y'(0) = 1, quad y''(0) = 2$],
  [24. $y^("iv") - y = 0;$], [$y(0) = 1, quad y'(0) = 0, quad y''(0) = -1, quad y'''(0) = 0$],
  [25. $y^("iv") - 4y''' + 4y'' = 0;$], [$y(1) = -1, quad y'(1) = 2, quad y''(1) = 0, quad y'''(1) = 0$],
  [26. $y''' - y'' + y' - y = 0;$], [$y(pi/2) = 2, quad y'(pi/2) = 1, quad y''(pi/2) = 0$],
)

#set enum(numbering: "1.", start: 27, spacing: 1.6em)

+ Demuestre que la solución general de $y^("iv") - y = 0$ se puede escribir como
  $ y = c_1 cos x + c_2 sin x + c_3 cosh x + c_4 sinh x. $
  Determine la solución que satisface $y(0) = 0, quad y'(0) = 0, quad y''(0) = 1, quad y'''(0) = 1$. ¿Por qué es conveniente usar $cosh x$ y $sinh x$ en vez de $e^x$ y $e^(-x)$?

Ejercicios adicionales de coeficientes constantes de orden superior:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.9em,
  [19. $y''' - 4y'' - 5y' = 0$], [20. $4y''' + 4y'' + y' = 0$],
  [21. $y''' - y = 0$], [22. $y''' + 5y'' = 0$],
  [23. $y''' - 5y'' + 3y' + 9y = 0$], [24. $y''' + 3y'' - 4y' - 12y = 0$],
  [25. $y''' + y'' - 2y = 0$], [26. $y''' - y'' - 4y = 0$],
  [27. $y''' + 3y'' + 3y' + y = 0$], [28. $y''' - 6y'' + 12y' - 8y = 0$],
  [29. $(dif^4 y)/(dif x^4) + (dif^3 y)/(dif x^3) + (dif^2 y)/(dif x^2) = 0$], [30. $(dif^4 y)/(dif x^4) - 2 (dif^2 y)/(dif x^2) + y = 0$],
  [31. $16 (dif^4 y)/(dif x^4) + 24 (dif^2 y)/(dif x^2) + 9y = 0$], [32. $(dif^4 y)/(dif x^4) - 7 (dif^2 y)/(dif x^2) - 18y = 0$],
  [33. $(dif^5 y)/(dif x^5) - 16 (dif y)/(dif x) = 0$], [34. $(dif^5 y)/(dif x^5) - 2 (dif^4 y)/(dif x^4) + 17 (dif^3 y)/(dif x^3) = 0$],
  [35. $(dif^5 y)/(dif x^5) + 5 (dif^4 y)/(dif x^4) - 2 (dif^3 y)/(dif x^3) - 10 (dif^2 y)/(dif x^2) + (dif y)/(dif x) + 5y = 0$],
  [36. $2 (dif^5 y)/(dif x^5) - 7 (dif^4 y)/(dif x^4) + 12 (dif^3 y)/(dif x^3) + 8 (dif^2 y)/(dif x^2) = 0$],
)

PVI adicionales de orden superior:
#set enum(numbering: "1.", start: 47, spacing: 1.4em)
+ $y''' + 12y'' + 36y' = 0, quad y(0) = 0, quad y'(0) = 1, quad y''(0) = -7$
+ $y''' + 2y'' - 5y' - 6y = 0, quad y(0) = y'(0) = 0, quad y''(0) = 1$
+ $y''' - 8y = 0, quad y(0) = 0, quad y'(0) = -1, quad y''(0) = 0$
+ $(dif^4 y)/(dif x^4) = 0, quad y(0) = 2, quad y'(0) = 3, quad y''(0) = 4, quad y'''(0) = 5$
+ $(dif^4 y)/(dif x^4) - 3 (dif^3 y)/(dif x^3) + 3 (dif^2 y)/(dif x^2) - (dif y)/(dif x) = 0, quad y(0) = y'(0) = 0, quad y''(0) = y'''(0) = 1$
+ $(dif^4 y)/(dif x^4) - y = 0, quad y(0) = y'(0) = y''(0) = 0, quad y'''(0) = 1$

== Ecuaciones de Cauchy-Euler

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.9em,
  [17. $x^3 y''' - 6y = 0$], [18. $x^3 y''' + x y' - y = 0$],
  [19. $x^3 (dif^3 y)/(dif x^3) - 2x^2 (dif^2 y)/(dif x^2) - 2x (dif y)/(dif x) + 8y = 0$],
  [20. $x^3 (dif^3 y)/(dif x^3) - 2x^2 (dif^2 y)/(dif x^2) + 4x (dif y)/(dif x) - 4y = 0$],
  [21. $x (dif^4 y)/(dif x^4) + 6 (dif^3 y)/(dif x^3) = 0$],
  [22. $x^4 (dif^4 y)/(dif x^4) + 6x^3 (dif^3 y)/(dif x^3) + 9x^2 (dif^2 y)/(dif x^2) + 3x (dif y)/(dif x) + y = 0$],
)

= EDO lineales de orden superior no homogéneas (TAP 9)
== Método de los coeficientes indeterminados

Determine la solución general (o la solución del PVI cuando se indiquen condiciones iniciales):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [1. $y''' - y'' - y' + y = 2e^(-x) + 3$], [2. $y^("iv") - y = 3x + cos x$],
  [3. $y''' + y'' + y' + y = e^(-x) + 4x$], [4. $y''' - y' = 2 sin x$],
  [5. $y^("iv") - 4y'' = x^2 + e^x$], [6. $y^("iv") + 2y'' + y = 3 + cos 2x$],
  [7. $y^("vi") + y''' = x$], [8. $y^("iv") + y''' = sin 2x$],
)

#set enum(numbering: "1.", start: 9, spacing: 1.4em)
+ $y''' + 4y' = x, quad y(0) = y'(0) = 0, quad y''(0) = 1$
+ $y^("iv") + 2y'' + y = 3x + 4, quad y(0) = y'(0) = 0, quad y''(0) = y'''(0) = 1$
+ $y''' - 3y'' + 2y' = x + e^x, quad y(0) = 1, quad y'(0) = -1/4, quad y''(0) = -3/2$

Determine una forma adecuada para $Y(x)$ mediante coeficientes indeterminados (sin evaluar las constantes):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [12. $y''' - 2y'' + y' = x^3 + 2e^x$], [13. $y''' - y' = x e^(-x) + 2 cos x$],
  [14. $y^("iv") - 2y'' + y = e^x + sin x$], [15. $y^("iv") + 4y'' = sin 2x + x e^x + 4$],
  [16. $y^("iv") - y''' - y'' + y' = x^2 + 4 + x sin x$],
  [17. $y^("iv") + 2y''' + 2y'' = 3e^x + 2x e^(-x) + e^(-x) sin x$],
)

Ejercicios adicionales de coeficientes indeterminados:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [21. $y''' - 6y'' = 3 - cos x$], [22. $y''' - 2y'' - 4y' + 8y = 6x e^(2x)$],
  [23. $y''' - 3y'' + 3y' - y = x - 4e^x$], [24. $y''' - y'' - 4y' + 4y = 5 - e^x + e^(2x)$],
  [25. $y^((4)) + 2y'' + y = (x - 1)^2$], [26. $y^((4)) - y'' = 4x + 2x e^(-x)$],
)

#set enum(numbering: "1.", start: 35, spacing: 1.4em)
+ $y''' - 2y'' + y' = 2 - 24e^x + 40e^(5x), quad y(0) = 1/2, quad y'(0) = 5/2, quad y''(0) = -9/2$
+ $y''' + 8y = 2x - 5 + 8e^(-2x), quad y(0) = -5, quad y'(0) = 3, quad y''(0) = -4$

== Método de variación de parámetros

Aplique variación de parámetros para hallar una solución particular:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [1. $y''' + y' = tan x, quad 0 < x < pi/2$], [2. $y''' - y' = x$],
  [3. $y''' - 2y'' - y' + 2y = e^(4x)$], [],
)

#set enum(numbering: "1.", start: 4, spacing: 1.5em)

+ Dado que $x, x^2$ y $1/x$ son soluciones de la ecuación homogénea correspondiente a
  $ x^3 y''' + x^2 y'' - 2x y' + 2y = 2x^4, quad x > 0, $
  determine una solución particular.

+ Halle una fórmula con integrales para una solución particular de $y''' - y'' + y' - y = g(x)$.

+ Halle una fórmula con integrales para una solución particular de $y^("iv") - y = g(x)$ (use el conjunto fundamental $sin x, cos x, sinh x, cosh x$).

+ Halle una fórmula con integrales para una solución particular de $y''' - 3y'' + 3y' - y = g(x)$. Si $g(x) = x^(-2) e^x$, determine $Y(x)$.

+ Halle una fórmula con integrales para una solución particular de $x^3 y''' - 3x^2 y'' + 6x y' - 6y = g(x), quad x > 0$ (compruebe que $x, x^2, x^3$ resuelven la homogénea).

Ejercicios adicionales de variación de parámetros:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [21. $y''' + y' = tan x$], [22. $y''' + 4y' = sec 2x$],
  [23. $y''' - 2y'' - y' + 2y = e^(3x)$], [24. $2y''' - 6y'' = x^2$],
)