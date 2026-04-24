use ::aztec::macros::aztec;

#[aztec]
pub contract Pool {
    use ::aztec::{
        macros::{functions::{external, initializer, only_self, view}, storage::storage},
        state_vars::{Map, Owned, PrivateSet, PublicMutable},
        protocol::{address::AztecAddress}
    };

    #[storage]
    struct Storage<Context>{
        admin: PublicMutable<AztecAddress, Context>,
    }

    #[external("public")]
    #[initializer]
    fn constructor(admin: AztecAddress){
        self.storage.admin.write(admin);
    }

    #[external("public")]
    #[view]
    fn get_admin() -> AztecAddress {
        self.storage.admin.read()
    }
}