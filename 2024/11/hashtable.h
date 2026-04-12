struct DataItem {
  long int data;   
  int key;
};

extern struct DataItem *search(int key);
extern void insert(int key,int data);
extern struct DataItem* delete(struct DataItem* item);
extern void display();
