#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#                Worked-example path figure
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# One panel of the two-step worked example -----
# Draws the model line or curve and, for each highlighted stem, a dashed path
#    from the diameter axis up to the model and across to the vertical axis,
#    with a label (column `popisek`) written next to the axis.
plot_model_path <- function(data_curve,
                            data_points,
                            col_y,
                            x_start,
                            title,
                            lab_y,
                            lab_x,
                            col_model,
                            col_highlight,
                            col_text) {
  vec_y_bottom <-
    min(data_curve[[col_y]])

  data_paths <-
    data_points |>
    dplyr::mutate(
      y = .data[[col_y]],
      y_bottom = vec_y_bottom,
      x_start = x_start
    )

  res <-
    ggplot2::ggplot() +
    ggplot2::geom_line(
      data = data_curve,
      mapping = ggplot2::aes(
        x = .data[["dbh_cm"]],
        y = .data[[col_y]]
      ),
      color = col_model,
      linewidth = 1.2
    ) +
    ggplot2::geom_segment(
      data = data_paths,
      mapping = ggplot2::aes(
        x = .data[["dbh_cm"]],
        xend = .data[["dbh_cm"]],
        y = .data[["y_bottom"]],
        yend = .data[["y"]]
      ),
      linetype = "dashed",
      color = col_highlight,
      linewidth = 0.8
    ) +
    ggplot2::geom_segment(
      data = data_paths,
      mapping = ggplot2::aes(
        x = .data[["dbh_cm"]],
        xend = .data[["x_start"]],
        y = .data[["y"]],
        yend = .data[["y"]]
      ),
      linetype = "dashed",
      color = col_highlight,
      linewidth = 0.8
    ) +
    ggplot2::geom_point(
      data = data_paths,
      mapping = ggplot2::aes(
        x = .data[["dbh_cm"]],
        y = .data[["y"]]
      ),
      size = 3.5,
      color = col_highlight
    ) +
    ggplot2::geom_label(
      data = data_paths,
      mapping = ggplot2::aes(
        x = .data[["x_start"]],
        y = .data[["y"]],
        label = .data[["popisek"]]
      ),
      hjust = 0,
      vjust = -0.5,
      size = 4.2,
      label.size = 0,
      fill = "white",
      color = col_text
    ) +
    ggplot2::labs(
      title = title,
      x = lab_x,
      y = lab_y
    ) +
    ggplot2::theme_bw(base_size = 14)

  return(res)
}
