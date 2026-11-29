# Student: Oluwabunmi | BDA400 | Assignment 5
# BDA400 Assignment 5 | ema
ema <- function(data, period) {
  stopifnot(is.numeric(data), length(data)>0, all(is.finite(data)), length(period)==1, is.finite(period), period>=1, period==floor(period))
  multiplier <- 2/(period+1)
  ema_values <- numeric(length(data))
  ema_values[1] <- data[1]
  if (length(data)>1) for (i in 2:length(data)) {
    ema_values[i] <- (data[i]-ema_values[i-1])*multiplier+ema_values[i-1]
  }
  return(ema_values)
}
