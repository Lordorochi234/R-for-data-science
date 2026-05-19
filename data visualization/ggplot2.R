# installing tidyverse
install.packages('tidyverse')

#loading tidyverse
require(tidyverse)


# In addition to tidyverse, we will also use the palmerpenguins package, which includes the penguins dataset containing body measurements for penguins on three islands in the Palmer Archipelago, and the ggthemes package, which offers a colorblind safe color palette.
# creating a ggplot
# You begin a plot with the function ggplot(), defining a plot object then add layers to.
#The first argument of ggplot() is the dataset to use in the graph and so
#ggplot(data = penguins), creates an empty graph that is primed to display the penguins data, 
#but since we haven't told it how to visualize it yet, for now it's empty.
library(tidyverse)
ggplot(data = mtcars)

#Next we need to tell ggplot() how the information from our data will
#be visually represented. The mapping argument of the ggplot() defines how
#variables in yr dataset are mapped to visual properties (aesthetics) of your plot.
#The mapping argument is always defined in the aes() function, and x and y arguments of
#aes() specify which variables to map to the x and y axes.
#For now we will only map flipper length to the x aesthetic and body mass to the y aesthetic.

#Its clear where flipper lengths will be displayed (on the x-axis) and the body mass on the y-axis.
#But the penguins themselves are not on the plot. This is because
#we have not yet articulated, in our code, how to represent the observations 
#from our data frame on our plot.

# We nee to define a geom:
#the geometric object that a plot uses to rep data. 
#Plots are defined by the type of geoms the plots use.
# i.e bar geoms (geom_bar()), line charts use line geoms(geom_line()), boxplots use
#(geom_boxplots()), scatterplots use point geoms (geom_point())

#The function geom_point() adds a layer of points to your plot, which
#creates scatterplot.

ggplot(
  data = mtcars,
  mapping = aes(x = cyl, y = hp, color = disp)
) +
  geom_point() +
  geom_smooth(method = 'lm')

#> Warning: Removed 2 rows containing missing values or values outside the scale range
#> (`geom_point()`).

# Adding aesthetics and layers
#Now lets add a one more layer: a smooth curve displaying the relationship between body mass and flipper length.
# Since this is a new geometric object representing our data, we will add a new geom as a layer on top of our point geom: geom_smooth(). And we will specify that we want to draw the line of best fit based on a linear model with method = "lm".
