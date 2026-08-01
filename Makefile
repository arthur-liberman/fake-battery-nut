obj-m += fake_battery_nut.o

KERN_VER=$(shell uname -r)

all:
	$(MAKE) -C /lib/modules/$(KERN_VER)/build M=$(CURDIR) modules

clean:
	rm -f *.cmd *.ko *.o *.mod *.mod.c *.mod.o Module.symvers modules.order .*.cmd .*.o.d
	rm -rf .tmp_versions

install:
	install -D -m 644 fake_battery_nut.ko /lib/modules/$(KERN_VER)/extra/fake_battery_nut.ko
	depmod -a

uninstall:
	rm -f /lib/modules/$(KERN_VER)/extra/fake_battery_nut.ko
	depmod -a
