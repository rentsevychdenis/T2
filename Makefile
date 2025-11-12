CXX = g++
CXXFLAGS = -Wall -I. -std=c++11
LDFLAGS = -L.
LDLIBS = -lcalc

LIB_NAME = libcalc.a
APP_NAME = my_app
LIB_OBJS = calc.o
APP_OBJS = main.o

all: $(APP_NAME)

$(APP_NAME): $(APP_OBJS) $(LIB_NAME)
	$(CXX) $(CXXFLAGS) $(APP_OBJS) $(LDFLAGS) $(LDLIBS) -o $(APP_NAME)

$(LIB_NAME): $(LIB_OBJS)
	ar rcs $(LIB_NAME) $(LIB_OBJS)

calc.o: calc.cpp calc.h
	$(CXX) $(CXXFLAGS) -c calc.cpp -o calc.o

main.o: main.cpp calc.h
	$(CXX) $(CXXFLAGS) -c main.cpp -o main.o

clean:
	rm -f $(APP_NAME) $(LIB_NAME) $(LIB_OBJS) $(APP_OBJS)

.PHONY: all clean
