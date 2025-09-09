
# Question 1 : BMI --------------------------------------------------------

wt <- 150
ht <- 68
bmi <- ((wt*703)/(ht*ht))
round(bmi,1)

# Question 2: Cost of Pizza --------------------------------------------------------------

diameter <- 12
cost <- 8
area = pi * (diameter/ 2)^2
cost / area

diameter <- 15
cost <- 12
area = pi * ( diameter/ 2)^2
cost / area


# Question 3: Calculating Roots --------------------------------------------------------------

cube_root <- (14*0.51)^(1/3)
cube_root


# Question 4: Analyzing a Vector of Weights --------------------------------------------------------------

kg <- c(69, 62, 57, 59, 59, 64, 56, 66, 67, 66)
lbs <- kg* 2.20462
lbs_m <- mean(lbs)
length(lbs[lbs>lbs_m])

# Question 5: More BMI -----------------------------------------------------

height <- c(62, 58, 61, 61, 59, 64, 63, 61, 60, 62)
kg <- c(69, 62, 57, 59, 59, 64, 56, 66, 67, 66)
lbs <- kg* 2.20462
bmi <- c((lbs * 703)/height^2)
mean(bmi)


# Question 6: Sequences --------------------------------------------------------------

seq(from = 0, to = 1, by = 0.1)

# Question 7: Ordering --------------------------------------------------------------

child_names <- c("Alfred","Barbara","James","Jane","John","Judy","Louise","Mary","Ronald","William")
hts <- c(62,58,61,61,59,64,63,61,60,62)
hts_order <- order(hts)
child_names <- child_names[hts_order[1]]
child_names

# Question 8: Missing values --------------------------------------------------------------

mydata <- c(2, 4, 1, 6, 8, 5, NA, 4, 7)
mean(mydata, na.rm=TRUE)
