#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#            Simulated yes/no draws for three stems
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# One frame of the coin animation -----
# Shows the first `n_shown` simulated yes/no draws for each teaching stem as
#    light hollow points in the rows 0 and 1, the running share of ones as a
#    filled diamond and the model probability as a short coloured bar.
#    `data_draws` needs `poradi`, `hod`, `vysledek`, `x_jit` and `y_jit`;
#    `data_model` needs `poradi`, `popis`, `pst` and `barva`. All Czech
#    labels come from the caller.
plot_coin_draws <- function(data_draws,
                            data_model,
                            n_shown,
                            title,
                            subtitle,
                            prefix_model,
                            prefix_share,
                            lab_y,
                            labels_y,
                            col_simulation,
                            col_text,
                            theme_plot,
                            text_size = 5.2) {
  data_shown <-
    data_draws |>
    dplyr::filter(.data$hod <= n_shown)

  data_share <-
    data_shown |>
    dplyr::group_by(.data$poradi) |>
    dplyr::summarise(
      podil = mean(.data$vysledek),
      .groups = "drop"
    ) |>
    dplyr::left_join(
      data_model,
      by = dplyr::join_by(poradi)
    ) |>
    dplyr::mutate(
      popisek = paste0(
        prefix_model,
        format_procenta(x = .data$pst, digits = 0),
        "\n",
        prefix_share,
        format_procenta(x = .data$podil, digits = 0)
      )
    )

  res <-
    ggplot2::ggplot() +
    ggplot2::geom_point(
      data = data_shown,
      mapping = ggplot2::aes(
        x = .data$poradi - 0.14 + .data$x_jit,
        y = .data$vysledek + .data$y_jit
      ),
      shape = 21,
      fill = NA,
      colour = col_simulation,
      alpha = 0.6,
      size = 1.8,
      stroke = 0.8
    ) +
    ggplot2::geom_segment(
      data = data_model,
      mapping = ggplot2::aes(
        x = .data$poradi + 0.2,
        xend = .data$poradi + 0.44,
        y = .data$pst,
        yend = .data$pst,
        colour = .data$barva
      ),
      linewidth = 2
    ) +
    ggplot2::geom_point(
      data = data_share,
      mapping = ggplot2::aes(
        x = .data$poradi + 0.32,
        y = .data$podil
      ),
      shape = 23,
      fill = col_simulation,
      colour = "white",
      size = 4.4,
      stroke = 0.8
    ) +
    ggplot2::geom_text(
      data = data_share,
      mapping = ggplot2::aes(
        x = .data$poradi,
        y = 1.42,
        label = .data$popisek
      ),
      lineheight = 0.95,
      size = text_size,
      colour = col_text
    ) +
    ggplot2::scale_colour_identity() +
    ggplot2::scale_x_continuous(
      breaks = data_model$poradi,
      labels = data_model$popis
    ) +
    ggplot2::scale_y_continuous(
      breaks = c(0, 1),
      labels = labels_y
    ) +
    ggplot2::coord_cartesian(
      xlim = c(0.55, 3.6),
      ylim = c(-0.15, 1.6)
    ) +
    ggplot2::labs(
      title = title,
      subtitle = subtitle,
      x = NULL,
      y = lab_y
    ) +
    theme_plot +
    ggplot2::theme(
      panel.grid.major.x = ggplot2::element_blank(),
      panel.grid.minor = ggplot2::element_blank()
    )

  return(res)
}
