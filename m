Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.162])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.46439.1797843302075493046
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 00:55:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0002 header.b=oDZNnwfu;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0003 header.b=VA0n3JIc;
 spf=none, err=permanent DNS error (domain: fpond.eu, ip: 81.169.146.162, mailfrom: uli@fpond.eu)
ARC-Seal: i=1; a=rsa-sha256; t=1797843288; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=dYK0M+s9N1jTnW46vQfeuKfyUoKx3WTta7RhNprvdsHrVoBYQ/wlZCTl9tFBL1hwpu
    3lyiKSE6zDt/x2QvWOUmBq7I3VXOl5+JBFC3BRjB3mU1ijFWUi/+hEUVlKEqIYmHUbra
    O2Heyis0PYwF5ZseuBTrJu2y0jXNUunOQvjQxFArngxh0fxVcqLoGNBJBWViDo7ypCeP
    6nPp0B1GoF7e8GvL51/G7pBJrqKAYhl5S/JwKB2EBew5m4FJo2YFcdmLAYuPNyGJgsaB
    b0yQXsLpeS4s9BTY1hT/lwTnnk4ADIyz9PyWbk11i6GOVGEsc/sZwM/T523A9zevIkvU
    XsLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797843288;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=ZNvuOF1HPxqgjRxx/0cg6L7rkHLlptPIVaBIEuwrEx4=;
    b=LqBjm1MYR/cx5PO2pmbfRZvWQ8BuMbdFfztXn2/0/TWLXzWNCf1OXbZbYmNrfnegXj
    bCELMg1CXLBs0LZkmBI8vUtaG/R6iw6XqFo3ckZeGe0ESp7Jn9iLP86nBnviGSO2ZXN8
    DptQtF/61NzgkS1Yu3Km+3bVK5wUNJ6NvdaseviIkxgz3l/zCQH+o5i4+LIhf+uZ2oq3
    jq2oBZ3zxm61rA/c6i7/ErSCEKPsE5iCP0rhm4tBq5wBDYa5IRWOBbdCpfnYup7cRayg
    h5tHjOJcx0kfShvIZP9j3rmANpu1+JWI8srwljC7xMVy8SMM0BfZQSc/HrB4k2R490k1
    POZQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797843288;
    s=strato-dkim-0002; d=fpond.eu;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=ZNvuOF1HPxqgjRxx/0cg6L7rkHLlptPIVaBIEuwrEx4=;
    b=oDZNnwfuvzF80DzS20l/V2HiKthqfjRiWncS7WaikdXH25jehXODNYv1KJeVC9NcOH
    urM/bJ+eCwXpHnw1kVTk/pLRpcmDUoPILg+0EkNmWZzOLfthHBL7ptBcIp2eT7xdydEN
    6K+bgsDzpPkFCl6lNxX+MHhDL+bDguoRRDrSHle+tckSQwzzvBE2BxNrW8eccbRlYclf
    V/8Rn45fZ+FPtVZ2DQk+WbOosMUyWIVtHYq76xlxMQ4ZRMGJgEem0agfAGSWm5BFl2Cm
    YROMBgl7XfuZrrivSSt7Y6Fk2MhNBPcj5EG/4qvjZc3GWtMFUXWw9vggpVs9yjuU2EfD
    9+9g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797843288;
    s=strato-dkim-0003; d=fpond.eu;
    h=Subject:Message-ID:To:From:Date:Cc:Date:From:Subject:Sender;
    bh=ZNvuOF1HPxqgjRxx/0cg6L7rkHLlptPIVaBIEuwrEx4=;
    b=VA0n3JIcqstIdETzx+ZQTpQiShmB9y9HID4cFwZA8XFF7gg5ghJl+Nz+Qz2MfZqarS
    4/GhSk3hPFpBNLDsTqAw==
X-RZG-AUTH: ":OWANVUa4dPFUgKR/3dpvnYP0Np73amq+g13rqGzvtHhj3fsqaRNGvj/OPg=="
Received: from open-xchange-core-mw-gw-30.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.3 AUTH)
    with ESMTPSA id z81ed22BL8smWFk
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 21 Dec 2026 09:54:48 +0100 (CET)
Date: Mon, 21 Dec 2026 09:54:48 +0100 (CET)
From: Ulrich Hecht <uli@fpond.eu>
To: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"pavel@nabladev.com" <pavel@nabladev.com>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Message-ID: <1639422219.50509.1797843288093@webmail.strato.de>
Subject: Request for review for 4.4-st82, 4.4-cip117
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 52332
X-Originating-Client: open-xchange-appsuite
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 08:55:11 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25451

Hi!

Here are the adapted backports for the upcoming 4.4 kernel release. As always they can be found in https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git/log/?h=linux-4.4.y-st-rc

There's a total of 70, all written by LLM (Qwen4-35B-A3B).

dba0bf9691b454 iommu/amd: Force device table to maximum size
5486681d75c669 smb: client: fix create context out-of-bounds reads
443186a385bfb8 arm64: mm: Fix the lockless page-table walk in show_pte()
1b54a517b0bf26 net/rds: do not initialize transports after rds_init() failed
23ac83bc608990 thermal/drivers/ti-soc-thermal: Cancel pending alert work on remove
942b2ffba0d02d wifi: ath10k: avoid IDR mutation during TX cleanup
1c1ba8b38d216b ARM: mvebu: fix Cortex-A9 errata selection for Armada 38x
13b7ba93842f86 xfs: cap the block count of xfs_iomap_write_direct() at one extent
4f28b5170065d9 l2tp: snapshot sequencing state when building transmit headers
ecb4383ea0d35a ocfs2/cluster: initialize heartbeat regions before publishing them
ec2308e8392e23 f2fs: bound the SIT/NAT bitmaps by the checkpoint pack
556dce8f50b342 NFSv4/flexfiles: fail I/O to the data server once a lock is lost
92b8b316f9011e ovl: do not copy up a dentry that was removed
57892adc209f8e smb: client: hold server info until cifsd exits
1173b37a4bd11c posix-cpu-timers: Fix pid refcount leak in do_cpu_nanosleep() signal path
19b942857008ab ocfs2: snapshot dentry names in file and setattr traces
20fb89fe460177 genirq: Defer kfree(irqaction) until irq_thread_dtor() finishes
bfa3833e508cd2 inet: reject unhashed sockets during established lookups
f424b822fad8bf net/rds: don't use unpin_user_pages_dirty_lock() from atomic context
93b885e8d72da3 usb: hub: use shorter 120ms post resume hold for SS root hubs
203aab048c7882 dm-crypt: fix a tiny race condition in crypt_dec_pending
fb9b57eb50ec7a loop: Fix use-after-free issues
b0af537f00f53e ftrace: Take trace_array reference before accessing its ftrace_ops
21d520e0545069 nouveau/gem: reserve the bo in the info ioctl around the vma lookup
2d3b84990ca2e2 smb: client: fix OOB read/write from unvalidated DataOffset in coalesce_t2()
770dcda3c72a6e net: usb: cdc_ncm: don't enable BHs in tx_fixup under netpoll
56600a26ff5a7c HID: wacom: fix wacom_intuos_irq NULL pen_input deref
1d0d42cb1e5e9d nilfs2: reject non-regular inodes in dsync recovery
4bfa4174948b49 ALSA: usb-audio: Fix invalid UAC2/3 mixer unit matrix evaluation
25e7e359049b7c wifi: rtl8xxxu: free RX skb when URB submission fails
3ffb67b27913a3 ALSA: pcm: Prevent O_APPEND open on OSS streams
55da4a18d4a4c0 ocfs2: cache the mount context for dentry lock callbacks
623a27eae81928 mm/ksm: fix use of a freed anon_vma at swap-in
8e4b0ac3f38551 mm/ksm: keep soft-dirty when merging a page
350953e4d6c02b ceph: fix 32-bit overflow in readdir reply count check
23a31f542a0998 mfd: da903x: Cancel IRQ work during teardown
570f0f78d98551 ceph: fix integer overflow in the snap trace bounds check
f4344cd9b0ce7c sctp: re-point retained control chunks on association migration
6cf46b1416d378 of/fdt: Ignore disabled memory nodes
d6a59df154e737 mm: fix unmap_mapping_range() beyond 4 GiB on 32-bit
a1a5c1c90fd84a ocfs2: stop recovery before shutting down local allocators
b58318b55a1d2d mm/memfd: make f_pos accesses atomic
2bd35f4f63905f NFSv4/pnfs: bound the CB_NOTIFY_DEVICEID array count before allocating
e7098228d29b2d ceph: bound name skips in ceph_mdsmap_decode() by the message end
97bbb8ef11b14e libceph: Fix multiple unsafe decodes in ceph_oloc_decode()
6e902c04ec7f02 drm/msm/hdmi_bridge: Correct poweroff/audio cleanup order in post_disable
c4689028d970f2 nilfs2: fix checkpoint root lifetime on sysfs errors
fa7860dfc62baa scsi: dc395x: sync the waiting_timer before freeing the host
b2acbf509f34eb HID: wacom: Redesign shared sibling data lifecycle
5299b99bd3c6ac nfsd: preflight SEQUENCE replies before accepting a slot
5505933a658187 fbdev: udlfb: don't rebuild the mode list while the framebuffer is in use
32791229ab6b31 klist: avoid accesses after waking klist_remove()
40c4e5c85e09f1 net: stmmac: use dma_addr_t for DMA addresses
5ff0ee0e75d94d wifi: mac80211: shut down RX BA session timer on teardown
17c8601564ffea sctp: validate chunk length in the inqueue parser
47d6ca61994724 KVM: x86: Use active memslots for the per-vCPU MMIO cache
15ad5be4310af2 net: team: stop reusing skb after queue override
360c8444a4baec tipc: destroy topsrv workqueues before closing connections
b24ccca8d4f438 tty: port: fix tty_port_tty_vhangup() race
4e83df00079f85 wifi: mac80211: account proxy paths against the mesh path limit
bfbce2a73ffcf8 tty: serial: max3100: shut down timer before freeing port
98c666b29b6326 ALSA: seq: Serialize compat port-info ioctls
9c3ac04f0d0810 wifi: wcn36xx: fix heap overflow from oversized firmware HAL response
66804345a98d07 vc_screen: reload vc pointer before if (ret) in vcs_write() to avoid UAF
e74053b40fd2e2 usb: gadget: f_uac1_legacy: validate bRequest index in generic_{set,get}_cmd
9703b99dc47d04 vt: skip screen update for DEC alignment test on backgroup consoles
f3580111fbd644 mm/rmap: fix missing barrier between anon_vma init and vma->anon_vma publish
7d50f16914177d hwmon: (gpio-fan) Fix use-after-free in alarm work
60e309768ba695 f2fs: return writeback error from collapse range
ae5e0a1a7d56cb power: supply: rt9455: quiesce delayed work before teardown

Thanks for having a look.

CU
Uli
