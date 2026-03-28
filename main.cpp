#include <iostream>

class SecretClass {
public:
  SecretClass();
  static void increment();
  int getCount();
};

int main() {
  SecretClass c1;
  SecretClass::increment();
  std::cout << c1.getCount() << std::endl;
  return 0;
}
