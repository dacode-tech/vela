// bench_structs_avr.c — Struct benchmark using AVR-appropriate types.
// Uses int8_t for coordinates, int16_t for areas — typical embedded sizes.
#include <stdio.h>
#include <stdint.h>

typedef struct { int8_t x; int8_t y; int8_t z; } Point3D;

static Point3D point_add(Point3D a, Point3D b) {
    return (Point3D){ a.x + b.x, a.y + b.y, a.z + b.z };
}

static int16_t point_dot(Point3D a, Point3D b) {
    return (int16_t)(a.x * b.x) + (int16_t)(a.y * b.y) + (int16_t)(a.z * b.z);
}

static int16_t point_magnitude_sq(Point3D p) {
    return (int16_t)(p.x * p.x) + (int16_t)(p.y * p.y) + (int16_t)(p.z * p.z);
}

typedef struct { int8_t min_x; int8_t min_y; int8_t max_x; int8_t max_y; } BBox;

static BBox bbox_union(BBox a, BBox b) {
    BBox r;
    r.min_x = (a.min_x < b.min_x) ? a.min_x : b.min_x;
    r.min_y = (a.min_y < b.min_y) ? a.min_y : b.min_y;
    r.max_x = (a.max_x > b.max_x) ? a.max_x : b.max_x;
    r.max_y = (a.max_y > b.max_y) ? a.max_y : b.max_y;
    return r;
}

static int16_t bbox_area(BBox b) {
    int16_t w = (int16_t)(b.max_x - b.min_x);
    int16_t h = (int16_t)(b.max_y - b.min_y);
    if (w < 0) w = 0;
    if (h < 0) h = 0;
    return w * h;
}

// Stack array with 8-bit elements
static int16_t stack_sum(void) {
    uint8_t arr[32];
    for (uint8_t i = 0; i < 32; i++) {
        arr[i] = i * 2;
    }
    int16_t sum = 0;
    for (uint8_t i = 0; i < 32; i++) {
        sum += arr[i];
    }
    return sum;
}

// Selection sort on 8-element array (realistic for AVR RAM)
static uint8_t stack_sort_median(void) {
    uint8_t arr[8] = {42, 17, 93, 5, 28, 71, 36, 84};
    for (uint8_t i = 0; i < 8; i++) {
        for (uint8_t j = i + 1; j < 8; j++) {
            if (arr[j] < arr[i]) {
                uint8_t tmp = arr[i];
                arr[i] = arr[j];
                arr[j] = tmp;
            }
        }
    }
    return arr[4];
}

int main(void) {
    Point3D a = {1, 2, 3};
    Point3D b = {4, 5, 6};
    Point3D c = point_add(a, b);
    printf("add: %d %d %d\n", c.x, c.y, c.z);
    printf("dot: %d\n", point_dot(a, b));
    printf("mag_sq: %d\n", point_magnitude_sq(b));

    BBox b1 = {0, 0, 10, 10};
    BBox b2 = {5, 5, 20, 15};
    BBox u = bbox_union(b1, b2);
    printf("union area: %d\n", bbox_area(u));

    printf("stack_sum: %d\n", stack_sum());
    printf("sort_median: %d\n", stack_sort_median());
    return 0;
}
