LoadReportElements <- function(params=Params){
  
  out <- list(MasterElements = readxl::read_xlsx(params$ElementsFile, sheet="Masters"),
              ChartElements = readxl::read_xlsx(params$ElementsFile, sheet="Charts"),
              TextElements = readxl::read_xlsx(params$ElementsFile, sheet="Texts"))
  
  return(out)
  
}