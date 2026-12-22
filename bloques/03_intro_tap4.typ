// bloques/01_intro_tap4.typ
#import "../template.typ": nota-correlacion
= Introducción de Ecuaciones Diferenciales (TAP 4)
== Definición, tipo, orden, linealidad y forma estándar

En cada uno de los problemas 1 a 6, determine el orden de la ecuación diferencial dada; diga también si la ecuación es lineal o no lineal:

#show math.equation: math.display
#set enum(numbering: "1.", start: 1, spacing: 1.8em)

+ $x^2 (d^2 y)/(d x^2) + x (d y)/(d x) + 2y = sin x$
+ $(1 + y^2) (d^2 y)/(d x^2) + x (d y)/(d x) + y = e^x$
+ $(d^4 y)/(d x^4) + (d^3 y)/(d x^3) + (d^2 y)/(d x^2) + (d y)/(d x) + y = 1$
+ $(d y)/(d x) + x y^2 = 0$
+ $(d^2 y)/(d x^2) + sin(x + y) = sin x$
+ $(d^3 y)/(d x^3) + x (d y)/(d x) + (cos^2 x) y = x^3$

En cada uno de los problemas 7 a 14, verifique que la función o funciones que se dan son una solución de la ecuación diferencial:

#set enum(numbering: "1.", start: 7, spacing: 1.8em)

+ $y'' - y = 0 quad y_1(x) = e^x, quad y_2(x) = cosh x$
+ $y'' + 2y' - 3y = 0 quad y_1(x) = e^(-3x), quad y_2(x) = e^x$
+ $x y' - y = x^2 quad y = 3x + x^2$
+ $y'''' + 4y''' + 3y = x quad y_1(x) = x/3, quad y_2(x) = e^(-x) + x/3$
+ $2x^2 y'' + 3x y' - y = 0, quad x > 0 quad y_1(x) = x^(1/2), quad y_2(x) = x^(-1)$
+ $x^2 y'' + 5x y' + 4y = 0, quad x > 0 quad y_1(x) = x^(-2), quad y_2(x) = x^(-2) ln x$
+ $y'' + y = sec x, quad 0 < x < pi/2 quad y = (cos x) ln cos x + x sin x$
+ $y' - 2x y = 1 quad y = e^(x^2) integral_0^x e^(-t^2) dif t + e^(x^2)$

En cada uno de los problemas 27 a 32, verifique que la función o funciones dadas son una solución de la ecuación diferencial parcial correspondiente:

#set enum(numbering: "1.", start: 27, spacing: 1.8em)

+ $u_(x x) + u_(y y) = 0 quad u_1(x, y) = cos x cosh y, quad u_2(x, y) = ln(x^2 + y^2)$
+ $alpha^2 u_(x x) = u_t quad u_1(x, t) = e^(-alpha^2 t) sin x, quad u_2(x, t) = e^(-alpha^2 lambda^2 t) sin(lambda x), quad lambda "es una constante real"$
+ $a^2 u_(x x) = u_(t t) quad u_1(x, t) = sin(lambda x) sin(lambda a t), quad u_2(x, t) = sin(x - a t), quad lambda "es una constante real"$
+ $u_(x x) + u_(y y) + u_(z z) = 0 quad u = (x^2 + y^2 + z^2)^(-1/2), quad (x, y, z) != (0, 0, 0)$
+ $alpha^2 u_(x x) = u_t quad u = (pi / t)^(1/2) e^(-x^2 / (4 alpha^2 t)), quad t > 0$
+ $a^2 u_(x x) = u_(t t) quad u = f(x - a t) + g(x + a t),$ \
  #h(1.5em) en donde $f$ y $g$ son funciones doblemente diferenciables.

== Campos direccionales e isóclinas

En cada uno de los problemas 33 a 40 use una computadora, de ser posible, para hacer un esquema del campo direccional de la ecuación diferencial dada. Con base en el campo direccional, determine el comportamiento de $y$ cuando $x -> oo$: <tap4-campos-33-40>

#set enum(numbering: "1.", start: 1, spacing: 1.8em)
#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  enum.item(33)[$y' = -1 - 2y$],
  enum.item(34)[$y' = y + 2$],
  enum.item(35)[$y' = -2 + x - y$],
  enum.item(36)[$y' = x e^(-2x) - 2y$],
  enum.item(37)[$y' = e^(-x) + y$],
  enum.item(38)[$y' = x + 2y$],
  enum.item(39)[$y' = y(4 - y)$],
  enum.item(40)[$y' = -y(5 - y)$],
)

*Isóclinas.* Si es necesario trazar manualmente el campo direccional de la ecuación diferencial $y' = f(x, y)$, es útil observar que la pendiente $y'$ de la solución tiene el valor constante $c$ en todos los puntos de la curva $f(x, y) = c$. Estas curvas se denominan *isóclinas*. Para ecuaciones relativamente simples es posible trazar el campo direccional dibujando unas cuantas isóclinas y luego insertar los segmentos rectilíneos tangentes a la solución en varios puntos de cada una. En cada uno de los problemas del 41 al 46, determine las isóclinas y después úselas para trazar el campo direccional. Compruebe su dibujo usando una computadora, si es posible. <tap4-isoclinas-41-46>

#nota-correlacion[
  Extiende el análisis cualitativo de #link(<tap4-campos-33-40>)[problemas 33 a 40]: primero obtén las curvas de nivel $f(x, y) = c$ (isóclinas), coloca los segmentos de pendiente $c$ sobre ellas y contrasta el comportamiento asintótico al que apunta el campo.
]

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  enum.item(41)[$y' = 3 - 2y$],
  enum.item(42)[$y' = -y(1 + y^2)$],
  enum.item(43)[$y' = (1 - y)(2 - y)$],
  enum.item(44)[$y' = 2x - 3y$],
  enum.item(45)[$y' = x^2 + y^2$],
  enum.item(46)[$y' = 1 - x y$],
)

== Familia $n$-paramétrica de soluciones y solución singular

#set enum(numbering: "1.", start: 41, spacing: 1.8em)

+ $x y' - 2y = 0 quad y = cases(-x^2 & "si" x < 0, x^2 & "si" x >= 0)$ <tap4-tramos-41>
+ $(y')^2 = 9x y quad y = cases(0 & "si" x < 0, x^3 & "si" x >= 0)$ <tap4-tramos-42>
+ Una familia monoparamétrica de soluciones de $y' = y^2 - 1$ es
  $ y = (1 + c e^(2x)) / (1 - c e^(2x)) $
  Determine por inspección una solución singular de esa ecuación diferencial. <tap4-singular-43>
+ En la teoría de soluciones implícitas/explícitas, $y = sqrt(4 - x^2)$ y $y = -sqrt(4 - x^2)$ son soluciones de $(d y) / (d x) = -x / y$ en el intervalo $(-2, 2)$. Explique por qué
  $ y = cases(sqrt(4 - x^2) & "si" -2 < x < 0, -sqrt(4 - x^2) & "si" 0 <= x < 2) $
  no es derivable/válida en todo el intervalo de la misma forma que en #link(<tap4-tramos-41>)[ejercicio 41] y #link(<tap4-tramos-42>)[ejercicio 42]. <tap4-tramos-44>

#nota-correlacion[
  Compara el empalme de ramas en #link(<tap4-tramos-41>)[ejercicio 41] y #link(<tap4-tramos-42>)[ejercicio 42] con #link(<tap4-tramos-44>)[ejercicio 44]: verificar que la función sea continua no basta; debe satisfacer la EDO en el punto de empalme.
]

== Problemas del valor inicial

En los problemas 1 a 10, determine una región del plano $x y$ para la cual la ecuación diferencial dada tenga una solución única que pase por un punto $(x_0, y_0)$ en la región:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  enum.item(1)[$(d y) / (d x) = y^(2/3)$],
  enum.item(2)[$(d y) / (d x) = sqrt(x y)$],
  enum.item(3)[$x (d y) / (d x) = y$],
  enum.item(4)[$(d y) / (d x) - y = x$],
  enum.item(5)[$(4 - y^2) y' = x^2$],
  enum.item(6)[$(1 + y^3) y' = x^2$],
  enum.item(7)[$(x + y^2) y' = y^2$],
  enum.item(8)[$(y - x) y' = y + x$],
  enum.item(9)[$(d y) / (d x) = x^3 cos y$],
  enum.item(10)[$(d y) / (d x) = (x - 1) e^(y / (x - 1))$],
)