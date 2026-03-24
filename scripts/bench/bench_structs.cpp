// bench_structs.cpp — Struct benchmark in C++ with stdlib.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>

struct Point3D { int64_t x, y, z; };

static Point3D point_add(Point3D a, Point3D b) {
    return {a.x + b.x, a.y + b.y, a.z + b.z};
}

static int64_t point_dot(Point3D a, Point3D b) {
    return a.x * b.x + a.y * b.y + a.z * b.z;
}

static int64_t point_magnitude_sq(Point3D p) {
    return p.x * p.x + p.y * p.y + p.z * p.z;
}

struct BBox { int64_t min_x, min_y, max_x, max_y; };

static BBox bbox_union(BBox a, BBox b) {
    return {
        std::min(a.min_x, b.min_x), std::min(a.min_y, b.min_y),
        std::max(a.max_x, b.max_x), std::max(a.max_y, b.max_y),
    };
}

static int64_t bbox_area(BBox b) {
    int64_t w = std::max(b.max_x - b.min_x, int64_t{0});
    int64_t h = std::max(b.max_y - b.min_y, int64_t{0});
    return w * h;
}

static int64_t stack_sum() {
    std::array<int64_t, 64> arr;
    for (int i = 0; i < 64; i++) arr[i] = int64_t(i) * i;
    return std::accumulate(arr.begin(), arr.end(), int64_t{0});
}

static int64_t stack_sort_median() {
    std::array<int64_t, 16> arr = {42, 17, 93, 5, 28, 71, 36, 84, 9, 50, 63, 21, 77, 14, 88, 31};
    std::sort(arr.begin(), arr.end());
    return arr[8];
}

int main() {
    Point3D a{1, 2, 3}, b{4, 5, 6};
    auto c = point_add(a, b);
    std::cout << "add: " << c.x << " " << c.y << " " << c.z << "\n";
    std::cout << "dot: " << point_dot(a, b) << "\n";
    std::cout << "mag_sq: " << point_magnitude_sq(b) << "\n";

    BBox b1{0, 0, 10, 10}, b2{5, 5, 20, 15};
    std::cout << "union area: " << bbox_area(bbox_union(b1, b2)) << "\n";
    std::cout << "stack_sum: " << stack_sum() << "\n";
    std::cout << "sort_median: " << stack_sort_median() << "\n";
    return 0;
}
