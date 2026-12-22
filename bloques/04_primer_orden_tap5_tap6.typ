// bloques/02_primer_orden_tap5_tap6.typ
#import "../template.typ": nota-correlacion
= Técnicas de resolución de las EDO de 1.er orden (TAP 5)
== Ecuaciones separables

#show math.equation: math.display
#set enum(numbering: "1.", start: 1, spacing: 1.8em)

Encuentre la solución general para las siguientes ecuaciones diferenciales (problemas 1 al 8):

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  enum.item(1)[$y' = x^2 / y$],
  enum.item(2)[$y' = x^2 / (y(1 + x^3))$],
  enum.item(3)[$y' + y^2 sin x = 0$],
  enum.item(4)[$y' = 1 + x + y^2 + x y^2$],
  enum.item(5)[$y' = (cos^2 x)(cos^2 2y)$],
  enum.item(6)[$x y' = (1 - y^2)^(1/2)$],
  enum.item(7)[$(d y) / (d x) = (x - e^(-x)) / (y + e^y)$],
  enum.item(8)[$(d y) / (d x) = x^2 / (1 + y^2)$],
)

#v(1em)
Resuelva de forma explícita los problemas de valor inicial (PVI) numerados del 9 al 16, y estime el intervalo de validez de cada solución:

#set enum(numbering: "1.", start: 9, spacing: 1.8em)
+ $x d x + y e^(-x) d y = 0, quad y(0) = 1$
+ $(d r)/(d theta) = r^2 / theta, quad r(1) = 2$
+ $y' = (2x)/(y + x^2 y), quad y(0) = -2$
+ $y' = x y^3(1 + x^2)^(-1/2), quad y(0) = 1$
+ $y' = (2x)/(1 + 2y), quad y(2) = 0$
+ $y' = (x(x^2 + 1))/(4y^3), quad y(0) = -1/sqrt(2)$
+ $sin 2x d x + cos 3y d y = 0, quad y(pi/2) = pi/3$
+ $y' = 2(1 + x)(1 + y^2), quad y(0) = 0$

#v(1em)
#set enum(numbering: "1.", start: 17, spacing: 1.8em)
+ Halle la solución del siguiente PVI y especifique su intervalo de definición (sugerencia: ubique los puntos donde $(d x)/(d y) = 0$):
  $ y' = (1 + 3x^2)/(3y^2 - 6y), quad y(0) = 1 $

+ Determine la solución y el intervalo de validez para el PVI (puede ser útil analizar dónde $(d x)/(d y) = 0$):
  $ y' = (3x^2)/(3y^2 - 4), quad y(1) = 0 $

+ Resuelva la siguiente ecuación diferencial asumiendo que la variable $x$ pertenece al intervalo $-1 < x < 1$:
  $ y^2 (1 - x^2)^(1/2) d y = arcsin x d x $

+ Encuentre la solución general de la ecuación diferencial asumiendo que $a, b, c, d$ representan constantes:
  $ (d y) / (d x) = (a x + b) / (c x + d) $

+ Halle la solución de la ecuación considerando $a, b, c, d$ como constantes:
  $ (d y) / (d x) = (a y + b) / (c y + d) $

+ Pruebe que la siguiente ecuación no se puede resolver directamente por separación de variables:
  $ (d y) / (d x) = (y - 4x) / (x - y) $ <sep-no-directa-22>

+ Usando la ecuación de #link(<sep-no-directa-22>)[ecuación 22], aplique la sustitución $v = y/x$ para transformarla en una ecuación separable respecto a $x$ y $v$, y utilícela para encontrar la solución final. <sep-sust-23>
  #nota-correlacion[Continúa directamente el análisis de #link(<sep-no-directa-22>)[ecuación 22]: el fallo de separabilidad directa motiva el cambio homogéneo $v = y/x$.]

+ Definiendo $f(x, y)$ como el lado derecho de la EDO de referencia, se tiene $|f(x, y)| = |y / (1 + 2y^2)| |cos x|$. <sep-cota-a>
  #v(0.4em)
  #h(1.5em) a) Calcule los extremos (máximos y mínimos) de $y / (1 + 2y^2)$ para probar que su valor absoluto está acotado por $1/(2sqrt(2))$ en todo $RR$, y concluya que $|f(x, y)| <= 1/(2sqrt(2))$ en todo el plano $x y$. \
  #h(1.5em) b) Con la cota de #link(<sep-cota-a>)[inciso a], si $y = phi(x)$ satisface el PVI asociado, demuestre que $|phi(x) - 1| <= |x| / (2sqrt(2))$ para todo $x$ y deduzca que el dominio de validez es $-oo < x < oo$. <sep-cota-b>
  #nota-correlacion[El inciso b depende directamente de la cota global probada en el inciso a de #link(<sep-cota-a>)[inciso a].]

== Ecuaciones exactas

Determine si cada una de las ecuaciones de los problemas 1 a 12 es exacta. En caso de serlo, halle la solución.

#set enum(numbering: "1.", start: 1, spacing: 1.8em)
+ $(2x + 3) + (2y - 2)y' = 0$
+ $(2x + 4y) + (2x - 2y)y' = 0$
+ $(3x^2 - 2x y + 2) d x + (6y^2 - x^2 + 3) d y = 0$
+ $(2x y^2 + 2y) + (2x^2 y + 2x)y' = 0$
+ $(d y) / (d x) = - (a x + b y) / (b x + c y)$
+ $(d y) / (d x) = - (a x - b y) / (b x - c y)$
+ $(e^x sin y - 2y sin x) d x + (e^x cos y + 2 cos x) d y = 0$
+ $(e^x sin y + 3y) d x - (3x - e^x sin y) d y = 0$
+ $(y e^(x y) cos 2x - 2e^(x y) sin 2x + 2x) d x + (x e^(x y) cos 2x - 3) d y = 0$
+ $(y/x + 6x) d x + (ln x - 2) d y = 0, quad x > 0$
+ $(x ln y + x y) d x + (y ln x + x y) d y = 0, quad x > 0, quad y > 0$
+ $(x d x) / (x^2 + y^2)^(3/2) + (y d y) / (x^2 + y^2)^(3/2) = 0$

== Ecuaciones que tienen factor integrante

Demuestre que las ecuaciones de los problemas 19 a 22 no son exactas, aunque se transforman en exactas si se multiplican por el factor integrante dado. En seguida, resuelva las ecuaciones.

#set enum(numbering: "1.", start: 19, spacing: 1.8em)
+ $x^2 y^3 + x(1 + y^2)y' = 0, quad mu(x, y) = 1 / (x y^3)$
+ $( (sin y) / y - 2e^(-x) sin x ) d x + ( (cos y + 2e^(-x) cos x) / y ) d y = 0, quad mu(x, y) = y e^x$
+ $y d x + (2x - y e^y) d y = 0, quad mu(x, y) = y$
+ $(x + 2) sin y d x + x cos y d y = 0, quad mu(x, y) = x e^x$

#v(1em)
#set enum(numbering: "1.", start: 24, spacing: 1.8em)
+ Demuestre que si $(N_x - M_y) / (x M - y N) = R$, donde $R$ depende solamente de $x y$, entonces $M + N y' = 0$ tiene un factor integrante de la forma $mu(x y)$. Encuentre una fórmula general para este factor integrante. <fi-gen-24>

#v(1em)
En cada uno de los problemas 25 a 31, encuentre un factor integrante y resuelva la ecuación dada.

#set enum(numbering: "1.", start: 25, spacing: 1.8em)
+ $(3x^2 y + 2x y + y^3) d x + (x^2 + y^2) d y = 0$
+ $y' = e^(2x) + y - 1$
+ $d x + (x/y - sin y) d y = 0$
+ $y d x + (2x y - e^(-2y)) d y = 0$
+ $e^x d x + (e^x cot y + 2y csc y) d y = 0$
+ $[4(x^3 / y^2) + (3/y)] d x + [3(x / y^2) + 4y] d y = 0$
+ $(3x + 6/y) + (x^2 / y + 3 y/x) (d y)/(d x) = 0$ <fi-ej-31>
  #nota-correlacion[Aplique la fórmula general del factor integrante $mu(x y)$ deducida en #link(<fi-gen-24>)[problema 24].]

== Ecuaciones lineales y de Bernoulli

#set enum(numbering: "1.", start: 1, spacing: 1.5em)
En cada uno de los problemas 1 a 8, encuentre la solución general de la ecuación diferencial dada:

+ $y' + 3y = x + e^(-2x)$
+ $y' - 2y = x^2 e^(2x)$
+ $y' + y = x e^(-x) + 1$
+ $y' + (1/x)y = 3 cos(2x), quad x > 0$
+ $y' - y = 2e^x$
+ $x y' + 2y = sin(x), quad x > 0$
+ $y' + 2x y = 2x e^(-x^2)$
+ $(1 + x^2) y' + 4x y = (1 + x^2)^(-2)$

#v(1em)
En cada uno de los problemas 9 a 16, encuentre la solución del problema con valor inicial dado:

#set enum(numbering: "1.", start: 9, spacing: 1.5em)
+ $y' - y = 2x e^(2x), quad y(0) = 1$
+ $y' + 2y = x e^(-2x), quad y(1) = 0$
+ $x y' + 2y = x^2 - x + 1, quad y(1) = 1/2, quad x > 0$ <lin-pvi-11>
+ $y' + 2/x y = (cos(x))/x^2, quad y(pi) = 0, quad x > 0$
+ $y' - 2y = e^(2x), quad y(0) = 2$
+ $x y' + 2y = sin(x), quad y(pi/2) = 1$
+ $x^3 y' + 4x^2 y = e^(-x), quad y(-1) = 0$
+ $x y' + (x + 1)y = x, quad y(ln 2) = 1$

#v(1em)
PVI complementarios con intervalo de validez (variantes de #link(<lin-pvi-11>)[problema 11]):

#set enum(numbering: "1.", start: 17, spacing: 1.5em)
+ $x y' + 2y = x^2 - x + 1, quad y(1) = 1/2$
+ $x y' + y = e^x, quad y(1) = 1$
+ $y' + (cot x)y = 2 csc x, quad y(pi/2) = 1$
+ $x y' + 2y = sin x, quad y(pi) = 1/pi$
+ $y' + (cot x)y = 4 sin x, quad y(-pi/2) = 0$
+ $x(2 + x)y' + 2(1 + x)y = 1 + 3x^2, quad y(-1) = 1$
+ $y' + y = 1/(1 + x^2), quad y(0) = 0$
+ $(1 - x^2)y' - x y = x(1 - x^2), quad y(0) = 2$

#v(1em)
Ecuaciones de Bernoulli (problemas 28 a 31; renumerados aquí como 25 a 28 para evitar choque con la lista anterior):

#set enum(numbering: "1.", start: 25, spacing: 1.5em)
+ $x^2 y' + 2x y - y^3 = 0, quad x > 0$
+ $y' = r y - k y^2, quad r > 0, quad k > 0$ (modelo logístico poblacional).
+ $y' = epsilon y - sigma y^3, quad epsilon > 0, quad sigma > 0$ (estabilidad del flujo de fluidos).
+ $(d y) / (d t) = (Gamma cos t + T)y - y^3$, donde $Gamma$ y $T$ son constantes.

== Ecuaciones homogéneas y de coeficientes lineales reducibles a homogéneas

#set enum(numbering: "1.", start: 1, spacing: 1.5em)
Demuestre que las ecuaciones de los problemas 1 a 8 son homogéneas y encuentre sus soluciones:

#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  enum.item(1)[$(d y)/(d x) = (x + y)/x$],
  enum.item(2)[$2y d x - x d y = 0$],
  enum.item(3)[$(d y)/(d x) = (x^2 + x y + y^2)/x^2$],
  enum.item(4)[$(d y)/(d x) = (x^2 + 3y^2)/(2x y)$],
  enum.item(5)[$(d y)/(d x) = (4y - 3x)/(2x - y)$],
  enum.item(6)[$(d y)/(d x) = - (4x + 3y)/(2x + y)$],
  enum.item(7)[$(d y)/(d x) = (x + 3y)/(x - y)$],
  enum.item(8)[$(x^2 + 3x y + y^2) d x - x^2 d y = 0$],
)

#set enum(numbering: "1.", start: 9, spacing: 1.5em)
+ a) Encuentre la solución de $(d y)/(d x) = (2y - x)/(2x - y)$. <hom-9a>
  b) Con la sustitución preliminar $x = X - h$, $y = Y - k$ (eligiendo $h, k$ para reducirla a la forma de #link(<hom-9a>)[inciso 9a]), resuelva $(d y)/(d x) = (2y - x + 5)/(2x - y - 4)$. <hom-9b>
+ Resuelva $(d y)/(d x) = - (4x + 3y + 15)/(2x + y + 7)$. #h(2.5em) _Sugerencia:_ aplique el cambio de coordenadas de #link(<hom-9b>)[inciso 9b].
+ Resuelva $(d y)/(d x) = - (4x + 3y + 5)/(2x + y + 7)$. #h(2.5em) _Sugerencia:_ aplique el cambio de coordenadas de #link(<hom-9b>)[inciso 9b].

== Ecuaciones de la forma $y' = f(a x + b y + c)$

#set enum(numbering: "1.", start: 23, spacing: 1.8em)
#grid(
  columns: (1fr, 1fr),
  row-gutter: 1.8em,
  enum.item(23)[$(d y)/(d x) = (x + y + 1)^2$],
  enum.item(24)[$(d y)/(d x) = (1 - x - y)/(x + y)$],
  enum.item(25)[$(d y)/(d x) = tan^2(x + y)$],
  enum.item(26)[$(d y)/(d x) = sin(x + y)$],
  enum.item(27)[$(d y)/(d x) = 2 + sqrt(y - 2x + 3)$],
  enum.item(28)[$(d y)/(d x) = 1 + e^(y - x + 5)$],
)

#set enum(numbering: "1.", start: 29, spacing: 1.8em)
+ $(d y)/(d x) = cos(x + y), quad y(0) = pi/4$
+ $(d y)/(d x) = (3x + 2y)/(3x + 2y + 2), quad y(-1) = -1$

== Problemas de aplicación modelados con EDO de 1.er orden
=== Geométricas

#set enum(numbering: "1.", start: 39, spacing: 1.8em)
+ Trayectorias ortogonales (resolver solo uno de los literales): <app-geom-39>
  #h(1.5em) a) $x y = c$ \
  #h(1.5em) b) $(x - c)^2 + y^2 = c^2$ \
  #h(1.5em) c) $x^2 - x y + y^2 = c^2$ \
  #h(1.5em) d) $2c y + x^2 = c^2, quad c > 0$
+ Si dos rectas de pendientes $m_1$ y $m_2$ forman un ángulo $theta$, demuestre que $(tan theta)(1 + m_1 m_2) = m_2 - m_1$. Úselo para hallar curvas que cortan a $45^degree$ a:
  #h(2em) a) $x - 2y = c$ #h(4em) b) $x^2 + y^2 = c^2$
+ Encuentre todas las curvas planas cuya tangente en cada punto $(x, y)$ pasa por el punto fijo $(a, b)$.
+ La recta normal a una curva en $(x, y)$ pasa por $(2, 0)$. Si contiene a $(2, 3)$, halle su ecuación.
+ Halle todas las curvas planas en las que el eje $y$ biseca el segmento de la recta tangente entre el punto de tangencia y el eje $x$.

=== Poblaciones

#set enum(numbering: "1.", start: 15, spacing: 1.8em)
+ Ecuación logística $(d N)/(d t) = r N [1 - (N/K)]$:
  a) Si $N_0 = K/3$, halle el tiempo $tau$ de duplicación y su valor para $r = 0.025$ /año.
  b) Si $N_0 / K = alpha$, halle $T$ tal que $N(T)/K = beta$ ($0 < alpha, beta < 1$).
+ a) Resuelva la ecuación de Gompertz $(d N)/(d t) = r N ln(K/N)$ con $N(0) = N_0$ (sugerencia: $u = ln(N/K)$).

#set enum(numbering: "1.", start: 1, spacing: 1.8em)
+ $(d C)/(d t) = C(1 - 0.0005 C), quad C(0) = 1, quad t > 0$. Halle $C(10)$ y el límite cuando $t -> oo$.
+ Modelo logístico con $N(0) = 500$, $N(1) = 1000$ y límite $50 thin 000$. Determine $N(t)$.
+ $(d P)/(d t) = P(10^(-1) - 10^(-7) P), quad P(0) = 5000$ ($t$ en meses). Halle población límite y cuándo llega a la mitad.

=== Decaimiento y datación con radiocarbono

#set enum(numbering: "1.", start: 1, spacing: 1.8em)
+ $(d Q)/(d t) = -0.0525 Q$ ($Q$ en mg, $t$ en años): a) semivida $tau$; b) remanente a los 10 años desde $50$ mg.
+ Einsteinio 253: halle vida media $tau$ si se reduce a un tercio en $11.7$ días.
+ Radio 226 (semivida $1620$ años): tiempo para reducir a $3/4$ de su masa inicial.
+ Contenedor con $100$ mg de torio 234 e ingreso de $1$ mg/día: a) $Q(t)$; b) límite $Q_1$; c) tiempo para quedar a $0.5$ mg sobre $Q_1$; d) tasa $k$ para estabilizar en $100$ mg.
+ *Datación por radiocarbono* (semivida $approx 5568$ años): a) constante $r$; b) $Q(t)$; c) antigüedad si queda el $20\%$.

=== Mezclas

#set enum(numbering: "1.", start: 18, spacing: 1.8em)
+ Depósito de $120$ L de agua pura con entrada/salida de $2$ L/min a concentración $gamma$ g/L. Halle $m(t)$ y límite cuando $t -> oo$.
+ Tanque de $200$ L a $1$ g/L con agua pura a $2$ L/min. Tiempo para bajar al $1\%$ inicial.
+ Depósito de $100$ gal con $1/2$ lb/gal a $2$ gal/min durante $10$ min; luego agua pura a $2$ gal/min. Masa de sal a los $20$ min.
+ Contenedor de $500$ gal con $200$ gal y $100$ lb de sal; entra $1$ lb/gal a $3$ gal/min y sale a $2$ gal/min. Sal antes del rebose, concentración al derramar y límite teórico.
+ Recinto de $1200$ $"pies"^3$ con humo al $4\%$ de CO a $0.1$ $"pies"^3/"min"$: a) $x(t)$; b) tiempo $tau$ para $x = 0.00012$.
+ Lago de volumen $V$ con aporte $r k + P$ y salida $r c$: a) $c(t)$ y asíntota; b) con $k = P = 0$, tiempos al $50\%$ y $10\%$; c) estime $T$ al $10\%$ para Superior, Michigan, Erie y Ontario.

#set enum(numbering: "1.", start: 21, spacing: 1.8em)
+ Tanque de $200$ L con $30$ g de sal; entra/sale $4$ L/min a $1$ g/L. Calcule $A(t)$. <mez-21>
+ Resuelva #link(<mez-21>)[problema 21] suponiendo que entra agua pura.
+ Tanque de $500$ gal de agua pura; entra/sale $5$ gal/min a $2$ lb/gal. Calcule $A(t)$. <mez-23>
+ Resuelva #link(<mez-23>)[problema 23] si sale a $10$ gal/min. ¿Cuándo se vacía?
+ Tanque con $100$ gal y $10$ lb de sal; entra $1/2$ lb/gal a $6$ gal/min y sale a $4$ gal/min. Sal a los $30$ min.
+ Tanque de $400$ gal con acumulación neta de $4$ gal/min (entra $3$ gal/min o flujo equivalente según enunciado; sale $2$ gal/min): a) cuándo derrama; b) sal al derramar; c) método para $t = 150$ min; d) límite $t -> oo$; e) gráfica de $A(t)$.

=== Ley de enfriamiento de Newton

#set enum(numbering: "1.", start: 14, spacing: 1.8em)
+ Café: $200^degree "F"$, a $1$ min $190^degree "F"$, ambiente $70^degree "F"$. ¿Cuándo llega a $150^degree "F"$?
+ Cadáver con ambiente de $32^degree "F"$ (variante del ejemplo de referencia).
+ Cuerpo hallado a medianoche a $85^degree "F"$ (ambiente $70^degree "F"$), luego morgue a $40^degree "F"$ y a $1$ h está a $60^degree "F"$. Estime hora de muerte.

#set enum(numbering: "1.", start: 12, spacing: 1.8em)
+ Termómetro en exterior a $5^degree "F"$: $55^degree "F"$ a $1$ min y $30^degree "F"$ a $5$ min. Temperatura interior inicial.
+ Termómetro de $70^degree "F"$ a $10^degree "F"$: $50^degree "F"$ a $0.5$ min. Lectura en $t = 1$ min y tiempo para $15^degree "F"$.
+ Barra de $20^degree "C"$ en agua hirviendo ($+2^degree "C"$ en $1$ s): tiempos para $90^degree "C"$ y $98^degree "C"$.

= Continuación: Problemas de aplicación modelados con EDO de 1.er orden (TAP 6)
== Circuitos eléctricos RL y RC

#set enum(numbering: "1.", start: 15, spacing: 1.8em)
+ Circuito $L R$: $E = 30$ V, $L = 0.1$ H, $R = 50 Omega$, $i(0) = 0$. Halle $i(t)$ y límite cuando $t -> oo$.
+ Resuelva la EDO $L R$ genérica con $E(t) = E_0 sin(w t)$ e $i(0) = i_0$.
+ Circuito $R C$: $E = 100$ V, $R = 200 Omega$, $C = 10^(-4)$ F, $q(0) = 0$. Halle $q(t)$ e $i(t)$.
+ Circuito $R C$: $E = 200$ V, $R = 1000 Omega$, $C = 5 times 10^(-6)$ F, $i(0) = 0.4$ A. Halle $q(t)$ y límite cuando $t -> oo$.
+ Circuito $L R$ con $E(t)$ por tramos ($120$ V en $[0, 20]$, $0$ en $t > 20$), $L = 20$ H, $R = 2 Omega$, $i(0) = 0$. Halle $i(t)$.
+ Resistor variable $R = k_1 + k_2 t$: demuestre la fórmula cerrada de $q(t)$ para $E(t) = E_0$ y $q(0) = q_0$.
== Sistemas mecánicos

#set enum(numbering: "1.", start: 1, spacing: 1.8em)
+ Esfera de $0.25$ kg desde $30$ m hacia arriba a $20$ m/s (sin fricción): a) altura máxima; b) tiempo total al suelo. <mec-1>
+ Variante de #link(<mez-23>)[problema 23] con resistencia $v / 30$: a) altura máxima; b) instante de impacto (método numérico).
+ Lanzamiento vertical desde el suelo con rapidez inicial $v_0$ sin fricción: a) altura máxima; b) tiempo de subida; c) tiempo total de retorno.
+ Lanzamiento vertical con resistencia proporcional a $v$: exprese $v(t)$ y velocidad terminal $v_l$.
+ Caída libre desde el reposo con resistencia proporcional a $v$: tiempo para alcanzar el $90\%$ de $v_l$.
+ Lancha de $320$ lb, empuje $10$ lb, resistencia $2v$: a) $v(t)$; b) velocidad límite.
+ Paracaidista de $180$ lb desde $5000$ ft (apertura a $10$ s; $0.7|v|$ cerrado, $12|v|$ abierto): a) rapidez al abrir; b) caída previa; c) $v_l$ final; d) tiempo restante.
+ Caída con resistencia proporcional a $sqrt(|v|)$: $v(t)$ y velocidad terminal.
+ Caída desde el reposo con resistencia proporcional a $v^2$: $v(t)$ y velocidad límite.
+ Descenso con resistencia proporcional a $|v|^r$ ($r > 0$): velocidad terminal.
+ Tiro vertical con resistencia $k|v|$: a) $x_m$ y $t_m$; b) desarrollos en serie bajo $k v_0 / (m g) < 1$.
+ Proyectil hacia arriba con resistencia $k|v|$: a) $v(t)$; b) límite $k -> 0$; c) límite $m -> 0$.
+ Esfera en fluido viscoso (Stokes) y gota de aceite de Millikan: a) $v_t$; b) expresión para la carga $e$.
+ Cuerpo de $0.25$ kg desde el reposo con resistencia $0.2|v|$: a) rapidez al caer $30$ m; b) altura máxima para impacto $<= 10$ m/s; c) $k$ requerido desde $30$ m.
+ Cohete desde superficie terrestre ($v_0 = sqrt(2 g R)$): a) $v(x)$; b) tiempo a $240000$ millas ($R = 4000$ millas).
+ Velocidad de escape desde $x_0 = xi R$ y altitud para reducirla al $85\%$ de la superficial.
+ *Braquistócrona:* a) despeje $y'$ de $(1 + y'^2) y = k^2$ y justifique el signo; b) sustituya $y = k^2 sin^2 t$; c) integre con $theta = 2t$ para obtener la cicloide.

== Interés compuesto y otras aplicaciones

#set enum(numbering: "1.", start: 1, spacing: 1.8em)
+ *Inversión y duplicación:* $T(r)$, valor para $r = 7\%$ y tasa para duplicar en $8$ años.
+ *Aportaciones continuas:* $S(t)$, $k$ para $\$10^6$ en $40$ años ($r = 7.5\%$) y $r$ aproximada con $k = 2000$.
+ *Sensibilidad de tasa:* compare $r = 7.5\%$ y $r = 9\%$ en inversión continua.
+ *Amortización:* cuota $k$ para $\$8000$ en $3$ años al $10\%$ continuo e intereses totales.
+ *Hipoteca:* capital máximo con $\$800$/mes al $9\%$ a $20$ años e interés total.
+ *Plazo hipotecario:* compare el caso anterior extendido a $30$ años.
+ *Jubilación:* $S(t)$, retiro de equilibrio $k_0$, tiempo de agotamiento $T$, caso $k = 2 k_0$ ($r = 8\%$), cuota máxima y capital para $\$12000$/año por $20$ años.
+ *Evaporación de gota:* radio $3$ mm a $2$ mm en $0.5$ h; halle $r(t)$.
+ *Propagación de acción (Riccati):* $(d y)/(d t) = (1 - y)[x(t) + b y]$; reduzca a lineal y halle $v(t)$ para $x(t) = a t$.
+ *Estanque cónico:* $(d V)/(d t) = k - alpha pi ((3a)/(pi h))^(2/3) V^(2/3)$; equilibrio, estabilidad y no desborde.
+ *Depósito cilíndrico (Torricelli):* $(d h)/(d t) = (k - alpha a sqrt(2 g h)) / A$; equilibrio independiente de $A$.
+ *Valuación de negocio:* de $\$1$M a $\$1.44$M en $1$ año; instante para $\$2$M.
+ *Atenuación luminosa:* $25\%$ a $3$ ft; intensidad a $15$ ft.
+ *Fármaco en sangre:* $(d x)/(d t) = r - k x$, $x(0) = 0$; límite y tiempo a la mitad.
+ *Demografía natalidad/mortalidad:* $P(t)$ y casos $k_1 > k_2$, $k_1 = k_2$, $k_1 < k_2$.
+ *Fluctuación estacional:* $(d P)/(d t) = (k cos t) P$, $P(0) = P_0$.
+ *Curva de aprendizaje/olvido:* $(d A)/(d t) = k_1(M - A) - k_2 A$, $A(0) = 0$; límite.
+ *Reacción química $A + B -> C$:* $40$ g de $A$, $50$ g de $B$ (razón $2:1$), $10$ g en $5$ min; cantidad en $20$ min y límite.
+ *Vaciado de tanque:* $(d h)/(d t) = -(A_0 / A_w) sqrt(2 g h)$, $h(0) = 20$ ft; tiempo de vaciado (sin y con factor $c = 0.6$).
+ *Tractriz:* $(d y)/(d x) = -y / sqrt(s^2 - y^2)$ desde $(0, 10)$ con $s = 10$.
+ *Ley de Stefan:* $(d T)/(d t) = k(T^4 - T_m^4)$.
+ *Caída con arrastre cuadrático:* $m(d v)/(d t) = m g - k v^2$; $v(t)$, $v_l$ y $s(t)$.
+ *Flotación y arrastre cuadrático:* EDO, solución y velocidad terminal.
+ *Cosecha logística:* $(d P)/(d t) = P(a - b P) - h$ con $a = 5, b = 1, h = 4$; regímenes por $P_0$.
+ *Trayectorias ortogonales:* familia $y = 1/(x + c_1)$.
+ *Bola de nieve:* $(d V)/(d t) = k S$; $V(t)$, $r(t)$ y extinción.
+ *Curva reflectora:* $(d y)/(d x) = (-x + sqrt(x^2 + y^2))/y$; comprobación por $y = u x$, $w = y^2$ y $u = x^2 + y^2$.
+ *Modelo de tsunami:* $1/2 ((d W)/(d x))^2 = 2 W^2 - W^3$; soluciones constantes, no constante y $W(0) = 2$.