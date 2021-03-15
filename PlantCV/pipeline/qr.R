# Load necessary R libraries
library(fields)
library(qrcode)

# Change to output directory for qrcodes
setwd("C:/Users/taraa/Documents/QR_code/")

# Store the qrcode as a matrix
qr<-qrcode_gen('Plot:29;Experiment:H3;Planted:03-05-2021;SeedSource:SP18:20204;SeedYear:18;Genotype:B73;Treatment:control', mask=1, dataOutput=TRUE, ErrorCorrectionLevel="L")

# Setup pdf output
pdf("H3_qrcode_29.pdf", height=8.5, width=11, pointsize=18)

# Setup blank plot: remove as much border on page as possible
par(mai=c(0, 0, .1, 0))
plot(c(0,10), c(0,10), type="n", axes=F, xlab="", ylab="")

# Add border around plot -> probably remove in final version
rect(xleft=0, ybottom=0, xright=10, ytop=10, border="red", lwd=15)

# Add the qr image to plot in lower left hand
add.image(1.5, 8.25, qr, col=gray((32:0)/32), image.width=.25, image.height=.25)

# Add red lines to mark regions of page
lines(c(3, 3), c(6.5,10), type="l", lwd=15, col="red", lend=1)
lines(c(0,10), c(6.5,6.5), type="l", lwd=15, col="red", lend=1)

# Add boxes to mark day of picture, with text inside
rect(xleft=0.5, ybottom=5, xright=1.5, ytop=6, border="blue", lwd=10)
text(1,5.5, labels="Day4")

rect(xleft=0.5, ybottom=3.5, xright=1.5, ytop=4.5, border="blue", lwd=10)
text(1,4, labels="Day5")

rect(xleft=0.5, ybottom=2, xright=1.5, ytop=3, border="blue", lwd=10)
text(1,2.5, labels="Day6")

rect(xleft=0.5, ybottom=.5, xright=1.5, ytop=1.5, border="blue", lwd=10)
text(1,1, labels="Day7")

rect(xleft=2, ybottom=5, xright=3, ytop=6, border="blue", lwd=10)
text(2.5,5.5, labels="Day8")

rect(xleft=2, ybottom=3.5, xright=3, ytop=4.5, border="blue", lwd=10)
text(2.5,4, labels="Day9")

rect(xleft=2, ybottom=2, xright=3, ytop=3, border="blue", lwd=10)
text(2.5,2.5, labels="Day10")

rect(xleft=2, ybottom=.5, xright=3, ytop=1.5, border="blue", lwd=10)
text(2.5,1, labels="Day11")

rect(xleft=3.5, ybottom=5, xright=4.5, ytop=6, border="blue", lwd=10)
text(4,5.5, labels="Day12")

rect(xleft=3.5, ybottom=3.5, xright=4.5, ytop=4.5, border="blue", lwd=10)
text(4,4, labels="Day13")

rect(xleft=3.5, ybottom=2, xright=4.5, ytop=3, border="blue", lwd=10)
text(4,2.5, labels="Day14")

rect(xleft=3.5, ybottom=.5, xright=4.5, ytop=1.5, border="blue", lwd=10)
text(4,1, labels="Day15")

rect(xleft=5, ybottom=5, xright=6, ytop=6, border="blue", lwd=10)
text(5.5,5.5, labels="Day16")

rect(xleft=5, ybottom=3.5, xright=6, ytop=4.5, border="blue", lwd=10)
text(5.5,4, labels="Day17")

rect(xleft=5, ybottom=2, xright=6, ytop=3, border="blue", lwd=10)
text(5.5,2.5, labels="Day18")

rect(xleft=5, ybottom=.5, xright=6, ytop=1.5, border="blue", lwd=10)
text(5.5,1, labels="Day19")

rect(xleft=6.5, ybottom=5, xright=7.5, ytop=6, border="blue", lwd=10)
text(7,5.5, labels="Day20")

rect(xleft=6.5, ybottom=3.5, xright=7.5, ytop=4.5, border="blue", lwd=10)
text(7,4, labels="Day21")

rect(xleft=6.5, ybottom=2, xright=7.5, ytop=3, border="blue", lwd=10)
text(7,2.5, labels="Day22")

rect(xleft=6.5, ybottom=.5, xright=7.5, ytop=1.5, border="blue", lwd=10)
text(7,1, labels="Day23")

rect(xleft=8, ybottom=5, xright=9, ytop=6, border="blue", lwd=10)
text(8.5,5.5, labels="Day24")

rect(xleft=8, ybottom=3.5, xright=9, ytop=4.5, border="blue", lwd=10)
text(8.5,4, labels="Day25")

rect(xleft=8, ybottom=2, xright=9, ytop=3, border="blue", lwd=10)
text(8.5,2.5, labels="Day26")

rect(xleft=8, ybottom=.5, xright=9, ytop=1.5, border="blue", lwd=10)
text(8.5,1, labels="Day27")

# Write text in top panel for manual backup checking of picture if need to
text(6.5,8.25, labels="Plot: 29; Experiment: H3;\nPlanted: 03-05-2021;\nSeedSource: SP18:20204;\nSeedYear: 18; Genotype: B73;\nTreatment: control", col="black", cex=1.5)

# Turn off pdf
dev.off()

########

# Store the qrcode as a matrix
qr<-qrcode_gen('Plot:29;Experiment:H3;Planted:03-05-2021;SeedSource:SP18:20204;SeedYear:18;Genotype:B73;Treatment:control', mask=1, dataOutput=TRUE, ErrorCorrectionLevel="L")

# Setup pdf output
pdf("H3_qrcode_29.pdf", height=8.5, width=11, pointsize=18)

# Setup blank plot: remove as much border on page as possible
par(mai=c(0, 0, .1, 0))
plot(c(0,10), c(0,10), type="n", axes=F, xlab="", ylab="")

# Add border around plot -> probably remove in final version
rect(xleft=0, ybottom=0, xright=10, ytop=10, border="red", lwd=15)

# Add the qr image to plot in lower left hand
add.image(1.5, 8.25, qr, col=gray((32:0)/32), image.width=.25, image.height=.25)

# Add red lines to mark regions of page
lines(c(3, 3), c(6.5,10), type="l", lwd=15, col="red", lend=1)
lines(c(0,10), c(6.5,6.5), type="l", lwd=15, col="red", lend=1)

# Add boxes to mark day of picture, with text inside
rect(xleft=0.5, ybottom=5, xright=1.5, ytop=6, border="blue", lwd=10)
text(1,5.5, labels="Day4")

rect(xleft=0.5, ybottom=3.5, xright=1.5, ytop=4.5, border="blue", lwd=10)
text(1,4, labels="Day5")

rect(xleft=0.5, ybottom=2, xright=1.5, ytop=3, border="blue", lwd=10)
text(1,2.5, labels="Day6")

rect(xleft=0.5, ybottom=.5, xright=1.5, ytop=1.5, border="blue", lwd=10)
text(1,1, labels="Day7")

rect(xleft=2, ybottom=5, xright=3, ytop=6, border="blue", lwd=10)
text(2.5,5.5, labels="Day8")

rect(xleft=2, ybottom=3.5, xright=3, ytop=4.5, border="blue", lwd=10)
text(2.5,4, labels="Day9")

rect(xleft=2, ybottom=2, xright=3, ytop=3, border="blue", lwd=10)
text(2.5,2.5, labels="Day10")

rect(xleft=2, ybottom=.5, xright=3, ytop=1.5, border="blue", lwd=10)
text(2.5,1, labels="Day11")

rect(xleft=3.5, ybottom=5, xright=4.5, ytop=6, border="blue", lwd=10)
text(4,5.5, labels="Day12")

rect(xleft=3.5, ybottom=3.5, xright=4.5, ytop=4.5, border="blue", lwd=10)
text(4,4, labels="Day13")

rect(xleft=3.5, ybottom=2, xright=4.5, ytop=3, border="blue", lwd=10)
text(4,2.5, labels="Day14")

rect(xleft=3.5, ybottom=.5, xright=4.5, ytop=1.5, border="blue", lwd=10)
text(4,1, labels="Day15")

rect(xleft=5, ybottom=5, xright=6, ytop=6, border="blue", lwd=10)
text(5.5,5.5, labels="Day16")

rect(xleft=5, ybottom=3.5, xright=6, ytop=4.5, border="blue", lwd=10)
text(5.5,4, labels="Day17")

rect(xleft=5, ybottom=2, xright=6, ytop=3, border="blue", lwd=10)
text(5.5,2.5, labels="Day18")

rect(xleft=5, ybottom=.5, xright=6, ytop=1.5, border="blue", lwd=10)
text(5.5,1, labels="Day19")

rect(xleft=6.5, ybottom=5, xright=7.5, ytop=6, border="blue", lwd=10)
text(7,5.5, labels="Day20")

rect(xleft=6.5, ybottom=3.5, xright=7.5, ytop=4.5, border="blue", lwd=10)
text(7,4, labels="Day21")

rect(xleft=6.5, ybottom=2, xright=7.5, ytop=3, border="blue", lwd=10)
text(7,2.5, labels="Day22")

rect(xleft=6.5, ybottom=.5, xright=7.5, ytop=1.5, border="blue", lwd=10)
text(7,1, labels="Day23")

rect(xleft=8, ybottom=5, xright=9, ytop=6, border="blue", lwd=10)
text(8.5,5.5, labels="Day24")

rect(xleft=8, ybottom=3.5, xright=9, ytop=4.5, border="blue", lwd=10)
text(8.5,4, labels="Day25")

rect(xleft=8, ybottom=2, xright=9, ytop=3, border="blue", lwd=10)
text(8.5,2.5, labels="Day26")

rect(xleft=8, ybottom=.5, xright=9, ytop=1.5, border="blue", lwd=10)
text(8.5,1, labels="Day27")

# Write text in top panel for manual backup checking of picture if need to
text(6.5,8.25, labels="Plot: 29; Experiment: H3;\nPlanted: 03-05-2021;\nSeedSource: SP18:20204;\nSeedYear: 18; Genotype: B73;\nTreatment: control", col="black", cex=1.5)

# Turn off pdf
dev.off()

########

# Store the qrcode as a matrix
qr<-qrcode_gen('Plot:30;Experiment:H3;Planted:03-05-2021;SeedSource:SP18:20204;SeedYear:18;Genotype:B73;Treatment:control', mask=1, dataOutput=TRUE, ErrorCorrectionLevel="L")

# Setup pdf output
pdf("H3_qrcode_30.pdf", height=8.5, width=11, pointsize=18)

# Setup blank plot: remove as much border on page as possible
par(mai=c(0, 0, .1, 0))
plot(c(0,10), c(0,10), type="n", axes=F, xlab="", ylab="")

# Add border around plot -> probably remove in final version
rect(xleft=0, ybottom=0, xright=10, ytop=10, border="red", lwd=15)

# Add the qr image to plot in lower left hand
add.image(1.5, 8.25, qr, col=gray((32:0)/32), image.width=.25, image.height=.25)

# Add red lines to mark regions of page
lines(c(3, 3), c(6.5,10), type="l", lwd=15, col="red", lend=1)
lines(c(0,10), c(6.5,6.5), type="l", lwd=15, col="red", lend=1)

# Add boxes to mark day of picture, with text inside
rect(xleft=0.5, ybottom=5, xright=1.5, ytop=6, border="blue", lwd=10)
text(1,5.5, labels="Day4")

rect(xleft=0.5, ybottom=3.5, xright=1.5, ytop=4.5, border="blue", lwd=10)
text(1,4, labels="Day5")

rect(xleft=0.5, ybottom=2, xright=1.5, ytop=3, border="blue", lwd=10)
text(1,2.5, labels="Day6")

rect(xleft=0.5, ybottom=.5, xright=1.5, ytop=1.5, border="blue", lwd=10)
text(1,1, labels="Day7")

rect(xleft=2, ybottom=5, xright=3, ytop=6, border="blue", lwd=10)
text(2.5,5.5, labels="Day8")

rect(xleft=2, ybottom=3.5, xright=3, ytop=4.5, border="blue", lwd=10)
text(2.5,4, labels="Day9")

rect(xleft=2, ybottom=2, xright=3, ytop=3, border="blue", lwd=10)
text(2.5,2.5, labels="Day10")

rect(xleft=2, ybottom=.5, xright=3, ytop=1.5, border="blue", lwd=10)
text(2.5,1, labels="Day11")

rect(xleft=3.5, ybottom=5, xright=4.5, ytop=6, border="blue", lwd=10)
text(4,5.5, labels="Day12")

rect(xleft=3.5, ybottom=3.5, xright=4.5, ytop=4.5, border="blue", lwd=10)
text(4,4, labels="Day13")

rect(xleft=3.5, ybottom=2, xright=4.5, ytop=3, border="blue", lwd=10)
text(4,2.5, labels="Day14")

rect(xleft=3.5, ybottom=.5, xright=4.5, ytop=1.5, border="blue", lwd=10)
text(4,1, labels="Day15")

rect(xleft=5, ybottom=5, xright=6, ytop=6, border="blue", lwd=10)
text(5.5,5.5, labels="Day16")

rect(xleft=5, ybottom=3.5, xright=6, ytop=4.5, border="blue", lwd=10)
text(5.5,4, labels="Day17")

rect(xleft=5, ybottom=2, xright=6, ytop=3, border="blue", lwd=10)
text(5.5,2.5, labels="Day18")

rect(xleft=5, ybottom=.5, xright=6, ytop=1.5, border="blue", lwd=10)
text(5.5,1, labels="Day19")

rect(xleft=6.5, ybottom=5, xright=7.5, ytop=6, border="blue", lwd=10)
text(7,5.5, labels="Day20")

rect(xleft=6.5, ybottom=3.5, xright=7.5, ytop=4.5, border="blue", lwd=10)
text(7,4, labels="Day21")

rect(xleft=6.5, ybottom=2, xright=7.5, ytop=3, border="blue", lwd=10)
text(7,2.5, labels="Day22")

rect(xleft=6.5, ybottom=.5, xright=7.5, ytop=1.5, border="blue", lwd=10)
text(7,1, labels="Day23")

rect(xleft=8, ybottom=5, xright=9, ytop=6, border="blue", lwd=10)
text(8.5,5.5, labels="Day24")

rect(xleft=8, ybottom=3.5, xright=9, ytop=4.5, border="blue", lwd=10)
text(8.5,4, labels="Day25")

rect(xleft=8, ybottom=2, xright=9, ytop=3, border="blue", lwd=10)
text(8.5,2.5, labels="Day26")

rect(xleft=8, ybottom=.5, xright=9, ytop=1.5, border="blue", lwd=10)
text(8.5,1, labels="Day27")

# Write text in top panel for manual backup checking of picture if need to
text(6.5,8.25, labels="Plot: 30; Experiment: H3;\nPlanted: 03-05-2021;\nSeedSource: SP18:20204;\nSeedYear: 18; Genotype: B73;\nTreatment: control", col="black", cex=1.5)

# Turn off pdf
dev.off()

########

# Store the qrcode as a matrix
qr<-qrcode_gen('Plot:31;Experiment:H3;Planted:03-05-2021;SeedSource:SP18:20204;SeedYear:18;Genotype:B73;Treatment:control', mask=1, dataOutput=TRUE, ErrorCorrectionLevel="L")

# Setup pdf output
pdf("H3_qrcode_31.pdf", height=8.5, width=11, pointsize=18)

# Setup blank plot: remove as much border on page as possible
par(mai=c(0, 0, .1, 0))
plot(c(0,10), c(0,10), type="n", axes=F, xlab="", ylab="")

# Add border around plot -> probably remove in final version
rect(xleft=0, ybottom=0, xright=10, ytop=10, border="red", lwd=15)

# Add the qr image to plot in lower left hand
add.image(1.5, 8.25, qr, col=gray((32:0)/32), image.width=.25, image.height=.25)

# Add red lines to mark regions of page
lines(c(3, 3), c(6.5,10), type="l", lwd=15, col="red", lend=1)
lines(c(0,10), c(6.5,6.5), type="l", lwd=15, col="red", lend=1)

# Add boxes to mark day of picture, with text inside
rect(xleft=0.5, ybottom=5, xright=1.5, ytop=6, border="blue", lwd=10)
text(1,5.5, labels="Day4")

rect(xleft=0.5, ybottom=3.5, xright=1.5, ytop=4.5, border="blue", lwd=10)
text(1,4, labels="Day5")

rect(xleft=0.5, ybottom=2, xright=1.5, ytop=3, border="blue", lwd=10)
text(1,2.5, labels="Day6")

rect(xleft=0.5, ybottom=.5, xright=1.5, ytop=1.5, border="blue", lwd=10)
text(1,1, labels="Day7")

rect(xleft=2, ybottom=5, xright=3, ytop=6, border="blue", lwd=10)
text(2.5,5.5, labels="Day8")

rect(xleft=2, ybottom=3.5, xright=3, ytop=4.5, border="blue", lwd=10)
text(2.5,4, labels="Day9")

rect(xleft=2, ybottom=2, xright=3, ytop=3, border="blue", lwd=10)
text(2.5,2.5, labels="Day10")

rect(xleft=2, ybottom=.5, xright=3, ytop=1.5, border="blue", lwd=10)
text(2.5,1, labels="Day11")

rect(xleft=3.5, ybottom=5, xright=4.5, ytop=6, border="blue", lwd=10)
text(4,5.5, labels="Day12")

rect(xleft=3.5, ybottom=3.5, xright=4.5, ytop=4.5, border="blue", lwd=10)
text(4,4, labels="Day13")

rect(xleft=3.5, ybottom=2, xright=4.5, ytop=3, border="blue", lwd=10)
text(4,2.5, labels="Day14")

rect(xleft=3.5, ybottom=.5, xright=4.5, ytop=1.5, border="blue", lwd=10)
text(4,1, labels="Day15")

rect(xleft=5, ybottom=5, xright=6, ytop=6, border="blue", lwd=10)
text(5.5,5.5, labels="Day16")

rect(xleft=5, ybottom=3.5, xright=6, ytop=4.5, border="blue", lwd=10)
text(5.5,4, labels="Day17")

rect(xleft=5, ybottom=2, xright=6, ytop=3, border="blue", lwd=10)
text(5.5,2.5, labels="Day18")

rect(xleft=5, ybottom=.5, xright=6, ytop=1.5, border="blue", lwd=10)
text(5.5,1, labels="Day19")

rect(xleft=6.5, ybottom=5, xright=7.5, ytop=6, border="blue", lwd=10)
text(7,5.5, labels="Day20")

rect(xleft=6.5, ybottom=3.5, xright=7.5, ytop=4.5, border="blue", lwd=10)
text(7,4, labels="Day21")

rect(xleft=6.5, ybottom=2, xright=7.5, ytop=3, border="blue", lwd=10)
text(7,2.5, labels="Day22")

rect(xleft=6.5, ybottom=.5, xright=7.5, ytop=1.5, border="blue", lwd=10)
text(7,1, labels="Day23")

rect(xleft=8, ybottom=5, xright=9, ytop=6, border="blue", lwd=10)
text(8.5,5.5, labels="Day24")

rect(xleft=8, ybottom=3.5, xright=9, ytop=4.5, border="blue", lwd=10)
text(8.5,4, labels="Day25")

rect(xleft=8, ybottom=2, xright=9, ytop=3, border="blue", lwd=10)
text(8.5,2.5, labels="Day26")

rect(xleft=8, ybottom=.5, xright=9, ytop=1.5, border="blue", lwd=10)
text(8.5,1, labels="Day27")

# Write text in top panel for manual backup checking of picture if need to
text(6.5,8.25, labels="Plot: 31; Experiment: H3;\nPlanted: 03-05-2021;\nSeedSource: SP18:20204;\nSeedYear: 18; Genotype: B73;\nTreatment: control", col="black", cex=1.5)

# Turn off pdf
dev.off()

########

# Store the qrcode as a matrix
qr<-qrcode_gen('Plot:32;Experiment:H3;Planted:03-05-2021;SeedSource:Sp19:10490;SeedYear:19;Genotype:Mo17;Treatment:control', mask=1, dataOutput=TRUE, ErrorCorrectionLevel="L")

# Setup pdf output
pdf("H3_qrcode_32.pdf", height=8.5, width=11, pointsize=18)

# Setup blank plot: remove as much border on page as possible
par(mai=c(0, 0, .1, 0))
plot(c(0,10), c(0,10), type="n", axes=F, xlab="", ylab="")

# Add border around plot -> probably remove in final version
rect(xleft=0, ybottom=0, xright=10, ytop=10, border="red", lwd=15)

# Add the qr image to plot in lower left hand
add.image(1.5, 8.25, qr, col=gray((32:0)/32), image.width=.25, image.height=.25)

# Add red lines to mark regions of page
lines(c(3, 3), c(6.5,10), type="l", lwd=15, col="red", lend=1)
lines(c(0,10), c(6.5,6.5), type="l", lwd=15, col="red", lend=1)

# Add boxes to mark day of picture, with text inside
rect(xleft=0.5, ybottom=5, xright=1.5, ytop=6, border="blue", lwd=10)
text(1,5.5, labels="Day4")

rect(xleft=0.5, ybottom=3.5, xright=1.5, ytop=4.5, border="blue", lwd=10)
text(1,4, labels="Day5")

rect(xleft=0.5, ybottom=2, xright=1.5, ytop=3, border="blue", lwd=10)
text(1,2.5, labels="Day6")

rect(xleft=0.5, ybottom=.5, xright=1.5, ytop=1.5, border="blue", lwd=10)
text(1,1, labels="Day7")

rect(xleft=2, ybottom=5, xright=3, ytop=6, border="blue", lwd=10)
text(2.5,5.5, labels="Day8")

rect(xleft=2, ybottom=3.5, xright=3, ytop=4.5, border="blue", lwd=10)
text(2.5,4, labels="Day9")

rect(xleft=2, ybottom=2, xright=3, ytop=3, border="blue", lwd=10)
text(2.5,2.5, labels="Day10")

rect(xleft=2, ybottom=.5, xright=3, ytop=1.5, border="blue", lwd=10)
text(2.5,1, labels="Day11")

rect(xleft=3.5, ybottom=5, xright=4.5, ytop=6, border="blue", lwd=10)
text(4,5.5, labels="Day12")

rect(xleft=3.5, ybottom=3.5, xright=4.5, ytop=4.5, border="blue", lwd=10)
text(4,4, labels="Day13")

rect(xleft=3.5, ybottom=2, xright=4.5, ytop=3, border="blue", lwd=10)
text(4,2.5, labels="Day14")

rect(xleft=3.5, ybottom=.5, xright=4.5, ytop=1.5, border="blue", lwd=10)
text(4,1, labels="Day15")

rect(xleft=5, ybottom=5, xright=6, ytop=6, border="blue", lwd=10)
text(5.5,5.5, labels="Day16")

rect(xleft=5, ybottom=3.5, xright=6, ytop=4.5, border="blue", lwd=10)
text(5.5,4, labels="Day17")

rect(xleft=5, ybottom=2, xright=6, ytop=3, border="blue", lwd=10)
text(5.5,2.5, labels="Day18")

rect(xleft=5, ybottom=.5, xright=6, ytop=1.5, border="blue", lwd=10)
text(5.5,1, labels="Day19")

rect(xleft=6.5, ybottom=5, xright=7.5, ytop=6, border="blue", lwd=10)
text(7,5.5, labels="Day20")

rect(xleft=6.5, ybottom=3.5, xright=7.5, ytop=4.5, border="blue", lwd=10)
text(7,4, labels="Day21")

rect(xleft=6.5, ybottom=2, xright=7.5, ytop=3, border="blue", lwd=10)
text(7,2.5, labels="Day22")

rect(xleft=6.5, ybottom=.5, xright=7.5, ytop=1.5, border="blue", lwd=10)
text(7,1, labels="Day23")

rect(xleft=8, ybottom=5, xright=9, ytop=6, border="blue", lwd=10)
text(8.5,5.5, labels="Day24")

rect(xleft=8, ybottom=3.5, xright=9, ytop=4.5, border="blue", lwd=10)
text(8.5,4, labels="Day25")

rect(xleft=8, ybottom=2, xright=9, ytop=3, border="blue", lwd=10)
text(8.5,2.5, labels="Day26")

rect(xleft=8, ybottom=.5, xright=9, ytop=1.5, border="blue", lwd=10)
text(8.5,1, labels="Day27")

# Write text in top panel for manual backup checking of picture if need to
text(6.5,8.25, labels="Plot: 32; Experiment: H3;\nPlanted: 03-05-2021;\nSeedSource: Sp19:10490;\nSeedYear: 19; Genotype: Mo17;\nTreatment: control", col="black", cex=1.5)

# Turn off pdf
dev.off()

########

# Store the qrcode as a matrix
qr<-qrcode_gen('Plot:33;Experiment:H3;Planted:03-05-2021;SeedSource:Sp19:10490;SeedYear:19;Genotype:Mo17;Treatment:control', mask=1, dataOutput=TRUE, ErrorCorrectionLevel="L")

# Setup pdf output
pdf("H3_qrcode_33.pdf", height=8.5, width=11, pointsize=18)

# Setup blank plot: remove as much border on page as possible
par(mai=c(0, 0, .1, 0))
plot(c(0,10), c(0,10), type="n", axes=F, xlab="", ylab="")

# Add border around plot -> probably remove in final version
rect(xleft=0, ybottom=0, xright=10, ytop=10, border="red", lwd=15)

# Add the qr image to plot in lower left hand
add.image(1.5, 8.25, qr, col=gray((32:0)/32), image.width=.25, image.height=.25)

# Add red lines to mark regions of page
lines(c(3, 3), c(6.5,10), type="l", lwd=15, col="red", lend=1)
lines(c(0,10), c(6.5,6.5), type="l", lwd=15, col="red", lend=1)

# Add boxes to mark day of picture, with text inside
rect(xleft=0.5, ybottom=5, xright=1.5, ytop=6, border="blue", lwd=10)
text(1,5.5, labels="Day4")

rect(xleft=0.5, ybottom=3.5, xright=1.5, ytop=4.5, border="blue", lwd=10)
text(1,4, labels="Day5")

rect(xleft=0.5, ybottom=2, xright=1.5, ytop=3, border="blue", lwd=10)
text(1,2.5, labels="Day6")

rect(xleft=0.5, ybottom=.5, xright=1.5, ytop=1.5, border="blue", lwd=10)
text(1,1, labels="Day7")

rect(xleft=2, ybottom=5, xright=3, ytop=6, border="blue", lwd=10)
text(2.5,5.5, labels="Day8")

rect(xleft=2, ybottom=3.5, xright=3, ytop=4.5, border="blue", lwd=10)
text(2.5,4, labels="Day9")

rect(xleft=2, ybottom=2, xright=3, ytop=3, border="blue", lwd=10)
text(2.5,2.5, labels="Day10")

rect(xleft=2, ybottom=.5, xright=3, ytop=1.5, border="blue", lwd=10)
text(2.5,1, labels="Day11")

rect(xleft=3.5, ybottom=5, xright=4.5, ytop=6, border="blue", lwd=10)
text(4,5.5, labels="Day12")

rect(xleft=3.5, ybottom=3.5, xright=4.5, ytop=4.5, border="blue", lwd=10)
text(4,4, labels="Day13")

rect(xleft=3.5, ybottom=2, xright=4.5, ytop=3, border="blue", lwd=10)
text(4,2.5, labels="Day14")

rect(xleft=3.5, ybottom=.5, xright=4.5, ytop=1.5, border="blue", lwd=10)
text(4,1, labels="Day15")

rect(xleft=5, ybottom=5, xright=6, ytop=6, border="blue", lwd=10)
text(5.5,5.5, labels="Day16")

rect(xleft=5, ybottom=3.5, xright=6, ytop=4.5, border="blue", lwd=10)
text(5.5,4, labels="Day17")

rect(xleft=5, ybottom=2, xright=6, ytop=3, border="blue", lwd=10)
text(5.5,2.5, labels="Day18")

rect(xleft=5, ybottom=.5, xright=6, ytop=1.5, border="blue", lwd=10)
text(5.5,1, labels="Day19")

rect(xleft=6.5, ybottom=5, xright=7.5, ytop=6, border="blue", lwd=10)
text(7,5.5, labels="Day20")

rect(xleft=6.5, ybottom=3.5, xright=7.5, ytop=4.5, border="blue", lwd=10)
text(7,4, labels="Day21")

rect(xleft=6.5, ybottom=2, xright=7.5, ytop=3, border="blue", lwd=10)
text(7,2.5, labels="Day22")

rect(xleft=6.5, ybottom=.5, xright=7.5, ytop=1.5, border="blue", lwd=10)
text(7,1, labels="Day23")

rect(xleft=8, ybottom=5, xright=9, ytop=6, border="blue", lwd=10)
text(8.5,5.5, labels="Day24")

rect(xleft=8, ybottom=3.5, xright=9, ytop=4.5, border="blue", lwd=10)
text(8.5,4, labels="Day25")

rect(xleft=8, ybottom=2, xright=9, ytop=3, border="blue", lwd=10)
text(8.5,2.5, labels="Day26")

rect(xleft=8, ybottom=.5, xright=9, ytop=1.5, border="blue", lwd=10)
text(8.5,1, labels="Day27")

# Write text in top panel for manual backup checking of picture if need to
text(6.5,8.25, labels="Plot: 33; Experiment: H3;\nPlanted: 03-05-2021;\nSeedSource: Sp19:10490;\nSeedYear: 19; Genotype: Mo17;\nTreatment: control", col="black", cex=1.5)

# Turn off pdf
dev.off()

########

# Store the qrcode as a matrix
qr<-qrcode_gen('Plot:34;Experiment:H3;Planted:03-05-2021;SeedSource:Sp19:10490;SeedYear:19;Genotype:Mo17;Treatment:control', mask=1, dataOutput=TRUE, ErrorCorrectionLevel="L")

# Setup pdf output
pdf("H3_qrcode_34.pdf", height=8.5, width=11, pointsize=18)

# Setup blank plot: remove as much border on page as possible
par(mai=c(0, 0, .1, 0))
plot(c(0,10), c(0,10), type="n", axes=F, xlab="", ylab="")

# Add border around plot -> probably remove in final version
rect(xleft=0, ybottom=0, xright=10, ytop=10, border="red", lwd=15)

# Add the qr image to plot in lower left hand
add.image(1.5, 8.25, qr, col=gray((32:0)/32), image.width=.25, image.height=.25)

# Add red lines to mark regions of page
lines(c(3, 3), c(6.5,10), type="l", lwd=15, col="red", lend=1)
lines(c(0,10), c(6.5,6.5), type="l", lwd=15, col="red", lend=1)

# Add boxes to mark day of picture, with text inside
rect(xleft=0.5, ybottom=5, xright=1.5, ytop=6, border="blue", lwd=10)
text(1,5.5, labels="Day4")

rect(xleft=0.5, ybottom=3.5, xright=1.5, ytop=4.5, border="blue", lwd=10)
text(1,4, labels="Day5")

rect(xleft=0.5, ybottom=2, xright=1.5, ytop=3, border="blue", lwd=10)
text(1,2.5, labels="Day6")

rect(xleft=0.5, ybottom=.5, xright=1.5, ytop=1.5, border="blue", lwd=10)
text(1,1, labels="Day7")

rect(xleft=2, ybottom=5, xright=3, ytop=6, border="blue", lwd=10)
text(2.5,5.5, labels="Day8")

rect(xleft=2, ybottom=3.5, xright=3, ytop=4.5, border="blue", lwd=10)
text(2.5,4, labels="Day9")

rect(xleft=2, ybottom=2, xright=3, ytop=3, border="blue", lwd=10)
text(2.5,2.5, labels="Day10")

rect(xleft=2, ybottom=.5, xright=3, ytop=1.5, border="blue", lwd=10)
text(2.5,1, labels="Day11")

rect(xleft=3.5, ybottom=5, xright=4.5, ytop=6, border="blue", lwd=10)
text(4,5.5, labels="Day12")

rect(xleft=3.5, ybottom=3.5, xright=4.5, ytop=4.5, border="blue", lwd=10)
text(4,4, labels="Day13")

rect(xleft=3.5, ybottom=2, xright=4.5, ytop=3, border="blue", lwd=10)
text(4,2.5, labels="Day14")

rect(xleft=3.5, ybottom=.5, xright=4.5, ytop=1.5, border="blue", lwd=10)
text(4,1, labels="Day15")

rect(xleft=5, ybottom=5, xright=6, ytop=6, border="blue", lwd=10)
text(5.5,5.5, labels="Day16")

rect(xleft=5, ybottom=3.5, xright=6, ytop=4.5, border="blue", lwd=10)
text(5.5,4, labels="Day17")

rect(xleft=5, ybottom=2, xright=6, ytop=3, border="blue", lwd=10)
text(5.5,2.5, labels="Day18")

rect(xleft=5, ybottom=.5, xright=6, ytop=1.5, border="blue", lwd=10)
text(5.5,1, labels="Day19")

rect(xleft=6.5, ybottom=5, xright=7.5, ytop=6, border="blue", lwd=10)
text(7,5.5, labels="Day20")

rect(xleft=6.5, ybottom=3.5, xright=7.5, ytop=4.5, border="blue", lwd=10)
text(7,4, labels="Day21")

rect(xleft=6.5, ybottom=2, xright=7.5, ytop=3, border="blue", lwd=10)
text(7,2.5, labels="Day22")

rect(xleft=6.5, ybottom=.5, xright=7.5, ytop=1.5, border="blue", lwd=10)
text(7,1, labels="Day23")

rect(xleft=8, ybottom=5, xright=9, ytop=6, border="blue", lwd=10)
text(8.5,5.5, labels="Day24")

rect(xleft=8, ybottom=3.5, xright=9, ytop=4.5, border="blue", lwd=10)
text(8.5,4, labels="Day25")

rect(xleft=8, ybottom=2, xright=9, ytop=3, border="blue", lwd=10)
text(8.5,2.5, labels="Day26")

rect(xleft=8, ybottom=.5, xright=9, ytop=1.5, border="blue", lwd=10)
text(8.5,1, labels="Day27")

# Write text in top panel for manual backup checking of picture if need to
text(6.5,8.25, labels="Plot: 34; Experiment: H3;\nPlanted: 03-05-2021;\nSeedSource: Sp19:10490;\nSeedYear: 19; Genotype: Mo17;\nTreatment: control", col="black", cex=1.5)

# Turn off pdf
dev.off()

########

