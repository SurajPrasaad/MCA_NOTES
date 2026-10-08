#include <stdio.h>
#include <stdlib.h>

struct Node
{
    int coeff;
    int power;
    struct Node *next;
};

// Create a new node
struct Node* createNode(int coeff, int power)
{
    struct Node *newNode;

    newNode = (struct Node*)malloc(sizeof(struct Node));

    newNode->coeff = coeff;
    newNode->power = power;
    newNode->next = NULL;

    return newNode;
}

// Insert node at end
struct Node* insert(struct Node *head, int coeff, int power)
{
    struct Node *newNode = createNode(coeff, power);
    struct Node *temp;

    if (head == NULL)
        return newNode;

    temp = head;

    while (temp->next != NULL)
        temp = temp->next;

    temp->next = newNode;

    return head;
}

// Add two polynomials
struct Node* add(struct Node *p1, struct Node *p2)
{
    struct Node *result = NULL;

    while (p1 != NULL && p2 != NULL)
    {
        if (p1->power == p2->power)
        {
            result = insert(result,
                            p1->coeff + p2->coeff,
                            p1->power);

            p1 = p1->next;
            p2 = p2->next;
        }
        else if (p1->power > p2->power)
        {
            result = insert(result, p1->coeff, p1->power);
            p1 = p1->next;
        }
        else
        {
            result = insert(result, p2->coeff, p2->power);
            p2 = p2->next;
        }
    }

    while (p1 != NULL)
    {
        result = insert(result, p1->coeff, p1->power);
        p1 = p1->next;
    }

    while (p2 != NULL)
    {
        result = insert(result, p2->coeff, p2->power);
        p2 = p2->next;
    }

    return result;
}

// Display polynomial
void display(struct Node *head)
{
    while (head != NULL)
    {
        printf("%dx^%d", head->coeff, head->power);

        if (head->next != NULL)
            printf(" + ");

        head = head->next;
    }

    printf("\n");
}

int main()
{
    struct Node *p1 = NULL;
    struct Node *p2 = NULL;
    struct Node *result;

    int n, i;
    int coeff, power;

    // First polynomial
    printf("Enter number of terms in first polynomial: ");
    scanf("%d", &n);

    printf("Enter coefficient and power:\n");

    for (i = 0; i < n; i++)
    {
        scanf("%d %d", &coeff, &power);
        p1 = insert(p1, coeff, power);
    }

    // Second polynomial
    printf("\nEnter number of terms in second polynomial: ");
    scanf("%d", &n);

    printf("Enter coefficient and power:\n");

    for (i = 0; i < n; i++)
    {
        scanf("%d %d", &coeff, &power);
        p2 = insert(p2, coeff, power);
    }

    // Display
    printf("\nFirst Polynomial: ");
    display(p1);

    printf("Second Polynomial: ");
    display(p2);

    // Addition
    result = add(p1, p2);

    printf("Sum: ");
    display(result);

    return 0;
}
