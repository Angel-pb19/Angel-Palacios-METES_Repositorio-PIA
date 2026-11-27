# Análisis de varianza ANOVA

pinos <- read.csv("Datos_Rascon_Anova.csv", header = T)

boxplot(pinos$DAP ~ pinos$Paraje,
        col = "lightblue",
        xlab = "Parajes",
        ylab = "DAP (cm)",
        main = "Análisis de varianza")

tapply(pinos$DAP, pinos$Paraje, mean)
tapply(pinos$DAP, pinos$Paraje, var)


# Función aov

pin.aov <- aov(pinos$DAP ~ pinos$Paraje)
summary(pin.aov)

# La funcion de TukeyHSD() me ayuda a encontrar las diferencias
TukeyHSD(pin.aov)

plot(TukeyHSD(pin.aov))