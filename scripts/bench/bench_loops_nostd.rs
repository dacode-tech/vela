// bench_loops_nostd.rs — Loop benchmark, Rust no_std.
#![no_std]
#![no_main]

use core::ptr;

static mut SINK: i64 = 0;

fn sum_of_squares(n: i64) -> i64 {
    let mut sum: i64 = 0;
    let mut i: i64 = 1;
    while i <= n { sum += i * i; i += 1; }
    sum
}

fn factorial(n: i64) -> i64 {
    let mut result: i64 = 1;
    let mut i: i64 = 2;
    while i <= n { result *= i; i += 1; }
    result
}

fn fizzbuzz_count(n: i64) -> i64 {
    let mut count: i64 = 0;
    let mut i: i64 = 1;
    while i <= n {
        if i % 15 == 0 { count += 1; }
        else if i % 3 == 0 { count += 1; }
        else if i % 5 == 0 { count += 1; }
        i += 1;
    }
    count
}

fn collatz_steps(n: i64) -> i64 {
    let mut steps: i64 = 0;
    let mut val = n;
    while val != 1 && val > 0 {
        val = if val % 2 == 0 { val / 2 } else { 3 * val + 1 };
        steps += 1;
    }
    steps
}

#[no_mangle]
pub extern "C" fn main() -> i32 {
    unsafe {
        ptr::write_volatile(&mut SINK, sum_of_squares(100));
        ptr::write_volatile(&mut SINK, factorial(12));
        ptr::write_volatile(&mut SINK, fizzbuzz_count(100));
        ptr::write_volatile(&mut SINK, collatz_steps(27));
    }
    0
}

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! { loop {} }
