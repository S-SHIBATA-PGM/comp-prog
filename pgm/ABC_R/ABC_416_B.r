con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
blank <- ""
yn <- "\n"
o <- "o"
period <- "."
sharp  <- "#"
one <- 1L
S <- strsplit(token[one], split = blank)[[one]]
len_val <- S |>
  length()
prev_vec <- c(sharp, S[-len_val])
target_mask <- (S == period) & (prev_vec != period)
S[target_mask] <- o
S |>
  paste(collapse = blank) |>
  cat(yn, sep = blank)
q("no")