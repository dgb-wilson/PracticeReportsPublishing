GetPracticeTable <- function(Params){
  
  Practices <- lapply(PHNs, function(x) list.files(file.path(Params$InputFolder, x)))
  
  names(Practices) <- PHNs
  
  PracticeList <- data.frame(PHN_NAME = rep(names(Practices), lengths(Practices)),
                             PRACTICE_ID = unlist(Practices),
                             row.names = NULL) |>
    mutate(FILENAME = file.path("./Reports",
                                PHN_NAME,
                                paste0(str_replace_all(PRACTICE_ID,"\\s+", ""),
                                       "Report2025.pptx")
                                )
    )
  
  
}
