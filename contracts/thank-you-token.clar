;; ------------------------------------------------------
;; thank-you-token.clar
;; A non-transferable "reputation token" users give to others
;; Each wallet can thank another wallet, increasing their "score".
;; Tokens cannot be transferred, only earned by others.
;; ------------------------------------------------------

;; Removed non-ASCII characters from line 10 (smart quotes were causing compilation errors)
(define-data-var deployer principal tx-sender)

;; Mapping of user -> total thanks received
(define-map thanks
  { user: principal }
  { amount: uint })

;; Total thank tokens given on the contract
(define-data-var total-thanks uint u0)

;; ------------------------------------------------------
;; Errors
;; ------------------------------------------------------
(define-constant ERR-CANNOT-THANK-SELF (err u100))
(define-constant ERR-ZERO-AMOUNT (err u101))

;; ------------------------------------------------------
;; Public Functions
;; ------------------------------------------------------

;; Give someone reputation points
(define-public (give-thanks (recipient principal) (amount uint))
  (begin
    (asserts! (not (is-eq recipient tx-sender)) ERR-CANNOT-THANK-SELF)
    (asserts! (> amount u0) ERR-ZERO-AMOUNT)

    (let ((current-amount (default-to u0 (get amount (map-get? thanks { user: recipient })))))
      (map-set thanks { user: recipient } { amount: (+ current-amount amount) })
      (var-set total-thanks (+ (var-get total-thanks) amount))

      (print { event: "thanks-given", from: tx-sender, to: recipient, amount: amount })
      (ok { recipient: recipient, new-total: (+ current-amount amount) })
    )
  )
)

;; ------------------------------------------------------
;; Read-Only View Functions
;; ------------------------------------------------------

;; View how many thanks a user has
(define-read-only (get-thanks-of (user principal))
  (default-to u0 (get amount (map-get? thanks { user: user }) )))

;; View global total thanks count
(define-read-only (get-total-thanks)
  (var-get total-thanks))

;; Get admin/deployer
(define-read-only (get-owner)
  (var-get deployer))
