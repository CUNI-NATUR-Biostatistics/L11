#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#                Conditional distance slope
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# Distance slope of the Poisson interaction model at one stem diameter -----
# Refits the model with the diameter centred at `dbh_reference`, so that the
#    coefficient of log distance is the slope for a stem of that diameter, and
#    returns the slope, the multiplier per doubling of distance and its
#    95% profile confidence interval.
get_distance_slope <- function(data_source,
                               dbh_reference) {
  mod_centred <-
    glm(
      formula = pocet_ochmetu ~ I(dbh_cm - dbh_reference) *
        log(vzdalenost_napadeny_m),
      family = poisson,
      data = data_source
    )

  vec_slope <-
    purrr::chuck(
      coef(object = mod_centred),
      "log(vzdalenost_napadeny_m)"
    )

  vec_interval <-
    suppressMessages(
      confint(object = mod_centred)
    )["log(vzdalenost_napadeny_m)", ]

  res <-
    tibble::tibble(
      dbh_cm = dbh_reference,
      sklon = vec_slope,
      nasobek = 2^vec_slope,
      nasobek_dolni = 2^vec_interval[[1]],
      nasobek_horni = 2^vec_interval[[2]]
    )

  return(res)
}
