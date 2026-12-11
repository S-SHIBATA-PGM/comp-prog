con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
blank   <- ""
yn      <- "\n"
fmt_int <- "%.0f"
fmt_lo  <- "%09.0f"
one     <- 1L
nine    <- 9L
d_one   <- 1.0
d_ten   <- 10.0
d_zero  <- 0.0
base_val <- 1e9
e4      <- 1e4
e5      <- 1e5
e8      <- 1e8
token_idx <- one
N <- as.integer(token[token_idx])
token_idx <- token_idx + one
K <- as.integer(token[token_idx])
token_idx <- token_idx + one
A <- token[token_idx:(token_idx + N - one)]
if (K < nine) {
  limit_hi <- d_zero
  limit_lo <- d_ten ^ K
} else {
  limit_hi <- d_ten ^ (K - nine)
  limit_lo <- d_zero
}
cur_hi <- d_zero
cur_lo <- d_one
for (i in seq_len(N)) {
  a_val <- A[i]
  a_len <- nchar(a_val)
  if (a_len <= nine) {
    a_hi <- d_zero
    a_lo <- as.numeric(a_val)
  } else {
    a_hi <- as.numeric(substr(a_val, one, a_len - nine))
    a_lo <- as.numeric(substr(a_val, a_len - nine + one, a_len))
  }
  if (a_hi >= base_val || (cur_hi > d_zero && a_hi > d_zero)) {
    cur_hi <- d_zero
    cur_lo <- d_one
  } else {
    p_hi <- floor(cur_lo / e4)
    p_lo <- cur_lo - p_hi * e4
    q_hi <- floor(a_lo / e4)
    q_lo <- a_lo - q_hi * e4
    mid_term       <- p_hi * q_lo + p_lo * q_hi
    low_term       <- p_lo * q_lo
    carry_from_low <- floor(low_term / e4)
    rem_low4       <- low_term - carry_from_low * e4
    mid_total   <- mid_term + carry_from_low
    carry_to_hi <- floor(mid_total / e5)
    rem_mid5    <- mid_total - carry_to_hi * e5
    pq_hi_prod <- p_hi * q_hi
    carry_pq   <- floor(pq_hi_prod / d_ten)
    rem_pq     <- pq_hi_prod - carry_pq * d_ten
    prod_hi    <- carry_pq + carry_to_hi
    prod_lo    <- rem_pq * e8 + rem_mid5 * e4 + rem_low4
    if (prod_lo >= base_val) {
      extra_carry <- floor(prod_lo / base_val)
      prod_hi     <- prod_hi + extra_carry
      prod_lo     <- prod_lo - extra_carry * base_val
    }
    c1_p_hi <- floor(cur_hi / e4)
    c1_p_lo <- cur_hi - c1_p_hi * e4
    c1_val  <- (c1_p_hi * q_hi) * e8 +
      (c1_p_hi * q_lo + c1_p_lo * q_hi) * e4 +
      c1_p_lo * q_lo
    c2_q_hi <- floor(a_hi / e4)
    c2_q_lo <- a_hi - c2_q_hi * e4
    c2_val  <- (p_hi * c2_q_hi) * e8 +
      (p_hi * c2_q_lo + p_lo * c2_q_hi) * e4 +
      p_lo * c2_q_lo
    next_hi <- prod_hi + c1_val + c2_val
    next_lo <- prod_lo
    if (next_hi >= base_val ||
        next_hi > limit_hi ||
        (next_hi == limit_hi && next_lo >= limit_lo)) {
      cur_hi <- d_zero
      cur_lo <- d_one
    } else {
      cur_hi <- next_hi
      cur_lo <- next_lo
    }
  }
}
if (cur_hi == d_zero) {
  sprintf(fmt_int, cur_lo) |>
    cat(yn, sep = blank)
} else {
  paste0(sprintf(fmt_int, cur_hi), sprintf(fmt_lo, cur_lo)) |>
    cat(yn, sep = blank)
}
q("no")