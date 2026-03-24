// bench_structs.c — Struct + stack allocation benchmark for binary size comparison.
// Equivalent to bench_structs.vl: point operations, bounding box, stack array.
#include <stdio.h>
#include <stdint.h>

typedef struct { int64_t x; int64_t y; int64_t z; } Point3D;

static Point3D point_add(Point3D a, Point3D b) {
    return (Point3D){ a.x + b.x, a.y + b.y, a.z + b.z };
}

static int64_t point_dot(Point3D a, Point3D b) {
    return a.x * b.x + a.y * b.y + a.z * b.z;
}

static int64_t point_magnitude_sq(Point3D p) {
    return p.x * p.x + p.y * p.y + p.z * p.z;
}

typedef struct { int64_t min_x; int64_t min_y; int64_t max_x; int64_t max_y; } BBox;

static BBox bbox_union(BBox a, BBox b) {
    BBox r;
    r.min_x = (a.min_x < b.min_x) ? a.min_x : b.min_x;
    r.min_y = (a.min_y < b.min_y) ? a.min_y : b.min_y;
    r.max_x = (a.max_x > b.max_x) ? a.max_x : b.max_x;
    r.max_y = (a.max_y > b.max_y) ? a.max_y : b.max_y;
    return r;
}

static int64_t bbox_area(BBox b) {
    int64_t w = b.max_x - b.min_x;
    int64_t h = b.max_y - b.min_y;
    if (w < 0) w = 0;
    if (h < 0) h = 0;
    return w * h;
}

// Stack array operations
static int64_t stack_sum(void) {
    int64_t arr[64];
    for (int i = 0; i < 64; i++) {
        arr[i] = (int64_t)(i * i);
    }
    int64_t sum = 0;
    for (int i = 0; i < 64; i++) {
        sum += arr[i];
    }
    return sum;
}

// Bubble sort on stack array
static int64_t stack_sort_median(void) {
    int64_t arr[16] = {42, 17, 93, 5, 28, 71, 36, 84, 9, 50, 63, 21, 77, 14, 88, 31};
    for (int i = 0; i < 16; i++) {
        for (int j = i + 1; j < 16; j++) {
            if (arr[j] < arr[i]) {
                int64_t tmp = arr[i];
                arr[i] = arr[j];
                arr[j] = tmp;
            }
        }
    }
    return arr[8]; // median
}

int main(void) {
    Point3D a = {1, 2, 3};
    Point3D b = {4, 5, 6};
    Point3D c = point_add(a, b);
    printf("add: %lld %lld %lld\n", (long long)c.x, (long long)c.y, (long long)c.z);
    printf("dot: %lld\n", (long long)point_dot(a, b));
    printf("mag_sq: %lld\n", (long long)point_magnitude_sq(b));

    BBox b1 = {0, 0, 10, 10};
    BBox b2 = {5, 5, 20, 15};
    BBox u = bbox_union(b1, b2);
    printf("union area: %lld\n", (long long)bbox_area(u));

    printf("stack_sum: %lld\n", (long long)stack_sum());
    printf("sort_median: %lld\n", (long long)stack_sort_median());
    return 0;
}
