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
P <- integer(N)
P <- token[token_idx:(token_idx + N - one)]
rank_vec <- integer(N)
for (i in seq_len(N)) {
  curr <- P[i]
  cnt <- zero
  for (j in seq_len(N)) {
    if (P[j] > curr) {
      cnt <- cnt + one
    }
  }
  rank_vec[i] <- one + cnt
}
rank_vec |>
  cat(sep = yn)
q("no")