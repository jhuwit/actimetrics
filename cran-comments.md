## R CMD check results

0 errors | 0 warnings | 1 note

* This is an update release (0.12.0).

## Notes on the CRAN check page

The CRAN check results for 0.11.0 show NOTEs under "checking dependencies in
R code" on r-devel-linux-x86_64-fedora-clang, r-devel-linux-x86_64-fedora-gcc,
r-release-macos-arm64 and r-oldrel-macos-arm64. These come from Python
setup on the check machines, not from 'actimetrics' code:

* To check `pkg::fun` calls, R CMD check loads the namespaces of the
  installed Suggests packages, which runs their `.onLoad` hooks.
* 'agcounts' calls `reticulate::py_module_available()` in `.onLoad`, which
  starts Python. On Fedora, reticulate finds `/usr/sbin/pypy`, which does
  not support `-I`, giving "Failed to inspect Python interpreter". On macOS
  arm64, reticulate's uv backend downloads CPython and numpy to start
  Python, and that download output appears as the NOTE.

'actimetrics' only uses these packages conditionally, through
`requireNamespace(..., partial = TRUE)`, so it does not run their `.onLoad`
hooks when its own functions are called.

---

This release moves the sleep-period-time guiders and sleep/wake labelling
functions (`acti_sleep_*()`) to 'actisomni' (>= 0.6.0), now on CRAN, and
re-exports them here, so that attaching both packages no longer masks them.
The `acti_count_data` example dataset likewise moved to 'actibase'
(>= 0.10.0). Both are user-visible changes and are documented in NEWS.md.

There are no reverse dependencies on CRAN.
