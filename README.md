Spoiler: 
the code is shipping with absolute no guaranty!
Use it with your own risk.

*** Nokia 3.2 codename deadpool port*** 
Enables Nura OS booting from the  qualcomm msm89x7 chip family running.
The kernel is booting with lk2nd check out also https://github.com/msm8916-mainline/lk2nd.
Flashing writes in userdata. 
It is running alpine, but with systemd. Yes, hearing that is pain.. I am sorry. 



Currently, the build is unstable, there are serious bugs existent.

what works:
boot chain, Phosh, GPU acceleration, Battery percentage, usb devices, usb networking, audio, camera and installing flatpaks from the App store are not working.

What works: Display, Touchscreen, Wifi, SD card, installing packages from a terminal.

Unlocking the bootloader:
1.  enable developer options
2.  enable adb debugging and unlocking the bootloader in developer options
3.  boot into the phones boot menu with restart + Volume down
4.  choose fastboot
5.  from a Computer connect the phone and run "fastboot unlock bootloader-go"


I am not aware of any licensing violation. The code is addressing the closed source firmware on the phone directly and does not copying any parts of it.
In case you are a representing a company which disagrees on that, you can consult me directly and we find a solution.
