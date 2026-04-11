# ================================
# LOAD DATA
# ================================
data <- read.csv("house_data.csv")

# ================================
# LIBRARIES
# ================================
library(ggplot2)
library(dplyr)
library(corrplot)

# ================================
# RENAME COLUMNS
# ================================
colnames(data)[colnames(data) == "Main_City_Distance"] <- "city_distance"
colnames(data)[colnames(data) == "Property_Type"] <- "property_type"
colnames(data)[colnames(data) == "Nearby_Facilities"] <- "amenities"
colnames(data)[colnames(data) == "House_Face"] <- "house_face"
colnames(data)[colnames(data) == "Crime_Rate"] <- "crime_rate"

# ================================
# DATA CLEANING
# ================================
data$mainroad <- as.factor(data$mainroad)
data$guestroom <- as.factor(data$guestroom)
data$basement <- as.factor(data$basement)
data$hotwaterheating <- as.factor(data$hotwaterheating)
data$airconditioning <- as.factor(data$airconditioning)
data$furnishingstatus <- as.factor(data$furnishingstatus)
data$property_type <- as.factor(data$property_type)

# ================================
# NEW FEATURE
# ================================
data$price_per_area <- data$price / data$area

# ================================
# CREATE FOLDER
# ================================
dir.create("graphs", showWarnings = FALSE)

# ================================
# Q1 HISTOGRAM (AREA)
# ================================
png("graphs/Q1_hist_area.png")
ggplot(data, aes(area)) +
  geom_histogram(fill="blue", bins=6) +
  ggtitle("Area Distribution")
dev.off()

# ================================
# Q2 LINE CHART
# ================================
png("graphs/Q2_line.png")
ggplot(data, aes(area, price)) +
  geom_line(color="red") +
  ggtitle("Area vs Price (Line)")
dev.off()

# ================================
# Q3 BAR (BEDROOMS)
# ================================
png("graphs/Q3_bar_bed.png")
ggplot(data, aes(factor(bedrooms))) +
  geom_bar(fill="green") +
  ggtitle("Bedrooms Count")
dev.off()

# ================================
# Q4 PIE (FURNISHING)
# ================================
png("graphs/Q4_pie_furnish.png")
pie(table(data$furnishingstatus),
    col=rainbow(3),
    main="Furnishing Status")
dev.off()

# ================================
# Q5 BOXPLOT
# ================================
png("graphs/Q5_box.png")
ggplot(data, aes(y=price)) +
  geom_boxplot(fill="orange") +
  ggtitle("Price Distribution")
dev.off()

# ================================
# Q6 SCATTER
# ================================
png("graphs/Q6_scatter.png")
ggplot(data, aes(area, price)) +
  geom_point(color="purple") +
  ggtitle("Area vs Price")
dev.off()

# ================================
# Q7 BAR MAINROAD
# ================================
png("graphs/Q7_bar_mainroad.png")
ggplot(data, aes(mainroad)) +
  geom_bar(fill="cyan") +
  ggtitle("Main Road Houses")
dev.off()

# ================================
# Q8 PIE PROPERTY
# ================================
png("graphs/Q8_pie_property.png")
pie(table(data$property_type),
    col=rainbow(3),
    main="Property Type")
dev.off()

# ================================
# Q9 HISTOGRAM PRICE
# ================================
png("graphs/Q9_hist_price.png")
ggplot(data, aes(price)) +
  geom_histogram(fill="pink", bins=6) +
  ggtitle("Price Distribution")
dev.off()

# ================================
# Q10 LINE DISTANCE
# ================================
png("graphs/Q10_line_distance.png")
ggplot(data, aes(city_distance, price)) +
  geom_line(color="blue") +
  ggtitle("Distance vs Price")
dev.off()

# ================================
# Q11 BAR PARKING
# ================================
png("graphs/Q11_bar_parking.png")
ggplot(data, aes(factor(parking))) +
  geom_bar(fill="yellow") +
  ggtitle("Parking Count")
dev.off()

# ================================
# Q12 SCATTER COLOR
# ================================
png("graphs/Q12_scatter_color.png")
ggplot(data, aes(area, price, color=furnishingstatus)) +
  geom_point(size=3) +
  ggtitle("Area vs Price (Furnishing)")
dev.off()

# ================================
# Q13 DENSITY
# ================================
png("graphs/Q13_density.png")
ggplot(data, aes(area)) +
  geom_density(fill="blue", alpha=0.3) +
  ggtitle("Area Density")
dev.off()

# ================================
# Q14 BOX STORIES
# ================================
png("graphs/Q14_box_stories.png")
ggplot(data, aes(factor(stories), price)) +
  geom_boxplot(fill="green") +
  ggtitle("Stories vs Price")
dev.off()

# ================================
# Q15 BAR BATHROOMS
# ================================
png("graphs/Q15_bar_bath.png")
ggplot(data, aes(factor(bathrooms))) +
  geom_bar(fill="red") +
  ggtitle("Bathrooms Count")
dev.off()

# ================================
# Q16 PIE MAINROAD
# ================================
png("graphs/Q16_pie_mainroad.png")
pie(table(data$mainroad),
    col=rainbow(2),
    main="Main Road Distribution")
dev.off()

# ================================
# Q17 SCATTER BATH AREA
# ================================
png("graphs/Q17_scatter_bath.png")
ggplot(data, aes(bathrooms, area)) +
  geom_point(color="black") +
  ggtitle("Bathrooms vs Area")
dev.off()

# ================================
# Q18 HIST PARKING
# ================================
png("graphs/Q18_hist_parking.png")
ggplot(data, aes(parking)) +
  geom_histogram(fill="orange", bins=5) +
  ggtitle("Parking Distribution")
dev.off()

# ================================
# Q19 BOX FURNISHING
# ================================
png("graphs/Q19_box_furnish.png")
ggplot(data, aes(furnishingstatus, price)) +
  geom_boxplot(fill="purple") +
  ggtitle("Furnishing vs Price")
dev.off()

# ================================
# Q20 MULTI SCATTER

# ================================
png("graphs/Q20_multi.png")
ggplot(data, aes(area, price, color=factor(stories))) +
  geom_point(size=3) +
  ggtitle("Area vs Price by Stories")
dev.off()

# ================================
# DONE
# ================================
cat("All 20 variety graphs created successfully ✅")