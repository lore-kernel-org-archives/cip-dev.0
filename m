Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.218])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15455.1796885557678316766
 for <cip-dev@lists.cip-project.org>;
 Wed, 09 Dec 2026 22:52:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0002 header.b=oDrpu3Nz;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0003 header.b=GsZyq5Zi;
 spf=none, err=permanent DNS error (domain: fpond.eu, ip: 81.169.146.218, mailfrom: uli@fpond.eu)
ARC-Seal: i=1; a=rsa-sha256; t=1796885541; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=KekEGBDzPng+u3SV5tyIEnTH/yW0LwEzm9WaJOMD6k0db8YREkM31mPifzNA9RdfQQ
    nVH6ThLL+jV1xl8k9/iw6QA/eG4nhYTZCUCGxRzZVoNWgy/TEMPfZlfyVJSvZSi7G1eY
    lxJIxVQ3mgrmH6qm4CA+NwFop+B8rnez1rygmJnUrS5C9qDtfGrP3KDFzks5nM29Xdn3
    Auvd10abszR0C8U3nbBq0cSkYMIgnV5EhvMyx47lTeIHHsEw2rY+CK53mqoav0ju1vBo
    PIStYRwzH1YSq+E4CFf6wmTN67YbmnzZaLGO6W85ULUGFU48JWquo8Z1JRAgkfCs2umH
    xz1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796885541;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=+Qo6v/C3ZNqq7uEUF/Mn4OymSaXwFuiUzlPQ+Q1XHag=;
    b=puOBxa3FoUIxbV8bBn64Lc4nVr8Tb31KmK8HFSX04xu21eCrvPtdZfFX93rvrW0apW
    5VDMiuPk4qZgd/0sUm9AqK+4G4292928iJCmlYRJZ2+BaftaWd6tJFGVIynxmipyXIAQ
    yeIIXAfXu28d9Yl2iEDpNOl6i/stkA1xP3MJlejDZur7O0IYXD3x2JFhMocS7l3Ej8Kz
    vsrjRzXdjKqo5jRg5oXIDq9E+/MH+M9YQf9qUrC0v09jBltBxDdZnC+DhRBV4XkVEgLO
    P5NOuq8i3p7aXt3mfndLFGZZhI+kOukFZX4kQhOz0h6OHeNwyGDWF5kKX5GL4qO+DgxD
    PSKA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796885541;
    s=strato-dkim-0002; d=fpond.eu;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=+Qo6v/C3ZNqq7uEUF/Mn4OymSaXwFuiUzlPQ+Q1XHag=;
    b=oDrpu3NzVqPtfRBTcWLwxe1uUSMRulB7we7sFY1pfHkFfjVcJ/dp/lWWVxfPv9AZqL
    vyexgbmnx4ibB+hyDQPkrFtI2ZBspxBlMWIgON+szKrPK6FMKYKbjWEtAIUpzXRQW2mS
    crRfCJu8gae64UIMW9Kv/f06VxXaXQlHC0kI+5xbvqWdCRXmWIYTZzmsZnkMx2z0yzz0
    sDHJHQnAh4UCrrK24cnaP+pY0pcbg9IFzb1r9ngZ8r08PUJwB8FWsN1aataxgEl8MnYi
    ASrrcXIpO6NRiTTp1KSP2G0z9sW+/o/UdHW0yxWX8PNerac0FnacYVsLZdYVgbKGM/cI
    0MlQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796885541;
    s=strato-dkim-0003; d=fpond.eu;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=+Qo6v/C3ZNqq7uEUF/Mn4OymSaXwFuiUzlPQ+Q1XHag=;
    b=GsZyq5Zi0x5+CLLp+zAy/6rUZI0FjVtvHZxWqihdI524nXSUQWcSKGg9tcT9txABE3
    0RlRPVM0lGvmiXC4m2Dg==
X-RZG-AUTH: ":OWANVUa4dPFUgKR/3dpvnYP0Np73amq+g13rqGzvtHhj3fsqaRNGvj/OPg=="
Received: from open-xchange-core-mw-gw-5.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.3 AUTH)
    with ESMTPSA id z81ed22BA6qKsBC
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 10 Dec 2026 07:52:20 +0100 (CET)
Date: Thu, 10 Dec 2026 07:52:20 +0100 (CET)
From: Ulrich Hecht <uli@fpond.eu>
To: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"pavel@nabladev.com" <pavel@nabladev.com>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Message-ID: <506124872.6332.1796885540387@webmail.strato.de>
Subject: Request for review for 4.19-st22, 4.19-cip138
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 44584
X-Originating-Client: open-xchange-appsuite
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 06:52:47 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25318

Hi!

Here are the adapted backports for the upcoming 4.19 kernel release. There's a total of 121; 36 by Qwen-3.8-27B and 85 by Qwen-3.8-Flash-Next, labeled with "Assisted-by: SLTR:qwen-3.8" and "Assisted-by: SLTR:qwen-3.8-flash-next", respectively.

As always they can be found in https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git/log/?h=linux-4.19.y-st-rc

I assume it will not be possible to manually review all of this in detail, so please tell me when you are finished.

3b7ff0e6ef352a nvmet: use the enabled transport when disabling a port
c320190d901935 net/rds: do not initialize transports after rds_init() failed
57b87df8a2dc50 net/sched: gred: keep the qdisc lock while updating the table
5ee7ff0c3843f3 team: reject CAN, IEEE 802.15.4 and 6LoWPAN devices in team_port_add
4733dee00caf25 net: hix5hd2: serialize timeout recovery with interface teardown
061cc426010717 ALSA: oss: Keep emulation modules loaded until object teardown
d97c94f4955c74 ALSA: pcm: Unlink substreams before releasing them
183877fc1a1c76 thermal/drivers/ti-soc-thermal: Cancel pending alert work on remove
0cbba94569d6c3 wifi: ath10k: avoid IDR mutation during TX cleanup
ff5351c78a5349 wifi: mac80211: mesh: use hlist_add_head_rcu()
e706ba01f4c9b9 ALSA: hda: Fix potential UAF for gating jack
10805657d753fe init/main: fix false-positive kernel panic on environment variable overwrite
025684c56d2ba4 ARM: mvebu: fix Cortex-A9 errata selection for Armada 38x
28b4b958efc23d netfilter: synproxy: fix reset of ct seqadj when reopening a connection
1c0a650494fca1 pstore: reject persistent RAM zones too small for the buffer header
d2486c2edb65bf xfs: cap the block count of xfs_iomap_write_direct() at one extent
305988524494d7 xfs: mark the inode preallocated for pNFS write layouts past EOF
c2af934efcc954 nvmet: reject keep-alive timeouts that would overflow
955fc93aded81c mm/shmem: make shmem_file() check the file's inode
15f217c28e7dd4 mm/filemap: read mapping->a_ops->free_folio under i_lock
629e4a5bb07362 mm/memory: reject remote COW faults on PFN mappings
dae1480d46abd3 l2tp: snapshot sequencing state when building transmit headers
b0235b542071ff ALSA: compress: fix buffer leak on failed SET_PARAMS
e12d26f29e41e8 ocfs2/cluster: initialize heartbeat regions before publishing them
8ac9e63ae1602d f2fs: release a removed xattr node in roll-forward recovery
422713959b638e ceph: validate MDS reply fragtree split array length
2cfca74ba1d1ea f2fs: bound the SIT/NAT bitmaps by the checkpoint pack
a2aa83625cf4fc f2fs: remove mappedtodisk flag usage in mmap write path
0ab281f62bdc0e iommu/dma: Catch scatterlist length overflows
46ea7fa845dd97 Bluetooth: hci_debugfs: Pin module for debugfs file operations
fce656757d9018 ALSA: hwdep: Serialize DSP load requests
859dbe258855ab ALSA: control: Fix UAF in snd_ctl_elem_add() on card disconnect
22c867f1bed9b3 Bluetooth: L2CAP: Only accept connection responses to outstanding requests
47f017792b7fea KVM: nSVM: Ignore EFER.LMA if EFER.LME=0 when preparing L2 state
eab6113af59441 iommu/amd: Force device table to maximum size
f428d85ebeb36c genirq/kexec: Do not take the bus lock of an interrupt chip on the crash path
cc800854d8c49c tracing/histograms: Verify event_call identity when updating synth_event refcount
3093f40df42f1d can: protect the receive lists with a per-device lock
b6b12e0d328f1b ALSA: usx2y: Require a buffer of two URBs
31307863209d7a xfs: fix temporary cursor leak in btree shift corruption paths
1c7d23799b60b4 ocfs2: find the xattr entry again after converting a block to a bucket
669562355fe2d3 KVM: nVMX: Process each host MSR entry at most once when unwinding failed VM-Entry
085e8baeb62f9f genirq: Move interrupt thread exit_work object to irqaction
4a3abfdd099806 afs: Fix afs to abort the rxrpc call on send error
714897b38abd37 NFSv4/flexfiles: fail I/O to the data server once a lock is lost
4827f7c1d3fd9a smb: client: fix buffer overflow in SMB2_tcon()
fda6f4a2acb1cd ovl: do not copy up a dentry that was removed
6f059853a27818 ovl: hold a reference on the parent in readdir
81544261b05c3c ovl: take a snapshot of the name for copy up
a6df9110f30894 smb: client: hold server info until cifsd exits
6453bb5efcc1dc smb: client: validate the data area in SMB2_read()
b51f6c2c92d47a ixgbe: reserve TX timestamp after skb preparation
e7902317f38130 libceph: Fix unsafe decode in ceph_redirect_decode()
a3a962cdc179ce ocfs2: snapshot the dentry name while tracing file release
9916bf11e96a6d scsi: libiscsi_tcp: Prevent R2T range check overflow
59644b17bb2b2f posix-cpu-timers: Fix pid refcount leak in do_cpu_nanosleep() signal path
ba781cce1cd05e sctp: hold transport reference across connect wait
5f49a18320f122 remoteproc: elf_loader: Bound the section header table
eb77adcadbe4b5 ocfs2: snapshot dentry names in file and setattr traces
2b5161284bbb69 phy: core: Fix race-condition between _of_phy_get() and try_module_get()
3f59c5bb02aabc ovl: set OVL_WHITEOUTS before publishing the upper dir
428e270aa4b3f9 genirq: Defer kfree(irqaction) until irq_thread_dtor() finishes
2df81d56780687 smb: client: fix OOB last_entry pointer from unbounded LastNameOffset
898fb7fc147c6b smb: client: fix use-after-free infoleak via the readdir resume name
855478d4a25435 inet: reject unhashed sockets during established lookups
d2cb14b31da8e4 smb: client: do not pass a NULL buf to is_oplock_break()
d1934df5385331 smb: client: fix early procfs exposure race
9e12dddf62ba5d NFSD: Don't complete a cld upcall the daemon has not read
49915193e5f944 pnfs/blocklayout: Complete a device upcall only on its own reply
a049853f0909b2 xfs: check fork type against dabtree block magic number
cb7c4eb89bb7fa ovl: read the nlink xattr of every indexed non-dir
0b9fb0aab7ef10 net: sched: avoid qdisc_reset_all_tx_gt() vs dequeue race for lockless qdiscs
c6720ef4efff45 netfilter: nf_tables: fix use-after-free in nf_tables_addchain()
9be744b5026701 net: usb: pegasus: do not advance rx_skb->data on dropped frames
087a58b0854b36 net: ipv4: add zero check for snd_cwnd_clamp
3cc84397a662cc ALSA: hda/intel: Add sanity check for BAR0 size
f047707b4f8a8a net/rds: don't use unpin_user_pages_dirty_lock() from atomic context
882fc6ab3224fc wifi: ath10k: trigger hardware recovery upon rx failures
99f3d81f9fc583 drm/amd/pm: Validate Vega hwmgr PowerPlay table bounds
4aa493674c7785 net: gso: limit recursive IP-in-IP segmentation
ce621b1c6664f6 keys: Avoid the owner account dereference in named keyring lookup
a10573cd809b78 Bluetooth: L2CAP: access chan->conn safely in get/setsockopt
4c694e62aff6c2 netfilter: nf_tables: unconditionally bump set->nelems before insertion
e4550097992477 drm/i915/dmc: Harden DMC firmware payload parsing
96aa8ba2939795 dm-integrity: require stable writes for internal hash modes
f03fe9c1e26ec2 netfilter: nf_tables: release flowtable after rcu grace period on error
7df917b8ea7204 OPP: Fix race between OPP addition and lookup
c8126bee30035c security/keys: fix missed RCU read section on lookup
5a5db2c1d09fee ipv4: avoid divide by zero in fib_rebalance
1e5a2d74e79cd4 dm-crypt: fix a tiny race condition in crypt_dec_pending
f5783bf6e88f67 net/sched: fix use-after-free in __tcf_action_put()
35027ad3c59abf fsnotify: prevent mark additions during connector teardown
3ad505207a69f0 ocfs2/dlm: Protect the recovery list during debugfs reads
374089baf3ba74 xfs: buffer pins need to hold a buffer reference
606641f04285be namespace: check the mounts before reading their parents in pivot_root()
35784a2d9a77d0 namespace: don't inherit MNT_UMOUNT in clone_mnt()
211de182434ecb dm-crypt: reject the lmk IV mode with AEAD ciphers
55b9d0607ef93e tipc: hold a reference to nodes found by link name
753ae0a2eabf85 USB: serial: fix ioctl hangup race
1e88e4783acfb5 tty: abort break signalling on hangup
304a2b2a2b4fdf loop: Fix use-after-free issues
852f934daecb79 iio: imu: adis16480: fix unprotected debugfs reads
1845ef0e2ccc65 iio: gyro: adis16136: fix unprotected debugfs reads
3250b0d4f78122 Bluetooth: hci_core: Serialize ACL scheduling with channel deletion
145be5887d3af3 usb: hub: use shorter 120ms post resume hold for SS root hubs
6829519fa37c6e netfilter: nf_tables: avoid skb access on nf_stolen
e9a63efc5e48f4 audit: fix exe mark UAF in kill_rules()
4e03b9b464cc68 pinctrl: sunxi: keep a shadow copy of the data register output latches
a1aaf45ded552c smb: client: fix create context out-of-bounds reads
b39415405f0505 net: openvswitch: conntrack: fix helper UAF due to extensions realloc
e6a2b9d840ec3a scsi: qla2xxx: Use memset_io() to clear QLAFX00 request ring slot
5b9f8606aa85b6 scsi: qla2xxx: Quiesce response IRQ before freeing request queue
9b2b424ffedb9e arm64: mm: Fix the lockless page-table walk in show_pte()
89957bca5730c7 smb: client: fix OOB struct field reads in move_smb2_ea_to_cifs()
403b414913645c smb: client: fix next_buffer UAF and NextCommand bounds in compound PDUs
888d53ae61cd29 tick/broadcast: Plug clockevents replacement race
6dcee0922629d8 ftrace: Take trace_array reference before accessing its ftrace_ops
33667204506be2 nouveau/gem: reserve the bo in the info ioctl around the vma lookup
e4f71df558e039 smb: client: fix OOB read/write from unvalidated DataOffset in coalesce_t2()
8bacb5498f6b7e ceph: bound copied dentry name length in NFS export get_name
1a818fa50d6eae netfilter: nfnetlink_queue: unbreak SCTP traffic

Thanks for having a look.

CU
Uli
