// bloques/05_series_laplace_tap10_tap13.typ
#import "../template.typ": nota-correlacion
= Resolución de EDO lineales mediante series de potencias
== Repaso de series de potencias

#show math.equation: math.display
#set enum(numbering: "1.", start: 1, spacing: 1.6em)

Determine el radio de convergencia de cada serie de potencias (problemas 1 a 8):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.1em,
  [1. $sum_(n = 0)^oo (x - 3)^n$], [2. $sum_(n = 0)^oo n / 2^n x^n$],
  [3. $sum_(n = 0)^oo x^(2n) / n!$], [4. $sum_(n = 0)^oo 2^n x^n$],
  [5. $sum_(n = 1)^oo (2x + 1)^n / n^2$], [6. $sum_(n = 1)^oo (x - x_0)^n / n$],
  [7. $sum_(n = 1)^oo ((-1)^n n^2 (x + 2)^n) / 3^n$], [8. $sum_(n = 1)^oo (n! x^n) / n^n$],
)

Determine la serie de Taylor en torno al punto $x_0$ y su radio de convergencia (problemas 9 a 16):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.0em,
  [9. $sin x, quad x_0 = 0$], [10. $e^x, quad x_0 = 0$],
  [11. $x, quad x_0 = 1$], [12. $x^2, quad x_0 = -1$],
  [13. $ln x, quad x_0 = 1$], [14. $1 / (1 + x), quad x_0 = 0$],
  [15. $1 / (1 - x), quad x_0 = 0$], [16. $1 / (1 - x), quad x_0 = 2$],
)

#set enum(numbering: "1.", start: 17, spacing: 1.5em)

+ Dado que $y = sum_(n = 0)^oo n x^n$, calcule $y'$ y $y''$ y escriba los cuatro primeros términos de cada serie, así como el coeficiente de $x^n$ del término general.

+ Dado que $y = sum_(n = 0)^oo a_n x^n$, calcule $y'$ y $y''$ y escriba los cuatro primeros términos de cada serie, así como el coeficiente de $x^n$ del término general. Demuestre que si $y'' = y$, entonces $a_0$ y $a_1$ son arbitrarios, determine $a_2$ y $a_3$ en términos de $a_0, a_1$, y pruebe que $a_(n + 2) = a_n / ((n + 2)(n + 1)), quad n >= 0$.

Compruebe cada identidad de corrimiento de índice (problemas 19 a 23):

#set enum(numbering: "1.", start: 19, spacing: 1.3em)

+ $sum_(n = 0)^oo a_n (x - 1)^(n + 1) = sum_(n = 1)^oo a_(n - 1) (x - 1)^n$
+ $sum_(n = 2)^oo n(n - 1)a_n x^(n - 2) = sum_(n = 0)^oo (n + 2)(n + 1)a_(n + 2) x^n$
+ $sum_(n = 0)^oo a_n x^(n + 2) = sum_(n = 2)^oo a_(n - 2) x^n$
+ $sum_(n = k)^oo a_(n + m) x^(n + p) = sum_(n = 0)^oo a_(n + m + k) x^(n + p + k), quad x > 0$ ($k, m$ enteros, $p$ constante).
+ $x^2 sum_(n = 0)^oo (n + r)(n + r - 1)a_n x^(n + r - 2) + alpha x sum_(n = 0)^oo (n + r)a_n x^(n + r - 1) + beta x^2 sum_(n = 0)^oo a_n x^(n + r)$
  $= [r(r - 1) + alpha r]a_0 x^r + [(r + 1)r + alpha(r + 1)]a_1 x^(r + 1) + sum_(n = 2)^oo [(n + r)(n + r - 1)a_n + alpha(n + r)a_n + beta a_(n - 2)]x^(n + r), quad x > 0$.
+ Determine $a_n$ de modo que se satisfaga $sum_(n = 1)^oo n a_n x^(n - 1) + 2 sum_(n = 0)^oo a_n x^n = 0$, e identifique la función representada.

== Solución en series de potencias alrededor de un punto ordinario

Resuelva mediante serie de potencias alrededor de $x_0$: halle la relación de recurrencia, los cuatro primeros términos de dos soluciones L.I. y, si es posible, el término general (problemas 1 a 14):

#grid(
  columns: (auto, auto),
  column-gutter: 1.5em,
  row-gutter: 0.7em,
  [1. $y'' - y = 0,$], [$x_0 = 0$],
  [2. $y'' - x y' - y = 0,$], [$x_0 = 0$],
  [3. $y'' - x y' - y = 0,$], [$x_0 = 1$],
  [4. $y'' + k^2 x^2 y = 0,$], [$x_0 = 0, quad k$ constante],
  [5. $(1 - x)y'' + y = 0,$], [$x_0 = 0$],
  [6. $(2 + x^2)y'' - x y' + 4y = 0,$], [$x_0 = 0$],
  [7. $y'' + x y' + 2y = 0,$], [$x_0 = 0$],
  [8. $x y'' + y' + x y = 0,$], [$x_0 = 1$],
  [9. $(1 + x^2)y'' - 4x y' + 6y = 0,$], [$x_0 = 0$],
  [10. $(4 - x^2)y'' + 2y = 0,$], [$x_0 = 0$],
  [11. $(3 - x^2)y'' - 3x y' - y = 0,$], [$x_0 = 0$],
  [12. $(1 - x)y'' + x y' - y = 0,$], [$x_0 = 0$],
  [13. $2y'' + x y' + 3y = 0,$], [$x_0 = 0$],
  [14. $2y'' + (x + 1)y' + 3y = 0,$], [$x_0 = 2$],
)

Encuentre los cuatro primeros términos no nulos de la solución del PVI (problemas 15 a 18):
#nota-correlacion[Reutilizan las relaciones de recurrencia obtenidas en problemas 2, 6, 7 y 12 respectivamente.]

#grid(
  columns: (auto, auto, auto),
  column-gutter: 1.5em,
  row-gutter: 0.7em,
  [15. $y'' - x y' - y = 0,$], [$y(0) = 2, quad y'(0) = 1$], [(problema 2)],
  [16. $(2 + x^2)y'' - x y' + 4y = 0,$], [$y(0) = -1, quad y'(0) = 3$], [(problema 6)],
  [17. $y'' + x y' + 2y = 0,$], [$y(0) = 4, quad y'(0) = -1$], [(problema 7)],
  [18. $(1 - x)y'' + x y' - y = 0,$], [$y(0) = -3, quad y'(0) = 2$], [(problema 12)],
)

Determine dos soluciones L.I. en serie de potencias alrededor del punto ordinario $x = 0$ (problemas 1 a 14 adicionales):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [1. $y'' - x y = 0$], [2. $y'' + x^2 y = 0$],
  [3. $y'' - 2x y' + y = 0$], [4. $y'' - x y' + 2y = 0$],
  [5. $y'' + x^2 y' + x y = 0$], [6. $y'' + 2x y' + 2y = 0$],
  [7. $(x - 1)y'' + y' = 0$], [8. $(x + 2)y'' + x y' - y = 0$],
  [9. $(x^2 - 1)y'' + 4x y' + 2y = 0$], [10. $(x^2 + 1)y'' - 6y = 0$],
  [11. $(x^2 + 2)y'' + 3x y' - y = 0$], [12. $(x^2 - 1)y'' + x y' - y = 0$],
  [13. $y'' - (x + 1)y' - y = 0$], [14. $y'' - x y' - (x + 2)y = 0$],
)

PVI y ecuaciones con coeficientes no polinomiales / no homogéneas alrededor de $x = 0$:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [15. $(x - 1)y'' - x y' + y = 0, quad y(0) = -2, quad y'(0) = 6$],
  [16. $(x + 1)y'' - (2 - x)y' + y = 0, quad y(0) = 2, quad y'(0) = -1$],
  [17. $y'' - 2x y' + 8y = 0, quad y(0) = 3, quad y'(0) = 0$],
  [18. $(x^2 + 1)y'' + 2x y' = 0, quad y(0) = 0, quad y'(0) = 1$],
  [19. $y'' + (sin x)y = 0$],
  [20. $x y'' + (sin x)y = 0$],
  [21. $y'' + e^(-x) y = 0$],
  [22. $y'' + e^x y' - y = 0$],
  [23. $y'' - x y = 1$],
  [24. $y'' - 4x y' - 4y = e^x$],
)

= Continuación: Series de potencias alrededor de un punto singular (TAP 10)
== Puntos singulares regulares e irregulares

Halle todos los puntos singulares y clasifíquelos en regulares o irregulares (problemas 1 a 18):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [1. $x y'' + (1 - x)y' + x y = 0$], [2. $x^2 (1 - x)^2 y'' + 2x y' + 4y = 0$],
  [3. $x^2 (1 - x)y'' + (x - 2)y' - 3x y = 0$], [4. $x^2 (1 - x^2)y'' + (2/x)y' + 4y = 0$],
  [5. $(1 - x^2)^2 y'' + x(1 - x)y' + (1 + x)y = 0$], [6. $x^2 y'' + x y' + (x^2 - nu^2)y = 0$ (Bessel)],
  [7. $(x + 3)y'' - 2x y' + (1 - x^2)y = 0$], [8. $x(1 - x^2)^3 y'' + (1 - x^2)^2 y' + 2(1 + x)y = 0$],
  [9. $(x + 2)^2 (x - 1)y'' + 3(x - 1)y' - 2(x + 2)y = 0$], [10. $x(3 - x)y'' + (x + 1)y' - 2y = 0$],
  [11. $(x^2 + x - 2)y'' + (x + 1)y' + 2y = 0$], [12. $x y'' + e^x y' + (3 cos x)y = 0$],
  [13. $y'' + (ln abs(x))y' + 3x y = 0$], [14. $x^2 y'' + 2(e^x - 1)y' + (e^(-x) cos x)y = 0$],
  [15. $x^2 y'' - 3(sin x)y' + (1 + x^2)y = 0$], [16. $x y'' + y' + (cot x)y = 0$],
  [17. $(sin x)y'' + x y' + 4y = 0$], [18. $(x sin x)y'' + 3y' + x y = 0$],
)

Clasificación adicional de puntos singulares (problemas 1 a 10):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [1. $x^3 y'' + 4x^2 y' + 3y = 0$], [2. $x y'' - (x + 3)^(-2) y = 0$],
  [3. $(x^2 - 9)^2 y'' + (x + 3)y' + 2y = 0$], [4. $y'' - 1/x y' + 1/(x - 1)^3 y = 0$],
  [5. $(x^3 + 4x)y'' - 2x y' + 6y = 0$], [6. $x^2 (x - 5)^2 y'' + 4x y' + (x^2 - 25)y = 0$],
  [7. $(x^2 + x - 6)y'' + (x + 3)y' + (x - 2)y = 0$], [8. $x(x^2 + 1)^2 y'' + y = 0$],
  [9. $x^3 (x^2 - 25)(x - 2)^2 y'' + 3x(x - 2)y' + 7(x + 5)y = 0$],
  [10. $(x^3 - 2x^2 - 3x)^2 y'' + x(x - 3)^2 y' - (x + 1)y = 0$],
)

== Método de Frobenius alrededor de $x_0 = 0$

Demuestre que $x = 0$ es punto singular regular, halle la ecuación indicial, sus raíces y la relación de recurrencia; obtenga la solución en serie para $x > 0$ (problemas 1 a 10):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [1. $2x y'' + y' + x y = 0$], [2. $x^2 y'' + x y' + (x^2 - 1/9)y = 0$],
  [3. $x y'' + y = 0$], [4. $x y'' + y' - y = 0$],
  [5. $3x^2 y'' + 2x y' + x^2 y = 0$], [6. $x^2 y'' + x y' + (x - 2)y = 0$],
  [7. $x y'' + (1 - x)y' - y = 0$], [8. $2x^2 y'' + 3x y' + (2x^2 - 1)y = 0$],
  [9. $x^2 y'' - x(x + 3)y' + (x + 3)y = 0$], [10. $x^2 y'' + (x^2 + 1/4)y = 0$],
)

Raíces indiciales que *no* difieren en un entero (problemas 11 a 22):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [11. $2x y'' - y' + 2y = 0$], [12. $2x y'' + 5y' + x y = 0$],
  [13. $4x y'' + 1/2 y' + y = 0$], [14. $2x^2 y'' - x y' + (x^2 + 1)y = 0$],
  [15. $3x y'' + (2 - x)y' - y = 0$], [16. $x^2 y'' - (x - 2/9)y = 0$],
  [17. $2x y'' - (3 + 2x)y' + y = 0$], [18. $x^2 y'' + x y' + (x^2 - 4/9)y = 0$],
  [19. $9x^2 y'' + 9x^2 y' + 2y = 0$], [20. $2x^2 y'' + 3x y' + (2x - 1)y = 0$],
  [21. $2x^2 y'' - x(x - 1)y' - y = 0$], [22. $x(x - 2)y'' + y' - 2y = 0$],
)

Raíces indiciales que *sí* difieren en un entero (problemas 23 a 30):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.8em,
  [23. $x y'' + 2y' - x y = 0$], [24. $x^2 y'' + x y' + (x^2 - 1/4)y = 0$],
  [25. $x(x - 1)y'' + 3y' - 2y = 0$], [26. $y'' + 3/x y' - 2y = 0$],
  [27. $x y'' + (1 - x)y' - y = 0$], [28. $x y'' + y = 0$],
  [29. $x y'' + y' + y = 0$], [30. $x y'' - x y' + y = 0$],
)

= La transformada de Laplace
== Definición, linealidad y lista básica de transformadas

Trace la gráfica y determine si $f$ es continua, seccionalmente continua o ninguna sobre $0 <= t <= 3$:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1em,
  [1. $f(t) = cases(t^2 & 0 <= t <= 1, 2 + t & 1 < t <= 2, 6 - t & 2 < t <= 3)$],
  [2. $f(t) = cases(t^2 & 0 <= t <= 1, (t - 1)^(-1) & 1 < t <= 2, 1 & 2 < t <= 3)$],
  [3. $f(t) = cases(t^2 & 0 <= t <= 1, 1 & 1 < t <= 2, 3 - t & 2 < t <= 3)$],
  [4. $f(t) = cases(t & 0 <= t <= 1, 3 - t & 1 < t <= 2, 1 & 2 < t <= 3)$],
)

#set enum(numbering: "1.", start: 5, spacing: 1.4em)
+ Halle la transformada de Laplace de: a) $t$, b) $t^2$, c) $t^n$ ($n in NN$).
+ Halle la transformada de Laplace de $f(t) = cos a t$ ($a in RR$).

Transformadas de funciones hiperbólicas, trigonométricas y por integración por partes:

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 0.7em,
  [7. $cosh b t$], [8. $sinh b t$], [9. $e^(a t) cosh b t$],
  [10. $e^(a t) sinh b t$], [11. $sin b t$], [12. $cos b t$],
  [13. $e^(a t) sin b t$], [14. $e^(a t) cos b t$], [15. $t e^(a t)$],
  [16. $t sin a t$], [17. $t cosh a t$], [18. $t^n e^(a t)$],
  [19. $t^2 sin a t$], [20. $t^2 sinh a t$], [],
)

Aplique la definición para calcular $cal(L){f(t)}$:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1em,
  [1. $f(t) = cases(-1 & 0 <= t < 1, 1 & t >= 1)$],
  [2. $f(t) = cases(4 & 0 <= t < 2, 0 & t >= 2)$],
  [3. $f(t) = cases(t & 0 <= t < 1, 1 & t >= 1)$],
  [4. $f(t) = cases(2t + 1 & 0 <= t < 1, 0 & t >= 1)$],
  [5. $f(t) = cases(sin t & 0 <= t < pi, 0 & t >= pi)$],
  [6. $f(t) = cases(0 & 0 <= t < pi/2, cos t & t >= pi/2)$],
  [7. #align(center)[#image("../Imagen/7.7.jpg")]],
  [8. #align(center)[#image("../Imagen/7.8.jpg")]],
  [9. #align(center)[#image("../Imagen/7.9.jpg")]],
  [10. #align(center)[#image("../Imagen/7.10.jpg")]],
  [11. $f(t) = e^(t + 7)$], [12. $f(t) = e^(-2t - 5)$],
  [13. $f(t) = t e^(4t)$], [14. $f(t) = t^2 e^(3t)$],
  [15. $f(t) = e^(-t) sin t$], [16. $f(t) = e^t cos t$],
  [17. $f(t) = t cos t$], [18. $f(t) = t sin t$],
)

Aplique linealidad y tabla básica para determinar $cal(L){f(t)}$ (problemas 19 a 38):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [19. $2t^4$], [20. $t^5$],
  [21. $4t - 10$], [22. $7t + 3$],
  [23. $t^2 + 6t - 3$], [24. $-4t^2 + 16t + 9$],
  [25. $(t + 1)^3$], [26. $(2t - 1)^3$],
  [27. $1 + e^(4t)$], [28. $t^2 - e^(-9t) + 5$],
  [29. $(1 + e^(2t))^2$], [30. $(e^t - e^(-t))^2$],
  [31. $4t^2 - 5 sin 3t$], [32. $cos 5t + sin 2t$],
  [33. $sinh k t$], [34. $cosh k t$],
  [35. $e^t sinh t$], [36. $e^(-t) cosh t$],
  [37. $sin 2t cos 2t$], [38. $cos^2 t$],
)

== Transformada inversa

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.9em,
  [1. $3 / (s^2 + 4)$], [2. $4 / (s - 1)^3$],
  [3. $2 / (s^2 + 3s - 4)$], [4. $(3s) / (s^2 - s - 6)$],
  [5. $(2s + 2) / (s^2 + 2s + 5)$], [6. $(2s - 3) / (s^2 - 4)$],
  [7. $(2s + 1) / (s^2 - 2s + 2)$], [8. $(8s^2 - 4s + 12) / (s(s^2 + 4))$],
  [9. $(1 - 2s) / (s^2 + 4s + 5)$], [10. $(2s - 3) / (s^2 + 2s + 10)$],
)

Transformadas inversas adicionales (problemas 1 a 34):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.9em,
  [1. $cal(L)^(-1) { 1 / s^3 }$], [2. $cal(L)^(-1) { 1 / s^4 }$],
  [3. $cal(L)^(-1) { 1 / s^2 - 48 / s^5 }$], [4. $cal(L)^(-1) { (2 / s - 1 / s^3)^2 }$],
  [5. $cal(L)^(-1) { (s + 1)^3 / s^4 }$], [6. $cal(L)^(-1) { (s + 2)^2 / s^3 }$],
  [7. $cal(L)^(-1) { 1 / s^2 - 1 / s + 1 / (s - 2) }$], [8. $cal(L)^(-1) { 4 / s + 6 / s^5 - 1 / (s + 8) }$],
  [9. $cal(L)^(-1) { 1 / (4s + 1) }$], [10. $cal(L)^(-1) { 1 / (5s - 2) }$],
  [11. $cal(L)^(-1) { 5 / (s^2 + 49) }$], [12. $cal(L)^(-1) { (10s) / (s^2 + 16) }$],
  [13. $cal(L)^(-1) { (4s) / (4s^2 + 1) }$], [14. $cal(L)^(-1) { 1 / (4s^2 + 1) }$],
  [15. $cal(L)^(-1) { 1 / (s^2 - 16) }$], [16. $cal(L)^(-1) { (10s) / (s^2 - 25) }$],
  [17. $cal(L)^(-1) { (2s - 6) / (s^2 + 9) }$], [18. $cal(L)^(-1) { (s - 1) / (s^2 + 2) }$],
  [19. $cal(L)^(-1) { 1 / (s^2 + 3s) }$], [20. $cal(L)^(-1) { (s + 1) / (s^2 - 4s) }$],
  [21. $cal(L)^(-1) { s / (s^2 + 2s - 3) }$], [22. $cal(L)^(-1) { 1 / (s^2 + s - 20) }$],
  [23. $cal(L)^(-1) { (0.9s) / ((s - 0.1)(s + 0.2)) }$], [24. $cal(L)^(-1) { (s - 3) / ((s - sqrt(3))(s + sqrt(3))) }$],
  [25. $cal(L)^(-1) { s / ((s - 2)(s - 3)(s - 6)) }$], [26. $cal(L)^(-1) { (s^2 + 1) / (s(s - 1)(s + 1)(s - 2)) }$],
  [27. $cal(L)^(-1) { (2s + 4) / ((s - 2)(s^2 + 4s + 3)) }$], [28. $cal(L)^(-1) { (s + 1) / ((s^2 - 4s)(s + 5)) }$],
  [29. $cal(L)^(-1) { 1 / (s^2 (s^2 + 4)) }$], [30. $cal(L)^(-1) { (s - 1) / (s^2 (s^2 + 1)) }$],
  [31. $cal(L)^(-1) { s / ((s^2 + 4)(s + 2)) }$], [32. $cal(L)^(-1) { 1 / (s^4 - 9) }$],
  [33. $cal(L)^(-1) { 1 / ((s^2 + 1)(s^2 + 4)) }$], [34. $cal(L)^(-1) { (6s + 3) / ((s^2 + 1)(s^2 + 4)) }$],
)

== Función Gamma y transformada de $f(t) = t^p$

#set enum(numbering: "1.", start: 39, spacing: 1.4em)
+ Demuestre que con $Gamma(alpha) = integral_0^oo t^(alpha - 1) e^(-t) dif t$ ($alpha > 0$), se cumple $cal(L){t^alpha} = Gamma(alpha + 1) / s^(alpha + 1)$ ($alpha > -1$). <lap-gamma-39>

Usando #link(<lap-gamma-39>)[el problema 39], determine $cal(L){f(t)}$ para:
#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 0.7em,
  [40. $f(t) = t^(-1/2)$], [41. $f(t) = t^(1/2)$], [42. $f(t) = t^(3/2)$],
)

#set enum(numbering: "1.", start: 26, spacing: 1.4em)
+ *Propiedades de $Gamma(p + 1) = integral_0^oo e^(-x) x^p dif x$:* <lap-gamma-prop>
  a) Pruebe $Gamma(p + 1) = p Gamma(p)$ ($p > 0$).
  b) Pruebe $Gamma(1) = 1$.
  c) Pruebe $Gamma(n + 1) = n!$ ($n in NN$).
  d) Pruebe $p(p + 1) dots.c (p + n - 1) = Gamma(p + n) / Gamma(p)$ y halle $Gamma(3/2)$ y $Gamma(11/2)$ usando $Gamma(1/2) = sqrt(pi)$.

+ Usando #link(<lap-gamma-prop>)[las propiedades anteriores], pruebe:
  a) $cal(L){t^p} = Gamma(p + 1) / s^(p + 1), quad s > 0$.
  b) $cal(L){t^n} = n! / s^(n + 1), quad s > 0$.
  c) $cal(L){t^(-1/2)} = sqrt(pi / s), quad s > 0$.
  d) $cal(L){t^(1/2)} = sqrt(pi) / (2 s^(3/2)), quad s > 0$.

= La transformada de Laplace (TAP 11)
== Transformada de la derivada y de la integral

Si $y(0) = 1$ y $y'(0) = -1$, halle la transformada de:
#grid(columns: (1fr, 1fr), [3. $y'' + 3y'$], [4. $y'' - 4y' + 5y$])

Si $y(0) = 2$ y $y'(0) = 3$, despeje $Y(s) = cal(L){y(t)}$:
#grid(columns: (1fr, 1fr), [5. $y'' - 2y' + y = 0$], [6. $y'' + y = 1$])

Evalúe sin calcular la integral:
#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.9em,
  [7. $cal(L){integral_0^t e^tau dif tau}$], [8. $cal(L){integral_0^t cos tau dif tau}$],
  [9. $cal(L){integral_0^t e^(-tau) cos tau dif tau}$], [10. $cal(L){integral_0^t tau sin tau dif tau}$],
)

== Operaciones sobre la transformada

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [29. $t e^(a t)$], [30. $t^2 sin b t$],
  [31. $t^n$], [32. $t^n e^(a t)$],
  [33. $t e^(a t) sin b t$], [34. $t e^(a t) cos b t$],
)

Aplique $f(t) = -1/t cal(L)^(-1){(dif)/(dif s) F(s)}$ para evaluar:
#grid(
  columns: (1fr, 1fr),
  [61. $cal(L)^(-1){ln((s - 3)/(s + 1))}$],
  [62. $cal(L)^(-1){ln((s^2 + 1)/(s^2 + 4))}$],
)

== Función escalón unitario y teoremas de traslación

Trace la gráfica sobre $t >= 0$:
#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.6em,
  [1. $u_1(t) + 2 u_3(t) - 6 u_4(t)$], [2. $(t - 3) u_2(t) - (t - 2) u_3(t)$],
  [3. $(t - pi)^2 u_pi(t)$], [4. $sin(t - 3) u_3(t)$],
  [5. $2(t - 1) u_2(t)$], [6. $(t - 1) u_1(t) - 2(t - 2) u_2(t) + (t - 3) u_3(t)$],
)

Transformadas directas e inversas con traslación:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.9em,
  [7. $cases(0 & t < 2, (t - 2)^2 & t >= 2)$], [8. $cases(0 & t < 1, t^2 - 2t + 2 & t >= 1)$],
  [9. $cases(0 & t < pi, t - pi & pi <= t < 2pi, 0 & t >= 2pi)$], [10. $u_1(t) + 2 u_3(t) - 6 u_4(t)$],
  [11. $(t - 3) u_2(t) - (t - 2) u_3(t)$], [12. $t - u_1(t)(t - 1), quad t >= 0$],
  [13. $F(s) = 3! / (s - 2)^4$], [14. $F(s) = e^(-2s) / (s^2 + s - 2)$],
  [15. $F(s) = (2(s - 1)e^(-2s)) / (s^2 - 2s + 2)$], [16. $F(s) = (2 e^(-2s)) / (s^2 - 4)$],
  [17. $F(s) = ((s - 2)e^(-s)) / (s^2 - 4s + 3)$], [18. $F(s) = (e^(-s) + e^(-2s) - e^(-3s) - e^(-4s)) / s$],
)

= La transformada de Laplace (TAP 12)
== Convolución y funciones periódicas

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.9em,
  [4. $integral_0^t (t - tau)^2 cos 2tau dif tau$], [5. $integral_0^t e^(-(t - tau)) sin tau dif tau$],
  [6. $integral_0^t (t - tau) e^tau dif tau$], [7. $integral_0^t sin(t - tau) cos tau dif tau$],
  [8. $cal(L)^(-1){1 / (s^4 (s^2 + 1))}$], [9. $cal(L)^(-1){s / ((s + 1)(s^2 + 4))}$],
  [10. $cal(L)^(-1){1 / ((s + 1)^2 (s^2 + 4))}$], [11. $cal(L)^(-1){G(s) / (s^2 + 1)}$],
)

Funciones periódicas (periodo $T$):
#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.2em,
  [29. $f(t) = cases(1 & 0 <= t < 1, 0 & 1 <= t < 2), quad T = 2$],
  [30. $f(t) = cases(1 & 0 <= t < 1, -1 & 1 <= t < 2), quad T = 2$ #image("../Imagen/6.3.7.webp")],
  [31. $f(t) = t, quad 0 <= t < 1, quad T = 1$ #image("../Imagen/6.3.8.webp")],
  [32. $f(t) = sin t, quad 0 <= t < pi, quad T = pi$ #image("../Imagen/6.3.9.webp")],
)

== Resolución de PVI, ecuaciones integrodiferenciales y Dirac

Resuelva por Laplace (funciones básicas, problemas 11 a 23):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [11. $y'' - y' - 6y = 0, quad y(0) = 1, quad y'(0) = -1$],
  [12. $y'' + 3y' + 2y = 0, quad y(0) = 1, quad y'(0) = 0$],
  [13. $y'' - 2y' + 2y = 0, quad y(0) = 0, quad y'(0) = 1$],
  [14. $y'' - 4y' + 4y = 0, quad y(0) = 1, quad y'(0) = 1$],
  [15. $y'' - 2y' - 2y = 0, quad y(0) = 2, quad y'(0) = 0$],
  [16. $y'' + 2y' + 5y = 0, quad y(0) = 2, quad y'(0) = -1$],
  [17. $y^((4)) - 4y''' + 6y'' - 4y' + y = 0, quad (0, 1, 0, 1)$],
  [18. $y^((4)) - y = 0, quad (1, 0, 1, 0)$],
  [19. $y^((4)) - 4y = 0, quad (1, 0, -2, 0)$],
  [20. $y'' + omega^2 y = cos 2t, quad omega^2 != 4, quad (1, 0)$],
  [21. $y'' - 2y' + 2y = cos t, quad (1, 0)$],
  [22. $y'' - 2y' + 2y = e^(-t), quad (0, 1)$],
  [23. $y'' + 2y' + y = 4e^(-t), quad (2, -1)$],
)

Ecuaciones integrales e integrodiferenciales por convolución (problemas 29 a 38):
#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [29. $f(t) + integral_0^t (t - tau) f(tau) dif tau = t$],
  [30. $f(t) = 2t - 4 integral_0^t sin tau f(t - tau) dif tau$],
  [31. $f(t) = t e^t + integral_0^t tau f(t - tau) dif tau$],
  [32. $f(t) + 2 integral_0^t f(tau) cos(t - tau) dif tau = 4 e^(-t) + sin t$],
  [33. $f(t) + integral_0^t f(tau) dif tau = 1$],
  [34. $f(t) = cos t + integral_0^t e^(-tau) f(t - tau) dif tau$],
  [35. $f(t) = 1 + t - 8/3 integral_0^t (tau - t)^3 f(tau) dif tau$],
  [36. $t - 2f(t) = integral_0^t (e^tau - e^(-tau)) f(t - tau) dif tau$],
  [37. $y'(t) = 1 - sin t - integral_0^t y(tau) dif tau, quad y(0) = 0$],
  [38. $y'(t) + 6y(t) + 9 integral_0^t y(tau) dif tau = 1, quad y(0) = 0$],
)

PVI con función delta de Dirac (problemas 1 a 12):
#grid(
  columns: (1fr, 1fr),
  row-gutter: 0.7em,
  [1. $y'' + 2y' + 2y = delta(t - pi), quad (1, 0)$],
  [2. $y'' + 4y = delta(t - pi) - delta(t - 2pi), quad (0, 0)$],
  [3. $y'' + 2y' + y = delta(t) + u_(2pi)(t), quad (0, 1)$],
  [4. $y'' - y = 2 delta(t - 1), quad (1, 0)$],
  [5. $y'' + 2y' + 3y = sin t + delta(t - pi), quad (0, 1)$],
  [6. $y'' + omega^2 y = delta(t - pi/omega), quad (1, 0)$],
  [7. $y'' + y = delta(t - pi) cos t, quad (0, 1)$],
  [8. $y'' + 4y = 2 delta(t - pi/4), quad (0, 0)$],
  [9. $y'' + y = u_(pi/2)(t) + delta(t - pi) - u_(3pi/2)(t), quad (0, 0)$],
  [10. $y'' + 4y = 4 delta(t - pi/6) sin t, quad (0, 0)$],
  [11. $y'' + 2y' + 2y = cos t + delta(t - pi/2), quad (0, 0)$],
  [12. $y^((4)) - y = delta(t - 1), quad (0, 0, 0, 0)$],
)

= La transformada de Laplace (TAP 13)
== Sistemas masa-resorte-amortiguador y circuitos RLC

#set enum(numbering: "1.", start: 1, spacing: 1.5em)
+ Masa de $100$ g alarga $5$ cm un resorte; equilibrio con $v_0 = 10$ cm/s hacia abajo (sin aire). Halle $x(t)$ y primer retorno al equilibrio.
+ Masa de $3$ lb estira $3$ pulg.; sube $1$ pulg. y se lanza hacia abajo a $2$ ft/s. Halle $x(t)$, frecuencia, periodo, amplitud y fase.
+ Masa de $20$ g estira $5$ cm con amortiguador de $400 "dinas" dot "s/cm"$; se tira $2$ cm y se suelta. Halle $x(t)$, cuasifrecuencia y cuasiperiodo.
+ Masa de $10$ lb estira $3$ pulg. con $c = 2 "lb" dot "s/ft"$; equilibrio con $v_0 = 3$ pulg./s hacia abajo. Halle $x(t)$ y primer retorno.
+ Resorte alargado $10$ cm por $3$ N, masa de $2$ kg, fuerza viscosa $3$ N a $5$ m/s; se tira $5$ cm y $v_0 = 10$ cm/s hacia abajo. Halle $x(t)$ y cuasifrecuencia.
+ Masa de $4$ lb estira $1.5$ pulg., desplazada $2$ pulg., $v_0 = 0$, fuerza $2 cos 3t$ lb (sin amortiguamiento). Formule y resuelva el PVI; halle $omega$ de resonancia si la fuerza es $4 sin omega t$. <tap13-mra-5>
+ Masa de $5$ kg estira $10$ cm, fuerza $10 sin(t/2)$ N, amortiguamiento $2$ N a $4$ cm/s. Halle la solución de estado estable y el $omega$ de amplitud máxima para $2 cos omega t$. <tap13-mra-6>
+ Circuito $L C$ en serie: $C = 0.25 times 10^(-6)$ F, $L = 1$ H, $q(0) = 10^(-6)$ C, $i(0) = 0$. Halle $q(t)$.
+ Circuito $L R C$ en serie: $C = 10^(-5)$ F, $R = 300 Omega$, $L = 0.2$ H, $q(0) = 10^(-6)$ C, $i(0) = 0$. Halle $q(t)$.
+ Circuito $L R C$: $L = 0.005$ H, $R = 1 Omega$, $C = 0.02$ F, $i(0) = 0$. Halle $i(t)$ para $E(t) = 100[1 - cal(U)(t - 1)]$ V y para $E(t) = 100[t - (t - 1)cal(U)(t - 1)]$ V.
+ Circuito $R C$: $R(dif q)/(dif t) + q/C = E(t)$, $q(0) = 0$, $E(t) = E_0 e^(-k t)$. Analice los casos $k != 1/(R C)$ y $k = 1/(R C)$.
+ Circuito $R C$ con $q(0) = q_0, R = 10 Omega, C = 0.1$ F y $E(t)$ de la figura:
  #align(center)[#image("../Imagen/7.44.webp", width: 30%)]
+ Circuito $R C$ con $q(0) = 0, R = 2.5 Omega, C = 0.08$ F y $E(t)$ de la figura:
  #align(center)[#image("../Imagen/7.45.webp", width: 30%)]
+ Circuito $L R C$: $L = 1$ H, $R = 20 Omega, C = 0.005$ F, $E(t) = 150$ V, $q(0) = i(0) = 0$. Halle $q(t)$ e $i(t)$ (y el caso de desconexión en $t >= 2$).
+ Circuito $L R C$: $L = 1$ H, $R = 20 Omega, C = 0.01$ F, $E(t) = 120 sin 10t$ V, $q(0) = i(0) = 0$. Halle $q(t)$, $i(t)$ y corriente de estado estable.
+ Demuestre por transformada de Laplace los tres regímenes ($lambda > omega$, $lambda = omega$, $lambda < omega$) de $(dif^2 q)/(dif t^2) + 2 lambda (dif q)/(dif t) + omega^2 q = E_0 / L$ con $q(0) = i(0) = 0$.