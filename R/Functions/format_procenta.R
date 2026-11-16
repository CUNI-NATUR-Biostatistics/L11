# CUNI-NATUR-Biostatistics L11 — Czech percentage formatting, 2026.
# Format a share (0-1) as a Czech percentage -----
# A non-breaking space separates the number from the percent sign.
format_procenta <- function(x, digits = 1) {
  res_formatted <-
    stringr::str_c(
      format_cz(x = 100 * x, digits = digits),
      " %"
    )

  return(res_formatted)
}
