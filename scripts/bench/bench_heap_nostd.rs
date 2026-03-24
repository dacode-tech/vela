// bench_heap_nostd.rs — Heap benchmark, Rust no_std.
// Uses static arrays instead of Box/Vec (no allocator).
#![no_std]
#![no_main]

use core::ptr;

static mut SINK: i64 = 0;

// Static pool linked list
#[derive(Clone, Copy)]
struct Node { value: i64, next: i32 }

const POOL_SIZE: usize = 128;
static mut POOL: [Node; POOL_SIZE] = {
    let mut arr = [Node { value: 0, next: -1 }; POOL_SIZE];
    // Workaround: const init fills all to default
    arr
};
static mut POOL_NEXT: i32 = 0;
static mut LIST_HEAD: i32 = -1;

unsafe fn pool_reset() { POOL_NEXT = 0; LIST_HEAD = -1; }

unsafe fn list_push(val: i64) -> bool {
    if POOL_NEXT >= POOL_SIZE as i32 { return false; }
    let idx = POOL_NEXT;
    POOL_NEXT += 1;
    POOL[idx as usize] = Node { value: val, next: LIST_HEAD };
    LIST_HEAD = idx;
    true
}

unsafe fn list_sum() -> i64 {
    let mut sum: i64 = 0;
    let mut cur = LIST_HEAD;
    while cur >= 0 {
        sum += POOL[cur as usize].value;
        cur = POOL[cur as usize].next;
    }
    sum
}

unsafe fn list_len() -> i64 {
    let mut len: i64 = 0;
    let mut cur = LIST_HEAD;
    while cur >= 0 { len += 1; cur = POOL[cur as usize].next; }
    len
}

// Ring buffer
const RING_CAP: usize = 8;
struct RingBuffer {
    buf: [i64; RING_CAP],
    head: usize,
    tail: usize,
    count: usize,
}

impl RingBuffer {
    const fn new() -> Self {
        RingBuffer { buf: [0; RING_CAP], head: 0, tail: 0, count: 0 }
    }
    fn push(&mut self, val: i64) -> bool {
        if self.count >= RING_CAP { return false; }
        self.buf[self.tail] = val;
        self.tail = (self.tail + 1) % RING_CAP;
        self.count += 1;
        true
    }
    fn pop(&mut self) -> i64 {
        if self.count == 0 { return -1; }
        let val = self.buf[self.head];
        self.head = (self.head + 1) % RING_CAP;
        self.count -= 1;
        val
    }
}

// Static array
const DYN_MAX: usize = 64;
struct StaticArray {
    data: [i64; DYN_MAX],
    len: usize,
}

impl StaticArray {
    const fn new() -> Self { StaticArray { data: [0; DYN_MAX], len: 0 } }
    fn push(&mut self, val: i64) {
        if self.len < DYN_MAX { self.data[self.len] = val; self.len += 1; }
    }
}

#[no_mangle]
pub extern "C" fn main() -> i32 {
    unsafe {
        pool_reset();
        let mut i: i64 = 1;
        while i <= 100 { list_push(i); i += 1; }
        ptr::write_volatile(&mut SINK, list_len());
        ptr::write_volatile(&mut SINK, list_sum());

        let mut ring = RingBuffer::new();
        i = 0;
        while i < 10 { ring.push(i * 10); i += 1; }
        ptr::write_volatile(&mut SINK, ring.count as i64);
        ptr::write_volatile(&mut SINK, ring.pop());
        ptr::write_volatile(&mut SINK, ring.pop());

        let mut arr = StaticArray::new();
        i = 0;
        while i < 50 { arr.push(i * i); i += 1; }
        ptr::write_volatile(&mut SINK, arr.len as i64);
        ptr::write_volatile(&mut SINK, arr.data[49]);
    }
    0
}

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! { loop {} }
