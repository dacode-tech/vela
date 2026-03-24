// bench_structs_nostd.cpp — Struct benchmark, C++ freestanding (no libstdc++).
#include <cstdint>

static volatile int64_t sink;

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
        a.min_x < b.min_x ? a.min_x : b.min_x,
        a.min_y < b.min_y ? a.min_y : b.min_y,
        a.max_x > b.max_x ? a.max_x : b.max_x,
        a.max_y > b.max_y ? a.max_y : b.max_y,
    };
}

static int64_t bbox_area(BBox b) {
    int64_t w = b.max_x - b.min_x;
    int64_t h = b.max_y - b.min_y;
    if (w < 0) w = 0;
    if (h < 0) h = 0;
    return w * h;
}

static int64_t stack_sum() {
    int64_t arr[64];
    for (int i = 0; i < 64; i++) arr[i] = int64_t(i) * i;
    int64_t sum = 0;
    for (int i = 0; i < 64; i++) sum += arr[i];
    return sum;
}

static int64_t stack_sort_median() {
    int64_t arr[16] = {42, 17, 93, 5, 28, 71, 36, 84, 9, 50, 63, 21, 77, 14, 88, 31};
    for (int i = 0; i < 16; i++) {
        for (int j = i + 1; j < 16; j++) {
            if (arr[j] < arr[i]) {
                int64_t tmp = arr[i]; arr[i] = arr[j]; arr[j] = tmp;
            }
        }
    }
    return arr[8];
}

int main() {
    Point3D a{1, 2, 3}, b{4, 5, 6};
    auto c = point_add(a, b);
    sink = c.x + c.y + c.z;
    sink = point_dot(a, b);
    sink = point_magnitude_sq(b);
    BBox b1{0, 0, 10, 10}, b2{5, 5, 20, 15};
    sink = bbox_area(bbox_union(b1, b2));
    sink = stack_sum();
    sink = stack_sort_median();
    return 0;
}
