// bench_heap.rs — Heap benchmark in Rust with stdlib.

struct Node {
    value: i64,
    next: Option<Box<Node>>,
}

fn list_push(head: Option<Box<Node>>, val: i64) -> Option<Box<Node>> {
    Some(Box::new(Node { value: val, next: head }))
}

fn list_sum(head: &Option<Box<Node>>) -> i64 {
    let mut sum = 0i64;
    let mut cur = head;
    while let Some(node) = cur {
        sum += node.value;
        cur = &node.next;
    }
    sum
}

fn list_len(head: &Option<Box<Node>>) -> i64 {
    let mut len = 0i64;
    let mut cur = head;
    while let Some(node) = cur {
        len += 1;
        cur = &node.next;
    }
    len
}

struct RingBuffer {
    buf: Vec<i64>,
    head: usize,
    tail: usize,
    count: usize,
}

impl RingBuffer {
    fn new(cap: usize) -> Self {
        RingBuffer { buf: vec![0; cap], head: 0, tail: 0, count: 0 }
    }
    fn push(&mut self, val: i64) -> bool {
        if self.count >= self.buf.len() { return false; }
        self.buf[self.tail] = val;
        self.tail = (self.tail + 1) % self.buf.len();
        self.count += 1;
        true
    }
    fn pop(&mut self) -> Option<i64> {
        if self.count == 0 { return None; }
        let val = self.buf[self.head];
        self.head = (self.head + 1) % self.buf.len();
        self.count -= 1;
        Some(val)
    }
}

fn main() {
    // Linked list
    let mut head: Option<Box<Node>> = None;
    for i in 1..=100 {
        head = list_push(head, i);
    }
    println!("list len: {}", list_len(&head));
    println!("list sum: {}", list_sum(&head));

    // Ring buffer
    let mut ring = RingBuffer::new(8);
    for i in 0..10 { ring.push(i * 10); }
    println!("ring count: {}", ring.count);
    println!("ring pop: {}", ring.pop().unwrap_or(-1));
    println!("ring pop: {}", ring.pop().unwrap_or(-1));

    // Vec (dynamic array)
    let mut darr: Vec<i64> = Vec::with_capacity(4);
    for i in 0..50 { darr.push(i * i); }
    println!("dyn len: {}", darr.len());
    println!("dyn cap: {}", darr.capacity());
    println!("dyn[49]: {}", darr[49]);
}
