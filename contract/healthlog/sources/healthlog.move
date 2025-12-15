// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Health Log Contract
/// A shared object for managing healthlog.
/// Rules:
/// - anyone can create and share a healthlog
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module healthlog::contract {
  /// A shared healthlog object.
  public struct Healthlog has key {
    id: UID,
    owner: address,
    log_count: u64
  }

  /// Create and share a Healthlog object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Healthlog {
      id: object::new(ctx),
      owner: ctx.sender(),
      log_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_log(manager: &mut Healthlog, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.log_count = manager.log_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_log(manager: &mut Healthlog, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.log_count > 0, 1);
    manager.log_count = manager.log_count - 1;
  }

  /// Get count
  public fun get_log_count(manager: &Healthlog): u64 {
    manager.log_count
  }
}
