class SecretClass {
private:
  inline static int count = 0;
  static void increment();

public:
  SecretClass();
  int getCount();
};

void SecretClass::increment() {
  count += 1;
}

SecretClass::SecretClass() {
  increment();
}

int SecretClass::getCount() {
  return count;
}
