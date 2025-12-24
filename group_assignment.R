# To import the data set into Rscript
install.packages("readxl")
library(readxl)
df<-read.csv("C:\\Users\\User\\Downloads\\finalized dataset.csv")

# SUMMARY STATISTICS
str (df)

head(df)

summary(df)

max(df$stays_in_weekend_nights)
max(df$stays_in_week_nights)
max(df$children)
max(df$required_car_parking_spaces)
max (df$country)
min(df$reserved_room_type)
max(df$reserved_room_type)
max(df$customer_type)
max(df$city)
min(df$city)

range (df$stays_in_weekend_nights)
range(df$stays_in_week_nights)
range(df$required_car_parking_spaces)

table(df$country)
table(df$meal)
table(df$hotel)

# VISUALIZATIONS
library(ggplot2)

# ADR by hotel type using a boxplot
ggplot(data=df,aes(x=hotel,y=adr))+
  geom_boxplot(fill="lightblue",color="darkblue")+
  labs(title="ADR by Hotel Type",
       x="Hotel Type",
       y="Average Daily Rate(ADR)")+
  theme_minimal()


# Cancellation by meal type using a stacked barchart
df$is_canceled <- factor(df$is_canceled, labels = c("Not Canceled", "Canceled"))
ggplot(df, aes(x = meal, fill = is_canceled)) +
  geom_bar() +
  labs(title = "Cancellation by Meal Type",
       x = "Meal Type",
       y = "Number of Bookings",
       fill = "Booking Status") +
  theme_minimal()


# ADR by arrival month using a line chart
adr_by_month <- aggregate(adr ~ arrival_date_month, data = df, FUN = mean)
month_levels <- c("January","February","March","April","May","June",
                  "July","August","September","October","November","December")
adr_by_month$arrival_date_month <- factor(adr_by_month$arrival_date_month, levels = month_levels)
ggplot(adr_by_month, aes(x = arrival_date_month, y = adr, group = 1)) +
  geom_line(color = "blue") +
  geom_point(color = "red") +
  labs(title = "Average Daily Rate (ADR) by Arrival Month",
       x = "Arrival Month",
       y = "Average Daily Rate (ADR)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


# No. of bookings by city using a barchart
df$city <- as.factor(df$city)
ggplot(df, aes(x = city)) +
  geom_bar(fill = "lightgreen", color = "brown") +
  labs(title = "Number of Bookings by City",
       x = "City",
       y = "Number of Bookings") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


# ADR vs total nights using a scatterplot
df$total_nights <- df$stays_in_weekend_nights + df$stays_in_week_nights
ggplot(data = df, aes(x = total_nights, y = adr)) +
  geom_point() +
  labs(title = "ADR vs Total Nights",
       x = "Total Nights",
       y = "Average Daily Rate") +
  theme_minimal()


# cancellation status by hotel using a grouped barchart
ggplot(df, aes(x = hotel, fill = is_canceled)) +
  geom_bar(position = "dodge") +
  scale_fill_manual(values = c("Not Canceled" = "pink",
                               "Canceled" = "purple")) +
  labs(title = "Cancellation Status by Hotel",
       x = "Hotel Type",
       y = "Number of Bookings",
       fill = "Booking Status") +
  theme_minimal()

# STATISTICAL ANALYSIS
# rnorm
# Simulate 100 ADR values with the same mean and SD as your data
adr_mean <- mean(df$adr)
adr_sd <- sd(df$adr)
simulated_adr <- rnorm(100, mean = adr_mean, sd = adr_sd)
head(simulated_adr)


# pnorm
# Probability that ADR is less than 150
pnorm(150, mean = adr_mean, sd = adr_sd)


# qnorm
# ADR at the 95th percentile
qnorm(0.95, mean = adr_mean, sd = adr_sd)





# binom.test
# Total cancellations
total_cancel <- sum(df$is_canceled == 1)

# Total bookings
total_bookings <- nrow(df)

# Binomial test: Is cancellation rate equal to 0.30?
binom.test(
  x = total_cancel,
  n = total_bookings,
  p = 0.30,
  alternative = "two.sided"
)





