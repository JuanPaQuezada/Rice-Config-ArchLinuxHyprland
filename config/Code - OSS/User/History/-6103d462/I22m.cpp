#include <stdio.h>
#include <iostream>

using namespace std;

int main() {
    int num,numN;
    printf("dame un numero: ");
    scanf("%i",&num);
    numN=num;
    while (num >= 2){
        numN = numN * (num-1);
        num=num-1;
    }
    printf("%i",numN);
    return 0;
}

