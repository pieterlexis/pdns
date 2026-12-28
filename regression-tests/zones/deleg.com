deleg.com. 3600 IN SOA  ns1.deleg.com. mail.deleg.com. (
				2026072201 ; serial
				14400      ; refresh (2 hours 30 minutes)
				3600       ; retry (7 minutes 30 seconds)
				604800     ; expire (1 week)
				3600       ; minimum (7 minutes 30 seconds)
			)
deleg.com.                 3600 IN NS   ns1.deleg.com.
deleg.com.                 3600 IN NS   ns2.deleg.com.
ns1.deleg.com.             3600 IN A    192.0.2.10
ns2.deleg.com.             3600 IN A    192.0.2.11

deleg-only.insecure.deleg.com.           3600 IN DELEG server-ipv4=192.0.2.1,192.0.2.2 server-ipv6=2001:db8:53::1,2001:db8:53::2 server-name=ns1.deleg-server-name.deleg.com,ns2.deleg-server-name.deleg.com

ns-only.insecure.deleg.com.         3600 IN NS ns1.ns-only.insecure.deleg.com.
ns-only.insecure.deleg.com.         3600 IN NS ns2.ns-only.insecure.deleg.com.
ns1.ns-only.insecure.deleg.com.     3600 IN A  192.0.2.10
ns2.ns-only.insecure.deleg.com.     3600 IN A  192.0.2.11

both.insecure.deleg.com.         3600 IN NS    ns1.both.insecure.deleg.com.
both.insecure.deleg.com.         3600 IN NS    ns2.both.insecure.deleg.com.
both.insecure.deleg.com.         3600 IN DELEG server-name=ns1.both.deleg.com,ns2.both.deleg.com
ns1.both.insecure.deleg.com.     3600 IN A  192.0.2.10
ns2.both.insecure.deleg.com.     3600 IN A  192.0.2.11

deleg-only.secure.deleg.com.           3600 IN DELEG server-ipv4=192.0.2.1,192.0.2.2 server-ipv6=2001:db8:53::1,2001:db8:53::2 server-name=ns1.deleg-server-name.deleg.com,ns2.deleg-server-name.deleg.com
deleg-only.secure.deleg.com.           3600 IN DS 44030 8 2 D4C3D5552B8679FAEEBC317E5F048B614B2E5F607DC57F1553182D49AB2179F7 ;; Fake DS, we only care that it exists

ns-only.secure.deleg.com.         3600 IN NS ns1.ns-only.secure.deleg.com.
ns-only.secure.deleg.com.         3600 IN NS ns2.ns-only.secure.deleg.com.
ns-only.secure.deleg.com.         3600 IN DS 44030 8 2 D4C3D5552B8679FAEEBC317E5F048B614B2E5F607DC57F1553182D49AB2179F7 ;; Fake DS, we only care that it exists
ns1.ns-only.secure.deleg.com.     3600 IN A  192.0.2.10
ns2.ns-only.secure.deleg.com.     3600 IN A  192.0.2.11

both.secure.deleg.com.         3600 IN NS    ns1.both.secure.deleg.com.
both.secure.deleg.com.         3600 IN NS    ns2.both.secure.deleg.com.
both.secure.deleg.com.         3600 IN DELEG server-name=ns1.both.deleg.com,ns2.both.deleg.com
both.secure.deleg.com.         3600 IN DS 44030 8 2 D4C3D5552B8679FAEEBC317E5F048B614B2E5F607DC57F1553182D49AB2179F7 ;; Fake DS, we only care that it exists
ns1.both.secure.deleg.com.     3600 IN A  192.0.2.10
ns2.both.secure.deleg.com.     3600 IN A  192.0.2.11

auto.deleg.com.          3600 IN NS ns1.example.com.
auto.deleg.com.          3600 IN NS ns2.example.com.
auto.deleg.com.          3600 IN DELEG server-name=auto
auto-broken.deleg.com.          3600 IN DELEG server-name=auto ; Will ServFail, NS servers are in-bailiwick
auto-broken.deleg.com.          3600 IN NS ns1.auto-broken.deleg.com.
auto-broken.deleg.com.          3600 IN NS ns2.auto-broken.deleg.com.

auto-address.deleg.com.          3600 IN NS ns1.auto-address.deleg.com.
auto-address.deleg.com.          3600 IN NS ns2.auto-address.deleg.com.
auto-address.deleg.com.          3600 IN DELEG server-ipv4=auto
ns1.auto-address.deleg.com.      3600 IN A  192.0.2.10
ns2.auto-address.deleg.com.      3600 IN A  192.0.2.11

auto-address-no-v4.deleg.com.          3600 IN NS ns1.auto-address-no-v4.deleg.com.
auto-address-no-v4.deleg.com.          3600 IN DELEG server-ipv4=auto ; No v4 address, will servfail
ns1.auto-address-no-v4.deleg.com.      3600 IN AAAA  2001:db8::53

auto-address-with-aaaa.deleg.com.          3600 IN NS ns1.auto-address-with-aaaa.deleg.com.
auto-address-with-aaaa.deleg.com.          3600 IN NS ns2.auto-address-with-aaaa.deleg.com.
auto-address-with-aaaa.deleg.com.          3600 IN DELEG server-ipv4=auto server-ipv6=auto
ns1.auto-address-with-aaaa.deleg.com.      3600 IN A  192.0.2.10
ns2.auto-address-with-aaaa.deleg.com.      3600 IN A  192.0.2.11
ns1.auto-address-with-aaaa.deleg.com.      3600 IN AAAA 2001:db8::53:1
ns2.auto-address-with-aaaa.deleg.com.      3600 IN AAAA 2001:db8::53:100:53

ns-preserving.deleg.com.         3600 IN NS ns1.ns-preserving.deleg.com.
ns-preserving.deleg.com.         3600 IN NS ns2.ns-preserving.deleg.com.
ns-preserving.deleg.com.         3600 IN TYPE61695 \# 1 42
ns1.ns-preserving.deleg.com.     3600 IN A  192.0.2.1
ns2.ns-preserving.deleg.com.     3600 IN A  192.0.2.2

on-demand.deleg.com.         3600 IN NS ns1.on-demand.deleg.com.
on-demand.deleg.com.         3600 IN NS ns2.on-demand.deleg.com.
on-demand.deleg.com.         3600 IN TYPE61951 \# 1 48
ns1.on-demand.deleg.com.     3600 IN A  192.0.2.1
ns2.on-demand.deleg.com.     3600 IN A  192.0.2.2
