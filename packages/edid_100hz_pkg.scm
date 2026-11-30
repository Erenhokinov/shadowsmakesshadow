(define-module (edid_100hz_pkg)
  #:use-module (guix packages)
  #:use-module (guix gexp)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (guix build-system trivial)
  #:export (edid-100hz-firmware))

(define-public edid-100hz-firmware
  (package
    (name "edid-100hz-firmware")
    (version "1")
    (source
     (local-file "100hz.bin"))
    (build-system trivial-build-system)
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))
          (let ((dir (string-append #$output "/lib/firmware/edid")))
            (mkdir-p dir)
            (copy-file #$source
                       (string-append dir "/100hz.bin"))))))
    (home-page #f)
    (synopsis "100Hz EDID override for eDP-1")
    (description
     "Forces the 100Hz mode via a custom EDID blob on the
eDP-1 output, loaded with the drm.edid_firmware kernel parameter.")
    (license license:public-domain)))
