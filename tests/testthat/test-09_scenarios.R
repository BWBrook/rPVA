context("Checkpoint 9 – scenario layer")

test_that("wrapper finds and summarises the five core scenarios", {
  tbl <- run_scenarios("woodhen",
                       csv_out  = NULL,
                       rds_out  = NULL,
                       parallel = FALSE)
  expect_equal(tbl$scenario, c(
    "woodhen_no_intervention",
    "woodhen_pig_control",
    "woodhen_captive_pig",
    "woodhen_rat_eradication",
    "woodhen_future_baseline"
  ))
  expect_equal(tbl$PE, c(0.519, 0.315, 0.045, 0, 0))
  expect_equal(tbl$Nmed, c(16, 111, 128, 996, 1082))
  expect_no_local_artifacts()
})
