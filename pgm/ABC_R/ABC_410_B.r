con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = integer(), quiet = TRUE)
close(con)
blank <- ""
space <- " "
yn <- "\n"
one <- 1L
token_idx <- one
N <- token[token_idx]
token_idx <- token_idx + one
Q <- token[token_idx]
token_idx <- token_idx + one
X <- token[token_idx:(token_idx + Q - one)]
box_vec <- integer(N)
ball_vec <- integer(Q)
for (i in seq_len(Q)) {
  x_val <- X[i]
  if (x_val >= one) {
    box_vec[x_val] <- box_vec[x_val] + one
    ball_vec[i] <- x_val
  } else {
    min_idx <- which.min(box_vec)
    box_vec[min_idx] <- box_vec[min_idx] + one
    ball_vec[i] <- min_idx
  }
}
ball_vec |>
  paste(collapse = space) |>
  cat(yn, sep = blank)
q("no")