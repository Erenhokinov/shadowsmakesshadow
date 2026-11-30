(define-module (ashell_pkg)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (guix build-system trivial)
  #:use-module (guix gexp)
  #:use-module (gnu packages elf)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages pulseaudio)
  #:use-module (gnu packages xdisorg)
  #:use-module (gnu packages freedesktop)
  #:use-module (gnu packages base)
  #:use-module (gnu packages gcc)
  #:use-module (gnu packages compression)
  #:export (ashell))

(define-public ashell
  (package
    (name "ashell")
    (version "0.12.1")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/MalpenZibo/ashell/releases/download/" version
             "/ashell-x86_64-unknown-linux-gnu.tar.xz"))
       (sha256
        (base32 "1245aj3mwbahlc6bg00zxdhybb74qbzydyn6q8qliz0kvk8m2iww"))))
    (build-system trivial-build-system)
    (native-inputs (list patchelf tar xz))
    (inputs (list eudev
                  pipewire
                  pulseaudio
                  libxkbcommon
                  glibc
                  wayland))
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))
          (set-path-environment-variable "PATH"
                                         '("bin")
                                         (list #$tar
                                               #$xz
                                               #$patchelf))
          (let* ((bin (string-append #$output "/bin"))
                 (out-bin (string-append bin "/ashell"))

                 (rpath (string-append #$(file-append eudev "/lib")
                                       ":"
                                       #$(file-append pipewire "/lib")
                                       ":"
                                       #$(file-append pulseaudio "/lib")
                                       ":"
                                       #$(file-append libxkbcommon "/lib")
                                       ":"

                                       #$(file-append wayland "/lib")
                                       ":"

                                       #$gcc:lib
                                       "/lib"
                                       ":"
                                       #$(file-append glibc "/lib")))
                 (ld-so #$(file-append glibc "/lib/ld-linux-x86-64.so.2")))
            (mkdir-p bin)
            (invoke "tar" "-xJf"
                    #$source "--strip-components=1")
            (install-file "ashell" bin)
            (chmod out-bin #o755)
            (invoke "patchelf"
                    "--set-interpreter"
                    ld-so
                    "--set-rpath"
                    rpath
                    out-bin)))))
    (home-page "https://github.com/MalpenZibo/ashell")
    (synopsis "Ready to go Wayland status bar for Hyprland")
    (description
     "Prebuilt @code{ashell} binary from upstream's GitHub release,
re-linked against Guix's runtime libraries with @code{patchelf}.  This is
stock/unpatched ashell -- it does not include the rounded-corner and
layering tweaks from the Nix side's @file{ashell.patch}.")
    (license license:expat)))
