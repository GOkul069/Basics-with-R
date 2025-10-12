install.packages('completejourney')

library(readxl)
library(tidyverse)
library(completejourney)

transactions <- transactions_sample # just using a sample of the entire data
transactions


# Exercise 1 --------------------------------------------------------------


# Q0: Create three new variables named `regular_price`, `loyalty_p --------

transactions <- transactions %>%
  mutate(
    regular_price = (sales_value + retail_disc + coupon_match_disc) / quantity,
    loyalty_price = (sales_value + coupon_match_disc) / quantity,
    coupon_price = (sales_value - coupon_disc) / quantity
  ) %>%
  select(regular_price, loyalty_price, coupon_price, product_id, everything())



# Q1. Identify the five households with the largest `loyalty_pri --------

transactions %>%
  slice_max(order_by = loyalty_price, n = 5)


# Q2. Now filter for only those observations where quantity was gr --------

transactions %>%
  filter(quantity > 0) %>%
  slice_max(order_by = loyalty_price, n = 1)


# Q3. Using the first transaction in the result from #2, filter th --------

products %>%
  filter(product_id == 12484608)



# Exercise 2 --------------------------------------------------------------


#how many products had a regular price of $1 or less -------------------

transactions %>%
  filter(regular_price <= 1) %>%
  select(product_id) %>%
  n_distinct()


# how many products had a loyalty price of $1 or less ---------------------

transactions %>%
  filter(loyalty_price<=1) %>%
  select(product_id) %>%
  n_distinct()


# how many products had a coupon price of $1 or less ----------------------

transactions %>%
  filter(coupon_price<=1) %>%
  select(product_id) %>%
  n_distinct()


# Exercise 3 --------------------------------------------------------------


# What proportion of baskets are over $10 in sales value? What pro --------

transactions %>%
  group_by(basket_id) %>%
  summarize(total_sales = sum(sales_value)) %>% 
  ungroup() %>%                                
  summarize(
    proportion_over_10 = mean(total_sales > 10),     
    proportion_over_20 = mean(total_sales > 20)     
  )
# Exercise 4 --------------------------------------------------------------


# Which stores had the largest total sales_value (hint: sum(sales_ --------

transactions %>%
  group_by(store_id) %>%
  summarize(total_sales_value = sum(sales_value)) %>%
  arrange(desc(total_sales_value))


# Which stores had the largest average loyalty discount -------------------

transactions %>%
  mutate(pct_loyalty_disc = 1 - (loyalty_price / regular_price)) %>%
  group_by(store_id) %>%
  summarize(avg_pct_loyalty_disc = mean(pct_loyalty_disc, na.rm = TRUE)) %>%
  arrange(desc(avg_pct_loyalty_disc))


# Part 2 ------------------------------------------------------------------

# Exercise 1 - Import the data --------------------------------------------

excel_sheets(path = "C:/Users/Gokul/OneDrive/Desktop/UC_Notes/Data Wrangling/mbta.xlsx")
mbta <- read_excel(path = "C:/Users/Gokul/OneDrive/Desktop/UC_Notes/Data Wrangling/mbta.xlsx", skip = 1, na = "NA")

sum(is.na(mbta))


# Exercise 2 - Exam the data ----------------------------------------------

# 1. View the structure of mbta -------------------------------------------

str(mbta)

# 2. View the first 6 rows of mbta. ---------------------------------------

head(mbta,6)

# 3. View a summary of mbta. ----------------------------------------------

summary(mbta)

# 4. How many missing values are in each column? If you see zero t --------

colSums(is.na(mbta))


# Exercise 3 - Removing unnecessary rows and columns ----------------------

mbta <- mbta %>%
  slice(-c(1,7,11)) %>% # Remove the first, seventh, and eleventh rows of mbta.
  select(-1) # Remove the first column.
dim(mbta)


# Exercise 4 - Observations are stored in columns -------------------------

mbta <- mbta %>%
  pivot_longer(cols = -mode , names_to = "date", values_to = "thou_riders") 

dim(mbta) # Now what is the dimensions of this new data frame?


# Exercise 5 - Separating columns -----------------------------------------

mbta <- mbta %>%
  separate(col=date, into=c("month","year"), sep="-") 

head(mbta)


# Exercise_6  -------------------------------------------------------------

mbta %>%
  filter(mode == "Commuter Boat" & thou_riders == 40)  # Assuming thou_riders is in thousands

mbta$thou_riders[mbta$mode == "Commuter Boat" & mbta$thou_riders == 40] <- 4

mbta %>%
  filter(mode == "Commuter Boat" & thou_riders == 40)


# Exercise_7  -------------------------------------------------------------

mbta %>%
  group_by(mode) %>%
  summarize(avg_ridership = mean(thou_riders))

mbta %>%
  filter(month == "01") %>%
  group_by(mode) %>%
  summarize(avg_ridership = mean(thou_riders))

