# Mapas Temáticos de Cobertura da Malária em Rondônia

## Descrição do Projeto

Este repositório contém os scripts desenvolvidos para o Trabalho de Conclusão de Curso (TCC) do curso de Ciência da Computação da Universidade Federal de Rondônia, cujo objetivo é a análise espacial e a visualização do grau de cobertura da malária no estado de Rondônia. O projeto utiliza dados tabulares em formato CSV, referentes a diferentes anos, integrados a bases cartográficas oficiais, para a geração de mapas temáticos interativos por município e por microrregião.

Os mapas produzidos permitem identificar padrões espaciais, comparar a evolução temporal do grau de cobertura e apoiar análises epidemiológicas e de planejamento em saúde pública. A visualização é feita de forma interativa em ambiente web, possibilitando a exploração dos dados por meio de labels e popups informativos.

## Estrutura do Projeto

O projeto é composto, essencialmente, por dois scripts em linguagem R e pelos arquivos de dados em formato CSV:

* **Mapas.R**: responsável pela leitura das bases cartográficas e dos arquivos CSV, bem como pela preparação e integração dos dados espaciais e alfanuméricos.
* **Mapas Interativos.R**: responsável pela criação dos mapas temáticos interativos utilizando a biblioteca `leaflet`, com definição de intervalos de classes, paletas de cores, legendas, labels e popups.
* **Arquivos CSV**: contêm os dados de grau de cobertura da malária para municípios e microrregiões de Rondônia, organizados por ano (2014, 2019 e 2024).

## Dados Utilizados

As bases cartográficas são obtidas a partir do pacote `geobr`, que disponibiliza dados geoespaciais oficiais do Brasil. Os arquivos CSV devem conter, obrigatoriamente, os seguintes campos:

* Código do município ou da microrregião (compatível com o padrão do `geobr`);
* Valor do grau de cobertura da malária (variável numérica utilizada na construção dos mapas).

Os dados são associados às geometrias por meio de operações de junção (merge), garantindo a correspondência espacial correta.

## Dependências

Para a correta execução dos scripts, é necessário que o ambiente R possua os seguintes pacotes instalados:

* geobr
* sf
* tidyverse
* dplyr
* magrittr
* leaflet
* RColorBrewer
* scales
* htmltools

Recomenda-se utilizar versões atualizadas do R e dos pacotes para evitar problemas de compatibilidade.

## Execução do Projeto

1. Certifique-se de que todos os arquivos CSV estejam no mesmo diretório dos scripts R.
2. Abra o R ou um ambiente de desenvolvimento (como RStudio ou VS Code com suporte a R).
3. Execute primeiramente o script **Mapas.R**, que irá carregar os dados espaciais e tabulares e preparar os objetos necessários.
4. Em seguida, execute o script **Mapas Interativos.R** para gerar os mapas temáticos.
5. Os mapas serão abertos no navegador padrão, permitindo interação com as áreas geográficas.

## Funcionalidades dos Mapas

* Visualização do grau de cobertura da malária por município e por microrregião;
* Comparação entre diferentes anos (2014, 2019 e 2024);
* Classificação dos valores em intervalos predefinidos, com legendas explicativas;
* Interação por meio de labels ao passar o mouse e popups ao clicar nas áreas;
* Destaque visual das fronteiras administrativas.

## Considerações Finais

Este projeto tem caráter acadêmico e foi desenvolvido como apoio à análise espacial em saúde pública. Os scripts podem ser adaptados para outros estados, períodos ou indicadores, desde que sejam fornecidos dados compatíveis. A metodologia adotada busca facilitar a reprodução dos resultados e a transparência no tratamento dos dados utilizados no TCC.
