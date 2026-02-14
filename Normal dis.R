mu <- 3.4
sigma <- 0.35

pnorm(4, mean = mu, sd = sigma)-pnorm(3, mean = mu, sd = sigma)


# Parameters
mu <- 3.4
sigma <- 0.35
x <- seq(2, 5, length = 1000)   # X-axis

# PDF
y <- dnorm(x, mean = mu, sd = sigma)

# Plot curve
plot(x, y, type = "l", lwd = 2, col = "blue",
     main = "Normal Distribution of Birth Weight",
     xlab = "Birth Weight (kg)",
     ylab = "f(x)")

# Shade area between 3.0 and 4.0
x_shade <- seq(3.0, 4.0, length = 1000)
y_shade <- dnorm(x_shade, mean = mu, sd = sigma)
polygon(c(3.0, x_shade, 4.0), c(0, y_shade, 0),
       col = rgb(0, 0, 1, 0.3), border = NA)

# Add mean line
abline(v = mu, col = "red", lwd = 2, lty = 2)
text(mu, max(y)*0.9, "Mean", col = "red")
