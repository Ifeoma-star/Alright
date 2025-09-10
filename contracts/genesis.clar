;; title: Bakery Smart Contract
;; version: 1.0
;; summary: A smart contract for managing a bakery's inventory and orders
;; description: Handles bakery inventory, customer orders, and payments

;; traits
(use-trait fungible-token .ft-trait.fungible-token)

;; constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-out-of-stock (err u101))
(define-constant err-invalid-price (err u102))

;; data vars
(define-data-var min-order-amount uint u1)

;; data maps
(define-map inventory
    { item-id: uint }
    {
        name: (string-ascii 24),
        price: uint,
        quantity: uint
    }
)

(define-map orders
    { order-id: uint }
    {
        customer: principal,
        item-id: uint,
        quantity: uint,
        total-price: uint,
        status: (string-ascii 12)
    }
)

(define-data-var order-nonce uint u0)

;; public functions
(define-public (add-inventory-item (item-id uint) (name (string-ascii 24)) (price uint) (quantity uint))
    (begin
        (asserts! (is-eq tx-sender contract-owner) err-owner-only)
        (ok (map-set inventory
            { item-id: item-id }
            {
                name: name,
                price: price,
                quantity: quantity
            }
        ))
    )
)

(define-public (place-order (item-id uint) (quantity uint) (payment <fungible-token>))
    (let
        (
            (item (unwrap! (map-get? inventory {item-id: item-id}) (err u103)))
            (total-price (* quantity (get price item)))
            (order-id (+ (var-get order-nonce) u1))
        )
        (asserts! (>= (get quantity item) quantity) err-out-of-stock)
        (asserts! (>= quantity (var-get min-order-amount)) (err u104))
        
        ;; Process payment
        (try! (contract-call? payment transfer total-price tx-sender contract-owner))
        
        ;; Update inventory
        (map-set inventory
            { item-id: item-id }
            {
                name: (get name item),
                price: (get price item),
                quantity: (- (get quantity item) quantity)
            }
        )
        
        ;; Create order
        (var-set order-nonce order-id)
        (ok (map-set orders
            { order-id: order-id }
            {
                customer: tx-sender,
                item-id: item-id,
                quantity: quantity,
                total-price: total-price,
                status: "completed"
            }
        ))
    )
)

;; read only functions
(define-read-only (get-inventory-item (item-id uint))
    (map-get? inventory {item-id: item-id})
)

(define-read-only (get-order (order-id uint))
    (map-get? orders {order-id: order-id})
)

;; private functions
(define-private (check-owner)
    (is-eq tx-sender contract-owner)
)