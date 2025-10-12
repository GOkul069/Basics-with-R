library(tidyverse)
library(completejourney)
library(lubridate)
transactions<-transactions_sample
products
# Working with character strings ------------------


head(products$product_category)
str_to_lower(products$product_category) %>% head()
str_to_upper(products$product_category) %>% head()
products %>% mutate(product_category = str_to_lower(product_category))

#filter is used to look for some kind of condition

str_detect(product_category,"MEAT")
summarize(count=count(meat_product, na.rm=TRUE))
str_replace(product_category, pattern="FRZN", replace="FROZEN")

str_count(products$product_category) %>% head()

products %>% 
  mutate(category_length = str_count(product_category)) %>%
  select(product_category, category_length)

# extract parts of a string (example: extract first three characters)
str_sub(products$product_category, start = 1, end = 3) %>% head()

#HOW MANY ROWS CONTAIN FROZEN OR FRZN IN THEIR DATA?
products %>% filter(str_detect(product_category,regex("(FROZEN|FRZN)")))

#HOW MANY PRODUCTS CONTAIN FALL OR SPRING IN THEIR DATA?
products %>% filter(str_detect(product_category,regex("(FALL|SPRING)")))


str_detect(products$product_category, regex("FRUIT"))


products %>% filter(str_detect(product_category, regex("(PIZZA)")),
                    str_detect(product_type, regex("(SNACK|APPETIZER)",ignore_case = TRUE))) %>% 
  inner_join(transactions) %>% group_by(product_id)%>%
  summarize(total=sum(quantity))%>%arrange(desc(total))

products%>%filter(product_id=='845193')

library(nycflights13)
nycflights13::flights
nycflights13::airports

#create or extract parts of date

flights %>% select(year,month,day) %>% mutate(date= make_date(year,month,day))
year("2018-02-01")
day("2018-02-01")
quarters.Date("2018-01-01")

glimpse(transactions)

#highest mean sales by day 
transactions %>% mutate(day=wday(transaction_timestamp, label=TRUE))%>% glimpse() %>% group_by(day)%>%
  summarize(avg_sales=mean(sales_value))%>% arrange(desc(avg_sales))

#total sales with date
transactions %>% group_by(date=date(transaction_timestamp))%>%
  summarize(total_sales=sum(sales_value))%>% arrange(desc(total_sales))

transactions%>% mutate(time=local_time(transaction_timestamp)) %>% glimpse()
