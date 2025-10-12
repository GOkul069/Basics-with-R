)x <- 4+3/10^2
#x = 4+3/10^2


d <- 1000
k <- 5
h <- 0.05


q <- sqrt((2*d*k)/h)
q

#example
install.packages("packagename")

#package real example
install.packages("devtools")
install.packages("nycflights13")
install.packages("tidyverse")


weight <- c(75,95,92,89,101,87,79,92,70,99)
weight[c(1,10)]
weight[1:5]
weight[weight>90]
,#,mean
mean(weight>90)*100

#indexing
weight[5]
weight[weight==101]
weight[5] <- 100
weight

weight[weight<80] <- 80
weight

sd(weight)
length(weight)
sort(weight)

#what represents missing values = NA
# you can't do math with NA

#removes the NA for that calculation
mean(weight, na.rm=TRUE)

weights<-c(75,95,92,89,101,NA,79,92,70,99)
min(weights, na.rm=TRUE)
max(weights, na.rm=TRUE)
mean(weights, na.rm=TRUE)
median(weights, na.rm=TRUE)
sd(weights, na.rm=TRUE)

# removes NA automatically
summary(weights)

#many r functions operate over each element in entire vectors without requiring for loops
name<-c("brad","gokul")
nchar(name)

score1<-  c(75,95,92,89,101,87,79,92,70,99)
score2<-  c(75,95,92,89,101,87,79,92,70,99)
score1+score2

long<- 1:10 
short <- 1:5
short+long


my_vec <- 1:10
my_vec+1
my_vec/2

my_vec2<- 10:18
my_vec+my_vec2
my_vec2+my_vec
  
x <- y <- 5 * 4
