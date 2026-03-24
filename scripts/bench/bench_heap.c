// bench_heap.c — Heap allocation benchmark for binary size comparison.
// Equivalent to bench_heap.vl: linked list, ring buffer, dynamic array.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

// Linked list node
typedef struct Node { int64_t value; struct Node* next; } Node;

static Node* list_push(Node* head, int64_t val) {
    Node* n = (Node*)malloc(sizeof(Node));
    if (!n) return head;
    n->value = val;
    n->next = head;
    return n;
}

static int64_t list_sum(Node* head) {
    int64_t sum = 0;
    while (head) { sum += head->value; head = head->next; }
    return sum;
}

static int64_t list_len(Node* head) {
    int64_t len = 0;
    while (head) { len++; head = head->next; }
    return len;
}

static void list_free(Node* head) {
    while (head) { Node* next = head->next; free(head); head = next; }
}

// Ring buffer
typedef struct {
    int64_t* buf;
    int64_t capacity;
    int64_t head;
    int64_t tail;
    int64_t count;
} RingBuffer;

static RingBuffer* ring_new(int64_t cap) {
    RingBuffer* r = (RingBuffer*)malloc(sizeof(RingBuffer));
    if (!r) return NULL;
    r->buf = (int64_t*)calloc((size_t)cap, sizeof(int64_t));
    r->capacity = cap;
    r->head = 0;
    r->tail = 0;
    r->count = 0;
    return r;
}

static int ring_push(RingBuffer* r, int64_t val) {
    if (r->count >= r->capacity) return 0;
    r->buf[r->tail] = val;
    r->tail = (r->tail + 1) % r->capacity;
    r->count++;
    return 1;
}

static int64_t ring_pop(RingBuffer* r) {
    if (r->count == 0) return -1;
    int64_t val = r->buf[r->head];
    r->head = (r->head + 1) % r->capacity;
    r->count--;
    return val;
}

static void ring_free(RingBuffer* r) {
    if (r) { free(r->buf); free(r); }
}

// Dynamic array (simplified)
typedef struct {
    int64_t* data;
    int64_t len;
    int64_t cap;
} DynArray;

static DynArray* dyn_new(int64_t initial_cap) {
    DynArray* a = (DynArray*)malloc(sizeof(DynArray));
    if (!a) return NULL;
    a->data = (int64_t*)malloc((size_t)initial_cap * sizeof(int64_t));
    a->len = 0;
    a->cap = initial_cap;
    return a;
}

static void dyn_push(DynArray* a, int64_t val) {
    if (a->len >= a->cap) {
        a->cap *= 2;
        a->data = (int64_t*)realloc(a->data, (size_t)a->cap * sizeof(int64_t));
    }
    a->data[a->len++] = val;
}

static void dyn_free(DynArray* a) {
    if (a) { free(a->data); free(a); }
}

int main(void) {
    // Linked list
    Node* head = NULL;
    for (int i = 1; i <= 100; i++) head = list_push(head, (int64_t)i);
    printf("list len: %lld\n", (long long)list_len(head));
    printf("list sum: %lld\n", (long long)list_sum(head));
    list_free(head);

    // Ring buffer
    RingBuffer* ring = ring_new(8);
    for (int i = 0; i < 10; i++) ring_push(ring, (int64_t)(i * 10));
    printf("ring count: %lld\n", (long long)ring->count);
    printf("ring pop: %lld\n", (long long)ring_pop(ring));
    printf("ring pop: %lld\n", (long long)ring_pop(ring));
    ring_free(ring);

    // Dynamic array
    DynArray* darr = dyn_new(4);
    for (int i = 0; i < 50; i++) dyn_push(darr, (int64_t)(i * i));
    printf("dyn len: %lld\n", (long long)darr->len);
    printf("dyn cap: %lld\n", (long long)darr->cap);
    printf("dyn[49]: %lld\n", (long long)darr->data[49]);
    dyn_free(darr);

    return 0;
}
