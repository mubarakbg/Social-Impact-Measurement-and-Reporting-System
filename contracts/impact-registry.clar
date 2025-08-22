;; Social Impact Registry Contract
;; Manages program registration, coordinator assignment, and program lifecycle

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-PROGRAM-NOT-FOUND (err u101))
(define-constant ERR-PROGRAM-EXISTS (err u102))
(define-constant ERR-INVALID-STATUS (err u103))
(define-constant ERR-INVALID-INPUT (err u104))

;; Program status constants
(define-constant STATUS-DRAFT u0)
(define-constant STATUS-ACTIVE u1)
(define-constant STATUS-PAUSED u2)
(define-constant STATUS-COMPLETED u3)
(define-constant STATUS-CANCELLED u4)

;; Data structures
(define-map programs
  { program-id: uint }
  {
    name: (string-ascii 100),
    description: (string-ascii 500),
    coordinator: principal,
    status: uint,
    created-at: uint,
    updated-at: uint,
    target-beneficiaries: uint,
    budget-allocated: uint
  }
)

(define-map coordinators
  { coordinator: principal }
  {
    name: (string-ascii 100),
    organization: (string-ascii 100),
    registered-at: uint,
    active-programs: uint,
    total-programs: uint
  }
)

;; Program counter
(define-data-var program-counter uint u0)

;; Authorization helpers
(define-private (is-contract-owner)
  (is-eq tx-sender CONTRACT-OWNER)
)

(define-private (is-program-coordinator (program-id uint))
  (match (map-get? programs { program-id: program-id })
    program (is-eq tx-sender (get coordinator program))
    false
  )
)

;; Coordinator management
(define-public (register-coordinator (name (string-ascii 100)) (organization (string-ascii 100)))
  (begin
    (asserts! (> (len name) u0) ERR-INVALID-INPUT)
    (asserts! (> (len organization) u0) ERR-INVALID-INPUT)
    (map-set coordinators
      { coordinator: tx-sender }
      {
        name: name,
        organization: organization,
        registered-at: block-height,
        active-programs: u0,
        total-programs: u0
      }
    )
    (ok true)
  )
)

;; Program management
(define-public (create-program
  (name (string-ascii 100))
  (description (string-ascii 500))
  (target-beneficiaries uint)
  (budget-allocated uint)
)
  (let
    (
      (program-id (+ (var-get program-counter) u1))
    )
    (asserts! (> (len name) u0) ERR-INVALID-INPUT)
    (asserts! (> (len description) u0) ERR-INVALID-INPUT)
    (asserts! (> target-beneficiaries u0) ERR-INVALID-INPUT)
    (asserts! (> budget-allocated u0) ERR-INVALID-INPUT)
    (asserts! (is-some (map-get? coordinators { coordinator: tx-sender })) ERR-NOT-AUTHORIZED)

    (map-set programs
      { program-id: program-id }
      {
        name: name,
        description: description,
        coordinator: tx-sender,
        status: STATUS-DRAFT,
        created-at: block-height,
        updated-at: block-height,
        target-beneficiaries: target-beneficiaries,
        budget-allocated: budget-allocated
      }
    )

    ;; Update coordinator stats
    (match (map-get? coordinators { coordinator: tx-sender })
      coordinator-data
      (map-set coordinators
        { coordinator: tx-sender }
        (merge coordinator-data { total-programs: (+ (get total-programs coordinator-data) u1) })
      )
      false
    )

    (var-set program-counter program-id)
    (ok program-id)
  )
)

(define-public (update-program-status (program-id uint) (new-status uint))
  (let
    (
      (program (unwrap! (map-get? programs { program-id: program-id }) ERR-PROGRAM-NOT-FOUND))
    )
    (asserts! (is-program-coordinator program-id) ERR-NOT-AUTHORIZED)
    (asserts! (<= new-status STATUS-CANCELLED) ERR-INVALID-STATUS)

    (map-set programs
      { program-id: program-id }
      (merge program {
        status: new-status,
        updated-at: block-height
      })
    )

    ;; Update coordinator active programs count
    (if (and (is-eq (get status program) STATUS-DRAFT) (is-eq new-status STATUS-ACTIVE))
      (match (map-get? coordinators { coordinator: (get coordinator program) })
        coordinator-data
        (map-set coordinators
          { coordinator: (get coordinator program) }
          (merge coordinator-data { active-programs: (+ (get active-programs coordinator-data) u1) })
        )
        false
      )
      true
    )

    (if (and (is-eq (get status program) STATUS-ACTIVE) (or (is-eq new-status STATUS-COMPLETED) (is-eq new-status STATUS-CANCELLED)))
      (match (map-get? coordinators { coordinator: (get coordinator program) })
        coordinator-data
        (map-set coordinators
          { coordinator: (get coordinator program) }
          (merge coordinator-data { active-programs: (- (get active-programs coordinator-data) u1) })
        )
        false
      )
      true
    )

    (ok true)
  )
)

;; Read-only functions
(define-read-only (get-program (program-id uint))
  (map-get? programs { program-id: program-id })
)

(define-read-only (get-coordinator (coordinator principal))
  (map-get? coordinators { coordinator: coordinator })
)

(define-read-only (get-program-count)
  (var-get program-counter)
)

(define-read-only (is-active-program (program-id uint))
  (match (map-get? programs { program-id: program-id })
    program (is-eq (get status program) STATUS-ACTIVE)
    false
  )
)
