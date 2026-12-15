test_that("Imported datasets have 30 distinct x values", {
  
  for (filename in c("typed.csv", "ai.csv")) {
    
    d <- read.csv(
      system.file("extdata", filename, package = "ecquad")
    )
    
    expect_equal(nrow(d), 30L)
    expect_equal(length(unique(d$x)), 30L)
  }
  
})
