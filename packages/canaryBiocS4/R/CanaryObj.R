#' Minimal Bioconductor S4 Canary Class
#'
#' @slot values Numeric vector stored in the fixture object.
#' @slot meta A \link[S4Vectors]{SimpleList} of metadata.
#' @exportClass CanaryObj
setClass(
  "CanaryObj",
  slots = c(values = "numeric", meta = "SimpleList"),
  prototype = list(values = numeric(), meta = S4Vectors::SimpleList())
)

setValidity("CanaryObj", function(object) {
  if (anyNA(object@values)) {
    return("`values` must not contain NA.")
  }
  TRUE
})

#' Construct a CanaryObj
#'
#' @param values Numeric vector with no missing values.
#' @param meta Optional \link[S4Vectors]{SimpleList}.
#' @return A \linkS4class{CanaryObj} instance.
#' @export
#' @examples
#' obj <- CanaryObj(c(1, 2, 3))
#' BiocGenerics::score(obj)
CanaryObj <- function(values = numeric(), meta = S4Vectors::SimpleList()) {
  methods::new("CanaryObj", values = as.numeric(values), meta = meta)
}

#' @describeIn CanaryObj Return the mean numeric value as a score.
#' @param x A \linkS4class{CanaryObj}.
#' @param ... Unused.
#' @export
setMethod("score", "CanaryObj", function(x, ...) {
  if (length(x@values) == 0L) return(NA_real_)
  mean(x@values)
})
