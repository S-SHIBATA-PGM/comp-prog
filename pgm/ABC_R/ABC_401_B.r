con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
blank <- ""
login <- "login"
logout <- "logout"
private <- "private"
yn <- "\n"
one <- 1L
zero <- 0L
token_idx <- one
N <- token[token_idx] |>
  as.integer()
token_idx <- token_idx + one
S <- token[token_idx:(token_idx + N - one)]
is_login <- FALSE
private_cnt <- zero
for (step_idx in seq_len(N)) {
  curr_op <- S[step_idx]
  if (curr_op == login) {
    is_login <- TRUE
  } else if (curr_op == logout) {
    is_login <- FALSE
  } else if (curr_op == private) {
    if (!is_login) {
      private_cnt <- private_cnt + one
    }
  }
}
private_cnt |>
  cat(yn, sep = blank)
q("no")