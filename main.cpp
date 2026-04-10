#include <iostream>
#include <fstream>
#include <string>
#include <chrono>
#include <thread>

int main() {
    std::string linea;
    std::ifstream archivo("config.txt");

    std::cout << "--- Iniciando Microservicio Avanzado ---" << std::endl;

    if (archivo.is_open()) {
        std::cout << "✅ Archivo de configuracion detectado:" << std::endl;
        while (getline(archivo, linea)) {
            std::cout << "   >> " << linea << std::endl;
        }
        archivo.close();
    } else {
        std::cout << "❌ Error: No se pudo abrir config.txt" << std::endl;
    }

    std::cout << "🚀 Ejecutando bucle principal..." << std::endl;
    while (true) {
        std::this_thread::sleep_for(std::chrono::seconds(60));
    }
    return 0;
}
