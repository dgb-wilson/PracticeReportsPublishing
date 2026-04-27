MakeOutputFolders <- function(Params){
  
  dir.create(Params$ReportOutput, showWarnings=FALSE, recursive=TRUE)
  PHNs <- list.files(Params$InputFolder)
  
  for (i in PHNs){
    dir.create(file.path(Params$ReportOutput, i), 
               recursive=TRUE, 
               showWarnings=FALSE)
    
  }
}