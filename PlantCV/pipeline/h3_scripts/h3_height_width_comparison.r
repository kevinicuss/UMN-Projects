# Libraries
library(tidyverse)
library(plotly)

# Kevin Propst 5/31/2021
# Comparison of Hand data from H3 experiment compared to Pipeline data.
# We performed this analysis to see if there was any huge difference between the 2.

e_data <- read_delim("/Users/propst/Documents/pipeline_photo_output/h3_output/h3_con_data_full.txt", 
                     col_names=TRUE, 
                     delim="\t"
)

# Load the Hirsch data
h_data <- read_delim("/Users/propst/Documents/hand_data/con_hand_data.txt", 
                     col_names=TRUE, 
                     delim="\t"
                  )
e <- data.frame(e_data)
e_drop <- e[ c(0:13)]
n <- nrow(e)
n
e_drop[n-91:n, ]

plot(width~height,
        data = e_data,
        main = "H3 Width Comparison to Height",
        xlab = "Plant Height",
        ylab = "Plant Width",
        col = "orange"
)
h <- data.frame(h_data)
points( h$width, h$height, lty = 2, lwd = 2, col = "blue")

labels <- c("Pipeline", "Manual")  
#
legend("topleft", legend = labels,
       cex = 0.6,
       inset = 0.01,
       fill = c("orange","blue"))
