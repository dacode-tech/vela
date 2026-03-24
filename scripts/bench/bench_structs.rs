// bench_structs.rs — Struct benchmark in Rust with stdlib.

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
    BBox {
        min_x: a.min_x.min(b.min_x),
        min_y: a.min_y.min(b.min_y),
        max_x: a.max_x.max(b.max_x),
        max_y: a.max_y.max(b.max_y),
    }
}

fn bbox_area(b: BBox) -> i64 {
    let w = (b.max_x - b.min_x).max(0);
    let h = (b.max_y - b.min_y).max(0);
    w * h
}

fn stack_sum() -> i64 {
    let mut arr = [0i64; 64];
    for i in 0..64 {
        arr[i] = (i as i64) * (i as i64);
    }
    arr.iter().sum()
}

fn stack_sort_median() -> i64 {
    let mut arr: [i64; 16] = [42, 17, 93, 5, 28, 71, 36, 84, 9, 50, 63, 21, 77, 14, 88, 31];
    arr.sort();
    arr[8]
}

fn main() {
    let a = Point3D { x: 1, y: 2, z: 3 };
    let b = Point3D { x: 4, y: 5, z: 6 };
    let c = point_add(a, b);
    println!("add: {} {} {}", c.x, c.y, c.z);
    println!("dot: {}", point_dot(a, b));
    println!("mag_sq: {}", point_magnitude_sq(b));

    let b1 = BBox { min_x: 0, min_y: 0, max_x: 10, max_y: 10 };
    let b2 = BBox { min_x: 5, min_y: 5, max_x: 20, max_y: 15 };
    println!("union area: {}", bbox_area(bbox_union(b1, b2)));
    println!("stack_sum: {}", stack_sum());
    println!("sort_median: {}", stack_sort_median());
}
