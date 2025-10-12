library(tidyverse)
library(repurrrsive)
library(purrr)
library(dplyr)
library(ggplot2)

# Analysis questions ------------------------------------------------------


# Exercise 1 --------------------------------------------------------------
# Import the Month-XX.csv files into your current R session. Do so --------

folder_path <- "C:/Users/Gokul/OneDrive/Desktop/UC_Notes/Data Wrangling/Oct5_GokulReddy_GirishKumar/Module6_Lab_GirishKumar_GokulReddy/data"

# Create an empty list to store each month's data
all_data_list <- list()

# Loop through months 1 to 11
for (i in 1:11) {
  # Generate filename with leading zero
  file_name <- sprintf("Month-%02d.csv", i)
  
  # Full path to the CSV file
  full_path <- file.path(folder_path, file_name)
  
  # Read CSV and store in the list
  all_data_list[[i]] <- read.csv(full_path)
}

# Combine all months into one data frame
final_data <- do.call(rbind, all_data_list)

# Check dimensions
dim(final_data)  

glimpse(final_data)



# Exercise 2 --------------------------------------------------------------
# Use one of the map() function variants to check the current clas --------


column_classes <- map_chr(final_data, class)
column_classes


# Exercise 3 
# Use one of the map() function variants to assess how  --------


# Count unique values in each column
unique_counts <- map_int(final_data, ~ length(unique(.)))
unique_counts


# Exercise 4 --------------------------------------------------------------
# The “Factor_D” variable contains 15 unique values (i.e. 10, 15,  --------

# Recode Factor_D == 26 to 25
final_data <- final_data %>%
  mutate(Factor_D = if_else(Factor_D == 26, 25, Factor_D))

# How many unique values exist now
num_unique <- n_distinct(final_data$Factor_D)
num_unique  # Number of unique Factor_D levels

# Count observations for each level
factor_counts <- final_data %>%
  count(Factor_D)

factor_counts  # Shows number of observations per Factor_D value


# Exercise 5 --------------------------------------------------------------
# Unfortunately, some of the “Factor_” variables have observations --------

# Filter out rows where any Factor_ column has "NULL"
clean_data <- final_data %>%
  filter_at(vars(starts_with("Factor_")), all_vars(. != "NULL"))

# Check number of rows after filtering
nrow(clean_data)


# Exercise 6 --------------------------------------------------------------
# Using mutate_at() , convert all variables except for “Transactio --------

df <- clean_data %>%  # or whatever your current dataframe is
  # Step 1: convert all columns except Transaction_Timestamp and Month to factor
  mutate_at(vars(-Transaction_Timestamp, -Month), as.factor) %>%
  # Step 2: convert Month to ordered factor
  mutate(Month = factor(Month, levels = c("01","02","03","04","05","06","07","08","09","10","11"), ordered = TRUE))

# Check structure of the dataframe
glimpse(df)

# Check levels of Month
levels(df$Month)


# Exercise 7 --------------------------------------------------------------
# Use the summarize_if() function to assess how many unique values --------

df %>% summarize_if(is.factor, n_distinct)

df %>% group_by(Transaction_Status) %>% summarize_if(is.factor, n_distinct)


# Exercise 8 --------------------------------------------------------------
# Create a function convert_to_qtr() that converts monthly values  --------

convert_to_qtr <- function(month_vec) {
  case_when(
    month_vec %in% c("Jan", "Feb", "Mar") ~ "Q1",
    month_vec %in% c("Apr", "May", "Jun") ~ "Q2",
    month_vec %in% c("Jul", "Aug", "Sep") ~ "Q3",
    month_vec %in% c("Oct", "Nov", "Dec") ~ "Q4",
    TRUE ~ NA_character_  # in case of unexpected values
  )
}

example_months <- c("Jan", "Mar", "May", "May", "Aug", "Nov", "Nov", "Dec")
convert_to_qtr(example_months)

df <- df %>% mutate(Qtr = convert_to_qtr(Month))

df_Q <- clean_data %>% mutate(Qtr=convert_to_qtr(Month))

table(df_Q$Qtr)

# Exercise 9 --------------------------------------------------------------
# Take some time to understand the sw_people data set provided by  --------

character_names <- sw_people %>% map_chr(~ .x$name)
character_names


# Exercise 10 -------------------------------------------------------------
# Using the sw_people data set, find the number of films each Star --------

num_films <- sw_people %>% map_int(~ length(.x$films))
num_films


# Exercise 11 -------------------------------------------------------------
# Create a plot that shows the number of films each Star Wars char --------

sw_people %>%
  map_chr(~ .x[[1]]) %>%                # extract the names
  set_names(sw_people, nm = .) %>%      # set the list names as character names
  map_df(~ length(.x$films)) %>%        # extract number of films and make a data frame
  pivot_longer(
    cols = everything(),                # gather all columns
    names_to = "Character",
    values_to = "Films"
  ) %>%
  ggplot(aes(Films, reorder(Character, Films))) +  # plot results
  geom_point() +
  labs(x = "Number of Films", y = "Star Wars Character",
       title = "Number of Films Each Star Wars Character Appears In") +
  theme_minimal()
