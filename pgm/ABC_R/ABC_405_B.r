con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = integer(), quiet = TRUE)
close(con)
blank <- ""
yn <- "\n"
one <- 1L
zero <- 0L
token_idx <- one
N <- token[token_idx]
token_idx <- token_idx + one
M <- token[token_idx]
token_idx <- token_idx + one
A <- token[token_idx:(token_idx + N - one)]
unique_vec <- A |>
  unique()
first_pos_vec <- unique_vec |>
  match(table = A)
full_pos <- first_pos_vec |>
  max()
if (length(unique_vec) < M) {
  zero |>
    cat(yn, sep = blank)
} else {
  (N - full_pos + one) |>
    cat(yn, sep = blank)
}
q("no")