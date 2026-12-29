if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("0656"), year == 2008)
stopifnot(sum(is.na(x$pred)) == 6, all(x$obs[is.na(x$pred)] == 0),
          sum(x$pred != x$obs, na.rm = TRUE) == 49)
unscored <- subset(x, is.na(pred))
stopifnot(sum(unscored$VCF0604 == 0) == 4, sum(unscored$VCF0604 == 9) == 2,
          all(unscored$VCF0605 == 9), all(unscored$VCF0606 == 9),
          all(unscored$VCF0608 == 9))
print(unscored)
stopifnot(round(mean(x$pred - x$obs, na.rm = TRUE), 2) == 20.31)
