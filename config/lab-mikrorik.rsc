# 2026-12-26 14:44:05 by RouterOS 7.25.3
#
/interface list
add name=LAN_VLANS
add comment="Interface de saida para internet" name=WAN
/ip dhcp-server network
add address=10.10.10.0/24 dns-server=10.10.10.1 gateway=10.10.10.1
add address=10.10.20.0/24 dns-server=10.10.20.1 gateway=10.10.20.1
add address=10.10.30.0/24 dns-server=10.10.30.1 gateway=10.10.30.1
add address=10.10.40.0/24 dns-server=10.10.40.1 gateway=10.10.40.1
add address=10.10.50.0/24 dns-server=10.10.50.1 gateway=10.10.50.1
/ip pool
add name=pool10 ranges=10.10.10.100-10.10.10.200
add name=pool20 ranges=10.10.20.100-10.10.20.200
add name=pool30 ranges=10.10.30.100-10.10.30.200
add name=pool40 ranges=10.10.40.100-10.10.40.200
add name=pool50 ranges=10.10.50.100-10.10.50.200
/ip service
set ftp disabled=yes
set ssh available-from=10.10.40.0/24
set telnet disabled=yes
set www available-from=10.10.40.0/24 disabled=yes
set www-ssl available-from=10.10.40.0/24 certificate=webfig disabled=no
set reverse-proxy disabled=yes
set winbox available-from=10.10.40.0/24
set api disabled=yes
set api-ssl disabled=yes
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
/interface vlan
add interface=ether2 name=vlan10-comercial vlan-id=10
add interface=ether2 name=vlan20-financeiro vlan-id=20
add interface=ether2 name=vlan30-rh vlan-id=30
add interface=ether2 name=vlan40-ti vlan-id=40
add interface=ether2 name=vlan50-visitantes vlan-id=50
add interface=ether2 name=vlan60-servidor vlan-id=60
/interface list member
add interface=vlan10-comercial list=LAN_VLANS
add interface=vlan20-financeiro list=LAN_VLANS
add interface=vlan30-rh list=LAN_VLANS
add interface=vlan40-ti list=LAN_VLANS
add interface=vlan50-visitantes list=LAN_VLANS
add interface=vlan60-servidor list=LAN_VLANS
add interface=ether1 list=WAN
/ip address
add address=10.10.10.1/24 interface=vlan10-comercial network=10.10.10.0
add address=10.10.20.1/24 interface=vlan20-financeiro network=10.10.20.0
add address=10.10.30.1/24 interface=vlan30-rh network=10.10.30.0
add address=10.10.40.1/24 interface=vlan40-ti network=10.10.40.0
add address=10.10.50.1/24 interface=vlan50-visitantes network=10.10.50.0
add address=10.10.60.1/24 interface=vlan60-servidor network=10.10.60.0
/ip dhcp-client
add interface=ether1 name=client1
/ip dhcp-server
add address-pool=pool10 interface=vlan10-comercial name=dhcp10
add address-pool=pool20 interface=vlan20-financeiro name=dhcp20
add address-pool=pool30 interface=vlan30-rh name=dhcp30
add address-pool=pool40 interface=vlan40-ti name=dhcp40
add address-pool=pool50 interface=vlan50-visitantes name=dhcp50
/ip dns
set allow-remote-requests=yes servers=1.1.1.1,8.8.8.8
/ip firewall filter
add action=accept chain=input comment=Established_Related_Input \
    connection-state=established,related
add action=drop chain=input comment=Drop_Invalid_Input connection-state=\
    invalid
add action=accept chain=input comment=DHCP dst-port=67 in-interface-list=\
    LAN_VLANS protocol=udp
add action=accept chain=input comment=DNS_TCP dst-port=53 in-interface-list=\
    LAN_VLANS protocol=tcp
add action=accept chain=input comment=DNS_UDP dst-port=53 in-interface-list=\
    LAN_VLANS protocol=udp
add action=accept chain=input comment=Access_Winbox dst-port=8291 \
    in-interface=vlan40-ti protocol=tcp src-address=10.10.40.0/24
add action=accept chain=input comment=Access_SSH dst-port=22 in-interface=\
    vlan40-ti protocol=tcp src-address=10.10.40.0/24
add action=accept chain=input comment=ICMP in-interface-list=LAN_VLANS \
    protocol=icmp
add action=accept chain=input comment=Access_HTTPS dst-port=443 in-interface=\
    vlan40-ti protocol=tcp src-address=10.10.40.0/24
add action=drop chain=input comment=Drop_All_Input
add action=accept chain=forward comment=Established_Related connection-state=\
    established,related
add action=drop chain=forward comment=Drop_Invalid_Forward connection-state=\
    invalid
add action=accept chain=forward comment=Access_Web_TCP dst-port=443 \
    in-interface-list=LAN_VLANS out-interface-list=WAN protocol=tcp
add action=accept chain=forward comment=Access_Web_UDP dst-port=443 \
    in-interface-list=LAN_VLANS out-interface-list=WAN protocol=udp
add action=accept chain=forward comment=Access_TI_Vlans in-interface=\
    vlan40-ti out-interface-list=LAN_VLANS src-address=10.10.40.0/24
add action=drop chain=forward comment=Deny_Access_Vlan50_For_All_Vlans \
    in-interface=vlan50-visitantes out-interface-list=LAN_VLANS src-address=\
    10.10.50.0/24
add action=accept chain=forward comment=Allow_ICMP_To_Internet \
    in-interface-list=LAN_VLANS out-interface-list=WAN protocol=icmp
add action=drop chain=forward comment=Drop_All_Forward
/ip firewall nat
add action=masquerade chain=srcnat out-interface-list=WAN
/system identity
set name=MK-LAB
