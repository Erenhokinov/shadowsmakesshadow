(define-module (horizon)
  #:use-module (gnu packages base)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages elf)
  #:use-module (gnu packages gcc)
  #:use-module (gnu packages gl)
  #:use-module (gnu packages freedesktop)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages vulkan)
  #:use-module (gnu packages xdisorg)
  #:use-module (gnu packages xorg)
  #:use-module (guix build-system trivial)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (guix packages))

(define-public horizon-launcher
  (package
   (name "horizon-launcher")
   (version "0.1.0-99")
   (source
    (origin
     (method url-fetch)
     (uri "https://github.com/Erenhokinov/shadowsmakesshadow/releases/download/Horizon/horizon-launcher-linux-x86_64.tar.gz")
     (file-name "horizon-launcher-linux-x86_64.tar.gz")
     (sha256
      (base32 "1mc8a8p2bbcmzsf766np0pjd926xs60rswskhx31xgzvlpdq77qy"))))
   (build-system trivial-build-system)
   (inputs (list glibc gcc libxkbcommon wayland mesa vulkan-loader libxcb))
   (native-inputs (list patchelf tar gzip coreutils))
   (arguments
    (list
     #:modules '((guix build utils))
     #:builder
     #~(begin
         (use-modules (guix build utils))
         (define tar-bin (string-append #$tar "/bin/tar"))
         (define gzip-bin (string-append #$gzip "/bin/gzip"))
         (define chmod-bin (string-append #$coreutils "/bin/chmod"))
         (define patchelf-bin (string-append #$patchelf "/bin/patchelf"))
         (define ldso (string-append #$glibc "/lib/ld-linux-x86-64.so.2"))
         (define rpath
           (string-append "$ORIGIN:"
                          #$glibc "/lib:"
                          #$gcc:lib "/lib:"
                          #$libxkbcommon "/lib:"
                          #$wayland "/lib:"
                          #$mesa "/lib:"
                          #$vulkan-loader "/lib:"
                          #$libxcb "/lib"))
         (copy-file #$source "src.tar.gz")
         (invoke gzip-bin "-d" "src.tar.gz")
         (mkdir-p "work")
         (with-directory-excursion "work"
           (invoke tar-bin "xf" "../src.tar"))
         (mkdir-p (string-append #$output "/bin"))
         (copy-file "work/horizon-launcher"
                    (string-append #$output "/bin/horizon-launcher"))
         (invoke chmod-bin "755"
                 (string-append #$output "/bin/horizon-launcher"))
         (invoke patchelf-bin
                 "--set-interpreter" ldso
                 "--set-rpath" rpath
                 (string-append #$output "/bin/horizon-launcher")))))
   (home-page "https://playhorizon.dev")
   (synopsis "Horizon launcher for Minecraft: Java Edition")
   (description "Launcher for Horizon, a from-scratch Rust implementation of Minecraft: Java Edition.")
   (license license:expat)))
