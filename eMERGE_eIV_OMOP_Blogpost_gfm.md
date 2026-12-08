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
require(gt)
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
  gt()
```

<div id="jgtyklyqxc" style="padding-left:0px;padding-right:0px;padding-top:10px;padding-bottom:10px;overflow-x:auto;overflow-y:auto;width:auto;height:auto;">
<style>#jgtyklyqxc table {
  font-family: system-ui, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif, 'Apple Color Emoji', 'Segoe UI Emoji', 'Segoe UI Symbol', 'Noto Color Emoji';
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}
&#10;#jgtyklyqxc thead, #jgtyklyqxc tbody, #jgtyklyqxc tfoot, #jgtyklyqxc tr, #jgtyklyqxc td, #jgtyklyqxc th {
  border-style: none;
}
&#10;#jgtyklyqxc p {
  margin: 0;
  padding: 0;
}
&#10;#jgtyklyqxc .gt_table {
  display: table;
  border-collapse: collapse;
  line-height: normal;
  margin-left: auto;
  margin-right: auto;
  color: #333333;
  font-size: 16px;
  font-weight: normal;
  font-style: normal;
  background-color: #FFFFFF;
  width: auto;
  border-top-style: solid;
  border-top-width: 2px;
  border-top-color: #A8A8A8;
  border-right-style: none;
  border-right-width: 2px;
  border-right-color: #D3D3D3;
  border-bottom-style: solid;
  border-bottom-width: 2px;
  border-bottom-color: #A8A8A8;
  border-left-style: none;
  border-left-width: 2px;
  border-left-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_caption {
  padding-top: 4px;
  padding-bottom: 4px;
}
&#10;#jgtyklyqxc .gt_title {
  color: #333333;
  font-size: 125%;
  font-weight: initial;
  padding-top: 4px;
  padding-bottom: 4px;
  padding-left: 5px;
  padding-right: 5px;
  border-bottom-color: #FFFFFF;
  border-bottom-width: 0;
}
&#10;#jgtyklyqxc .gt_subtitle {
  color: #333333;
  font-size: 85%;
  font-weight: initial;
  padding-top: 3px;
  padding-bottom: 5px;
  padding-left: 5px;
  padding-right: 5px;
  border-top-color: #FFFFFF;
  border-top-width: 0;
}
&#10;#jgtyklyqxc .gt_heading {
  background-color: #FFFFFF;
  text-align: center;
  border-bottom-color: #FFFFFF;
  border-left-style: none;
  border-left-width: 1px;
  border-left-color: #D3D3D3;
  border-right-style: none;
  border-right-width: 1px;
  border-right-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_bottom_border {
  border-bottom-style: solid;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_col_headings {
  border-top-style: solid;
  border-top-width: 2px;
  border-top-color: #D3D3D3;
  border-bottom-style: solid;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
  border-left-style: none;
  border-left-width: 1px;
  border-left-color: #D3D3D3;
  border-right-style: none;
  border-right-width: 1px;
  border-right-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_col_heading {
  color: #333333;
  background-color: #FFFFFF;
  font-size: 100%;
  font-weight: normal;
  text-transform: inherit;
  border-left-style: none;
  border-left-width: 1px;
  border-left-color: #D3D3D3;
  border-right-style: none;
  border-right-width: 1px;
  border-right-color: #D3D3D3;
  vertical-align: bottom;
  padding-top: 5px;
  padding-bottom: 6px;
  padding-left: 5px;
  padding-right: 5px;
  overflow-x: hidden;
}
&#10;#jgtyklyqxc .gt_column_spanner_outer {
  color: #333333;
  background-color: #FFFFFF;
  font-size: 100%;
  font-weight: normal;
  text-transform: inherit;
  padding-top: 0;
  padding-bottom: 0;
  padding-left: 4px;
  padding-right: 4px;
}
&#10;#jgtyklyqxc .gt_column_spanner_outer:first-child {
  padding-left: 0;
}
&#10;#jgtyklyqxc .gt_column_spanner_outer:last-child {
  padding-right: 0;
}
&#10;#jgtyklyqxc .gt_column_spanner {
  border-bottom-style: solid;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
  vertical-align: bottom;
  padding-top: 5px;
  padding-bottom: 5px;
  overflow-x: hidden;
  display: inline-block;
  width: 100%;
}
&#10;#jgtyklyqxc .gt_spanner_row {
  border-bottom-style: hidden;
}
&#10;#jgtyklyqxc .gt_group_heading {
  padding-top: 8px;
  padding-bottom: 8px;
  padding-left: 5px;
  padding-right: 5px;
  color: #333333;
  background-color: #FFFFFF;
  font-size: 100%;
  font-weight: initial;
  text-transform: inherit;
  border-top-style: solid;
  border-top-width: 2px;
  border-top-color: #D3D3D3;
  border-bottom-style: solid;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
  border-left-style: none;
  border-left-width: 1px;
  border-left-color: #D3D3D3;
  border-right-style: none;
  border-right-width: 1px;
  border-right-color: #D3D3D3;
  vertical-align: middle;
  text-align: left;
}
&#10;#jgtyklyqxc .gt_empty_group_heading {
  padding: 0.5px;
  color: #333333;
  background-color: #FFFFFF;
  font-size: 100%;
  font-weight: initial;
  border-top-style: solid;
  border-top-width: 2px;
  border-top-color: #D3D3D3;
  border-bottom-style: solid;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
  vertical-align: middle;
}
&#10;#jgtyklyqxc .gt_from_md > :first-child {
  margin-top: 0;
}
&#10;#jgtyklyqxc .gt_from_md > :last-child {
  margin-bottom: 0;
}
&#10;#jgtyklyqxc .gt_row {
  padding-top: 8px;
  padding-bottom: 8px;
  padding-left: 5px;
  padding-right: 5px;
  margin: 10px;
  border-top-style: solid;
  border-top-width: 1px;
  border-top-color: #D3D3D3;
  border-left-style: none;
  border-left-width: 1px;
  border-left-color: #D3D3D3;
  border-right-style: none;
  border-right-width: 1px;
  border-right-color: #D3D3D3;
  vertical-align: middle;
  overflow-x: hidden;
}
&#10;#jgtyklyqxc .gt_stub {
  color: #333333;
  background-color: #FFFFFF;
  font-size: 100%;
  font-weight: initial;
  text-transform: inherit;
  border-right-style: solid;
  border-right-width: 2px;
  border-right-color: #D3D3D3;
  padding-left: 5px;
  padding-right: 5px;
}
&#10;#jgtyklyqxc .gt_stub_row_group {
  color: #333333;
  background-color: #FFFFFF;
  font-size: 100%;
  font-weight: initial;
  text-transform: inherit;
  border-right-style: solid;
  border-right-width: 2px;
  border-right-color: #D3D3D3;
  padding-left: 5px;
  padding-right: 5px;
  vertical-align: top;
}
&#10;#jgtyklyqxc .gt_row_group_first td {
  border-top-width: 2px;
}
&#10;#jgtyklyqxc .gt_row_group_first th {
  border-top-width: 2px;
}
&#10;#jgtyklyqxc .gt_summary_row {
  color: #333333;
  background-color: #FFFFFF;
  text-transform: inherit;
  padding-top: 8px;
  padding-bottom: 8px;
  padding-left: 5px;
  padding-right: 5px;
}
&#10;#jgtyklyqxc .gt_first_summary_row {
  border-top-style: solid;
  border-top-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_first_summary_row.thick {
  border-top-width: 2px;
}
&#10;#jgtyklyqxc .gt_last_summary_row {
  padding-top: 8px;
  padding-bottom: 8px;
  padding-left: 5px;
  padding-right: 5px;
  border-bottom-style: solid;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_grand_summary_row {
  color: #333333;
  background-color: #FFFFFF;
  text-transform: inherit;
  padding-top: 8px;
  padding-bottom: 8px;
  padding-left: 5px;
  padding-right: 5px;
}
&#10;#jgtyklyqxc .gt_first_grand_summary_row {
  padding-top: 8px;
  padding-bottom: 8px;
  padding-left: 5px;
  padding-right: 5px;
  border-top-style: double;
  border-top-width: 6px;
  border-top-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_last_grand_summary_row_top {
  padding-top: 8px;
  padding-bottom: 8px;
  padding-left: 5px;
  padding-right: 5px;
  border-bottom-style: double;
  border-bottom-width: 6px;
  border-bottom-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_striped {
  background-color: rgba(128, 128, 128, 0.05);
}
&#10;#jgtyklyqxc .gt_table_body {
  border-top-style: solid;
  border-top-width: 2px;
  border-top-color: #D3D3D3;
  border-bottom-style: solid;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_footnotes {
  color: #333333;
  background-color: #FFFFFF;
  border-bottom-style: none;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
  border-left-style: none;
  border-left-width: 2px;
  border-left-color: #D3D3D3;
  border-right-style: none;
  border-right-width: 2px;
  border-right-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_footnote {
  margin: 0px;
  font-size: 90%;
  padding-top: 4px;
  padding-bottom: 4px;
  padding-left: 5px;
  padding-right: 5px;
}
&#10;#jgtyklyqxc .gt_sourcenotes {
  color: #333333;
  background-color: #FFFFFF;
  border-bottom-style: none;
  border-bottom-width: 2px;
  border-bottom-color: #D3D3D3;
  border-left-style: none;
  border-left-width: 2px;
  border-left-color: #D3D3D3;
  border-right-style: none;
  border-right-width: 2px;
  border-right-color: #D3D3D3;
}
&#10;#jgtyklyqxc .gt_sourcenote {
  font-size: 90%;
  padding-top: 4px;
  padding-bottom: 4px;
  padding-left: 5px;
  padding-right: 5px;
}
&#10;#jgtyklyqxc .gt_left {
  text-align: left;
}
&#10;#jgtyklyqxc .gt_center {
  text-align: center;
}
&#10;#jgtyklyqxc .gt_right {
  text-align: right;
  font-variant-numeric: tabular-nums;
}
&#10;#jgtyklyqxc .gt_font_normal {
  font-weight: normal;
}
&#10;#jgtyklyqxc .gt_font_bold {
  font-weight: bold;
}
&#10;#jgtyklyqxc .gt_font_italic {
  font-style: italic;
}
&#10;#jgtyklyqxc .gt_super {
  font-size: 65%;
}
&#10;#jgtyklyqxc .gt_footnote_marks {
  font-size: 75%;
  vertical-align: 0.4em;
  position: initial;
}
&#10;#jgtyklyqxc .gt_asterisk {
  font-size: 100%;
  vertical-align: 0;
}
&#10;#jgtyklyqxc .gt_indent_1 {
  text-indent: 5px;
}
&#10;#jgtyklyqxc .gt_indent_2 {
  text-indent: 10px;
}
&#10;#jgtyklyqxc .gt_indent_3 {
  text-indent: 15px;
}
&#10;#jgtyklyqxc .gt_indent_4 {
  text-indent: 20px;
}
&#10;#jgtyklyqxc .gt_indent_5 {
  text-indent: 25px;
}
&#10;#jgtyklyqxc .katex-display {
  display: inline-flex !important;
  margin-bottom: 0.75em !important;
}
&#10;#jgtyklyqxc div.Reactable > div.rt-table > div.rt-thead > div.rt-tr.rt-tr-group-header > div.rt-th-group:after {
  height: 0px !important;
}
</style>

| measurement_concept_id | n_persons | n_rows | concept_code | concept_name |
|----|----|----|----|----|
| 3004410 | 13579 | 93946 | 4548-4 | Hemoglobin A1c (Glycated) |

</div>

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
