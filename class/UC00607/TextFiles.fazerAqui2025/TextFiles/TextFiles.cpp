#include <string.h>
#include <cstring>
#include <time.h>
#include <iostream>
#include <string>		// stoi (), getline ()
#include <conio.h>		// _getch ()
#include <locale>		// para usar carateres nacionais
#include <iomanip>		// para a formatação do output 
#include <Windows.h>	// para o temporizador ou marca_passo
#include <algorithm>	// para usar a transform string function
#include <fstream>		// para trabalhar com file
using namespace std;


void intermitencia(int t) {
	cout << "."; Sleep(t); cout << "."; Sleep(t);
	cout << "."; Sleep(t); cout << "."; Sleep(t);
	cout << "."; Sleep(t); cout << "."; Sleep(t);
	cout << "."; Sleep(t);
}

void beep_erro(char op) {
	if (op != 27)
	{
		cout << "Opcao incorreta!";
		Beep(440, 1000); //frequência, tempo
		Sleep(500); //tempo
	}
}

void menu() {
	system("cls");
	cout << "  \nExercício prático - algoritmos diversos, com text file, funcões, strings, ...\n\n" << endl;
	cout << "  L - Listar ficheiro                  D - Deletar ficheiro\n";
	cout << "  N - Escrever No início (overwrite)   A - Acrescentar nome no fim \n";
	cout << "  S - Substituir nome no ficheiro      P - Procurar nome no ficheiro\n";
	cout << "  Z - InicialiZa ficheiro com 16 nomes C - Contar nomes no ficheiro \n";
	cout << "  1 - Contar ocorrência de certo nome\n";
	cout << "  2 - Inserir novo nome no início do ficheiro\n";
	cout << "  3 - ...\n";
	cout << "  4 - ...\n";
	cout << "  5 - Inicializar com 16 nomes e respetivas idades\n";
	cout << "  6 - Contar certa substring em todas os nomes do ficheiro\n";
	cout << "  7 - Listar nomes e as idades (idade entre parêntesis) \n";
	cout << "  8 - Ler 2 nomes; se existirem informa qual o mais velho\n\n";
	cout << "  9 - ...\n";
	cout << "  m - ...\n";
	cout << "  n - \n";
	cout << "  q - ...\n";
	cout << "  ESC - sair\n";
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
	cout << "Inicializado!"; intermitencia(100);
}

// L - listar
void listar() {
	system("cls");
	string s;
	ifstream fp("lista.txt");
	if (!fp) cout << "Ficheiro vazio ou inexistente!"; //n�o � apontador? � porque correu mal...n�o existe!
	else {
		while (getline(fp, s)) cout << s << endl; //traz linha do ficheiro para a string local 
		fp.close(); //boas pr�ticas: n�o precimamos mais?  fechamos o recurso!
	}
	intermitencia(300);
}

// N - escrever no inicio
void inserirInicio() {
	system("cls");
	string s;
	getline(cin, s);
	ofstream fp("lista.txt");
	if (fp.is_open()) fp << s << endl;
	fp.close();	
}

// A - escrever no fim
void inserirFim() {
	system("cls");
	string s;
	getline(cin, s);
	ofstream fp("lista.txt",ios::app);
	if (fp.is_open()) fp << s << endl;
	fp.close();
}

// D - apagar ficheiro
void apagar() {
	remove("lista.txt");
}

// S - substituir
void substituir() {
	system("cls");
	string antigo, novo,s;
	cout << "Insira um nome a ser substituido: ";
	getline(cin, antigo);
	cout << "Insira um nome novo: ";
	getline(cin, novo);
	
	// ler ficheiro e testar se texto existe
	ifstream fpin("lista.txt");
	ofstream fpout("aux.txt");

	if (!fpin) cout << "Ficheiro vazio ou inexistente!";
	else {
		while (getline(fpin, s)) {
			if (s == antigo) {
				if (fpout.is_open()) fpout << novo << endl;
			}
			else {
				if (fpout.is_open()) fpout << s << endl;
			}
		}
		fpin.close();
		fpout.close();

		remove("lista.txt");
		rename("aux.txt", "lista.txt");
		remove("aux.txt");
	}
	intermitencia(500);
}

int main() {
	//locale::global(std::locale(""));
	//1252 é o codepage LATIN1 que parece funcionar para nós (Portugal)
	//1253 Greek, 1255 Hebrew, etc...
	SetConsoleOutputCP(1252);
	SetConsoleCP(1252);
	char op;
	//string nome; string s; string nomeaprocurar, nomenovo;
	int i;

	SetConsoleTitle(TEXT("	    - TEXT FILE OPERATIONS - "));

	//remove("lista.txt");
	//ofstream fpapp("lista.txt");
	//fpapp.close();
	do {
		menu();
		op = _getch();
		switch (op) {
			case 'l': case 'L':listar();break;
			case 'z': case 'Z':inicializar();break;
			case 'n': case 'N':inserirInicio();break;
			case 'a': case 'A':inserirFim();break;
			case 'd': case 'D':apagar();break;
			case 's': case 'S':substituir();break;

			default: // -------------------------------------------- default
				{ beep_erro(op); } 
		}
	} while (op != 27); // 27 ASCII code for ESC

	cout << "\tAté breve.\n\n\n"; intermitencia(50);
}
