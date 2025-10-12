library(dplyr)

transactions <- completejourney::get_transactions()
transactions

demographics <- completejourney::demographics
demographics

products<- completejourney::products
products

#mutating joins
transactions %>% inner_join(products, by=product_id)

transactions %>% inner_join(products) #scan the column names and identify which is common and use that as primary key

transactions %>% inner_join(products) %>% inner_join(demographics)

transactions %>% left_join(demographics)


# filtering join ----------------------------------------------------------

#semi-join

demographics %>% semi_join(transactions)%>% tally()

#tally is used to calculate the total

#anti-join

products%>% anti_join(transactions)%>%tally()

#what if our key names dont match?

#identify the top 10 product_category items that have the largest total sales_value for those customers that
#are 65 years of age or older?

demographics %>% 
  filter(age=="65+")%>% 
  inner_join(transactions)%>%
  inner_join(products)%>% 
  group_by(product_category)%>% 
  summarize(total_sales_value=sum(sales_value))%>%arrange(desc(total_sales_value))


transactions%>%
  inner_join(demographics) %>%
  group_by(income)%>%
  summarise(total_sales=sum(sales_value))%>%
  arrange(desc(total_sales))

transactions %>%
  inner_join(products) %>%
  group_by(department) %>%
  summarize(total_qty=sum(quantity)) %>%
  arrange(desc(total_qty))

transactions%>%
  inner_join(demographics)%>%
  mutate(has_kids=ifelse(kids_count!='0', TRUE, FALSE)) %>%
  group_by(has_kids)%>%
  summarise(
    total_coupons=sum(coupon_disc>0),
    total_discount=sum(coupon_disc)
  )
