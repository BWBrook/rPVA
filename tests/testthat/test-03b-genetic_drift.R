context("Checkpoint 3b – genetic drift increases F")

spec <- read_test_spec()
spec$env_sd <- 0
spec$demographic_stochasticity <- FALSE
spec$years <- 30; spec$reps <- 1
spec$release_vec <- spec$removal_vec <- rep(0L, length(spec$surv))
out <- run_pva_core(spec, keep_traj = TRUE)

test_that("F monotonically increases without rescue", {
  expect_true(all(diff(as.vector(out$F_traj[, 1])) >= 0))
})

test_that("purging keeps each stage's own lethal equivalents", {
  spec <- list(genetics = TRUE, B_on_fec = 0, Ne_N_ratio = 1, purge_kappa = 4)
  LE <- c(1, 0.3, 0.2, 0, 0)
  out <- genetic_update(
    surv = rep(0.8, 5), fec = rep(1, 5), F = 0.2, LE = LE,
    N_vec = rep(10, 5), spec = spec
  )
  expect_equal(out$LE, LE * (1 - 4 * (1 - 0.2) / (2 * 50)))
})
