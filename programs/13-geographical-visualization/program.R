# Program 13: Geographical visualization using ggplot2, maps and dplyr
# install.packages(c("ggplot2", "maps", "dplyr")) # Run once if needed
library(ggplot2)
library(maps)
library(dplyr)

# 1. World map
world <- map_data("world")
ggplot(world, aes(x = long, y = lat, group = group)) +
  geom_polygon(fill = "lightblue", color = "black") +
  coord_fixed(1.3) + theme_minimal() +
  labs(title = "World Map", x = "Longitude", y = "Latitude")

# 2. United States state polygons
us_states <- map_data("state")
ggplot(us_states, aes(x = long, y = lat, group = group)) +
  geom_polygon(fill = "lightgreen", color = "black") +
  coord_fixed(1.3) + theme_minimal() +
  labs(title = "Map of US States", x = "Longitude", y = "Latitude")

# 3. United Kingdom outline
uk_map <- subset(world, region == "UK")
if (nrow(uk_map) == 0) uk_map <- subset(world, region == "UK: Great Britain")
if (nrow(uk_map) == 0) uk_map <- subset(world, region %in% c("UK", "Great Britain", "United Kingdom"))
if (nrow(uk_map) > 0) {
  print(ggplot(uk_map, aes(x = long, y = lat, group = group)) +
    geom_polygon(fill = "lightyellow", color = "black") +
    coord_fixed(1.3) + theme_minimal() +
    labs(title = "Map of the United Kingdom", x = "Longitude", y = "Latitude"))
} else {
  message("UK outline name was not found in this maps package version. Inspect unique(world$region) for available labels.")
}

# 4. Custom points on world map
custom_data <- data.frame(
  name = c("London", "Paris"),
  lon = c(-0.1276, 2.3522),
  lat = c(51.5074, 48.8566)
)
ggplot() +
  geom_polygon(data = world, aes(x = long, y = lat, group = group),
               fill = "lightgray", color = "black") +
  geom_point(data = custom_data, aes(x = lon, y = lat), color = "red", size = 3) +
  geom_text(data = custom_data, aes(x = lon, y = lat, label = name), nudge_y = 2) +
  coord_fixed(1.3) + theme_minimal() +
  labs(title = "Custom Locations on the World Map", x = "Longitude", y = "Latitude")

# 5. Join selected state values and draw a choropleth
state_data <- data.frame(region = c("california", "new york"), value = c(100, 200))
us_states_data <- left_join(us_states, state_data, by = "region")
ggplot(us_states_data, aes(x = long, y = lat, group = group, fill = value)) +
  geom_polygon(color = "black") +
  scale_fill_gradient(low = "lightyellow", high = "darkred", na.value = "white", name = "Value") +
  coord_fixed(1.3) + theme_minimal() +
  labs(title = "US States with Custom Data", x = "Longitude", y = "Latitude")
