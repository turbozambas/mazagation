#include <string.h>
#include <iostream>
#include <string>		// stoi (), getline ()
#include <conio.h>		// _getch ()
#include <locale>		// para usar carateres nacionais
#include <iomanip>		// para a formatação do output 
#include <algorithm>	// para usar a transform string function
#include <fstream>		// para trabalhar com file
using namespace std;

// Clear Screen (https://www.cppbetterexplained.com/posts/cpp-clear-console-screen/)
void clearScreen() {
	#ifdef _WIN32
	    system("cls"); // Windows
	#else
	    system("clear"); // Linux/macOS
	#endif
}

// Mostra menu
void menu() {
	cout << endl;
	cout << "\tL - Listar ficheiro				D - Apagar ficheiro\n";
	cout << "\tN - Escrever No início (overwrite)		A - Acrescentar nome no fim \n";
	cout << "\tS - Substituir nome no ficheiro			P - Procurar nome no ficheiro\n";
	cout << "\tZ - InicialiZa ficheiro com 16 nomes		C - Contar nomes no ficheiro \n\n";
	cout << "\t1 - Contar ocorrência de certo nome\n";
	cout << "\t2 - Inserir novo nome no início do ficheiro\n";
	cout << "\t3 - ...\n";
	cout << "\t4 - ...\n";
	cout << "\t5 - Inicializar com 16 nomes e respetivas idades\n";
	cout << "\t6 - Contar certa substring em todas os nomes do ficheiro\n";
	cout << "\t7 - Listar nomes e as idades (idade entre parêntesis) \n";
	cout << "\t8 - Ler 2 nomes; se existirem informa qual o mais velho\n";
	cout << "\t0 - sair\n";
}

// Z - inicializar
void inicializar() {
	//podíamos omitir o modo, porque out é o caso omisso
	ofstream fp("lista.txt", ofstream::out);
	fp << "Ana Rita Cunha" << "\n";
	fp << "Bela Costa Silva" << "\n";
	fp << "Carlos Alberto Costa" << "\n";
	fp << "Carlos Serafim Ferreira" << "\n";
	fp << "Daniel Bastos Gomes" << "\n";
	fp << "Diogo Silva Ferraz" << "\n";
	fp << "Elvira Gomes Pendes" << "\n";
	fp << "Fernanda Maria Silva" << "\n";
	fp << "Fernando Gomes Barros" << "\n";
	fp << "Gilherme Alexandre Barros" << "\n";
	fp << "Hilda Fonseca Silva" << "\n";
	fp << "José Manuel Carvalho" << "\n";
	fp << "José Alberto Gomes" << "\n";
	fp << "Maria Silvéria Bastos" << "\n";
	fp << "Anabela Bastos Torres" << "\n";
	fp << "Teodoro Armando Matos" << "\n";
	fp.close();
	cout << "\n\tInicializado!\n";
}

// L - listar
void listar() {
	cout << endl;
	string s;
	ifstream fp("lista.txt");
	if (!fp) cout << "\n\tFicheiro vazio ou inexistente!" << endl;
	else {
		while (getline(fp, s)) cout << "\t" << s << endl; //traz linha do ficheiro para a string local 
		fp.close();
	}
}

// N - escrever no inicio
void inserirInicio() {
	string s;
	getline(cin, s);
	ofstream fp("lista.txt");
	if (fp.is_open()) fp << s << endl;
	fp.close();	
}

// A - escrever no fim
void inserirFim() {
	string s;
	getline(cin, s);
	ofstream fp("lista.txt",ios::app);
	if (fp.is_open()) fp << s << endl;
	fp.close();
}

// S - substituir
void substituir() {
	string antigo, novo, s;
	cout << "\n\tInsira um nome a ser substituido: ";
	getline(cin, antigo);
	cout << "\n\tInsira um nome novo: ";
	getline(cin, novo);
	
	// abrir stream para os dois ficheiros
	ifstream fpin("lista.txt");
	ofstream fpout("aux.txt");

	// verificar se lista.txt existe
	if (!fpin) cout << "\n\tFicheiro vazio ou inexistente!" << endl;
	else {
		// obter cada linha da lista.txt
		while (getline(fpin, s)) {
			if (s == antigo) { // comparar se a linha da lista.txt é igual ao antigo
				if (fpout.is_open()) fpout << novo << endl; // se sim, escreve o novo
			}
			else if (fpout.is_open()) fpout << s << endl; // senão, mantém o antigo
		}
		// fechar os streams
		fpin.close();
		fpout.close();

		// file cleanup
		remove("lista.txt");
		rename("aux.txt", "lista.txt");
	}
}

int main() {
	clearScreen();
	listar();
	char op;
	do {
		menu();
		op = getch();
		switch (op) {
			case 'l': case 'L': listar(); break;
			case 'z': case 'Z': inicializar(); break;
			case 'n': case 'N': inserirInicio(); break;
			case 'a': case 'A': inserirFim(); break;
			case 'd': case 'D': remove("lista.txt"); break;
			case 's': case 'S': substituir(); break;
		}
	} while (op != '0');
	cout << "\tHasta siempre.\n\n\n";
}
