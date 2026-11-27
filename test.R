library(parallel)
library(parallelly)

n_cores <- parallelly::availableCores()

results <- mclapply(
  1:10,
  function(x) {
    list(
      x = x,
      result = x^2,
      pid = Sys.getpid()
    )
  },
  mc.cores = min(2, n_cores)
)

results
