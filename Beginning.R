# model1<-'hello'
# class(model1)
# print(paste('hello','world'))
# print(paste('hello','world',sep = '-'))
# paste0('hello','world')
# sprintf('%s is %f feet tall','ashely',5.1)
# v1<-c(1,2,3,4,5)                  # c() is vector format
# print(v1)
# class(v1)
# typeof(v1)
# x<-9:29
# x
# x<-6.9
# class(x)
# as.numeric(x)
# as.logical(x)
# as.character(x)
# x<-c('a','b','c')
# as.logical(x)
# as.complex(x)                     #character cant be changed throws an error
# as.numeric(x)
# list_1<-list(x=c(10,20,30),
#               y=c('a','b','c'),
#               z=c(TRUE,FALSE))
#
# print(list_1)
# prod.cetegory<-list(product='music tracks',count=100,ratings=5)
# prod.cetegory
# str(prod.cetegory)
# similar.category<-list(product='video recorder',count=200,ratings=10)
# prod.cetegory<-list(product='music tracks',count=100,ratings=5,similar=similar.category)
# prod.cetegory
# prod.cetegory[[1]]
# prod.cetegory[[2]]
# prod.cetegory[['product']]
# prod.cetegory$count

# M<-matrix(1:9,nrow = 3,ncol = 3,byrow = T)
# M
# M<-matrix(1:9,nrow = 3)
# M
# rbind(1:3,1:3)
# n<-matrix(1:6,byrow = TRUE,nrow = 2)
# n
# rbind(n,7:9)
# cbind(n,c(10,11))
# rownames(n)<-c('row1','row2')
# colnames(n)<-c('col1','col2')
# l<-matrix(LETTERS[1:6],nrow = 4,ncol = 3)
# l
# BMI<-data.frame(gender=c('Male','Male','Female'),height=c('152,134,123'),weight=c(81,79,78))
# print(BMI)
# str(BMI)
# BMI[3,2]
# BMI[3,'gender']
# BMI[3,]
# BMI[['height']]
# BMI['height']
# age<-c(12,11,13)
# BMI$age<-age                                  #   $ adds the age into BMI
# BMI
# weakness<-c(42,43,45)
# cbind(BMI,weakness)
# trans<-data.frame(gender='trans',height=50,weight=76,age=46)
# rbind(BMI,trans)
# sort(BMI$age)
# ranks<-order(BMI$age)
#
# odd_value<-seq(1,20,2)
# odd_value
# even_value<-seq(2,20,2)
# even_value
# vec10<-seq(from=21,by=2,length.out = 10)
# vec10

# temperaure=c('Mon','Tue','Wed','Thu','Fri','sat','sun')
# temperaure
# names(temperaure)<-c(40,49,59,69,69,39,34)
# temperaure
# price<-seq(100,220,20)
# names(price)<-paste0('p',1:7)
# price
#
# price1<-seq(550,670,20,)
# names(price1)<-paste0('p',1:7)
# price1
# price1[3:4]
# price1[c(1,4)]
# price1[c(2,6)]
# price1[-2]
# price1[c(-2,-5)]
# price1[price1>600]
# filter<-price1>600
# price1(filter)

# Naming a matrix by columnnames() and rownames()
# stock1<- c(450,451,452,453,468)
# stock2<- c(230,231,232,233,234)
# stocks<- c(stock1,stock2)
# stocks
# stock.matrix<- matrix(stocks,byrow=TRUE,nrow=2)
# stock.matrix
# #
#  days<-c('mon','tue','wed','thu','fri')
# st.names<- c('stock1','stock2')
#
# colnames(stock.matrix)<- days
# rownames(stock.matrix)<-st.names
# stock.matrix
#
# colSums(stock.matrix)
# rowSums(stock.matrix)
# rowMeans(stock.matrix)
#
# stock3<-c(150,160,170,180,190)
# total_stocks<-rbind(stock.matrix,stock3)
# total_stocks

# student<-matrix(c(20,30,40,50,NA,28,36,80,24,26,32,75,26,24,NA,50),nrow=4,ncol = 4,byrow = TRUE)
# dimnames(student)<-list(c('james','andrew','john','alice'),c('phy','chem','sci','mat'))
# student
#
# student[,1]
# student[,1:2]
# student[,c(1,3)]
#
# student[1,]
# student[1:2,]
# student[2,2:4,]
#
# # finding total avg and total of all students
# apply(student,1,mean,na.rm=T)                   #here 1 stands for row and 2 for columns
# help(apply)
# apply(student,1,sum,na.rm=T)
# help(apply)
#
# passing_score<-c(25,37,79,11)
# passing_score
#
# pass1<-(student[c('alice'),]>passing_score)                     # no of subjects he passed
# pass1
# sum(pass1,na.rm = TRUE)                                             # no of subjects he passed

# authors<- data.frame(surname=I(c('Turkey','Venables','Tierney','Ripley','McNeil')),
#                      nationality=c('US','Australia','US','UK','Australia'),
#                       deceased=c('yes',rep('no',4)))
# authors
# books<-data.frame(name=I(c('Turkey','Venables','Tierney','Ripley','McNeil','Rcore','ripley')),
#                   title=c('explotary Data Analyst','modern applied science','LISTAP','Spatial Stactics','Stochastic science','Interactive data analyst',
#                                                                                                     'an introductoion to r'),
#                   other.author=c(NA,'Ripley',NA,NA,NA,NA,'Venables and smith'))
# authors
# books
# (m1<- merge(authors,books,by.x='surname',by.y = 'name '))

# sales<-data.frame(id=101:110,product=c('A','B'),unit=as.integer(runif(10,100,200)),quantity=as.integer(runif(10,10,20)))
# sales
# transpose.sales<-t(sales)
# View(transpose.sales)
# head(transpose.sales)
# sales[order(sales$unit),]
# sales[order(sales$unit,decreasing = T)]
# sales[order(sales$product,-sales$unit),]
# subset.productA<-subset(sales,product=='A')
# subset.productA
# subset.sales<-subset(sales,product=='A' & unit>150)
# subset.sales
# subset.sales1<-subset(sales,product=='A' & unit>150,c(2,3))
# subset.sales1
# set<- subset(sales,product=='A')
# set1<- subset(sales,product=='B')
# set
# set1
# rbind(set,set1)
# cbind(set,set1)
# aggregate(sales$quantity,list(sales$product),sum,na.rm=T)
#
# add_num<- function (num1,num2){
#   print(num1+num2)
# }
# add_num(2,6)
# add_num(c(10,20,30,40),5)
#
# full_name<- function ( name='prem',title='hero'){
#   return(paste(name,' ',title))
# }
# full_name()
# full_name(name = 'lithin',title = 'hero2')

# nor_dist<-rnorm(1000,0 ,1)
# mean(nor_dist)
# hist(nor_dist)
# ?hist
# hist(nor_dist,breaks = 50)
# hist(nor_dist,50)
# expovalue<-function (x,power=2,...){
#   hist(x^power,...)
# }
# hist(nor_dist,power=2,breaks = 50)
# evaplo<-function (x,exp=2,hist=FALSE,...){
#   if(hist==TRUE){
#     hist(x^exp)
#     x^exp
#   }else{
#     x^exp
#   }
# }
# evaplo(nor_dist)
# evaplo(nor_dist,hist = TRUE)

# amount1<-function (amt){
#   if(amt>0) famt=amt+amt*(20/100)
#   if(amt<=0) famt=amt
#   return(famt)
# }
# amount1(100)
# amount1(80)
# args(amount1)
# body(amount1)
# f1<- function (x){
#   y=10
#   g1=function (x){
#     y+(x*x)
#   }
#   g1(x)
# }
# f1(10)
# status<-function (name){
#   len<-nchar(name)
#   if(len>5) name=toupper(name)
#   message('user name is given as',name)
# }
# status('rohit')
# status('tim')

# HRA<- function (city){
#   hra_amt<-switch(toupper(city),
#                   BLR=7000,
#                   MBD=8000,
#                   PUN=9000,
#                     5000
# )
# return(hra_amt)
# }
# HRA('blr')
# HRA("PUN")

# time<-15
# repeat{
#   message('Hello welcome tihs the r programming tutorial')
#   if(time>=20)  break
#   time=time+1
# }

# sqr<- function (n){
#   repeat{
#     square<-n*n
#     message('the square of the number is',n,square)
#     if(square>=100) break
#     n=n+1
#   }
#   return(n)
# }
# sqr(6)

# get_finalbal<-function (amt,year,rate){
#   for(i in 1:year){
#     interest=round(amt*rate/100,2)
#     finalamt=amt+interest
#     message('Year',i,'amt',amt,'Intrerst',interest,'final amt',finalamt)
#     amt=finalamt
#   }
#   return(finalamt)
# }
# get_finalbal(5000,5,8)

# req_years=function(amount=550){
#   famt=0;month=0
#   while(famt<=8000){
#     month=month+1
#     famt=famt+amount
#     message('Month',month,'final_amt=',famt)
#   }
#   # year=month/12
#   # return(year)
# }
# req_years()

# today<-Sys.Date()
# today
#
# as.Date('1990-11-03')


# Install packages with a specified CRAN mirror
install.packages('dplyr', repos = 'https://cloud.r-project.org/')
install.packages('nycflights13', repos = 'https://cloud.r-project.org/')

# Load libraries
library(dplyr)
library(nycflights13)

# View the dataset
View(flights)
head(flights)

f2<-filter(flights,month==07)
f2
View(f2)

# head(flights[flights$month==09 & flights$day==2 & flights$origin=='LGA', ])

# over_delay<-mutate(flights,overall_delay=arr_delay-dep_delay)
# View(over_delay)
# head(over_delay)
#
# over_delay<-transmute(flights,overall_delay=arr_delay-dep_delay)
# View(over_delay)
# head(over_delay)
#
# summarise(flights,tot_air_time=sum(air_time,na.rm = T))               # sum,maen,sd






























