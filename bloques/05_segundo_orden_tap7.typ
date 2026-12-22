// bloques/03_segundo_orden_tap7.typ
#import "../template.typ": nota-correlacion
= EDO de 2.º orden que admiten reducción de orden
== Ecuaciones en las que falta la variable dependiente $y$ o la independiente $x$

#show math.equation: math.display
#set enum(numbering: "1.", start: 1, spacing: 1.8em)

+ *Ecuaciones en las que falta $y$.* En $y'' = f(x, y')$, la sustitución $v = y'$, $v' = y''$ reduce la EDO a $v' = f(x, v)$. Una vez hallado $v(x)$, se integra $(d y)/(d x) = v(x)$ para obtener $y(x)$ con dos constantes arbitrarias. Resuelva:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $x^2 y'' + 2x y' - 1 = 0, quad x > 0$
  + $x y'' + y' = 1, quad x > 0$
  + $y'' + x(y')^2 = 0$
  + $2x^2 y'' + (y')^3 = 2x y', quad x > 0$
  + $y'' + y' = e^(-x)$
  + $x^2 y'' = (y')^2, quad x > 0$

+ *Ecuaciones en las que falta $x$.* En $y'' = f(y, y')$, haga $v = y'$ y aplique la regla de la cadena $y'' = v (d v)/(d y)$ para obtener $v (d v)/(d y) = f(y, v)$. Resuelva:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.6em,
    enum.item(1)[$y y'' + (y')^2 = 0$],
    enum.item(2)[$y'' + y = 0$],
    enum.item(3)[$y'' + y(y')^3 = 0$],
    enum.item(4)[$2y^2 y'' + 2y(y')^2 = 1$],
    enum.item(5)[$y y'' - (y')^3 = 0$],
    enum.item(6)[$y'' + (y')^2 = 2e^(-y)$],
  )

= EDO lineales de 2.º orden homogéneas
== Principio de superposición, Wronskiano y forma de la solución general

#set enum(numbering: "1.", start: 1, spacing: 1.8em)

+ Compruebe que $y_1(x) = x^2$ y $y_2(x) = x^(-1)$ son soluciones de $x^2 y'' - 2y = 0$ para $x > 0$, y demuestre que $c_1 x^2 + c_2 x^(-1)$ también lo es para cualesquiera $c_1, c_2$.

+ Compruebe que $y_1(x) = 1$ y $y_2(x) = x^(1/2)$ son soluciones de $y y'' + (y')^2 = 0$ para $x > 0$, y demuestre que $c_1 + c_2 x^(1/2)$ no es, en general, solución. ¿Por qué no?

+ Demuestre que si $y = phi(x)$ es solución de $y'' + p(x)y' + q(x)y = g(x)$ con $g(x) != 0$, entonces $y = c phi(x)$ ($c != 1$) no es solución. ¿Por qué?

+ Encuentre el wronskiano $W(f, g)$ de cada par:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.4em,
    [a) $e^(2x), quad e^(-3x/2)$],
    [b) $cos x, quad sin x$],
    [c) $e^(-2x), quad x e^(-2x)$],
    [d) $x, quad x e^x$],
    [e) $e^x sin x, quad e^x cos x$],
    [f) $cos^2 x, quad 1 + cos 2x$],
  )

+ Si $W(f, g) = 3e^(4x)$ y $f(x) = e^(2x)$, halle $g(x)$.

+ Si $W(f, g) = x^2 e^x$ y $f(x) = x$, halle $g(x)$.

+ Si $u = 2f - g$ y $v = f + 2g$, halle $W(u, v)$ en términos de $W(f, g)$. <edo2-wron-7>

+ Si $W(f, g) = x cos x - sin x$, con $u = f + 3g$ y $v = f - g$, halle $W(u, v)$.
  #nota-correlacion[Aplica la misma propiedad de linealidad del determinante usada en #link(<edo2-wron-7>)[problema 7].]

+ Verifique que $y_1$ y $y_2$ son soluciones de la EDO dada e indique si constituyen un conjunto fundamental:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $y'' + 4y = 0; quad y_1(x) = cos 2x, quad y_2(x) = sin 2x$
  + $y'' - 2y' + y = 0; quad y_1(x) = e^x, quad y_2(x) = x e^x$
  + $x^2 y'' - x(x + 2)y' + (x + 2)y = 0, quad x > 0; quad y_1(x) = x, quad y_2(x) = x e^x$
  + $(1 - x cot x)y'' - x y' + y = 0, quad 0 < x < pi; quad y_1(x) = x, quad y_2(x) = sin x$

+ Determine si el par dado es linealmente independiente o dependiente:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $f(x) = x^2 + 5x, quad g(x) = x^2 - 5x$
  + $f(x) = cos 3x, quad g(x) = 4 cos^3 x - 3 cos x$
  + $f(x) = e^(lambda x) cos mu x, quad g(x) = e^(lambda x) sin mu x, quad mu != 0$
  + $f(x) = e^(3x), quad g(x) = e^(3(x - 1))$
  + $f(x) = 3x - 5, quad g(x) = 9x - 15$
  + $f(x) = x, quad g(x) = x^(-1)$

+ El wronskiano de dos funciones es $W(x) = x sin^2 x$. ¿Son linealmente independientes o dependientes? ¿Por qué?

+ El wronskiano de dos funciones es $x^2 - 4$. ¿Son linealmente independientes o dependientes? ¿Por qué?

+ Si $y_1, y_2$ son soluciones L.I. de $y'' + p(x)y' + q(x)y = 0$, demuestre que $c_1 y_1$ y $c_2 y_2$ ($c_1, c_2 != 0$) también son L.I.

+ Si $y_1, y_2$ son soluciones L.I. de $y'' + p(x)y' + q(x)y = 0$, demuestre que $y_3 = y_1 + y_2$ y $y_4 = y_1 - y_2$ son L.I., y viceversa.

+ Si $y_1, y_2$ son soluciones L.I. de $y'' + p(x)y' + q(x)y = 0$, determine en qué condiciones $y_3 = a_1 y_1 + a_2 y_2$ y $y_4 = b_1 y_1 + b_2 y_2$ también forman un conjunto L.I.

= Continuación de las EDO lineales de 2.º orden homogéneas (TAP 7)
== Reducción de orden para hallar una segunda solución linealmente independiente

#set enum(numbering: "1.", start: 1, spacing: 1.8em)

+ Aplique reducción de orden para encontrar una segunda solución $y_2(x)$:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $x^2 y'' + 2x y' = 0, quad x > 0; quad y_1(x) = 1$
  + $x^2 y'' + 2x y' - 2y = 0, quad x > 0; quad y_1(x) = x$
  + $x^2 y'' + 3x y' + y = 0, quad x > 0; quad y_1(x) = x^(-1)$
  + $x^2 y'' - x(x + 2)y' + (x + 2)y = 0, quad x > 0; quad y_1(x) = x$
  + $x y'' - y' + 4x^3 y = 0, quad x > 0; quad y_1(x) = sin x^2$
  + $(x - 1)y'' - x y' + y = 0, quad x > 1; quad y_1(x) = e^x$
  + $x^2 y'' - (x - 0.1875)y = 0, quad x > 0; quad y_1(x) = x^(1/4) e^(2 sqrt(x))$
  + $x^2 y'' + x y' + (x^2 - 0.25)y = 0, quad x > 0; quad y_1(x) = x^(-1/2) sin x$

+ Determine una segunda solución (por reducción de orden o la fórmula de Abel):
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $y'' + 5y' = 0; quad y_1 = 1$
  + $y'' - y' = 0; quad y_1 = 1$
  + $y'' - 4y' + 4y = 0; quad y_1 = e^(2x)$
  + $y'' + 2y' + y = 0; quad y_1 = x e^(-x)$
  + $y'' + 16y = 0; quad y_1 = cos 4x$
  + $y'' + 9y = 0; quad y_1 = sin 3x$
  + $y'' - y = 0; quad y_1 = cosh x$
  + $y'' - 25y = 0; quad y_1 = e^(5x)$
  + $9y'' - 12y' + 4y = 0; quad y_1 = e^(2x/3)$
  + $6y'' + y' - y = 0; quad y_1 = e^(x/3)$
  + $x^2 y'' - 7x y' + 16y = 0; quad y_1 = x^4$
  + $x^2 y'' + 2x y' - 6y = 0; quad y_1 = x^2$
  + $x y'' + y' = 0; quad y_1 = ln x$
  + $4x^2 y'' + y = 0; quad y_1 = x^(1/2) ln x$
  + $(1 - 2x - x^2)y'' + 2(1 + x)y' - 2y = 0; quad y_1 = x + 1$
  + $(1 - x^2)y'' - 2x y' = 0; quad y_1 = 1$
  + $x^2 y'' - x y' + 2y = 0; quad y_1 = x sin(ln x)$
  + $x^2 y'' - 3x y' + 5y = 0; quad y_1 = x^2 cos(ln x)$
  + $(1 + 2x)y'' + 4x y' - 4y = 0; quad y_1 = e^(-2x)$
  + $(1 + x)y'' + x y' - y = 0; quad y_1 = x$
  + $x^2 y'' - x y' + y = 0; quad y_1 = x$
  + $x^2 y'' - 20y = 0; quad y_1 = x^(-4)$
  + $x^2 y'' - 5x y' + 9y = 0; quad y_1 = x^3 ln x$
  + $x^2 y'' + x y' + y = 0; quad y_1 = cos(ln x)$

== Teorema de Abel

#set enum(numbering: "1.", start: 1, spacing: 1.8em)

+ Encuentre el wronskiano de soluciones de la EDO sin resolverla:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $x^2 y'' - x(x + 2)y' + (x + 2)y = 0$
  + $(cos x)y'' + (sin x)y' - x y = 0$

+ Demuestre que si $p$ es diferenciable y $p(x) > 0$, el wronskiano de dos soluciones de $[p(x)y']' + q(x)y = 0$ es $W(x) = c / p(x)$ ($c$ constante). <tap7-abel-2>

+ Si $y_1, y_2$ son soluciones L.I. de $x y'' + 2y' + x e^x y = 0$ y $W(y_1, y_2)(1) = 2$, halle $W(y_1, y_2)(5)$.

+ Si $y_1, y_2$ son soluciones L.I. de $x^2 y'' - 2y' + (3 + x)y = 0$ y $W(y_1, y_2)(2) = 3$, halle $W(y_1, y_2)(4)$.

== Ecuaciones de coeficientes constantes

#set enum(numbering: "1.", start: 1, spacing: 1.8em)

+ Halle la solución general:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.2em,
    [a) $y'' + 2y' - 3y = 0$], [b) $y'' + 3y' + 2y = 0$],
    [c) $6y'' - y' - y = 0$], [d) $2y'' - 3y' + y = 0$],
    [e) $y'' + 5y' = 0$], [f) $4y'' - 9y = 0$],
    [g) $y'' - 9y' + 9y = 0$], [h) $y'' - 2y' - 2y = 0$],
  )

+ Resuelva el PVI, trace la gráfica y describa su comportamiento cuando $x -> oo$:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $y'' + y' - 2y = 0, quad y(0) = 1, quad y'(0) = 1$
  + $y'' + 4y' + 3y = 0, quad y(0) = 2, quad y'(0) = -1$
  + $6y'' - 5y' + y = 0, quad y(0) = 4, quad y'(0) = 0$
  + $y'' + 3y' = 0, quad y(0) = -2, quad y'(0) = 3$
  + $y'' + 8y' - 9y = 0, quad y(1) = 1, quad y'(1) = 0$
  + $4y'' - y = 0, quad y(-2) = 1, quad y'(-2) = -1$

+ Encuentre $alpha$ tal que la solución de $y'' - y' - 2y = 0, quad y(0) = alpha, quad y'(0) = 2$ tienda a $0$ cuando $x -> oo$.

+ Halle $beta$ tal que la solución de $4y'' - y = 0, quad y(0) = 2, quad y'(0) = beta$ tienda a $0$ cuando $x -> oo$.

+ Halle la solución general (raíces complejas y reales):
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.2em,
    [a) $y'' - 2y' + 2y = 0$], [b) $y'' - 2y' + 6y = 0$],
    [c) $y'' + 2y' - 8y = 0$], [d) $y'' + 2y' + 2y = 0$],
    [e) $y'' + 6y' + 13y = 0$], [f) $4y'' + 9y = 0$],
    [g) $y'' + 2y' + 1.25y = 0$], [h) $9y'' + 9y' - 4y = 0$],
    [i) $y'' + y' + 1.25y = 0$], [j) $y'' + 4y' + 6.25y = 0$],
  )

+ Resuelva el PVI (raíces complejas):
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $y'' + 4y = 0, quad y(0) = 0, quad y'(0) = 1$
  + $y'' + 4y' + 5y = 0, quad y(0) = 1, quad y'(0) = 0$
  + $y'' - 2y' + 5y = 0, quad y(pi/2) = 0, quad y'(pi/2) = 2$
  + $y'' + y = 0, quad y(pi/3) = 2, quad y'(pi/3) = -4$
  + $y'' + y' + 1.25y = 0, quad y(0) = 3, quad y'(0) = 1$
  + $y'' + 2y' + 2y = 0, quad y(pi/4) = 2, quad y'(pi/4) = -2$

+ Halle la solución general (raíces repetidas y mixtas):
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.2em,
    [a) $y'' - 2y' + y = 0$], [b) $9y'' + 6y' + y = 0$],
    [c) $4y'' - 4y' - 3y = 0$], [d) $4y'' + 12y' + 9y = 0$],
    [e) $y'' - 2y' + 10y = 0$], [f) $y'' - 6y' + 9y = 0$],
    [g) $4y'' + 17y' + 4y = 0$], [h) $16y'' + 24y' + 9y = 0$],
    [i) $25y'' - 20y' + 4y = 0$], [j) $2y'' + 2y' + y = 0$],
  )

+ Resuelva el PVI (raíces repetidas):
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $9y'' - 12y' + 4y = 0, quad y(0) = 2, quad y'(0) = -1$
  + $y'' - 6y' + 9y = 0, quad y(0) = 0, quad y'(0) = 2$
  + $9y'' + 6y' + 82y = 0, quad y(0) = -1, quad y'(0) = 2$
  + $y'' + 4y' + 4y = 0, quad y(-1) = 2, quad y'(-1) = 1$

+ Resuelva cada PVI:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $y'' + 16y = 0, quad y(0) = 2, quad y'(0) = -2$
  + $y'' - y = 0, quad y(0) = y'(0) = 1$
  + $y'' + 6y' + 5y = 0, quad y(0) = 0, quad y'(0) = 3$
  + $y'' - 8y' + 17y = 0, quad y(0) = 4, quad y'(0) = -1$
  + $2y'' - 2y' + y = 0, quad y(0) = -1, quad y'(0) = 0$
  + $y'' - 2y' + y = 0, quad y(0) = 5, quad y'(0) = 10$
  + $y'' + y' + 2y = 0, quad y(0) = y'(0) = 0$
  + $4y'' - 4y' - 3y = 0, quad y(0) = 1, quad y'(0) = 5$
  + $y'' - 3y' + 2y = 0, quad y(1) = 0, quad y'(1) = 1$
  + $y'' + y = 0, quad y(pi/3) = 0, quad y'(pi/3) = 2$

== Ecuaciones de Cauchy-Euler

#set enum(numbering: "1.", start: 1, spacing: 1.8em)

+ *Ecuación de Euler.* Demuestre que $z = ln x$ transforma $x^2 y'' + alpha x y' + beta y = 0$ ($x > 0$) en una EDO de coeficientes constantes. <tap7-euler-sust>
  Resuelva para $x > 0$:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.2em,
    [a) $x^2 y'' + x y' + y = 0$], [b) $x^2 y'' + 4x y' + 2y = 0$],
    [c) $x^2 y'' + 3x y' + 1.25y = 0$], [d) $x^2 y'' - 4x y' - 6y = 0$],
  )

+ Aplique la sustitución de #link(<tap7-euler-sust>)[sustitución de Euler] para resolver:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.2em,
    [a) $x^2 y'' - 3x y' + 4y = 0, quad x > 0$],
    [b) $x^2 y'' + 2x y' + 0.25y = 0, quad x > 0$],
  )

+ Resuelva las ecuaciones de Cauchy-Euler:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.2em,
    [a) $x^2 y'' - 2y = 0$], [b) $4x^2 y'' + y = 0$],
    [c) $x y'' + y' = 0$], [d) $x y'' - y' = 0$],
    [e) $x^2 y'' + x y' + 4y = 0$], [f) $x^2 y'' + 5x y' + 3y = 0$],
    [g) $x^2 y'' - 3x y' - 2y = 0$], [h) $x^2 y'' + 3x y' - 4y = 0$],
    [i) $25x^2 y'' + 25x y' + y = 0$], [j) $4x^2 y'' + 4x y' + y = 0$],
    [k) $x^2 y'' + 5x y' + 4y = 0$], [l) $x^2 y'' + 8x y' + 6y = 0$],
    [m) $x^2 y'' - x y' + 2y = 0$], [n) $x^2 y'' - 7x y' + 41y = 0$],
    [o) $3x^2 y'' + 6x y' + y = 0$], [p) $2x^2 y'' + x y' + y = 0$],
  )

== EDO lineales de 2.º orden no homogéneas
=== Método de los coeficientes indeterminados

#set enum(numbering: "1.", start: 1, spacing: 1.6em)

+ Considere $y'' + 2 a y' + a^2 y = 0$: <tap7-abel-doble>
  a) Demuestre que $r_1 = r_2 = -a$, por lo que $y_1 = e^(-a x)$ es solución.
  b) Aplique la fórmula de Abel (#link(<tap7-abel-2>)[fórmula de Abel]) para demostrar $W(x) = c_1 e^(-2 a x)$.
  c) Con $y_1 = e^(-a x)$ y el inciso b), demuestre que $y_2 = x e^(-a x)$ es una segunda solución L.I.

+ Resuelva por coeficientes indeterminados:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.0em,
    [1. $y'' + 3y' + 2y = 6$], [2. $4y'' + 9y = 15$],
    [3. $y'' - 10y' + 25y = 30x + 3$], [4. $y'' + y' - 6y = 2x$],
    [5. $1/4 y'' + y' + y = x^2 - 2x$], [6. $y'' - 8y' + 20y = 100x^2 - 26x e^x$],
    [7. $y'' + 3y = -48x^2 e^(3x)$], [8. $4y'' - 4y' - 3y = cos 2x$],
    [9. $y'' - y' = -3$], [10. $y'' + 2y' = 2x + 5 - e^(-2x)$],
    [11. $y'' - y' + 1/4 y = 3 + e^(x/2)$], [12. $y'' - 16y = 2e^(4x)$],
    [13. $y'' + 4y = 3 sin 2x$], [14. $y'' + 4y = (x^2 - 3) sin 2x$],
    [15. $y'' + y = 2x sin x$], [16. $y'' - 5y' = 2x^3 - 4x^2 - x + 6$],
    [17. $y'' - 2y' + 5y = e^x cos 2x$], [18. $y'' - 2y' + 2y = e^(2x)(cos x - 3 sin x)$],
    [19. $y'' + 2y' + y = sin x + 3 cos 2x$], [20. $y'' + 2y' - 24y = 16 - (x + 2)e^(4x)$],
  )

+ Resuelva los PVI:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $y'' + 4y = -2, quad y(pi/8) = 1/2, quad y'(pi/8) = 2$
  + $2y'' + 3y' - 2y = 14x^2 - 4x - 11, quad y(0) = 0, quad y'(0) = 0$
  + $5y'' + y' = -6x, quad y(0) = 0, quad y'(0) = -10$
  + $y'' + 4y' + 4y = (3 + x)e^(-2x), quad y(0) = 2, quad y'(0) = 5$
  + $y'' + 4y' + 5y = 35e^(-4x), quad y(0) = -3, quad y'(0) = 1$
  + $y'' - y = cosh x, quad y(0) = 2, quad y'(0) = 12$
  + $(dif^2 x)/(dif t^2) + omega^2 x = F_0 sin omega t, quad x(0) = 0, quad x'(0) = 0$
  + $(dif^2 x)/(dif t^2) + omega^2 x = F_0 cos gamma t, quad x(0) = 0, quad x'(0) = 0$

=== Método de variación de parámetros

#set enum(numbering: "1.", start: 1, spacing: 1.6em)

+ Halle una solución particular por variación de parámetros y compruébela por coeficientes indeterminados:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.0em,
    [a) $y'' - 5y' + 6y = 2e^x$], [b) $y'' - y' - 2y = 2e^(-x)$],
    [c) $y'' + 2y' + y = 3e^(-x)$], [d) $4y'' - 4y' + y = 16e^(x/2)$],
  )

+ Encuentre la solución general ($g(x)$ continua arbitraria en k y l):
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 1.0em,
    [a) $y'' + y = tan x, quad 0 < x < pi/2$], [b) $y'' + 9y = 9 sec^2 3x, quad 0 < x < pi/6$],
    [c) $y'' + 4y' + 4y = x^(-2) e^(-2x), quad x > 0$], [d) $y'' + 4y = 3 csc 2x, quad 0 < x < pi/2$],
    [e) $4y'' + y = 2 sec(x/2), quad -pi < x < pi$], [f) $y'' - 2y' + y = e^x / (1 + x^2)$],
    [g) $y'' - 5y' + 6y = g(x)$], [h) $y'' + 4y = g(x)$],
  )

+ Compruebe que $y_1, y_2$ resuelven la homogénea y halle una solución particular de la no homogénea:
  #set enum(numbering: "a)", start: 1, spacing: 1.2em)
  + $x^2 y'' - 2y = 3x^2 - 1, quad x > 0; quad y_1 = x^2, quad y_2 = x^(-1)$
  + $x^2 y'' - x(x + 2)y' + (x + 2)y = 2x^3, quad x > 0; quad y_1 = x, quad y_2 = x e^x$
  + $x y'' - (1 + x)y' + y = x^2 e^(2x), quad x > 0; quad y_1 = 1 + x, quad y_2 = e^x$
  + $(1 - x)y'' + x y' - y = 2(x - 1)^2 e^(-x), quad 0 < x < 1; quad y_1 = e^x, quad y_2 = x$
  + $x^2 y'' - 3x y' + 4y = x^2 ln x, quad x > 0; quad y_1 = x^2, quad y_2 = x^2 ln x$
  + $x^2 y'' + x y' + (x^2 - 0.25)y = 3x^(3/2) sin x, quad x > 0; quad y_1 = x^(-1/2) sin x, quad y_2 = x^(-1/2) cos x$
  + $(1 - x)y'' + x y' - y = g(x), quad 0 < x < 1; quad y_1 = e^x, quad y_2 = x$
  + $x^2 y'' + x y' + (x^2 - 0.25)y = g(x), quad x > 0; quad y_1 = x^(-1/2) sin x, quad y_2 = x^(-1/2) cos x$

+ Resuelva por variación de parámetros e indique un intervalo de definición:
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 0.9em,
    [1. $y'' + y = sec x$], [2. $y'' + y = tan x$],
    [3. $y'' + y = sin x$], [4. $y'' + y = sec x tan x$],
    [5. $y'' + y = cos^2 x$], [6. $y'' + y = sec^2 x$],
    [7. $y'' - y = cosh x$], [8. $y'' - y = sinh 2x$],
    [9. $y'' - 4y = e^(2x) / x$], [10. $y'' - 9y = (9x) / e^(3x)$],
    [11. $y'' + 3y' + 2y = 1 / (1 + e^x)$], [12. $y'' - 3y' + 2y = e^(3x) / (1 + e^x)$],
    [13. $y'' + 3y' + 2y = sin e^x$], [14. $y'' - 2y' + y = e^x arctan x$],
    [15. $y'' - 2y' + y = e^x / (1 + x^2)$], [16. $y'' - 2y' + 2y = e^x sec x$],
    [17. $y'' + 2y' + y = e^(-x) ln x$], [18. $y'' + 10y' + 25y = e^(-10x) / x^2$],
    [19. $3y'' - 6y' + 30y = e^x tan 3x$], [20. $4y'' - 4y' + y = e^(x/2) sqrt(1 - x^2)$],
  )