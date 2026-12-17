# Epoch length in seconds, from `epoch_seconds` or inferred from `time`.
# Used by acti_calculate_sleep_diary_metrics().  The sleep guiders that also
# used it now live in the actisomni package.
.acti_sleep_epoch_seconds <- function(time = NULL, epoch_seconds = NULL) {
  if (!is.null(epoch_seconds)) {
    assertthat::assert_that(
      assertthat::is.number(epoch_seconds), epoch_seconds > 0,
      msg = "`epoch_seconds` must be one positive number."
    )
    return(as.numeric(epoch_seconds))
  }
  assertthat::assert_that(
    !is.null(time), length(time) >= 2L,
    msg = "Supply `epoch_seconds`, or at least two regularly spaced timestamps."
  )
  time_difference <- diff(time)
  if (inherits(time_difference, "difftime")) {
    time_difference <- as.numeric(time_difference, units = "secs")
  }
  epoch_seconds <- stats::median(as.numeric(time_difference), na.rm = TRUE)
  assertthat::assert_that(
    assertthat::is.number(epoch_seconds), epoch_seconds > 0,
    msg = "Could not infer a positive epoch length from `time`."
  )
  epoch_seconds
}
