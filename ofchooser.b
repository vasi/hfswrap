<CHRP-BOOT>
<COMPATIBLE>
MacRISC MacRISC3 MacRISC4
</COMPATIBLE>
<DESCRIPTION>
Yellow Dog Linux First Stage Bootstrap
</DESCRIPTION>
<BOOT-SCRIPT>
  : .printf fb8-write drop ;
: boot9 &quot; Booting Internal Mac OS 9...&quot; .printf 100 ms  load-base release-load-area &quot; hd:9,\\:tbxi&quot; $boot ;
: boote &quot; Booting Embedded Arch...&quot; .printf 100 ms  load-base release-load-area &quot; hd:9,arch\grub&quot; $boot ;
: bootf &quot; Booting FW Mac OS 9...&quot; .printf 100 ms  load-base release-load-area &quot; /pci@f4000000/firewire@e/@1d20399007241/@4008/@0:10,\\:tbxi&quot; $boot ;
: bootx &quot; Booting Mac OS X...&quot; .printf 100 ms  load-base release-load-area &quot; fwd:25,\\:tbxi&quot; $boot ;
: booty &quot; Booting Yellowdog...&quot; .printf 100 ms  load-base release-load-area &quot; fwd:12,yaboot&quot; $boot ;
: bootd &quot; Booting Debian sid...&quot; .printf 100 ms  load-base release-load-area &quot; fwd:18,grub&quot; $boot ;
: boota &quot; Booting ArchPower...&quot; .printf 100 ms  load-base release-load-area &quot; fwd:20,grub&quot; $boot ;
: bootl &quot; Booting Lubuntu...&quot; .printf 100 ms  load-base release-load-area &quot; fwd:22,yaboot&quot; $boot ;
: bootu &quot; Booting Front USB port...&quot; .printf 100 ms probe-usb load-base release-load-area &quot; usb0/disk:2,\\:tbxi&quot; $boot ;
: booto &quot; Booting Open Firmware...&quot; .printf 100 ms  quit ;
: bootdefault boote ;

&quot; screen&quot; output
dev screen
&quot; &quot;(0000000000aa00aa0000aaaaaa0000aa00aaaa5500aaaaaa)&quot; drop 0 7 set-colors
&quot; &quot;(5555555555ff55ff5555ffffff5555ff55ffffff55ffffff)&quot; drop 8 15 set-colors
device-end
f to foreground-color
0 to background-color
&quot; &quot;(0C)&quot; .printf

&quot; Welcome to ofchooser&quot;(0d 0a)&quot; .printf
&quot;  &quot;(0d 0a)&quot; .printf
&quot; Press 9 for Internal Mac OS 9&quot;(0d 0a)&quot; .printf
&quot;       e for Embedded Arch&quot;(0d 0a)&quot; .printf
&quot;       f for FW Mac OS 9&quot;(0d 0a)&quot; .printf
&quot;       x for Mac OS X&quot;(0d 0a)&quot; .printf
&quot;       y for Yellowdog&quot;(0d 0a)&quot; .printf
&quot;       d for Debian sid&quot;(0d 0a)&quot; .printf
&quot;       a for ArchPower&quot;(0d 0a)&quot; .printf
&quot;       l for Lubuntu&quot;(0d 0a)&quot; .printf
&quot;       u for Front USB port&quot;(0d 0a)&quot; .printf
&quot;       o for Open Firmware&quot;(0d 0a)&quot; .printf
&quot;  &quot;(0d 0a)&quot; .printf
&quot; Booting Embedded Arch after 5 seconds&quot;(0d 0a)&quot; .printf
&quot;  &quot;(0d 0a)&quot; .printf
&quot; Choose an option: &quot; .printf

variable timeout
get-msecs d# 5 3E8 * + timeout !
begin
  key? if
    key case
ascii 9 of &quot; 9&quot;(0d 0a)&quot; .printf boot9 endof
ascii e of &quot; e&quot;(0d 0a)&quot; .printf boote endof
ascii f of &quot; f&quot;(0d 0a)&quot; .printf bootf endof
ascii x of &quot; x&quot;(0d 0a)&quot; .printf bootx endof
ascii y of &quot; y&quot;(0d 0a)&quot; .printf booty endof
ascii d of &quot; d&quot;(0d 0a)&quot; .printf bootd endof
ascii a of &quot; a&quot;(0d 0a)&quot; .printf boota endof
ascii l of &quot; l&quot;(0d 0a)&quot; .printf bootl endof
ascii u of &quot; u&quot;(0d 0a)&quot; .printf bootu endof
ascii o of &quot; o&quot;(0d 0a)&quot; .printf booto endof
    timeout @ -1 &lt;&gt; if
      -1 timeout !
      &quot; &quot;(0d)Timeout aborted, choose an option: &quot; .printf
    then
    endcase
  then
  timeout @ get-msecs u&lt;
until
drop
&quot;  &quot;(0d 0a)&quot; .printf
 &quot; hd&quot; open-dev 0&lt;&gt; if boote then
 &quot; hd&quot; open-dev 0&lt;&gt; if boot9 then
 &quot; /pci@f4000000/firewire@e/@1d20399007241/@4008/@0&quot; open-dev 0&lt;&gt; if bootf then
 &quot; fwd&quot; open-dev 0&lt;&gt; if bootx then
 &quot; fwd&quot; open-dev 0&lt;&gt; if booty then
 &quot; fwd&quot; open-dev 0&lt;&gt; if bootd then
 &quot; fwd&quot; open-dev 0&lt;&gt; if boota then
 &quot; fwd&quot; open-dev 0&lt;&gt; if bootl then
probe-usb &quot; usb0/disk&quot; open-dev 0&lt;&gt; if bootu then
booto

</BOOT-SCRIPT>
<OS-BADGE-ICONS>
1010
000000000000F8FEACF6000000000000
0000000000F5FFFFFEFEF50000000000
00000000002BFAFEFAFCF70000000000
0000000000F65D5857812B0000000000
0000000000F5350B2F88560000000000
0000000000F6335708F8FE0000000000
00000000005600F600F5FD8100000000
00000000F9F8000000F5FAFFF8000000
000000008100F5F50000F6FEFE000000
000000F8F700F500F50000FCFFF70000
00000088F70000F50000F5FCFF2B0000
0000002F582A00F5000008ADE02C0000
00090B0A35A62B0000002D3B350A0000
000A0A0B0B3BF60000505E0B0A0B0A00
002E350B0B2F87FAFCF45F0B2E090000
00000007335FF82BF72B575907000000
000000000000ACFFFF81000000000000
000000000081FFFFFFFF810000000000
0000000000FBFFFFFFFFAC0000000000
000000000081DFDFDFFFFB0000000000
000000000081DD5F83FFFD0000000000
000000000081DDDF5EACFF0000000000
0000000000FDF981F981FFFF00000000
00000000FFACF9F9F981FFFFAC000000
00000000FFF98181F9F981FFFF000000
000000ACACF981F981F9F9FFFFAC0000
000000FFACF9F981F9F981FFFFFB0000
00000083DFFBF981F9F95EFFFFFC0000
005F5F5FDDFFFBF9F9F983DDDD5F0000
005F5F5F5FDD81F9F9E7DF5F5F5F5F00
0083DD5F5F83FFFFFFFFDF5F835F0000
000000FBDDDFACFBACFBDFDFFB000000
000000000000FFFFFFFF000000000000
0000000000FFFFFFFFFFFF0000000000
0000000000FFFFFFFFFFFF0000000000
0000000000FFFFFFFFFFFF0000000000
0000000000FFFFFFFFFFFF0000000000
0000000000FFFFFFFFFFFF0000000000
0000000000FFFFFFFFFFFFFF00000000
00000000FFFFFFFFFFFFFFFFFF000000
00000000FFFFFFFFFFFFFFFFFF000000
000000FFFFFFFFFFFFFFFFFFFFFF0000
000000FFFFFFFFFFFFFFFFFFFFFF0000
000000FFFFFFFFFFFFFFFFFFFFFF0000
00FFFFFFFFFFFFFFFFFFFFFFFFFF0000
00FFFFFFFFFFFFFFFFFFFFFFFFFFFF00
00FFFFFFFFFFFFFFFFFFFFFFFFFF0000
000000FFFFFFFFFFFFFFFFFFFF000000
</OS-BADGE-ICONS>
</CHRP-BOOT>
