.PHONY: all

all:
	rm *.rpm
	fpm -s dir -t rpm -n firmware-intel-ish-yoga9i -a amd64 -v 1.0.0 ish_lnlm.bin.xz=/lib/firmware/intel/ish/ish_lnlm_53c4ffad_81ef44b8.bin.xz ish_lnlm.bin.xz=/lib/firmware/intel/ish/ish_lnlm_53c4ffad.bin.xz

install:
	sudo install -m0644 99-sof-sdw-idle-suspend.conf /etc/wireplumber/wireplumber.conf.d/99-sof-sdw-idle-suspend.conf
