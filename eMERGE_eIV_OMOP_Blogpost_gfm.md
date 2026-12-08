# Using Data in AnVIL Terra Data Repository (TDR)


## eMERGE eIV GRU OMOP Data Measurement Types

The goal of this blog post is to query the eMERGE eIV GRU data crossed
with vocabulary information from Public BigQuery
(bigquery-public-data.cms_synthetic_patient_data_omop) to identify the
count of A1c hemoglobin measurements and visualize that data.

``` r
require(bigrquery)
require(dplyr)
require(ggplot2)
require(pander)
```

*This script is meant to be run in the AnVIL Terra environment. In the
code below, the billing group is accessed through asking for the Google
project associated with the AnVIL Workspace in which the code is run.*

The code below creates a table called `measurement_counts` which is
drawn from the TDR snapshot of the AnVIL eMERGE eIV GRU data is an
environment variable that can be used like other data in RStudio.

``` r
billing_group <- Sys.getenv('GOOGLE_PROJECT')
measurement_concepts_query <- "SELECT measurement_concept_id, count(distinct person_id) as n_persons, count(*) as n_rows FROM `datarepo-a00fc2b1.ANVIL_eMERGE_IV_GRU_R1_20261105_ANV6_202611051908.measurement`  where measurement_concept_id in (3004410) group by 1"

tb <- bq_project_query(billing_group, measurement_concepts_query)
measurement_counts <- bq_table_download(tb)
```

``` r
# Get just the concept_ids from the eMERGE eIV GRU data above
vocab <- "SELECT concept_id, concept_code, concept_name FROM `bigquery-public-data.cms_synthetic_patient_data_omop.concept` where concept_id in (3004410)"

tb2 <- bq_project_query(billing_group, vocab)
vocab_table <- bq_table_download(tb2)
```

In the table below, the information available in a public BigQuery
project is joined into the measurement of interest from the eMERGE eIV
GRU data to tell us more about the data: the number of individuals who
have this measurement, the number of individual rows with this
concept_id, the `concept_code` which is a LOINC code, and the
`concept_name` which is a human-readable title. More information about
this `measurement_concept_id` can be found via the OMOP term search
index, Athena <https://athena.ohdsi.org/search-terms/terms/3004410>

``` r
measurement_counts |>
  left_join(vocab_table |> rename_at('concept_id', ~'measurement_concept_id'), by = "measurement_concept_id") |>
  pander()
```

| measurement_concept_id | n_persons | n_rows | concept_code |
|:----------------------:|:---------:|:------:|:------------:|
|        3004410         |   13579   | 93946  |    4548-4    |

Table continues below

|       concept_name        |
|:-------------------------:|
| Hemoglobin A1c (Glycated) |

## Histogram of eMERGE eIV GRU Data A1c Values

``` r
a1c_values <- "SELECT measurement_concept_id, cast(value_as_number as numeric) as value_as_number FROM `datarepo-a00fc2b1.ANVIL_eMERGE_IV_GRU_R1_20261105_ANV6_202611051908.measurement` where measurement_concept_id in (3004410)"
tb3 <- bq_project_query(billing_group, a1c_values)
a1c_table <- bq_table_download(tb3)
```

The histogram below is a visualization of the individual measurement
rows of A1c Hemoglobin in the eMERGE eIV GRU data, expressed as
percentage of overall measurements.

``` r
ggplot(a1c_table, aes(x = value_as_number)) +
  geom_histogram(aes(y = after_stat(count/sum(count))), color = 'black', fill = 'gray', binwidth = 0.25) + 
  theme_light() +
  scale_y_continuous(labels = scales::percent, limits = c(0,0.20)) +
  labs(x = "Hemoglobin A1c", y = "Percent of values (%)", title = "Histogram of eMERGE eIV GRU Data for A1c Measurements")
```

![](eMERGE_eIV_OMOP_Blogpost_gfm_files/figure-commonmark/unnamed-chunk-6-1.png)

#### Links to the Data in this Blogpost

Data in this blog post can be found on
[DUOS](https://duos.org/dataset/DUOS-006459) and on the [AnVIL Terra
Data
Repository](https://data.terra.bio/snapshots/6412921a-6f41-4efa-9c70-f5d23f1a346a).
Access to the data depends on your individual credentials as a user.
