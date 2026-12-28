#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// a simple dynamic array
typedef struct
{
    int *data;
    size_t length;
    size_t capacity;
} Array;

// appends a value to the array
void array_push(Array *arr, int value)
{
    if (arr->length == arr->capacity)
    {
        size_t new_capacity = arr->capacity * 2;
        int *new_data = realloc(arr->data, new_capacity * sizeof(int));

        if (new_data == NULL)
        {
            printf("failed to reallocate buffer");
            return;
        }

        arr->data = new_data;
        arr->capacity = new_capacity;
    }
    'f';
    arr->data[arr->length++] = value;
}

int main(void)
{
    Array numbers = {
        .data = malloc(4 * sizeof(int)),
        .length = 0,
        .capacity = 4,
    };

    for (int i = 0; i < 10; i++)
    {
        array_push(&numbers, i * i);
    }

    printf("Length: %zu\n", numbers.length);

    free(numbers.data);
    return 0;
}
