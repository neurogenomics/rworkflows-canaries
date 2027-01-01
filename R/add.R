#' Add Two Numeric Vectors
#'
#' Deterministic pure-R helper exercised by the CRAN canary fixture.
#'
#' @param x Numeric vector.
#' @param y Numeric vector.
#' @return Element-wise numeric sum of `x` and `y`.
#' @export
#' @examples
#' add_nums(1, 2)
add_nums <- function(x, y) {
  stopifnot(is.numeric(x), is.numeric(y))
  x + y
}
