(define-syntax repo-root
  (lambda (x)
    (let* ((src (syntax-source x))
           (f (and (pair? src)
                   (assq-ref src
                             'filename)))
           (dir (and f
                     (dirname (canonicalize-path f)))))
      (datum->syntax x
                     `(or ,dir
                          (getcwd))))))
(add-to-load-path repo-root)
(add-to-load-path (string-append repo-root "/packages"))

(use-modules (gnu)
             (srfi srfi-1)
             (gnu services pm)
             (gnu services sysctl)
             (gnu services shepherd)
             (gnu services base)
             (gnu system accounts)
             (gnu system nss)
             (edid_100hz_pkg)
             (guix download)
             (guix packages)
             (gnu packages glib)
             (gnu packages linux)
             (gnu packages shells)
             (nonguix transformations)
             (nongnu packages linux)
             (nongnu packages nvidia)
             (nongnu system linux-initrd))

(use-service-modules dbus
                     linux
                     desktop
                     networking
                     ssh
                     pm
                     cups)
(use-package-modules gnome
                     bootloaders
                     xdisorg
                     polkit
                     package-management
                     vulkan
                     python-xyz)

(define nvidia-transform
  (nonguix-transformation-nvidia #:driver nvda-620))

(define %whyme
  (operating-system
    (kernel linux)
    (firmware (list linux-firmware edid-100hz-firmware))
    (kernel-arguments (append %default-kernel-arguments
                              (list "drm.edid_firmware=eDP-1:edid/100hz.bin"
                                    "usbhid.mousepoll=1")))
    (initrd microcode-initrd)
    (host-name "MakesShadow")
    (timezone "Europe/Kyiv")
    (locale "en_US.utf8")

    (bootloader (bootloader-configuration
                  (bootloader grub-efi-bootloader)
                  (targets '("/boot"))))

    (file-systems (append (list (file-system
                                  (device "/dev/nvme0n1p7")
                                  (mount-point "/")
                                  (type "ext4"))
                                (file-system
                                  (device "/dev/nvme0n1p4")
                                  (mount-point "/boot")
                                  (type "vfat"))) %base-file-systems))

    (users (cons (user-account
                   (name "shadows")
                   (group "users")
                   (supplementary-groups '("wheel" "netdev" "input" "audio"
                                           "video"))
                   (shell #~(string-append #$zsh "/bin/zsh")))
                 %base-user-accounts))

    (packages (append (list polkit-gnome
                            vulkan-loader
                            flatpak
                            ydotool
                            nvidia-prime
                            network-manager
                            zsh
                            dbus)
                      (remove (lambda (package
                                        )
                                (member (package-name package)
                                        '("nano" "mg"
                                          "nvi"
                                          "wireless-tools"
                                          "kbd"
                                          "lzip"
                                          "info-reader"))) %base-packages)))

    (services
     (append (list (service dbus-root-service-type)
                   (service zram-device-service-type
                            (zram-device-configuration (size "12G")
                                                       (compression-algorithm 'zstd)
                                                       (priority 100)))
                   (service wpa-supplicant-service-type)
                   (service network-manager-service-type)
                   (service elogind-service-type)
                   (udev-rules-service 'uinput
                                       (file->udev-rule "99-uinput.rules"
                                                        (plain-file
                                                         "99-uinput.rules"
                                                         "KERNEL==\"uinput\", GROUP=\"input\", MODE=\"0660\", OPTIONS+=\"static_node=uinput\"
"))
                                       #:groups '("input"))
                   (service polkit-service-type))
             (modify-services %base-services
               (guix-service-type config =>
                                  (guix-configuration (inherit config)
                                                      (substitute-urls (append
                                                                        (list
                                                                         "https://substitutes.nonguix.org"
                                                                         "https://guix.bordeaux.inria.fr")
                                                                        %default-substitute-urls))
                                                      (authorized-keys (append
                                                                        (list (origin
                                                                                
                                                                                
                                                                                (method
                                                                                 url-fetch)

                                                                                
                                                                                (uri
                                                                                 "https://substitutes.nonguix.org/signing-key.pub")

                                                                                
                                                                                (file-name
                                                                                 "nonguix.pub")

                                                                                
                                                                                (sha256
                                                                                 (base32
                                                                                  "0j66nq1bxvbxf5n8q2py14sjbkn57my0mjwq7k1qm9ddghca7177")))

                                                                              
                                                                              (plain-file
                                                                               "guix-science.pub"
                                                                               "(public-key (ecc (curve Ed25519) (q #89FBA276A976A8DE2A69774771A92C8C879E0F24614AAAAE23119608707B3F06#)))"))
                                                                        %default-authorized-guix-keys)))))))))

(nvidia-transform %whyme)
