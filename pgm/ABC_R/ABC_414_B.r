con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
too <- "Too Long"
blank <- ""
yn <- "\n"
d_hundred <- 100.0
one <- 1L
two <- 2L
zero <- 0L
token_idx <- one
N <- as.integer(token[token_idx])
token_idx <- token_idx + one
rem_vec   <- token[token_idx:(token_idx + N * two - one)]
odd_idx_vec  <- seq(from = one, to = length(rem_vec), by = two)
even_idx_vec <- odd_idx_vec + one
C <- rem_vec[odd_idx_vec]
L <- rem_vec[even_idx_vec] |>
  as.numeric()
if (any(L > d_hundred) || sum(L) > d_hundred) {
  too |>
    cat(yn, sep = blank)
} else {
  C |>
    rep(times = L) |>
    paste(collapse = blank) |>
    cat(yn, sep = blank)
}
q("no")