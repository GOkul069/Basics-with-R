# Determing Data type -----------------------------------------------------

num<- 2.2
char<- "hello world"
logi <- TRUE
x<- 1

class(num)
class(char)
class(logi)

is.numeric(num)
is.character(num)

as.integer(TRUE)
as.logical(-1)
# anything other than 0 is true... but why?
# coercion?? 
#the automatic, implicit conversion of data types from one to another, often to make an operation possible

#YOUR TURN
pi
as.character(pi)
as.logical(pi)
as.integer(pi)
round(pi)
as.integer(1.9)
# as.integer will truncate the value to the lower form, so not suggested as we will lose information

x<- as.integer(x)

# vector is 1d and homogenous
# matrix is 2d and homogenous

v1<-sample(1:10, 25, replace=TRUE)
v1
m1<- matrix(v1, nrow=5)
m1

# correlation in a matrix, so basically the output will be matrix by giving a diff input
cor(mtcars)[,1:5]

m50<- matrix(1:15, nrow=3)
m5
m5[1,3]

m5[1:2,]

mean(m1)
sd(m1)

#built in matrix called VADeaths
VADeaths

#Check out the built-in VADeaths data matrix?
VADeaths

#Subset this matrix for only male death rates.
VADeaths[,c(1,3)]

#Subset for males death rates over the age of 60.
VADeaths[c(3,4,5),c(1,3)]
VADeaths[3:5,c(1,3)]

#Calculate averages for each column and row.
rowMeans(VADeaths)
colMeans(VADeaths)

#Dimesions of the data or matrix
dim(VADeaths)

#Data Frames
library(ggplot2)

data.frame[row,col]
#extract the same column in 3 ways:
preserve: data.frame[column]
simplify: data.frame[[column]] # simplify to a vector
simplify: data.frame$column 


mtcars
mtcars['mpg']
mean(mtcars['mpg']) #mean doesnt know how to operate on a dataframe, but knows how to operate on a vector 
#thats why you should extract the column to a vector and then do functions

head(mtcars)
summary(mtcars)
mtcars['mpg']
mtcars[['mpg']]
mpg_mean <- mtcars$mpg

mean(mpg_mean)


#Lists are 1D and non-homogenous(can have elements of any data type) also called heterogenous data
install.packages('nycflights13')
names(mtcars)


# IMPORTING DATA ----------------------------------------------------------

library(tidyverse)
library(readxl)
excel_sheets(path="")

#if you dont include sheet, it will include the first sheet only
products<- read_excel(path="",sheet="")

library(readr)
read.csv("")    #not good practice(load time is highest)

transactions <- read_csv("data/data/transactions.csv")   #good (load time is medium)
transactions

data.table::fread("data/data/transactions.csv") #best practice (lowest load time)

View(transactions)

# BASIC UNDERSTANDING OF DATASET ------------------------------------------

dim(transactions) #dimensions of the dataset
str(transactions) #structure of the dataset
dplyr::glimpse(transactions) #to be used a lot (dplyr)
str(transactions)   
names(transactions)  #names of columns
sum(c(TRUE,TRUE,FALSE))
sum(is.na(transactions)) #no of nulls in the dataset
is.na(transactions)
colSums(is.na(transactions)) #no of missing values in each column
clean_data<- na.omit(transactions) #eliminates the rows in the missing values

view(transactions) #shows the data set

rbind() #binds two datasets

head(transactions, 15)
