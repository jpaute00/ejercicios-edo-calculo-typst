// bloques/07_sucesiones_series.typ
#import "../template.typ": nota-correlacion

#show math.equation: math.display

= Sucesiones y series infinitas (TAP1)
== Formas de representación, convergencia, acotamiento, monotonía, teorema del emparedado, teorema de valor absoluto y teorema de la sucesión monótona y acotada

=== Primeros cinco términos y límite (Conjunto 9.1)

En los problemas del 1 al 20 se da una fórmula explícita para $a_n$. Escriba los primeros cinco términos de ${a_n}$, determine si la sucesión converge o diverge y, si converge, determine $lim_(n -> oo) a_n$.

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.2em,
  column-gutter: 2em,
  [1. $a_n = n / (3n - 1)$], [2. $a_n = (3n + 2) / (n + 1)$],
  [3. $a_n = (4n^2 + 2) / (n^2 + 3n - 1)$], [4. $a_n = (3n^2 + 2) / (2n - 1)$],
  [5. $a_n = (n^3 + 3n^2 + 3n) / (n + 1)^3$], [6. $a_n = sqrt(3n^2 + 2) / (2n + 1)$],
  [7. $a_n = (-1)^n n / (n + 2)$], [8. $a_n = (n cos(n pi)) / (2n - 1)$],
  [9. $a_n = cos(n pi) / n$], [10. $a_n = e^n sin n$],
  [11. $a_n = e^(2n) / (n^2 + 3n - 1)$], [12. $a_n = e^(2n) / 4^n$],
  [13. $a_n = (-pi)^n / 5^n$], [14. $a_n = (1/4)^n + 3^(n/2)$],
  [15. $a_n = 2 + (0.99)^n$], [16. $a_n = n^(100) / e^n$],
  [17. $a_n = (ln n) / sqrt(n)$], [18. $a_n = ln(1/n) / sqrt(2n)$],
  [19. $a_n = (1 + 2/n)^(n/2)$], [20. $a_n = (2n)^(1/(2n))$],
)

=== Primeros cuatro términos, convergencia y apoyo gráfico

En los ejercicios 21 al 40, escriba los primeros cuatro elementos de la sucesión y determine si es convergente o divergente. Si la sucesión converge, calcule su límite y apoye gráficamente la respuesta.

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.2em,
  column-gutter: 1.5em,
  [21. ${(n + 1) / (2n - 1)}$],
  [22. ${(2n^2 + 1) / (3n^2 - n)}$],
  [23. ${(n^2 + 1) / n}$],
  [24. ${(3n^3 + 1) / (2n^2 + n)}$],
  [25. ${(3 - 2n^2) / (n^2 + 1)}$],
  [26. ${e^n / n}$],
  [27. ${(ln n) / n^2}$],
  [28. ${log_b n / n}, quad b > 1$],
  [29. ${tanh n}$],
  [30. ${sinh n}$],
  [31. ${n / (n + 1) sin((n pi) / 2)}$],
  [32. ${sinh n / sin n}$],
  [33. ${1 / (sqrt(n^2 + 1) - n)}$],
  [34. ${sqrt(n + 1) - sqrt(n)}$],
  [],
)

#set enum(numbering: "1.", start: 35, spacing: 1.2em)
+ ${(1 + 1/(3n))^n}$ _Sugerencia:_ $lim_(x -> 0) (1 + x)^(1/x) = e$.
+ ${(1 + 2/n)^n}$ _Ver sugerencia del ejercicio 35._

#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  row-gutter: 1.1em,
  column-gutter: 1.2em,
  [37. ${2^(1/n)}$],
  [38. ${(1/2)^(1/n)}$],
  [39. ${n / 2^n}$],
  [40. ${cos(n pi)}$],
)

=== Fórmula explícita a partir de los términos

En los problemas 41 al 50 determine una fórmula explícita $a_n = underline(#h(3em))$ para cada sucesión, determine si la sucesión converge o diverge y, si converge, determine $lim_(n -> oo) a_n$.

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.3em,
  column-gutter: 2em,
  [41. $1/2, 2/3, 3/4, 4/5, dots.c$],
  [42. $1/2^2, 2/2^3, 3/2^4, 4/2^5, dots.c$],
  [43. $-1, 2/3, -3/5, 4/7, -5/9, dots.c$],
  [44. $1, 1/(1 - 1/2), 1/(1 - 2/3), 1/(1 - 3/4), dots.c$],
  [45. $1, 2/(2^2 - 1^2), 3/(3^2 - 2^2), 4/(4^2 - 3^2), dots.c$],
  [46. $1/(2 - 1/2), 2/(3 - 1/3), 3/(4 - 1/4), 4/(5 - 1/5), dots.c$],
  [47. $sin 1, 2 sin(1/2), 3 sin(1/3), 4 sin(1/4), dots.c$],
  [48. $-1/3, 4/9, -9/27, 16/81, dots.c$],
  [49. $2, 1, 2^3/3^2, 2^4/4^2, 2^5/5^2, dots.c$],
  [50. $1 - 1/2, 1/2 - 1/3, 1/3 - 1/4, 1/4 - 1/5, dots.c$],
)

=== Convergencia por monotonía y acotación (sucesión monótona acotada)

En los problemas 51 al 56 escriba los primeros cuatro términos de la sucesión ${a_n}$. Después demuestre que converge aplicando el criterio de sucesión monótona y acotada (antes _teorema D_).

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.3em,
  column-gutter: 2em,
  [51. $a_n = (4n - 3) / 2^n$],
  [52. $a_n = n / (n + 1) (2 - 1/n^2)$],
  [53. $a_n = (1 - 1/4)(1 - 1/9) dots.c (1 - 1/n^2), quad n >= 2$],
  [54. $a_n = 1 + 1/(2!) + 1/(3!) + dots.c + 1/(n!)$],
  [55. $a_1 = 1, quad a_(n + 1) = 1 + 1/2 a_n$],
  [56. $a_1 = 2, quad a_(n + 1) = 1/2 (a_n + 2/a_n)$],
)

=== Monotonía

En los ejercicios 57 al 72, determine si la sucesión es creciente, decreciente o no es monótona.

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.2em,
  column-gutter: 1.5em,
  [57. ${(3n - 1) / (4n + 5)}$],
  [58. ${(2n - 1) / (4n - 1)}$],
  [59. ${(1 - 2n^2) / n^2}$],
  [60. ${sin(n pi)}$],
  [61. ${cos(1/3 n pi)}$],
  [62. ${(n^3 - 1) / n}$],
  [63. ${1 / (n + sin(n^2))}$],
  [64. ${2^n / (1 + 2^n)}$],
  [65. ${5^n / (1 + 5^(2n))}$],
  [66. ${(2n)! / 5^n}$],
  [67. ${n! / 3^n}$],
  [68. ${n / 2^n}$],
  [69. ${n^n / n!}$],
  [70. ${n^2 + (-1)^n n}$],
  [],
)

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.2em,
  column-gutter: 2em,
  [71. ${n! / (1 dot 3 dot 5 dot.c (2n - 1))}$],
  [72. ${(1 dot 3 dot 5 dot.c (2n - 1)) / (2^n dot n!)}$],
)

=== Acotación

En los ejercicios 73 y 74, determine si la sucesión es acotada.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 2em,
  [73. ${(n^2 + 3) / (n + 1)}$],
  [74. ${3 - (-1)^(n - 1)}$],
)

=== Convergencia por valor absoluto (criterio de $|a_n|$)

En los ejercicios 75 al 84, demuestre que la sucesión converge verificando el comportamiento de $|a_n|$ (antes _teorema 8.2.10_).

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.1em,
  column-gutter: 2em,
  [75. La sucesión del ejercicio 57.],
  [76. ${n / 3^(n + 1)}$],
  [77. ${(1 dot 3 dot 5 dot.c (2n - 1)) / (2 dot 4 dot 6 dot.c (2n))}$],
  [78. La sucesión del ejercicio 66.],
  [79. La sucesión del ejercicio 67.],
  [80. La sucesión del ejercicio 70.],
  [81. La sucesión del ejercicio 73.],
  [82. La sucesión del ejercicio 74.],
  [83. ${n^2 / 2^n}$],
  [84. ${k^(1/n)}, quad k > 1$],
)

= Series Numéricas (TAP2)
== Definición, convergencia usando la sucesión de sumas parciales

=== Integrales impropias de referencia (problemas 1 a 24)

Evalúe cada integral impropia o demuestre que diverge:

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.4em,
  column-gutter: 1.4em,
  [1. $integral_100^oo e^x dif x$],
  [2. $integral_(-oo)^(-5) (dif x) / x^4$],
  [3. $integral_1^oo 2x e^(-x^2) dif x$],
  [4. $integral_(-oo)^1 e^(4x) dif x$],
  [5. $integral_9^oo (x dif x) / sqrt(1 + x^2)$],
  [6. $integral_1^oo (dif x) / sqrt(pi x)$],
  [7. $integral_1^oo (dif x) / x^(1.00001)$],
  [8. $integral_10^oo x / (1 + x^2) dif x$],
  [9. $integral_1^oo (dif x) / x^(0.99999)$],
  [10. $integral_1^oo x / (1 + x^2)^2 dif x$],
  [11. $integral_e^oo 1 / (x ln x) dif x$],
  [12. $integral_e^oo (ln x) / x dif x$],
  [13. $integral_2^oo (ln x) / x^2 dif x$],
  [14. $integral_1^oo x e^(-x) dif x$],
  [15. $integral_(-oo)^1 (dif x) / (2x - 3)^3$],
  [16. $integral_4^oo (dif x) / (pi - x)^(2/3)$],
  [17. $integral_(-oo)^oo x / sqrt(x^2 + 9) dif x$],
  [18. $integral_(-oo)^oo (dif x) / (x^2 + 16)^2$],
  [19. $integral_(-oo)^oo 1 / (x^2 + 2x + 10) dif x$],
  [20. $integral_(-oo)^oo x / e^(2 abs(x)) dif x$],
  [21. $integral_(-oo)^oo "sech" x dif x$],
  [22. $integral_1^oo "csch" x dif x$],
  [23. $integral_0^oo e^(-x) cos x dif x$],
  [24. $integral_0^oo e^(-x) sin x dif x$],
)

== Criterios y teorema básicos de series infinitas

=== Problemas 1 al 14: longitud de arco exacta

En los ejercicios 1 a 14, calcule la longitud de arco exacta de la curva definida por el conjunto dado de ecuaciones paramétricas. Trace la curva en la graficadora y observe si la longitud de arco aparente que se muestra en la gráfica apoya la respuesta.

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.2em,
  column-gutter: 1.8em,
  [1. $x = 1/2 t^2 + t, quad y = 1/2 t^2 - t$; de $t = 0$ a $t = 1$],
  [2. $x = 3t^2, quad y = 2t^3$; de $t = 0$ a $t = 3$],
  [3. $x = t^2 + 2t, quad y = t^2 - 2t$; de $t = 0$ a $t = 2$],
  [4. $x = t^3, quad y = 3t^2$; de $t = -2$ a $t = 0$],
  [5. $x = 2t^2, quad y = 2t^3$; de $t = 1$ a $t = 2$],
  [6. $x = t, quad y = cosh t$; de $t = 0$ a $t = 3$],
  [7. $x = 3e^(2t), quad y = -4e^(2t)$; de $t = 0$ a $t = ln 5$],
  [8. $x = t^2 + 3, quad y = 3t^2$; de $t = 1$ a $t = 4$],
  [9. $x = e^t cos t, quad y = e^t sin t$; de $t = 0$ a $t = 1$],
  [10. $x = ln sin t, quad y = t + 1$; de $t = 1/6 pi$ a $t = 1/2 pi$],
  [11. $x = tan^(-1) t, quad y = 1/2 ln(t^2 + 1)$; de $t = 0$ a $t = 1$],
  [12. $x = 2(cos t + t sin t), quad y = 2(sin t - t cos t)$; de $t = 0$ a $t = 1/3 pi$],
  [13. $x = 4 sin 2t, quad y = 4 cos 2t$; de $t = 0$ a $t = pi$],
  [14. $x = e^(-t) cos t, quad y = e^(-t) sin t$; de $t = 0$ a $t = pi$],
)

=== Problemas 15 al 22: longitud de arco aproximada

En los ejercicios 15 a 22, utilice NINT en la graficadora para obtener un valor aproximado con cuatro dígitos significativos de la longitud de arco de la curva definida por las ecuaciones paramétricas dadas.

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.2em,
  column-gutter: 1.8em,
  [15. $x = t + 2, quad y = 4t^2 + t$; de $t = 0$ a $t = 3$],
  [16. $x = 2t^2 + 3t, quad y = 2t - 1$; de $t = 1$ a $t = 2$],
  [17. $x = 3 cos t, quad y = 2 sin t$; de $t = 0$ a $t = 1/2 pi$],
  [18. $x = 2 sec t, quad y = 3 tan t$; de $t = 0$ a $t = 1/4 pi$],
  [19. $x = 8 tan t, quad y = 6 sec t$; de $t = 3/4 pi$ a $t = pi$],
  [20. $x = e^t, quad y = ln t$; de $t = 1$ a $t = 5$],
  [21. $x = 4 - t^2, quad y = t^2 + 4t$; de $t = -4$ a $t = 4$],
  [22. $x = 3t, quad y = 4t^3$; de $t = -1$ a $t = 1$],
)

=== Problemas 23 al 27: aplicaciones y demostraciones

#set enum(numbering: "1.", start: 23, spacing: 1.2em)
+ Calcule la longitud de la hipocicloide completa de cuatro cúspides:
  $ x = a cos^3 t quad "y" quad y = a sin^3 t $
+ Calcule la longitud de un arco de la cicloide:
  $ x = a(t - sin t) quad "y" quad y = a(1 - cos t) $
+ Calcule la longitud de la tractriz:
  $ x = t - a tanh(t/a) quad "y" quad y = a "sech"(t/a) $
  desde $t = a$ a $t = 2a$.
+ Determine la distancia recorrida por una tachuela clavada en la llanta de una rueda de bicicleta si su radio es de $40$ cm y la bicicleta recorre una distancia de $50 pi$ m. _Sugerencia:_ la trayectoria de la tachuela es una cicloide.
+ *a)* Demuestre que la curva definida por las ecuaciones paramétricas
  $ x = a sin t quad "y" quad y = b cos t, quad a > b $
  es una elipse.
  *b)* Si $C$ es la longitud de la elipse del inciso (a), demuestre que
  $ C = 4 integral_0^(pi/2) a sqrt(1 - k^2 sin^2 t) dif t $
  donde $k^2 = (a^2 - b^2) / a^2 < 1$. Esta integral se denomina _integral elíptica_ y no puede evaluarse exactamente en términos de funciones elementales.

=== Integrales impropias y aplicaciones (Sección 8.3 [2])

En los problemas del 1 al 8 evalúe cada integral impropia o demuestre que diverge:

#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  row-gutter: 1.3em,
  column-gutter: 1.2em,
  [1. $integral_100^oo e^x dif x$],
  [2. $integral_(-oo)^(-5) (dif x) / x^4$],
  [3. $integral_1^oo 2x e^(-x^2) dif x$],
  [4. $integral_(-oo)^1 e^(4x) dif x$],
  [5. $integral_9^oo (x dif x) / sqrt(1 + x^2)$],
  [6. $integral_1^oo (dif x) / sqrt(pi x)$],
  [7. $integral_1^oo (dif x) / x^(1.00001)$],
  [8. $integral_10^oo x / (1 + x^2) dif x$],
)

En los problemas del 14 al 24 evalúe cada integral impropia o demuestre que diverge:

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.3em,
  column-gutter: 1.5em,
  [14. $integral_1^oo x e^(-x) dif x$],
  [15. $integral_(-oo)^1 (dif x) / (2x - 3)^3$],
  [16. $integral_4^oo (dif x) / (pi - x)^(2/3)$],
  [17. $integral_(-oo)^oo x / sqrt(x^2 + 9) dif x$],
  [18. $integral_(-oo)^oo (dif x) / (x^2 + 16)^2$],
  [19. $integral_(-oo)^oo 1 / (x^2 + 2x + 10) dif x$],
  [20. $integral_(-oo)^oo x / e^(2 abs(x)) dif x$],
  [21. $integral_(-oo)^oo "sech" x dif x$],
  [22. $integral_1^oo "csch" x dif x$],
  [23. $integral_0^oo e^(-x) cos x dif x$],
  [24. $integral_0^oo e^(-x) sin x dif x$],
  [],
)

#set enum(numbering: "1.", start: 25, spacing: 1.2em)
+ Encuentre el área de la región bajo la curva $y = 2 / (4x^2 - 1)$ a la derecha de $x = 1$. _Sugerencia:_ utilice fracciones parciales.
+ Encuentre el área de la región bajo la curva $y = 1 / (x^2 + x)$ a la derecha de $x = 1$.
+ Suponga que la Ley de Newton para la fuerza debida a la gravedad tuviese la forma $-k / x$ en lugar de $-k / x^2$ (véase el ejemplo 3). Demuestre que entonces sería imposible enviar cualquier cosa fuera del campo de atracción terrestre.
+ Si una cápsula de $1000$ libras sólo pesa $165$ libras en la Luna (con radio de $1080$ millas), ¿cuánto trabajo se hace al impulsar esta cápsula fuera del campo de atracción gravitacional de la Luna? (Véase el ejemplo 3.)
+ Supóngase que una compañía espera que su utilidad anual dentro de $t$ años sea $f(t)$ dólares y que se considera que el interés se compone de manera continua a una tasa anual de $r$. Entonces el valor presente de todas las utilidades futuras (UF) puede demostrarse que es
  $ "FP" = integral_0^oo e^(-r t) f(t) dif t $
  Encuentre la UF si $r = 0.08$ y $f(t) = 100 thin 000$.
+ Resuelva el problema 29 suponiendo que $f(t) = 100 thin 000 + 1000t$.
+ Una variable aleatoria continua $X$ tiene una *distribución uniforme* si tiene una función de densidad de probabilidades de la forma
  $ f(x) = cases(1 / (b - a) & "si" a < x < b, 0 & "si" x <= a "o" x >= b) $
  a) Demuestre que $integral_(-oo)^oo f(x) dif x = 1$.
  b) Encuentre la media $mu$ y la varianza $sigma^2$ de la distribución uniforme.
  c) Si $a = 0$ y $b = 10$, encuentre la probabilidad de que $X$ sea menor a $2$.
+ Una variable aleatoria $X$ tiene una *distribución Weibull* si tiene función de densidad de probabilidad
  $ f(x) = cases(beta / theta (x / theta)^(beta - 1) e^(-(x / theta)^beta) & "si" x > 0, 0 & "si" x <= 0) $
  a) Demuestre que $integral_(-oo)^oo f(x) dif x = 1$. (Suponga que $beta > 1$.)
  b) Si $theta = 3$ y $beta = 2$, encuentre la media $mu$ y la varianza $sigma^2$.
  c) Si la durabilidad de un monitor de computadora es una variable aleatoria $X$ que tiene distribución Weibull con $theta = 3$ y $beta = 2$ (en donde la edad se mide en años), encuentre la probabilidad de que un monitor se descomponga antes de dos años.
+ Haga un bosquejo de la gráfica de la función de densidad normal
  $ f(x) = 1 / (sigma sqrt(2 pi)) e^(-(x - mu)^2 / (2 sigma^2)) $
  y demuestre, por medio de cálculo, que $sigma$ es la distancia desde la media $mu$ hasta la abscisa de uno de los puntos de inflexión.
+ *[CAS]* La función de densidad de probabilidad Pareto tiene la forma
  $ f(x) = cases((C M^k) / x^(k + 1) & "si" x >= M, 0 & "si" x < M) $
  donde $k$ y $M$ son constantes positivas.
  a) Determine el valor de $C$ que hace a $f(x)$ una función de densidad de probabilidad.
  b) Para el valor de $C$ que encontró en la parte (a), determine el valor de la media $mu$. ¿La media es finita para toda $k$ positiva? Si no es así, ¿cómo depende la media de $k$?
  c) Para el valor de $C$ que encontró en la parte (a), determine la varianza $sigma^2$. ¿Cómo depende la varianza de $k$?
+ Con frecuencia, la distribución de Pareto es utilizada para modelar distribuciones de ingreso. Suponga que en alguna economía, la distribución del ingreso sigue una distribución de Pareto con $k = 3$. Suponga que el ingreso medio es de $\$20 thin 000$.
  a) Determine $M$ y $C$.
  b) Determine la varianza $sigma^2$.
  c) Determine la fracción de asalariados que ganan más de $\$100 thin 000$. (_Nota:_ es lo mismo que preguntar cuál es la probabilidad de que al elegir de manera aleatoria a una persona ésta tenga un ingreso de más de $\$100 thin 000$.)
+ En teoría electromagnética, el potencial magnético $u$ en un punto sobre el eje de una bobina circular está dada por
  $ u = A r integral_a^oo (dif x) / (r^2 + x^2)^(3/2) $
  en donde $A, r$ y $a$ son constantes. Evalúe $u$.
+ Existe una sutileza en la definición de $integral_(-oo)^oo f(x) dif x$ ilustrado por medio de lo siguiente. Demuestre que:
  a) $integral_(-oo)^oo sin x dif x$ diverge, y
  b) $lim_(a -> oo) integral_(-a)^a sin x dif x = 0$.
+ Considere un alambre infinito que coincide con la parte positiva del eje $x$ y que tiene densidad de masa $delta(x) = (1 + x^2)^(-1), quad 0 <= x < oo$.
  a) Calcule la masa total del alambre.
  b) Demuestre que este alambre no tiene centro de masa.
+ Proporcione un ejemplo de una región en el primer cuadrante que dé un sólido de volumen finito cuando se hace girar alrededor del eje $x$, pero que dé un sólido de volumen infinito cuando se hace girar alrededor del eje $y$.
+ Sea $f$ una función continua no negativa en $0 <= x < oo$ con $integral_0^oo f(x) dif x < oo$. Demuestre que:
  a) si $lim_(x -> oo) f(x)$ existe debe ser $0$;
  b) es posible que $lim_(x -> oo) f(x)$ no exista.
+ *[CAS]* Podemos utilizar una computadora para aproximar $integral_1^oo f(x) dif x$ tomando $b$ muy grande en $integral_1^b f(x) dif x$ con tal que sepamos que la primera integral converge. Calcule $integral_1^100 (1 / x^p) dif x$ para $p = 2, 1.1, 1.01, 1$ y $0.99$. Observe que esto no da idea de que la integral $integral_1^oo (1 / x^p) dif x$ converge para $p > 1$ y diverge para $p <= 1$.
+ *[CAS]* Aproxime $integral_0^a 1 / pi (1 + x^2)^(-1) dif x$ para $a = 10, 50$ y $100$.
+ *[CAS]* Aproxime $integral_(-a)^a 1 / sqrt(2 pi) exp(-x^2 / 2) dif x$ para $a = 1, 2, 3$ y $4$.

== Criterios de convergencia para series de términos positivos

=== Series geométricas, telescópicas y criterio del término $n$-ésimo

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.5em,
  column-gutter: 1.3em,
  [1. $sum_(k = 1)^oo (1/7)^k$],
  [2. $sum_(k = 1)^oo (-1/4)^(-k - 2)$],
  [3. $sum_(k = 0)^oo [2(1/4)^k + 3(-1/5)^k]$],
  [4. $sum_(k = 1)^oo [5(1/2)^k - 3(1/7)^(k + 1)]$],
  [5. $sum_(k = 1)^oo (k - 5) / (k + 2)$],
  [6. $sum_(k = 1)^oo (9/8)^k$],
  [7. $sum_(k = 2)^oo (1/k - 1/(k - 1))$],
  [8. $sum_(k = 1)^oo 3 / k$],
  [9. $sum_(k = 1)^oo k! / 100^k$],
  [10. $sum_(k = 1)^oo 2 / ((k + 2)k)$],
  [11. $sum_(k = 1)^oo (e / pi)^(k + 1)$],
  [12. $sum_(k = 1)^oo 4^(k + 1) / 7^(k - 1)$],
)

=== Comparación directa y comparación por paso al límite

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.5em,
  column-gutter: 1.3em,
  [1. $sum_(n = 1)^(+oo) 1 / (n 2^n)$],
  [2. $sum_(n = 1)^(+oo) 1 / sqrt(2n + 1)$],
  [3. $sum_(n = 1)^(+oo) 1 / n^n$],
  [4. $sum_(n = 1)^(+oo) n^2 / (4n^3 + 1)$],
  [5. $sum_(n = 1)^(+oo) (3n + 1) / (2n^2 + 5)$],
  [6. $sum_(n = 1)^(+oo) 3 / sqrt(n^3 + n)$],
  [7. $sum_(n = 1)^(+oo) (cos^2 n) / 3^n$],
  [8. $sum_(n = 1)^(+oo) 1 / ln(n + 1)$],
  [9. $sum_(n = 1)^(+oo) 1 / sqrt(n^2 + 4n)$],
  [10. $sum_(n = 1)^(+oo) abs(sin n) / n^2$],
  [11. $sum_(n = 1)^(+oo) n! / (n + 2)!$],
  [12. $sum_(n = 1)^(+oo) 1 / sqrt(n^3 + 1)$],
  [13. $sum_(n = 1)^(+oo) n / (5n^2 + 3)$],
  [14. $sum_(n = 1)^(+oo) (n - 1)! / (n + 1)!$],
  [15. $sum_(n = 1)^(+oo) n! / (2n)!$],
  [16. $sum_(n = 1)^(+oo) sin(1/n)$],
  [17. $sum_(n = 1)^(+oo) abs(csc n) / n$],
  [18. $sum_(n = 1)^(+oo) 1 / (n + sqrt(n))$],
  [19. $sum_(n = 2)^(+oo) 1 / (n sqrt(n^2 - 1))$],
  [20. $sum_(n = 1)^(+oo) 2^n / n!$],
  [21. $sum_(n = 1)^(+oo) 3 / (2n - sqrt(n))$],
  [22. $sum_(n = 1)^(+oo) sqrt(n) / (n^2 + 1)$],
  [23. $sum_(n = 1)^(+oo) (ln n) / (n^2 + 2)$],
  [24. $sum_(n = 1)^(+oo) 1 / (3^n - cos n)$],
)

=== Criterio del cociente

Use el criterio del cociente para determinar la convergencia o divergencia:

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.5em,
  column-gutter: 1.3em,
  [1. $sum_(n = 1)^oo 8^n / n!$],
  [2. $sum_(n = 1)^oo 5^n / n^5$],
  [3. $sum_(n = 1)^oo n! / n^100$],
  [4. $sum_(n = 1)^oo n (1/3)^n$],
  [5. $sum_(n = 1)^oo n^3 / (2n)!$],
  [6. $sum_(k = 1)^oo (3^k + k) / k!$],
)

=== Convergencia o divergencia

Determine la convergencia o divergencia de cada una de las series. Indique el criterio utilizado.

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.5em,
  column-gutter: 1.3em,
  [1. $sum_(n = 1)^oo n / (n + 200)$],
  [2. $sum_(n = 1)^oo n! / (5 + n)$],
  [3. $sum_(n = 1)^oo (n + 3) / (n^2 sqrt(n))$],
  [4. $sum_(n = 1)^oo sqrt(n + 1) / (n^2 + 1)$],
  [5. $sum_(n = 1)^oo n^2 / n!$],
  [6. $sum_(n = 1)^oo (ln n) / 2^n$],
  [7. $sum_(n = 1)^oo (4n^3 + 3n) / (n^5 - 4n^2 + 1)$],
  [8. $sum_(n = 1)^oo (n^2 + 1) / 3^n$],
  [17. $sum_(n = 1)^oo 1 / (2 + sin^2 n)$],
  [18. $sum_(n = 1)^oo 5 / (3^n + 1)$],
  [19. $sum_(n = 1)^oo (4 + cos n) / n^3$],
  [20. $sum_(n = 1)^oo 5^(2n) / n!$],
  [21. $sum_(n = 1)^oo n^n / (2n)!$],
  [22. $sum_(n = 2)^oo (1 - 1/n)^n$],
  [23. $sum_(n = 1)^oo (4^n + n) / n!$],
  [24. $sum_(n = 1)^oo n / (2 + n 5^n)$],
  [],
)

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.4em,
  column-gutter: 1.8em,
  [9. $1 / (1 dot 2) + 1 / (2 dot 3) + 1 / (3 dot 4) + 1 / (4 dot 5) + dots.c$ _Sug.:_ $a_n = 1/(n(n+1))$],
  [10. $1 / 2^2 + 2 / 3^2 + 3 / 4^2 + 4 / 5^2 + dots.c$],
  [11. $2 / (1 dot 3 dot 4) + 3 / (2 dot 4 dot 5) + 4 / (3 dot 5 dot 6) + 5 / (4 dot 6 dot 7) + dots.c$],
  [12. $1 / (1^2 + 1) + 2 / (2^2 + 1) + 3 / (3^2 + 1) + 4 / (4^2 + 1) + dots.c$],
  [13. $1 / 3 + 2 / 3^2 + 3 / 3^3 + 4 / 3^4 + dots.c$],
  [14. $3 + 3^2 / 2! + 3^3 / 3! + 3^4 / 4! + dots.c$],
  [15. $1 + 1 / (2 sqrt(2)) + 1 / (3 sqrt(3)) + 1 / (4 sqrt(4)) + dots.c$],
  [16. $(ln 2) / 2^2 + (ln 3) / 3^2 + (ln 4) / 4^2 + (ln 5) / 5^2 + dots.c$],
)

=== Criterio de la raíz y simplificación con logaritmos

*1.* Compruebe la convergencia o divergencia mediante el criterio de la raíz:
#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.3em,
  column-gutter: 1.5em,
  [a) $sum_(n = 2)^oo (1 / (ln n))^n$],
  [b) $sum_(n = 1)^oo (n / (3n + 2))^n$],
  [c) $sum_(n = 1)^oo (1/2 + 1/n)^n$],
)

*2.* Compruebe la convergencia o divergencia. En algunos casos, el uso adecuado de las propiedades de los logaritmos simplificará el problema:
#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.4em,
  column-gutter: 1.5em,
  [a) $sum_(n = 1)^oo ln(1 + 1/n)$],
  [b) $sum_(n = 1)^oo ln((n + 1)^2 / (n(n + 2)))$],
  [c) $sum_(n = 2)^oo 1 / (ln n)^(ln n)$],
  [d) $sum_(n = 3)^oo 1 / (ln(ln n))^(ln n)$],
  [e) $sum_(n = 2)^oo 1 / (ln n)^4$],
  [f) $sum_(n = 1)^oo ((ln n) / n)^2$],
)

=== Series alternantes

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.5em,
  column-gutter: 1.3em,
  [1. $sum_(n = 1)^oo (-1)^(n + 1) 2 / (3n + 1)$],
  [2. $sum_(n = 1)^oo (-1)^(n + 1) 1 / sqrt(n)$],
  [3. $sum_(n = 1)^oo (-1)^(n + 1) 1 / ln(n + 1)$],
  [4. $sum_(n = 1)^oo (-1)^(n + 1) n / (n^2 + 1)$],
  [5. $sum_(n = 1)^oo (-1)^(n + 1) (ln n) / n$],
  [6. $sum_(n = 1)^oo (-1)^(n + 1) (ln n) / sqrt(n)$],
)

=== Convergencia absoluta y condicional

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.5em,
  column-gutter: 1.3em,
  [1. $sum_(n = 1)^oo (-3/4)^n$],
  [2. $sum_(n = 1)^oo (-1)^n 1 / (n sqrt(n))$],
  [3. $sum_(n = 1)^oo (-1)^(n + 1) n / 2^n$],
  [4. $sum_(n = 1)^oo (-1)^(n + 1) n^2 / e^n$],
  [5. $sum_(n = 1)^oo (-1)^(n + 1) 1 / (n(n + 1))$],
  [6. $sum_(n = 1)^oo (-1)^(n + 1) 2^n / n!$],
  [7. $sum_(n = 1)^(+oo) (-2/3)^n$],
  [8. $sum_(n = 1)^(+oo) (-1)^n 2^n / n^3$],
  [9. $sum_(n = 1)^(+oo) (-1)^(n + 1) 2^n / n!$],
  [10. $sum_(n = 1)^(+oo) n (2/3)^n$],
  [11. $sum_(n = 1)^(+oo) n^2 / n!$],
  [12. $sum_(n = 1)^(+oo) (-1)^(n + 1) 1 / (2n - 1)!$],
  [13. $sum_(n = 1)^(+oo) (-1)^n n! / 2^(n + 1)$],
  [14. $sum_(n = 1)^(+oo) (-1)^(n + 1) 1 / (n(n + 2))$],
  [15. $sum_(n = 1)^(+oo) (1 - 2 sin n) / n^3$],
  [16. $sum_(n = 1)^(+oo) (-1)^n 1 / (n + 1)^3$],
  [17. $sum_(n = 1)^(+oo) (-1)^(n + 1) 3^n / n!$],
  [18. $sum_(n = 1)^(+oo) (-1)^n (n^2 + 1) / n^3$],
  [19. $sum_(n = 2)^(+oo) (-1)^(n + 1) 1 / (n (ln n)^2)$],
  [20. $sum_(n = 1)^(+oo) (cos n) / n^2$],
  [21. $sum_(n = 1)^(+oo) sin(pi n) / n$],
  [22. $sum_(n = 2)^(+oo) (-1)^(n + 1) n / ln n$],
  [23. $sum_(n = 2)^(+oo) 1 / (ln n)^n$],
  [24. $sum_(n = 1)^(+oo) (1 + 1/n)^(2n) / e^n$],
  [25. $sum_(n = 1)^(+oo) n^n / n!$],
  [26. $sum_(n = 1)^(+oo) (1 dot 3 dot 5 dot.c (2n - 1)) / (1 dot 4 dot 7 dot.c (3n - 2))$],
  [],
)