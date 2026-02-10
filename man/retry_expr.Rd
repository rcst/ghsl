\name{retry_expr}
\alias{retry_expr}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
A Capitalized Title (ideally limited to 65 characters)
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
retry_expr(expr, max.attempts = 3, sleep.seconds = 0.5)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{expr}{
%%     ~~Describe \code{expr} here~~
}
  \item{max.attempts}{
%%     ~~Describe \code{max.attempts} here~~
}
  \item{sleep.seconds}{
%%     ~~Describe \code{sleep.seconds} here~~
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
function (expr, max.attempts = 3, sleep.seconds = 0.5) 
{
    tryCatch(eval(expr), error = function(cnd) {
        if (max.attempts > 0) {
            Sys.sleep(sleep.seconds)
            retry_expr(expr, max.attempts - 1, sleep.seconds)
        }
        else {
            cnd
        }
    })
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
