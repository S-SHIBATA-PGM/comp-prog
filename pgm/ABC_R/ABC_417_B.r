con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = integer(), quiet = TRUE)
close(con)
blank <- ""
space <- " "
yn <- "\n"
one <- 1L
zero <- 0L
token_idx <- one
N <- token[token_idx]
token_idx <- token_idx + one
M <- token[token_idx]
token_idx <- token_idx + one
A <- token[token_idx:(token_idx + N - one)]
token_idx <- token_idx + N
B <- token[token_idx:(token_idx + M - one)]
for (i in seq_along(B)) {
  pos_idx <- match(B[i], A)
  if (!is.na(pos_idx)) {
    A <- A[-pos_idx]
  }
}
A |>
  paste(collapse = space) |>
  cat(yn, sep = blank)
q("no")