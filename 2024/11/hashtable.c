#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <stdbool.h>

#include "hashtable.h"

#define SIZE 130000

struct DataItem* hashArray[SIZE];

int hashCode(int key) {
   return key % SIZE;
}

struct DataItem *search(int key) {
   int hashIndex = hashCode(key);
	
   while (hashArray[hashIndex] != NULL) {
      if (hashArray[hashIndex]->key == key)
         return hashArray[hashIndex];
			
      hashIndex = (hashIndex + 1) % SIZE;
   }
	
   return NULL;
}

void insert(int key,int data) {
   struct DataItem *item = (struct DataItem*) malloc(sizeof(struct DataItem));
   item->data = data;
   item->key = key;

   int hashIndex = hashCode(key);

   while (hashArray[hashIndex] != NULL) {
      hashIndex = (hashIndex + 1) % SIZE;
   }
	
   hashArray[hashIndex] = item;
}

struct DataItem* delete(struct DataItem* item) {
   int key = item->key;
   int hashIndex = hashCode(key);

   while (hashArray[hashIndex] != NULL) {
      if (hashArray[hashIndex]->key == key) {
         struct DataItem* temp = hashArray[hashIndex];
         hashArray[hashIndex] = 0;
         return temp;
      }
      hashIndex = (hashIndex + 1) % SIZE;
   }
   return NULL;
}

void display() {
   for (int i = 0; i < SIZE; i++) {
      if (hashArray[i] != NULL)
         printf("(%d,%ld) ",hashArray[i]->key, hashArray[i]->data);
      else
         printf("~~ ");
   }
   printf("\n");
}

int main0() {
   insert(1, 20);
   insert(2, 70);
   /* insert(42, 80); */
   /* insert(4, 25); */
   /* insert(12, 44); */
   /* insert(14, 32); */
   /* insert(17, 11); */
   /* insert(13, 78); */
   /* insert(37, 97); */

   display();
   struct DataItem* item = search(2);

   if (item != NULL) {
      printf("Element found: %ld\n", item->data);
   } else {
      printf("Element not found\n");
   }

   delete(item);
   display();
   /* item = search(37); */

   /* if (item != NULL) { */
   /*    printf("Element found: %d\n", item->data); */
   /* } else { */
   /*    printf("Element not found\n"); */
   /* } */
}
