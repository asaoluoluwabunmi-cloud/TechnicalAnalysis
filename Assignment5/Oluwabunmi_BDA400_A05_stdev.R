# Student: Oluwabunmi | BDA400 | Assignment 5
# BDA400 Assignment 5 | stdev
stdev <- function(data) {
  stopifnot(is.numeric(data), length(data)>0, all(is.finite(data)))
  mean_value <- sum(data)/length(data)
  diff_values <- data-mean_value
  squared_diff <- diff_values^2
  variance <- sum(squared_diff)/length(data)
  standard_deviation <- sqrt(variance)
  return(standard_deviation)
}
