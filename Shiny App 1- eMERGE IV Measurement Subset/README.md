# Shiny App 1- eMERGE IV Measurement Subset

## Overview

This R Shiny App is intended to be run inside of AnVIL on Terra in an RStudio instance. It queries the eMERGE IV data on BigQuery and visualizes the measurements using bar plots. It comes with a subset of supported measurement and unit concepts that should cover the measurements which are a majority numeric.

## Running the app


## Requirements

### Data Access
Users must have access to the [eMERGE IV GRU dataset](https://duos.org/studies/4308).

### Environment
This works with the default compute profile RStudio environment in the [AnVIL on Terra](https://anvil.terra.bio/). It was tested on `us.gcr.io/broad-dsp-gcr-public/anvil-rstudio-r46:3.23.1`. 
GOOGLE_PROJECT environment variable with the GCP Project for billing.

### Packages
require(shiny)
require(DT)
require(dplyr)
require(bigrquery)

