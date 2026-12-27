(in-package #:unicode-backend-icu4j)

(defclass icu4j-backend (unicode-backend) ()
  (:documentation "unicode-protocol backend over cl-stack-icu4j (ICU4J / ABCL)."))

(defvar *icu4j-backend* nil)

(defmethod backend-capabilities ((backend icu4j-backend))
  #+abcl
  '(:properties :normalize :nfkc-casefold :casefold :idna :script :emoji
    :char-name :joining-type :breaks :uset)
  #-abcl
  '())

(defmethod backend-tier ((backend icu4j-backend))
  "Tier 1 on ABCL: ICU4J through the stack's own cl-stack-icu4j."
  :cl-stack)

(defmethod backend-available-p ((backend icu4j-backend))
  "Only on ABCL."
  #+abcl t
  #-abcl nil)

#-abcl
(eval-when (:compile-toplevel :load-toplevel :execute)
  (warn "unicode-backend-icu4j: designed for ABCL (ICU4J)."))

(defun use-icu4j-backend (&optional (backend (or *icu4j-backend*
                                                 (setf *icu4j-backend*
                                                       (make-instance 'icu4j-backend)))))
  "Set the ICU4J backend as *UNICODE-BACKEND* explicitly, whatever else is
registered. Loading the system only registers it. Returns BACKEND."
  (use-unicode-backend backend)
  backend)

#+abcl
(register-unicode-backend (or *icu4j-backend*
                              (setf *icu4j-backend* (make-instance 'icu4j-backend))))
