cat("DNA or RNA check program") #not print
yesno <- readline("Do you want to load file or enter your sequence manually?\n Type 1 for loading the file, 2 for entering manually, 3 for expanded instructions ")
yesno <- trimws(yesno)

if (yesno == "3") {
  cat("\nHow to use this program:\n")
  cat("1) Type 1 to load a sequence from a file.\n")
  cat("2) Type 2 to enter the sequence manually.\n")
  cat("3) The program removes spaces and converts letters to uppercase.\n")
  cat("4) If the sequence contains T -> DNA.\n")
  cat("5) If the sequence contains U -> RNA.\n")
  cat("6) If both T and U are present -> mutation.\n\n")
  
  yesno <- readline("Now type 1 (file) or 2 (manual): ")
  yesno <- trimws(yesno)
}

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