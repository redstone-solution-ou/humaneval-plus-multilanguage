eval_terms <- function(xs, x) {
  # Add the terms left to right, in doubles (sum() would use extended precision).
  total <- 0
  for (i in seq_along(xs)) {
    total <- total + xs[i] * x^(i - 1)
  }
  total
}

check <- function(c, xs, expected) {
  result <- find_zero(xs)
  ok <- is.numeric(result) && length(result) == 1L && isTRUE(is.finite(result))
  if (ok) {
    x <- as.numeric(result)
    ok <- isTRUE(abs(eval_terms(xs, x)) <= 1e-4)
    if (!ok) {
      # Accept a zero within d of x: a sign change (or an exact zero) over [x - d, x + d].
      d <- 1e-6 * max(1, abs(x))
      lo <- eval_terms(xs, x - d)
      hi <- eval_terms(xs, x + d)
      ok <- isTRUE(lo == 0) || isTRUE(hi == 0) ||
        isTRUE((lo < 0 && hi > 0) || (lo > 0 && hi < 0))
    }
  }
  if (!ok) {
    stop(sprintf(
      "case %d: find_zero returned %s, which is not a zero of xs; expected a zero such as %s",
      c,
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
