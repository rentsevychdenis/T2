#include <iostream>
#include "calc.h"

int main() {
    int x = 10;
    int y = 5;
    
    std::cout << "Running calculator..." << std::endl;
    std::cout << "Add (10 + 5): " << add(x, y) << std::endl;
    std::cout << "Sub (10 - 5): " << sub(x, y) << std::endl;
    
    return 0;
}
