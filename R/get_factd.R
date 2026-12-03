#' Get the facts
#'
#' This function will provide some random facts in one of several different
#'   categories of fact(d)s: artists with the most entries ever; artist who
#'   has the most entries in regular countdowns ever; Artist who has the most
#'   entries in the top 10 ever, Artist who has the most entries in the top 10
#'   regular countdowns ever, artist who has appeared in the most number of
#'   countdowns, artist who has appeared in the most number of reg countdowns.
#'
#' @param factd is the type of fact to extract, defaults to sample(1:6)
#'
#' @export
#' @examples
#' get_factd()
#' get_factd()
#' get_factd()
get_factd <- function(factd = sample(1:6, 1)) {
  valid_fact_id <- factd %in% c(1:6)
  if (!valid_fact_id) {
    cli::cli_abort("{.arg factd} must be between 1 and 6, not {.val {factd}}.")
  }

  # Who has the most entries ever
  if (factd == 1) {
    most_entries <- tracks |>
      dplyr::group_by(artist) |>
      dplyr::count() |>
      dplyr::ungroup() |>
      dplyr::filter(n == max(n))

    cli::cli_text(
      "{.strong {most_entries$artist}} {?has/have} the most entries ever in
      any countdown. They have appeared {.strong {unique(most_entries$n)}}
      times!"
    )
  }

  # Who has the most entries in regular countdowns ever
  if (factd == 2) {
    most_entries_reg <- tracks |>
      dplyr::filter(alltime == FALSE) |>
      dplyr::group_by(artist) |>
      dplyr::count() |>
      dplyr::ungroup() |>
      dplyr::filter(n == max(n))

    cli::cli_text(
      "{.strong {most_entries_reg$artist}} {?has/have} the most entries ever
      in the hottest 100 yearly countdown. They have appeared
      {.strong {unique(most_entries_reg$n)}} times!"
    )
  }

  # Who has the most entries in the top 10 ever
  if (factd == 3) {
    most_entries_top10 <- tracks |>
      dplyr::filter(position <= 10) |>
      dplyr::group_by(artist) |>
      dplyr::count() |>
      dplyr::ungroup() |>
      dplyr::filter(n == max(n))

    cli::cli_text(
      "{.strong {most_entries_top10$artist}} {?has/have} the most top 10
      entries. They have appeared {.strong {unique(most_entries_top10$n)}}
      times across all countdowns!"
    )
  }

  # Who has the most entries in the top 10 regular countdowns ever
  if (factd == 4) {
    most_entries_top10_reg <- tracks |>
      dplyr::filter(position <= 10 & alltime == FALSE) |>
      dplyr::group_by(artist) |>
      dplyr::count() |>
      dplyr::ungroup() |>
      dplyr::filter(n == max(n))

    cli::cli_text(
      "{.strong {most_entries_top10_reg$artist}} {?has/have} the most top 10
      entries in the yearly countdowns. They have appeared
      {.strong {unique(most_entries_top10_reg$n)}} times!"
    )
  }

  # Who has appeared in the most number of countdowns
  if (factd == 5) {
    num_countdowns <- tracks |>
      dplyr::group_by(artist, pollyear, alltime) |>
      dplyr::count() |>
      dplyr::ungroup() |>
      dplyr::filter(n == max(n))

    cli::cli_text(
      "{.strong {num_countdowns$artist}} {?has/have} appeared in largest
      number of past countdowns. They have made appearances in
      {.strong {unique(num_countdowns$n)}} different countdowns!"
    )
  }

  # Who has appeared in the most number of reg countdowns
  if (factd == 6) {
    num_countdowns_reg <- tracks |>
      dplyr::filter(alltime == FALSE) |>
      dplyr::group_by(artist, pollyear) |>
      dplyr::count() |>
      dplyr::ungroup() |>
      dplyr::filter(n == max(n))

    cli::cli_text(
      "{.strong {num_countdowns_reg$artist}} {?has/have} appeared in
      {.strong {unique(num_countdowns_reg$n)}} yearly countdowns. That's
      higher than any other artist."
    )
  }

  invisible(NULL)
}
