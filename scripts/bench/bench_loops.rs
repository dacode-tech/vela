// bench_loops.rs — Loop benchmark in Rust with stdlib.

fn sum_of_squares(n: i64) -> i64 {
    let mut sum: i64 = 0;
    for i in 1..=n {
        sum += i * i;
    }
    sum
}

fn factorial(n: i64) -> i64 {
    let mut result: i64 = 1;
    for i in 2..=n {
        result *= i;
    }
    result
}

fn fizzbuzz_count(n: i64) -> i64 {
    let mut count: i64 = 0;
    for i in 1..=n {
        if i % 15 == 0 { count += 1; }
        else if i % 3 == 0 { count += 1; }
        else if i % 5 == 0 { count += 1; }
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

fn main() {
    println!("sum_squares(100): {}", sum_of_squares(100));
    println!("factorial(12): {}", factorial(12));
    println!("fizzbuzz(100): {}", fizzbuzz_count(100));
    println!("collatz(27): {}", collatz_steps(27));
}
