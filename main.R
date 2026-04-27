# Creates practice reports using a slide master PowerPoint template
# Dan Wilson

# Load necessary packages
library(dplyr)
library(ggplot2)
library(rvg)
library(officer)
library(readxl)
library(stringr)
library(DBI)
library(glue)
library(flextable)

# Define parameters for reading and writing templates and reports.
Params <- list(
  TemplateFile = "./Template/PracticeReportTemplate.pptx",
  InputFolder = "../PracticeReportsCharts/Output",
  ReportOutput = "./Reports",
  ElementsFile = "./Template/ReportElements.xlsx"
)



# Source all the functions that are in the R folder
sourceR <- function(folder) lapply(list.files(folder, pattern=".*R$"), 
                                   function(x) source(file.path(folder, x)))
lapply(c("R", "R/General", "R/PublishingFunctions"), sourceR)


# Makes folders to store the Reports
MakeOutputFolders(Params)

PracticeTable <- GetPracticeTable(Params)

Elements <- LoadReportElements(Params)

CreateAllPracticeReports(PracticeTable, 
                         Elements, 
                         Params)