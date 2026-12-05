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
len <- N - one
D <- token[token_idx:(token_idx + len - one)]
for (i in seq_len(len)) {
  row_vec <- cumsum(D[i:len])
  row_vec |>
    paste(collapse = space) |>
    cat(yn, sep = blank)
}
q("no")