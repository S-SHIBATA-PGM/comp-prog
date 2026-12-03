con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
blank <- ""
yn <- "\n"
one <- 1L
token_idx <- one
N <- token[token_idx] |>
  as.integer()
token_idx <- token_idx + one
S <- token[token_idx:(token_idx + N - one)]
comb_mat <- outer(S, S, FUN = paste0)
off_diag_mask <- row(comb_mat) != col(comb_mat)
valid_str <- comb_mat[off_diag_mask]
valid_str |>
  unique() |>
  length() |>
  cat(yn, sep = blank)
q("no")