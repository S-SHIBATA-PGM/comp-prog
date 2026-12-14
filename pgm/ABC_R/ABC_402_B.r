con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = integer(), quiet = TRUE)
close(con)
blank <- ""
yn <- "\n"
one <- 1L
two <- 2L
zero <- 0L
token_idx <- one
Q <- token[token_idx]
token_idx <- token_idx + one
query <- integer(Q)
head_idx <- one
tail_idx <- one
out_vec <- integer(Q)
out_cnt <- zero
for (step_idx in seq_len(Q)) {
  query_type <- token[token_idx]
  token_idx <- token_idx + one
  if (query_type == one) {
    X <- token[token_idx]
    token_idx <- token_idx + one
    query[tail_idx] <- X
    tail_idx <- tail_idx + one
  } else {
    ticket_val <- query[head_idx]
    head_idx <- head_idx + one
    out_cnt <- out_cnt + one
    out_vec[out_cnt] <- ticket_val
  }
}
if (out_cnt > zero) {
  cat(out_vec[seq_len(out_cnt)], sep = yn)
}
q("no")