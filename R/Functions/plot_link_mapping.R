#----------------------------------------------------------#
#
#
#                 CUNI-NATUR-Biostatistics L11
#
#             Two-scale figure with moving stems
#
#
#                          O. Mottl
#                            2026
#
#----------------------------------------------------------#

# One frame of the two-scale figure of the logistic model -----
# Draws the linear predictor as a straight line (left panel) and the same
#    model on the probability scale as an S-curve (right panel) in one
#    coordinate system, so that grey connectors can join the panels. Each
#    stem in `data_stems` starts on the line and moves along its connector
#    to the S-curve; `progress` runs from 0 (start) to 1 (arrived).
#    `data_curve` and `data_stems` need the columns `dbh_cm`,
#    `linearni_prediktor` and `pravdepodobnost`; optional `data_shares`
#    (`dbh_stred`, `podil_napadenych`) adds observed class shares to the
#    right panel. With `show_right = FALSE` only the left panel is drawn.
plot_link_mapping <- function(data_curve,
                              data_stems,
                              progress = 1,
                              lp_limits,
                              titles,
                              lab_y,
                              lab_x,
                              col_model,
                              col_connector,
                              col_focus,
                              col_text,
                              col_panel,
                              col_background,
                              show_right = TRUE,
                              data_shares = NULL,
                              x_gap = 24,
                              text_size = 5.6) {
  vec_x_range <-
    range(data_curve[["dbh_cm"]])

  x_offset <-
    diff(vec_x_range) + x_gap

  pad_x <- 1.5

  lp_span <-
    diff(lp_limits)

  # Positions of both panels in the shared coordinate system
  data_panels <-
    tibble::tibble(
      xmin = c(vec_x_range[1], vec_x_range[1] + x_offset) - pad_x,
      xmax = c(vec_x_range[2], vec_x_range[2] + x_offset) + pad_x,
      ymin = -0.03,
      ymax = 1.03,
      title = titles,
      lab_y = lab_y
    )

  if (
    !show_right
  ) {
    data_panels <-
      dplyr::slice(data_panels, 1)
  }

  data_left <-
    tibble::tibble(
      x = data_curve[["dbh_cm"]],
      y = (data_curve[["linearni_prediktor"]] - lp_limits[1]) / lp_span
    )

  data_right <-
    tibble::tibble(
      x = data_curve[["dbh_cm"]] + x_offset,
      y = data_curve[["pravdepodobnost"]]
    )

  data_move <-
    tibble::tibble(
      x_start = data_stems[["dbh_cm"]],
      y_start = (data_stems[["linearni_prediktor"]] - lp_limits[1]) /
        lp_span,
      x_end = data_stems[["dbh_cm"]] + x_offset,
      y_end = data_stems[["pravdepodobnost"]]
    ) |>
    dplyr::mutate(
      x_now = .data$x_start + progress * (.data$x_end - .data$x_start),
      y_now = .data$y_start + progress * (.data$y_end - .data$y_start)
    )

  # Axis ticks drawn by hand, because both panels share one y range
  vec_lp_ticks <-
    pretty(lp_limits)

  vec_lp_ticks <-
    vec_lp_ticks[vec_lp_ticks >= lp_limits[1] & vec_lp_ticks <= lp_limits[2]]

  vec_p_ticks <-
    seq(from = 0, to = 1, by = 0.25)

  vec_x_ticks <-
    pretty(vec_x_range)

  vec_x_ticks <-
    vec_x_ticks[vec_x_ticks >= vec_x_range[1] & vec_x_ticks <= vec_x_range[2]]

  data_ticks_y <-
    dplyr::bind_rows(
      tibble::tibble(
        panel = 1,
        y = (vec_lp_ticks - lp_limits[1]) / lp_span,
        label = format_cz_text(x = vec_lp_ticks, digits = 0)
      ),
      tibble::tibble(
        panel = 2,
        y = vec_p_ticks,
        label = format_cz(x = vec_p_ticks, digits = 2)
      )
    ) |>
    dplyr::filter(.data$panel <= nrow(data_panels)) |>
    dplyr::mutate(
      xmin = data_panels$xmin[.data$panel],
      xmax = data_panels$xmax[.data$panel]
    )

  data_ticks_x <-
    tidyr::crossing(
      panel = seq_len(nrow(data_panels)),
      tick = vec_x_ticks
    ) |>
    dplyr::mutate(
      x = .data$tick + (.data$panel - 1) * x_offset,
      label = format_cz(x = .data$tick, digits = 0)
    )

  # Linear predictor of zero: the dashed reference line of the left panel
  y_lp_zero <-
    (0 - lp_limits[1]) / lp_span

  res <-
    ggplot2::ggplot() +
    ggplot2::geom_rect(
      data = data_panels,
      mapping = ggplot2::aes(
        xmin = .data$xmin,
        xmax = .data$xmax,
        ymin = .data$ymin,
        ymax = .data$ymax
      ),
      fill = col_panel,
      colour = NA
    ) +
    ggplot2::geom_segment(
      data = data_ticks_y,
      mapping = ggplot2::aes(
        x = .data$xmin,
        xend = .data$xmax,
        y = .data$y,
        yend = .data$y
      ),
      colour = "white",
      linewidth = 0.6
    ) +
    ggplot2::geom_text(
      data = data_ticks_y,
      mapping = ggplot2::aes(
        x = .data$xmin - 0.8,
        y = .data$y,
        label = .data$label
      ),
      hjust = 1,
      size = text_size * 0.85,
      colour = col_text
    ) +
    ggplot2::geom_text(
      data = data_ticks_x,
      mapping = ggplot2::aes(
        x = .data$x,
        y = -0.09,
        label = .data$label
      ),
      size = text_size * 0.85,
      colour = col_text
    ) +
    ggplot2::geom_text(
      data = data_panels,
      mapping = ggplot2::aes(
        x = (.data$xmin + .data$xmax) / 2,
        y = -0.2,
        label = lab_x
      ),
      size = text_size,
      colour = col_text
    ) +
    ggplot2::geom_text(
      data = data_panels,
      mapping = ggplot2::aes(
        x = .data$xmin - 9.6,
        y = 0.5,
        label = .data$lab_y
      ),
      angle = 90,
      size = text_size,
      colour = col_text
    ) +
    ggplot2::geom_text(
      data = data_panels,
      mapping = ggplot2::aes(
        x = (.data$xmin + .data$xmax) / 2,
        y = 1.12,
        label = .data$title
      ),
      fontface = "bold",
      size = text_size * 1.1,
      colour = col_model
    ) +
    ggplot2::annotate(
      geom = "segment",
      x = data_panels$xmin[1],
      xend = data_panels$xmax[1],
      y = y_lp_zero,
      yend = y_lp_zero,
      linetype = "dashed",
      colour = col_text,
      linewidth = 0.5
    ) +
    ggplot2::geom_line(
      data = data_left,
      mapping = ggplot2::aes(x = .data$x, y = .data$y),
      colour = col_model,
      linewidth = 1.4
    )

  if (
    show_right
  ) {
    res <-
      res +
      ggplot2::geom_line(
        data = data_right,
        mapping = ggplot2::aes(x = .data$x, y = .data$y),
        colour = col_model,
        linewidth = 1.4
      )
  }

  if (
    show_right && progress > 0
  ) {
    res <-
      res +
      ggplot2::geom_segment(
        data = data_move,
        mapping = ggplot2::aes(
          x = .data$x_start,
          xend = .data$x_now,
          y = .data$y_start,
          yend = .data$y_now
        ),
        colour = col_connector,
        alpha = 0.7,
        linewidth = 0.6
      )
  }

  res <-
    res +
    ggplot2::geom_point(
      data = data_move,
      mapping = ggplot2::aes(x = .data$x_start, y = .data$y_start),
      shape = 21,
      fill = col_model,
      colour = "white",
      size = 3.4,
      stroke = 0.8
    )

  if (
    show_right && progress > 0
  ) {
    res <-
      res +
      ggplot2::geom_point(
        data = data_move,
        mapping = ggplot2::aes(x = .data$x_now, y = .data$y_now),
        shape = 21,
        fill = col_model,
        colour = "white",
        size = 3.4,
        stroke = 0.8
      )
  }

  if (
    show_right && !is.null(data_shares)
  ) {
    res <-
      res +
      ggplot2::geom_point(
        data = data_shares,
        mapping = ggplot2::aes(
          x = .data$dbh_stred + x_offset,
          y = .data$podil_napadenych
        ),
        colour = col_focus,
        size = 4.2
      )
  }

  vec_xlim <-
    c(
      data_panels$xmin[1] - 11.5,
      max(data_panels$xmax) + 1
    )

  res <-
    res +
    ggplot2::coord_cartesian(
      xlim = vec_xlim,
      ylim = c(-0.25, 1.2),
      expand = FALSE,
      clip = "off"
    ) +
    ggplot2::theme_void() +
    ggplot2::theme(
      plot.background = ggplot2::element_rect(
        fill = col_background,
        colour = NA
      ),
      plot.margin = ggplot2::margin(4, 6, 4, 6)
    )

  return(res)
}
