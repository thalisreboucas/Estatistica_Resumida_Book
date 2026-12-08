# Configuração comum a todos os capítulos ----------------------------------
# Identidade THR aplicada aos gráficos: 90% preto, cinzas, um único acento.

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
})

set.seed(2026)
options(digits = 5, scipen = 6, OutDec = ",", pillar.sigfig = 4)

thr <- list(
  preto       = "#080808",
  grafite     = "#1B1B1B",
  grafite_2   = "#141414",
  branco      = "#F2F2F0",
  cinza_claro = "#D6D6D6",
  cinza       = "#9A9A9A",
  cinza_esc   = "#3A3A3A",
  brasa       = "#D2652F",  # acento: no máximo um por gráfico
  rubro       = "#C9503F"   # só alerta
)

# Escala de séries sem cor: do branco ao cinza escuro
thr_cinzas <- c("#F2F2F0", "#9A9A9A", "#5C5C5C", "#D6D6D6", "#3A3A3A", "#BDBDBD")

theme_thr <- function(base_size = 12, grade = TRUE) {
  theme_minimal(base_size = base_size, base_family = "Montserrat") %+replace%
    theme(
      plot.background   = element_rect(fill = thr$preto, colour = NA),
      panel.background  = element_rect(fill = thr$preto, colour = NA),
      panel.grid.major  = if (grade) element_line(colour = "#1F1F1F", linewidth = 0.35) else element_blank(),
      panel.grid.minor  = element_blank(),
      axis.text         = element_text(colour = thr$cinza, size = rel(0.82)),
      axis.title        = element_text(colour = thr$cinza, size = rel(0.78), face = "bold"),
      axis.title.x      = element_text(margin = margin(t = 8), colour = thr$cinza, size = rel(0.78), face = "bold"),
      axis.title.y      = element_text(margin = margin(r = 8), angle = 90, colour = thr$cinza, size = rel(0.78), face = "bold"),
      axis.ticks        = element_blank(),
      plot.title        = element_text(colour = thr$cinza_claro, face = "bold", size = rel(1.45),
                                       hjust = 0, margin = margin(b = 4)),
      plot.subtitle     = element_text(colour = thr$cinza, size = rel(0.9), hjust = 0, margin = margin(b = 12)),
      plot.caption      = element_text(colour = "#6A6A6A", size = rel(0.7), hjust = 0, margin = margin(t = 10)),
      plot.title.position   = "plot",
      plot.caption.position = "plot",
      legend.position   = "top",
      legend.justification = "left",
      legend.text       = element_text(colour = thr$cinza, size = rel(0.8)),
      legend.title      = element_text(colour = thr$cinza, size = rel(0.72), face = "bold"),
      legend.key        = element_rect(fill = thr$preto, colour = NA),
      strip.text        = element_text(colour = thr$cinza_claro, face = "bold", hjust = 0, size = rel(0.85)),
      plot.margin       = margin(14, 18, 10, 12)
    )
}

theme_set(theme_thr())
update_geom_defaults("point",   list(colour = thr$branco, size = 1.8))
update_geom_defaults("line",    list(colour = thr$branco, linewidth = 0.8))
update_geom_defaults("bar",     list(fill = thr$cinza_claro))
update_geom_defaults("col",     list(fill = thr$cinza_claro))
update_geom_defaults("boxplot", list(fill = thr$grafite, colour = thr$cinza_claro))
update_geom_defaults("smooth",  list(colour = thr$cinza_claro, fill = "#2A2A2A"))
update_geom_defaults("text",    list(colour = thr$branco, family = "Montserrat"))
update_geom_defaults("hline",   list(colour = thr$cinza))
update_geom_defaults("vline",   list(colour = thr$cinza))
update_geom_defaults("density", list(colour = thr$branco, fill = NA))
update_geom_defaults("area",    list(fill = "#2A2A2A"))

scale_colour_thr <- function(...) scale_colour_manual(values = thr_cinzas, ...)
scale_fill_thr   <- function(...) scale_fill_manual(values = thr_cinzas, ...)

# Formata número no padrão brasileiro
br <- function(x, d = 2) formatC(x, format = "f", digits = d, big.mark = ".", decimal.mark = ",")
# Formata valor-p
fp <- function(p) ifelse(p < 0.001, "< 0,001", br(p, 3))
