// a simple struct with methods and generics.
use std::collections::HashMap;

const MAX_SIZE: usize = 128;
static VERSION: &str = "0.1.0";

#[derive(Debug, Clone)]
struct User<T> {
    name: String,
    data: T,
}

impl<T> User<T> {
    fn new(name: String, data: T) -> Self {
        Self { name, data }
    }

    fn get_data(&self) -> &T {
        &self.data
    }
}

fn main() {
    let mut users: HashMap<u32, User<i32>> = HashMap::new();

    for i in 0..MAX_SIZE {
        let value = i * 2;
        users.insert(i as u32, User::new(format!("User {i}"), value as i32));
    }

    println!("{:?}", users.get(&42));
}
