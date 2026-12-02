#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#                    Equal-steps figure
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# One panel of the staircase figure -----
# Draws the model line or curve with points at `vec_x`; equal steps of the
#    predictor are horizontal dashes and the resulting change of the model is
#    a labelled vertical arrow.
plot_model_steps <- function(data_curve,
                             col_y,
                             vec_x,
                             vec_y,
                             vec_labels,
                             title,
                             lab_y,
                             lab_x,
                             col_model,
                             col_highlight,
                             col_text) {
  data_points <-
    tibble::tibble(
      dbh_cm = vec_x,
      y = vec_y
    )

  data_steps <-
    tibble::tibble(
      x_from = head(x = vec_x, n = -1),
      x_to = tail(x = vec_x, n = -1),
      y_from = head(x = vec_y, n = -1),
      y_to = tail(x = vec_y, n = -1),
      popisek = vec_labels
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
      data = data_steps,
      mapping = ggplot2::aes(
        x = .data[["x_from"]],
        xend = .data[["x_to"]],
        y = .data[["y_from"]],
        yend = .data[["y_from"]]
      ),
      linetype = "dashed",
      color = col_text,
      linewidth = 0.6
    ) +
    ggplot2::geom_segment(
      data = data_steps,
      mapping = ggplot2::aes(
        x = .data[["x_to"]],
        xend = .data[["x_to"]],
        y = .data[["y_from"]],
        yend = .data[["y_to"]]
      ),
      arrow = ggplot2::arrow(
        length = ggplot2::unit(0.2, "cm")
      ),
      color = col_highlight,
      linewidth = 1.2
    ) +
    ggplot2::geom_point(
      data = data_points,
      mapping = ggplot2::aes(
        x = .data[["dbh_cm"]],
        y = .data[["y"]]
      ),
      size = 3.5,
      color = col_highlight
    ) +
    ggplot2::geom_label(
      data = data_steps,
      mapping = ggplot2::aes(
        x = .data[["x_to"]] + 0.8,
        y = (.data[["y_from"]] + .data[["y_to"]]) / 2,
        label = .data[["popisek"]]
      ),
      hjust = 0,
      size = 4.2,
      label.size = 0,
      fill = "white",
      color = col_text
    ) +
    ggplot2::scale_x_continuous(
      expand = ggplot2::expansion(mult = c(0.02, 0.2))
    ) +
    ggplot2::labs(
      title = title,
      x = lab_x,
      y = lab_y
    ) +
    ggplot2::theme_bw(base_size = 14)

  return(res)
}
