# 32-bit words are stored as doubles in [0, 2^32), because R integers are signed
# and reserve one bit pattern for NA. Bitwise operations work on 16-bit halves.
word_op <- function(op, x, y) {
  op(x %/% 65536, y %/% 65536) * 65536 + op(x %% 65536, y %% 65536)
}

word_and <- function(x, y) word_op(bitwAnd, x, y)
word_or <- function(x, y) word_op(bitwOr, x, y)
word_xor <- function(x, y) word_op(bitwXor, x, y)
word_not <- function(x) 4294967295 - x

rotate_left <- function(x, s) {
  p <- 2^(32 - s)
  (x %% p) * 2^s + x %/% p
}

# Pad the message and convert it to little-endian 32-bit words, one block of
# 16 words per column.
md5_blocks <- function(bytes) {
  n <- length(bytes)
  padded <- c(
    bytes, 128, rep(0, (55 - n) %% 64),
    ((8 * n) %/% 256^(0:7)) %% 256
  )
  words <- colSums(matrix(padded, nrow = 4) * 256^(0:3))
  matrix(words, nrow = 16)
}

#' MD5 hash of a string
#'
#' Given a string `text`, return its MD5 hash as a string of 32 lowercase
#' hexadecimal digits. The hash is computed on the UTF-8 bytes of `text`.
#' If `text` is an empty string, return `NULL`.
#'
#' Use only the base, stats, utils and methods packages.
#'
#' @param text A single character string.
#' @return A single character string, or `NULL` if `text` is empty.
#'
#' @examples
#' string_to_md5("Hello world")  # "3e25960a79dbc69b674cd4ec67a72c62"
string_to_md5 <- function(text) {
  if (!nzchar(text)) {
    return(NULL)
  }

  modulus <- 2^32
  k <- floor(abs(sin(1:64)) * modulus)
  shifts <- c(
    rep(c(7, 12, 17, 22), 4), rep(c(5, 9, 14, 20), 4),
    rep(c(4, 11, 16, 23), 4), rep(c(6, 10, 15, 21), 4)
  )
  i <- 0:15
  index <- c(i, (5 * i + 1) %% 16, (3 * i + 5) %% 16, (7 * i) %% 16) + 1

  blocks <- md5_blocks(as.integer(charToRaw(enc2utf8(text))))
  state <- c(1732584193, 4023233417, 2562383102, 271733878)

  for (j in seq_len(ncol(blocks))) {
    block <- blocks[, j]
    a <- state[1]
    b <- state[2]
    cc <- state[3]
    d <- state[4]
    for (step in 1:64) {
      f <- if (step <= 16) {
        word_xor(d, word_and(b, word_xor(cc, d)))
      } else if (step <= 32) {
        word_xor(cc, word_and(d, word_xor(b, cc)))
      } else if (step <= 48) {
        word_xor(word_xor(b, cc), d)
      } else {
        word_xor(cc, word_or(b, word_not(d)))
      }
      total <- (a + f + k[step] + block[index[step]]) %% modulus
      a <- d
      d <- cc
      cc <- b
      b <- (b + rotate_left(total, shifts[step])) %% modulus
    }
    state <- (state + c(a, b, cc, d)) %% modulus
  }

  digest <- outer(256^(0:3), state, function(p, w) (w %/% p) %% 256)
  paste(sprintf("%02x", as.integer(digest)), collapse = "")
}
