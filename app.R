## KENYA INFECTIOUS DISEASE SURVEILLANCE DASHBOARD
## Developed by Enock Bereka | DataQuest Solutions


## 1. Load required packages

suppressPackageStartupMessages({
  
  library(shiny)
  library(shinydashboard)
  library(DT)
  library(dplyr)
  library(tidyr)
  library(ggplot2)
  library(plotly)
  library(lubridate)
  library(scales)
  library(readr)
  library(stringr)
  
})

## 2. Check package availability

required_packages <- c(
  "shiny",
  "shinydashboard",
  "DT",
  "dplyr",
  "tidyr",
  "ggplot2",
  "plotly",
  "lubridate",
  "scales",
  "readr",
  "stringr"
)

missing_packages <- required_packages[
  !vapply(
    required_packages,
    requireNamespace,
    logical(1),
    quietly = TRUE
  )
]

if (length(missing_packages) > 0) {
  stop(
    paste(
      "The following packages are missing:",
      paste(missing_packages, collapse = ", "),
      ". Install them manually before running the dashboard."
    )
  )
}


## 2. Load surveillance dataset

DATA_FILE <- "kenya_infectious_disease_surveillance_synthetic.csv"

if (!file.exists(DATA_FILE)) {
  stop(
    paste(
      "Dataset not found:",
      DATA_FILE,
      "| Current directory:",
      getwd()
    )
  )
}

surveillance_data <- readr::read_csv(
  DATA_FILE,
  show_col_types = FALSE
)

## 3. Validate required variables

required_columns <- c(
  "week_start",
  "year",
  "epi_week",
  "month",
  "month_number",
  "county",
  "sub_county",
  "disease",
  "population_at_risk",
  "new_cases",
  "deaths",
  "recoveries",
  "active_cases_end_of_week",
  "incidence_per_100k",
  "mortality_per_100k",
  "alert_level",
  "data_type"
)

missing_columns <- setdiff(
  required_columns,
  names(surveillance_data)
)

if (length(missing_columns) > 0) {
  stop(
    paste(
      "Missing required columns:",
      paste(missing_columns, collapse = ", ")
    )
  )
}

## 4. Prepare dataset

surveillance_data <- surveillance_data |>
  dplyr::mutate(
    week_start = as.Date(week_start),
    year = as.integer(year),
    epi_week = as.integer(epi_week),
    month_number = as.integer(month_number),
    new_cases = as.numeric(new_cases),
    deaths = as.numeric(deaths),
    recoveries = as.numeric(recoveries),
    active_cases_end_of_week = as.numeric(
      active_cases_end_of_week
    ),
    population_at_risk = as.numeric(population_at_risk),
    incidence_per_100k = as.numeric(incidence_per_100k),
    mortality_per_100k = as.numeric(mortality_per_100k)
  )

## 5. Filter choices

county_choices <- sort(
  unique(stats::na.omit(surveillance_data$county))
)

subcounty_choices <- sort(
  unique(stats::na.omit(surveillance_data$sub_county))
)

disease_choices <- sort(
  unique(stats::na.omit(surveillance_data$disease))
)

alert_choices <- sort(
  unique(stats::na.omit(surveillance_data$alert_level))
)

year_choices <- sort(
  unique(stats::na.omit(surveillance_data$year))
)

date_min <- min(surveillance_data$week_start, na.rm = TRUE)
date_max <- max(surveillance_data$week_start, na.rm = TRUE)

## 6. User interface

ui <- dashboardPage(
  skin = "blue",
  
  dashboardHeader(
    title = "Disease Surveillance",
    titleWidth = 280
  ),
  
  dashboardSidebar(
    width = 280,
    
    sidebarMenu(
      id = "tabs",
      
      menuItem(
        "Surveillance Overview",
        tabName = "overview",
        icon = icon("dashboard")
      ),
      
      menuItem(
        "Disease Trends",
        tabName = "trends",
        icon = icon("line-chart")
      ),
      
      menuItem(
        "Geographical Analysis",
        tabName = "geography",
        icon = icon("map-marker")
      ),
      
      menuItem(
        "Disease Profile",
        tabName = "disease",
        icon = icon("heartbeat")
      ),
      
      menuItem(
        "Clinical Outcomes",
        tabName = "outcomes",
        icon = icon("hospital")
      ),
      
      menuItem(
        "Alert Monitoring",
        tabName = "alerts",
        icon = icon("exclamation-triangle")
      ),
      
      menuItem(
        "Data Explorer",
        tabName = "explorer",
        icon = icon("table")
      ),
      
      menuItem(
        "About",
        tabName = "about",
        icon = icon("info-circle")
      )
    ),
    
    hr(),
    
    h4(
      "SURVEILLANCE FILTERS",
      style = "padding-left: 15px; color: white;"
    ),
    
    selectInput(
      "year",
      "Surveillance Year",
      choices = c("All", year_choices),
      selected = "All"
    ),
    
    dateRangeInput(
      "date_range",
      "Surveillance Period",
      start = date_min,
      end = date_max,
      min = date_min,
      max = date_max,
      format = "yyyy-mm-dd"
    ),
    
    selectInput(
      "county",
      "County",
      choices = c("All", county_choices),
      selected = "All"
    ),
    
    selectInput(
      "sub_county",
      "Sub-County",
      choices = c("All", subcounty_choices),
      selected = "All"
    ),
    
    selectInput(
      "disease",
      "Disease",
      choices = c("All", disease_choices),
      selected = "All"
    ),
    
    selectInput(
      "alert_level",
      "Alert Level",
      choices = c("All", alert_choices),
      selected = "All"
    ),
    
    actionButton(
      "reset_filters",
      "Reset All Filters",
      icon = icon("refresh"),
      class = "btn-warning",
      width = "90%"
    ),
    
    hr(),
    
    div(
      style = "padding: 10px; color: #dce4ec; font-size: 12px;",
      strong("DataQuest Solutions"),
      br(),
      "Health Data Science | Epidemiology | Biostatistics"
    )
  ),
  
  dashboardBody(
    
    tags$head(
      tags$style(
        HTML("
          .content-wrapper, .right-side {
            background-color: #f4f6f9;
          }

          .main-header .logo {
            font-weight: bold;
          }

          .small-box {
            border-radius: 7px;
          }

          .box {
            border-radius: 7px;
          }

          .dashboard-title {
            font-size: 23px;
            font-weight: bold;
            color: #142c4e;
          }

          .dashboard-subtitle {
            color: #667085;
            margin-bottom: 18px;
          }

          .section-title {
            color: #142c4e;
            font-weight: bold;
          }
        ")
      )
    ),
    
    tabItems(
      
      ## 7. Overview tab
      
      tabItem(
        tabName = "overview",
        
        fluidRow(
          column(
            12,
            
            h2(
              "Kenya Infectious Disease Surveillance",
              class = "dashboard-title"
            ),
            
            p(
              "National and sub-national epidemiological intelligence dashboard",
              class = "dashboard-subtitle"
            )
          )
        ),
        
        fluidRow(
          valueBoxOutput("total_cases", width = 3),
          valueBoxOutput("total_deaths", width = 3),
          valueBoxOutput("total_recoveries", width = 3),
          valueBoxOutput("active_cases", width = 3)
        ),
        
        fluidRow(
          shinydashboard::box(
            title = "Weekly Disease Surveillance Trends",
            status = "primary",
            solidHeader = TRUE,
            width = 8,
            plotlyOutput("overview_trend", height = 350)
          ),
          
          shinydashboard::box(
            title = "Distribution by Alert Level",
            status = "warning",
            solidHeader = TRUE,
            width = 4,
            plotlyOutput("overview_alerts", height = 350)
          )
        ),
        
        fluidRow(
          shinydashboard::box(
            title = "Top 10 Counties by Reported Cases",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("overview_counties", height = 350)
          ),
          
          shinydashboard::box(
            title = "Disease Burden Distribution",
            status = "success",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("overview_diseases", height = 350)
          )
        )
      ),
      
      ## 8. Disease trends tab
      
      tabItem(
        tabName = "trends",
        
        h2("Temporal Disease Surveillance Analysis"),
        
        fluidRow(
          shinydashboard::box(
            title = "Weekly New Cases",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("weekly_cases", height = 420)
          )
        ),
        
        fluidRow(
          shinydashboard::box(
            title = "Monthly Case Distribution",
            status = "info",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("monthly_cases", height = 350)
          ),
          
          shinydashboard::box(
            title = "Weekly Incidence Rate",
            status = "success",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("incidence_trend", height = 350)
          )
        )
      ),
      
      ## 9. Geographical analysis tab
      
      tabItem(
        tabName = "geography",
        
        h2("Geographical Disease Distribution"),
        
        fluidRow(
          shinydashboard::box(
            title = "Reported Cases by County",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("county_cases", height = 500)
          )
        ),
        
        fluidRow(
          shinydashboard::box(
            title = "Sub-County Case Distribution",
            status = "info",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("subcounty_cases", height = 400)
          ),
          
          shinydashboard::box(
            title = "Incidence Rate by County",
            status = "success",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("county_incidence", height = 400)
          )
        )
      ),
      
      ## 10. Disease profile tab
      
      tabItem(
        tabName = "disease",
        
        h2("Disease-Specific Surveillance Profile"),
        
        fluidRow(
          shinydashboard::box(
            title = "Cases by Disease",
            status = "primary",
            solidHeader = TRUE,
            width = 7,
            plotlyOutput("disease_cases", height = 400)
          ),
          
          shinydashboard::box(
            title = "Disease Distribution",
            status = "success",
            solidHeader = TRUE,
            width = 5,
            plotlyOutput("disease_share", height = 400)
          )
        ),
        
        fluidRow(
          shinydashboard::box(
            title = "Disease-Specific Trends",
            status = "info",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("disease_trends", height = 450)
          )
        )
      ),
      
      ## 11. Clinical outcomes tab
      
      tabItem(
        tabName = "outcomes",
        
        h2("Clinical Outcomes and Disease Burden"),
        
        fluidRow(
          shinydashboard::box(
            title = "Deaths and Recoveries Over Time",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("outcome_trend", height = 400)
          )
        ),
        
        fluidRow(
          shinydashboard::box(
            title = "Mortality Rate by Disease",
            status = "danger",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("mortality_disease", height = 380)
          ),
          
          shinydashboard::box(
            title = "Active Cases by Disease",
            status = "warning",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("active_disease", height = 380)
          )
        )
      ),
      
      ## 12. Alert monitoring tab
      
      tabItem(
        tabName = "alerts",
        
        h2("Public Health Alert Monitoring"),
        
        fluidRow(
          shinydashboard::box(
            title = "Alert Level Distribution",
            status = "warning",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("alert_distribution", height = 380)
          ),
          
          shinydashboard::box(
            title = "Alert Levels by Disease",
            status = "danger",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("alert_disease", height = 380)
          )
        ),
        
        fluidRow(
          shinydashboard::box(
            title = "Alert Levels by County",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            plotlyOutput("alert_county", height = 420)
          )
        )
      ),
      
      ## 13. Data explorer tab
      
      tabItem(
        tabName = "explorer",
        
        h2("Surveillance Data Explorer"),
        
        fluidRow(
          shinydashboard::box(
            title = "Filtered Surveillance Records",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            downloadButton(
              "download_data",
              "Download Filtered Data",
              class = "btn-success"
            ),
            
            br(),
            br(),
            
            DTOutput("surveillance_table")
          )
        )
      ),
      
      ## 14. About tab
      
      tabItem(
        tabName = "about",
        
        h2("About This Dashboard"),
        
        shinydashboard::box(
          title = "Project Overview",
          status = "primary",
          solidHeader = TRUE,
          width = 12,
          
          h3("Kenya Infectious Disease Surveillance Dashboard"),
          
          p(
            "An interactive epidemiological surveillance platform developed using R and Shiny to support exploration, monitoring and analysis of infectious disease surveillance information."
          ),
          
          h4("Analytical capabilities"),
          
          tags$ul(
            tags$li("Descriptive epidemiology"),
            tags$li("Temporal surveillance analysis"),
            tags$li("Geographical disease distribution"),
            tags$li("Disease-specific analysis"),
            tags$li("Clinical outcome monitoring"),
            tags$li("Incidence and mortality rate analysis"),
            tags$li("Public health alert monitoring"),
            tags$li("Interactive data exploration")
          ),
          
          h4("Technology"),
          
          p(
            "R, Shiny, shinydashboard, ggplot2, Plotly, dplyr, DT and other R packages."
          ),
          
          h4("Developer"),
          
          p(strong("Enock Bereka – Data Scientist")),
          
          p("DataQuest Solutions"),
          
          tags$ul(
            tags$li(
              tags$a(
                href = "https://www.dataquestsolutions.co.ke/",
                "DataQuest Solutions Website",
                target = "_blank"
              )
            ),
            
            tags$li(
              tags$a(
                href = "https://github.com/Biosticianenoch",
                "GitHub",
                target = "_blank"
              )
            ),
            
            tags$li(
              tags$a(
                href = "https://www.linkedin.com/in/enock-bereka/",
                "LinkedIn",
                target = "_blank"
              )
            )
          ),
          
          h4("Data interpretation"),
          
          p(
            "Dashboard indicators are calculated from the records available in the selected surveillance period. Users should interpret estimates in consideration of data completeness, reporting practices, case definitions and population denominators."
          )
        )
      )
    )
  )
)

## 15. Server logic

server <- function(input, output, session) {
  
  ## Filtered surveillance records
  
  filtered_data <- reactive({
    
    df <- surveillance_data
    
    if (!is.null(input$year) && input$year != "All") {
      df <- dplyr::filter(
        df,
        year == as.integer(input$year)
      )
    }
    
    if (!is.null(input$date_range)) {
      df <- dplyr::filter(
        df,
        week_start >= input$date_range[1],
        week_start <= input$date_range[2]
      )
    }
    
    if (!is.null(input$county) && input$county != "All") {
      df <- dplyr::filter(
        df,
        county == input$county
      )
    }
    
    if (!is.null(input$sub_county) &&
        input$sub_county != "All") {
      df <- dplyr::filter(
        df,
        sub_county == input$sub_county
      )
    }
    
    if (!is.null(input$disease) && input$disease != "All") {
      df <- dplyr::filter(
        df,
        disease == input$disease
      )
    }
    
    if (!is.null(input$alert_level) &&
        input$alert_level != "All") {
      df <- dplyr::filter(
        df,
        alert_level == input$alert_level
      )
    }
    
    df
  })
  
  ## Reset filters
  
  observeEvent(input$reset_filters, {
    
    updateSelectInput(
      session,
      "year",
      selected = "All"
    )
    
    updateDateRangeInput(
      session,
      "date_range",
      start = date_min,
      end = date_max
    )
    
    updateSelectInput(
      session,
      "county",
      selected = "All"
    )
    
    updateSelectInput(
      session,
      "sub_county",
      selected = "All"
    )
    
    updateSelectInput(
      session,
      "disease",
      selected = "All"
    )
    
    updateSelectInput(
      session,
      "alert_level",
      selected = "All"
    )
  })
  
  ## Helper for empty filtered datasets
  
  check_data <- function(df) {
    validate(
      need(
        nrow(df) > 0,
        "No surveillance records match the selected filters."
      )
    )
  }
  
  ## Overview indicators
  
  output$total_cases <- renderValueBox({
    
    df <- filtered_data()
    total <- sum(df$new_cases, na.rm = TRUE)
    
    valueBox(
      value = scales::comma(total),
      subtitle = "Total New Cases",
      icon = icon("users"),
      color = "blue"
    )
  })
  
  output$total_deaths <- renderValueBox({
    
    df <- filtered_data()
    total <- sum(df$deaths, na.rm = TRUE)
    
    valueBox(
      value = scales::comma(total),
      subtitle = "Reported Deaths",
      icon = icon("heartbeat"),
      color = "red"
    )
  })
  
  output$total_recoveries <- renderValueBox({
    
    df <- filtered_data()
    total <- sum(df$recoveries, na.rm = TRUE)
    
    valueBox(
      value = scales::comma(total),
      subtitle = "Reported Recoveries",
      icon = icon("check-circle"),
      color = "green"
    )
  })
  
  output$active_cases <- renderValueBox({
    
    df <- filtered_data()
    
    check_data(df)
    
    latest_week <- max(df$week_start, na.rm = TRUE)
    
    latest_data <- dplyr::filter(
      df,
      week_start == latest_week
    )
    
    total <- sum(
      latest_data$active_cases_end_of_week,
      na.rm = TRUE
    )
    
    valueBox(
      value = scales::comma(total),
      subtitle = paste(
        "Active Cases at",
        format(latest_week, "%d %b %Y")
      ),
      icon = icon("activity"),
      color = "yellow"
    )
  })
  
  ## Overview weekly trend
  
  output$overview_trend <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(week_start) |>
      dplyr::summarise(
        new_cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(x = week_start, y = new_cases)
    ) +
      geom_line(
        color = "#1f77b4",
        linewidth = 1
      ) +
      geom_point(
        color = "#1f77b4",
        size = 1.5
      ) +
      labs(
        x = "Surveillance Week",
        y = "New Cases"
      ) +
      scale_y_continuous(
        labels = scales::comma
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Overview alert distribution
  
  output$overview_alerts <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::count(alert_level)
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(alert_level, n),
        y = n,
        fill = alert_level
      )
    ) +
      geom_col(show.legend = FALSE) +
      coord_flip() +
      labs(
        x = "Alert Level",
        y = "Number of Records"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Top counties
  
  output$overview_counties <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(county) |>
      dplyr::summarise(
        cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      ) |>
      dplyr::slice_max(
        order_by = cases,
        n = 10
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(county, cases),
        y = cases
      )
    ) +
      geom_col(fill = "#F28C28") +
      coord_flip() +
      labs(
        x = "County",
        y = "New Cases"
      ) +
      scale_y_continuous(
        labels = scales::comma
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Disease distribution
  
  output$overview_diseases <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(disease) |>
      dplyr::summarise(
        cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      ) |>
      dplyr::arrange(dplyr::desc(cases))
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(disease, cases),
        y = cases
      )
    ) +
      geom_col(fill = "#183B63") +
      coord_flip() +
      labs(
        x = "Disease",
        y = "New Cases"
      ) +
      scale_y_continuous(
        labels = scales::comma
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Weekly cases
  
  output$weekly_cases <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(
        week_start,
        disease
      ) |>
      dplyr::summarise(
        new_cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = week_start,
        y = new_cases,
        color = disease
      )
    ) +
      geom_line(linewidth = 0.9) +
      labs(
        x = "Week",
        y = "New Cases",
        color = "Disease"
      ) +
      scale_y_continuous(
        labels = scales::comma
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Monthly cases
  
  output$monthly_cases <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::mutate(
        month_date = lubridate::floor_date(
          week_start,
          unit = "month"
        )
      ) |>
      dplyr::group_by(month_date) |>
      dplyr::summarise(
        cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = month_date,
        y = cases
      )
    ) +
      geom_col(fill = "#183B63") +
      labs(
        x = "Month",
        y = "New Cases"
      ) +
      scale_y_continuous(
        labels = scales::comma
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Incidence trend
  
  output$incidence_trend <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(week_start) |>
      dplyr::summarise(
        mean_incidence = mean(
          incidence_per_100k,
          na.rm = TRUE
        ),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = week_start,
        y = mean_incidence
      )
    ) +
      geom_line(
        color = "#159D82",
        linewidth = 1
      ) +
      labs(
        x = "Week",
        y = "Mean Incidence per 100,000"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## County cases
  
  output$county_cases <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(county) |>
      dplyr::summarise(
        cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      ) |>
      dplyr::arrange(cases)
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(county, cases),
        y = cases
      )
    ) +
      geom_col(fill = "#183B63") +
      coord_flip() +
      labs(
        x = "County",
        y = "New Cases"
      ) +
      scale_y_continuous(
        labels = scales::comma
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Sub-county cases
  
  output$subcounty_cases <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(sub_county) |>
      dplyr::summarise(
        cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      ) |>
      dplyr::slice_max(
        order_by = cases,
        n = 15
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(sub_county, cases),
        y = cases
      )
    ) +
      geom_col(fill = "#F28C28") +
      coord_flip() +
      labs(
        x = "Sub-County",
        y = "New Cases"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## County incidence
  
  output$county_incidence <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(county) |>
      dplyr::summarise(
        incidence = mean(
          incidence_per_100k,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) |>
      dplyr::slice_max(
        order_by = incidence,
        n = 15
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(county, incidence),
        y = incidence
      )
    ) +
      geom_col(fill = "#159D82") +
      coord_flip() +
      labs(
        x = "County",
        y = "Mean Incidence per 100,000"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Disease cases
  
  output$disease_cases <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(disease) |>
      dplyr::summarise(
        cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(disease, cases),
        y = cases
      )
    ) +
      geom_col(fill = "#183B63") +
      coord_flip() +
      labs(
        x = "Disease",
        y = "New Cases"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Disease share
  
  output$disease_share <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(disease) |>
      dplyr::summarise(
        cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = "",
        y = cases,
        fill = disease
      )
    ) +
      geom_col(width = 1) +
      coord_polar(theta = "y") +
      labs(
        x = NULL,
        y = NULL,
        fill = "Disease"
      ) +
      theme_void()
    
    plotly::ggplotly(p)
  })
  
  ## Disease-specific trends
  
  output$disease_trends <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(
        week_start,
        disease
      ) |>
      dplyr::summarise(
        cases = sum(new_cases, na.rm = TRUE),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = week_start,
        y = cases,
        color = disease
      )
    ) +
      geom_line(linewidth = 0.9) +
      labs(
        x = "Week",
        y = "New Cases",
        color = "Disease"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Deaths and recoveries
  
  output$outcome_trend <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(week_start) |>
      dplyr::summarise(
        Deaths = sum(deaths, na.rm = TRUE),
        Recoveries = sum(recoveries, na.rm = TRUE),
        .groups = "drop"
      ) |>
      tidyr::pivot_longer(
        cols = c(Deaths, Recoveries),
        names_to = "Outcome",
        values_to = "Count"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = week_start,
        y = Count,
        color = Outcome
      )
    ) +
      geom_line(linewidth = 1) +
      labs(
        x = "Week",
        y = "Number of Outcomes",
        color = "Outcome"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Mortality by disease
  
  output$mortality_disease <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::group_by(disease) |>
      dplyr::summarise(
        mortality = mean(
          mortality_per_100k,
          na.rm = TRUE
        ),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(disease, mortality),
        y = mortality
      )
    ) +
      geom_col(fill = "#C0392B") +
      coord_flip() +
      labs(
        x = "Disease",
        y = "Mean Mortality per 100,000"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Active cases by disease
  
  output$active_disease <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    latest_week <- max(df$week_start, na.rm = TRUE)
    
    plot_data <- df |>
      dplyr::filter(week_start == latest_week) |>
      dplyr::group_by(disease) |>
      dplyr::summarise(
        active_cases = sum(
          active_cases_end_of_week,
          na.rm = TRUE
        ),
        .groups = "drop"
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(disease, active_cases),
        y = active_cases
      )
    ) +
      geom_col(fill = "#F39C12") +
      coord_flip() +
      labs(
        x = "Disease",
        y = "Active Cases"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Alert distribution
  
  output$alert_distribution <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::count(alert_level)
    
    p <- ggplot(
      plot_data,
      aes(
        x = reorder(alert_level, n),
        y = n,
        fill = alert_level
      )
    ) +
      geom_col(show.legend = FALSE) +
      coord_flip() +
      labs(
        x = "Alert Level",
        y = "Number of Records"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Alert levels by disease
  
  output$alert_disease <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::count(
        disease,
        alert_level
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = disease,
        y = n,
        fill = alert_level
      )
    ) +
      geom_col() +
      coord_flip() +
      labs(
        x = "Disease",
        y = "Number of Records",
        fill = "Alert Level"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Alert levels by county
  
  output$alert_county <- renderPlotly({
    
    df <- filtered_data()
    check_data(df)
    
    plot_data <- df |>
      dplyr::count(
        county,
        alert_level
      )
    
    p <- ggplot(
      plot_data,
      aes(
        x = county,
        y = n,
        fill = alert_level
      )
    ) +
      geom_col() +
      coord_flip() +
      labs(
        x = "County",
        y = "Number of Records",
        fill = "Alert Level"
      ) +
      theme_minimal()
    
    plotly::ggplotly(p)
  })
  
  ## Interactive data table
  
  output$surveillance_table <- DT::renderDT({
    
    df <- filtered_data()
    check_data(df)
    
    DT::datatable(
      df,
      filter = "top",
      rownames = FALSE,
      extensions = "Buttons",
      options = list(
        pageLength = 15,
        scrollX = TRUE,
        dom = "Bfrtip",
        buttons = c(
          "copy",
          "csv",
          "excel"
        )
      )
    )
  })
  
  ## Download filtered data
  
  output$download_data <- downloadHandler(
    
    filename = function() {
      paste0(
        "kenya_surveillance_data_",
        Sys.Date(),
        ".csv"
      )
    },
    
    content = function(file) {
      
      readr::write_csv(
        filtered_data(),
        file
      )
    }
  )
}

## 16. Run application

shinyApp(
  ui = ui,
  server = server
)
