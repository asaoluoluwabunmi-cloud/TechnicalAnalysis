# Student: Oluwabunmi | BDA400 | Assignment 5
# BDA400 Assignment 5 | stoch_rsi
stoch_rsi <- function(data, period, k_period, d_period) {
  stopifnot(length(k_period)==1, length(d_period)==1, is.finite(k_period), is.finite(d_period), k_period>=1, d_period>=1, k_period==floor(k_period), d_period==floor(d_period))
  rsi_values <- rsi(data, period)
  valid <- rsi_values[!is.na(rsi_values)]
  k_values <- rep(NA_real_, length(data))
  if (length(valid)>0) {
    min_rsi <- min(valid); max_rsi <- max(valid)
    if (max_rsi>min_rsi) k_values <- (rsi_values-min_rsi)/(max_rsi-min_rsi)
  }
  k_line <- if (length(k_values)>=k_period) sma(k_values,k_period) else numeric(0)
  d_line <- if (length(k_line)>=d_period) sma(k_line,d_period) else numeric(0)
  result <- list(k_line=k_line, d_line=d_line)
  return(result)
}
