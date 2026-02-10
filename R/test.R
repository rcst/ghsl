library(data.table)
library(sf)
library(terra)

retry <- function(fun, ...) {
  expr <- substitute(fun)
  retry_expr(expr, ...)
}

#' Retry sub-function - recursively run \code{expr} until success or final failure
#' @param expr Character vector containing the code chunk, one line per element.
#' @param max.attempts Maximum number of times \code{expr} will be evaluated.
#' @param sleep.seconds Number of seconds to wait after each attempt.
#' @return Either returns the result of evaluating \code{expr} or an error condition object.
#' @noRd
retry_expr <- function(expr, max.attempts = 3, sleep.seconds = 0.5) {
  tryCatch(
    eval(expr),
    error = function(cnd) {
      if (max.attempts > 0) {
        Sys.sleep(sleep.seconds)
        retry_expr(expr, max.attempts - 1, sleep.seconds)
      } else {
        cnd
      }
    }
  )
}

st_sanitize_wgs84_bbox <- function(x, clamp_longitude = TRUE) {
  stopifnot(!is.null(names), any(!is.na(names(x))))

  # to avoid wrapping
  if (clamp_longitude) {
    x["xmin"] <- pmin(180, pmax(-180, x["xmin"]))
    x["xmax"] <- pmin(180, pmax(-180, x["xmax"]))
  } else {
    # normalize longitude
    x["xmin"] <- (x["xmin"] + 180.0) %% 360.0 - 180
    x["xmax"] <- (x["xmax"] + 180.0) %% 360.0 - 180
  }

  # clamp latitude
  x["ymin"] <- pmin(90, pmax(-90, x["ymin"]))
  x["ymax"] <- pmin(90, pmax(-90, x["ymax"]))

  x
}


ghsl_url <- function(dataset = "pop", epoch = 2025, projection = 4326, res = "3ss") {
  base_url <- "https://human-settlement.emergency.copernicus.eu/download.php?dg=global_mt"

  paste0(base_url,
    "&ds=", dataset,
    "&epoch=", epoch,
    "&projection=", projection,
    "&resolution=", res)
}

ghsl_pop_grid <- function(...) {
  bbox <- ghsl_url(dataset = "pop", ...) |>
    rvest::read_html_live() |>
    html_element(css = "#dataMap") |>
    html_elements(css = "a:has(div)") |> 
    html_elements(g, css = "div") |>
    html_attr(name = "aria-label")

  # m <- bbox  |> gregexpr(pattern = "\\|-?\\d+(?: \\d{3})*", text = _, perl = TRUE)
  m <- bbox |> gregexpr(pattern = "\\|-?\\d+\\.\\d+", text = _, perl = TRUE)
  m <- regmatches(x = bbox, m = m) |>
    lapply(FUN = function(x) {
      gsub(pattern = "\\||\\s", replacement = "", x = x)
    })


  df <- lapply(
    X = m,
    FUN = function(x) {
      x <- as.numeric(x)
      names(x) <- c("xmin", "ymin", "xmax", "ymax")
      x <- st_sanitize_wgs84_bbox(x)
      st_as_sf(st_as_sfc(st_bbox(x)), crs = 4326)
    }
  ) |>
    Reduce(f = rbind, x = _)

  st_geometry(df) <- "geom"
  df$url <- html_attr(g, name = "href")
}

ghsl_pop <- function(crop, ...) {
  stopifnot()
  df <- ghsl_pop()
}

# needs to be valid
# st_bbox(df)
# st_is_valid(df)
# st_make_valid(df)

# st_write(df, dsn = "bboxes.geojson", append = FALSE, delete_dsn = TRUE)

# download appropriate map tiles based on input geometries
# db <- DBI::dbConnect(drv = odbc::odbc(), "mot")
# query_geoms <- st_read(dsn = db, query = "SELECT stop_id, name, geom FROM stops") |> st_transform(crs = 4326)

# weirdly different results
# dfj <- st_join(x = query_geoms, y = head(df, nrow(df))) # dfj <- st_join(x = query_geoms, y = df)
# st_area(df)
# nrow(dfj)
# nrow(query_geoms)
# unique(dfj$url)

# filtered_tiles <- st_filter(x = df, y = query_geoms, .predicate = st_covers)

# plot(dfj)

# download and unzip
# paths <- gsub(
#   pattern = ".*(GHS_POP.*)\\.zip$",
#   replacement = "\\1",
#   x = unique(dfj$url)
# )
# 
# names(paths) <- unique(dfj$url)
# 
# for (i in names(paths)) {
#   fd <- paste0(tempdir(), "/", paths[i], ".zip")
# 
#   download.file(url = i, destfile = fd)
# 
#   unzip(
#     zipfile = fd,
#     files = paste0(paths[i], ".tif"),
#     exdir = tempdir()
#   )
# }
# 
# rasters <- lapply(X = paste0(tempdir(), "/", paths, ".tif"), rast) |>
#   sprc() |>
#   mosaic()
# 
# # crop
# cr <- st_bbox(query_geoms) |>
#   ext() |>
#   crop(x = rasters, y = _)
# 
# plot(cr)
