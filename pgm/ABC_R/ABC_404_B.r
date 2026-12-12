con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
blank <- ""
yn <- "\n"
one <- 1L
four <- 4L
zero <- 0L
token_idx <- one
N <- token[token_idx] |>
  as.integer()
token_idx <- token_idx + one
S <- token[token_idx:(token_idx + N - one)]
token_idx <- token_idx + N
t <- token[token_idx:(token_idx + N - one)]
lines_to_mat <- function(lines_vec, n_dim) {
  char_list <- lines_vec |>
    strsplit(split = blank, fixed = TRUE)
  mat_out   <- unlist(char_list) |>
    matrix(nrow = n_dim, ncol = n_dim, byrow = TRUE)
  return(mat_out)
}
rotate90_mat <- function(mat_in) {
  n_dim   <- nrow(mat_in)
  mat_rot <- matrix(blank, nrow = n_dim, ncol = n_dim)
  for (r_idx in seq_len(n_dim)) {
    for (c_idx in seq_len(n_dim)) {
      mat_rot[c_idx, n_dim - r_idx + one] <- mat_in[r_idx, c_idx]
    }
  }
  return(mat_rot)
}
s_mat <- lines_to_mat(S, N)
t_mat <- lines_to_mat(t, N)
curr_mat <- s_mat
min_cost <- .Machine$integer.max
for (step_idx in seq_len(four)) {
  rot_cnt   <- step_idx - one
  diff_cnt  <- sum(curr_mat != t_mat)
  total_cost <- rot_cnt + diff_cnt
  if (total_cost < min_cost) {
    min_cost <- total_cost
  }
  curr_mat <- rotate90_mat(curr_mat)
}
min_cost |>
  cat(yn, sep = blank)
q("no")