# --- tidytuesday::2645 --- #
# https://github.com/rfordatascience/tidytuesday/blob/main/data/2026/2026-11-10/readme.md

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
    'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2026/2026-11-10/fiction_citations.csv'
  ) |>
  clean_names()

dfb <-
  fread(
    'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2026/2026-11-10/fiction_deaths.csv'
  ) |>
  clean_names()

dfc <-
  fread(
    'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2026/2026-11-10/fiction_rankings.csv'
  ) |>
  clean_names()

# dictionary
# https://github.com/rfordatascience/tidytuesday/raw/refs/heads/main/data/2026/2026-11-10/readme.md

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

# tokenize
# dfa |>
#   unnest_tokens(output = word, input = variable) |>
#   anti_join(stop_words, by = "word") |>
#   group_by(word) |>
#   summarise(n = n()) |>
#   arrange(desc(n))

# transform ----

# visualise ----

# model ----

# communicate ----

# ...

# This week we're exploring evidence-graded power rankings of fictional
# characters from Cited Feats, a fan-run site that ranks who is strongest inside
# 21 franchises, from Marvel and Star Wars to One Piece, Berserk, Westeros and
# Dungeons & Dragons. Every placement rests on citations to the works themselves
# (a chapter, an episode, a page, a game location), and every citation is graded
# by what kind of evidence it is: shown on page or screen, stated by a
# character, narrator or guidebook, or scaled by comparison with someone else's
# feat.

# The site also records who killed whom, and whether the death was later undone.
# That makes it possible to ask how much of "who's strongest" a story actually
# shows, and how often it takes its deaths back. The ranks and grades are the
# site's editorial judgements, not measurements, and the deaths are only those
# recorded against ranked characters, not every death in each franchise.
# Coverage is uneven: some franchises have dozens of recorded deaths, others one
# or two. The SCP Foundation ranking is left out of this week's data because the
# site licenses it under different terms.

# A stated figure is something a source asserted, not something established. A
# grade is part of the claim it is attached to; quote one without the other and
# the claim changes.

# Cited Feats, open data readme

# - Which franchises lean most on "stated" evidence, and does it depend on the
#   medium (manga, novels, games, rulebooks)?
# - Do higher-ranked characters rest on more citations, or on weaker ones?
# - Which franchises undo their deaths most often? Is there a relationship
#   between how often deaths are undone and how much is shown on page?
# - Who are the most prolific killers in each franchise, and how many of their
#   kills were reversed?
# - How often does a lower-ranked character kill a higher-ranked one (an
#   "upset")?
