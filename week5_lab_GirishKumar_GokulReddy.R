# Load necessary libraries
library(tidyverse)
library(completejourney)
library(scales)
library(forcats)

transactions_sample
products
demographics
#

# Question and plot 1 -----------------------------------------------------
# Plot 1: Homeownership & Spending Habits


# Identify the top 5 product categories by total sales
top_categories <- transactions_sample %>%
  left_join(products, by = "product_id") %>%
  group_by(product_category) %>%
  summarize(total_sales = sum(sales_value, na.rm = TRUE)) %>%
  slice_max(order_by = total_sales, n = 5) %>%
  pull(product_category)

# Join transactions, demographics, and products
# Calculate average spend per transaction for the top categories, grouped by home ownership
spending_by_ownership <- transactions_sample %>%
  inner_join(demographics, by = "household_id") %>%
  inner_join(products, by = "product_id") %>%
  filter(
    product_category %in% top_categories,
    home_ownership != "NA" & home_ownership != "Probable Renter" # Clean up categories
  ) %>%
  mutate(home_ownership = if_else(home_ownership == "Probable Homeowner", "Homeowner", home_ownership)) %>%
  group_by(home_ownership, product_category) %>%
  summarize(avg_spend_per_transaction = mean(sales_value, na.rm = TRUE), .groups = 'drop')

ggplot(spending_by_ownership, aes(x = avg_spend_per_transaction, 
                                  y = fct_reorder(product_category, avg_spend_per_transaction), 
                                  fill = home_ownership)) +
  geom_col(position = "dodge") +
  scale_x_continuous(labels = dollar_format()) +
  scale_fill_brewer(palette = "Pastel1") +
  labs(
    title = "Homeowners Consistently Outspend Renters on Grocery Staples",
    subtitle = "Average transaction value for the top 5 product categories, segmented by homeownership status.",
    x = "Average Sales Value per Transaction",
    y = "Product Category",
    fill = "Home Ownership",
    caption = "Source: The Complete Journey Dataset"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(size = 12, margin = margin(b = 15)),
    panel.grid.major.y = element_blank()
  )


# Question 2 and plot 2 ---------------------------------------------------

# Plot 2: Kids & The Weekend Shopping Rush --------------------------------

# Load necessary libraries

library(lubridate)

# --- Data Preparation ---
# Join transactions with demographics
# Extract day of the week and classify households by presence of kids
shopping_timing <- transactions_sample %>%
  inner_join(demographics, by = "household_id") %>%
  mutate(
    # Create a simplified 'kids_status' variable
    kids_status = case_when(
      kids_count == "0" ~ "No Kids",
      kids_count %in% c("1", "2", "3+") ~ "Kids Present",
      TRUE ~ "Unknown"
    ),
    # Get the day of the week from the timestamp
    day_of_week = wday(transaction_timestamp, label = TRUE, week_start = 1)
  ) %>%
  filter(kids_status != "Unknown") %>%
  # Count the number of unique shopping trips (baskets)
  group_by(day_of_week, kids_status) %>%
  summarize(transaction_count = n_distinct(basket_id), .groups = 'drop')

# --- Visualization ---
ggplot(shopping_timing, aes(x = day_of_week, y = transaction_count, group = kids_status, color = kids_status)) +
  geom_line(linewidth = 1.5) +
  geom_point(size = 3) +
  scale_y_continuous(labels = comma_format()) +
  scale_color_brewer(palette = "Set2") +
  labs(
    title = "The Weekend Rush: Shopping Patterns Shift with Kids",
    subtitle = "While all households favor weekend shopping, the trend is far more pronounced for those with children.",
    x = "Day of the Week",
    y = "Total Number of Shopping Trips",
    color = "Household Composition",
    caption = "Source: The Complete Journey Dataset"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(size = 12, margin = margin(b = 15)),
    panel.grid.minor = element_blank()
  )


# Question 3 plot 3 -------------------------------------------------------

# Plot 4: Coupon Redemption Rate by Household Structure

# Join demographics with coupon redemptions to analyze redemption behavior

redemption_habits <- demographics %>%
  inner_join(coupon_redemptions, by = "household_id") %>%
  # Clean up marital status and household size for clarity
  filter(marital_status %in% c("Married", "Unmarried")) %>%
  mutate(
    household_size_cat = fct_collapse(household_size,
                                      "1" = "1",
                                      "2" = "2",
                                      "3-4" = c("3", "4"),
                                      "5+" = "5+"
    )
  )

# 1. The total number of unique households
# 2. The total number of coupons they redeemed
household_stats <- redemption_habits %>%
  group_by(marital_status, household_size_cat) %>%
  summarise(
    total_redemptions = n(),
    unique_households = n_distinct(household_id),
    .groups = 'drop'
  ) %>%
  # Calculate the average number of redemptions per household to normalize the data
  mutate(avg_redemptions_per_hh = total_redemptions / unique_households)

# --- Visualization ---
ggplot(household_stats, aes(x = household_size_cat, y = marital_status, fill = avg_redemptions_per_hh)) +
  geom_tile(color = "white", lwd = 1.5) + # Heatmap layer
  geom_text(aes(label = round(avg_redemptions_per_hh, 1)), color = "white", size = 5, fontface = "bold") + # Add text labels
  scale_fill_viridis_c(option = "magma", name = "Avg. Redemptions\nper Household") +
  labs(
    title = "Bigger Families, Bigger Savings: Coupon Use by Household Structure",
    subtitle = "Average number of coupons redeemed per household. Married couples in larger homes are the top savers.",
    x = "Household Size",
    y = "Marital Status",
    caption = "Source: The Complete Journey Dataset"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title.position = "plot",
    plot.title = element_text(face = "bold", size = 18),
    plot.subtitle = element_text(size = 12, margin = margin(b = 20)),
    panel.grid = element_blank(), # Remove gridlines for a cleaner look
    axis.ticks = element_blank(),
    legend.position = "right"
  )
