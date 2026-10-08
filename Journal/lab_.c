#include <stdio.h>

int main()
{
    int arr[100], n, i, pos, value, choice;

    printf("Enter number of elements: ");
    scanf("%d", &n);

    printf("Enter array elements:\n");
    for (i = 0; i < n; i++)
    {
        scanf("%d", &arr[i]);
    }

    printf("\n1. Insertion");
    printf("\n2. Deletion");
    printf("\nEnter your choice: ");
    scanf("%d", &choice);

    // Insertion
    if (choice == 1)
    {
        printf("Enter position (1 to %d): ", n);
        scanf("%d", &pos);

        printf("Enter value: ");
        scanf("%d", &value);

        for (i = n; i >= pos; i--)
        {
            arr[i] = arr[i - 1];
        }

        arr[pos - 1] = value;
        n++;

        printf("Array after insertion:\n");
        for (i = 0; i < n; i++)
        {
            printf("%d ", arr[i]);
        }
    }

    // Deletion
    else if (choice == 2)
    {
        printf("Enter position to delete (1 to %d): ", n);
        scanf("%d", &pos);

        for (i = pos - 1; i < n - 1; i++)
        {
            arr[i] = arr[i + 1];
        }

        n--;

        printf("Array after deletion:\n");
        for (i = 0; i < n; i++)
        {
            printf("%d ", arr[i]);
        }
    }

    else
    {
        printf("Invalid choice!");
    }

    return 0;
}
