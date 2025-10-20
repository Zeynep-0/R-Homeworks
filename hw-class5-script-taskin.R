#Exercise 9
Test2022<-read.csv("Test2022.csv")
Bio<-Test2022$Biology

length(Bio[Bio>=60])/length(Bio)#percentage of people who scored more than 60
#result: 0.3232, 32%

qnorm(0.9,mean(Bio),sd(Bio)) #number of points needed to be in top 10%
#result: 65.89

Math<-Test2022$Math
length(Math[Math>30 & Math<50])/length(Math) #43%
length(Bio[Bio>30 & Bio<50])/length(Bio) #20%

1-pnorm(80, 57.5, 9.5)#0.0089, 89 people

#Exercise 10
Math.norm<-scale(Math)
length(Math.norm[Math.norm<2 & Math.norm>-2])/length(Math.norm)# 0.9565, 95%

Bio.norm<-scale(Bio)
length(Bio.norm[Bio.norm<2 & Bio.norm>-2])/length(Bio.norm) # 0.9528, 95%

#Exercise 11
Bio<-Test2022$Biology
mean(Bio)#55.9606
var(Bio)#60.12946
sd(Bio)#7.754319

for(i in 1:5){
  B10<-sample(Bio,10)
  print(mean(B10))
  print(sd(B10))
}
#1st run
#mean: 54.1
#standard deviation: 7.460265

#2nd run
#mean: 59.4
#standard deviation: 6.586181

#3rd run
#mean: 52.7
#standard deviation: 4.083844

#4th run
#mean: 56.9
#standard deviation: 10.8776

#5th run
#mean: 57.2
#standard deviation: 5.865151


B10m<-c()
for(i in 1:1000){
  B10<-sample(Bio,10)
  B10m[i]<-mean(B10)
}

mean(B10m) #56.0017
sd(B10m) #2.437114

#Population mean and sample mean is really close to each other
#Standard deviation of the sample is much smaller than population' standard deviation.
#Because population has the actual data and the sample is made out of sample means. 
#Sample means are much closer to each other than the actual population

Bio10<- sample(Bio,10)
mean(Bio10)#51.9
sd(Bio10)/(sqrt(10))#1.996942

qt(0.1,length(Bio)-1)#-1.281636
qt(1-0.1,length(Bio)-1)#1.281636
mean(Bio)+1.28*(sd(Bio)/sqrt(length(Bio)))#56.05986
mean(Bio)-1.28*(sd(Bio)/sqrt(length(Bio)))#55.86134
#confidence interval is 55.86~56.05

Bio25<-sample(Bio,25)
mean(Bio25)#56.92
sd(Bio25)/(sqrt(25))#1.985716
qt(0.025,24)#-2.063899
qt(1-0.025,24)#2.063899
mean(Bio)+2.06*(sd(Bio25)/sqrt(length(Bio25)))#60.05117
mean(Bio)-2.06*(sd(Bio25)/sqrt(length(Bio25)))#51.87003
#confidence interval is 51.87~60.05