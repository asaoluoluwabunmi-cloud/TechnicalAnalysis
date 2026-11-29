# Student: Oluwabunmi | BDA400 | Assignment 5
# BDA400 Assignment 5 | linreg
linreg <- function(regressionSource, regressionLength, regressionOffset) {
  n <- length(regressionSource)
  stopifnot(is.numeric(regressionSource), all(is.finite(regressionSource)), length(regressionLength)==1, length(regressionOffset)==1, is.finite(regressionLength), is.finite(regressionOffset), regressionLength>=2, regressionLength==floor(regressionLength), regressionOffset>=0, regressionOffset==floor(regressionOffset))
  if (regressionLength > n) stop("regressionLength cannot be greater than the number of elements in regressionSource")
  if (regressionOffset >= regressionLength) stop("regressionOffset must be less than regressionLength")
  start_index <- max(1, n-regressionLength+regressionOffset)
  end_index <- min(n, n-regressionOffset)
  if (end_index-start_index < 1) stop("Regression requires at least two points")
  source_subset <- regressionSource[start_index:end_index]
  index_values <- seq_along(source_subset)
  mean_index <- sum(index_values)/length(index_values)
  mean_source <- sum(source_subset)/length(source_subset)
  numerator <- sum((index_values-mean_index)*(source_subset-mean_source))
  denominator <- sum((index_values-mean_index)^2)
  slope <- numerator/denominator
  intercept <- mean_source-slope*mean_index
  predicted_values <- slope*index_values+intercept
  result <- list(slope=slope, intercept=intercept, predicted_values=predicted_values)
  return(result)
}
