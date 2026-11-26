# Kenya Infectious Disease Surveillance Dashboard

**An interactive epidemiological surveillance and public health decision-support platform built with R Shiny.**

## Live Application

**Explore the interactive dashboard:**

[![Launch Dashboard](https://img.shields.io/badge/Launch-Live%20Dashboard-orange?style=for-the-badge&logo=shiny)](https://enochosen.shinyapps.io/kenya-infectious-disease-surveillance/)

🔗 **Live URL:** https://enochosen.shinyapps.io/kenya-infectious-disease-surveillance/

[![R](https://img.shields.io/badge/R-4.6%2B-276DC3?logo=r&logoColor=white)](https://www.r-project.org/)
[![Shiny](https://img.shields.io/badge/Framework-R%20Shiny-blue)](https://shiny.posit.co/)
[![Dashboard](https://img.shields.io/badge/Application-Interactive%20Dashboard-orange)](https://www.shinyapps.io/)
[![Status](https://img.shields.io/badge/Status-Active-success)]()
[![Developer](https://img.shields.io/badge/Developed%20by-DataQuest%20Solutions-14213D)](https://www.dataquestsolutions.co.ke/)

---

## 1. Project Overview

The **Kenya Infectious Disease Surveillance Dashboard** is an interactive public health analytics application developed using R Shiny to support the exploration, monitoring and interpretation of infectious disease surveillance data across geographical locations and epidemiological periods.

The platform transforms surveillance records into actionable epidemiological insights through interactive visualizations, descriptive analytics, geographical comparisons, disease-specific trend analysis and alert-level monitoring.

It provides an integrated analytical environment for examining disease occurrence, temporal patterns, geographical distribution, reported mortality, recoveries and active cases.

The dashboard is designed to demonstrate how statistical computing, epidemiological methods and interactive data visualization can be integrated to strengthen disease surveillance, support evidence-informed public health planning and improve the accessibility of surveillance information.

## 2. Project Objectives

The primary objectives are to:

- Monitor infectious disease trends across surveillance periods.
- Examine the geographical distribution of reported cases across counties and sub-counties.
- Compare disease burden across different infectious diseases.
- Assess reported mortality, recoveries and active case patterns.
- Identify geographical areas and diseases associated with elevated recorded alert levels.
- Explore temporal variations in disease incidence and mortality indicators.
- Provide interactive data exploration and downloadable analytical datasets.
- Demonstrate the application of R Shiny in epidemiological surveillance and public health decision support.

## 3. Dashboard Modules

The application is organized into analytical modules that address different dimensions of infectious disease surveillance.

### 3.1 Surveillance Overview

Provides a high-level summary of the selected surveillance data.

Key indicators include:

- Total reported new cases.
- Total reported deaths.
- Total reported recoveries.
- Active cases at the latest selected surveillance period.
- Distribution of reported cases by disease.
- Distribution of disease burden across counties.
- Surveillance alert-level summaries.

### 3.2 Disease Trends

Supports the investigation of temporal patterns in infectious disease occurrence.

Analytical features include:

- Weekly reported case trends.
- Monthly case distributions.
- Disease-specific temporal patterns.
- Comparisons of disease trends across surveillance periods.
- Incidence indicator trends.
- Identification of periods with elevated reported case counts.

### 3.3 Geographical Analysis

Examines the spatial distribution of infectious disease surveillance indicators across administrative geographical units.

Features include:

- County-level case comparisons.
- Sub-county disease distribution.
- Identification of counties with higher reported case counts.
- County-level incidence comparisons.
- Geographical disease burden summaries.
- Comparisons of disease occurrence across locations.

### 3.4 Disease Profile

Provides disease-specific analytical summaries.

Users can explore:

- Reported cases by disease.
- Weekly and monthly disease trends.
- Disease-specific incidence indicators.
- Distribution of diseases across counties.
- Comparisons of disease burden over time.

### 3.5 Clinical Outcomes

Explores reported disease outcomes and epidemiological indicators.

Key variables include:

- Deaths.
- Recoveries.
- Active cases at the end of the surveillance week.
- Disease-specific mortality patterns.
- Comparisons of reported outcomes across diseases.

### 3.6 Alert Monitoring

Supports the examination of recorded surveillance alert levels.

Features include:

- Alert-level distribution.
- Alert levels across diseases.
- Geographical distribution of recorded alert levels.
- Comparisons of alert classifications across surveillance periods.

Alert classifications are presented as recorded in the supplied dataset. The dashboard should not be interpreted as an official outbreak declaration or automated public health alerting system.

### 3.7 Data Explorer

Provides an interactive environment for examining the underlying surveillance records.

Features include:

- Interactive data tables.
- Filtering of surveillance records.
- Examination of individual variables.
- Export of filtered records to CSV.

### 3.8 About DataQuest Solutions

Provides information about the project, its development and the organization behind the application.

---

## 4. Interactive Filtering

The dashboard supports dynamic filtering to facilitate focused epidemiological investigations.

Available filtering dimensions include:

| Filter | Description |
|---|---|
| Year | Select the surveillance year. |
| Date range | Examine a specific surveillance period. |
| County | Restrict analysis to selected counties. |
| Sub-county | Explore surveillance records within selected sub-counties. |
| Disease | Investigate specific infectious diseases. |
| Alert level | Examine records by their recorded alert classification. |

The analytical outputs update according to the selected filters, allowing users to investigate disease patterns at different geographical and temporal levels.

## 5. Dataset Description

The dashboard uses the following dataset:

`kenya_infectious_disease_surveillance_synthetic.csv`

The dataset contains **58,240 observations and 17 variables**.

### Dataset variables

| Variable | Description |
|---|---|
| `week_start` | Starting date of the epidemiological surveillance week. |
| `year` | Surveillance year. |
| `epi_week` | Epidemiological week number. |
| `month` | Month associated with the surveillance record. |
| `month_number` | Numerical representation of the month. |
| `county` | County associated with the record. |
| `sub_county` | Sub-county associated with the record. |
| `disease` | Infectious disease category. |
| `population_at_risk` | Population denominator associated with the surveillance record. |
| `new_cases` | Newly reported cases during the surveillance period. |
| `deaths` | Reported deaths. |
| `recoveries` | Reported recoveries. |
| `active_cases_end_of_week` | Active cases recorded at the end of the surveillance week. |
| `incidence_per_100k` | Reported incidence indicator per 100,000 population. |
| `mortality_per_100k` | Reported mortality indicator per 100,000 population. |
| `alert_level` | Recorded surveillance alert classification. |
| `data_type` | Data classification field. |

### Data considerations

The dataset contains geographical, temporal and disease-specific surveillance records.

Before using the dashboard outputs for operational public health decisions, users should verify:

- The original source and provenance of the dataset.
- The completeness and validity of surveillance records.
- The consistency of geographical classifications.
- The definitions and calculation methods used for epidemiological indicators.
- The population denominators and their appropriate aggregation levels.
- The handling of missing observations and duplicate records.
- The meaning and interpretation of recorded alert classifications.

The presence of a surveillance record does not necessarily establish a confirmed outbreak.

## 6. Technology Stack

The application uses the R statistical computing ecosystem and interactive visualization technologies.

| Technology | Application |
|---|---|
| R | Statistical computing and data processing. |
| Shiny | Interactive web application framework. |
| shinydashboard | Dashboard layout and navigation. |
| ggplot2 | Statistical graphics and visualization. |
| plotly | Interactive charts and graphical exploration. |
| dplyr | Data manipulation and transformation. |
| tidyr | Data restructuring. |
| DT | Interactive data tables. |
| lubridate | Date and time processing. |
| readr | Data import and reading. |
| scales | Visualization scales and formatting. |
| stringr | Text processing. |

## 7. Project Structure

The repository is organized around the Shiny application and its supporting dataset.

```text
kenya-infectious-disease-surveillance-dashboard/
│
├── app.R
│
├── kenya_infectious_disease_surveillance_synthetic.csv
│
├── README.md
│
└── .gitignore
```

### File descriptions

- `app.R`: Main application file containing the dashboard interface, server logic, data processing and visualizations.
- `kenya_infectious_disease_surveillance_synthetic.csv`: Dataset used by the dashboard.
- `README.md`: Project documentation.
- `.gitignore`: Specifies files and directories excluded from Git tracking.

## 8. Installation and Local Deployment

### Prerequisites

Ensure that the following are installed:

- R (4.6 or compatible version).
- RStudio Desktop (recommended).
- Git (optional, for version control and collaboration).

### Step 1: Clone the repository

Open your terminal and execute:

```bash
git clone https://github.com/Biosticianenoch/kenya-infectious-disease-surveillance-dashboard.git
```

### Step 2: Navigate to the project directory

```bash
cd kenya-infectious-disease-surveillance-dashboard
```

### Step 3: Install dependencies

Open R or RStudio and execute:

```r
install.packages(c(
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
))
```

### Step 4: Launch the application

From the project directory, execute:

```r
shiny::runApp()
```

Alternatively, open `app.R` in RStudio and click **Run App**.

The application will launch in your default web browser or RStudio viewer.

## 9. Deployment

The dashboard is designed for deployment through [shinyapps.io](https://www.shinyapps.io/).

Deployment can be performed using the `rsconnect` package.

```r
install.packages("rsconnect")

rsconnect::deployApp(
  appDir = getwd(),
  appName = "kenya-infectious-disease-surveillance",
  appTitle = "Kenya Infectious Disease Surveillance Dashboard"
)
```

Ensure that the project directory contains all required application files and datasets before deployment.

Application credentials should be configured securely and must never be committed to the GitHub repository.

## 10. Analytical and Epidemiological Applications

The dashboard demonstrates the practical application of data science in public health surveillance.

Potential applications include:

1. **Disease surveillance:** Monitoring reported infectious disease occurrence over time.
2. **Epidemiological trend analysis:** Exploring weekly and monthly variations in disease occurrence.
3. **Geographical epidemiology:** Comparing disease burden across administrative locations.
4. **Public health monitoring:** Examining reported deaths, recoveries and active cases.
5. **Surveillance intelligence:** Exploring recorded alert classifications.
6. **Evidence-informed planning:** Supporting the identification of geographical and temporal patterns that warrant further investigation.
7. **Research and training:** Providing an interactive environment for epidemiological data exploration and demonstration.

The dashboard is an analytical and decision-support tool. It does not replace field investigations, laboratory confirmation, official surveillance reporting or professional public health judgment.

## 11. Data Governance and Limitations

Responsible interpretation of surveillance data is essential.

The following considerations apply:

- Dataset provenance should be established before the results are used as evidence about actual disease occurrence in Kenya.
- The dashboard does not independently verify reported cases or laboratory-confirmed diagnoses.
- Observed case counts are not necessarily equivalent to true disease incidence.
- Missing or incomplete reporting may affect geographical and temporal comparisons.
- Population denominators must be appropriate for the geographical and temporal level of analysis.
- Aggregated incidence and mortality estimates require appropriate denominator handling and should not be calculated by simply averaging rates across records.
- Active cases represent a point-in-time measure and should be interpreted separately from cumulative totals.
- Recorded alert levels should not be treated as automatically generated outbreak thresholds.
- The dashboard is not a clinical diagnostic tool or a substitute for official public health surveillance systems.

For production public health use, additional validation, documentation, access controls, data protection procedures and appropriate governance arrangements are required.

## 12. Future Development

Potential enhancements include:

- Interactive geographical maps of counties and sub-counties.
- Advanced spatial epidemiological analysis.
- Automated outbreak signal detection.
- Statistical anomaly detection.
- Time-series forecasting of infectious disease trends.
- Disease-specific risk modelling.
- Integration with authorized surveillance data sources and APIs.
- Automated surveillance reporting.
- Role-based access control.
- Enhanced data quality monitoring.
- Population-weighted national and regional epidemiological indicators.

These enhancements would extend the platform from descriptive surveillance analytics towards a more comprehensive public health intelligence environment.

## 13. Project Information

| Attribute | Details |
|---|---|
| Project | Kenya Infectious Disease Surveillance Dashboard |
| Category | Public Health Data Science / Epidemiological Surveillance |
| Framework | R Shiny |
| Programming Language | R |
| Observations | 58,240 |
| Variables | 17 |
| Developer | Enock Bereka |
| Organization | DataQuest Solutions |
| Repository | GitHub |
| Deployment Platform | shinyapps.io |

## 14. About the Developer

**Enock Bereka – Data Scientist**

Enock Bereka is a Health Data Scientist with a background in Epidemiology and Biostatistics, specializing in the application of statistical computing, data science and analytical technologies to public health and research challenges.

His work focuses on transforming complex datasets into meaningful insights that support research, public health decision-making and organizational performance.

Areas of specialization include:

- Health Data Science.
- Epidemiology and Biostatistics.
- Statistical Modelling.
- Machine Learning and Predictive Analytics.
- Bayesian Statistical Analysis.
- Infectious Disease Surveillance.
- Time Series Analysis.
- Spatial Epidemiology.
- Data Visualization and Business Intelligence.
- R Shiny and Python Application Development.

### Connect with Enock

- **GitHub:** https://github.com/Biosticianenoch
- **LinkedIn:** https://www.linkedin.com/in/enock-bereka/
- **Website:** https://www.dataquestsolutions.co.ke/

## 15. About DataQuest Solutions

**DataQuest Solutions** is a data science, analytics and technology enterprise based in Kakamega, Kenya.

The organization focuses on helping individuals, researchers, businesses and institutions unlock the value of data through analytical solutions, training, research support and technology development.

Its areas of work include:

- Data Science and Statistical Analysis.
- Epidemiological and Public Health Analytics.
- Machine Learning and Artificial Intelligence.
- Business Intelligence and Interactive Dashboards.
- Research Data Management and Analysis.
- GIS and Spatial Analytics.
- Data Science Training and Capacity Building.
- Web Application Development.

**Our vision:** To build DataQuest Solutions into a data, AI and technology hub before 2030.

**Our philosophy:**

*I Teach. I Analyze. I Empower Decisions.*

Website: https://www.dataquestsolutions.co.ke/

---

## 16. Acknowledgement

This project demonstrates the use of modern statistical computing and interactive application development in exploring infectious disease surveillance data.

It is intended to contribute to the growing application of data science, epidemiology and digital technologies in public health research, surveillance and decision support.

**Developed by Enock Bereka | DataQuest Solutions**

*Turning data into insights. Empowering decisions through analytics.*
