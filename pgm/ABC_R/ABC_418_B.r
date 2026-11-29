con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
c_t <- "t"
fmt <- "%.17f"
blank <- ""
yn <- "\n"
one <- 1L
two <- 2L
three <- 3L
r_zero <- 0.0
max_val <- r_zero
S <- strsplit(token[one], split = blank)[[one]]
t_indices <- which(S == c_t)
size <- length(t_indices)
if (size >= three) {
  limit_l <- size - two
  for (l in seq_len(limit_l)) {
    r_vec <- (l + two):size
    left_pos  <- t_indices[l]
    right_vec <- t_indices[r_vec]
    len_vec <- right_vec - left_pos + one
    cnt_vec <- r_vec - l + one
    valid_mask <- (len_vec >= three) & (cnt_vec >= three)
    if (any(valid_mask)) {
      rate_vec <- (cnt_vec[valid_mask] - two) / (len_vec[valid_mask] - two)
      curr_max <- max(rate_vec)
      if (curr_max > max_val) {
        max_val <- curr_max
      }
    }
  }
}
sprintf(fmt, max_val) |>
  cat(yn, sep = blank)
q("no")