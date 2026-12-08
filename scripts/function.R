###The purpose of this script is to write a function that creates a figure 
###showing discharge and turbidity faceted plots if data is currently in wide format
###Created by Gabby Tapat###
###Created on 2026-12-07###

hydrograph_turb <- function(data, x, y1, y2) {
  
  # turn to long format -> one row per timestamp per parameter
  plot_data <- data |>
    select({{x}}, discharge_cfs = {{y1}}, turbidity_FNU = {{y2}}) |>
    pivot_longer(
      cols = c(discharge_cfs, turbidity_FNU),
      names_to = "parameter",
      values_to = "value"
    ) |>
    mutate(variable = factor(parameter, levels = c("discharge_cfs", "turbidity_FNU")))  # makes discharge as top graph
  #create labels for the plot -> used later in function
  plot_labels <- c(
    discharge_cfs = "Discharge (cubic feet per sec)",
    turbidity_FNU = "Turbidity (FNU)"
  )
  
  ggplot(plot_data, aes(x = {{x}}, y = value, color = parameter)) +
    geom_line(linewidth = 0.8, alpha = 0.6) +
    facet_wrap(
      ~ parameter,
      ncol = 1,
      scales = "free_y",
      strip.position = "left",
      labeller = labeller(parameter = plot_labels)
    ) +
    scale_color_manual(values = c(discharge_cfs = "#36648B", turbidity_FNU = "#8B795E")) +
    scale_x_datetime(date_breaks = "6 months", date_labels = "%b %Y") +
    labs(x = NULL, y = NULL) +
    theme_minimal() +
    theme(
      legend.position = "none",                 # facet labels therefore no need legend
      strip.placement = "outside",              # put label outside the axis
      strip.background = element_blank(),
      strip.text.y.left = element_text(angle = 90, size = 12, face = "bold"),
      axis.text.x = element_text(angle = 45, hjust = 1) #wording can fit on figure/ w/o overlap
    )
}
