-- sdkwork:migration
-- id: 0003_demo_inventory_reservation_consistency
-- engine: postgres
-- module: sdkwork-inventory
-- purpose: Reconcile the seeded demo stock row with demo-reservation-1 so the
--   expired-reservation sweeper can release the reservation instead of failing
--   permanently with an inconsistent reserved stock warning.
-- reversible: false
-- rollback: forward-fix (the stock/reservation consistency is the canonical
--   state; reverting would recreate the un-releasable reservation)
-- transactional: true
-- lock: lightweight
-- lock_timeout: 2s
-- statement_timeout: 30s

BEGIN;

UPDATE commerce_inventory_stock AS stock
SET reserved_quantity = reservation.reserved_quantity,
    available_quantity = GREATEST(
        stock.on_hand_quantity - reservation.reserved_quantity,
        0
    ),
    updated_at = CURRENT_TIMESTAMP::text
FROM commerce_inventory_reservation AS reservation
WHERE reservation.id = 'demo-reservation-1'
  AND reservation.status = 'reserved'
  AND reservation.tenant_id = stock.tenant_id
  AND reservation.organization_id = stock.organization_id
  AND reservation.sku_id = stock.sku_id
  AND stock.id = 'demo-stock-160001'
  AND stock.reserved_quantity < reservation.reserved_quantity;

COMMIT;
