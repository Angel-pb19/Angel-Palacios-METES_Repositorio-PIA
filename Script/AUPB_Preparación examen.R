costal <- c(87.7, 80.01, 77.28, 78.76, 81.52, 74.2, 80.71, 79.5, 77.87, 81.94,
            80.7, 82.32, 75.78, 80.19, 83.91, 79.4, 77.52, 77.62, 81.4, 74.89,
            82.95, 73.59, 77.92, 77.18, 79.83, 81.23, 79.28, 78.44, 79.01,
            80.47, 76.23, 78.89, 77.14, 69.94, 78.54, 79.7, 82.45, 77.29,
            75.52, 77.21, 75.99, 81.94, 80.41, 77.7)

#Explique con sus propias palabras qué representan H0 y H1.
#H0: representa el valor total de peso de los costales
#H1: representa el valor del peso que indica que es menor al peso de los costales o restante

#¿Por qué corresponde utilizar una prueba de una cola?
#porque la pregunta de investigación establece
#explícitamente que se desea determinar si la media es menor que 80 kg.

#Calcule la media y desviación estándar de los 44 costales.
mean(87.7, 80.01, 77.28, 78.76, 81.52, 74.2, 80.71, 79.5, 77.87, 81.94,
     80.7, 82.32, 75.78, 80.19, 83.91, 79.4, 77.52, 77.62, 81.4, 74.89,
     82.95, 73.59, 77.92, 77.18, 79.83, 81.23, 79.28, 78.44, 79.01,
     80.47, 76.23, 78.89, 77.14, 69.94, 78.54, 79.7, 82.45, 77.29,
     75.52, 77.21, 75.99, 81.94, 80.41, 77.7)
#media: 87.7

sd(costal)
#desviacion estandar: 3.056023

t.test(costal, mu = 80, alternative = "less")

#estadistico t: -2.3644
#grados de libertad: 43
#valor de p: 0.01132
#media observance: 78:91

#p <0,05 ⇒Rechazar H0 debido a que es 0.01

#En conclusion si existe evidencia que afirme que el contenido de los costales si
#es menor a 80kg ya que al interpetar lños resultados da un valor de 78.91.

