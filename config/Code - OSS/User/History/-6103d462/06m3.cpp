#include <stdio.h>
#include <iostream>

using namespace std;

int main() {
    int num;
    printf("dame un numero: ");
    scanf("%i",&num);
    while (num <= 2){
        num = num * (num-1);
        num=num-1;
    }
    printf("%i",num);
    return 0;
}

