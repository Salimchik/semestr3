<div align="center">

# 📏 Measure Twice

**CS50R · Week 6 · Testing Programs · Problem Set 6**

*Unit tests for `stringr::str_length()`*

![R](https://img.shields.io/badge/Language-R-276DC3?style=for-the-badge&logo=r&logoColor=white)
![testthat](https://img.shields.io/badge/Framework-testthat-7C3AED?style=for-the-badge)
![CS50R](https://img.shields.io/badge/Course-CS50R-A51C30?style=for-the-badge)
![Local assertions](https://img.shields.io/badge/Local_assertions-8%2F8_passed-2EA44F?style=for-the-badge)

[Overview](#overview) · [Test Coverage](#test-coverage) · [Project Structure](#project-structure) · [Results and Evidence](#results-and-evidence)

</div>

---

## Overview

**Measure Twice** is a unit-testing exercise from Harvard’s CS50R. The assignment requires at least four `test_that()` blocks, each with at least one assertion, to verify the documented behavior of `stringr::str_length()`. [Official assignment](https://cs50.harvard.edu/r/psets/6/measure/)

My suite contains **five test blocks and eight assertions**. It covers ordinary and empty strings, whitespace and punctuation, Unicode code points, vector inputs, and missing values. Each block uses `testthat::expect_equal()` to compare the actual result with the expected value.

## Test Coverage

| # | Test block | Expected behavior | Assertions |
|:-:|:--|:--|--:|
| 1 | Ordinary and empty strings | A nonempty string returns its length. An empty string returns `0`. | 2 |
| 2 | Whitespace and punctuation | Leading, internal, and trailing spaces count toward the length, as does punctuation. | 2 |
| 3 | Unicode code points | The rocket emoji (`🚀`) counts as one code point. A lowercase `e` followed by a combining acute accent counts as two. | 2 |
| 4 | Character vectors | The function returns one length per input element and preserves input order. | 1 |
| 5 | Missing values | `NA` stays in the corresponding output position, and an empty string in the same vector returns `0`. | 1 |
| | **Total** | **5 test blocks** | **8** |

> [!NOTE]
> Unicode code points and visible characters can differ. The sequence `e` plus a combining acute accent is displayed as a single accented letter and contains two code points. [Documentation for `str_length()`](https://stringr.tidyverse.org/reference/str_length.html)

## Project Structure

```text
measure/
├── test-str_length.R   # Unit-test suite
├── README.md          # Project overview and results
└── assets/            # Screenshot locations
    ├── passed-tests.png
    ├── check50.png
    └── submit50.png
```

| Tool | Role |
|:--|:--|
| **R** | Defines test inputs and expected values |
| **stringr** | Provides the `str_length()` function under test |
| **testthat** | Organizes test blocks and evaluates assertions |

---

## Results and Evidence

### 1 · Successfully Passed Tests

**Local result:** All five test blocks completed. All eight assertions passed, with zero failures and zero skipped tests.

![Local testthat output for Measure Twice](./assets/passed-tests.png)

*Figure 1 — Local run of the `str_length()` test suite.*

### 2 · check50

CS50’s automated checker for the assignment.

```r
check50("cs50/problems/2024/r/measure")
```

![check50 results for Measure Twice](./assets/check50.png)

*Figure 2 — CS50 automated check results.*

### 3 · submit50

CS50’s submission command for the assignment.

```r
submit50("cs50/problems/2024/r/measure")
```

![submit50 output for Measure Twice](./assets/submit50.png)

*Figure 3 — CS50 assignment submission output.*

---

<div align="center">

**CS50R · Week 6 — Testing Programs**  
`R` · `stringr` · `testthat` · `Unit Testing`

</div>