### Note: find the variables on the causal path leading to MDR & record their frequencies.

library(bnlearn)

#-------------------------pheno analysis----------------------------------
#-------------------------no site no hos - overall----------------------
rm(list=ls())

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/overall/iss17/overall_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "no_site_no_hospital_level_overall"

sorted_ancestor_frequencies$no_site_no_hospital_level_overall <- sorted_ancestor_frequencies$no_site_no_hospital_level_overall/1000

no_site_no_hospital_level_overall <- sorted_ancestor_frequencies
print(no_site_no_hospital_level_overall)











#-------------------------no site no hos - female----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/female/iss17/female_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "no_site_no_hospital_level_female"

sorted_ancestor_frequencies$no_site_no_hospital_level_female <- sorted_ancestor_frequencies$no_site_no_hospital_level_female/1000

no_site_no_hospital_level_female <- sorted_ancestor_frequencies
print(no_site_no_hospital_level_female)




#-------------------------no site no hos - male----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/no_site_no_hospital_level/male/iss16/male_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "no_site_no_hospital_level_male"

sorted_ancestor_frequencies$no_site_no_hospital_level_male <- sorted_ancestor_frequencies$no_site_no_hospital_level_male/1000

no_site_no_hospital_level_male <- sorted_ancestor_frequencies
print(no_site_no_hospital_level_male)




#-------------------------without_site - overall----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/overall/iss16/overall_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "without_site_overall"

sorted_ancestor_frequencies$without_site_overall <- sorted_ancestor_frequencies$without_site_overall/1000

without_site_overall <- sorted_ancestor_frequencies
print(without_site_overall)











#-------------------------without_site - female----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/female/iss17/female_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "without_site_female"

sorted_ancestor_frequencies$without_site_female <- sorted_ancestor_frequencies$without_site_female/1000

without_site_female <- sorted_ancestor_frequencies
print(without_site_female)




#-------------------------without_site - male----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/without_site/male/iss16/male_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "without_site_male"

sorted_ancestor_frequencies$without_site_male <- sorted_ancestor_frequencies$without_site_male/1000

without_site_male <- sorted_ancestor_frequencies
print(without_site_male)





#-------------------------with_site - overall----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/overall/iss24/overall_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "with_site_overall"

sorted_ancestor_frequencies$with_site_overall <- sorted_ancestor_frequencies$with_site_overall/1000

with_site_overall <- sorted_ancestor_frequencies
print(with_site_overall)











#-------------------------with_site - female----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/female/iss24/female_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "with_site_female"

sorted_ancestor_frequencies$with_site_female <- sorted_ancestor_frequencies$with_site_female/1000

with_site_female <- sorted_ancestor_frequencies
print(with_site_female)




#-------------------------with_site - male----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/pheno_analysis/with_site/male/iss22/male_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "with_site_male"

sorted_ancestor_frequencies$with_site_male <- sorted_ancestor_frequencies$with_site_male/1000

with_site_male <- sorted_ancestor_frequencies
print(with_site_male)


common_rows <- Reduce(intersect, list(rownames(with_site_female), rownames(with_site_male), rownames(with_site_overall)))
with_site <- cbind(
  with_site_female[common_rows, , drop = FALSE],
  with_site_male[common_rows, , drop = FALSE],
  with_site_overall[common_rows, , drop = FALSE]
   )

no_site_no_hospital_level <- cbind(
  no_site_no_hospital_level_female[common_rows, , drop = FALSE],
  no_site_no_hospital_level_male[common_rows, , drop = FALSE],
  no_site_no_hospital_level_overall[common_rows, , drop = FALSE]
)

without_site <- cbind(
  without_site_female[common_rows, , drop = FALSE],
  without_site_male[common_rows, , drop = FALSE],
  without_site_overall[common_rows, , drop = FALSE]
)

causal_path_pheno <- cbind(
  with_site[common_rows, , drop = FALSE],
  without_site[common_rows, , drop = FALSE],
  no_site_no_hospital_level[common_rows, , drop = FALSE]
)

write.csv(causal_path_pheno,"~/myphd/HATUA_Chapter/review_202507/figures/causal_path_pheno.csv")

#-------------------------genomic analysis----------------------------------
#-------------------------no site no hos - overall----------------------
rm(list=ls())

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/overall/iss17/overall_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "no_site_no_hospital_level_overall"

sorted_ancestor_frequencies$no_site_no_hospital_level_overall <- sorted_ancestor_frequencies$no_site_no_hospital_level_overall/1000

no_site_no_hospital_level_overall <- sorted_ancestor_frequencies
print(no_site_no_hospital_level_overall)











#-------------------------no site no hos - female----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/female/iss17/female_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "no_site_no_hospital_level_female"

sorted_ancestor_frequencies$no_site_no_hospital_level_female <- sorted_ancestor_frequencies$no_site_no_hospital_level_female/1000

no_site_no_hospital_level_female <- sorted_ancestor_frequencies
print(no_site_no_hospital_level_female)




#-------------------------no site no hos - male----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/no_site_no_hospital_level/male/iss16/male_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "no_site_no_hospital_level_male"

sorted_ancestor_frequencies$no_site_no_hospital_level_male <- sorted_ancestor_frequencies$no_site_no_hospital_level_male/1000

no_site_no_hospital_level_male <- sorted_ancestor_frequencies
print(no_site_no_hospital_level_male)



#-------------------------without_site - overall----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/overall/iss17/overall_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "without_site_overall"

sorted_ancestor_frequencies$without_site_overall <- sorted_ancestor_frequencies$without_site_overall/1000

without_site_overall <- sorted_ancestor_frequencies
print(without_site_overall)











#-------------------------without_site - female----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/female/iss17/female_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "without_site_female"

sorted_ancestor_frequencies$without_site_female <- sorted_ancestor_frequencies$without_site_female/1000

without_site_female <- sorted_ancestor_frequencies
print(without_site_female)




#-------------------------without_site - male----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/without_site/male/iss16/male_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "without_site_male"

sorted_ancestor_frequencies$without_site_male <- sorted_ancestor_frequencies$without_site_male/1000

without_site_male <- sorted_ancestor_frequencies
print(without_site_male)





#-------------------------with_site - overall----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/overall/iss23/overall_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "with_site_overall"

sorted_ancestor_frequencies$with_site_overall <- sorted_ancestor_frequencies$with_site_overall/1000

with_site_overall <- sorted_ancestor_frequencies
print(with_site_overall)











#-------------------------with_site - female----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/female/iss23/female_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "with_site_female"

sorted_ancestor_frequencies$with_site_female <- sorted_ancestor_frequencies$with_site_female/1000

with_site_female <- sorted_ancestor_frequencies
print(with_site_female)




#-------------------------with_site - male----------------------
rm(bn,network_structures,sorted_ancestor_frequencies)

## Set the path to the directory containing the RData files
folder_path <- "~/myphd/HATUA_Chapter/review_202507/genomic_analysis/with_site/male/iss21/male_structures"
## Get a vector of RData filenames in the folder
file_names <- list.files(path = folder_path, pattern = "\\.RData$", full.names = TRUE)

network_structures <- lapply(file_names, function(file_path) {
  # Create a new environment for this file
  env <- new.env()
  
  # Load the file into the environment
  load(file_path, envir = env)
  
  # Extract this object from the environment and return it
  env$learned_structure
})

# Recursive function to find all ancestors of a node
findAllAncestors <- function(bn, node, ancestors = character()) {
  # Find the parents of the current node
  current_parents <- bnlearn::parents(bn, node)
  
  # If there are no parents, return the current list of ancestors
  if(length(current_parents) == 0) {
    return(ancestors)
  } else {
    # Add the current parents to the list of ancestors if they are not already included
    new_ancestors <- union(ancestors, current_parents)
    
    # Recursively find the ancestors of each parent and merge with current ancestors
    for(parent in current_parents) {
      new_ancestors <- union(new_ancestors, findAllAncestors(bn, parent, new_ancestors))
    }
    
    return(new_ancestors)
  }
}


# Initialize a named vector to record frequencies of ancestors
ancestor_frequencies <- vector("integer", length = 0)

for(bn in network_structures) {
  # Find all ancestors of 'MDR' in the current network
  ancestors <- findAllAncestors(bn, "MDR")
  
  # Update frequencies for each ancestor found
  for(ancestor in ancestors) {
    if(!ancestor %in% names(ancestor_frequencies)) {
      ancestor_frequencies[ancestor] <- 1 # Initialize if not present
    } else {
      ancestor_frequencies[ancestor] <- ancestor_frequencies[ancestor] + 1 # Increment frequency
    }
  }
}

sorted_ancestor_frequencies <- sort(ancestor_frequencies, decreasing = TRUE) %>% as.data.frame()

sorted_ancestor_frequencies <- as.data.frame(sorted_ancestor_frequencies)
colnames(sorted_ancestor_frequencies) <- "with_site_male"

sorted_ancestor_frequencies$with_site_male <- sorted_ancestor_frequencies$with_site_male/1000

with_site_male <- sorted_ancestor_frequencies
print(with_site_male)


common_rows <- Reduce(intersect, list(rownames(with_site_female), rownames(with_site_male), rownames(with_site_overall)))
with_site <- cbind(
  with_site_female[common_rows, , drop = FALSE],
  with_site_male[common_rows, , drop = FALSE],
  with_site_overall[common_rows, , drop = FALSE]
)

no_site_no_hospital_level <- cbind(
  no_site_no_hospital_level_female[common_rows, , drop = FALSE],
  no_site_no_hospital_level_male[common_rows, , drop = FALSE],
  no_site_no_hospital_level_overall[common_rows, , drop = FALSE]
)

without_site <- cbind(
  without_site_female[common_rows, , drop = FALSE],
  without_site_male[common_rows, , drop = FALSE],
  without_site_overall[common_rows, , drop = FALSE]
)

##common_rows <- Reduce(intersect, list(rownames(with_site), rownames(without_site), rownames(no_site_no_hospital_level)))
causal_path_genomic <- cbind(
  with_site[common_rows, , drop = FALSE],
  without_site[common_rows, , drop = FALSE],
  no_site_no_hospital_level[common_rows, , drop = FALSE]
)

write.csv(causal_path_genomic,"~/myphd/HATUA_Chapter/review_202507/figures/causal_path_genomic.csv")
