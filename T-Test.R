#Author: Dihon James, Date: 09/22/06, Purpose: To perform T-Test

# Create variables x and y with some dymmy dataset

x = rnorm(10)
y = rnorm(10)

# Make a normal distribution plot/curve for refernce

pts = seq(-4.5,4.5,length=100)
plot(pts,dt(pts,df=9),col='red',type='l')

#Add x and y points on existing plot window
lines(density(x),col='green')
lines(density(y),col='blue')

#Add another curve, color Yellow with 100 points betwween 2 to 4
curve(dt(x, df=9), from=2, to=4, col='yellow', add=TRUE)

#Apply the T-test function to check differences between variables x and y

ttest = t.test(x,y)