= Series de potencias (TAP3) 
== Intervalo de convergencia

#show math.equation: math.display

#grid(
  columns: (1fr, 1fr, 1fr),
  row-gutter: 1.8em,
  column-gutter: 1.2em,
  [1. $sum_(n = 0)^(+oo) x^n / (n + 1)$],
  [2. $sum_(n = 0)^(+oo) x^n / (n^2 + 1)$],
  [3. $sum_(n = 0)^(+oo) x^n / (n^2 - 3)$],
  [4. $sum_(n = 0)^(+oo) (n^2 x^n) / 2^n$],
  [5. $sum_(n = 1)^(+oo) (2^n x^n) / n^2$],
  [6. $sum_(n = 1)^(+oo) x^n / (2^n sqrt(n))$],
  [7. $sum_(n = 1)^(+oo) (n x^n) / 3^n$],
  [8. $sum_(n = 1)^(+oo) (-1)^n x^(2n) / (2n)!$],
  [9. $sum_(n = 1)^(+oo) (-1)^(n + 1) x^(2n - 1) / (2n - 1)!$],
  [10. $sum_(n = 1)^(+oo) (n + 1) / n^(2n) x^n$],
  [11. $sum_(n = 0)^(+oo) (x + 3)^n / 2^n$],
  [12. $sum_(n = 0)^(+oo) x^n / ((n + 1) 5^n)$],
  [13. $sum_(n = 1)^(+oo) (-1)^n x^n / ((2n - 1) 3^(2n - 1))$],
  [14. $sum_(n = 1)^(+oo) (-1)^(n + 1) ((n + 1) x^n) / n!$],
  [15. $sum_(n = 1)^(+oo) (-1)^(n + 1) (x - 1)^n / n$],
  [16. $sum_(n = 0)^(+oo) (x + 2)^n / ((n + 1) 2^n)$],
  [17. $sum_(n = 0)^(+oo) (sinh 2n) x^n$],
  [18. $sum_(n = 1)^(+oo) x^n / ln(n + 1)$],
  [19. $sum_(n = 2)^(+oo) (-1)^(n + 1) x^n / (n (ln n)^2)$],
  [20. $sum_(n = 1)^(+oo) (x + 5)^(n - 1) / n^2$],
  [21. $sum_(n = 1)^(+oo) n^2 / 5^n (x - 1)^n$],
  [22. $sum_(n = 0)^(+oo) (4^(n + 1) x^(2n)) / (n + 3)$],
  [23. $sum_(n = 1)^(+oo) (ln n (x - 5)^n) / (n + 1)$],
  [24. $sum_(n = 1)^(+oo) x^n / n^n$],
  [25. $sum_(n = 1)^(+oo) (-1)^n (1 dot 3 dot 5 dot.c (2n - 1)) / (2 dot 4 dot 6 dot.c 2n) x^(2n + 1)$],
  [26. $sum_(n = 1)^(+oo) n^n (x - 3)^n$],
  [27. $sum_(n = 1)^(+oo) (n! x^n) / n^n$],
  [28. $sum_(n = 1)^(+oo) ((-1)^(n + 1) 1 dot 3 dot 5 dot.c (2n - 1)) / (2 dot 4 dot 6 dot.c 2n) x^n$],
  [],
)

#v(1.2em)

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  column-gutter: 1.8em,
  [29. $x / (1 dot 2) - x^2 / (2 dot 3) + x^3 / (3 dot 4) - x^4 / (4 dot 5) + x^5 / (5 dot 6) - dots.c$],
  [30. $1 + x + x^2 / 2! + x^3 / 3! + x^4 / 4! + dots.c$],
  [31. $x - x^3 / 3! + x^5 / 5! - x^7 / 7! + x^9 / 9! - dots.c$],
  [32. $1 - x^2 / 2! + x^4 / 4! - x^6 / 6! + x^8 / 8! - x^(10) / 10! + dots.c$],
  [33. $x + 2x^2 + 3x^3 + 4x^4 + dots.c$],
  [34. $x + 2^2 x^2 + 3^2 x^3 + 4^2 x^4 + dots.c$],
  [35. $1 - x + x^2 / 2 - x^3 / 3 + x^4 / 4 - dots.c$],
  [36. $1 + x + x^2 / sqrt(2) + x^3 / sqrt(3) + x^4 / sqrt(4) + x^5 / sqrt(5) + dots.c$],
  [37. $1 - x / (1 dot 3) + x^2 / (2 dot 4) - x^3 / (3 dot 5) + x^4 / (4 dot 6) - dots.c$],
  [38. $x / (2^2 - 1) + x^2 / (3^2 - 1) + x^3 / (4^2 - 1) + x^4 / (5^2 - 1) + dots.c$],
  [39. $1 - x / 2 + x^2 / 2^2 - x^3 / 2^3 + x^4 / 2^4 - dots.c$],
  [40. $1 + 2x + 2^2 x^2 + 2^3 x^3 + 2^4 x^4 + dots.c$],
  [41. $1 + 2x + (2^2 x^2) / 2! + (2^3 x^3) / 3! + (2^4 x^4) / 4! + dots.c$],
  [42. $x / 2 + (2x^2) / 3 + (3x^3) / 4 + (4x^4) / 5 + (5x^5) / 6 + dots.c$],
  [43. $(x - 1) / 1 + (x - 1)^2 / 2 + (x - 1)^3 / 3 + (x - 1)^4 / 4 + dots.c$],
  [44. $1 + (x + 2) + (x + 2)^2 / 2! + (x + 2)^3 / 3! + dots.c$],
  [45. $1 + (x + 1) / 2 + (x + 1)^2 / 2^2 + (x + 1)^3 / 2^3 + dots.c$],
  [46. $(x - 2) / 1^2 + (x - 2)^2 / 2^2 + (x - 2)^3 / 3^2 + (x - 2)^4 / 4^2 + dots.c$],
  [47. $(x + 5) / (1 dot 2) + (x + 5)^2 / (2 dot 3) + (x + 5)^3 / (3 dot 4) + (x + 5)^4 / (4 dot 5) + dots.c$],
  [48. $(x + 3) - 2(x + 3)^2 + 3(x + 3)^3 - 4(x + 3)^4 + dots.c$],
)
== Derivación e integración de series de potencias, serie de potencias geométrica y deducción de series a partir de series conocidas

#show math.equation: math.display

=== Derivación e integración término a término (problemas 1 a 10)

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  column-gutter: 1.8em,
  [1. $f(x) = sum_(n = 1)^(+oo) x^n / n^2$],
  [2. $f(x) = sum_(n = 1)^(+oo) (-1)^(n - 1) x^n / n$],
  [3. $f(x) = sum_(n = 1)^(+oo) x^n / sqrt(n)$],
  [4. $f(x) = sum_(n = 2)^(+oo) (x - 2)^n / sqrt(n - 1)$],
  [5. $f(x) = sum_(n = 1)^(+oo) (-1)^(n - 1) x^(2n - 1) / (2n - 1)!$],
  [6. $f(x) = sum_(n = 0)^(+oo) x^(2n) / (n!)^2$],
  [7. $f(x) = sum_(n = 1)^(+oo) (n + 1)(3x - 1)^n$],
  [8. $f(x) = sum_(n = 1)^(+oo) x^(2n - 2) / (2n - 2)!$],
  [9. $f(x) = sum_(n = 1)^(+oo) (x - 1)^n / (n 3^n)$],
  [10. $f(x) = sum_(n = 2)^(+oo) (-1)^n (x - 3)^n / (n(n - 1))$],
)

=== Serie geométrica y deducción a partir de series conocidas

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  column-gutter: 1.8em,
  [1. $f(x) = 1 / (1 + x)$],
  [2. $f(x) = 1 / (1 + x)^2$ _Sugerencia:_ derive el problema 1.],
  [3. $f(x) = 1 / (1 - x)^3$],
  [4. $f(x) = x / (1 + x)^2$],
  [5. $f(x) = 1 / (2 - 3x) = (1/2) / (1 - 3/2 x)$],
  [6. $f(x) = 1 / (3 + 2x)$],
  [7. $f(x) = x^2 / (1 - x^4)$],
  [8. $f(x) = x^3 / (2 - x^3)$],
  [9. $f(x) = integral_0^x ln(1 + t) dif t$],
  [10. $f(x) = integral_0^x tan^(-1) t dif t$],
  [13. $f(x) = e^(-x)$],
  [14. $f(x) = x e^(x^2)$],
  [15. $f(x) = e^x + e^(-x)$],
  [16. $f(x) = e^(2x) - 1 - 2x$],
)

=== Demostraciones y series por integración/diferenciación término a término

#set enum(numbering: "1.", start: 50, spacing: 1.3em)

+ Obtenga una serie de potencias para $x e^x$ al multiplicar la serie para $e^x$ por $x$; después integre, término a término de $0$ a $1$, la serie resultante para demostrar que
  $ sum_(n = 1)^(+oo) 1 / (n!(n + 2)) = 1/2. $

+ *a)* Obtenga una representación en serie de potencias para $x^2 e^(-x)$. *b)* Al diferenciar término a término la serie del inciso *a)*, demuestre que
  $ sum_(n = 1)^(+oo) (-2)^(n + 1) (n + 2) / n! = 4. $

+ *a)* Obtenga una representación en serie de potencias para $(e^x - 1) / x$. *b)* Al diferenciar término a término la serie del inciso *a)*, demuestre que
  $ sum_(n = 1)^(+oo) n / (n + 1)! = 1. $

+ Al integrar, término a término de $0$ a $x$, la representación en serie de potencias para $t tan^(-1) t$, demuestre que
  $ sum_(n = 1)^(+oo) (-1)^(n + 1) x^(2n + 1) / ((2n - 1)(2n + 1)) = 1/2 [(x^2 + 1) tan^(-1) x - x]. $

+ *a)* Obtenga una representación en serie de potencias para $e^(-x^2)$. *b)* Al diferenciar término a término dos veces la serie de potencias del inciso *a)*, demuestre que
  $ sum_(n = 1)^(+oo) (-1)^(n + 1) (2n + 1) / (2^n n!) = 1. $
