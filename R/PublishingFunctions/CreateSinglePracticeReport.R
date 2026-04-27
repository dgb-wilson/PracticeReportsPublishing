CreateSinglePracticeReport <- function(InputFolder, PHNInputFolder, Elements, Params){
  
  # create empty power point
  ppt <- officer::read_pptx(file.path(Params$TemplateFile))
  
  masterelements <- Elements$MasterElements
  
  # Loop over master slides and create all charts, tables and texts for each page one by one
  for (m in 1:nrow(masterelements)){
    
    mMasterName <- masterelements$master_name[m]
    
    mElements <- lapply(Elements, function(x) filter(x, master_name == mMasterName))
    
    ppt <- add_slide(ppt, 
                     layout = mMasterName, 
                     master = "Office Theme") |>
      PlaceChartsOnPage(mElements, InputFolder, PHNInputFolder) |>
      PlaceTextOnPage(mElements, InputFolder)
    
  }
  
  return(ppt)
}
