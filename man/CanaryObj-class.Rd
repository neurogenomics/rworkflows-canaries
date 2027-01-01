\name{CanaryObj-class}
\docType{class}
\alias{CanaryObj-class}
\alias{CanaryObj}
\alias{score,CanaryObj-method}
\title{Minimal Bioconductor S4 Canary Class}
\usage{
CanaryObj(values = numeric(), meta = S4Vectors::SimpleList())

\S4method{score}{CanaryObj}(x, ...)
}
\arguments{
\item{values}{Numeric vector with no missing values.}

\item{meta}{Optional \link[S4Vectors]{SimpleList}.}

\item{x}{A \linkS4class{CanaryObj}.}

\item{...}{Unused.}
}
\value{
\code{CanaryObj()} returns a \code{CanaryObj} instance; \code{score()} returns
the mean numeric value as a length-1 numeric scalar.
}
\description{
Minimal S4 fixture exercising Bioconductor generics and validity checks.
}
\examples{
obj <- CanaryObj(c(1, 2, 3))
BiocGenerics::score(obj)
}
