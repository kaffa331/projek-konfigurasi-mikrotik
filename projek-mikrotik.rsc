# 2026-12-21 12:42:04 by RouterOS 7.22
# software id = ANI3-L0YG
#
# model = RB941-2nD
# serial number = HCB07KT2W71
/interface wireless
set [ find default-name=wlan1 ] ssid=MikroTik
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip pool
add name=pool-lan ranges=192.168.10.10-192.168.10.100
/ip address
add address=192.168.10.1/24 interface=ether2 network=192.168.10.0
/ip dhcp-client
add interface=ether1 name=client1
/ip dhcp-server
add address-pool=pool-lan interface=ether2 name=dhcp-lan
/ip dns
set allow-remote-requests=yes
/ip firewall filter
add action=drop chain=forward comment=JADWAL_BLOKIR out-interface=ether1 \
    src-address=192.168.10.0/24
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
#error exporting "/ip/route" (timeout)
#interrupted
