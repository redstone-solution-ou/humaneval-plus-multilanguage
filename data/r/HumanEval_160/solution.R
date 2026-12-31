# Non-negative big integers are numeric vectors of base 1e5 limbs, with the
# least significant limb first and no leading zero limbs (zero is 0).
LIMB_BASE <- 1e5

big_trim <- function(x) {
  nonzero <- which(x != 0)
  if (length(nonzero) > 0) x[seq_len(max(nonzero))] else 0
}

big_carry <- function(x) {
  while (any(x >= LIMB_BASE)) {
    high <- x %/% LIMB_BASE
    x <- c(x - high * LIMB_BASE, 0) + c(0, high)
  }
  big_trim(x)
}

big_to_double <- function(x) {
  value <- 0
  for (limb in rev(x)) {
    value <- value * LIMB_BASE + limb
  }
  value
}

big_compare <- function(a, b) {
  if (length(a) != length(b)) {
    return(sign(length(a) - length(b)))
  }
  different <- which(a != b)
  if (length(different) == 0) {
    return(0)
  }
  top <- max(different)
  sign(a[top] - b[top])
}

big_add <- function(a, b) {
  n <- max(length(a), length(b))
  big_carry(c(a, numeric(n - length(a))) + c(b, numeric(n - length(b))))
}

# Requires a >= b.
big_subtract <- function(a, b) {
  d <- a - c(b, numeric(length(a) - length(b)))
  while (any(d < 0)) {
    borrow <- as.numeric(d < 0)
    d <- d + borrow * LIMB_BASE - c(0, borrow[-length(borrow)])
  }
  big_trim(d)
}

big_multiply <- function(a, b) {
  if (length(a) > length(b)) {
    tmp <- a
    a <- b
    b <- tmp
  }
  result <- numeric(length(a) + length(b))
  offsets <- seq_along(b) - 1
  for (i in seq_along(a)) {
    index <- offsets + i
    result[index] <- result[index] + a[i] * b
  }
  big_carry(result)
}

big_divide <- function(a, b) {
  if (big_compare(b, 0) == 0) {
    stop("division by zero")
  }
  if (big_compare(a, b) < 0) {
    return(0)
  }
  quotient <- numeric(length(a))
  remainder <- 0
  for (i in rev(seq_along(a))) {
    remainder <- big_trim(c(a[i], remainder))
    low <- 0
    high <- LIMB_BASE - 1
    while (low < high) {
      mid <- (low + high + 1) %/% 2
      if (big_compare(big_carry(b * mid), remainder) <= 0) {
        low <- mid
      } else {
        high <- mid - 1
      }
    }
    quotient[i] <- low
    remainder <- big_subtract(remainder, big_carry(b * low))
  }
  big_trim(quotient)
}

big_power <- function(base, exponent) {
  if (big_compare(exponent, 0) == 0) {
    return(1)
  }
  if (big_compare(base, 1) <= 0) {
    return(base)
  }
  n <- big_to_double(exponent)
  result <- 1
  while (n > 0) {
    if (n %% 2 == 1) {
      result <- big_multiply(result, base)
    }
    n <- n %/% 2
    if (n > 0) {
      base <- big_multiply(base, base)
    }
  }
  result
}

#' Evaluate an algebraic expression
#'
#' Given a vector of basic algebra operators and a vector of integers, build
#' the algebraic expression that puts each operator between two consecutive
#' operands, and return the value of this expression.
#'
#' The basic algebra operators:
#'   Addition       ( "+" )
#'   Subtraction    ( "-" )
#'   Multiplication ( "*" )
#'   Floor division ( "//" )
#'   Exponentiation ( "**" )
#'
#' The usual precedence rules apply: exponentiation comes first and is
#' right-associative, then multiplication and floor division from left to
#' right, then addition and subtraction from left to right.
#'
#' The length of `operator` is equal to the length of `operand` minus one.
#' `operator` has at least one element, and `operand` has at least two.
#'
#' @param operator A character vector of operators.
#' @param operand A numeric vector of non-negative whole numbers.
#' @return The exact value of the expression, as a single whole number. Its
#'   magnitude is at most 2^53, but intermediate values can be larger.
#'
#' @examples
#' # 2 + 3 * 4 - 5
#' do_algebra(c("+", "*", "-"), c(2, 3, 4, 5))  # 9
do_algebra <- function(operator, operand) {
  values <- lapply(operand, big_carry)

  # Exponentiation, from right to left.
  for (i in rev(seq_along(operator))) {
    if (operator[i] == "**") {
      values[[i]] <- big_power(values[[i]], values[[i + 1]])
      values[[i + 1]] <- NULL
      operator <- operator[-i]
    }
  }

  # Each term is non-negative: add up the "+" terms and the "-" terms apart.
  sums <- list("+" = 0, "-" = 0)
  term_sign <- "+"
  term <- values[[1]]
  for (i in seq_along(operator)) {
    value <- values[[i + 1]]
    if (operator[i] == "*") {
      term <- big_multiply(term, value)
    } else if (operator[i] == "//") {
      term <- big_divide(term, value)
    } else {
      sums[[term_sign]] <- big_add(sums[[term_sign]], term)
      term_sign <- operator[i]
      term <- value
    }
  }
  sums[[term_sign]] <- big_add(sums[[term_sign]], term)

  positive <- sums[["+"]]
  negative <- sums[["-"]]
  if (big_compare(positive, negative) >= 0) {
    big_to_double(big_subtract(positive, negative))
  } else {
    -big_to_double(big_subtract(negative, positive))
  }
}
