#' Reshape World Bank-style mortality data
#'
#' @param file_path this is the file path
#' @param value_name
#'
#' @returns A tibble with columns for any identifier variables (e.g., iso, country),
#' @export
#'
#' @examples
reshape_wb <- function(file_path, value_name) {
  read.csv(file_path) %>%
    pivot_longer(
      cols = starts_with("X"),
      names_to = "year",
      names_prefix = "X",
      names_transform = list(year = as.numeric),
      values_to = value_name
    )
}
