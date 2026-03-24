// bench_heap_nostd.cpp — Heap benchmark, C++ freestanding (no libstdc++).
// Static pools, no new/delete/vector.
#include <cstdint>

static volatile int64_t sink;

// Static pool linked list
constexpr int POOL_SIZE = 128;
struct Node { int64_t value; int32_t next; };
static Node pool[POOL_SIZE];
static int32_t pool_next = 0;
static int32_t list_head = -1;

static void pool_reset() { pool_next = 0; list_head = -1; }

static bool list_push(int64_t val) {
    if (pool_next >= POOL_SIZE) return false;
    auto idx = pool_next++;
    pool[idx] = {val, list_head};
    list_head = idx;
    return true;
}

static int64_t list_sum() {
    int64_t sum = 0;
    for (auto cur = list_head; cur >= 0; cur = pool[cur].next)
        sum += pool[cur].value;
    return sum;
}

static int64_t list_len() {
    int64_t len = 0;
    for (auto cur = list_head; cur >= 0; cur = pool[cur].next) len++;
    return len;
}

// Ring buffer
constexpr int RING_CAP = 8;
struct RingBuffer {
    int64_t buf[RING_CAP]{};
    int64_t head = 0, tail = 0, count = 0;

    bool push(int64_t val) {
        if (count >= RING_CAP) return false;
        buf[tail] = val;
        tail = (tail + 1) % RING_CAP;
        count++;
        return true;
    }

    int64_t pop() {
        if (count == 0) return -1;
        int64_t val = buf[head];
        head = (head + 1) % RING_CAP;
        count--;
        return val;
    }
};

// Static array
constexpr int DYN_MAX = 64;
struct StaticArray {
    int64_t data[DYN_MAX]{};
    int64_t len = 0;
    void push(int64_t val) { if (len < DYN_MAX) data[len++] = val; }
};

int main() {
    pool_reset();
    for (int64_t i = 1; i <= 100; i++) list_push(i);
    sink = list_len();
    sink = list_sum();

    RingBuffer ring;
    for (int i = 0; i < 10; i++) ring.push(int64_t(i) * 10);
    sink = ring.count;
    sink = ring.pop();
    sink = ring.pop();

    StaticArray arr;
    for (int i = 0; i < 50; i++) arr.push(int64_t(i) * i);
    sink = arr.len;
    sink = arr.data[49];

    return 0;
}
