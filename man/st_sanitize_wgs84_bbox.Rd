\name{st_sanitize_wgs84_bbox}
\alias{st_sanitize_wgs84_bbox}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
A Capitalized Title (ideally limited to 65 characters)
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
st_sanitize_wgs84_bbox(x, clamp_longitude = TRUE)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
  \item{clamp_longitude}{
%%     ~~Describe \code{clamp_longitude} here~~
}
}
\details{
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
%%  \item{comp1 }{Description of 'comp1'}
%%  \item{comp2 }{Description of 'comp2'}
%% ...
}
\references{
%% ~put references to the literature/web site here ~
}
\author{
%%  ~~who you are~~
}
\note{
%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
##---- Should be DIRECTLY executable !! ----
##-- ==>  Define data, use random,
##--	or standard data sets, see data().

## The function is currently defined as
function (x, clamp_longitude = TRUE) 
{
    stopifnot(!is.null(names), any(!is.na(names(x))))
    if (clamp_longitude) {
        x["xmin"] <- pmin(180, pmax(-180, x["xmin"]))
        x["xmax"] <- pmin(180, pmax(-180, x["xmax"]))
    }
    else {
        x["xmin"] <- (x["xmin"] + 180)\%\%360 - 180
        x["xmax"] <- (x["xmax"] + 180)\%\%360 - 180
    }
    x["ymin"] <- pmin(90, pmax(-90, x["ymin"]))
    x["ymax"] <- pmin(90, pmax(-90, x["ymax"]))
    x
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory (show via RShowDoc("KEYWORDS")):
% \keyword{ ~kwd1 }
% \keyword{ ~kwd2 }
% Use only one keyword per line.
% For non-standard keywords, use \concept instead of \keyword:
% \concept{ ~cpt1 }
% \concept{ ~cpt2 }
% Use only one concept per line.
