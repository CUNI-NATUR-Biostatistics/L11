#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#              Czech number for running text
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# Format a number with a decimal comma and a typographic minus sign -----
# Used for inline values in prose, where a hyphen-minus would look wrong.
format_cz_text <- function(x,
                           digits = 2) {
  res_formatted <-
    stringr::str_replace(
      string = format_cz(x = x, digits = digits),
      pattern = "^-",
      replacement = "\u2212"
    )

  return(res_formatted)
}
