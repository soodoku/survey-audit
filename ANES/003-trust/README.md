# 003 · Six people with no scorable trust answers receive zero

**Coding discrepancy** · 2008 · Cumulative VCF0656

The four trust questions list code 9 as a valid response, including “don’t know.” Code 0 marks missing or unasked items. The scoring instructions for VCF0656 give no point value for 9. They specify 999 when none of the four answers can be scored.

Two people have four 9s. Four have a 0 followed by three 9s. All six receive zero, the lowest possible trust score. Counting 9 as zero and excluding code 0 reproduces all 2,101 published scores in 2008, although we cannot see the production code.

| Example | Published score | Using scorable answers |
| --- | ---: | ---: |
| Case 59, one code 9 | 29 | 39 |
| Case 1756, four 9s | 0 | Missing |

Among the other 49 discrepancies the published score averages 20.31 points below the reconstruction.

[ANES cumulative codebook, February 2026, PDF page 305](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=305) · [0656.csv](../../analysis/results/0656.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/003-trust/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
