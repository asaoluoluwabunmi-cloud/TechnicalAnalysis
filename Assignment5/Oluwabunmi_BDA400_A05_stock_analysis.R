# Student: Oluwabunmi | BDA400 | Assignment 5
for (f in c("sma","ema","macd","stdev","linreg","rsi","stoch_rsi","crossover","crossunder")) source(paste0("Oluwabunmi_BDA400_A05_", f,".R"))
# Synthetic demonstration, not historical market observations.
make_stock <- function(symbol, offset) {
  i <- seq_len(90)
  close <- 100+offset+i/10+5*sin(i/4)
  open <- close+cos(i)
  data.frame(Symbol=symbol, Date=as.Date("2026-01-01")+i-1,
             Open=open, High=pmax(open,close)+1, Low=pmin(open,close)-1,
             Close=close, Volume=10000+100*i)
}
# To use historical data, supply a CSV with the same column names.
args <- commandArgs(trailingOnly=TRUE)
raw <- if (length(args)) read.csv(args[1]) else rbind(make_stock("DEMO_A",0),make_stock("DEMO_B",20))
raw$Date <- as.Date(raw$Date)
stopifnot(!anyNA(raw$Date), !anyDuplicated(raw[c("Symbol","Date")]))
stocks <- split(raw,raw$Symbol)
analyse <- function(d, source="Close") {
  d <- d[order(d$Date),]
  x <- d[[source]]
  stopifnot(length(x)>=26, all(is.finite(x)))
  d$SMA <- c(rep(NA_real_,19),sma(x,20))
  d$EMA <- ema(x,12)
  m <- macd(x,12,26,9)
  d$MACD <- m$macd_line; d$Signal <- m$signal_line
  d$RSI <- rsi(x,14)
  up <- crossover(d$MACD,d$Signal)
  down <- crossunder(d$MACD,d$Signal)
  d$Trade <- ifelse(up=="Up","Buy",ifelse(down=="True","Sell","Hold"))
  d
}
results <- lapply(stocks,analyse)
# Filter after calculating indicators to preserve warm-up history.
filtered <- lapply(results,function(d) subset(d,Date>=min(Date)+30 & !is.na(RSI) & RSI<70))
print(lapply(filtered,tail))
# Signals are illustrative, not investment recommendations.
