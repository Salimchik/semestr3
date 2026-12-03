summarize_scores <- function(scores, pass_mark = 60) {
  if (!is.numeric(scores) || !is.vector(scores)) {
    stop("scores must be a numeric vector.")
  }
  
  if (!is.numeric(pass_mark) || !is.vector(pass_mark) ||
      length(pass_mark) != 1 || is.na(pass_mark) ||
      pass_mark < 0 || pass_mark > 100) {
    stop("pass_mark must be one number from 0 to 100.")
  }
  
  recorded <- scores[!is.na(scores)]
  
  if (any(recorded < 0 | recorded > 100)) {
    stop("scores must be between 0 and 100.")
  }
  
  submitted <- length(recorded)
  missing <- length(scores) - submitted
  passed <- sum(recorded >= pass_mark)
  
  pass_rate <- NA_real_
  average <- NA_real_
  
  if (submitted > 0) {
    pass_rate <- 100 * passed / submitted
    average <- mean(recorded)
  }
  
  return(data.frame(
    submitted = submitted,
    missing = missing,
    passed = passed,
    pass_rate = pass_rate,
    average = average
  ))
}