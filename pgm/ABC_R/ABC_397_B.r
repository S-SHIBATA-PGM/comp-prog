con <- file(description = "stdin", open = "r")
arr <- readLines(con = con)
close(con)
i <- "i"
o <- "o"
blank <- ""
space <- " "
yn <- "\n"
one <- 1L
zero <- 0L
S <- strsplit(x = arr[one], split = blank, fixed = TRUE)[[one]]
expect_ch <- i
del_cnt <- zero
n_len <- length(S)
for (idx in seq_len(n_len)) {
  ch <- S[idx]
  if (identical(ch, expect_ch)) {
    expect_ch <- if (identical(expect_ch, i)) o else i
  } else {
    del_cnt <- del_cnt + one
  }
}
if (identical(expect_ch, o)) {
  del_cnt <- del_cnt + one
}
del_cnt |>
  cat(yn, sep = blank)
q("no")