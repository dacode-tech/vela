// bench_heap_avr.c — Heap-like benchmark using AVR-appropriate types.
// Uses static pools instead of malloc (typical embedded pattern).
#include <stdio.h>
#include <stdint.h>

// Static linked list pool (no malloc on AVR)
#define POOL_SIZE 32
typedef struct Node { int16_t value; uint8_t next; } Node;
static Node pool[POOL_SIZE];
static uint8_t pool_next = 0;
static uint8_t list_head = 0xFF; // 0xFF = null

static void pool_reset(void) {
    pool_next = 0;
    list_head = 0xFF;
}

static uint8_t list_push(int16_t val) {
    if (pool_next >= POOL_SIZE) return 0;
    uint8_t idx = pool_next++;
    pool[idx].value = val;
    pool[idx].next = list_head;
    list_head = idx;
    return 1;
}

static int16_t list_sum(void) {
    int16_t sum = 0;
    uint8_t cur = list_head;
    while (cur != 0xFF) {
        sum += pool[cur].value;
        cur = pool[cur].next;
    }
    return sum;
}

static uint8_t list_len(void) {
    uint8_t len = 0;
    uint8_t cur = list_head;
    while (cur != 0xFF) { len++; cur = pool[cur].next; }
    return len;
}

// Ring buffer with 8-bit elements
#define RING_CAP 8
typedef struct {
    uint8_t buf[RING_CAP];
    uint8_t head;
    uint8_t tail;
    uint8_t count;
} RingBuffer;

static void ring_init(RingBuffer *r) {
    r->head = 0; r->tail = 0; r->count = 0;
}

static uint8_t ring_push(RingBuffer *r, uint8_t val) {
    if (r->count >= RING_CAP) return 0;
    r->buf[r->tail] = val;
    r->tail = (r->tail + 1) % RING_CAP;
    r->count++;
    return 1;
}

static uint8_t ring_pop(RingBuffer *r) {
    if (r->count == 0) return 0xFF;
    uint8_t val = r->buf[r->head];
    r->head = (r->head + 1) % RING_CAP;
    r->count--;
    return val;
}

// Static dynamic array (fixed max capacity)
#define DYN_MAX 16
typedef struct {
    int16_t data[DYN_MAX];
    uint8_t len;
} StaticArray;

static void sarr_init(StaticArray *a) { a->len = 0; }

static uint8_t sarr_push(StaticArray *a, int16_t val) {
    if (a->len >= DYN_MAX) return 0;
    a->data[a->len++] = val;
    return 1;
}

int main(void) {
    // Linked list via static pool
    pool_reset();
    for (int16_t i = 1; i <= 20; i++) list_push(i);
    printf("list len: %d\n", list_len());
    printf("list sum: %d\n", list_sum());

    // Ring buffer
    RingBuffer ring;
    ring_init(&ring);
    for (uint8_t i = 0; i < 10; i++) ring_push(&ring, i * 10);
    printf("ring count: %d\n", ring.count);
    printf("ring pop: %d\n", ring_pop(&ring));
    printf("ring pop: %d\n", ring_pop(&ring));

    // Static array
    StaticArray sarr;
    sarr_init(&sarr);
    for (int16_t i = 0; i < 16; i++) sarr_push(&sarr, i * i);
    printf("sarr len: %d\n", sarr.len);
    printf("sarr[15]: %d\n", sarr.data[15]);

    return 0;
}
