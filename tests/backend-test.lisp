;;;; Smoke + capability registry.

(in-package #:unicode-backend-icu4j/tests)

#+abcl
(deftest backend-installed
  ;; 0.2.0: loading registers the backend; tier 1 on ABCL (cl-stack#932).
  (let ((backend (default-unicode-backend)))
    (ok (typep backend 'icu4j-backend))
    (ok (eq :cl-stack (backend-tier backend)))
    (ok (null *unicode-backend*) "loading does not set *unicode-backend*")
    (dolist (cap '(:properties :normalize :nfkc-casefold :casefold :idna
                   :script :emoji :char-name :breaks :uset))
      (ok (member cap (backend-capabilities backend))
          (format nil "capability ~s" cap)))))

#-abcl
(deftest skip-non-abcl
  (ok t "non-ABCL: skip"))
