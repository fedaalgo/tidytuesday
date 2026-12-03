# --- tidytuesday::2647 --- #
# https://github.com/rfordatascience/tidytuesday/blob/main/data/2026/2026-11-24/readme.md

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
    'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2026/2026-11-24/locations.csv'
  ) |>
  clean_names()

dfb <-
  fread(
    'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2026/2026-11-24/production_locations.csv'
  ) |>
  clean_names()

dfc <-
  fread(
    'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2026/2026-11-24/productions.csv'
  ) |>
  clean_names()
# dictionary
# https://github.com/rfordatascience/tidytuesday/raw/refs/heads/main/data/2026/2026-11-24/readme.md

# understand ----

# names
dfa |> 
  slice(0) |> 
  glimpse()

dfb |> 
  slice(0) |> 
  glimpse()

dfc |> 
  slice(0) |> 
  glimpse()

# glimpse & skim
dfa |>
  glimpse() |>
  skim()

dfb |>
  glimpse() |>
  skim()

dfc |>
  glimpse() |>
  skim()

# transform ----

# visualise ----

# model ----

# communicate ----

# ...

# This week we're exploring filming locations: where films and TV series were
# shot, as recorded on Wikidata. The data comes from Movie Scene Map, a free map
# of filming locations that publishes its files under CC0 at
# moviescenemap.com/data. This cut keeps only Wikidata's "filming location"
# (P915) statements: 20,283 links between 12,134 films and series and 7,128
# places in 130 countries, from Man Walking Around a Corner (1887) to announced
# releases. Places read from Wikipedia articles, film archives and city permits,
# which the site keeps in separate columns, are left out, and so are the video
# games, anime and manga it places where their stories are set.

# >A place is not a scene. P915 records that a production filmed at a place and
# >stops there. Which scene was shot where is not in the data, so it is not in
# >these files either, and it must not be inferred from them.

# - Which cities have hosted the most productions, and has that changed from
#   decade to decade?
# - Do TV series film in more places than films do?
# - In which countries are productions filmed at specific spots rather than
#   recorded only at the city level?
