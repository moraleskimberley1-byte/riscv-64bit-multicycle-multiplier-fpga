// matrixMUL.c
#define N 64

// Matrices globales -> se guardan en RAM simulada
int A[N][N];
int B[N][N];
int C[N][N];

int main(void) {
    // Inicializar A y B con valores determinísticos
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            A[i][j] = i + j;
            B[i][j] = i - j;
        }
    }

    // Multiplicar matrices: C = A × B
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            int sum = 0;
            for (int k = 0; k < N; k++) {
                sum += A[i][k] * B[k][j];
            }
            C[i][j] = sum;
        }
    }

    // Calcular firma XOR de todos los elementos de C
    unsigned int sig = 0u;            // usa 32 bits definidos
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            sig ^= (unsigned int)C[i][j];
        }
    }

    // Dirección "UART" para imprimir la firma 
    volatile int *uart = (int *)0x10000000;
    *uart = (int)sig;                  // imprime UNA sola vez la firma

    // Señal de éxito
    volatile int *out = (int *)0x20000000;
    *out = 123456789;

    // Finalizar ejecución
    asm volatile("ebreak");
    return 0;
}

