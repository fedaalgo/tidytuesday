# --- tidytuesday::2648 --- #
# https://github.com/rfordatascience/tidytuesday/blob/main/data/2026/2026-12-01/readme.md

# setup ----

# library path
.libPaths("~/.local/share/R/x86_64-pc-linux-gnu-library/4.6")

# sanity check
pak::pkg_deps_tree()
pak::pkg_outdated()

# check requirements for specific packages
pak::pkg_sysreqs("ggraph")
pak::pkg_sysreqs("tidyverse")

# check requirements for ALL outdated packages
outdated <- pak::pkg_outdated()
if (nrow(outdated) > 0) {
  pak::pkg_sysreqs(outdated$package)
}
# if pak outputs pacman -s ... commands, run them in your terminal first.

pak::pkg_update(ask = FALSE, check_installed = TRUE)

# check: pak::pkg_outdated()
# verify sysreqs: pak::pkg_sysreqs(pak::pkg_outdated()$package) → install any listed system packages via pacman
# update: pak::pkg_update(ask = false, check_installed = true)
# load: keep using pacman::p_load(...) in your scripts

# load
pacman::p_load(
  data.table, # https://cran.r-project.org/web/packages/data.table/
  janitor, # https://cran.r-project.org/web/packages/janitor/
  skimr, # https://cran.r-project.org/web/packages/skimr/
  tidytext, # https://cran.r-project.org/web/packages/tidytext/
  tidyverse # https://cran.r-project.org/web/packages/tidyverse/
)

# import
dfa <-
  fread(
    'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2026/2026-12-01/catholic_miracles.csv'
  ) |>
  clean_names()
# dictionary
# https://github.com/rfordatascience/tidytuesday/raw/refs/heads/main/data/2026/2026-12-01/readme.md

# understand ----

# names
dfa |> 
  slice(0) |> 
  glimpse()

# glimpse & skim
dfa |>
  glimpse() |>
  skim()

# tokenize
dfa |>
  unnest_tokens(output = word, input = details) |>
  anti_join(stop_words, by = "word") |>
  group_by(word) |>
  summarise(n = n()) |>
  arrange(desc(n))

# transform ----

# visualise ----

# model ----

# communicate ----

# ...

# This week we're exploring documented Catholic miracles spanning nearly two
# millennia. The dataset contains 1990 events across 6 categories: Marian
# apparitions, Eucharistic miracles, miraculous images, incorrupt bodies,
# stigmata, and Lourdes healing cures. The data was scraped from three primary
# source websites: MiracleHunter.com, the Carlo Acutis Eucharistic Miracles
# Exhibition, and the Official Lourdes Sanctuary.

# The dataset captures both approved events and rejected/uninvestigated claims,
# giving information about the Catholic Church's discernment process. Of 808
# Marian apparition claims since 1900, fewer than 25 received positive rulings,
# a rejection rate over 96%. At Lourdes, only 72 of 7,000+ reported cures have
# been declared "medically inexplicable" by the Church.

# - What is the Church's approval rate for miracle claims, and how does it vary
#   by category?
# - Which countries and centuries have the most documented miracles, and why?
# - How do approved vs. rejected Marian apparitions differ in their
#   characteristics?
# - Are there geographic clusters of Eucharistic miracles, incorrupt bodies, or
#   stigmata?
# - What patterns exist in the types of miraculous images across different
#   centuries?
