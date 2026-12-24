
# ECO346 Lab Exam — Assignment 3 (World Solar Share of Electricity)
# Student ID: FA24-BED-041 | Focus Index (k): 41 | Focus Country: Chile (CHL)
# Deliverable: W1 (2018 vs 2023 side-by-side map on Equal Earth projection)

library(dplyr)
library(readr)
library(sf)
library(ggplot2)
library(rnaturalearth)
library(rnaturalearthdata)
library(patchwork)

# Create output folder if it does not exist
dir.create("figures", showWarnings = FALSE, recursive = TRUE)

# 1. Load world map (excluding Antarctica)
world <- ne_countries(scale = "medium", returnclass = "sf") %>%
  filter(continent != "Antarctica")

# 2. Q4: Africa's share of total map area (Web Mercator vs Equal Earth)
sf_use_s2(FALSE)
world_merc <- st_transform(st_crop(world, xmin = -180, ymin = -60, xmax = 180, ymax = 84), 3857)
a_merc <- as.numeric(st_area(world_merc))
africa_merc <- sum(a_merc[world_merc$continent == "Africa"], na.rm = TRUE) / sum(a_merc, na.rm = TRUE) * 100
sf_use_s2(TRUE)

world_eq <- st_transform(world, "+proj=eqearth")
a_eq <- as.numeric(st_area(world_eq))
africa_eq <- sum(a_eq[world_eq$continent == "Africa"], na.rm = TRUE) / sum(a_eq, na.rm = TRUE) * 100

cat("Q4 Africa area share — Web Mercator:", round(africa_merc, 1), "%\n")
cat("Q4 Africa area share — Equal Earth :", round(africa_eq, 1), "%\n")

# 3. Load OWID Energy dataset (solar share of electricity)
owid_url <- "https://raw.githubusercontent.com/owid/energy-data/master/owid-energy-data.csv"
owid <- read_csv(owid_url, show_col_types = FALSE) %>%
  select(iso_code, country, year, solar_share_elec)

# 4. Focus country (Chile, CHL) summary for Q2, Q5, and W1
chl_solar <- owid %>%
  filter(iso_code == "CHL", year %in% c(2013, 2018, 2023)) %>%
  arrange(year)
print(chl_solar)

s2013 <- chl_solar %>% filter(year == 2013) %>% pull(solar_share_elec)
s2018 <- chl_solar %>% filter(year == 2018) %>% pull(solar_share_elec)
s2023 <- chl_solar %>% filter(year == 2023) %>% pull(solar_share_elec)

cat("Q2 Chile 2023 solar share      :", round(s2023, 1), "%\n")
cat("W1 Chile 2018 solar share      :", round(s2018, 1), "%\n")
cat("Q5 Chile 2013-2023 change (pp) :", round(s2023 - s2013, 1), "pp\n")

# 5. Join using ISO_A3_EH (fixes -99 codes for France and Norway)
solar_18 <- owid %>% filter(year == 2018) %>% select(iso_code, s2018 = solar_share_elec)
solar_23 <- owid %>% filter(year == 2023) %>% select(iso_code, s2023 = solar_share_elec)

w_map <- world_eq %>%
  left_join(solar_18, by = c("iso_a3_eh" = "iso_code")) %>%
  left_join(solar_23, by = c("iso_a3_eh" = "iso_code"))

cat("W1 Map units with 2018 value   :", sum(!is.na(w_map$s2018)), "\n")
cat("Chile has map unit after join? :", "CHL" %in% world_eq$iso_a3_eh, "\n")

# 6. Build and save W1 side-by-side map (2018 vs 2023)
max_val <- max(c(w_map$s2018, w_map$s2023), na.rm = TRUE)

p18 <- ggplot(w_map) +
  geom_sf(aes(fill = s2018), color = "white", linewidth = 0.1) +
  scale_fill_distiller(
    palette = "YlOrRd", direction = 1, limits = c(0, max_val),
    na.value = "grey85", name = "Solar (%)"
  ) +
  labs(title = "2018 Solar Share of Electricity (%)") +
  theme_void(base_size = 9) +
  theme(legend.position = "bottom")

p23 <- ggplot(w_map) +
  geom_sf(aes(fill = s2023), color = "white", linewidth = 0.1) +
  scale_fill_distiller(
    palette = "YlOrRd", direction = 1, limits = c(0, max_val),
    na.value = "grey85", name = "Solar (%)"
  ) +
  labs(title = "2023 Solar Share of Electricity (%)") +
  theme_void(base_size = 9) +
  theme(legend.position = "bottom")

p_w1 <- p18 + p23 + plot_annotation(
  title = "World Solar Share of Electricity: 2018 vs 2023 (W1)",
  subtitle = "Focus country: Chile (CHL, k=41) | Projection: Equal Earth | Source: OWID"
)

ggsave("figures/w1_solar_2018_vs_2023.svg", plot = p_w1, width = 12, height = 5.5)
cat("Saved: figures/w1_solar_2018_vs_2023.svg\n")
