module todolist::todo{

use std::string::String;

public struct TodoList has key, store {
    id: UID,
    items: vector<String>,
}

public fun new(ctx: &mut TxContext){
    let list = TodoList {
        id: object::new(ctx),
        items: vector[],
    };

    transfer::transfer(list, tx_context::sender(ctx));
    }
}
