# Shiny App 1- eMERGE IV Measurement Subset

## Overview

This R Shiny App is intended to be run inside of AnVIL on Terra in an RStudio instance. It queries the eMERGE IV data on BigQuery and visualizes the measurements using bar plots. It comes with a subset of supported measurement and unit concepts that should cover the measurements which are a majority numeric.

## Running the app

The following code will download and run the application.

```
#Ensure requirements are present
if(!require(shiny)){install.packages("shiny")}
if(!require(dplyr)){install.packages("dplyr")}
if(!require(bigrquery)){install.packages("bigrquery")}
if(!require(DT)){install.packages("DT")}
if(!require(ggplot2)){install.packages("ggplot2")}

#Get the code from github, extracting only the app
download.file("https://github.com/anvilproject/omop-support-materials/archive/refs/heads/shiny_measures.zip", "./shiny_measures.zip")
files = unzip("./shiny_measures.zip",list=TRUE)
unzip("./shiny_measures.zip", files=files[grepl("omop-support-materials-shiny_measures/Shiny App 1",files$Name),][["Name"]])

#Run the App
runApp("omop-support-materials-shiny_measures/Shiny App 1- eMERGE IV Measurement Subset/Measurement_Browser/")
```

## Requirements

### Data Access
Users must have access to the [eMERGE IV GRU dataset](https://duos.org/studies/4308).

### Environment
- This works with the default compute profile RStudio environment in the [AnVIL on Terra](https://anvil.terra.bio/). 
- It was tested on `us.gcr.io/broad-dsp-gcr-public/anvil-rstudio-r46:3.23.1`. 
- GOOGLE_PROJECT environment variable with the GCP Project for billing.

### Packages
require(shiny)
require(DT)
require(dplyr)
require(bigrquery)
require(ggplot2)

