\name{ghsl_pop_grid}
\alias{ghsl_pop_grid}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{
A Capitalized Title (ideally limited to 65 characters)
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
ghsl_pop_grid(...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{\dots}{
%%     ~~Describe \code{\dots} here~~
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
function (...) 
{
    bbox <- html_attr(html_elements(html_elements(html_element(rvest::read_html_live(ghsl_url(dataset = "pop", 
        ...)), css = "#dataMap"), css = "a:has(div)"), g, css = "div"), 
        name = "aria-label")
    m <- gregexpr(pattern = "\\|-?\\d+\\.\\d+", text = bbox, 
        perl = TRUE)
    m <- lapply(regmatches(x = bbox, m = m), FUN = function(x) {
        gsub(pattern = "\\||\\s", replacement = "", x = x)
    })
    df <- Reduce(f = rbind, x = lapply(X = m, FUN = function(x) {
        x <- as.numeric(x)
        names(x) <- c("xmin", "ymin", "xmax", "ymax")
        x <- st_sanitize_wgs84_bbox(x)
        st_as_sf(st_as_sfc(st_bbox(x)), crs = 4326)
    }))
    st_geometry(df) <- "geom"
    df$url <- html_attr(g, name = "href")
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
