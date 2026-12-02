#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#           Czech number formatting for equations
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# Format a number with a decimal comma inside LaTeX math -----
# In math mode both MathJax (HTML) and Typst (PDF) treat a comma as
#    punctuation followed by a space, so the whole number, including a
#    typographic minus sign (U+2212), goes into \text{}.
format_cz_math <- function(x,
                           digits = 2) {
  vec_digits <-
    format_cz(
      x = abs(x),
      digits = digits
    )

  vec_sign <-
    ifelse(
      test = x < 0,
      yes = "\u2212",
      no = ""
    )

  res_formatted <-
    paste0(
      "\\text{",
      vec_sign,
      vec_digits,
      "}"
    )

  return(res_formatted)
}
