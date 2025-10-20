#Exercise 1

Z<- 2 # Assign 2 to variable Z
T<- 12 # Assign 12 to variable T

z <- 24 # Assign 24 to variable z
t <- 4 # Assign 4 to variable t

H <- (-z)+4*T-(abs(z-t*(-90))*Z) # Assign the calculation result to "H"

H # Result= -744

z*H*T*Z*(-t) # Result= 1714176


# Exercise 2

V1 <- c(4.7, 2.2, 2.8, 3.0, 4.2)

sum((V1-mean(V1))^2)/(length(V1)-1)
sqrt(sum((V1-mean(V1))^2)/(length(V1)-1))

var(V1)
sd(V1)

V2 <- c(2.2, 1.1, 3.3, 4.4, 5.5, 6.6, 7.7, 8.8)
V3 <- V2[V2<6]

V2[3]
V2[5]

sum(V2) # Result= 39.6
mean(V2) # Result= 4.95
median(V2) # Result= 4.95
var(V2) # Result= 7.26
sd(V2) # Result= 2.694439

sum(V2)/length(V2) #Result= 4.95


# Exercise 3

x1 <- c(13,10,11,15,9,7,12,13,8,10,12.4,13.1,7.5,8.2,12.3,11,11.5,11.9,
        9.1,10,12,11.8,10.7,10.1,11.3) 
mean(x1) #Result= 10.836
var(x1) #Result= 3.824067
sd(x1) #Result= 1.955522

x2 <- x1*0.39
mean(x2) #Result= 4.22604
var(x2) #Result= 0.5816405
sd(x2) #Result= 0.7626536

# mean of x2 is 0.39 times of the mean of x1 (mean(x2)=mean(x1)*0.39)
# variance of x2 is square of 0.39 times of the variance of x1 (var(x2)=var(x1)*(0.39)^2)


# Exercise 4

V5 <- c("ABACDBCA", "ABCBDBCB", "ABCDBACB", "ABCBCBDB", "ABDCBACB", "ABCBDBCA",
        "ABDBCBDB")
V6 <- c("ABABDBCB", "ABCDBACB", "ABCDCDBC", "ABCBDBCA", "ABCCBDCA", "ABCDCDBA",
        "ABDABACB")
intersect(V5, V6) #"ABCDBACB" "ABCBDBCA"
union(V5,V6) #"ABACDBCA" "ABCBDBCB" "ABCDBACB" "ABCBCBDB" "ABDCBACB" "ABCBDBCA" "ABDBCBDB" "ABABDBCB" "ABCDCDBC" "ABCCBDCA" "ABCDCDBA" "ABDABACB"
V7 <- union(V5,V6) 
length(V7) # 12



# Exercise 5

D2 <- data.frame("Height"=c(9.3,8.5,9.0,6.5,6.7,6.1),"Width"=c(4.5,4.3,4.6,3.1,3.3,3.2),"Species"=c("A","A","A","B","B","B"))
D2

D3<- D2[1:3,1]
class(D3) #numeric, a vector

