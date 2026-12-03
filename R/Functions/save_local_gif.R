#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#                 Locally rendered animation
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# Save animation -----
# Joins ggplot2 frames saved as PNG files into one GIF in
#    Presentation/Materials, as in L03 and L04. `delay` is the time of one
#    frame in hundredths of a second; `loop = 0` repeats the animation.
save_local_gif <- function(frame_files,
                           filename,
                           delay = 8,
                           loop = 0) {
  path_output <-
    here::here(path_materials, filename)

  magick::image_read(path = frame_files) |>
    magick::image_animate(
      delay = delay,
      loop = loop,
      optimize = TRUE
    ) |>
    magick::image_write(
      path = path_output,
      format = "gif"
    )

  return(invisible(path_output))
}
