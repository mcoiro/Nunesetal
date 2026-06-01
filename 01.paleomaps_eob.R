library(chronosphere)
library(visreg)
library(rgplates)
library(raster)
library(viridis)
library(palaeoverse)
map = reconstruct("coastlines", age = 122.75, model="MERDITH2021")


#read datafile
data= read.csv("data/data.csv", header=TRUE)

#set up data for analysis by obtaining the midpoint of the upper and lower ages for each locality
data$age = (as.numeric(data$ageup) + as.numeric(data$agedown)) / 2
data$lat = as.numeric(data$lat)
data$lng = as.numeric(data$lng)

#reconstructing paleocoordinates using the PALEOMAP model
data=  palaeorotate( data, age = "age", model="MERDITH2021")

#save the paleocoordinates
write.table(data, file='output/paleorotation.csv')

#set up the data for the paleomap analysis, using the midpoint age for the epochs
dat = data.frame('localities'= data$locality, 'recon_age' = data$ageapprox, 'paleolat'= data$p_lat, 'paleolng'= data$p_lng)

pdf("output/Figure_2.pdf", width = 6, height = 4)
plot(1:10, ylim = c(90,-90), xlim = c(180,-180), type = "n", xlab = "", ylab = "")
plot(map, add = T, border = NA, col = "gray")
points(dat$paleolat ~ dat$paleolng, col = "darkred", pch = 19)
dev.off()

