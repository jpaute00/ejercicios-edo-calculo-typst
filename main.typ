#import "template.typ": *

#let nota-correlacion(texto) = block(
  fill: rgb("#f8f9fb"),
  stroke: (left: 2pt + rgb("#4a6fa5")),
  inset: (x: 8pt, y: 5pt),
  radius: (right: 2pt),
  width: 100%,
  text(size: 9.5pt, fill: rgb("#334155"))[*Correlación:* #texto],
)

#show: doc => template(
  titulo: "Guía de estudio de Ecuaciones Diferenciales",
  profesor: "Jonathan Vicente Paute Torres",
  fecha: "Diciembre 2026",
  logo: image("Imagen/p0001.jpeg", width: 7.5cm),
  agradecimiento: [
    *Mensaje* \
    #v(0.3em)
    Compendio de problemas propuestos de Cálculo Avanzado y Ecuaciones Diferenciales para apoyo académico en ESPOL. Organizado por bloques modulares (TAP 1–14) con notas de correlación entre ejercicios que reutilizan resultados o sustituciones previas.

Esta guía fue elaborada por *Jonathan Vicente Paute Torres* con el objetivo de estudiar y facilitar que cualquier estudiante tenga un material ordenado para aprobar la materia. Los TAP son propuestos por el *Dr. Antonio Chong Escobar* (`achong@espol.edu.ec`), coordinador de la asignatura, y los ejercicios provienen de cuatro libros de referencia:
- Purcell, E. J., Varberg, D., & Rigdon, S. E., _Cálculo_ (9.ª ed.).
- Leithold, L., _El cálculo_ (7.ª ed.).
- Boyce, W. E., & DiPrima, R. C., _Ecuaciones Diferenciales y Problemas con Valores en la Frontera_ (4.ª ed.).
- Zill, D. G., _Ecuaciones Diferenciales con aplicaciones de modelado_ (6.ª ed.).

Mi aporte consistió únicamente en capturar los ejercicios y transcribirlos a Typst. El código fuente es de mi propiedad, abierto y gratuito para cualquier estudiante; *queda estrictamente prohibida su venta*. Gracias y créditos a los libros, a sus autores y al profesor por los TAP.
  ],
  doc,
)
#include "bloques/01_sucesiones.typ"
#pagebreak()
#include "bloques/02_series_de_potencia.typ"
#pagebreak()
#include "bloques/03_intro_tap4.typ"
#pagebreak()
#include "bloques/04_primer_orden_tap5_tap6.typ"
#pagebreak()
#include "bloques/05_segundo_orden_tap7.typ"
#pagebreak()
#include "bloques/06_orden_superior_tap8_tap9.typ"
#pagebreak()
#include "bloques/07_series_laplace_tap10_tap13.typ"
#pagebreak()
#include "bloques/08_sistemas_tap14.typ"
#pagebreak()
#include "bloques/referencias.typ"