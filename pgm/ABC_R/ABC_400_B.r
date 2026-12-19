con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = numeric(), quiet = TRUE)
close(con)
inf <- "inf"
blank <- ""
yn <- "\n"
one <- 1L
d_limit_val <- 1000000000.0
d_one <- 1.0
token_idx <- one
N <- token[token_idx]
token_idx <- token_idx + one
M <- token[token_idx] |>
  as.integer()
sum_val <- d_one
term_val <- d_one
is_inf <- FALSE
if (M >= one) {
  for (step_idx in seq_len(M)) {
    term_val <- term_val * N
    sum_val  <- sum_val + term_val
    if (sum_val > d_limit_val) {
      is_inf <- TRUE
      break
    }
  }
}
if (is_inf) {
  inf |>
    cat(yn, sep = blank)
} else {
  sprintf(fmt = "%.0f", sum_val) |>
    cat(yn, sep = blank)
}
q("no")