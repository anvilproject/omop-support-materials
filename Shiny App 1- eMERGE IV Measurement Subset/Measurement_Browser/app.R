#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

require(shiny)
require(DT)
require(dplyr)
require(bigrquery)
require(ggplot2)

# Define UI for application 
ui <- fluidPage(

    # Application title
    titlePanel("eMERGE IV Numeric Measurements"),
    fluidRow(
      column(6,
             helpText("Please select a measurement to plot:"),
             DTOutput("measurement_table"),
             helpText("Note: These are only a selection of OMOP measurement concepts where >50% of rows have a value as number."),
             checkboxInput("log_y", "Log10 y axis", FALSE)
      ),
      column(6,
             plotOutput("distPlot")
      )

    )
)

# Define server logic required to draw a histogram
server <- function(input, output) {
  
  app_concepts <- read.csv("app_measure_concepts.csv")
  unit_concepts <- read.csv("unit_concepts.csv")
  
  billing_group <- Sys.getenv('GOOGLE_PROJECT')

  measure_counts <-  bq_table_download(bq_project_query(billing_group,
    "SELECT measurement_concept_id as concept_id, count(distinct person_id) as n_persons, count(*) as n_rows
    FROM `datarepo-a00fc2b1.ANVIL_eMERGE_IV_GRU_R1_20261105_ANV6_202611051908.measurement`  
    group by measurement_concept_id"))
  
  app_table <- measure_counts |> 
    inner_join(app_concepts) |> select(concept_id, concept_name, n_persons, n_rows) |> 
    arrange(-n_persons)

  
  output$measurement_table <- renderDT( 
    datatable(app_table , 
              selection = "single",
              #Multiple selection mode works, too, but it is a little finicky
              # with the reactive+bigquery approach.
              #selection = "multiple", 
              rownames=F,
              options=list(columnDefs = list(list(visible=FALSE, targets=0)))
              )
  )
  
  selected_measurement_id <- reactive({
    req(input$measurement_table_rows_selected)
    app_table[input$measurement_table_rows_selected,][["concept_id"]]
  })
  
  output$ids = reactive({selected_measurement_id()})
  
  selected_measurement_name <- reactive({
    req(input$measurement_table_rows_selected)
    app_table[input$measurement_table_rows_selected,"concept_name"]
  })

  billing_group <- Sys.getenv('GOOGLE_PROJECT')

  my_measurements <- reactive({
    bq_table_download(bq_project_query(billing_group, sprintf(
      "SELECT measurement_concept_id as concept_id, 
        cast(value_as_number as numeric) as value_as_number, 
        cast(unit_concept_id as numeric) as unit_concept_id
      FROM `datarepo-a00fc2b1.ANVIL_eMERGE_IV_GRU_R1_20261105_ANV6_202611051908.measurement`  
      where measurement_concept_id in (%s)"
      , paste0(selected_measurement_id(), collapse=", ")))) |> 
      inner_join(app_concepts) |> left_join(unit_concepts)
  })
  
    output$distPlot <- renderPlot({
      my_plot = ggplot(my_measurements() , 
             aes(x=unit_concept_name, y=value_as_number, fill=as.factor(concept_name))) + geom_boxplot() + 
        ggtitle("Distributions of Measurements by unit") +
        theme(axis.text.x = element_text(angle = 90, hjust = 1)) 
      if(input$log_y){
        my_plot = my_plot + scale_y_log10(guide = "axis_logticks")
      }
      my_plot
    })
}

# Run the application 
shinyApp(ui = ui, server = server)
