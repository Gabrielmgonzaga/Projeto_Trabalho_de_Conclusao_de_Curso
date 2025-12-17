library(geobr)
library(sf)
library(magrittr)
library(tidyverse)
library(dplyr)
library(RColorBrewer)
library(scales)
library(leaflet)

# Carrega os municípios de Rondônia
mun_ro <- read_municipality(code_muni = "RO", year = 2020)

# Carrega as microrregião de Rondônia
micro_ro <- read_micro_region(code_micro = "RO", year = 2020)

# Dados de subregistro dos municípios
Mun_sub2014 <- read.csv("Mun_subregistro2014.csv", header = TRUE, sep = ",",fileEncoding = 'latin1' ,stringsAsFactors = F)

Mun_sub2019 <- read.csv("Mun_subregistro2019.csv", header = TRUE, sep = ",",fileEncoding = 'latin1' ,stringsAsFactors = F)

Mun_sub2024 <- read.csv("Mun_subregistro2024.csv", header = TRUE, sep = ",",fileEncoding = 'latin1' ,stringsAsFactors = F)

submuni_2014 <- merge(mun_ro,Mun_sub2014, by = "code_muni")
submuni_2019 <- merge(mun_ro,Mun_sub2019, by = "code_muni")
submuni_2024 <- merge(mun_ro,Mun_sub2024, by = "code_muni")

# Dados de subregistro das microrregiões
Micro_sub2014 <- read.csv("Micro_subregistro2014.csv", header = TRUE, sep = ",",fileEncoding = 'latin1' ,stringsAsFactors = F)

Micro_sub2019 <- read.csv("Micro_subregistro2019.csv", header = TRUE, sep = ",",fileEncoding = 'latin1' ,stringsAsFactors = F)

Micro_sub2024 <- read.csv("Micro_subregistro2024.csv", header = TRUE, sep = ",",fileEncoding = 'latin1' ,stringsAsFactors = F)

submicro_2014 <- merge(micro_ro,Micro_sub2014, by = "code_micro")
submicro_2019 <- merge(micro_ro,Micro_sub2019, by = "code_micro")
submicro_2024 <- merge(micro_ro,Micro_sub2024, by = "code_micro")