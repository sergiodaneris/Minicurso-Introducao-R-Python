# Aula de Introdução aos Pacotes no R: IpeaDatar

# Passo 1: Instalar o pacote


# Passo 2: Ler o Pacote
library(ipeadatar)


# Passo 3: Carregar os demais pacotes para manipulações futuras
library(dplyr)
library(lubridate)
library(ggridges)
library(ggplot2)

# Ver as disponibilidades das séries

series_ipeadata <- ipeadatar::available_series()

# Baixar os dados 

idhmmunicipal <- ipeadatar::ipeadata('IDHM')
idhmeducacao <- ipeadatar::ipeadata('IDHMED')
idhmlongevidade <- ipeadatar::ipeadata('IDHMLO')
Populacao <- ipeadatar::ipeadata('ESTIMA_PO')
idhmrenda <- ipeadatar::ipeadata('ADH_IDHM_R')
numeroestabsaude <- ipeadatar::ipeadata('SIS_ESTABSAUDEUF')



# IDHM

idhmmunicipal <- idhmmunicipal %>%
  filter(uname == "States")


idhmmunicipallimpo <- idhmmunicipal %>%
  select(-code, -uname) %>%  # Retirar as colunas indesejadas
  mutate(
    ano = year(date)  # Extrair o ano
  ) %>%
  select(-date)  # Retirar a coluna original 'date'

# Filtrar 20 anos, 2000 a 2020 

idhmmunicipallimpo <- idhmmunicipallimpo %>%
  filter(ano >= 2000 & ano <= 2024)

idhmmunicipallimpo <- idhmmunicipallimpo %>%
rename(IDHM = value,UF = tcode,ANO = ano)

length(unique(idhmmunicipallimpo$UF))




# IDHMEDUCACAO

idhmeducacao <- idhmeducacao %>%
  filter(uname == "States")


idhmeducacaolimpo <- idhmeducacao %>%
  select(-code, -uname) %>%  # Retirar as colunas indesejadas
  mutate(
    ano = year(date)  # Extrair o ano
  ) %>%
  select(-date)  # Retirar a coluna original 'date'

# Filtrar 20 anos, 2000 a 2020 

idhmeducacaolimpo <- idhmeducacaolimpo %>%
  filter(ano >= 2000 & ano <= 2024)

idhmeducacaolimpo <- idhmeducacaolimpo %>%
  rename(IDHMEDU = value,UF = tcode,ANO = ano)

length(unique(idhmeducacaolimpo$UF))


# IDHMLONGEVIDADE

idhmlongevidade <- idhmlongevidade %>%
  filter(uname == "States")


idhmlongevidadelimpo <- idhmlongevidade %>%
  select(-code, -uname) %>%  # Retirar as colunas indesejadas
  mutate(
    ano = year(date)  # Extrair o ano
  ) %>%
  select(-date)  # Retirar a coluna original 'date'

# Filtrar 20 anos, 2000 a 2020 

idhmlongevidadelimpo <- idhmlongevidadelimpo %>%
  filter(ano >= 2000 & ano <= 2024)

idhmlongevidadelimpo <- idhmlongevidadelimpo %>%
  rename(IDHMLONG = value,UF = tcode,ANO = ano)

length(unique(idhmlongevidadelimpo$UF))



# IDHMRENDA

idhmrenda <- idhmrenda %>%
  filter(uname == "States")


idhmrendalimpo <- idhmrenda %>%
  select(-code, -uname) %>%  # Retirar as colunas indesejadas
  mutate(
    ano = year(date)  # Extrair o ano
  ) %>%
  select(-date)  # Retirar a coluna original 'date'

# Filtrar 20 anos, 2000 a 2020 

idhmrendalimpo <- idhmrendalimpo %>%
  filter(ano >= 2000 & ano <= 2024)

idhmrendalimpo <- idhmrendalimpo %>%
  rename(IDHMREND = value,UF = tcode,ANO = ano)

length(unique(idhmrendalimpo$UF))


# Populacao

Populacao <- Populacao %>%
  filter(uname == "Municipality")


Populacaolimpo <- Populacao %>%
  select(-code, -uname) %>%  # Retirar as colunas indesejadas
  mutate(
    ano = year(date)  # Extrair o ano
  ) %>%
  select(-date)  # Retirar a coluna original 'date'

# Filtrar 20 anos, 2000 a 2020 

Populacaolimpo <- Populacaolimpo %>%
  filter(ano >= 2000 & ano <= 2024)

Populacaolimpo <- Populacaolimpo %>%
  rename(Populacao = value,CODMUNRES = tcode,ANO = ano)

length(unique(Populacaolimpo$CODMUNRES))



Populacaolimpo <- Populacaolimpo %>%
  mutate(
    CODMUNRES = as.integer(substr(as.character(CODMUNRES), 1, 6))
  )


# 1. Bases de IDHM: renomear ANO para ano_nasc
idhmeducacaolimpo <- idhmeducacaolimpo %>%
  rename(ano_nasc = ANO)

idhmlongevidadelimpo <- idhmlongevidadelimpo %>%
  rename(ano_nasc = ANO)

idhmmunicipallimpo <- idhmmunicipallimpo %>%
  rename(ano_nasc = ANO)

# 2. Base de população: renomear ANO e CODMUNRES
Populacaolimpo <- Populacaolimpo %>%
  rename(
    ano_nasc = ANO,
    codmunres2 = CODMUNRES
  )

install.packages('tidyr')