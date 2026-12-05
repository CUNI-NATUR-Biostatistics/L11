#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#          AI disclosure for optional illustrations
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# Disclosure text -----
# Returns the visible AI disclosure only when the planned illustration
#    exists, so an empty slot carries no stray caption. Adapted from L10.
ai_disclosure <- function(data_source) {
  if (
    file.exists(here::here(path_materials, data_source))
  ) {
    return("Ilustrace vytvo\u0159en\u00e1 pomoc\u00ed AI.")
  }

  return("")
}
