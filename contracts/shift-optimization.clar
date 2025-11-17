(define-data-var next-shift-id uint u1)

(define-map shifts
  { shift-id: uint }
  { duration: uint })

(define-public (schedule-shift (duration uint))
  (let ((shift-id (var-get next-shift-id)))
    (map-set shifts { shift-id: shift-id } { duration: duration })
    (var-set next-shift-id (+ shift-id u1))
    (ok shift-id)))

(define-read-only (get-shift (id uint))
  (map-get? shifts { shift-id: id }))
