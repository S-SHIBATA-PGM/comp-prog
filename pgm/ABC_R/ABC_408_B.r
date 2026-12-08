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
A <- token[token_idx:(token_idx + N - one)]
sorted_a <- A |>
  unique() |>
  sort()
sorted_a |>
  length() |>
  cat(yn, sep = blank)
sorted_a |>
  paste(collapse = space) |>
  cat(yn, sep = blank)
q("no")