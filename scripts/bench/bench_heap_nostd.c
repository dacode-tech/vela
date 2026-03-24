// bench_heap_nostd.c — Heap benchmark, freestanding (no libc).
// Uses static pools instead of malloc/free.
#include <stdint.h>

static volatile int64_t sink;

// Static pool linked list (no malloc)
#define POOL_SIZE 128
typedef struct { int64_t value; int32_t next; } Node;
static Node pool[POOL_SIZE];
static int32_t pool_next = 0;
static int32_t list_head = -1;

static void pool_reset(void) { pool_next = 0; list_head = -1; }

static int list_push(int64_t val) {
    if (pool_next >= POOL_SIZE) return 0;
    int32_t idx = pool_next++;
    pool[idx].value = val;
    pool[idx].next = list_head;
    list_head = idx;
    return 1;
}

static int64_t list_sum(void) {
    int64_t sum = 0;
    int32_t cur = list_head;
    while (cur >= 0) { sum += pool[cur].value; cur = pool[cur].next; }
    return sum;
}

static int64_t list_len(void) {
    int64_t len = 0;
    int32_t cur = list_head;
    while (cur >= 0) { len++; cur = pool[cur].next; }
    return len;
}

// Ring buffer
#define RING_CAP 8
typedef struct {
    int64_t buf[RING_CAP];
    int64_t head, tail, count;
} RingBuffer;

static void ring_init(RingBuffer *r) { r->head = 0; r->tail = 0; r->count = 0; }

static int ring_push(RingBuffer *r, int64_t val) {
    if (r->count >= RING_CAP) return 0;
    r->buf[r->tail] = val;
    r->tail = (r->tail + 1) % RING_CAP;
    r->count++;
    return 1;
}

static int64_t ring_pop(RingBuffer *r) {
    if (r->count == 0) return -1;
    int64_t val = r->buf[r->head];
    r->head = (r->head + 1) % RING_CAP;
    r->count--;
    return val;
}

// Static dynamic array
#define DYN_MAX 64
typedef struct { int64_t data[DYN_MAX]; int64_t len; } StaticArray;

static void sarr_init(StaticArray *a) { a->len = 0; }
static void sarr_push(StaticArray *a, int64_t val) {
    if (a->len < DYN_MAX) a->data[a->len++] = val;
}

int main(void) {
    pool_reset();
    for (int64_t i = 1; i <= 100; i++) list_push(i);
    sink = list_len();
    sink = list_sum();

    RingBuffer ring;
    ring_init(&ring);
    for (int i = 0; i < 10; i++) ring_push(&ring, (int64_t)(i * 10));
    sink = ring.count;
    sink = ring_pop(&ring);
    sink = ring_pop(&ring);

    StaticArray arr;
    sarr_init(&arr);
    for (int i = 0; i < 50; i++) sarr_push(&arr, (int64_t)(i * i));
    sink = arr.len;
    sink = arr.data[49];

    return 0;
}
