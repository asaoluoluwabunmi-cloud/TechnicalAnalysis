# Student: Oluwabunmi | BDA400 | Assignment 5
# BDA400 Assignment 5 | crossover
crossover <- function(arr1, arr2) {
  if (length(arr1)!=length(arr2)) stop("Both arrays should have the same length")
  crossover_signals <- rep("None",length(arr1))
  if (length(arr1)>1) for (i in 2:length(arr1)) {
    if (anyNA(c(arr1[i-1],arr1[i],arr2[i-1],arr2[i]))) next
    if (arr1[i]>arr2[i] && arr1[i-1]<=arr2[i-1]) crossover_signals[i] <- "Up"
    else if (arr1[i]<arr2[i] && arr1[i-1]>=arr2[i-1]) crossover_signals[i] <- "Down"
  }
  return(crossover_signals)
}
