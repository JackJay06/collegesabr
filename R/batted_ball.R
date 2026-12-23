#' Hard-hit percentage
#'
#' Percentage of tracked balls in play hit 95 mph or harder.
#'
#' @param data TrackMan data with `PitchCall` and `ExitSpeed` columns.
#' @return A percentage from 0 to 100.
#' @export
#' @examples
hard_hit_rate <- function(data) {
  in_play = data[data$PitchCall %in% "InPlay",]
  100 * mean(in_play$ExitSpeed >= 95, na.rm = TRUE)
}
