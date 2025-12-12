#include <iostream>
#include <string>
using namespace std;

int main() {
    string text;
    cout << "hola como tas?" << endl;
    // Para probar sin terminal real, puedes usar:
    // text = "prueba";
    cin >> text;  // esto no funciona si Code OSS no pasa entrada
    cout << "Ingresaste: " << text << endl;
    return 0;
}
