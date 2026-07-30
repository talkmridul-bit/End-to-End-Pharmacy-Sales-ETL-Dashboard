library(tidyverse)
data_raw<-read.csv(file.choose())
data_raw
glimpse(data_raw)
final_global_pharmacy_data<- data_raw %>% distinct() %>%
  mutate(
    units_sold = as.integer(units_sold),
    unit_price = as.numeric(unit_price)
  ) %>% filter(units_sold > 0 & unit_price >0) %>%
  group_by(year,region,country,category) %>%
  summarise(
    Total_Sales = sum(units_sold * unit_price),
    .groups = 'drop'
  ) %>% arrange(desc(Total_Sales))
final_global_pharmacy_data
