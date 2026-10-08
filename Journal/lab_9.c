#include <stdio.h>

int main()
{
    int size, i, smallest, secondSmallest;

    printf("Enter number of elements: ");
    scanf("%d", &size);

    int nums[size];

    printf("\nEnter your elements:\n");

    for (i = 0; i < size; i++)
    {
        printf("%d: ", i + 1);
        scanf("%d", &nums[i]);
    }

    smallest = nums[0];
    secondSmallest = nums[1];

    if (secondSmallest < smallest)
    {
        int temp = smallest;
        smallest = secondSmallest;
        secondSmallest = temp;
    }

    for (i = 2; i < size; i++)
    {
        if (nums[i] < smallest)
        {
            secondSmallest = smallest;
            smallest = nums[i];
        }
        else if (nums[i] < secondSmallest && nums[i] != smallest)
        {
            secondSmallest = nums[i];
        }
    }

    printf("\nSecond smallest value is %d\n", secondSmallest);

    return 0;
}
