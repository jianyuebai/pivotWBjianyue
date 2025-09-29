#' Tidy WB-style wide year columns (X2000, X2001, ...)
#'
#' Converts World Bank–style wide tables (with years as columns named XYYYY)
#' into a tidy long format with explicit `year` and indicator value.
#'
#' @param df A data.frame with columns named like X2000, X2001, …
#' @param value_name Name for the output value column. Default "maternal_mortality".
#' @return A tibble/data.frame with original id columns + numeric `year` and `value_name`.
#' @examples
#' data(maternal_mortality)
#' head(preprocess_wb(maternal_mortality))
#' @export
preprocess_wb <- function(df, value_name = "maternal_mortality") {
  stopifnot(is.data.frame(df))
  year_cols <- grep("^X\\d{4}$", names(df), value = TRUE)
  if (!length(year_cols)) stop("No columns match ^X\\d{4}$ (e.g., X2000).")

  out <- tidyr::pivot_longer(
    df,
    cols      = dplyr::all_of(year_cols),
    names_to  = "year",
    values_to = value_name
  )
  dplyr::mutate(out, year = as.numeric(sub("^X", "", year)))
}

#' Maternal mortality example data
#'
#' A World Bank–style dataset in wide format with year columns named XYYYY.
#' This dataset can be used to demonstrate \code{preprocess_wb()}.
#'
#' @format A data.frame with identifier columns (e.g., country) and
#'   yearly maternal mortality columns (e.g., X2000–X2019).
#' @source World Bank (add citation/URL you used)
#' @examples
#' data(maternal_mortality)
#' head(maternal_mortality)
"maternal_mortality"

