# Student: Oluwabunmi | BDA400 | Assignment 5
# BDA400 Assignment 5 | rsi
rsi <- function(data, period) {
  stopifnot(is.numeric(data), all(is.finite(data)), length(period)==1, is.finite(period), period>=1, period==floor(period))
  rsi_values <- rep(NA_real_, length(data))
  if (length(data)<=period) return(rsi_values)
  diff_values <- diff(data)
  gains <- pmax(diff_values, 0)
  losses <- pmax(-diff_values, 0)
  avg_gain <- mean(gains[seq_len(period)])
  avg_loss <- mean(losses[seq_len(period)])
  for (i in (period+1):length(data)) {
    # Follow the supplied pseudocode, including its first smoothing step.
    avg_gain <- (avg_gain*(period-1)+gains[i-1])/period
    avg_loss <- (avg_loss*(period-1)+losses[i-1])/period
    rsi_values[i] <- if (avg_loss==0) { if (avg_gain==0) 50 else 100 } else 100-100/(1+avg_gain/avg_loss)
  }
  return(rsi_values)
}
