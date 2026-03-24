// bench_heap.cpp — Heap benchmark in C++ with stdlib.
#include <cstdint>
#include <iostream>
#include <memory>
#include <vector>

// Linked list using unique_ptr
struct Node {
    int64_t value;
    std::unique_ptr<Node> next;
    Node(int64_t v, std::unique_ptr<Node> n) : value(v), next(std::move(n)) {}
};

static std::unique_ptr<Node> list_push(std::unique_ptr<Node> head, int64_t val) {
    return std::make_unique<Node>(val, std::move(head));
}

static int64_t list_sum(const Node* head) {
    int64_t sum = 0;
    while (head) { sum += head->value; head = head->next.get(); }
    return sum;
}

static int64_t list_len(const Node* head) {
    int64_t len = 0;
    while (head) { len++; head = head->next.get(); }
    return len;
}

// Ring buffer
class RingBuffer {
    std::vector<int64_t> buf_;
    int64_t head_ = 0, tail_ = 0, count_ = 0;
public:
    explicit RingBuffer(int64_t cap) : buf_(cap, 0) {}
    bool push(int64_t val) {
        if (count_ >= static_cast<int64_t>(buf_.size())) return false;
        buf_[tail_] = val;
        tail_ = (tail_ + 1) % static_cast<int64_t>(buf_.size());
        count_++;
        return true;
    }
    int64_t pop() {
        if (count_ == 0) return -1;
        int64_t val = buf_[head_];
        head_ = (head_ + 1) % static_cast<int64_t>(buf_.size());
        count_--;
        return val;
    }
    int64_t count() const { return count_; }
};

int main() {
    // Linked list
    std::unique_ptr<Node> head;
    for (int64_t i = 1; i <= 100; i++) head = list_push(std::move(head), i);
    std::cout << "list len: " << list_len(head.get()) << "\n";
    std::cout << "list sum: " << list_sum(head.get()) << "\n";

    // Ring buffer
    RingBuffer ring(8);
    for (int i = 0; i < 10; i++) ring.push(int64_t(i) * 10);
    std::cout << "ring count: " << ring.count() << "\n";
    std::cout << "ring pop: " << ring.pop() << "\n";
    std::cout << "ring pop: " << ring.pop() << "\n";

    // Dynamic array (vector)
    std::vector<int64_t> darr;
    darr.reserve(4);
    for (int i = 0; i < 50; i++) darr.push_back(int64_t(i) * i);
    std::cout << "dyn len: " << darr.size() << "\n";
    std::cout << "dyn cap: " << darr.capacity() << "\n";
    std::cout << "dyn[49]: " << darr[49] << "\n";
    return 0;
}
