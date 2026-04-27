SeparateBoldText <- function(string){
  string1 <- str_split(string,pattern = "<b>")
  string2 <- str_split(string1[[1]],pattern = "</b>")
  strings <- unlist(string2)
  
  boldness <- rep(c(FALSE,TRUE),length.out=length(strings))
  
  out <- vector(mode = 'list',length = length(strings))
  for(i in 1:length(out)){
    out[[i]] <- list(strings[i],boldness[i])
  }
  return(out)
  
}