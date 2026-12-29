Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.218])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3072.1798534095599989983
 for <cip-dev@lists.cip-project.org>;
 Tue, 29 Dec 2026 00:48:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0002 header.b=eQ1LE/t3;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0003 header.b=onxLe5UQ;
 spf=none, err=permanent DNS error (domain: fpond.eu, ip: 81.169.146.218, mailfrom: uli@fpond.eu)
ARC-Seal: i=1; a=rsa-sha256; t=1798534059; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=poiTtCQ7BtpIotATGyKSEIT7e1sGgoSTuQWd0GaaNopiXHamg+iUvTNvGhP3Vm7mEg
    m8LOedcwDRhqu/WFmzsgn64Ly3r23hDfHsuLwQyMFNtAQ4nffwhDF5iwi8mE41Jwepxj
    GFg3V3jxSBcrkLgkPTEHadj1uL9J7p/VOApev7OMl1/eoNxGEIfBYDMW0/uCz5AZuCVn
    C7EbVKCz8AA+x6prUiwoSAqQRbhh3AZZYshD8JeH2Ye5K2GkX48U0Cv8Jlnpz9PStp6T
    RoKcYz0ZEUbz7TfuXeC/CtioKa6lVePQ3F5wcdXwCxGQsYhEa1NF4nliwNGzaK+rTdcz
    M22A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798534059;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=EUW9H9T5+WLgkVwu7EXihSWimKIA8TmB1yjNvdCf/cc=;
    b=JFwZGEqf50lWe2ULT7cUxLK08iig3g2kru+4WDGQpXNhK1fTOnv6SBh1JjBa51sa9G
    wSv7ge+uy2ZqYBkKILJV6/ZxdaywHTBQXOzFROuKUsLgUXQZoiMUcE9Q37hVURY1dhiN
    93WwH3kkCj2PHDE258MjcmIhNKPu86kq/tKXp9MQlA1WSsFXOdNzZ91EMDBrqLavA2+F
    +1YzPLxDDbdeh42QciAXr5gdRsvU3BWGDveOKM+vm5w0Fxefi1vsSytUdIM5OarXEejN
    tCummY8a5dTjrwzWUbCnPEyzWZ0ohNnocthJ4VpsdK8/TENcaDWlEzMFtbLVCcE1f/oL
    wm3w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798534059;
    s=strato-dkim-0002; d=fpond.eu;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=EUW9H9T5+WLgkVwu7EXihSWimKIA8TmB1yjNvdCf/cc=;
    b=eQ1LE/t3exFpSMBhDZFYJBcjBrwqNhvYP8tKglMV8flDA4drm0N1mODG2LClm7EdNj
    iNKK7UMnkwTGuSMgD85vD0NnKREutzMHmSVqlxCPpSN0CPlRXHrdc5fdWmTx3QtWxImv
    KcH+XFnS0Wb2QmLI2uCuv0NQl6Pgr2ZvhjaQ2Yro7eIwLSEI2F85VDMpVbrWK1oZgJAN
    CugkKYaO31DgUKtSvmFJTUlcjCL/G4+ZT5SK0HFdKftNs8EhtzwdQe6/FauWoVOC8PEF
    +ePkCDO5a8FzzdvRtqAM/PbrQfbr1v24/9MF7QS+S0JJwwTApV6BF8wCCgAHEY5V4lSq
    jJfQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798534059;
    s=strato-dkim-0003; d=fpond.eu;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=EUW9H9T5+WLgkVwu7EXihSWimKIA8TmB1yjNvdCf/cc=;
    b=onxLe5UQ+wq1Ir9l8hovohjsdHIqqxt0k89mp8vUxPsJId9uCkwvgnw2Rjh+4ZqjI0
    94IDSDfx4gUaQoB9kMBA==
X-RZG-AUTH: ":OWANVUa4dPFUgKR/3dpvnYP0Np73amq+g13rqGzvtHhj3fsqaR1GvtioIw=="
Received: from open-xchange-core-mw-gw-30.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.9 AUTH)
    with ESMTPSA id z9b9fd2BT8ldDvE
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 29 Dec 2026 09:47:39 +0100 (CET)
Date: Tue, 29 Dec 2026 09:47:39 +0100 (CET)
From: Ulrich Hecht <uli@fpond.eu>
To: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"pavel@nabladev.com" <pavel@nabladev.com>,
	"jan.kiszka@siemens.com" <jan.kiszka@siemens.com>,
	"masami.ichikawa@cybertrust.co.jp" <masami.ichikawa@cybertrust.co.jp>,
	"chris.paterson2@renesas.com" <chris.paterson2@renesas.com>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Message-ID: <902443955.413085.1798534059328@webmail.strato.de>
Subject: [ANNOUNCE] Release v4.19.325-cip138
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 33130
X-Originating-Client: open-xchange-appsuite
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 29 Dec 2026 08:48:24 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25497

Hi,

the CIP kernel team has released Linux kernel v4.19.325-cip138. The linux-4.19.y-cip tree's base version has been updated to v4.19-st22. The trees are up-to-date with kernel 5.10.275.

You can get this release via the git tree or as a tarball from https://mirrors.edge.kernel.org/pub/linux/kernel/projects/cip/4.19/

  v4.19.325-cip138:
    repository:
      https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git
    branch:
      linux-4.19.y-cip
    commit hash:
      7795bc673e5d802f4eb57a38ec07fdd9f2833fa1
    Fixed CVEs:
      CVE-2022-3108: Kernel: kmemdup's return value not checked
      CVE-2022-49622: netfilter: nf_tables: avoid skb access on nf_stolen
      CVE-2023-53111: loop: Fix use-after-free issues
      CVE-2024-21963: iommu/amd: Force device table to maximum size
      CVE-2025-68321: page_pool: always add GFP_NOWARN for ATOMIC allocations
      CVE-2026-23340: net: sched: avoid qdisc_reset_all_tx_gt() vs dequeue race for lockless qdiscs
      CVE-2026-46165: openvswitch: vport: fix self-deadlock on release of tunnel ports
      CVE-2026-98943: [REJECTED]: HID: steam: Clean up locking
      CVE-2026-23231: netfilter: nf_tables: fix use-after-free in nf_tables_addchain()
      CVE-2026-23272: netfilter: nf_tables: unconditionally bump set->nelems before insertion
      CVE-2026-23392: netfilter: nf_tables: release flowtable after rcu grace period on error
      CVE-2026-31675: net/sched: sch_netem: fix out-of-bounds access in packet corruption
      CVE-2026-31678: openvswitch: defer tunnel netdev_put to RCU release
      CVE-2026-53036: bpf, arm64: Fix off-by-one in check_imm signed range check
      CVE-2026-53375: drm/amdgpu/vce: Prevent partial address patches
      CVE-2026-63962: usb: typec: tcpm: bound altmode_desc[] per iteration in svdm_consume_modes()
      CVE-2026-64015: security/keys: fix missed RCU read section on lookup
      CVE-2026-64190: net: team: fix NULL pointer dereference in team_xmit during mode change
      CVE-2026-64444: staging: rtl8723bs: fix OOB read in OnAssocRsp() IE loop
      CVE-2026-74339: ALSA: seq: Clear variable event pointer on read
      CVE-2026-74341: wifi: wcn36xx: fix heap overflow from oversized firmware HAL response
      CVE-2026-74405: OPP: Fix race between OPP addition and lookup
      CVE-2026-74406: vxlan: Fix potential null-ptr-deref in vxlan_gro_prepare_receive().
      CVE-2026-74739: net/sched: cls_u32: skip hash tables in u32_bind_class()
      CVE-2026-80572: Input: byd - synchronize timer deletion before freeing private data
      CVE-2026-80724: ptp: vmclock: prevent read-only mappings from becoming writable
      CVE-2026-80852: tls: device: fix out-of-bounds write in tls_append_frag()
      CVE-2026-80861: usb: xhci: bail out of setup if the controller is inaccessible
      CVE-2026-80947: wifi: rtl8xxxu: fix use-after-free from rx_urb_wq on stop
      CVE-2026-80967: ALSA: pcxhr: initialize mutexes before requesting threaded IRQ
      CVE-2026-89441: mmc: via-sdmmc: cancel card-detect work on remove
      CVE-2026-89465: power: supply: rt9455: quiesce delayed work before teardown
      CVE-2026-89492: ocfs2: validate directory-index entry counts when reading metadata
      CVE-2026-89539: SUNRPC: reject duplicate CREDS_VALUE options
      CVE-2026-89544: SUNRPC: fix gssx_dec_option_array error path bugs
      CVE-2026-89553: nouveau/gem: reserve the bo in the info ioctl around the vma lookup
      CVE-2026-89633: smb: client: fix OOB read/write from unvalidated DataOffset in coalesce_t2()
      CVE-2026-89640: cifs: fix loff_t underflow in cifs_remap_file_range() when len == 0
      CVE-2026-89650: ceph: bound num_export_targets array for mds info v2/v3
      CVE-2026-89652: ceph: bound copied dentry name length in NFS export get_name
      CVE-2026-89672: nfsd: gate nfs2 setacl by argp->mask
      CVE-2026-89707: nfsd: release path refs on follow_down() error
      CVE-2026-89719: zram: fix out-of-bounds access in read_block_state()
      CVE-2026-89761: apparmor: fix out-of-bounds write when null terminating a label vec
      CVE-2026-89848: scsi: qla2xxx: Quiesce response IRQ before freeing request queue
      CVE-2026-89859: scsi: qla2xxx: Zero dport diagnostics buffer to avoid info leak
      CVE-2026-89877: media: saa7164: fix cleanup on resource allocation failure
      CVE-2026-89912: KVM: arm64: vgic-its: Don't dereference a NULL collection on ITT save
      CVE-2026-89921: KVM: s390: Zero initialize data structures for inject_pfault_token
      CVE-2026-89926: KVM: s390: Fix length check __import_wp_info()
      CVE-2026-89980: ALSA: harmony: initialize locks before requesting IRQ
      CVE-2026-89987: mm/huge_memory: transfer the pmd dirty bit to the folio on zap
      CVE-2026-90002: ftrace: Take trace_array reference before accessing its ftrace_ops
      CVE-2026-90016: staging: rtl8723bs: fix OOB read in rtw_restruct_wmm_ie()
      CVE-2026-90023: usb: gadget: f_mass_storage: fix null pointer dereference in fsg_common_set_num_buffers()
      CVE-2026-90093: Bluetooth: L2CAP: access chan->conn safely in get/setsockopt
      CVE-2026-93179: drm/amd/powerplay: fix VoltageObjectInfo zero-stride loop and OOB read
      CVE-2026-93231: lockd: fix swapped arguments in nlmsvc_match_ip()
      CVE-2026-93239: arm64: mm: Fix the lockless page-table walk in show_pte()
      CVE-2026-97536: scsi: qla2xxx: Fix use-after-free of qpair work on queue teardown
      CVE-2026-97537: scsi: qla2xxx: Fix queue teardown NULL dma_free and bitmap locking
      CVE-2026-97557: smb: client: avoid leaking refcount in cifs_queue_oplock_break()
      CVE-2026-97564: smb: client: reject userspace cifs.idmap descriptions
      CVE-2026-97582: hwmon: (gpio-fan) Fix use-after-free in alarm work
      CVE-2026-97925: tick/broadcast: Plug clockevents replacement race
      CVE-2026-97935: tracing: Set the trace clock before registering the histogram trigger
      CVE-2026-97939: ipmr: account multicast table and route memory
      CVE-2026-98169: smb: client: fix potential OOB read in smb3_enum_snapshots()
      CVE-2026-98170: smb: client: fix OOB struct field reads in move_smb2_ea_to_cifs()
      CVE-2026-98171: smb: client: fix next_buffer UAF and NextCommand bounds in compound PDUs
      CVE-2026-98172: smb: client: fix smbd_connection leak on cifs_get_tcp_session() error
      CVE-2026-98193: wifi: libipw: reject TKIP frames without a full MIC
      CVE-2026-98316: ALSA: bcd2000: Fix race between rawmidi and disconnect
      CVE-2026-98375: xen/netfront: drop RX packets with a short Ethernet header
      CVE-2026-98377: vlan: require the MAC header to be present in __vlan_insert_inner_tag()
      CVE-2026-98386: scsi: qla2xxx: Use memset_io() to clear QLAFX00 request ring slot
      CVE-2026-98451: smb: client: use finish_no_open() for non-regular inodes
      CVE-2026-98454: smb: client: fix create context out-of-bounds reads
      CVE-2026-98456: Bluetooth: mgmt: fix race in read_unconf_index_list()
      CVE-2026-98486: net: ena: fix MMIO read buffer leak on probe failure
      CVE-2026-98490: net: openvswitch: conntrack: fix helper UAF due to extensions realloc
      CVE-2026-98493: net: ipconfig: bound DHCP option construction
      CVE-2026-98507: mm/rmap: fix missing barrier between anon_vma init and vma->anon_vma publish
      CVE-2026-98568: vxlan: use one headroom snapshot for neighbour replies
      CVE-2026-98657: iio: proximity: pulsedlight: fix iio_device left registered on PM setup failure
      CVE-2026-98662: iio: light: gp2ap020a00f: drain irq_work after free_irq
      CVE-2026-98663: iio: imu: adis16480: fix unprotected debugfs reads
      CVE-2026-98666: iio: gyro: adis16136: fix unprotected debugfs reads
      CVE-2026-98671: iio: adc: sun4i-gpadc-iio: clean up on thermal zone registration failure
      CVE-2026-98679: iio: accel: kxcjk-1013: reject duplicate event disable
      CVE-2026-98687: thunderbolt: Reject oversized XDomain properties responses
      CVE-2026-98694: thunderbolt: Fix KASAN reported use-after-free when request is canceled
      CVE-2026-98695: USB: serial: fix ioctl hangup race
      CVE-2026-98697: USB: serial: fix dynamic id driver deregistration race
      CVE-2026-98698: wifi: mac80211: handle empty FILS association request payload
      CVE-2026-98701: wifi: mac80211: release mesh path quota on failed additions
      CVE-2026-98705: wifi: mac80211: account proxy paths against the mesh path limit
      CVE-2026-98706: wifi: mac80211: drain PS delivery work during station teardown
      CVE-2026-98707: wifi: mac80211: shut down RX BA session timer on teardown
      CVE-2026-98708: wifi: mac80211: keep paired old chanctx alive
      CVE-2026-98709: wifi: mac80211: count only matching reservations in reserved switch
      CVE-2026-98710: wifi: iwlegacy: 3945: free EEPROM data on remove
      CVE-2026-98722: mtd: block2mtd: Fix divide error when erase_size is zero
      CVE-2026-98732: Bluetooth: btintel: fix buffer over-read in btintel_hw_error()
      CVE-2026-98735: Bluetooth: hci_core: Serialize ACL scheduling with channel deletion
      CVE-2026-98739: Bluetooth: RFCOMM: Fix initial port reference race
      CVE-2026-98741: ALSA: ua101: reject mismatched capture/playback packet sizes
      CVE-2026-98742: ALSA: seq: Serialize compat port-info ioctls
      CVE-2026-98749: tty: serial: max3100: shut down timer before freeing port
      CVE-2026-98750: tty: fix saved termios reset race
      CVE-2026-98751: tty: abort break signalling on hangup
      CVE-2026-98752: tty: port: fix tty_port_tty_vhangup() race
      CVE-2026-98753: tty: tty_port: restore TTY_IO_ERROR on activation failure
      CVE-2026-98755: tty: vcc: zero-initialize control packet in vcc_send_ctl()
      CVE-2026-98763: usb: core: clear both ep_in and ep_out for non-ep0 control endpoints
      CVE-2026-98764: usb: gadget: f_fs: Fix NULL pointer dereference in FUNCTIONFS_ENDPOINT_DESC
      CVE-2026-98765: USB: gadget: dummy-hcd: Fix wait for outstanding request completions
      CVE-2026-98769: usb: gadget: f_uac1_legacy: validate bRequest index in generic_{set,get}_cmd
      CVE-2026-98771: usb: storage: sierra_ms: reject short SWoC info transfers
      CVE-2026-98772: USB: serial: fix port tear down use-after-free
      CVE-2026-98784: drm/amdgpu/gfx6: fix firmware leak on teardown
      CVE-2026-98794: ipvs: filter some flags received in the backup server
      CVE-2026-98819: Bluetooth: btintel: validate DDC record lengths
      CVE-2026-98836: ALSA: line6: reject oversized playback packets
      CVE-2026-98837: ALSA: caiaq: unregister the input device when probe fails
      CVE-2026-98838: vt: skip screen update for DEC alignment test on backgroup consoles
      CVE-2026-98840: vc_screen: reload vc pointer before if (ret) in vcs_write() to avoid UAF
      CVE-2026-98846: sctp: check RCV_SHUTDOWN after the sendmsg connect wait
      CVE-2026-98850: net/packet: prevent TX_RING byte count overflow
      CVE-2026-98851: netfilter: nft_flow_offload: drop flowtable reference on init error path
      CVE-2026-98853: net: gso: limit recursive IP-in-IP segmentation
      CVE-2026-98855: of/overlay: put property on deadprops only after changeset add succeeds
      CVE-2026-98856: kprobes: Skip disarmed probes when checking optkprobe overlap
      CVE-2026-98857: ipvs: bound LBLCR and LBLC cache growth
      CVE-2026-98862: audit: fix exe mark UAF in kill_rules()
      CVE-2026-98933: usb: hub: use shorter 120ms post resume hold for SS root hubs
      CVE-2026-98944: HID: steam: Refactor registration
      CVE-2026-98945: HID: steam: Rearrange teardown sequence
      CVE-2026-98955: flow_dissector: avoid u16 truncation of skb->len when computing thoff
      CVE-2026-98969: net/sched: em_text: reject unterminated algo before autoload
      CVE-2026-98981: namespace: unhash a dentry before detaching the mounts on it
      CVE-2026-98984: dcache: don't put a mountpoint on a dentry that's being removed
      CVE-2026-98985: namespace: check the mounts before reading their parents in pivot_root()
      CVE-2026-98990: namespace: check a submount for references right before unmounting it
      CVE-2026-98993: namespace: don't inherit MNT_UMOUNT in clone_mnt()
      CVE-2026-99007: drm/fb-helper: defer setup when fbdev_probe() fails, not just on -EAGAIN
      CVE-2026-99008: Bluetooth: RFCOMM: Fix NULL tty_dev dereference in rfcomm_dev_shutdown
      CVE-2026-99009: Bluetooth: RFCOMM: connect the session socket without rfcomm_mutex
      CVE-2026-99010: Bluetooth: RFCOMM: free the skb when the DLC has no owner
      CVE-2026-99015: Bluetooth: hci_sock: Serialize dead-device detachment
      CVE-2026-99025: openvswitch: fix soft lockup in the netlink flow dump
      CVE-2026-99027: net: team: stop reusing skb after queue override
      CVE-2026-99036: dm: fix reading free memory in do_resume
      CVE-2026-99037: dm-crypt: reject the lmk IV mode with AEAD ciphers
      CVE-2026-99040: KEYS: Fix add_key() race with keyring restriction
      CVE-2026-99045: ibmveth: h_free logical LAN on open-fail after register
      CVE-2026-99053: tipc: hold a reference to nodes found by link name
      CVE-2026-99054: tipc: destroy topsrv workqueues before closing connections
      CVE-2026-99056: strparser: make sure __strp_recv isn't running before tearing down the parser
      CVE-2026-99057: xen/netfront: don't leak the skb when xennet_fill_frags() fails
      CVE-2026-99058: workqueue: Fix NULL current_pwq deref in chained work check
      CVE-2026-99063: dm ioctl: don't let data_start run past the buffer
      CVE-2026-99082: KVM: x86: Use active memslots for the per-vCPU MMIO cache
      CVE-2026-99088: net: openvswitch: validate transport header presence in set_ipv6_addr
      CVE-2026-99100: wifi: p54: validate firmware record lengths
      CVE-2026-99118: drm/i915/dmc: Harden DMC firmware payload parsing
      CVE-2026-99121: ipv4: avoid divide by zero in fib_rebalance
      CVE-2026-99124: s390/pci: Fix leak of uninitialized kernel data in SCLP report
      CVE-2026-99128: sctp: validate chunk length in the inqueue parser
      CVE-2026-99133: net/iucv: fix the recvmsg window update
      CVE-2026-99136: dm-crypt: fix a tiny race condition in crypt_dec_pending
      CVE-2026-99138: tcp: fix use-after-free in do_tcp_getsockopt(TCP_CC_INFO)
      CVE-2026-99152: scsi: libiscsi: Validate the task named by a management response
      CVE-2026-99153: scsi: libiscsi: Validate the ITT reflected in a Reject PDU
      CVE-2026-99154: scsi: libiscsi: Reject a negative task index from parse_pdu_itt
      CVE-2026-99156: scsi: st: Fix use-after-free race between st_remove() and st_open()
      CVE-2026-99161: i2c: viai2c-wmt: Fix clock leak in wmt_i2c_probe()
      CVE-2026-99165: sctp: revalidate output stream after association connect wait
      CVE-2026-99167: net/sched: fix use-after-free in __tcf_action_put()
      CVE-2026-99175: fsnotify: prevent mark additions during connector teardown
      CVE-2026-99203: pipe: preserve existing fasync readers on writer setup failure
      CVE-2026-99204: ocfs2/dlm: Protect the recovery list during debugfs reads
      CVE-2026-99206: scsi: target: iscsi: Fix race in discovery auth updates
      CVE-2026-99213: vsock: treat TCP_CLOSING as once-established
      CVE-2026-99218: coredump: hold RCU while releasing parked threads
      CVE-2026-99220: asymmetric_keys: reject trust keys without IDs
      CVE-2026-99222: keys: Protect the read method check against type removal
      CVE-2026-99224: keys: Protect the type name while describing a key
      CVE-2026-99226: keys: Avoid the owner account dereference in named keyring lookup
      CVE-2026-99233: tracing/histograms: Verify event_call identity when updating synth_event refcount
      CVE-2026-99235: tracing: Save the event file instead of the compatible histogram
      CVE-2026-99236: tracing: Reject incomplete event filter expressions
      CVE-2026-99239: Bluetooth: L2CAP: refuse __l2cap_chan_add if chan already has conn
      CVE-2026-99256: dm cache: fix issue with background work locking
      CVE-2026-99272: smb: client: validate the data area in SMB2_read()
      CVE-2026-99281: tun: Require CAP_NET_ADMIN to attach to an ownerless device
      CVE-2026-99282: net/sched: sch_teql: fix use-after-free on lower qdisc drop
      CVE-2026-99283: netfilter: conntrack: tcp: use UNACK timeout for non-closing RST packets
      CVE-2026-99286: xen-netback: Fix XenBus connection failure cleanup
      CVE-2026-99287: xen-netback: Zero out sring pointers on unmap
      CVE-2026-99288: inet: reject unhashed sockets during established lookups
      CVE-2026-99296: libceph: bound mon_command ack decode to front len
      CVE-2026-99297: media: em28xx: fix double free in em28xx_alloc_urbs
      CVE-2026-99298: net: ipv4: add zero check for snd_cwnd_clamp
      CVE-2026-99299: media: em28xx: reject audio endpoint with zero packet size
      CVE-2026-99300: media: go7007: only set audio_enabled if go7007_snd_init() succeeded
      CVE-2026-99302: nvmet-rdma: reject short connection requests
      CVE-2026-99304: ceph: fix integer overflow in the snap trace bounds check
      CVE-2026-99305: fbdev: udlfb: don't rebuild the mode list while the framebuffer is in use
      CVE-2026-99308: usb: xhci: Fix bounce buffer overflow
      CVE-2026-99310: nfsd: hold cl_lock in client_has_openowners()
      CVE-2026-99314: ALSA: us122l: Add missing NULL check in usb_stream_hwdep_mmap()
      CVE-2026-99316: ALSA: usx2y: Initialize idle URBs before submitting streams
      CVE-2026-99317: ALSA: hwdep: Serialize DSP load requests
      CVE-2026-99318: ALSA: bcd2000: Fix use-after-free of MIDI URBs on file close
      CVE-2026-99320: ipv6: raw: fix use-after-free in rawv6_send_hdrinc()
      CVE-2026-99327: HID: roccat: kovaplus: reject short button reports
      CVE-2026-99331: HID: cp2112: validate response report lengths
      CVE-2026-99332: HID: core: Fix out-of-bounds left shift by 32 in s32ton()
      CVE-2026-99343: KVM: x86/mmu: Bug the VM if KVM attempts to walk more levels than the MMU has
      CVE-2026-99344: KVM: nSVM: Ignore EFER.LMA if EFER.LME=0 when preparing L2 state
      CVE-2026-99347: ALSA: x86: hdmi: fix chmap array missing terminator entry
      CVE-2026-99348: afs: Fix afs to abort the rxrpc call on send error
      CVE-2026-99351: sunrpc: treat empty auth.unix.gid replies as negative entries
      CVE-2026-99353: SUNRPC: Reject a socket that already has an svc_sock attached
      CVE-2026-99354: sunrpc: pin gss module across auth_domain RCU free
      CVE-2026-99355: SUNRPC: fix oversized GSS proxy token copy
      CVE-2026-99357: SUNRPC: Copy the deferred RPC Call from the head buffer
      CVE-2026-99358: nfsd: zero NFSv4 COMPOUND tag padding
      CVE-2026-99362: nfsd: preflight SEQUENCE replies before accepting a slot
      CVE-2026-99365: nfsd: Fix id-to-name cache entry leak in idtoname_parse()
      CVE-2026-99366: nfsd: don't modify a session slot when replaying its cached reply
      CVE-2026-99367: NFSD: Don't complete a cld upcall the daemon has not read
      CVE-2026-99375: NFSv4/flexfiles: fail I/O to the data server once a lock is lost
      CVE-2026-99377: NFSv4/pnfs: bound the CB_NOTIFY_DEVICEID array count before allocating
      CVE-2026-99379: smb: client: validate SMB1 EA list bounds before parsing
      CVE-2026-99385: smb: client: fix buffer overflow in SMB2_tcon()
      CVE-2026-99404: xfs: check fork type against dabtree block magic number
      CVE-2026-99416: ovl: read the nlink xattr of every indexed non-dir
      CVE-2026-99417: ovl: fix a torn path in ovl_get_redirect()
      CVE-2026-99418: ovl: do not copy up an xattr value that was never read
      CVE-2026-99419: ovl: do not copy up a dentry that was removed
      CVE-2026-99423: ovl: take a snapshot of the name for copy up
      CVE-2026-99424: ovl: set OVL_WHITEOUTS before publishing the upper dir
      CVE-2026-99425: ovl: hold a reference on the parent in readdir
      CVE-2026-99426: smb: client: hold server info until cifsd exits
      CVE-2026-99427: smb: client: fix OOB last_entry pointer from unbounded LastNameOffset
      CVE-2026-99428: ocfs2: snapshot dentry names in file and setattr traces
      CVE-2026-99429: ocfs2: pin refcount trees before dropping the lookup lock
      CVE-2026-99430: ocfs2: fix chunk number of the first chunk in a local quota file
      CVE-2026-99431: ocfs2: cancel quota sync work before freeing quota info
      CVE-2026-99432: ocfs2/dlm: hold the lookup reference across convert AST enqueue
      CVE-2026-99433: ocfs2/dlm: hold a lock reference across grant AST enqueue
      CVE-2026-99434: ocfs2/heartbeat: unlink live slots when their node is missing
      CVE-2026-99438: media: rc: mce_kbd: Fix inconsistent locking of keylock
      CVE-2026-99446: phy: core: Fix race-condition between _of_phy_get() and try_module_get()
      CVE-2026-99448: ufs: use u64 for directory size in ufs_last_byte
      CVE-2026-99449: usb: gadget: fix refcount underflow in gadgetfs_bind() error path
      CVE-2026-99453: xen-blkfront: unbind irq before tearing down ring and shadow requests
      CVE-2026-99454: staging: rtl8723bs: fix protected RX frame validation in decrypt path
      CVE-2026-99455: serial: core: shut down initialized port on removal
      CVE-2026-99456: scsi: dc395x: sync the waiting_timer before freeing the host
      CVE-2026-99474: HID: hiddev: keep state alive through disconnect unlock
      CVE-2026-99475: genirq: Defer kfree(irqaction) until irq_thread_dtor() finishes
      CVE-2026-99479: fbdev: atmel_lcdfb: Prevent FIFO work after removal
      CVE-2026-99484: ALSA: emux: Fix UAF of soundfont zones at note-on
      CVE-2026-99488: klist: avoid accesses after waking klist_remove()
      CVE-2026-99489: HID: wacom: Redesign shared sibling data lifecycle
      CVE-2026-99496: s390/vmcp: Initialize full session info to zero
      CVE-2026-99497: s390/probes: Fix wrong opcode for cgrb fixup
      CVE-2026-99503: ata: sata_fsl: Fix use-after-free of host_priv on probe() failure
      CVE-2026-99505: apparmor: fix a use-after-free in aa_lookupn_ns()
      CVE-2026-99507: mm/hugetlb: fix use-after-free in hugetlb_mfill_atomic_pte()
      CVE-2026-99509: media: imon: fix use-after-free in display_close via dev_dbg
      CVE-2026-99510: media: hackrf: fix use-after-free in hackrf_alloc_urbs() error path
      CVE-2026-99511: media: cx23885: Fix use-after-free in cx23885_finidev due to race condition
      CVE-2026-99513: lockd: Fix use-after-free in nlmsvc_retry_blocked
      CVE-2026-99516: nvmet-fc: fix use-after-free in nvmet_fc_ls_create_connection()
      CVE-2026-99521: rapidio: mport_cdev: fix use-after-free in mport_mm_close()
      CVE-2026-99526: smb: client: fix use-after-free infoleak via the readdir resume name
      CVE-2026-99528: SUNRPC: fix netns use-after-free in write_gssp()
      CVE-2026-99529: wifi: b43: fix use-after-free in b43_bcma_remove()
      CVE-2026-99544: Drivers: hv: vmbus: Bounds check the shared ring buffer indices
      CVE-2026-99548: smb: client: fix early procfs exposure race
      CVE-2026-99549: smb: client: do not pass a NULL buf to is_oplock_break()
      CVE-2026-99550: ocfs2: pin owning modules for open debugfs files
      CVE-2026-99551: ocfs2: drain quorum work before removing the cluster
      CVE-2026-99554: net: usb: pegasus: do not advance rx_skb->data on dropped frames
      CVE-2026-99557: ceph: fail readdir when the MDS reply carries no dirfrag
      CVE-2026-99566: assoc_array: keep gc's cleanup out of the live tree on allocation failure
      CVE-2026-99567: assoc_array: don't chain a new shortcut onto an existing one
      CVE-2026-99569: f2fs: release a removed xattr node in roll-forward recovery
      CVE-2026-99574: f2fs: bound the SIT/NAT bitmaps by the checkpoint pack
      CVE-2026-99582: sctp: re-point retained control chunks on association migration
      CVE-2026-99583: sctp: hold shkey across socket migration
      CVE-2026-99588: batman-adv: tt: only update flags for TT events
      CVE-2026-99589: batman-adv: tt: clear ROAM flag when re-adding a pending local client
      CVE-2026-99590: ceph: clamp the inline data length in ceph_fill_inline_data()
      CVE-2026-99591: iommu/amd: Force device table to maximum size
      CVE-2026-99598: MIPS: sgi-ip32: Leave MACE PCI control alone in config accesses
      CVE-2026-99599: udf: don't use eloc after the end of the unallocated space table
      CVE-2026-99600: udf: fix preallocation discarding before an empty allocation extent
      CVE-2026-99602: udf: don't let the extent type hide an exhausted free-space table extent
      CVE-2026-99609: ALSA: usx2y: Require a buffer of two URBs
      CVE-2026-99610: ALSA: caiaq: free the EP4 URB when input setup fails
      CVE-2026-99611: ALSA: line6: Reject capture buffers smaller than two packets
      CVE-2026-99613: ALSA: cs46xx: Handle SCB creation failures before dereferencing
      CVE-2026-99616: ovl: look up the index by the decoded origin
      CVE-2026-99617: arm64: mm: validate /dev/mem mmap ranges without overflow
      CVE-2026-99618: nvmet: don't return memory contents beyond valid data when reading ANA log page
      CVE-2026-99620: drm/amdgpu: don't walk the CS chunks when allocating them failed
      CVE-2026-99646: mm/vma: don't leak the charge for stack growth
      CVE-2026-99650: mm/ksm: fix use of a freed anon_vma at swap-in
      CVE-2026-99651: mm/ksm: reset the unstable trees of all nodes
      CVE-2026-99654: mm: fix unmap_mapping_range() beyond 4 GiB on 32-bit
      CVE-2026-99655: mm/memory: reject remote COW faults on PFN mappings
      CVE-2026-99656: mm/madvise: fix data loss from MADV_FREE on a KSM page
      CVE-2026-99659: mm/mmu_gather: fix flushing ranges with 4 GiB or larger
      CVE-2026-99669: mm/huge_memory: fix truncate racing with PMD zapping
      CVE-2026-99670: can: dev: can_fill_info(): don't wake up controller if interface is down
      CVE-2026-99672: can: protect the receive lists with a per-device lock
      CVE-2026-99675: nvmet: reject keep-alive timeouts that would overflow
      CVE-2026-99677: xfs: clamp the pNFS layout range to the maximum file size
      CVE-2026-99678: xfs: cap the block count of xfs_iomap_write_direct() at one extent
      CVE-2026-99680: xfs: mark the inode preallocated for pNFS write layouts past EOF
      CVE-2026-99682: virtio_blk: use synchronous quiesce in virtblk_freeze_priv()
      CVE-2026-99684: hwrng: virtio - prevent use-after-free after a failed restore
      CVE-2026-99688: net/sched: sch_qfq: prevent aggregate self-replacement
      CVE-2026-99689: xfs: fix temporary cursor leak in btree shift corruption paths
      CVE-2026-99690: ocfs2: cache the mount context for dentry lock callbacks
      CVE-2026-99691: ocfs2/cluster: unlink socket containers before releasing resources
      CVE-2026-99692: ocfs2: stop recovery before shutting down local allocators
      CVE-2026-99693: ocfs2/dlm: serialize migration MLE cleanup on failure
      CVE-2026-99694: ocfs2: do not index before the entry array when dividing an empty bucket
      CVE-2026-99695: ocfs2: find the xattr entry again after converting a block to a bucket
      CVE-2026-99696: ocfs2: find the xattr entry again after defragmenting a bucket
      CVE-2026-99711: KVM: nVMX: Process each host MSR entry at most once when unwinding failed VM-Entry
      CVE-2026-99713: KVM: x86/mmu: Conditionally resched when retrying gPTE walk on A/D update failure
      CVE-2026-99719: hwmon: (lm87) Fix drvdata type confusion in vrm_show() and vrm_store()
      CVE-2026-99722: vringh: bound top-level re-entry into indirect tables
      CVE-2026-99732: mm/filemap: read mapping->a_ops->free_folio under i_lock
      CVE-2026-99734: mm/shmem: make shmem_file() check the file's inode
      CVE-2026-99742: mm/mempolicy: charge shared policy nodes
      CVE-2026-99744: net: atl1c: drop oversized RX frames instead of panicking
      CVE-2026-99758: sctp: account for chunk padding in sctp_init_cause()
      CVE-2026-99759: batman-adv: tt: don't drop local events queued during TVLV update
      CVE-2026-99760: batman-adv: tt: ignore ROAM flag of received ADD changes
      CVE-2026-99761: batman-adv: stop originator purge worker before freeing TT
      CVE-2026-99763: 9p: don't decrement a server-owned zero nlink
      CVE-2026-99765: scsi: target: Fix demo-mode dynamic ACL dev-entry UAF vs LUN teardown
      CVE-2026-99770: drm/vc4: Publish the output fence outside of job_lock
      CVE-2026-99771: wifi: mac80211: reload TDLS header pointer after skb_linearize()
      CVE-2026-99784: 9p/xen: fix refcount leak in p9_xen_response() on wrong tag
      CVE-2026-99785: 9p/trans_virtio: reject mount tags longer than NAME_MAX at probe
      CVE-2026-99788: ACPI: CPPC: Validate FFH register fields before hardware access
      CVE-2026-99793: Bluetooth: L2CAP: Only accept connection responses to outstanding requests
      CVE-2026-99794: Bluetooth: L2CAP: Reject signalling responses in invalid states
      CVE-2026-99806: Bluetooth: L2CAP: Reject mode changes on connected channels
      CVE-2026-99807: Bluetooth: L2CAP: Reject invalid TxWindow in configuration requests
      CVE-2026-99808: Bluetooth: L2CAP: Use default TxWindow for zero socket option
      CVE-2026-99820: ocfs2: fix array out of bound access in __ocfs2_find_path()
      CVE-2026-99822: sctp: hold transport reference across connect wait
      CVE-2026-99829: aio: fix NULL deref when a fault races ring truncation
      CVE-2026-99832: apparmor: remove fs entries created by a failed policy load
      CVE-2026-99833: apparmor: fix query_data() output overlapping the lookup key
      CVE-2026-99834: tcp: fix reordering addition overflow in MTU probing
      CVE-2026-99835: net/packet: check TX_RING fragments before memory accounting
      CVE-2026-99838: apparmor: fix refcount leak in aa_get_newest_profile()
      CVE-2026-99857: nvmet-fc: only send read data for successful commands
      CVE-2026-99858: nvmet-rdma: fix out-of-bounds write in nvmet_rdma_map_sgl_inline()
      CVE-2026-99859: ppp: fix stale pointer access after pskb_may_pull in ppp_ccp_peek
      CVE-2026-99864: net: hisilicon: hisi_femac: Stop the receiver before releasing the RX ring
      CVE-2026-99865: macvlan: fix passthru promiscuity accounting while down
      CVE-2026-99869: drm/amdgpu: reject CS chunks too large for kvmalloc()
      CVE-2026-99879: ixgbe: reserve TX timestamp after skb preparation
      CVE-2026-99882: ALSA: usb-audio: Bound packet copies by the PCM buffer size
      CVE-2026-99883: loop: check for read-write open mode on LOOP_SET_STATUS in lo_compat_ioctl()
      CVE-2026-99884: ipmr, ip6mr: validate packets injected into the register vif on xmit
      CVE-2026-99885: ipmr: fully initialize the synthetic IP header in ipmr_get_route()
      CVE-2026-99889: ceph: validate encoded xattr name lengths
      CVE-2026-99890: ceph: validate MDS reply fragtree split array length
      CVE-2026-99891: ceph: bound name skips in ceph_mdsmap_decode() by the message end
      CVE-2026-99893: ceph: clamp MDS reply result code to the errno range
      CVE-2026-99894: libceph: initialize CRUSH choose argument weights
      CVE-2026-99895: libceph: fix out-of-bounds reads from repeated CRUSH bucket entries
      CVE-2026-99896: ceph: fix 32-bit overflow in readdir reply count check
      CVE-2026-99900: libceph: reject mismatched CRUSH weight-set sizes
      CVE-2026-99901: libceph: Fix multiple unsafe decodes in ceph_oloc_decode()
      CVE-2026-99902: libceph: Fix unsafe decode in ceph_redirect_decode()
      CVE-2026-99915: mm/page_vma_mapped: continue past nonmatching huge PMDs
      CVE-2026-99920: mm/mlock: use a long for the page count in mlock_fixup()
      CVE-2026-99924: mm: disallow ioremap'ing ordinary RAM in generic_access_phys()
      CVE-2026-99929: mm/hugetlb: unmap the page where the other VMA maps it
      CVE-2026-99931: ocfs2/cluster: remove zero-address nodes from IP tree on teardown
      CVE-2026-99935: scsi: libiscsi_tcp: Prevent R2T range check overflow
      CVE-2026-99942: posix-cpu-timers: Fix pid refcount leak in do_cpu_nanosleep() signal path
      CVE-2026-99946: tpm: tpm_nsc: stop using the cleanup callback as dev.release
      CVE-2026-99955: tipc: fix broadcast sender hang on last acker departure
      CVE-2026-99958: pppoe: delete session hash entries by pointer match
      CVE-2026-99963: ocfs2/cluster: initialize heartbeat regions before publishing them
      CVE-2026-99964: ocfs2: use the stored hash when checking xattr bucket collision
      CVE-2026-99965: ocfs2: reserve value tree metadata when moving an xattr into the inode
      CVE-2026-99966: ocfs2: reserve metadata for a new xattr block and its value tree
      CVE-2026-99976: ipv6: do not restart DAD for a dead ifaddr
      CVE-2026-99977: ipv6: initialize temporary ifaddr before publication
      CVE-2026-99988: ALSA: line6: Handle period elapsed calls outside the locks
      CVE-2026-100015: l2tp: snapshot sequencing state when building transmit headers
      CVE-2026-100018: netdevsim: reject cls_bpf programs bound to another device
      CVE-2026-100024: bnxt_en: don't leave an XDP program installed when the open fails
      CVE-2026-100033: alpha: invalidate the local context in flush_tlb_mm()
      CVE-2026-100034: alpha: fix the local TLB invalidate in the UP flush_tlb_page()
      CVE-2026-100035: alpha: fix the local TLB invalidate in flush_tlb_page()
      CVE-2026-100036: alpha: invalidate the local context in flush_tlb_page()
      CVE-2026-100037: alpha: only use a targeted tbi() when the target mm is really current
      CVE-2026-100042: ALSA: seq: oss: Skip events until fully initialized
      CVE-2026-100047: fuse: don't launder folios of a bad inode
      CVE-2026-100048: net: bgmac: enable interrupts only after NAPI is ready
      CVE-2026-100051: rds: fix out-of-bounds conn_path walks via handshake exthdrs
      CVE-2026-100052: net: skbuff: don't BUG() on a bad csum_start in skb_copy_and_csum_dev()
      CVE-2026-100061: spi: bcm-qspi: reject oversized dummy bytes in mspi exec_mem_op
      CVE-2026-100063: mfd: tps65217: Use devres for IRQ domain and wake teardown
      CVE-2026-100069: ARM: 9491/1: alignment: restore uaccess state on emulation fault
      CVE-2026-100080: xen-netback: Fix UAF when reading statistics data
      CVE-2026-100081: xen-netback: defer xenvif_mcast_addr_list_free()
      CVE-2026-100090: lib: decompress_bunzip2: fix integer overflow in run-length decoding
      CVE-2026-138822: fbdev: smscufx: check for fb_deferred_io_init() error
      CVE-2026-138823: fbdev: udlfb: check for fb_deferred_io_init() error
      CVE-2026-138825: fbdev: core: Initialize modelist in framebuffer_alloc()
      CVE-2026-138831: mm/shmem: report RCU-tasks quiescent states while undoing a range
      CVE-2026-138835: arm64/efi: Clear PTE_WRITE when applying EFI_MEMORY_RO
      CVE-2026-138837: dm-snapshot: fix crash if dm_io_client_create fails
      CVE-2026-138838: USB: serial: sierra: fix urb leak on write completion
      CVE-2026-138848: slimbus: messaging: fix leaked PM vote on tid allocation failure
      CVE-2026-138851: USB: cdc-acm: fix urb leak on disconnect
      CVE-2026-138853: drm/ttm: return an error when kmapping a BO without pages
      CVE-2026-138854: iommu/dma: Catch scatterlist length overflows
      CVE-2026-138861: xen/gntdev: prevent private mappings from becoming writable
      CVE-2026-138871: nilfs2: validate directory position after llseek in readdir
      CVE-2026-138877: ALSA: hda/hdmi: clamp sad_count in ELD proc write handler
      CVE-2026-138879: crypto: algif_skcipher - rewind rounded output bytes
      CVE-2026-138880: PCI/sysfs: Pass the device name length in UTF-16 code units
      CVE-2026-138881: aoe: pull in the headers each received packet type reads
      CVE-2026-138892: USB: gadgetfs: do not WARN about excessively large memory allocations
      CVE-2026-138893: fault-inject: fix dentry leak
      CVE-2026-138894: resource: fix lost wakeup when waiting for a muxed region
      CVE-2026-138911: media: mediatek: vpu: free IRQ before destroying watchdog workqueue
      CVE-2026-138923: media: uvcvideo: Fix NULL deref on events for uninitialized controls
      CVE-2026-138934: drm/msm/hdmi_bridge: Correct poweroff/audio cleanup order in post_disable
      CVE-2026-138936: nilfs2: ignore non-fatal signals during synchronous log write wait
      CVE-2026-138967: ALSA: mpu401: shut down timer before freeing MPU
      CVE-2026-138969: MIPS: mm: do not write a huge TLB entry when the probe misses
      CVE-2026-138973: dcache: report a Tasks-RCU quiescent state in dentry_kill()
      CVE-2026-138975: mtd: maps: l440gx: Fix double put of the ISA bridge in init_l440gx()
      CVE-2026-138983: nilfs2: fix deadlock between nilfs_evict_inode() and find_inode()
      CVE-2026-138984: mfd: da903x: Cancel IRQ work during teardown
      CVE-2026-138987: media: go7007: unregister the I2C adapter on USB probe failure
      CVE-2026-138991: md: validate bblog_size when loading v1.x badblocks metadata
      CVE-2026-138992: nilfs2: fix checkpoint root lifetime on sysfs errors
      CVE-2026-139005: md/raid5: validate payload size before calculating payload_len
      CVE-2026-139006: md/raid5: track disks array size to fix extra_page leak on error paths
      CVE-2026-139007: usb: fotg210: validate endpoint index in ep0 handlers
      CVE-2026-139008: crypto: atmel-tdes - sync output bounce buffer before DMA
      CVE-2026-139017: affs: validate blocks before freeing them
      CVE-2026-139020: gfs2: reject invalid inode sizes
      CVE-2026-139021: lib/842: require a complete history block for repeat templates
      CVE-2026-139022: lib/842: reject output overflows from index and short data
      CVE-2026-139026: media: cx231xx: preserve I2C transfer length
      CVE-2026-139032: media: stv0900: bound DiSEqC reply length to msg[] size
      CVE-2026-139033: media: stv090x: bound DiSEqC reply length to msg[] size
      CVE-2026-139034: media: adv7604: avoid negative array index in log_status when cp_read fails
      CVE-2026-139044: media: go7007: bound EZ-USB I2C transfers to the usb_buf size
      CVE-2026-139045: media: au0828: Free URBs when starting DVB streaming fails
      CVE-2026-139046: media: cx231xx: Fix cleanup path on failure
      CVE-2026-139050: mtd: rawnand: ndfc: use devm_platform_ioremap_resource()
      CVE-2026-139059: microblaze: preserve the MSR carry flags across signals
      CVE-2026-139060: microblaze: don't clobber r3/r4 restored by rt_sigreturn
      CVE-2026-139061: udf: validate the device specification EA before using it
      CVE-2026-139063: remoteproc: elf_loader: Bound the section header table
      CVE-2026-139064: ipc/mqueue: release notification resources during inode eviction
      CVE-2026-139067: media: ir-hix5hd2: Ensure rdev is setup before interrupts are enabled
      CVE-2026-139070: media: redrat3: Ensure we don't read beyond the end of the packet
      CVE-2026-139077: drm/nouveau: reject zero-size notifier object allocation
      CVE-2026-139092: netlink: check sk_rcvbuf before charging the dump skb
      CVE-2026-139099: net: bgmac: fix TX DMA unmapping and slot cleanup
      CVE-2026-139116: drbd: take req_lock to skip the initial sync as peer
      CVE-2026-139119: block: partitions/mac: compute the sectors in 64 bits
      CVE-2026-139141: net: dcb: initialize PFC value before calling getpfccfg
      CVE-2026-139146: blk-throttle: don't truncate the cgroup v1 iops limits
      CVE-2026-139151: nvmet-rdma: disable interrupts under rsp_wr_wait_lock
      CVE-2026-139157: nvmet: use the enabled transport when disabling a port
      CVE-2026-139182: net: tun: hold napi_mutex when deleting NAPI in tun_detach_all()
      CVE-2026-139183: net: usb: cdc_mbim: don't enable BHs in tx_fixup under netpoll
      CVE-2026-139184: net: usb: cdc_ncm: don't enable BHs in tx_fixup under netpoll
      CVE-2026-139187: tipc: fix refcount panic in tipc_rcv() when receiving shared skb
      CVE-2026-139201: netlink: fix out-of-bounds bitmap access clearing stale mc groups
      CVE-2026-139205: bpf: Propagate btf_add_type() errors in btf_check_all_metas()
      CVE-2026-139206: net/sched: etf: initialise the sock_exterr_skb before filling it
      CVE-2026-139228: ocfs2: initialize status waiters before publishing them
      CVE-2026-139241: team: reject CAN, IEEE 802.15.4 and 6LoWPAN devices in team_port_add
      CVE-2026-139246: net: hix5hd2: serialize timeout recovery with interface teardown
      CVE-2026-139268: net/sched: act_api: reject duplicate actions in a batch
      CVE-2026-139279: netfilter: xt_dccp: handle reserved options as single-byte
      CVE-2026-139281: netfilter: nf_conntrack: avoid truncating IPv6 nexthdr offset
      CVE-2026-139283: ALSA: oss: Keep emulation modules loaded until object teardown
      CVE-2026-139287: RDMA/usnic: Bound buffer size to sizeof(buf) in flowinfo_read()
      CVE-2026-139314: bpf: Update the SRH state if End.B6 fails late
      CVE-2026-139337: ima: reject a kexec buffer whose declared size exceeds the buffer
      CVE-2026-139354: RDMA/rxe: bound the WQE opcode before indexing rxe_wr_opcode_info[]
      CVE-2026-139365: irqchip/gic-v3-its: Clear vpt_page after freeing the pending table
      CVE-2026-139366: IB/IPoIB: Cancel normal flush work on device stop
      CVE-2026-139368: scsi: libsas: Fix out-of-bounds memcpy() in sas_ssp_task_response()
      CVE-2026-139369: net/mlx5e: use skb_share_check() in the loopback selftest hook
      CVE-2026-139375: Bluetooth: 6lowpan: Drain RCU readers on registration failure
      CVE-2026-139380: Bluetooth: 6LoWPAN: Use RCU-safe device list removal
      CVE-2026-139384: ALSA: pcm: Unlink substreams before releasing them
      CVE-2026-139385: ipvs: fix buffer overflow when sending sync messages
      CVE-2026-139386: ALSA: usb-audio: Use fixed control index for us16x08 mixer elements
      CVE-2026-139387: ALSA: line6: Use kzalloc() for PCM buffer allocation
      CVE-2026-139389: ocfs2: validate chunk and block counts of the local quota file
      CVE-2026-139390: ocfs2: fix possible deadlock between nfs_sync_rwlock and fs_reclaim
      CVE-2026-139392: lib: validate in-memory LZ4 chunk length
      CVE-2026-139405: thermal/drivers/ti-soc-thermal: Cancel pending alert work on remove
      CVE-2026-139406: comedi: pcmuio: validate the IRQs supplied by userspace
      CVE-2026-139407: comedi: pcmmio: validate the IRQ supplied by userspace
      CVE-2026-139408: comedi: dmm32at: validate the IRQ supplied by userspace
      CVE-2026-139409: comedi: dt2814: validate the IRQ supplied by userspace
      CVE-2026-139410: comedi: ni_atmio16d: validate the IRQ supplied by userspace
      CVE-2026-139411: comedi: comedi_parport: validate the IRQ supplied by userspace
      CVE-2026-139412: net: alacritech: fix dma_free_coherent() in error path
      CVE-2026-139418: platform/olpc: Reserve space for a string terminator
      CVE-2026-139426: wifi: ath10k: avoid IDR mutation during TX cleanup
      CVE-2026-139441: ACPI: PCI: pci_link: clear driver_data before free
      CVE-2026-139466: wifi: mac80211: mesh: use hlist_add_head_rcu()
      CVE-2026-139467: wifi: ath6kl: don't take RTNL in del_virtual_intf
      CVE-2026-139469: ALSA: line6: Fix potential OOB write in line6_capture_copy()
      CVE-2026-139470: ALSA: line6: Reject too small max packet sizes
      CVE-2026-139473: nilfs2: reject non-regular inodes in dsync recovery
      CVE-2026-139479: ALSA: hda: Fix potential UAF for gating jack
      CVE-2026-139506: ocfs2: reject inconsistent xattr bucket during defrag
      CVE-2026-139510: nilfs2: fix link count underflow when removing corrupted directory
      CVE-2026-139521: NFS: filelayout: calculate dense stripe width in 64 bits
      CVE-2026-139528: wifi: carl9170: NUL terminate string in debugfs
      CVE-2026-139529: wifi: b43legacy: debugfs: NUL terminate string in debugfs
      CVE-2026-139530: wifi: b43: don't pass unterminated string to sscanf()
      CVE-2026-139541: md/raid5: drain released_stripes before destroying the cache
      CVE-2026-139542: md: take reconfig_mutex when enabling PPL on an inactive array
      CVE-2026-139557: misc: enclosure: fix UAF on device_register() failure
      CVE-2026-139562: staging: sm750fb: free cmap on framebuffer release
      CVE-2026-139568: ARM: mvebu: fix Cortex-A9 errata selection for Armada 38x
      CVE-2026-139570: RDMA/hfi1: quiesce SDMA asynchronous cleanup on exit
      CVE-2026-139583: clk: ti: adpll: unregister OF clock provider on remove
      CVE-2026-139588: media: venus: Drop session events without an instance
      CVE-2026-139594: RDMA/mlx5: Set RQ event handler for raw-packet QP
      CVE-2026-139596: RDMA/mlx5: Set WQ event handler before firmware RQ insertion
      CVE-2026-139600: wifi: mac80211: Fix a race when expiring a mesh path
      CVE-2026-139610: hfs/hfsplus: serialize B-tree close against folio release
      CVE-2026-139642: swim: Fix buffer overflow
      CVE-2026-139644: crypto: ccp - kill v5 IRQ tasklet during teardown
      CVE-2026-139645: crypto: ccp - kill v3 IRQ tasklet during teardown
      CVE-2026-139651: RDMA/cxgb4: Fix skb reference leak in rx_pkt()
      CVE-2026-139654: wifi: rtl8xxxu: free RX skb when URB submission fails
      CVE-2026-139658: pstore: reject persistent RAM zones too small for the buffer header
      CVE-2026-139663: ACPI: CPPC: Validate the _CPC package header
      CVE-2026-139667: crypto: atmel-sha - reject initialization without a device
      CVE-2026-139674: drm/amd/pm: bound SCLK FCW range entries to the table size
      CVE-2026-139682: md/raid5: don't BUG() on an inconsistent reshape state from the superblock
      CVE-2026-139683: md: reject v0.90 arrays with too many devices
      CVE-2026-139696: ACPI: video: Fix backlight unregistration ordering
      CVE-2026-139704: gfs2: Fix journaled truncate range end offset
      CVE-2026-139710: sit: fix UAF in ipip6_tunnel_del_prl()
      CVE-2026-139713: usb: gadget: f_mass_storage: ignore class requests while inactive
      CVE-2026-139714: usb: gadget: composite: avoid warning on aborted delayed status
      CVE-2026-139716: usb-storage: alauda: fix out-of-bounds zone index
      CVE-2026-139717: usb-storage: alauda: check the return value of alauda_read_map()
      CVE-2026-139718: usb: image: microtek: stop SG processing after transfer errors
      CVE-2026-139742: dmaengine: sun6i-dma: Fix use-after-free in error handling paths
      CVE-2026-139753: ACPI: extlog: Validate elog record length before walking sections
      CVE-2026-139754: efi/cper: Reject an error status block length that wraps a u32
      CVE-2026-139757: crypto: asymmetric_keys - fix OOB read in pefile_parse_binary
      CVE-2026-139775: microblaze: prevent ptrace writes to MSR and pt_mode
      CVE-2026-139782: comedi: addi_apci_3xxx: fix subdevice count underallocation
      CVE-2026-139792: ALSA: pcm: Prevent O_APPEND open on OSS streams
      CVE-2026-139794: f2fs: fix to fetch ino via ino_of_node() under cache lock
      CVE-2026-139800: 9p/xen: drain response work after unbinding IRQ
      CVE-2026-139802: HID: roccat: savu: reject short special reports
      CVE-2026-139803: HID: roccat: ryos: reject short special reports
      CVE-2026-139804: HID: roccat: pyra: reject short button reports
      CVE-2026-139805: HID: roccat: konepure: reject short button reports
      CVE-2026-139806: HID: roccat: koneplus: reject short button reports
      CVE-2026-139807: HID: roccat: isku: reject short button reports
      CVE-2026-139809: HID: prodikeys: validate fixed-format MIDI reports
      CVE-2026-139811: HID: elo: reject short touchscreen reports
      CVE-2026-142792: resource: report a devm_request_resource() conflict under the lock
      CVE-2026-142799: genirq: Move interrupt thread exit_work object to irqaction
      CVE-2026-142800: ALSA: control: Fix UAF in snd_ctl_elem_add() on card disconnect
      CVE-2026-142807: ocfs2: publish the filecheck owner before adding sysfs attributes
      CVE-2026-142811: media: rc: Fix ABBA deadlock by making locks more fine grained
      CVE-2026-142812: media: rc: fintek-cir: process a full RX buffer instead of overflowing it
      CVE-2026-142819: kgdb: Fix buffer overflow in the qRcmd packet handler
      CVE-2026-142820: kgdb: Fix buffer overflow in the 'm' packet handler
      CVE-2026-142823: bonding: fix out-of-bounds read of arp_ip_target
      CVE-2026-142825: scsi: ufs: core: Clear stale UIC result byte before peer DME retries
      CVE-2026-142827: parisc: eisa_enumerator: Fix out-of-bounds reads of the EEPROM buffer
      CVE-2026-142828: net/rds: ib: don't enable IRQs in rds_ib_conn_free()
      CVE-2026-142836: ALSA: cs46xx: fix unit mismatch in DSP code area bounds check
      CVE-2026-142841: ext4: skip extra isize expansion while unmounting
      CVE-2026-142848: floppy: don't store a stack buffer in timeout_message
      CVE-2026-142850: crypto: nx - validate 'ignore' before subtracting in decompress
      CVE-2026-142857: leds: ktd2692: Pass context to regulator cleanup
      CVE-2026-142858: ata: libata-scsi: abort multi-sector pass-through commands when multi_count is 0
      CVE-2026-142861: memory: brcmstb_dpfe: Fix out-of-bounds access due to DCPU offset
      CVE-2026-142868: aio: prevent eventfd/epoll recursion on poll
      CVE-2026-142869: assoc_array: don't lose objects when a shortcut is split on a word boundary
      CVE-2026-142872: net: count last skb of each sk_backlog pass in __release_sock()
      CVE-2026-142878: ocfs2: wait for filecheck kobject release after a failed add
      CVE-2026-142881: 9p: fix caches_show() out-of-bounds write
      CVE-2026-142885: xfs: check for buffer overruns when examining local/remote xattr entries
      CVE-2026-142900: HID: wacom: fix wacom_intuos_irq NULL pen_input deref
      CVE-2026-142929: USB: usbmon: fix null-ptr-deref in mon_bus_remove() when mon_bus_init() fails
      CVE-2026-142931: irqchip/gic-v3-its: Don't WARN on LPI free allocation failure
      CVE-2026-143404: mfd: tps65217: Fix NULL pointer dereference on IRQ init failure
      CVE-2026-143406: spi: jcore: fix divide-by-zero when speed_hz is zero
      CVE-2026-143409: sh: intc: Sort the prio and sense lists after filling them
      CVE-2026-143415: genirq/kexec: Do not take the bus lock of an interrupt chip on the crash path
      CVE-2026-143422: media: saa7146: Initialize interrupt lock before requesting IRQ
      CVE-2026-143426: vringh: reject empty / undersized indirect descriptor tables
      CVE-2026-143428: wifi: rsi: Skip TX aggregation setup for non-QoS frames
      CVE-2026-143429: dmaengine: qcom: bam_dma: free interrupt before the clock in error path
      CVE-2026-143430: assoc_array: don't lose objects when a root shortcut is split at level 4
      CVE-2026-143432: pppoe: drop discovery frames with no MAC header
      CVE-2026-143436: netfilter: conntrack: fix unlikely UaF in gc worker
      CVE-2026-143456: crypto: qat - avoid OOB read when stripping RSA leading zeros
      CVE-2026-143457: pwm: lp3943: fix NULL pointer dereference for an unconfigured channel

Best regards,
Ulrich Hecht
