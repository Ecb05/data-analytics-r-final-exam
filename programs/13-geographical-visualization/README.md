# Program 13 - Geographical data visualization

## Aim
Use map polygon data and ggplot2 to visualize the world, US states, the UK outline, custom longitude/latitude points, and a choropleth map with custom state values.

## Concepts involved
- **Geographical coordinates:** longitude is the east-west coordinate; latitude is the north-south coordinate.
- **Map polygon data:** `maps::map_data("world")` and `map_data("state")` return polygon coordinates and grouping columns.
- **Polygon plotting:** `geom_polygon()` draws map shapes; `group` keeps polygon pieces correctly grouped.
- **Fixed coordinates:** `coord_fixed(1.3)` keeps the map's coordinate aspect ratio visually consistent.
- **Points and labels:** `geom_point()` marks locations; `geom_text()` labels them.
- **Data joining:** `left_join()` attaches external state-level values to the map table using `region`.
- **Choropleth:** fills geographical polygons based on a numeric variable; `scale_fill_gradient()` maps values to a color gradient.

## Libraries and installation
The supplied corrected PDF uses `ggplot2`, `maps`, and `dplyr` and explicitly removes `rnaturalearth`, `rnaturalearthdata`, and `sf` dependencies.

Run once:
```r
install.packages(c("ggplot2", "maps", "dplyr"))
```
Then load all three libraries in the R session.

## RStudio steps
1. Install the three packages once in the Console.
2. Open `program.R` and click **Source**.
3. RStudio displays the world, US state, UK, custom-points and choropleth plots in the **Plots** pane. Use plot-history arrows to browse.
4. No external dataset or internet connection is required for the bundled map data.

## Data / source-PDF notes
- The PDF says the UK plot is the available country outline, not individual administrative districts.
- The UK label in the `maps` package may differ by package data version. The script tries the labels shown in the PDF and common alternatives; if none match, inspect `unique(world$region)`.
- The sample choropleth values are 100 for California and 200 for New York; other states remain `NA` and are shown using `na.value`.

## Functions to remember
`map_data()`, `ggplot()`, `aes()`, `geom_polygon()`, `coord_fixed()`, `theme_minimal()`, `labs()`, `geom_point()`, `geom_text()`, `left_join()`, `scale_fill_gradient()`.

## Viva practice
1. What are latitude and longitude? Coordinate values identifying a location on Earth.
2. What does `map_data("world")` return? A data frame of world map polygon coordinates.
3. Why include `group=group` in `geom_polygon()`? To keep separate polygon boundaries/parts from being connected incorrectly.
4. What is a choropleth map? A map where geographical regions are shaded according to a data value.
5. What does `left_join()` do? Keeps all rows from the left table and attaches matching columns from the right table.
