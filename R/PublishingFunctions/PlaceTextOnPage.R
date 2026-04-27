PlaceTextOnPage <- function(ppt, mElements, InputFolder){
  
  out <- ppt
  
  if(nrow(mElements$TextElements)>0){
    for (j in 1:nrow(mElements$TextElements)){ 
      
      jFileName <- mElements$TextElements$filename[j]
      
      if (length(jFileName)==0) next
      jFile <- paste0(file.path(InputFolder, "TextFiles",jFileName),".txt")
      
      if (is.null(jFile)) next
      
      if (!file.exists(jFile)) next
      
      jElement <- data.table::fread(jFile,sep=NULL,header=FALSE)
      
      string <- str_replace_all(jElement[[1]],
                                "\\\\n",
                                "\n")
      string <- str_replace_all(string,
                                "\\\\t",
                                "\t")
      string <- str_replace_all(string,
                                "\\\\u207a",
                                "\u207a")
      string <- str_replace_all(string,
                                "\\\\u2020",
                                "\u2020")
      
      fpar_arguments <- lapply(SeparateBoldText(string), function(s) ftext(s[[1]][1],
                                                                             prop = fp_text(font.family = mElements$TextElements$font[j], 
                                                                                            font.size = mElements$TextElements$size[j],
                                                                                            color = mElements$TextElements$color[j],
                                                                                            bold = s[[2]][1] )))
      
      # Note that we need to add the fp_p to align the paragraph also
      par <- do.call(fpar,fpar_arguments)
      par$fp_p <- fp_par(text.align = mElements$TextElements$alignment[j])
      
      
      out <- officer::ph_with(out,
                              value = par,
                              location = officer::ph_location_label(ph_label = mElements$TextElements$ph_name[j])  )
      
    }
  }
  return(out)
}