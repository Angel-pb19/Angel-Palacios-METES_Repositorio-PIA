#Ejercicio 1
#Regresion lineal

Erupciones2 <- read.csv("erupciones.csv", header = TRUE)

#Grafico de dispersion de los datos 

plot(Erupciones2$waiting, Erupciones2$eruptions,
     xlab = "Tiempo de espera (min)",
     ylab = "DUracion de la erupcion (min)",
     pch = 19, col = "Red")

cor.test(Erupciones2$waiting, Erupciones2$eruptions)

#¿Es significativa la correlacion?
#Si

#Conocer el rango del tiempo
range(Erupciones2$waiting)

#Conocer el rango de la erupcion
range(Erupciones2$eruptions)

boxplot(Erupciones2$eruptions)
fivenum(Erupciones2$eruptions)

cor.test(Erupciones2$eruptions, Erupciones2$waiting)

#Regresion lineal 
#funcion lm

gylm <- lm(Erupciones2$eruptions ~ Erupciones2$waiting)
summary(gylm)

#Graficar la linea de tendencia central
#funcion abline()

plot(Erupciones2$waiting, Erupciones2$eruptions,
     xlab = "Tiempo de espera (min)",
     ylab = "DUracion de la erupcion (min)",
     pch = 19, col = "Red")
abline(gylm, lw = 2)

#Son significativas las regresiones intercepto (α) y la pendiente (β)

X <- c(80, 40, 45, 53, 61)
Intercepto <- -1.874016
Pendiente <- 0.075628
Y_estimada <- Intercepto + (Pendiente*X)

data.frame(
  No = 1:5,
  X = X,
  Y_estimada = Y_estimada)

#Ejercicio 2 
#Estimar el valor de y prima para los valores de x dados, aplicando la formula de la
#regresión.


Datos <- read.csv("datos_control_Rascon.csv", header = TRUE)

#Grafico de dispersion de los datos 

plot(Datos$DAP, Datos$EDAD,
     xlab = "Diámetro a la altura de pecho (DAP)",
     ylab = "Edad (años)",
     pch = 19, col = "Blue")

cor.test(Datos$DAP, Datos$EDAD)

#¿Es significativa la correlacion?
#Si

#Conocer el rango
range(Datos$EDAD)
range(Datos$DAP)
fivenum(Datos$DAP)

#Regresion lineal 
#funcion lm

gylm <- lm(Datos$DAP ~ Datos$EDAD)
summary(gylm)

#Graficar la linea de tendencia central
#funcion abline()

plot(Datos$EDAD, Datos$DAP,
     xlab = "Diámetro a la altura de pecho (DAP)",
     ylab = "Edad (años)",
     pch = 19, col = "Red")
abline(gylm, lw = 2)

#Son significativas las regresiones intercepto (α) y la pendiente (β)

X <- c(12, 20, 26, 34, 45)
Intercepto <- 10.74671
Pendiente <- 0.26013
Y_estimada <- Intercepto + (Pendiente*X)

data.frame(
  No = 1:5,
  X = X,
  Y_estimada = Y_estimada)
       
       