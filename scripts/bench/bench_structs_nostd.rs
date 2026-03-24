// bench_structs_nostd.rs — Struct benchmark, Rust no_std.
#![no_std]
#![no_main]

use core::ptr;

static mut SINK: i64 = 0;

#[derive(Clone, Copy)]
struct Point3D { x: i64, y: i64, z: i64 }

fn point_add(a: Point3D, b: Point3D) -> Point3D {
    Point3D { x: a.x + b.x, y: a.y + b.y, z: a.z + b.z }
}

fn point_dot(a: Point3D, b: Point3D) -> i64 {
    a.x * b.x + a.y * b.y + a.z * b.z
}

fn point_magnitude_sq(p: Point3D) -> i64 {
    p.x * p.x + p.y * p.y + p.z * p.z
}

#[derive(Clone, Copy)]
struct BBox { min_x: i64, min_y: i64, max_x: i64, max_y: i64 }

fn bbox_union(a: BBox, b: BBox) -> BBox {
    let min = |x: i64, y: i64| if x < y { x } else { y };
    let max = |x: i64, y: i64| if x > y { x } else { y };
    BBox {
        min_x: min(a.min_x, b.min_x),
        min_y: min(a.min_y, b.min_y),
        max_x: max(a.max_x, b.max_x),
        max_y: max(a.max_y, b.max_y),
    }
}

fn bbox_area(b: BBox) -> i64 {
    let w = b.max_x - b.min_x;
    let h = b.max_y - b.min_y;
    let w = if w < 0 { 0 } else { w };
    let h = if h < 0 { 0 } else { h };
    w * h
}

fn stack_sum() -> i64 {
    let mut arr = [0i64; 64];
    let mut i = 0;
    while i < 64 { arr[i] = (i as i64) * (i as i64); i += 1; }
    let mut sum: i64 = 0;
    i = 0;
    while i < 64 { sum += arr[i]; i += 1; }
    sum
}

fn stack_sort_median() -> i64 {
    let mut arr: [i64; 16] = [42, 17, 93, 5, 28, 71, 36, 84, 9, 50, 63, 21, 77, 14, 88, 31];
    let mut i = 0;
    while i < 16 {
        let mut j = i + 1;
        while j < 16 {
            if arr[j] < arr[i] {
                let tmp = arr[i]; arr[i] = arr[j]; arr[j] = tmp;
            }
            j += 1;
        }
        i += 1;
    }
    arr[8]
}

#[no_mangle]
pub extern "C" fn main() -> i32 {
    unsafe {
        let a = Point3D { x: 1, y: 2, z: 3 };
        let b = Point3D { x: 4, y: 5, z: 6 };
        let c = point_add(a, b);
        ptr::write_volatile(&mut SINK, c.x + c.y + c.z);
        ptr::write_volatile(&mut SINK, point_dot(a, b));
        ptr::write_volatile(&mut SINK, point_magnitude_sq(b));
        let b1 = BBox { min_x: 0, min_y: 0, max_x: 10, max_y: 10 };
        let b2 = BBox { min_x: 5, min_y: 5, max_x: 20, max_y: 15 };
        ptr::write_volatile(&mut SINK, bbox_area(bbox_union(b1, b2)));
        ptr::write_volatile(&mut SINK, stack_sum());
        ptr::write_volatile(&mut SINK, stack_sort_median());
    }
    0
}

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! { loop {} }
