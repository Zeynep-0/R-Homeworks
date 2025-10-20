#Exercise 6

Ayame<-read.csv("Ayame.csv", stringsAsFactors = TRUE)

SW<- Ayame$Sepal.Width
PL<-Ayame$Petal.Length
PW<-Ayame$Petal.Width

mean(SW) # 3.057333
var(SW) # 0.1899794
sd(SW) # 0.4358663

mean(PL) # 3.758
var(PL) # 3.116278
sd(PL) # 1.765298

mean(PW) # 1.199333
var(PW) # 0.5810063
sd(PW) # 0.7622377

versicolor<-Ayame[Ayame$Species=="versicolor",]
virginica<-Ayame[Ayame$Species=="virginica",]

class(SW) #"numeric"
class(PL) #"numeric"
class(PW) #"numeric"
class(versicolor) #"data.frame"
class(virginia) #"data.frame"

#Exercise 7

plot(PL,PW,xlab="Petal Length", ylab="Petal Width", xlim=c(1,7),ylim = c(0,2.5),pch=12,cex=1,col="navy")
png("pl-pw-scatterplot.png",width=800,height=550,pointsize=16)
plot(PL,PW,xlab="Petal Length", ylab="Petal Width", xlim=c(1,7),ylim = c(0,2.5),pch=12,cex=1.2,col="navy")
dev.off()

hist(PL,col="pink",xlab="Petal Length",ylim=c(0,40),breaks=seq(1,7,0.5))
png("pl-histogram.png",width=800,height=550,pointsize=16)
hist(PL,col="pink",xlab="Petal Length",ylim=c(0,40),breaks=seq(1,7,0.5))
dev.off()

boxplot(Petal.Length~Species, data = Ayame,col="lightblue")
png("pl-boxplot.png",width=800,height=550,pointsize=16)
boxplot(Petal.Length~Species, data = Ayame,col="lightblue")
dev.off()

install.packages("beeswarm")
library(beeswarm)
boxplot(Petal.Length~Species, data = Ayame,col="lightblue")
beeswarm(Petal.Length~Species, data = Ayame, add=TRUE)
png("pl-boxplot-beeswarm.png",width=600,height=500,pointsize=16)
boxplot(Petal.Length~Species, data = Ayame,col="lightblue")
beeswarm(Petal.Length~Species, data = Ayame, add=TRUE)
dev.off()

boxplot(virginica[,1:4],col="orange")
png("virginica-boxplot.png",width=800,height=550,pointsize=16)
boxplot(virginica[,1:4],col="orange")
dev.off()

#Exercise 8

install.packages("VennDiagram")
library(VennDiagram)
DEG<-read.csv("DEG.csv")
A<-DEG$A
B<-DEG$B
C<-DEG$C
ABNo<-intersect(A,B)
length(ABNo) # 2257
venn.diagram(list(A=A,B=B,C=C),"A-B-C-venn.png")
