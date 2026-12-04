con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
Yes <- "Yes"
No <- "No"
blank <- ""
yn <- "\n"
one <- 1L
two <- 2L
S <- strsplit(token[one], split = blank)[[one]]
t_chars <- strsplit(token[two], split = blank)[[one]]
len <- length(S)
if (len <= one) {
  Yes |>
    cat(yn, sep = blank)
} else {
  curr_chars <- S[-one]
  prev_chars <- S[-len]
  upper_mask <- curr_chars %in% LETTERS
  target_prev_chars <- prev_chars[upper_mask]
  if (all(target_prev_chars %in% t_chars)) {
    Yes |>
      cat(yn, sep = blank)
  } else {
    No |>
      cat(yn, sep = blank)
  }
}
q("no")