# Firmware for the Lenovo Yoga 9i 2-in-1 Aura Edition 14

This repackages the Intel ISH firmware file shipped with the device's
Windows driver as an RPM file that installs it where the Linux kernel can
see it.

I had to package this up so I could use it in Fedora Atomic; if you have a
mutable OS, you can just copy the firmware file into `/lib/firmware/intel/ish`.

To install under Fedora Atomic/Bazzite, you need to overlay the package
and then enable initramfs rebuilds (so the firmware makes it in at boot time):

```
rpm-ostree install ./firmware-intel-ish-yoga9i-1.0.0-1.x86_64.rpm
rpm-ostree initramfs --enable
```

The firmware is named so it will be picked up by any Lenovo machine, as I
suspect it's not this exact model that needs it.
