con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
Yes <- "Yes"
No <- "No"
questio_mark <- "?"
blank <- ""
yn <- "\n"
one <- 1L
zero <- 0L
token_idx <- one
t <- strsplit(token[token_idx], split = blank, fixed = TRUE)[[one]]
token_idx <- token_idx + one
U <- strsplit(token[token_idx], split = blank, fixed = TRUE)[[one]]
len_t <- t |>
  length()
len_u <- U |>
  length()
is_found <- FALSE
if (len_t >= len_u) {
  max_start <- len_t - len_u + one
  for (start_idx in seq_len(max_start)) {
    sub_t <- t[start_idx:(start_idx + len_u - one)]
    ok_vec <- (sub_t == questio_mark) | (sub_t == U)
    if (all(ok_vec)) {
      is_found <- TRUE
      break
    }
  }
}
if (is_found) {
  Yes |>
    cat(yn, sep = blank)
} else {
  No |>
    cat(yn, sep = blank)
}
q("no")