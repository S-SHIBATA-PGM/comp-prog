con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = integer(), quiet = TRUE)
close(con)
blank <- ""
yn <- "\n"
one <- 1L
token_idx <- one
N <- token[token_idx]
token_idx <- token_idx + one
A <- token[token_idx:(token_idx + N - one)]
sorted_a <- sort(A, decreasing = TRUE)
sum(sorted_a >= seq_len(N)) |>
  cat(yn, sep = blank)
q("no")