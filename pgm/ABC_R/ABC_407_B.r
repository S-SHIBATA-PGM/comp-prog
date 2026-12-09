con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = integer(), quiet = TRUE)
close(con)
plus <- "+"
minus <- "-"
blank <- ""
yn <- "\n"
fmt <- "%.32f"
one <- 1L
six <- 6L
d_thirty_six <- 36.0
token_idx <- one
X <- token[token_idx]
token_idx <- token_idx + one
Y <- token[token_idx]
dice_vec <- one:six
sum_mat  <- outer(dice_vec, dice_vec, FUN = plus)
diff_mat <- outer(dice_vec, dice_vec, FUN = minus) |>
  abs()
valid_cnt <- sum(sum_mat >= X | diff_mat >= Y)
prob_val <- valid_cnt / d_thirty_six
sprintf(fmt, prob_val) |>
  cat(yn, sep = blank)
q("no")