(define-module (python_adblock_pkg)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (guix build-system trivial)
  #:use-module (guix gexp)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages elf)
  #:use-module (gnu packages base)
  #:use-module (gnu packages gcc)
  #:use-module (gnu packages web-browsers)
  #:export (python-adblock qutebrowser-adblock))

(define-public python-adblock
  (package
    (name "python-adblock")
    (version "0.6.0")
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://files.pythonhosted.org/packages/06/26/"
             "39fad77ba6fe8bd5b1c5ebe411ea84a768075f40caa5400e889678de39b3/"
             "adblock-" version
             "-cp37-abi3-manylinux_2_12_x86_64.manylinux2010_x86_64.whl"))
       (sha256
        (base32 "1grsg2vi9mj2hla80d40wfw23y0zkvgvafb0nr403qfk04qva26h"))))
    (build-system trivial-build-system)
    (native-inputs (list (list "unzip" unzip)
                         (list "patchelf" patchelf)))
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))
          (let ((site (string-append #$output "/lib/python3.12/site-packages")))
            (mkdir-p site)
            (system* (string-append (assoc-ref %build-inputs "unzip")
                                    "/bin/unzip") "-qq"
                     #$source "-d" site)
            (for-each (lambda (so)
                        (system* (string-append (assoc-ref %build-inputs
                                                           "patchelf")
                                                "/bin/patchelf") "--set-rpath"
                                 (string-append #$(file-append glibc "/lib")
                                                ":"
                                                #$gcc:lib "/lib") so))
                      (find-files site
                                  (lambda (name path)
                                    (string-suffix? ".so" name))))))))
    (home-page "https://github.com/ArniDagur/python-adblock")
    (synopsis "Python bindings to Brave's Rust adblock-rust engine")
    (description
     "Python binding for Brave's @code{adblock-rust} library,
used by qutebrowser's ABP-based content blocker
(@code{content.blocking.method} = @code{adblock} or @code{both}).
Unpacked and re-linked from the official PyPI manylinux wheel.")
    (license license:expat)))

(define-public qutebrowser-adblock
  (package
    (name "qutebrowser-adblock")
    (version (package-version qutebrowser))
    (source
     #f)
    (build-system trivial-build-system)
    (inputs (list qutebrowser python-adblock))
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))
          (let ((bin (string-append #$output "/bin")))
            (mkdir-p bin)
            (call-with-output-file (string-append bin "/qutebrowser")
              (lambda (port)
                (display "#!/bin/sh\n" port)
                (display (string-append "export GUIX_PYTHONPATH=\""
                          #$(file-append python-adblock
                                         "/lib/python3.12/site-packages")
                          "${GUIX_PYTHONPATH:+:$GUIX_PYTHONPATH}\"\n") port)
                (display (string-append "exec "
                                        #$(file-append qutebrowser
                                                       "/bin/qutebrowser")
                                        " \"$@\"\n") port)))
            (chmod (string-append bin "/qutebrowser") #o755)

            (symlink #$(file-append qutebrowser "/share")
                     (string-append #$output "/share"))))))
    (home-page (package-home-page qutebrowser))
    (synopsis "qutebrowser, wrapped so python-adblock is importable")
    (description
     "Runs the real qutebrowser with GUIX_PYTHONPATH extended
to include python-adblock, so @code{content.blocking.method = \"both\"}
actually gets Brave's Rust adblock engine instead of silently falling
back to the plain host-list blocker.")
    (license (package-license qutebrowser))))
