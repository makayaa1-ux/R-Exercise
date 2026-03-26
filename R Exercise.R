# SECTION 1: VARIABLES AND DATA TYPES
name <- "Alice"
print(name)

num1 <- 10
num2 <- 20
print(num1 + num2)

is_raining <- TRUE
print(class(is_raining))

number <- as.numeric(readline("Enter your favorite number: 14 "))
print(number)

string_val <- "100"
integer_val <- as.integer(string_val)
print(integer_val)
print(class(integer_val))

price <- 9.99
price_int <- as.integer(price)
print(price_int)

multi_line <- "First line
Second line
Third line"
cat(multi_line, "\n")

print(strrep("Hello", 5))

score <- 95
message <- paste("My score is", score)
print(message)

sentence <- "I have an apple and a banana"
print(grepl("apple", sentence)) 

# SECTION 2: OPERATORS
radius <- 5
area <- pi * radius^2
print(area)

print(17 %% 2)          
print(17 %% 2 == 0)

x <- 5
x <- x + 10
print(x)   

a <- 8
b <- 5
print(a > b)    
print(a <= b)

age <- 16
print(age >= 13 & age <= 19)

char <- "y"
print(char == "y" | char == "n") 

is_logged_in <- FALSE
print(!is_logged_in) 

list_a <- c(1, 2, 3)
list_b <- c(1, 2, 3)
print(identical(list_a, list_b))    
print(identical(list_a, list_a)) 

my_vector <- c(1, 2, 3, 4, 5)
print(5 %in% my_vector)

value <- NULL
print(is.null(value))

# SECTION 3: CONTROL FLOW (if/else, loops)
number <- 7
if (number > 0) {
  print("Positive")
}

n <- 4
if (n %% 2 == 0) {
  print("Even")
} else {
  print("Odd")
}

grade <- 75
if (grade < 50) {
  print("F")
} else if (grade <= 69) {
  print("C")
} else if (grade <= 89) {
  print("B")
} else {
  print("A")
}

fruits <- c("apple", "banana", "cherry")
for (fruit in fruits) {
  print(fruit)
}

total <- 0
for (i in 1:10) {
  total <- total + i
}
print(total)

counter <- 5
while (counter >= 1) {
  print(counter)
  counter <- counter - 1
}

for (i in 1:4) {
  cat(strrep("#", 4), "\n")
}

for (i in 1:10) {
  if (i == 5) break
  print(i)
}

for (i in 1:10) {
  if (i == 5) next
  print(i)
}

# SECTION 4: FUNCTIONS
greet <- function() {
  print("Hello, there!")
}
greet()

multiply <- function(a, b) {
  return(a * b)
}
print(multiply(3, 4))

describe_pet <- function(pet_name, animal_type = "dog") {
  cat("My pet", pet_name, "is a", animal_type, "\n")
}
describe_pet("Rex")           
describe_pet("Felix", "cat")

get_max <- function(numbers) {
  return(max(numbers))
}
print(get_max(c(3, 7, 1, 9, 2)))

my_function <- function() {
  local_var <- "I am local"
  print(local_var)
}
my_function()

global_var <- "I am global"
print_global <- function() {
  print(global_var)
}
print_global() 

square <- function(x) x^2
print(square(5)) 

numbers <- c(1, 2, 3, 4, 5, 6)
even_numbers <- Filter(function(x) x %% 2 == 0, numbers)
print(even_numbers)

celsius <- c(0, 10, 20)
fahrenheit <- sapply(celsius, function(c) c * 9/5 + 32)
print(fahrenheit)

countdown <- function(n) {
  if (n <= 0) return(invisible(NULL))
  print(n)
  countdown(n - 1)
}
countdown(5)

# SECTION 5: DATA STRUCTURES
colors <- c("red", "blue", "green")
print(colors[2])

colors <- c(colors, "yellow")
print(colors)

months <- c("January", "February", "March", "April", "May", "June",
            "July", "August", "September", "October", "November", "December")
print(months)

student <- list(name = "Alice", age = 20, courses = c("Math", "CS"))
print(student)

print(student$age)
print(student[["age"]])

student$year <- 2
print(student)

vector_with_dups <- c(1, 2, 2, 3, 4, 4, 5)
my_set <- unique(vector_with_dups)
print(my_set) 

colors <- colors[colors != "blue"]   
print(colors)

print(names(student))

set1 <- c(1, 2, 3)
set2 <- c(2, 3, 4)
print(intersect(set1, set2))

# SECTION 6: DATA SCIENCE
# NumPy Equivalents (arrays and matrices) 
array_1d <- c(1, 2, 3, 4, 5)
print(array_1d)

zeros <- matrix(0, nrow = 2, ncol = 3)
print(zeros)

ones <- matrix(1, nrow = 4, ncol = 4)
print(ones)

seq_array <- seq(0, 1, length.out = 10)
print(seq_array)

set.seed(42)   
random_matrix <- matrix(rnorm(25, mean = 0, sd = 1), nrow = 5, ncol = 5)
print(random_matrix)

my_matrix <- matrix(1:15, nrow = 3, ncol = 5)
print(dim(my_matrix))          
print(length(dim(my_matrix))) 

arr <- c(10, 20, 30, 40, 50)
print(arr[3])        

arr2 <- seq(10, 60, by = 10)
print(arr2[2:4])

arr3 <- c(1, 2, 3, 4, 5, 6)
print(arr3[arr3 > 3])

a <- c(1, 2, 3)
b <- c(4, 5, 6)
print(a + b) 

# Pandas Equivalents (data frames)
my_series <- c("Alice", "Bob", "Charlie")
names(my_series) <- c(1, 2, 3)
print(my_series)

df <- data.frame(
  Name = c("Anna", "Bob", "Charlie"),
  Age  = c(25, 30, 35)
)
print(df)

print(head(df, 2))

print(df$Age)

print(str(df))

print(df[df$Age > 25, ])

df$City <- c("London", "New York", "Berlin")
print(df)

print(summary(df$Age))

df_na <- data.frame(A = c(1, 2, NA))
df_na[is.na(df_na)] <- 0   # fillna(0) equivalent
print(df_na)


#Matplotlib Equivalents (plots and charts)
plot(c(1, 2, 3, 4))

plot(c(1, 4, 2, 5),
     type = "l",
     main = "My First Plot",
     xlab = "X",
     ylab = "Y")

x_vals <- c(1, 2, 3, 4, 5)
y_vals <- c(2, 4, 1, 5, 3)
plot(x_vals, y_vals, type = "p")

categories <- c("A", "B", "C")
values     <- c(5, 7, 3)
barplot(values, names.arg = categories)

hist(rnorm(1000))

par(mfrow = c(1, 2))
plot(c(1, 2, 3, 4), type = "l", main = "Line Chart")
barplot(c(1, 3, 2, 4),          main = "Bar Chart")
par(mfrow = c(1, 1))

plot(c(1, 2, 3, 4), type = "l", col = "red", lty = 2)

y1 <- c(1, 2, 3)
y2 <- c(3, 2, 1)
plot(y1,  type = "l", col = "blue", ylim = c(0, 4))
lines(y2, col = "red")
legend("topright",
       legend = c("y1", "y2"),
       col    = c("blue", "red"),
       lty    = 1)


plot(c(1, 4, 2, 5), xlim = c(0, 10), ylim = c(-5, 5))

png("my_plot.png")
plot(c(1, 2, 3, 4), main = "Saved Plot")
dev.off()   # Important: closes and saves the file
cat("Plot saved as 'my_plot.png'\n")
