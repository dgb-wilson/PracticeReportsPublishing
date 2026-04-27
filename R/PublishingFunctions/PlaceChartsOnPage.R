PlaceChartsOnPage <- function(ppt, mElements, InputFolder, PHNInputFolder){
  
  out <- ppt
  
  if(nrow(mElements$ChartElements)>0){
    for (j in 1:nrow(mElements$ChartElements)){
      
      if(mElements$ChartElements$level[j] == "practice"){
        jFileName <- mElements$ChartElements$filename[j]
        if (length(jFileName)==0) next
        jFile <- file.path(InputFolder, jFileName)
      }else if(mElements$ChartElements$level[j] == "PHN"){
        jFileName <- mElements$ChartElements$filename[j]
        if (length(jFileName)==0) next
        jFile <- file.path(PHNInputFolder, jFileName)
      }
      
      if (is.null(jFile)) next
      
      if (!file.exists(jFile)) next
      
      jElement <- readRDS(jFile)
      
      out <- officer::ph_with(out,
                              value = dml(ggobj = jElement),
                              location = officer::ph_location_label(ph_label = mElements$ChartElements$ph_name[j])  )
    }
  }
  
  return(out)
}