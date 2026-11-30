(define-module (osu-lazer)
  #:use-module (gnu packages base)
  #:use-module (gnu packages gcc)
  #:use-module (gnu packages icu4c)
  #:use-module (gnu packages tls)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (gnu packages freedesktop)
  #:use-module (gnu packages xdisorg)
  #:use-module (gnu packages elf)
  #:use-module (guix build-system trivial)
  #:use-module (gnu packages gl)
  #:use-module (gnu packages vulkan)
  #:use-module (gnu packages xorg)
  #:use-module (guix gexp)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages pulseaudio))

(define-public osu-lazer
  (package
    (name "osu-lazer")
    (version "2026.1117.0-lazer")
    (source
     (origin
       (method url-fetch)
       (uri (string-append
             "https://github.com/ppy/osu/releases/download/2026.1117.0-lazer/osu.AppImage"))
       (file-name (string-append name "-" version ".AppImage"))
       (sha256
        (base32 "0b8xxahc4igjx1mx6vqrjdnixb8kimfay02mg0b6y0qwb1dwpfsf"))))
    (build-system trivial-build-system)
    (inputs (list glibc
                  icu4c
                  openssl
                  wayland
                  libxkbcommon
                  mesa
                  vulkan-loader
                  libdecor
                  libx11
                  libxext
                  libxrandr
                  libdrm
                  libxrender
                  libxfixes
                  libxi
                  libxcursor
                  libxtst
                  gcc
                  libxcb
                  libxxf86vm
                  alsa-lib
                  pulseaudio))
    (native-inputs (list patchelf findutils coreutils))
    (arguments
     (list
      #:modules '((guix build utils))
      #:builder
      #~(begin
          (use-modules (guix build utils))

          (define appdir
            (string-append #$output "/lib/osu"))
          (define ldso
            (string-append #$glibc "/lib/ld-linux-x86-64.so.2"))
          (define rpath
            (string-append "$ORIGIN:"
                           #$glibc
                           "/lib:"
                           #$gcc:lib
                           "/lib:"
                           #$icu4c
                           "/lib:"
                           #$openssl
                           "/lib:"
                           #$wayland
                           "/lib:"
                           #$libxkbcommon
                           "/lib:"
                           #$mesa
                           "/lib:"
                           #$vulkan-loader
                           "/lib:"
                           #$libdrm
                           "/lib:"
                           #$libdecor
                           "/lib:"
                           #$libx11
                           "/lib:"
                           #$libxext
                           "/lib:"
                           #$libxrandr
                           "/lib:"
                           #$libxrender
                           "/lib:"
                           #$libxfixes
                           "/lib:"
                           #$libxi
                           "/lib:"
                           #$libxcursor
                           "/lib:"
                           #$libxtst
                           "/lib:"
                           #$libxcb
                           "/lib:"
                           #$libxxf86vm
                           "/lib:"
                           #$alsa-lib
                           "/lib:"
                           #$pulseaudio
                           "/lib"))
          (define patchelf-bin
            #$(file-append patchelf "/bin/patchelf"))

          (define (elf-file? path)
            (false-if-exception (call-with-input-file path
                                  (lambda (port)
                                    (and (eqv? (char->integer (read-char port))
                                               127)
                                         (eqv? (char->integer (read-char port))
                                               69)
                                         (eqv? (char->integer (read-char port))
                                               76)
                                         (eqv? (char->integer (read-char port))
                                               70))))))

          (define (list-files dir)
            (let ((d (opendir dir)))
              (let loop
                ((acc '()))
                (let ((entry (readdir d)))
                  (if (eof-object? entry)
                      (begin
                        (closedir d) acc)
                      (let ((path (string-append dir "/" entry)))
                        (if (member entry
                                    '("." ".."))
                            (loop acc)
                            (let ((type (stat:type (stat path))))
                              (cond
                                ((eq? type
                                      'directory)
                                 (loop (append (list-files path) acc)))
                                ((eq? type
                                      'regular)
                                 (loop (cons path acc)))
                                (else (loop acc)))))))))))

          (copy-file #$source "osu.AppImage")
          (chmod "osu.AppImage" #o755)
          (mkdir-p "work")
          (with-directory-excursion "work"
            (invoke "../osu.AppImage" "--appimage-extract"))
          (mkdir-p (string-append #$output "/lib"))
          (copy-recursively "work/squashfs-root" appdir)

          (for-each (lambda (f)
                      (when (elf-file? f)
                        (if (string-suffix? "/osu!" f)
                            (invoke patchelf-bin
                                    "--set-interpreter"
                                    ldso
                                    "--set-rpath"
                                    rpath
                                    f)
                            (invoke patchelf-bin "--set-rpath" rpath f))))
                    (list-files (string-append appdir "/usr/bin")))

          (mkdir-p (string-append #$output "/bin"))
          (symlink "../lib/osu/usr/bin/osu!"
                   (string-append #$output "/bin/osu"))

          (mkdir-p (string-append #$output "/share/applications"))
          (call-with-output-file (string-append #$output
                                  "/share/applications/osu.desktop")
            (lambda (port)
              (format port
               "[Desktop Entry]~%Type=Application~%Name=osu!~%Comment=A free-to-win rhythm game~%Exec=osu %u~%Icon=osu~%Terminal=false~%Categories=Game;~%StartupWMClass=osu!~%SingleMainWindow=true~%")))

          (mkdir-p (string-append #$output "/share/icons/hicolor/256x256/apps"))
          (copy-file (string-append appdir "/osu.png")
                     (string-append #$output
                      "/share/icons/hicolor/256x256/apps/osu.png")))))
    (home-page "https://github.com/ppy/osu")
    (synopsis "Osu")
    (description "Osu-lazer")
    (license license:expat))

  )
