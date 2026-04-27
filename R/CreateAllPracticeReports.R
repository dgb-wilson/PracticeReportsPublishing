CreateAllPracticeReports <- function(PracticeTable, Elements, Params){
  
  for (i in 1:nrow(PracticeTable)){
    
    print(paste0("Creating practice report for practice ", i,
                 " of ", nrow(PracticeTable)))
    
    iPHN <- PracticeTable$PHN_NAME[i]
    iPractice <- PracticeTable$PRACTICE_ID[i]
    
    
    iPHNInputFolder <- file.path(Params$InputFolder, iPHN)
    iInputFolder <- file.path(Params$InputFolder, iPHN, iPractice)
    
    iFileOut <- file.path(PracticeTable$FILENAME[i])
    
    ippt <- CreateSinglePracticeReport(InputFolder = iInputFolder,
                                       PHNInputFolder = iPHNInputFolder,
                                       Elements = Elements,
                                       Params = Params)
    
    print(ippt, target = iFileOut)
    
  }
  
  return(NULL)
  
}