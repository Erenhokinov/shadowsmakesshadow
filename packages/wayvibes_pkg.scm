(define-module (wayvibes_pkg)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (guix build-system gnu)
  #:use-module (guix build-system trivial)
  #:use-module (guix gexp)
  #:use-module (gnu packages xorg)
  #:use-module (gnu packages video)
  #:use-module (gnu packages cpp)
  #:use-module (gnu packages base)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages elf)
  #:use-module (gnu packages pulseaudio)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages audio)
  #:export (wayvibes wayvibes-soundpack-akko-lavender-purples))

(define-public wayvibes
  (package
    (name "wayvibes")
    (version "ff2042e")
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://github.com/sahaj-b/wayvibes/archive/"
                           "ff2042eef16c94bda6b14d6f87dc9287ab75bcf3.tar.gz"))
       (file-name (string-append "wayvibes-" version ".tar.gz"))
       (sha256
        (base32 "0d6b259md9xgdmfzh1zfwqj18w85nbssc94bi1ciz7l1r2i289ms"))))
    (build-system gnu-build-system)
    (inputs (list libevdev nlohmann-json))
    (native-inputs (list patchelf pulseaudio alsa-lib jack-1))
    (arguments
     (list
      #:tests? #f
      #:phases
      #~(modify-phases %standard-phases
          (delete 'configure)
          (replace 'install
            (lambda _
              (let* ((bindir (string-append #$output "/bin"))
                     (bin (string-append bindir "/wayvibes")))
                (install-file "wayvibes" bindir)

                (for-each (lambda (dir)
                            (system* #$(file-append patchelf "/bin/patchelf")
                                     "--add-rpath" dir bin))
                          (list #$(file-append pulseaudio "/lib")
                                #$(file-append alsa-lib "/lib")
                                #$(file-append jack-1 "/lib")))))))))
    (home-page "https://github.com/sahaj-b/wayvibes")
    (synopsis "Mechanical keyboard sounds for Wayland")
    (description
     "wayvibes plays mechanical-keyboard click sounds as you
type, reading raw key events via @code{libevdev} -- a Wayland-friendly
alternative to Mechvibes/rustyvibes that doesn't depend on X11.  Needs
read access to @file{/dev/input/event*} (normally via membership in the
@code{input} group).")
    (license license:gpl3+)))

(define-public wayvibes-soundpack-akko-lavender-purples
  (package
    (name "wayvibes-soundpack-akko-lavender-purples")
    (version (package-version wayvibes))
    (source
     (package-source wayvibes))
    (build-system trivial-build-system)
    (native-inputs (list ffmpeg tar sed gzip))
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))

          (setenv "PATH"
                  (string-append #$(file-append gzip "/bin") ":"
                                 (getenv "PATH")))
          (invoke #$(file-append tar "/bin/tar") "xf"
                  #$source)
          (let* ((srcdir (string-append
                          "wayvibes-ff2042eef16c94bda6b14d6f87dc9287ab75bcf3"
                          "/soundpacks/akko_lavender_purples"))
                 (outdir (string-append #$output "/share/wayvibes/soundpacks/"
                                        "akko_lavender_purples")))
            (mkdir-p outdir)
            (let loop
              ((dir (opendir srcdir))
               (files '()))
              (let ((entry (readdir dir)))
                (if (eof-object? entry)
                    (begin
                      (closedir dir)
                      (for-each (lambda (f)
                                  (let ((src (string-append srcdir "/" f)))
                                    (cond
                                      ((member f
                                               '("." ".."))
                                       #t)
                                      ((string-suffix? ".mp3" f)
                                       (invoke #$(file-append ffmpeg
                                                              "/bin/ffmpeg")
                                               "-hide_banner"
                                               "-loglevel"
                                               "error"
                                               "-y"
                                               "-i"
                                               src
                                               (string-append outdir "/"
                                                              (string-drop-right
                                                               f 4) ".wav")))
                                      (else (copy-file src
                                                       (string-append outdir
                                                                      "/" f))))))
                                (sort files string<?)))
                    (loop dir
                          (cons entry files)))))

            (system* #$(file-append sed "/bin/sed") "-i" "s/\\.mp3/.wav/g"
                     (string-append outdir "/config.json"))))))
    (home-page "https://github.com/sahaj-b/wayvibes")
    (synopsis "Akko Lavender Purples soundpack for wayvibes, as .wav")
    (description
     "The @code{akko_lavender_purples} soundpack bundled with
wayvibes, transcoded from .mp3 to .wav and with config.json updated to
match, mirroring the Nix side's conversion derivation.")
    (license license:gpl3+)))
