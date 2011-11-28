;;; rcfiles.lisp --- Unix-like RC files for Common Lisp systems

;; Copyright (C) 2010 Didier Verna

;; Author:        Didier Verna <didier@lrde.epita.fr>
;; Maintainer:    Didier Verna <didier@lrde.epita.fr>
;; Created:       Mon May 31 17:42:57 2010
;; Last Revision: Mon Nov 28 10:30:41 2011

;; This file is part of CL-RCFiles.

;; Permission is hereby granted, free of charge, to any person
;; obtaining a copy of this software and associated documentation
;; files (the "Software"), to deal in the Software without
;; restriction, including without limitation the rights to use,
;; copy, modify, merge, publish, distribute, sublicense, and/or sell
;; copies of the Software, and to permit persons to whom the
;; Software is furnished to do so, subject to the following
;; conditions:

;; The above copyright notice and this permission notice shall be
;; included in all copies or substantial portions of the Software.

;; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
;; EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES
;; OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
;; NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
;; HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
;; WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
;; FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
;; OTHER DEALINGS IN THE SOFTWARE.


;;; Commentary:

;; Contents management by FCM version 0.1.


;;; Code:

(in-package :com.dvlsoft.rcfiles)

(defvar *directory* (merge-pathnames "share/common-lisp/rc/"
				     (user-homedir-pathname))
  "Directory where initialization files should be found.")

(defvar *pre-directory* (merge-pathnames "pre/" *directory*)
  "Directory where pre-loading initialization files should be found.")

(defvar *post-directory* (merge-pathnames "post/" *directory*)
  "Directory where post-loading initialization files should be found.")


(defmethod asdf:perform :before
    ((operation asdf:load-op) (component asdf:system))
  (let ((rcfile
	  (probe-file (merge-pathnames
		       (concatenate 'string
			 (asdf:component-name component) ".lisp")
		       *pre-directory*))))
    (when rcfile (load rcfile))))

(defmethod asdf:perform :after
    ((operation asdf:load-op) (component asdf:system))
  (let* ((rcfile-name
	   (concatenate 'string	(asdf:component-name component) ".lisp"))
	 (rcfile
	   (or (probe-file (merge-pathnames rcfile-name *post-directory*))
	       ;; for backward-compatibility
	       (probe-file (merge-pathnames rcfile-name *directory*)))))
    (when rcfile (load rcfile))))


;;; rcfiles.lisp ends here
