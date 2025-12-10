# ==============================================================================
# SECTION 1: BASE R PLOTTING
# ==============================================================================

# -------------------------------------------------------
# 1.1 Pie Charts
# -------------------------------------------------------

# Define data
x <- c(33, 45, 56, 67)
labels <- c('Soaps', 'Detergents', 'Facewashes', 'Fragrances')

# Basic Pie Chart
pie(x, labels, main = 'City Pie Chart', col = rainbow(length(x)))

# Pie Chart with Percentages
# Calculate percentages rounded to 1 decimal place
piepercent <- round(100 * x / sum(x), 1)

# Plot with percentage labels
pie(x,
    labels = piepercent,
    main = 'City Pie Chart (%)',
    col = rainbow(length(x)))

# Add a legend to the top right
legend('topright',
       labels,
       cex = 0.8,
       fill = rainbow(length(x)))

# -------------------------------------------------------
# 1.2 3D Pie Charts
# -------------------------------------------------------
# Note: Requires the 'plotrix' library.
# Ensure it is installed via install.packages('plotrix') if missing.
library(plotrix)

# Define new data for 3D chart
x3d <- c(33, 45, 70, 110)
lbl3d <- c('Soaps', 'Detergents', 'Facewashes', 'Fragrances')

# Plot 3D Pie Chart
pie3D(x3d,
      labels = lbl3d,
      explode = 0.1,
      main = 'Pie Chart of Countries')

# -------------------------------------------------------
# 1.3 Histograms
# -------------------------------------------------------

# Custom Histogram
v <- c(11, 14, 34, 45, 56, 67, 78, 89, 90)

hist(v,
     xlab = 'Random Numbers',
     col = 'green',
     border = 'red',
     xlim = c(0, 90),
     ylim = c(0, 5),
     breaks = 7,
     main = "Histogram of Random Numbers")

# Histogram using 'airquality' dataset
data('airquality')
temperature <- airquality$Temp

# Store histogram object to access counts for labels
h <- hist(temperature, ylim = c(0, 40), main = "Temperature Histogram")

# Add text labels on top of bars
text(h$mids, h$counts, labels = h$counts, adj = c(0.5, -0.5))

# -------------------------------------------------------
# 1.4 Scatter Plots (Base R)
# -------------------------------------------------------

# Basic Scatter Plot
# Note: 'Wind' is capitalized in the airquality dataset
plot(airquality$Ozone, airquality$Wind,
     xlab = 'Ozone Concentration',
     ylab = 'Wind Concentration',
     main = 'Ozone vs Wind',
     col = 'blue',
     pch = 19) # pch=19 makes solid circles

# Matrix Plot (Plots all pairs of variables)
plot(airquality, main = "Scatter Matrix of Airquality")

# -------------------------------------------------------
# 1.5 Box Plots
# -------------------------------------------------------

# Single Variable Boxplot
boxplot(airquality$Solar.R,
        main = "Boxplot of Solar Radiation",
        col = "orange")

# Multiple Variable Boxplots (Columns 1 to 4)
# Note: R indices start at 1. Columns: Ozone, Solar.R, Wind, Temp
boxplot(airquality[, 1:4],
        main = 'Multiple Box Plots',
        col = rainbow(4))


# ==============================================================================
# SECTION 2: GGPLOT2 VISUALIZATION
# ==============================================================================
# Ensure installed via install.packages('ggplot2')
library(ggplot2)

# Load data
data(mtcars)

# -------------------------------------------------------
# 2.1 Data Preparation (Factorizing)
# -------------------------------------------------------
# Convert numerical codes to meaningful factor labels for better plotting
mtcars$gear <- factor(mtcars$gear,
                      levels = c(3, 4, 5),
                      labels = c('3gears', '4gears', '5gears'))

mtcars$am <- factor(mtcars$am,
                    levels = c(0, 1),
                    labels = c('Automatic', 'Manual'))

mtcars$cyl <- factor(mtcars$cyl,
                     levels = c(4, 6, 8),
                     labels = c('4cyl', '6cyl', '8cyl'))

# -------------------------------------------------------
# 2.2 Box Plots (ggplot2)
# -------------------------------------------------------

# Basic Boxplot setup
p1 <- ggplot(mtcars, aes(x = cyl, y = mpg))

# Simple Boxplot
print(p1 + geom_boxplot() + ggtitle("MPG by Cylinder"))

# Boxplot with coordinates flipped
print(p1 + geom_boxplot() + coord_flip() + ggtitle("MPG by Cylinder (Flipped)"))

# Boxplot with Fill Color mapped to Cylinder
print(p1 + geom_boxplot(aes(fill = cyl)) + ggtitle("MPG by Cylinder (Colored)"))

# -------------------------------------------------------
# 2.3 Scatter Plots (ggplot2)
# -------------------------------------------------------

# Scatter plot mapping Size to qsec and Color to Cyl
# Note: aes() is for mapping variables. Fixed colors go outside aes().
ggplot(data = mtcars,
       mapping = aes(x = wt, y = mpg, color = cyl, size = qsec)) +
  geom_point() +
  ggtitle("Scatter Plot: Weight vs MPG")

# -------------------------------------------------------
# 2.4 Bar Charts (ggplot2)
# -------------------------------------------------------
# Using the 'mpg' dataset provided by ggplot2

# Basic Bar Chart (Count of classes)
ggplot(data = mpg, aes(class)) +
  geom_bar() +
  ggtitle("Count of Car Classes")

# Stacked Bar Chart (Fill by Drive type)
ggplot(data = mpg, aes(class)) +
  geom_bar(aes(fill = drv)) +
  ggtitle("Stacked Bar Chart")

# Dodged Bar Chart (Side-by-side bars)
ggplot(data = mpg, aes(class)) +
  geom_bar(aes(fill = drv), position = 'dodge') +
  ggtitle("Dodged Bar Chart")

# -------------------------------------------------------
# 2.5 Additional Scatter Examples (ggplot2)
# -------------------------------------------------------

# Basic Point
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy))

# Point with Color mapping
ggplot(data = mpg) +
  geom_point(mapping = aes(x = displ, y = hwy, color = class))


# ==============================================================================
# SECTION 3: INTERACTIVE PLOTS (PLOTLY)
# ==============================================================================
# Ensure installed via install.packages('plotly')
library(plotly)

# -------------------------------------------------------
# 3.1 Interactive Scatter Plots
# -------------------------------------------------------

# Plot 1: Custom Marker Styles
p_custom <- plot_ly(data = mtcars,
                    x = ~hp,
                    y = ~wt,
                    type = 'scatter',
                    mode = 'markers',
                    marker = list(size = 10,
                                  color = 'rgba(255,193,10, .9)',
                                  line = list(color = 'rgba(152,0,0, .8)', width = 2)))
# Render plot
p_custom

# Plot 2: Mapping Color and Size to Variables
# Note: 'size' argument in plot_ly usually expects a numeric reference
p_dynamic <- plot_ly(data = mtcars,
                     x = ~hp,
                     y = ~wt,
                     type = 'scatter',
                     mode = 'markers',
                     color = ~hp,
                     size = ~hp)
# Render plot
p_dynamic