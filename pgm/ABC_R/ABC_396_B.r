con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = integer(), quiet = TRUE)
close(con)
blank <- ""
yn <- "\n"
one <- 1L
two <- 2L
hundred <- 100L
zero <- 0L
token_idx <- one
Q <- token[token_idx]
token_idx <- token_idx + one
cap_len <- hundred + Q
stk_vec <- integer(cap_len)
top_idx <- hundred
query_buf <- integer(Q)
query_idx <- zero
for (q_idx in seq_len(Q)) {
  query_type <- token[token_idx]
  token_idx <- token_idx + one
  if (identical(query_type, one)) {
    push_val <- token[token_idx]
    token_idx <- token_idx + one
    top_idx <- top_idx + one
    stk_vec[top_idx] <- push_val
  } else if (identical(query_type, two)) {
    if (top_idx >= one) {
      query_idx <- query_idx + one
      query_buf[query_idx] <- stk_vec[top_idx]
      top_idx <- top_idx - one
    }
  }
}
query_buf[one:query_idx] |>
  cat(sep = yn)
q("no")