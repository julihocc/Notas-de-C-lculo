#set page(
  paper: "us-letter",
  margin: (x: 2cm, y: 2.5cm),
  header: context align(right)[
    #text(fill: rgb("#0039A6"), weight: "bold")[Cálculo Diferencial - Prepa Tec]
  ],
  footer: context [
    #line(length: 100%, stroke: 0.5pt + rgb("#0039A6"))
    #align(center)[#counter(page).display()]
  ]
)

#set text(
  font: "New Computer Modern",
  size: 11pt,
  lang: "es"
)

#set heading(numbering: "1.1")

#let tec_blue = rgb("#0039A6")

// Estilo para títulos
#show heading: it => {
  set text(fill: tec_blue)
  if it.level == 1 {
    block(below: 1em)[
      #text(size: 1.5em, weight: "bold")[#it]
      #v(-0.5em)
      #line(length: 100%, stroke: 1pt + tec_blue)
    ]
  } else {
    block(below: 0.8em)[#it]
  }
}

// Bloque para definiciones o teoremas
#let box_note(title, body) = {
  rect(
    width: 100%,
    stroke: 0.5pt + tec_blue,
    fill: tec_blue.lighten(95%),
    radius: 4pt,
    inset: 10pt
  )[
    #text(fill: tec_blue, weight: "bold")[#title:] \
    #body
  ]
}

// Portada
#align(center + horizon)[
  #text(size: 2.5em, weight: "bold", fill: tec_blue)[Notas de Cálculo Diferencial] \
  #v(1em)
  #text(size: 1.5em)[Prepa Tec] \
  #v(2em)
  #line(length: 50%, stroke: 2pt + tec_blue)
  #v(2em)
  #text(size: 1.2em)[Un bosquejo para el curso] \
  #v(1em)
  #datetime.today().display("[day] de [month repr:long] de [year]")
]

#pagebreak()

#outline(indent: auto)

#pagebreak()

= Introducción a los Límites

El concepto de límite es fundamental para entender el cálculo. Informalmente, decimos que el límite de una función $f(x)$ cuando $x$ tiende a $a$ es $L$, y lo escribimos como:

$ lim_(x arrow a) f(x) = L $

Si podemos hacer que los valores de $f(x)$ estén tan cerca de $L$ como queramos, tomando $x$ suficientemente cerca de $a$.

#box_note("Definición Formal", [
  Sea $f$ una función definida en un intervalo abierto que contiene a $a$ (salvo posiblemente en $a$). Decimos que $lim_(x arrow a) f(x) = L$ si para todo $epsilon > 0$ existe un $delta > 0$ tal que si $0 < |x - a| < delta$, entonces $|f(x) - L| < epsilon$.
])

== Propiedades de los Límites
1. *Suma:* $lim (f(x) + g(x)) = lim f(x) + lim g(x)$
2. *Producto:* $lim (f(x) dot g(x)) = lim f(x) dot lim g(x)$
3. *Cociente:* $lim (f(x) / g(x)) = (lim f(x)) / (lim g(x))$, siempre que el denominador no sea cero.

= La Derivada

La derivada representa la razón de cambio instantánea de una función en un punto específico. Desde una perspectiva geométrica, es la pendiente de la recta tangente a la curva en ese punto.

== Definición por el Límite

La derivada de una función $f(x)$ se define como:

$ f'(x) = lim_(h arrow 0) (f(x+h) - f(x)) / h $

== Reglas Básicas de Derivación

A continuación se presentan las reglas más comunes que utilizaremos en clase:

- *Regla de la Potencia:* $dif/(dif x) (x^n) = n x^(n-1)$
- *Regla de la Constante:* $dif/(dif x) (c) = 0$
- *Regla de la Suma:* $(f + g)' = f' + g'$

#box_note("Ejemplo de Clase", [
  Encuentra la derivada de $f(x) = 3x^2 + 5x - 2$.
  
  *Solución:*
  Aplicando las reglas de derivación:
  $ f'(x) = 3(2x) + 5(1) - 0 = 6x + 5 $
])

= Ejercicios de Práctica

1. Calcula el siguiente límite: $lim_(x arrow 2) (x^2 - 4) / (x - 2)$.

#box_note("Solución Ejercicio 1", [
  Para resolver este límite, factorizamos el numerador como una diferencia de cuadrados:
  $ (x^2 - 4) / (x - 2) = ((x - 2)(x + 2)) / (x - 2) $
  Cancelando el término $(x - 2)$, obtenemos:
  $ lim_(x arrow 2) (x + 2) = 2 + 2 = 4 $
])
2. Deriva la función $g(x) = sqrt(x) + 1/x$.
3. Encuentra la pendiente de la recta tangente a $y = x^2$ en el punto $(1, 1)$.
