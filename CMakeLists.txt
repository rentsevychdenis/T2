cmake_minimum_required(VERSION 3.10)
project(CalculatorProject)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED True)

# Створюємо статичну бібліотеку "calc"
add_library(calc STATIC calc.cpp)

# Вказуємо, де шукати заголовки для бібліотеки "calc"
target_include_directories(calc PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

# Створюємо виконуваний файл "my_app"
add_executable(my_app main.cpp)

# Лінкуємо "my_app" з нашою бібліотекою "calc"
target_link_libraries(my_app PRIVATE calc)
