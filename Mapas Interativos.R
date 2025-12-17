library(sf)
library(leaflet)
library(RColorBrewer)
library(htmltools)
library(scales)
library(dplyr)

#################### Análise por município ####################

# Intervalos para municípios
breaks_muni <- c(0, 0.259, 0.359, 0.609, 0.709, 0.909, 0.999, 1)

# Labels da legenda
labels_muni <- c(
  "0 – 0,259",
  "0,260 – 0,359",
  "0,360 – 0,609",
  "0,610 – 0,709",
  "0,710 – 0,909",
  "0,910 – 0,999",
  "1"
)

# Grau de cobertura de 2014
submuni_2014 <- st_transform(submuni_2014, 4326)

# Paleta
pal_colors <- brewer.pal(9, "Greens")[3:9]
pal <- colorBin(palette = pal_colors, bins = breaks_muni, domain = submuni_2014$GrauCobertura, na.color = "transparent")

# Popup (Ao clicar)
popups <- paste0(
  "<strong>", htmlEscape(submuni_2014$name_muni.x), "</strong><br/>",
  "Grau Cobertura: ", format(submuni_2014$GrauCobertura, decimal.mark = ",")
)

# Label (Hover)
labels <- paste0(
  htmlEscape(submuni_2014$name_muni.x),
  " — ", format(submuni_2014$GrauCobertura, decimal.mark = ",")
)

leaflet(submuni_2014) %>%
  addProviderTiles(providers$CartoDB.Positron) %>%
  addPolygons(
    fillColor = ~pal(GrauCobertura),
    weight = 0.85,
    opacity = 1,
    color = "black",
    fillOpacity = 1,
    highlight = highlightOptions(
      weight = 2,
      color = "black",
      fillOpacity = 1,
      bringToFront = TRUE
    ),
    label = lapply(labels, HTML),
    labelOptions = labelOptions(direction = "auto", textsize = "13px"),
    popup = lapply(popups, HTML)
  ) %>%
  addLegend(
    colors = pal(head(breaks_muni, -1)),
    labels = labels_muni,
    title = "Grau Cobertura",
    opacity = 1,
    position = "bottomright"
  ) %>% 
  addControl(html = "<div style='font-size:20px; font-weight:bold; margin:10px;'>Grau de Cobertura da Malária por Município — 2014</div>",
             position = "topright"
  )


############################################################

# Grau de cobertura de 2019
submuni_2019 <- st_transform(submuni_2019, 4326)

# Paleta
pal_colors <- brewer.pal(9, "Greens")[3:9]
pal <- colorBin(palette = pal_colors, bins = breaks_muni, domain = submuni_2019$GrauCobertura, na.color = "transparent")

# Popup (Ao clicar)
popups <- paste0(
  "<strong>", htmlEscape(submuni_2019$name_muni.x), "</strong><br/>",
  "Grau Cobertura: ", format(submuni_2019$GrauCobertura, decimal.mark = ",")
)

# Label (Hover)
labels <- paste0(
  htmlEscape(submuni_2019$name_muni.x),
  " — ", format(submuni_2019$GrauCobertura, decimal.mark = ",")
)

leaflet(submuni_2019) %>%
  addProviderTiles(providers$CartoDB.Positron) %>%
  addPolygons(
    fillColor = ~pal(GrauCobertura),
    weight = 0.85,
    opacity = 1,
    color = "black",
    fillOpacity = 1,
    highlight = highlightOptions(
      weight = 2,
      color = "black",
      fillOpacity = 1,
      bringToFront = TRUE
    ),
    label = lapply(labels, HTML),
    labelOptions = labelOptions(direction = "auto", textsize = "13px"),
    popup = lapply(popups, HTML)
  ) %>%
  addLegend(
    colors = pal(head(breaks_muni, -1)),
    labels = labels_muni,
    title = "Grau Cobertura",
    opacity = 1,
    position = "bottomright"
  ) %>% 
  addControl(html = "<div style='font-size:20px; font-weight:bold; margin:10px;'>Grau de Cobertura da Malária por Município — 2019</div>",
             position = "topright"
  )

############################################################

# Grau de cobertura de 2024
submuni_2024 <- st_transform(submuni_2024, 4326)

# Paleta
pal_colors <- brewer.pal(9, "Greens")[3:9]
pal <- colorBin(palette = pal_colors, bins = breaks_muni, domain = submuni_2024$GrauCobertura, na.color = "transparent")

# Popup (Ao clicar)
popups <- paste0(
  "<strong>", htmlEscape(submuni_2024$name_muni.x), "</strong><br/>",
  "Grau Cobertura: ", format(submuni_2024$GrauCobertura, decimal.mark = ",")
)

# Label (Hover)
labels <- paste0(
  htmlEscape(submuni_2024$name_muni.x),
  " — ", format(submuni_2024$GrauCobertura, decimal.mark = ",")
)

leaflet(submuni_2024) %>%
  addProviderTiles(providers$CartoDB.Positron) %>%
  addPolygons(
    fillColor = ~pal(GrauCobertura),
    weight = 0.85,
    opacity = 1,
    color = "black",
    fillOpacity = 1,
    highlight = highlightOptions(
      weight = 2,
      color = "black",
      fillOpacity = 1,
      bringToFront = TRUE
    ),
    label = lapply(labels, HTML),
    labelOptions = labelOptions(direction = "auto", textsize = "13px"),
    popup = lapply(popups, HTML)
  ) %>%
  addLegend(
    colors = pal(head(breaks_muni, -1)),
    labels = labels_muni,
    title = "Grau Cobertura",
    opacity = 1,
    position = "bottomright"
  ) %>% 
  addControl(html = "<div style='font-size:20px; font-weight:bold; margin:10px;'>Grau de Cobertura da Malária por Município — 2024</div>",
             position = "topright"
  )

#################### Análise por microrregião ####################

# Intervalos para microrregiões
breaks_micro <- c(0.700, 0.799, 0.899, 0.935, 0.989, 0.995, 0.9999, 1)

labels_micro <- c(
  "0,700 – 0,799",
  "0,800 – 0,899",
  "0,900 – 0,935",
  "0,936 – 0,989",
  "0,990 – 0,995",
  "0,996 – 0,999",
  "1"
)

# Grau de cobertura de 2014
submicro_2014 <- st_transform(submicro_2014, 4326)

# Paleta
pal_colors <- brewer.pal(9, "Greens")[3:9]
pal <- colorBin(palette = pal_colors, bins = breaks_micro, domain = submicro_2014$GrauCobertura, na.color = "transparent")

# Popup (Ao clicar)
popups <- paste0(
  "<strong>", htmlEscape(submicro_2014$name_micro), "</strong><br/>",
  "Grau Cobertura: ", format(submicro_2014$GrauCobertura, decimal.mark = ",")
)

# Label (Hover)
labels <- paste0(
  htmlEscape(submicro_2014$name_micro),
  " — ", format(submicro_2014$GrauCobertura, decimal.mark = ",")
)

leaflet(submicro_2014) %>%
  addProviderTiles(providers$CartoDB.Positron) %>%
  addPolygons(
    fillColor = ~pal(GrauCobertura),
    weight = 0.85,
    opacity = 1,
    color = "black",
    fillOpacity = 1,
    highlight = highlightOptions(
      weight = 2,
      color = "black",
      fillOpacity = 1,
      bringToFront = TRUE
    ),
    label = lapply(labels, HTML),
    labelOptions = labelOptions(direction = "auto", textsize = "13px"),
    popup = lapply(popups, HTML)
  ) %>%
  addLegend(
    colors = pal(head(breaks_micro, -1)),
    labels = labels_micro,
    title = "Grau Cobertura",
    opacity = 1,
    position = "bottomright"
  ) %>% 
  addControl(html = "<div style='font-size:20px; font-weight:bold; margin:10px;'>Grau de Cobertura da Malária por Microrregião — 2014</div>",
             position = "topright"
  )

############################################################

# Grau de cobertura de 2019
submicro_2019 <- st_transform(submicro_2019, 4326)

# Paleta
pal_colors <- brewer.pal(9, "Greens")[3:9]
pal <- colorBin(palette = pal_colors, bins = breaks_micro, domain = submicro_2019$GrauCobertura, na.color = "transparent")

# Popup (Ao clicar)
popups <- paste0(
  "<strong>", htmlEscape(submicro_2019$name_micro), "</strong><br/>",
  "Grau Cobertura: ", format(submicro_2019$GrauCobertura, decimal.mark = ",")
)

# Label (Hover)
labels <- paste0(
  htmlEscape(submicro_2019$name_micro),
  " — ", format(submicro_2019$GrauCobertura, decimal.mark = ",")
)

leaflet(submicro_2019) %>%
  addProviderTiles(providers$CartoDB.Positron) %>%
  addPolygons(
    fillColor = ~pal(GrauCobertura),
    weight = 0.85,
    opacity = 1,
    color = "black",
    fillOpacity = 1,
    highlight = highlightOptions(
      weight = 2,
      color = "black",
      fillOpacity = 1,
      bringToFront = TRUE
    ),
    label = lapply(labels, HTML),
    labelOptions = labelOptions(direction = "auto", textsize = "13px"),
    popup = lapply(popups, HTML)
  ) %>%
  addLegend(
    colors = pal(head(breaks_micro, -1)),
    labels = labels_micro,
    title = "Grau Cobertura",
    opacity = 1,
    position = "bottomright"
  ) %>% 
  addControl(html = "<div style='font-size:20px; font-weight:bold; margin:10px;'>Grau de Cobertura da Malária por Microrregião — 2019</div>",
             position = "topright"
  )

############################################################

# Grau de cobertura de 2024
submicro_2024 <- st_transform(submicro_2024, 4326)

# Paleta
pal_colors <- brewer.pal(9, "Greens")[3:9]
pal <- colorBin(palette = pal_colors, bins = breaks_micro, domain = submicro_2024$GrauCobertura, na.color = "transparent")

# Popup (Ao clicar)
popups <- paste0(
  "<strong>", htmlEscape(submicro_2024$name_micro), "</strong><br/>",
  "Grau Cobertura: ", format(submicro_2024$GrauCobertura, decimal.mark = ",")
)

# Label (Hover)
labels <- paste0(
  htmlEscape(submicro_2024$name_micro),
  " — ", format(submicro_2024$GrauCobertura, decimal.mark = ",")
)

leaflet(submicro_2024) %>%
  addProviderTiles(providers$CartoDB.Positron) %>%
  addPolygons(
    fillColor = ~pal(GrauCobertura),
    weight = 0.85,
    opacity = 1,
    color = "black",
    fillOpacity = 1,
    highlight = highlightOptions(
      weight = 2,
      color = "black",
      fillOpacity = 1,
      bringToFront = TRUE
    ),
    label = lapply(labels, HTML),
    labelOptions = labelOptions(direction = "auto", textsize = "13px"),
    popup = lapply(popups, HTML)
  ) %>%
  addLegend(
    colors = pal(head(breaks_micro, -1)),
    labels = labels_micro,
    title = "Grau Cobertura",
    opacity = 1,
    position = "bottomright"
  ) %>% 
  addControl(html = "<div style='font-size:20px; font-weight:bold; margin:10px;'>Grau de Cobertura da Malária por Microrregião — 2024</div>",
             position = "topright"
  )