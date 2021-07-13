# Libraries
library(tidyverse)
library(plotly)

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

plot(height~plot,
        data = e_data,
        xlim = c(35, 41),
        main = "Height Comparison: Manual to Pipeline",
        xlab = "Plot",
        ylab = "Height",
        col = "orange"
  )
h <- data.frame(h_data, h$height, h$plot)
points( h$plot, h$height, 
        xlim = c(35,41),
        lty = 2, lwd = 2, 
        col = "blue"
  )

labels <- c("Pipeline", "Manual")  
#
legend("bottomright", legend = labels,
       cex = 0.6,
       inset = 0.01,
       fill = c("orange","blue"))

