#!/bin/bash
# /usr/sbin/sysctl wrapper for nordvpnd
/usr/sbin/sysctl.real "$@"
rc=$?
[ "$rc" -eq 0 ] && exit 0

# IPv6 is disabled on the host; keep ignoring those failures outright
case "$*" in
  *net.ipv6.*) exit 0 ;;
esac

# Write failed: if the kernel already has the requested value, it's a no-op
for arg in "$@"; do
  case "$arg" in
    *.*=*)
      key="${arg%%=*}"
      want="${arg#*=}"; want="${want// /}"
      syspath="/proc/sys/${key//./\/}"
      [ -r "${syspath}" ] || continue
      have="$(tr -d ' \t\n' < "${syspath}")"
      [ "${have}" = "${want}" ] && exit 0
      # rp_filter: 0 (off) is at least as permissive as 2 (loose)
      case "${key}" in
        *.rp_filter) [ "${want}" = "2" ] && [ "${have}" = "0" ] && exit 0 ;;
      esac
      ;;
  esac
done
exit "$rc"