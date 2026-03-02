cat("DNA or RNA check program") #not print
yesno <- readline("Do you want to load file or enter your sequence manually?")
yesno <- trimws(yesno)

if (yesno == "1") {
  
  address <- readline("Enter full file path in \\ format (or press Enter to choose manually):")
  address <- trimws(address)
  
  if (address == "") {
    address <- file.choose()
  }
  if (!file.exists(address)) {
    stop("File does not exist")
  }
  rdna <- paste(readLines(address, warn = FALSE), collapse = "")
  rdna <- toupper(gsub("\\s+", "", rdna)) 

} else if (yesno == "2") {
  
  rdna <- readline("Enter your DNA or RNA sequence: ")
  rdna <- toupper(gsub("\\s+", "", rdna))
  
} else {
  stop("Choose 1 or 2.")
}

if (nchar(rdna) == 0) {
  stop("Empty sequence")
}

chars <- strsplit(rdna, "")[[1]]

dna <- any(chars == "T")
rna <- any(chars == "U")


if (dna && !rna) {
  cat("It is DNA\n")
} else if (rna && !dna) {
  cat("It is RNA\n")
} else if (dna && rna) {
  cat("Mutation has been found (both T and U present)\n")
} else {
  cat("No Thymine or Uracil elements were found\n")
}