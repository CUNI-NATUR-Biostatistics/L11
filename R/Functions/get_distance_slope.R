# CUNI-NATUR-Biostatistics L11 — conditional distance slope, 2026.
# Distance slope of the Poisson interaction model at one stem diameter -----
# Refits the model with the diameter centred at `dbh_reference`, so that the
#   coefficient of log distance is the slope for a stem of that diameter, and
#   returns the slope, the multiplier per doubling of distance and its
#   95% profile confidence interval.
get_distance_slope <- function(data_source, dbh_reference) {
  mod_centred <-
    stats::glm(
      formula = pocet_ochmetu ~ I(dbh_cm - dbh_reference) *
        log(vzdalenost_napadeny_m),
      family = stats::poisson,
      data = data_source
    )

  slope <-
    purrr::chuck(stats::coef(mod_centred), "log(vzdalenost_napadeny_m)")

  interval <-
    suppressMessages(
      stats::confint(mod_centred)
    )["log(vzdalenost_napadeny_m)", ]

  res <-
    tibble::tibble(
      dbh_cm = dbh_reference,
      sklon = slope,
      nasobek = 2^slope,
      nasobek_dolni = 2^interval[[1]],
      nasobek_horni = 2^interval[[2]]
    )

  return(res)
}
