con <- file(description = "stdin", open = "r")
token <- scan(file = con, what = character(), quiet = TRUE)
close(con)
comma <- ","
sharp <- "#"
blank <- ""
yn <- "\n"
one <- 1L
two <- 2L
zero <- 0L
S <- strsplit(token[one], split = blank)[[one]]
pos_vec   <- which(S == sharp)
pos_size  <- length(pos_vec)
odd_idx_vec  <- seq(from = one, to = pos_size, by = two)
even_idx_vec <- odd_idx_vec + one
paste(pos_vec[odd_idx_vec], pos_vec[even_idx_vec], sep = comma) |>
  cat(sep = yn)
q("no")