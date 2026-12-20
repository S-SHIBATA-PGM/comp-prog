con <- file(description = "stdin", open = "r")
arr <- readLines(con = con)
close(con)
Yes <- "Yes"
No <- "No"
blank <- ""
space <- " "
yn <- "\n"
one <- 1L
two <- 2L
three <- 3L
seven <- 7L
thirteen <- 13L
A <- strsplit(x = arr[one], split = space, fixed = TRUE)[[one]] |>
  as.integer()
cnt_vec <- integer(thirteen)
for (i in seq_len(seven)) {
  a <- A[i]
  cnt_vec[a] <- cnt_vec[a] + one
}
can_make_full_house <- FALSE
for (i in seq_len(thirteen)) {
  if (cnt_vec[i] >= three) {
    for (j in seq_len(thirteen)) {
      if (i != j && cnt_vec[j] >= two) {
        can_make_full_house <- TRUE
        break
      }
    }
  }
  if (can_make_full_house) {
    break
  }
}
if (can_make_full_house) {
  Yes |>
    cat(yn, sep = blank)
} else {
  No |>
    cat(yn, sep = blank)
}
q("no")