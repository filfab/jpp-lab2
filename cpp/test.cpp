#include "lib.cpp"

int main() {
    using R = Ring<7>;

    R a,b;
    std::cout << "a: ";
    std::cin >> a;
    std::cout << "b: ";
    std::cin >> b;

    std::cout << "a = " << a << ", b = " << b << std::endl;

    std::cout << "a + b = " << (a + b) << std::endl;
    std::cout << "a - b = " << (a - b) << std::endl;
    std::cout << "a * b = " << (a * b) << std::endl;

    try {
        std::cout << "a / b = " << (a / b) << std::endl;
    } catch (const std::exception& e) {
        std::cout << "No inverse." << std::endl;
    }

    std::cout << std::boolalpha;
    std::cout << "a < b: " << (a < b) << std::endl;
    std::cout << "a == b: " << (a == b) << std::endl;
    std::cout << "a > b: " << (a > b) << std::endl;

    return 0;
}