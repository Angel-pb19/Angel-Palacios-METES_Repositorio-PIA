#Correlacion continuacion

#ingresar pares de datos

x4 <- c(8.0, 8.0,  8.0, 8.0, 8.0, 8.0, 8.0, 19.0, 8.0, 8.0, 8.0)
y4 <- c(6.58, 5.76, 7.71, 8.84, 8.47, 7.04, 5.25, 12.50, 5.56, 7.91, 6.89)

mean(x4)
mean(y4)

cor.test(x4, y4)

#Grafica de datos

plot(x4, y4, col= "gray",
     main="Conjunto 1", pch =19)
plot(x4, y4, col= "red",
     main="Conjunto 2", pch =19)
plot(x4, y4, col= "green",
     main="Conjunto 3", pch =19)
plot(x4, y4, col= "blue",
     main="Conjunto 4", pch =19)
par(mfrow = c(2,2))
#Grafica


