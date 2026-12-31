Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26744.1798677536873060996
 for <cip-dev@lists.cip-project.org>;
 Wed, 30 Dec 2026 16:38:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@miraclelinux-com.20260707.gappssmtp.com header.s=20260707 header.b=GhkA+gFJ;
 spf=pass (domain: miraclelinux.com, ip: 209.85.128.175, mailfrom: masami.ichikawa@miraclelinux.com)
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b91ed58f1fso64293597b3.2
        for <cip-dev@lists.cip-project.org>; Wed, 30 Dec 2026 16:38:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798677536; cv=none;
        d=google.com; s=arc-20260327;
        b=fy6RSJyfCxsWiZ8qVbaU6jgNnKZbG1z+XSffh8WfxCpR03aGiPhbCk2usEYqVWlOkR
         0OocfjDQUVXJP7eByZSFc5h/yH+MjBNK7kVpgs56+YSjlCLn6KGUzLjfbQO7d2DAqxYh
         t/Mr1KM3JlUwXynRnKLMTC1lGgSxPJyvKm0+muF8y9eqtc4W/TBfJRd5z6cMx8xTzL7f
         3PgeiSqgv+/QajQVv/I3vslqqR4WLQBIRL4T02aT7zaiFTOhKZilhsa6t5rsZPsg9u1n
         Rf5wE9lyYXqGTG1F2EXxlT1Xrk+bqM0M+9R83Gz/5X3ogxwAk1dkNxRtSKISxG5pTZhD
         XDgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Tn1hgbLOw5RhAl4LOapVlDjJGA2e4XhwxjA1atM3VPg=;
        fh=pMdhRv1kyG5MNR0BUSVIPLHum9zPZW2mYB9oYwYp5mc=;
        b=fBPSU8IBYD0MJRT6EepuGl8qQ7cym4gTfmwoKxQdSwxICyD2lfhSlcNmFvre9abh6b
         cjOpHOL/lXAt25MVUWWeMIfA6kqw6ZqpSxsNeA5DZ14jka9eYGAJiMbKNDbkTwiGCSex
         o4sjdJCxM+pV0/Q6w2hswRBBgIeu0nmTmr10bMyeq9eIDXee9e1KAEBgMpE1SwkejnAf
         UYoybRWzSOC8FCQiGytSFPrFAXTaOwKQH7K15Gmkn5w9YyLAmVZCuXrRzMWAihSqGePJ
         LHO5kOQhtcgw46+jeRS4kcGqFTv/BgJb5lH9bZFaG2xTvkGLTTff87HVtFK84iOgPZRr
         XJ4g==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=miraclelinux-com.20260707.gappssmtp.com; s=20260707; t=1798677536; x=1799282336; darn=lists.cip-project.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tn1hgbLOw5RhAl4LOapVlDjJGA2e4XhwxjA1atM3VPg=;
        b=GhkA+gFJzor6Ik7YnqECCvXkrYQhr8hEHzqZgUeqqw7pjeghaEatYXHT9gTr71mIUl
         J6tePofBzNXvOVbVEGpoccAFz0AjfRBV7ofc/hcXfcTOl/6I4e13WWbEDFtowZ843wsa
         aSWZ48C3UKmux6zLPbSwOqMg9abrcgNpqJh7Gjqp5hyeAHNdOtQPXUTAZPO0HfY4vbqe
         ZOwVHvF1ntSdp1Uwzi5B5BlN66BxmbtzsxP6sSaITJ1xK/vubny2UZ6IOPqYJR2dbs7p
         coz7Jgvkar6zxIbD+1HFFct1JkpFlFPEKGYBDFt/tX7rKRcVmTni13T9XwWbkMrRYh54
         tU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677536; x=1799282336;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tn1hgbLOw5RhAl4LOapVlDjJGA2e4XhwxjA1atM3VPg=;
        b=Gpo/tlwQkwuD6n3KVzYC7UBeIsR8hCbaewphOOMwCUF0Wz0mSdXr0Idbv3YGGFn1q0
         uEg/y0Z+ZuLoo3fueq9SXcXJ4emC9NozAdeem26WpHTGRDXcZMQCVGL43mxxwXr3/90z
         Dl3v5it59vs3LdPAOCogNlMZCahSWeywkU8Dq5wXbDLZel5APt5QockjzTm43nkXQhZ0
         ariJM3gOCP8mvR5vSWgprAnMdFFIfhaNTkQgk5ToZbkP8xQxaFQXvX+lmJBqC1+2L7qp
         9m9yNt8YN21vOyRvR5Z0EzT/kKlxDcr9QQBSerrNtTVvkHDc2x4H1EBzsuDDh1GKzuKV
         W+Og==
X-Gm-Message-State: AB4q+uFbzgtQlHzraFCxdut6w9WXSpFy8egtwCTkBGfD1V4SEMtM0tdZ
	UvCD/DaRK1A4bn/i3QVQ/45a9NfAkAH3AazCBPPIZVo7o1hUlfBgdQZCkObQwo0jLBJRKrklLf9
	gpF3UDJF1LVZxPO7ir8wrse25C3zH0TC2/a5d0b46XH2Nw0RgyZHTaYk3GA==
X-Gm-Gg: AZFdTZdtGPqYOzs6TqqoqPwJmvY3sK4zBJQ8rRX6Ohe90Gl5GFCAmcUKG9j4eGf0863
	o1gcoBHQPPAY5cFw4MFLayWbs+cpHXLzEG05j96BlsG8E55DaqXwRscbFptAbHxUZOS8BcXiWM6
	jmINXWCZdQHw/pYLkY5fiBHovxd7QxfpPxBFv9s/zBW0WkwDaJtmnXS1yw0jyQFIvS1ydHi/r++
	HB5BUYUn782QGLC6/2HmMuZ9sey/ye4XXbnQqmjK1WDF+r9X1AfOW9zDAG8unQs9Kmke1ZA9PMW
	Ul4Hmaxihv6JN+u6dmmkp3tIBASJzYyV63tAwR+V7+yupOI3KW6vIK8wmrfrY745Qneho5pTJqY
	LwmUzmp8JXP9hZzoz/UMVtdbkBZs8wIimMTGXwWgbWay5XIT0ApWw6bjvWoeBaIXg0JWSFqS+mw
	m7VPmuSAkx/kjdheu3XEA/HbAejDcrRw==
X-Received: by 2002:a05:690c:c674:b0:8b9:108b:a23a with SMTP id
 00721157ae682-8b919355f5amr59769417b3.25.1798677532821; Wed, 30 Dec 2026
 16:38:52 -0800 (PST)
MIME-Version: 1.0
From: Masami Ichikawa <masami.ichikawa@miraclelinux.com>
Date: Thu, 31 Dec 2026 09:38:13 +0900
X-Gm-Features: Aa3M54orvkbVPVJxEC9z9-LhLG7ZikSVRWAUj5l3c2oMQrMnAjWKcW87V3-cdXk
Message-ID: <CAODzB9oHGiQYw9Q1Z1y+YCQS0PU0Rw_LCS2qcLNY_MhK_CwjqQ@mail.gmail.com>
Subject: [kernel-cve-report] New CVE entries this week
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 31 Dec 2026 00:39:01 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25499

Hi!

It's this week's CVE report.

This week reported 308 new CVEs and 4 updated CVEs.

* New CVEs
CVE-2026-157698: netfilter: disable br_netfilter in user namespaces

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157698

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18e03721933c3193d7ac450976ca0e5e560b224f]
stable/6.18: [0364c3ee1fbae0b38bc2d73bb712c5dd65707445]
stable/7.3: [586a0d51983c31c2899158433379bd0624fb20d2]

CVE-2026-157699: i2c: imx: unmap the DMA buffer when a transfer is terminated

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157699

Introduced by commit ce1a788 ("i2c: imx: add DMA support for freescale
i2c driver") in v3.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [603d50c9660e3a1ea29c97183c4ea48e1582ac73]
stable/6.18: [97a1e03d71664891ff2d2047d32628782ebbfb28]
stable/7.3: [3b3650d108c56d29cebc31b30f992aea77c2d9ba]

CVE-2026-157700: s390/probes: Add missing fixup for bctgr and bic

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157700

According to the .vulnerable file, this bug was introduced by commit
4ba069b in v2.6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ebac476520afb06028c5e539f47badb2415cd85f]
stable/6.18: [4dc6a52347166235d583a0293dbf4e467169f7d8]
stable/7.3: [a8cf8b74375c82926fc01d10f55b258316a755ae]

CVE-2026-157701: iomap: only poll direct I/O that is a single bio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157701

Introduced by commit 9650b45 ("block: ignore RWF_HIPRI hint for sync
dio") in v5.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c71970a5af4a3fb8fb233a802215dc6da023663b]
stable/6.18: [f4179761b7827d3fd1157a04a172bde68bbbe34a]
stable/7.3: [985f1aedb33a251c562c1e24565f45fd6b5d15f6]

CVE-2026-157702: ARM: 9530/1: amba: Fix race condition during DMA
configure at IOMMU probe time

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157702

Introduced by commit bcb81ac ("iommu: Get DT/ACPI parsing into the
proper probe path") in v6.15-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eacb8a14086e8f0bfd818954ccc876e1058344ca]
stable/6.18: [bc9578c0ba55b591d140f9e40705d3355eedf1d6]
stable/7.3: [5154706222ec1d2e71fa4353ac408498df625256]

CVE-2026-157703: nospec: hide the resulting array index mask from the
compiler too

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157703

Introduced by commit f380420 ("array_index_nospec: Sanitize
speculative array de-references") in v4.16-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [d36794e015336c3d3a3778e05a34d58dc3a0ebf6]
stable/6.18: [6ddb1652f09aa0e7d2492516763875d85d7ff8d5]
stable/7.3: [45a6916435793cb0d753a17dfc036a644633d17a]

CVE-2026-157704: drm/xe/guc: Restore TDR timeout when resubmitting
jobs after GT reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157704

Introduced by commit dd08ebf ("drm/xe: Introduce a new DRM driver for
Intel GPUs") in v6.8-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ddb375d2ea5fd9f4bc5ebc998a4b1372354bc8e6]
stable/7.3: [ff1286e9ad42597ec0ef35abbbae9531af4b49ac]

CVE-2026-157705: tipc: fix memory leak in tipc_node_xmit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157705

Introduced by commit af9b028 ("tipc: make media xmit call outside node
spinlock context") in v4.3-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f1dc90163e7e78033f1b37a8a331f4c98a42c829]
stable/6.18: [1eb0cb8abb1163edfadb697650dd17fcfd87ba99]
stable/7.3: [384f806ed75b40463b41ab9ba99fbc303ed415fe]

CVE-2026-157706: tcp: fall back to a copy at the folio refcount limit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157706

Introduced by commit 7cdb667 ("net: skbuff: limit folio refcount when
splicing pages into skbs") in v7.4-rc6.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6 stable/7.3

Fixed status
mainline: [165445225ae26ecacad0f43845006d4ac35f57ab]
stable/6.18: [f10409679b46997dd7fed459a85d042743c0e317]
stable/7.3: [d9e0c11220b3411f226a412b3d031027892ae04a]

CVE-2026-157707: tcp: fix divide by zero in tcp_rcvbuf_grow()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157707

Introduced by commit c3916ad ("tcp: smoother receiver autotuning") in v4.16-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [484e57d2728ce26614e362891e2567e84245eab3]
stable/7.3: [f2b9b32c5fbe7e0d91ee7a2731710ae2f1e37fa9]

CVE-2026-157708: veth: wait for in-flight XDP before unregistering rxq
with GRO on

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157708

Introduced by commit d3256ef ("veth: allow enabling NAPI even without
XDP") in v5.13-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [41c6ccdec670217047a390d35c2c86289a7cb470]
stable/6.18: [0fa8f19c3ee25520b81dc083e3fe3d2b268f253e]
stable/7.3: [22a610d8f86b1d87e768fd8b8a05fd4ab2f437e8]

CVE-2026-157709: drm/vkms: widen the packed pixel offset to size_t

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157709

Introduced by commit d6dc39e ("drm/vkms: Update pixels accessor to
support packed and multi-plane formats.") in v6.14-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d5e920f93daaafb80aa52a2b915e7c722705de71]
stable/6.18: [bba834a25d531ca039cc9bfdefb339fefcc25a31]
stable/7.3: [6ea19c53e5c8585a44caa84ab0c78de9c3333d9f]

CVE-2026-157710: bnxt_en: Return XDP_TX fragments when freeing a TX ring

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157710

Introduced by commit fe96d71 ("bnxt_en: Extend queue stop/start for TX
rings") in v6.15-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a892330932e9f21e64ffa9a84507953138048d1]
stable/6.18: [74ed78f2deb2339a93e3da6d100a4e7fcab5df26]
stable/7.3: [5866898c662fe7ee66b0a88da8980c920319f502]

CVE-2026-157711: bnxt_en: Restart queues without unused AGG rings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157711

Introduced by commit 2d694c2 ("bnxt_en: implement
netdev_queue_mgmt_ops") in v6.11-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8495ec1e29dd8588ba17a74bc37b1b683b1005f3]
stable/6.18: [c7b42f1383ffca2fd29471018f88f8ac950cbeca]
stable/7.3: [89966c13801bd0a0affc52dbae5f45e0e6c9bc22]

CVE-2026-157712: bnxt_en: Do not reset BQL of TX queue 0 when stopping
an XDP ring

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157712

Introduced by commit fe96d71 ("bnxt_en: Extend queue stop/start for TX
rings") in v6.15-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1b038973466e43c1ef44a9bd9ffc7543c4d5c86c]
stable/6.18: [1c79886da691abeb39a8da97b860bd47b214c5e3]
stable/7.3: [602fcd416d6850a10a6f3c7e22075fb255926948]

CVE-2026-157713: vlan: Inherit rx_uses_md_dst in the MACsec offload ops

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157713

Introduced by commit 475747a ("macsec: Enable devices to advertise
whether they update sk_buff md_dst during offloads") in v6.9-rc6.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [11c49aab69561fecbf7640c5e0bd6c5d74f5fa84]
stable/6.18: [9cf8284d8d71bc26745b129e267e769f2a027d39]
stable/7.3: [2dd4cf5471db0b141b42f3955126ee1f0de75fb5]

CVE-2026-157714: net/sched: protect indev name lookup with RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157714

Introduced by commit 9214919 ("net: sched: flower: set unlocked flag
for flower proto ops") in v5.2-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8781069abd894082f13ec5e17aafd776347b52f2]
stable/6.18: [69e2e5cfe92fe380bee2d07c902cbfeec6c89ba5]
stable/7.3: [3f143bc94d04c46b694a635d4cb40c8044f90154]

CVE-2026-157715: net: bgmac: fix RX frame length check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157715

Introduced by commit 6a6c708 ("bgmac: add check for oversized
packets") in v4.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4d02c5edb1218ccb97c886b0ba2034689c677dc]
stable/6.18: [c001ac588d72a843c52e4119df0121a246a96b06]
stable/7.3: [3b9bbc2f8a8c5ab3719c045545a695899646f4ef]

CVE-2026-157716: tun: clamp zero-copy copylen to remaining payload length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157716

Introduced by commit 0690899 ("tun: experimental zero copy tx
support") in v3.6-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c7f57e5376f3dd412582a16bd5354a57092b54c]
stable/6.18: [2b1f36b8bcdc0210df9011460ae5fec5263c4596]
stable/7.3: [e4e96c6a5387d370b4be7cb4e8ca48f73fa7563d]

CVE-2026-157717: tap: clamp zero-copy copylen to remaining payload length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157717

Introduced by commit 97bc363 ("macvtap: macvtapTX zero-copy support")
in v3.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8803d4874ac87bc98e5fd14392d472841c4507f]
stable/6.18: [6c70a4a689c2cb3e4f1598f5182b9ad1b0fefcba]
stable/7.3: [b746c02da7bbf949c581819ea670224b59dce6d4]

CVE-2026-157718: net: tun_vnet: validate hdr_len after skipping header padding

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157718

Introduced by commit 2506251 ("tun: Decouple vnet handling") in v6.15-rc1.
Introduced by commit 6a53fc5 ("tap: Use tun's vnet-related code") in v6.15-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7ab556c66734f2f6c5cc0b67f214d4729990bb70]
stable/6.18: [203da54edf3929f56bf43bcafca6e0afc5a3863a]
stable/7.3: [6ef4dad41e1f3e58de3d314b08f249acb321cca3]

CVE-2026-157719: gpio: uniphier: Use raw spinlock for register updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157719

Introduced by commit dbe776c ("gpio: uniphier: add UniPhier GPIO
controller driver") in v4.15-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [27791b886049fc664dc2cb1cd517807f0895450b]
stable/6.18: [cb3874e5c0cd70a556b78d252efa99b8e4af4418]
stable/7.3: [44f29b483f88fca8cd81d308689459cceb5c8e11]

CVE-2026-157720: net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157720

Introduced by commit 2dc334f ("splice, net: Use
sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()") in v6.5-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a219d9ce3b857f5ee15fd9c410213d24e78a56e4]
stable/6.18: [df1b23ea4da8533ae437c715d526b63e65f3a029]
stable/7.3: [e34f30ab41daa742ead97449d2885770200738e0]

CVE-2026-157721: octeontx2-af: cn20k: fix X2 rule in X4 slot matching
all traffic

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157721

Introduced by commit 9000cad ("octeontx2-af: npc: cn20k: Allocate MCAM
entry for flow installation") in v7.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [888dd019ce958f2257393b3bbfd7080c828db621]
stable/7.3: [110c482d2cae7a798ef83a9205c497282b0a0950]

CVE-2026-157722: veth: order rx_notify_masked store in the veth_poll()
re-arm path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157722

Introduced by commit 68468d8 ("veth: fix races around
rq->rx_notify_masked") in v5.17-rc4.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt

Fixed status
mainline: [d8dc2869c0cbddfbe77fe28487601a769fe7f1cc]
stable/6.18: [b12d18d96bdb7f0eaf7b8749b359a0207598739e]
stable/7.3: [83d8e4d4ef5e04d0a6398fd6a9fe1a7a9d16809c]

CVE-2026-157723: veth: order rx_notify_masked store before __napi_schedule()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157723

Introduced by commit 68468d8 ("veth: fix races around
rq->rx_notify_masked") in v5.17-rc4.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt

Fixed status
mainline: [3eebbf8fa9964c7d1c197d62f6610ed6309dcbbe]
stable/6.18: [c630f8b291769353b4723dcad7d4950f89f12af0]
stable/7.3: [c01e60746fe5682f6cb51fc214eb7fcf20232390]

CVE-2026-157724: net/sched: taprio: fix race between taprio_change()
and advance_sched()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157724

Introduced by commit a3d43c0 ("taprio: Add support adding an admin
schedule") in v5.2-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1bb44bc0dbf27e547fef6f82834ec8d56df5073f]
stable/6.18: [df4b0c3ee2ec62c5fe792f2572746851f7374635]
stable/7.3: [7a4a90473f6326e292cbff4c0baecfe19f970890]

CVE-2026-157725: tun: disallow CAIF and InfiniBand link types in TUNSETLINK

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157725

Introduced by commit ff4cc3a ("[TUNTAP]: Allow setting the linktype of
the tap device from userspace") in v2.6.14-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f6e87caf0e30920d7397d6ce5792629e8cf3684b]
stable/6.18: [2c6a9e943e85cad366e00486e26f6d1142f4b23f]
stable/7.3: [a7abf162ae75d4a0fcdb60ffdb29e543a2005832]

CVE-2026-157726: tls: fix length underflow in tls_enc_record()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157726

Introduced by commit e8f6979 ("net/tls: Add generic NIC offload
infrastructure") in v4.18-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4ad0bfe9eb2d89fe40f23ab09fa4d3a7d85810b3]
stable/6.18: [9f1de2f2c52408c7f013d59cdec9faccd55b51c9]
stable/7.3: [be2cd55f68934fc1d63f7d080bbd71231ba66c02]

CVE-2026-157727: kernfs: fix a race on the count of mmapped files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157727

Introduced by commit bdb2fd7 ("kernfs: Skip kernfs_drain_open_files()
more aggressively") in v6.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [98ef9df1c031b231e7ac141de8385af59f448d59]
stable/6.18: [0f61a3a107436193991f753c72276fea904a1d29]
stable/7.3: [03bc335c81e53a7be019ca6d05b4d26e330b5374]

CVE-2026-157728: tracing: Fix double free of event probe data on
registration failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157728

Introduced by commit 8d70725 ("ftrace: If the hash for a probe fails
to update then free what was initialized") in v4.12-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db29e94eb11396e6981f442777241dc66f65bfe2]
stable/6.18: [2f0f0311a2c79a6cfac17c0327aab4085409fb1b]
stable/7.3: [494d76beec0432af833a05975539fd14a34fd87c]

CVE-2026-157729: block: drop the claim on a rejected write open by path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157729

Introduced by commit f3a6088 ("bdev: open block device as files") in v6.9-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9645b27aa1f24d7448a20e5512c46bfcb88da0c0]
stable/6.18: [260f9aac10598e9250cbb7a59ea31ca0f04aed94]
stable/7.3: [33d207edd2323ec1cee3de0659f5150151d0a366]

CVE-2026-157730: tsacct: don't read the leader of a reaped thread

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157730

Introduced by commit 0e0af57 ("taskstats: version 12 with thread group
and exe info") in v5.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e433a92d8656b827793a5c8ae06d9115e118abda]
stable/6.18: [3b1177c7693b319064a8f62bacc899669aedbf30]
stable/7.3: [e3215bb0e2978ecda71448125c2db84d1b091ebe]

CVE-2026-157731: fs: order the i_readcount increment before the
break_lease() check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157731

Introduced by commit 087adb4 ("vfs: dodge smp_mb in break_lease and
break_deleg in the common case") in v6.12-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8412bb8e2667d4d8a6d85331ea77beb38042582d]
stable/6.18: [8119465d3913935699f2ef977e76b9f7f5a503df]
stable/7.3: [528e40070e916c80425f86344f1ef7dda1cabc18]

CVE-2026-157732: fs/ntfs3: fix double ni_unlock() in ntfs_readdir()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157732

Introduced by commit 7a5aa6c ("ntfs3: release ni_lock before dir_emit
in ntfs_readdir to fix deadlocks") in v7.4-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
stable/7.3

Fixed status
mainline: [3bbf289036b5960070e4d82d0a2685291df14e8a]
stable/7.3: [81bbbfa822ce333c6888603273ac0bf4be9d1025]

CVE-2026-157733: kernfs: don't take a failed id allocation for a wrap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157733

Introduced by commit e23f568 ("kernfs: fix ino wrap-around detection")
in v5.5-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [fd2bb2e50a0684df2df39ae0c151d60383c415b1]
stable/6.18: [3d0a2bc1de3e92a33301056f110538e2426b0864]
stable/7.3: [ff6e50f352e46b68f090da2ac547a7bdc908d5bd]

CVE-2026-157734: kernfs: RCU free a new node that was already in the idr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157734

Introduced by commit 4207b55 ("kernfs: RCU protect kernfs_nodes and
avoid kernfs_idr_lock in kernfs_find_and_get_node_by_id()") in
v6.9-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [2204ee09145af1f787c4182b1fc88cdc8693e007]
stable/7.3: [96206d3a6a40ba39ba7cd570983b29bb09985375]

CVE-2026-157735: kernfs: deactivate a new node before publishing its id

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157735

Introduced by commit c254917 ("kernfs: Add KERNFS_REMOVING flags") in v6.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [868e8aec9a0658d8f0e466a81bddfdc5ea4aafa0]
stable/6.18: [8b4997adccdbb002ebbf6e359294d62aaf3603e6]
stable/7.3: [453dc9224b97950de8546c2586bc39ffa8f161a7]

CVE-2026-157736: perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157736

Introduced by commit 629eb70 ("perf/x86/intel/uncore: Fix memory leaks
on allocation failures") in v4.14-rc5.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5be101d64ca8a26a1f513e2f449a9c9fdcfa6750]
stable/6.18: [fa51443cca8f32dcec3a153254078af1a632ebca]
stable/7.3: [963829005898a1215cf92b7d48fc5bfad95c954e]

CVE-2026-157737: tcp: Fix MTU probe with zerocopy or devmem skb.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157737

Introduced by commit bd61848 ("net: devmem: Implement TX path") in v6.16-rc1.
Introduced by commit 7360132 ("tcp: let tcp_mtu_probe() build headless
packets") in v6.5-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ba85acbb5775fcb30fc9d4bb864355988ae241a]
stable/6.18: [023cee1a7e4c5ea50d78bb126068664c1c9c19cc]
stable/7.3: [b11d5405c141994b05c17fb6f5d8fa7233d28060]

CVE-2026-157738: tcp: Use icsk_bind_hash->l3mdev in
__inet_bhash2_update_saddr() and __inet_inherit_port().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157738

Introduced by commit 28044fc ("net: Add a bhash2 table hashed by port
and address") in v6.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c104c8e6afc39691823f37d5f4ab3fd6fa5a7b9b]
stable/6.18: [e2bdef2901fd9a9baf67a318e98898a5e280a45d]
stable/7.3: [4f25b223e0b087b8997cec87fcf9ec13719fde66]

CVE-2026-157739: tcp: Don't allow changing l3mdev between bind() and listen().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157739

Introduced by commit 3c82a21 ("net: allow binding socket in a VRF when
there's an unbound socket") in v5.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3626f6e1464838c66f61f3d731fe72a50c686a6c]
stable/6.18: [9bb2d25a5f1cb203b597f5fafca1f1e44a54fba1]
stable/7.3: [9f90a198d86f3da8a0e3529650de4115478e0221]

CVE-2026-157740: intel: Copy the exact length of XSk packets to skbs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157740

Introduced by commit 6dba295 ("i40e: respect metadata on XSK Rx to
skb") in v5.18-rc1.
Introduced by commit f322a62 ("ixgbe: respect metadata on XSK Rx to
skb") in v5.18-rc1.
Introduced by commit f9e61d3 ("igc: don't reserve excessive
XDP_PACKET_HEADROOM on XSK Rx to skb") in v5.18-rc1.
Introduced by commit 2c61960 ("igb: Add AF_XDP zero-copy Rx support")
in v6.14-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [8bf94d7d39792299d68fe6ef82ccb005202fbea8]
stable/6.18: [41ca5069c36b113da6795806372741188acc93d6]
stable/7.3: [472ef0b335efd72699db15956fb221e8713c1513]

CVE-2026-157741: xdp: Size zero-copy skbs from the data, not the frame size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157741

Introduced by commit 560d958 ("xsk: add generic XSk &xdp_buff -> skb
conversion") in v6.14-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [23a1fa73d5addd61a8d2808e9ab77388ec0ac281]
stable/6.18: [f5d2ceef921758c12d27c5d3ba11dc3fe323862b]
stable/7.3: [5648546e885b347f940cc779344ff1766ca69d28]

CVE-2026-157742: PCI: dwc: Fix uninitialized pre_pos in
dw_pcie_remove_ext_capability()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157742

Introduced by commit 0183562 ("PCI: dwc: Add new APIs to remove
standard and extended Capability") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [9888b5f7401546695692cc1f5120385941c67e36]
stable/6.18: [74f4187f9c12d770f56f45ce2395af4caa463bcd]
stable/7.3: [d66881dc242d3164d9134dc75267aa14a42d3d3e]

CVE-2026-157743: drm/i915/perf: Remove sysfs group on OA config
idr_alloc() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157743

Introduced by commit f89823c ("drm/i915/perf: Implement
I915_PERF_ADD/REMOVE_CONFIG interface") in v4.14-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cdf370cd9feb6407fd05af9b7161e6c931d3ba8d]
stable/6.18: [d5437f5b50191df3076b517705c4a2408f6fcea1]
stable/7.3: [a2c43526080e3b3aa08a79ccfac0612b26a480c1]

CVE-2026-157744: drm/i915/perf: Enable the stream before installing its fd

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157744

Introduced by commit 2db609c ("drm/i915/perf: Replace gt->perf.lock
with stream->lock for file ops") in v6.2-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [164ea2714c8ce1b9c773866141d46ac2dede0f98]
stable/6.18: [7f901ab77ef09365ac91a60a2d10a1719702299a]
stable/7.3: [ed0067a97c8c336061c5db1c347ceb35a4cb8d4e]

CVE-2026-157745: gpio: mvebu: restore line configuration in the noirq phase

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157745

Introduced by commit b67e64d ("gpio: mvebu: add wake-up interrupt
support") in v7.3-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e0d172b4130a0738d3bb78d6c9e4f3894051255a]
stable/7.3: [fcf8b75b07e530897d0f65d296abee994ed8d788]

CVE-2026-157746: accel/qaic: hold dma_resv lock when mapping imported buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157746

Introduced by commit ff13be8 ("accel/qaic: Add datapath") in v6.4-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e517da1a6753d9d03fa620d5b22d82c1c5db497]
stable/6.18: [8f7bd83b4ba419afd6392597bc54cdf7a4dd287e]
stable/7.3: [b7c7bd5898b8abfa05777577e1b64756a43aa74c]

CVE-2026-157747: macvlan: reset conntrack on broadcast delivery

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157747

Introduced by commit b57dc7c ("net/sched: Introduce action ct") in v5.3-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [035e8551018552be3eb2fd78c886a0f09d24363e]
stable/6.18: [1c029ac576e4e16b0f81a403f83849060e8af8f5]
stable/7.3: [f26badbedc964e112890c8f323031b9f1548f1f1]

CVE-2026-157748: ASoC: fsl_sai: Enter cache-only mode before disabling clocks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157748

Introduced by commit 2277e7e ("ASoC: fsl_sai: Don't use
devm_regmap_init_mmio_clk") in v5.13-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c187bb58a2ca5e15b9fa53c96d066958477224cf]
stable/6.18: [56e19491f48395c8681514baa9f346150ee69816]
stable/7.3: [463172964354622daddad07301c89e8becc9bb22]

CVE-2026-157749: vfio/ccw: Flush notoper_work before returning from reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157749

Introduced by commit 0c11f61 ("s390/vfio_ccw: Move cp cleanup out of
not operational") in v7.2-rc7.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [4f4cc34b3d23f1c1c92ac062de6a0a6ee919d63c]
stable/6.18: [6f201395398b554f7029b7d23641f4f6b0cbcdd3]
stable/7.3: [c642599d22b91bef8bef6a0b399d5e97ca830f91]

CVE-2026-157750: idpf: release PTP before freeing vports on the init
task error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157750

Introduced by commit 1a49cf8 ("idpf: add Tx timestamp flows") in v6.16-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2d63b57b3d829555ae8f91c97364069d4a5d067a]
stable/6.18: [199623f3220b189de6c55de7f421431f693dbbfa]
stable/7.3: [055c0a139ea36a2e7664fbd58bf903e5f6a671bd]

CVE-2026-157751: idpf: fix use-after-free in the PTP auxiliary worker

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157751

Introduced by commit 494565a ("idpf: add support for Rx timestamping")
in v6.16-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a190340ae1fb379b6ff34d9501ead9316e8b9022]
stable/7.3: [c0df99af1280a34354611ff5313edc9b78b2dfd5]

CVE-2026-157752: idpf: Fix vport IRQ name leak on request failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157752

Introduced by commit d4d5587 ("idpf: initialize interrupts and enable
vport") in v6.7-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [968c6a5a7d832ded607e56632f7e6cc101c6e142]
stable/6.18: [7cc3ce87f9a493e97f28d7b5477789d7b59ec00e]
stable/7.3: [d25bd279d48ecebb7619920deaec367de3cddb99]

CVE-2026-157753: drm/exynos: hdmi: free EDID on connector update failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157753

Introduced by commit f6e4f57 ("drm/exynos: hdmi: convert to struct
drm_edid") in v6.13-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0b887e0fb612359240b8eaa39691543934c7bb73]
stable/6.18: [7415dae65bd4b98c22ebf419a9f435956ccec5ea]
stable/7.3: [2c7b1180ef47a2b5fa1438e36d02dde0a1e50ebf]

CVE-2026-157754: KVM: s390: Fix NULL ptr dereferences in case of gisa race

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157754

Introduced by commit ee6a569 ("KVM: s390: pv: make use of ultravisor
AIV support") in v5.18-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3e8d4c1f0354b759557c782f35eb410fc442fef0]
stable/7.3: [31d71b7f837720c1a5586b0ded8eea84b695fb9f]

CVE-2026-157755: KVM: s390: vsie: Drop shadow gmaps when a memslot is
deleted or moved

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157755

Introduced by commit e38c884 ("KVM: s390: Switch to new gmap") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7cb86c0b112283708100a53a900e3955ab36a419]
stable/7.3: [ae87b6bf373b6b6104e24e9307c30aaee319a1b6]

CVE-2026-157756: KVM: s390: Properly adjust page size before calling
_gmap_link()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157756

Introduced by commit 4204067 ("KVM: s390: Add alignment checks for
hugepages") in v7.1-rc1.
Introduced by commit a2c17f9 ("KVM: s390: New gmap code") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2259446123d1760de050061536385de9cf71975c]
stable/7.3: [f983aecda8b3e19a6511df70185eb50e5aea27c8]

CVE-2026-157757: KVM: s390: Fix soft-dirty handling in _gmap_link()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157757

Introduced by commit 94fd9b1 ("KVM: s390: KVM page table management
functions: lifecycle management") in v7.0-rc1.
Introduced by commit 45921d0 ("KVM: s390: Fix gmap_link()") in v7.0-rc6.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1809605fc3ffbd8cbad2346562bfd9d14ea85dcf]
stable/7.3: [55cd0917df238aeb639d77b225b1f05a849fe4ed]

CVE-2026-157758: KVM: s390: Fix race in gmap_clear_young_pte()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157758

Introduced by commit a2c17f9 ("KVM: s390: New gmap code") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ef02de98f5bb5336a4fa46a765ebb17fb8931d7b]
stable/7.3: [afbe14be77e47ca14a1d783e312842645a54faa1]

CVE-2026-157759: KVM: s390: Fix race in _do_shadow_crste()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157759

Introduced by commit e38c884 ("KVM: s390: Switch to new gmap") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [03d33eaa45fcb7242ab2ac50e285d0009f881538]
stable/7.3: [8fbed05fbaa026403bad66d71ebf9fef8764879b]

CVE-2026-157760: KVM: s390: Fix potential leak in kvm_s390_get_io_int()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157760

Introduced by commit 4b35f65 ("KVM: s390: make kvm_s390_get_io_int()
aware of GISA") in v4.16-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a6cc7c2a5f0a9e0a0e9d584ff5b4b7f760b112f5]
stable/7.3: [2093394ead5f9ec29ea6cb906a5a8bd266a7747b]

CVE-2026-157761: KVM: s390: Fix dat_split_crste()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157761

Introduced by commit 2db149a ("KVM: s390: KVM page table management
functions: walks") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e8d4225187a4798d0da90480329396df5b401a0]
stable/7.3: [f084b26742d8d13d03b02c78705736d4e892980e]

CVE-2026-157762: KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157762

Introduced by commit 2db149a ("KVM: s390: KVM page table management
functions: walks") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa5c453abf9f4c3c9a76d832b87d303c65defb67]
stable/7.3: [ce8ce0c2fac9b38d0c0458a76663982d116c1a0f]

CVE-2026-157763: KVM: s390: Fix _crste_fc1()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157763

Introduced by commit 5a74e3d ("KVM: s390: KVM-specific bitfields and
helper functions") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ea86379ba4e8953a9361802903da2658b2c81825]
stable/7.3: [c3c16c1252d77b115bc28e8016155d68e65210de]

CVE-2026-157764: KVM: s390: Fix *_test_and_clear_softdirty() functions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157764

Introduced by commit a2c17f9 ("KVM: s390: New gmap code") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [791a1cf03207e97a53212e719f4298f528017495]
stable/7.3: [0f35f2b0a417d1c0193d7b24b248f45f868db7d8]

CVE-2026-157765: KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157765

Introduced by commit 477e89c ("KVM: arm64: nv: Add basic emulation of
AT S1E{0,1}{R,W}") in v6.12-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [838cc55b3c647bec9f604ab72e770d44db26bf18]
stable/7.3: [65a84a70fb9909bcc82c399b9704790c0f549062]

CVE-2026-157766: KVM: arm64: nv: Fix AT emulation for TCR2_EL1

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157766

Introduced by commit 477e89c ("KVM: arm64: nv: Add basic emulation of
AT S1E{0,1}{R,W}") in v6.12-rc1.
Introduced by commit 23e7a34 ("KVM: arm64: Add AT fast-path support
for S1PIE") in v6.13-rc1.
Introduced by commit 846c993 ("KVM: arm64: Add POE save/restore for AT
emulation fast-path") in v6.13-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f888858a9b6a1409ee56ee2fc5c9aaa7023f7755]
stable/6.18: [cf5d95bd7ad6bfd404ad33809bf71c65089789d5]
stable/7.3: [e5a14ce50133087efba526c75a8f07e1a301ab95]

CVE-2026-157767: KVM: arm64: nv: Reset MMIO state when committing a
nested exception

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157767

Introduced by commit 9aba641 ("KVM: arm64: nv: Respect exception
routing rules for SEAs") in v6.17-rc1.
Introduced by commit 77ee70a ("KVM: arm64: nv: Honor SError exception
routing / masking") in v6.17-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [551e73d9e21ee2a6d045736246eafcd79b32d9c4]
stable/6.18: [df936e740dbb786c525b9ee4c82ba815c2b70755]
stable/7.3: [3690677f6020b293b50e8a62a191edb2491d588f]

CVE-2026-157768: KVM: arm64: Load no-access permissions when S1PIE or
S1POE is hidden

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157768

Introduced by commit 58627b7 ("KVM: arm64: Make PIR{,E0}_EL1 UNDEF if
S1PIE is not advertised to the guest") in v6.9-rc1.
Introduced by commit b86c9be ("KVM: arm64: Save/restore POE
registers") in v6.12-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5dad65aaafc66ecba797d09b6cbd05f48998b2ed]
stable/6.18: [889301e2c3c60b8d1f659da2c44de68005ab7fc3]
stable/7.3: [99e913ddad32c81e71dd21e5f9df07cf3d830bee]

CVE-2026-157769: KVM: arm64: Handle trapped reads of SCTLR2_EL2

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157769

Introduced by commit 81fbef1 ("KVM: arm64: Wire up SCTLR2_ELx sysreg
descriptors") in v6.17-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bafb0d70cc7982aff58fb78c08a5c69bf767c812]
stable/6.18: [dbef4c89bf6bf65c4e44ee89191f02b31cb34851]
stable/7.3: [00caf60574f185f0ab15af7346ed5959fb8a59aa]

CVE-2026-157770: KVM: arm64: Fix THP block mapping when the PMD level is folded

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157770

Introduced by commit 6f745f1 ("KVM: arm64: Convert user_mem_abort() to
generic page-table API") in v5.10-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb92b5981ae3c0c2ecea37c234c73d821cfff005]
stable/6.18: [8a64cec971d1359a7edf5d59149e4b69f2cc128b]
stable/7.3: [de87c9bc0069e86340bc5b867dd82a367d347af8]

CVE-2026-157771: KVM: arm64: Do not free split_page_cache in
kvm_arch_flush_shadow_all()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157771

Introduced by commit e7bf7a4 ("KVM: arm64: Split huge pages when dirty
logging is enabled") in v6.5-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [69d2d6dede2d6e424c58d74031a2680994374b73]
stable/6.18: [60ec8474d32a0f3564e529d79011f18e9665a821]
stable/7.3: [aa9e187249b7fa39f4585254d12018f042d09ca0]

CVE-2026-157772: KVM: x86: Cancel the HV timer when updating the divide count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157772

Introduced by commit c301b90 ("KVM: LAPIC: Apply change to TDCR right
away to the timer") in v4.15-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ea0a7cfb015be119b1ba9cf47ce30ca2509bbeb6]
stable/6.18: [073da78f4a4d78ee957688de666cba69bad2322b]
stable/7.3: [0de2775d8eabc4ffb6b344cc2d28e64d8a0945c7]

CVE-2026-157773: KVM: x86: Force one-shot if the guest puts the local
APIC timer into a reserved mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157773

Introduced by commit a3e06bb ("KVM: emulate lapic tsc deadline timer
for guest") in v3.2-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3392dfdf8658defd9b24e3e02930dbd8a5828b0c]
stable/6.18: [89c2b33e92a0dbe1af79f789fc46b5d165fa02a5]
stable/7.3: [90bfe056abdd539320d9548983bd24f7380564fd]

CVE-2026-157774: KVM: x86: Don't fall back to hrtimer when switching
from hrtimer to hv timer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157774

Introduced by commit a749e24 ("KVM: lapic: reorganize
restart_apic_timer") in v4.13-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b627ad50646383ca9305ca7b2e97bff6580ca448]
stable/6.18: [273bda90ec5709cab951111762692e73cb657756]
stable/7.3: [f4f432c3f5237c1e413764b4dca6d8d0c68e9bc1]

CVE-2026-157775: KVM: x86/mmu: Allocate shadow paging metadata under
slots_lock, not slots_arch_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157775

Introduced by commit d501f74 ("KVM: x86/mmu: Lazily allocate memslot
rmaps") in v5.14-rc1.
Introduced by commit deae4a1 ("KVM: x86: only allocate gfn_track when
necessary") in v5.16-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8d5fa9aed0d2d1f497331b827e0ce9f33436401]
stable/6.18: [aa3251b97c63cff12e3e6dcc397f76f008a41db6]
stable/7.3: [3a7b20a6d6364f18ae8b89b5e9152b7bc967e507]

CVE-2026-157776: ARM: 9527/1: nwfpe: use task_pt_regs() to find user registers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157776

Introduced by commit 18ed1c0 ("ARM: smp: Enable THREAD_INFO_IN_TASK")
in v5.16-rc1.
Introduced by commit 9c46929 ("ARM: implement THREAD_INFO_IN_TASK for
uniprocessor systems") in v5.18-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d2000735150e3eddc510075dec7b4e84d764fc76]
stable/6.18: [ba6b7659072a3c503b7d742bfaf0c4f4ac314d48]
stable/7.3: [bfc8c16aa2dd52cc42e20060dae15134d00e6673]

CVE-2026-157777: drm/amdkfd: reject KFD fd inherited across execve

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157777

According to the .vulnerable file, this bug was introduced by commit
0f899fd in v5.6-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e8a4c8ce53b52a870b92f100adc1bdb20a4e8982]
stable/7.3: [13e2524f6ed5cecb69b85e998a355501cc7a73aa]

CVE-2026-157778: drm/amdkfd: fix eviction of a secondary context used
after execve()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157778

Introduced by commit 18a6950 ("amdkfd: fence handler evict and restore
a kfd process by its context id") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d6f336b47c118a2b4d6f2bd36cafc6f9cd84e0da]
stable/7.3: [25db339afb048e42cd850656a3e4eb2e922b79d2]

CVE-2026-157779: drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157779

According to the .vulnerable file, this bug was introduced by commit
a789761 in v7.2-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [502c6cf900368d7bc394fc35706d4857c159d482]
stable/7.3: [69e317074c639bcf9364df0ba3a1be648cbaf11d]

CVE-2026-157780: drm/amdgpu: clear ring backup pointer on init failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157780

Introduced by commit 77cc0da ("drm/amdgpu: track ring state associated
with a fence") in v6.17-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae2f68e630bd66053222e7b3400ceed79586b381]
stable/6.18: [bd1ef89c0911539db6065153575c3a6e7bd3a980]
stable/7.3: [690e96d0073861a866501ea097f4e2db81e25e56]

CVE-2026-157781: drm/amd/display: Give an unallocated MST payload no
old time slots

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157781

According to the .vulnerable file, this bug was introduced by commit
5aa1dfc in v6.7-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ef5aea4d0185cc8ebb36613d4f28f6f36718cbb5]
stable/6.18: [75dc41c87daa510d116fe69364178602147e0a40]
stable/7.3: [64530ae5276a156eeb30af41a0ffeb1f44728bd7]

CVE-2026-157782: drm/amd/display: Bound the DMCUB tracebuffer debugfs
by its window

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157782

Introduced by commit 60ec1b5 ("drm/amd/display: Add DMUB tracebuffer
debugfs") in v5.7-rc1.
Introduced by commit 5a49817 ("drm/amd/display: Make DMCUB tracebuffer
debugfs chronological") in v6.14-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b788a0410e599a54d4b0a85bbb88be68a072fa6]
stable/6.18: [ac6e082a8b10005fc54858a74b3ce21268fcd712]
stable/7.3: [31cd7981cdb003c584edaf38f5582edb56af7fe4]

CVE-2026-157783: drm/nouveau/bar: order BAR2 WC writes before the
GSP-RM flush read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157783

Introduced by commit 4ffab70 ("drm/nouveau/bar: take the GSP-RM flush
pointer from the BAR2 io_mapping") in v7.4-rc4.
Introduced by commit 5bf0257 ("drm/nouveau/mmu/r535: initial support")
in v6.7-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
stable/7.3

Fixed status
mainline: [41f000256e9545e9a06aa412cc62e796953ce694]
stable/6.18: [3ede2ef33c8f86f6e57d776f5e94167cff46cae4]
stable/7.3: [337cfdbbec1139cc032977975b3b45e8bdc73437]

CVE-2026-157784: LoongArch: Handle faults when saving and restoring FTOP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157784

Introduced by commit bd3c579 ("LoongArch: Add Loongson Binary
Translation (LBT) extension support") in v6.6-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [acd053391ad1e6bd87d83c61b86b390ef9deb113]
stable/6.18: [ed011161e3b4c405cac9f58b3f8396658d6830e7]
stable/7.3: [d0a4dc429e12039ee0e87d49fdd4d2f3315d7938]

CVE-2026-157785: LoongArch: Fix return address offset in function graph tracing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157785

Introduced by commit dbe3ba3 ("LoongArch/ftrace: Add basic support")
in v6.2-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [664d65efc9f52410000ca62ee2394da5f8f8abe2]
stable/6.18: [52a35111a29e17253027c5ed3978dcab2e287490]
stable/7.3: [017248f8b99fe2bb8ab0b892039a85e457b7cceb]

CVE-2026-157786: LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157786

According to the .vulnerable file, this bug was introduced by commit
bd3c579 in v6.6-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5953ccb509c0118d78de4b41bd9f260964a8d698]
stable/6.18: [2c7a431b74481c6ea4657d132a7ccb84206b538c]
stable/7.3: [0c26e7a771540e4a9713c5dc63676f3b20eaa2cf]

CVE-2026-157787: LoongArch: Call fixup_exception() for unaligned accesses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157787

According to the .vulnerable file, this bug was introduced by commit
0603839 in v5.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b285a221cf1ec987e2e8eea12854cba40229898f]
stable/6.18: [b00153aa92d92a98faf51457aeadfc92c4ff6617]
stable/7.3: [b38882d13c42c6f091c0d80f9b2938e11269cf2a]

CVE-2026-157788: LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157788

Introduced by commit 5dc6155 ("LoongArch: Add BPF JIT support") in v6.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e5833fa31cb4aa3934cf89416ff8e285a9bd821]
stable/6.18: [e01ec6fecbc4136ed3acb566f5480706d39c6984]
stable/7.3: [b6b55f4cac4127ed8fe168ed673396ba4401ffd0]

CVE-2026-157789: LoongArch: Avoid livelock when saving sctx_info in signal frame

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157789

Introduced by commit b74baf4 ("LoongArch: Add signal handling
support") in v5.19-rc1.
Introduced by commit 6165002 ("LoongArch: Add vector extensions
support") in v6.5-rc1.
Introduced by commit bd3c579 ("LoongArch: Add Loongson Binary
Translation (LBT) extension support") in v6.6-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9c21493c183c3a7c948024ef34e64e29a2257157]
stable/6.18: [32f7326a16a59e6a84d164f05c59770201491f96]
stable/7.3: [385bb4cef48e5c6bb8f8dd1808cde085a3d8fd88]

CVE-2026-157790: pmdomain: imx8mp-blk-ctrl: fix suspend/resume order

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157790

Introduced by commit 556f5cf ("soc: imx: add i.MX8MP HSIO blk-ctrl")
in v5.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7185c1b07dc2441d2d8a659f224e27edca04d0d]
stable/6.18: [84c3d3f4918c319f0eef421add1e1eb632211485]
stable/7.3: [1daaa3e4a51b6836376af6f40861d508ee8f3d8b]

CVE-2026-157791: pmdomain: arm: Unregister SCPI domains on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157791

Introduced by commit 8bec433 ("firmware: scpi: add device power domain
support using genpd") in v4.8-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c352eff001cd970ba4e2510c52f16d7d94d849ab]
stable/6.18: [ada7f138afa00903d60635cff5c213799747eb30]
stable/7.3: [a76b49e37c3572b38ec9426c04b90f2fd9395caa]

CVE-2026-157792: pmdomain: actions: Fix potential stale domains on probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157792

Introduced by commit aa9f800 ("soc: actions: Add Owl SPS") in v4.13-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [321505360ca3e7628b7489b678a885e85bfa6282]
stable/6.18: [c31ede725812170b001e369dae0ed7b4b06c45ed]
stable/7.3: [b9eb51b6bcd31a29299b197598f13c6f23fafbc9]

CVE-2026-157793: pmdomain: ti: Unregister TI SCI power domains on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157793

Introduced by commit efa5c01 ("soc: ti: ti_sci_pm_domains: switch to
use multiple genpds instead of one") in v5.10-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c98b3663acd34ecda3c1e983932b43750d129be5]
stable/6.18: [fcaf73dab66e91cb08738a4c93ed6fc3be17f618]
stable/7.3: [a579981c24cd5c0943ce606646c48ac60f571012]

CVE-2026-157794: pmdomain: starfive: Fix potential stale domains on
probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157794

Introduced by commit 08b9a94 ("soc: starfive: Add StarFive JH71XX pmu
driver") in v6.3-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2af50f4fd55aeba8ae12239ae905a403521ebc2f]
stable/6.18: [9446f0ecf06b2771efe8ca08986c6cb2d1fb68b5]
stable/7.3: [ba65e2060dee7334be5e493e83b7172f8ae8430b]

CVE-2026-157795: mptcp: don't resend data acked without MPTCP opts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157795

Introduced by commit 119d51e ("mptcp: fallback when MPTCP opts are
dropped after 1st data") in v6.12-rc3.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [2bf5f1f400fa7dfd44ec1a0a6a966ce7c070960b]
stable/6.18: [e631f9de923ab39127566b417491f1f0985f9617]
stable/7.3: [e283e3a21604c06147bfffccc4c47767b7315851]

CVE-2026-157796: mptcp: stop resending data to a peer that fell back

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157796

Introduced by commit 119d51e ("mptcp: fallback when MPTCP opts are
dropped after 1st data") in v6.12-rc3.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [95c616c962fb8c342eff12a4be56ae7ec4eb61c1]
stable/6.18: [6bd85d63472f17a8fcdc14e299ea14785678dedf]
stable/7.3: [a660f07b9cfef0a689523559b7bfdeab2c203326]

CVE-2026-157797: mptcp: do not fallback while old data is in flight

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157797

Introduced by commit 1e39e5a ("mptcp: infinite mapping sending") in v5.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a153469511b7cfba829ba6bd3e3b20e1a2b02cf4]
stable/6.18: [d7f6afd807ba86dd359affff58d38007f0a2682c]
stable/7.3: [2d558599362457f39b98ec40c19be93ee88b3461]

CVE-2026-157798: mptcp: start close timeout on initial sf shutdown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157798

Introduced by commit 27e5ccc ("mptcp: fix dangling connection
hang-up") in v6.6-rc3.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [7ec9d7df2f8c3a027e4f2733007f796b31eec7ee]
stable/6.12: [2c52d4f792381d0f1bbb53368fe105f3ae090f7b]
stable/6.18: [151f7e22e3cd463c742542225d224192adc1060b]
stable/6.6: [113f895e073d2c37366738d53e73bb5025c23550]
stable/7.3: [9b38bceef06ffab3806ee81ddab446f1c4c4be58]

CVE-2026-157799: mptcp: drop non-MP_JOIN cookie ACKs on PM listeners

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157799

Introduced by commit 1729cf1 ("mptcp: create the listening socket for
new port") in v5.12-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7655122a008a496b160de6d422919bfc0dfe5295]
stable/6.18: [5ece30a24072ae2204713f6fd1ca2216ebb2674c]
stable/7.3: [a7f48817c68ca11ce50b7688c9662770377cf79d]

CVE-2026-157800: mptcp: close a subflow reset for a bad mapping

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157800

Introduced by commit 40947e1 ("mptcp: schedule worker when subflow is
closed") in v5.12-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [41cded202ca5568228236a121af8b3a2e3899565]
stable/6.1: [6f9ea58caa9fb303b8260e33ff7258b6eae083f7]
stable/6.12: [2a56b80cdb65b852de3d5d458e5a72a2508eb532]
stable/6.18: [0cbe949a80ecbed4f5eba64f53190c8549be3ebd]
stable/6.6: [e987c70ed948a108c6411b525c33cd5c495563b7]
stable/7.3: [a4b1f3d9be0ffc3a6daa806195574eeaf2656fa4]

CVE-2026-157801: mptcp: reset the subflow on abort after fallback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157801

Introduced by commit ae15506 ("mptcp: fix duplicate reset on
fastclose") in v6.18-rc7.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [595c602643cd282baf56f6790947ba7081000b4f]
stable/6.1: [61db06eeb40612dae774953a49a54411d4a74090]
stable/6.12: [5b083916ce74c0a8e0557b68990cb516e895988d]
stable/6.18: [4f31d7d2ad5fef044772cc8c0f45853201c86568]
stable/6.6: [8da89762a4be81a90a264df28d554ed19a4055ac]
stable/7.3: [776b0d54fb82d5cbf7271b84e46cbd69a505efd5]

CVE-2026-157802: mptcp: arm the rtx timer if a push leaves data behind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157802

Introduced by commit 2ea6190 ("mptcp: schedule rtx timer only after
pushing data") in v6.19-rc2.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [29a4a1f948e9b0e59f450c33523ab34e160b71b4]
stable/6.1: [ff6b3bb6b0d5c2e1865564bd4993c6b945bdfe70]
stable/6.12: [3c8ee0c7c34636a08c4623ee04dcca1bdbf483c1]
stable/6.18: [04d23ff321e8b91c2993cf74d75eaff1b3027b15]
stable/6.6: [451730e498eaa99ba65682a6e56fc31333b83e16]
stable/7.3: [d9bcdf981332404a75bce01dc60c24a6bdd66650]

CVE-2026-157803: vdpa/mlx5: Don't flush the workqueue under reslock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157803

Introduced by commit c384c24 ("vdpa/mlx5: Avoid losing link state
updates") in v6.4-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [13fabb4426578993ab4b1947c30f62549a249894]
stable/6.18: [f45a785968040a7cba8ecebb399d322513a26347]
stable/7.3: [4f30bf0df7510924123ecc8e3d73a06e6c03bf04]

CVE-2026-157804: vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157804

Introduced by commit ffb1aae ("vdpa/mlx5: Pre-create hardware VQs at
vdpa .dev_add time") in v6.11-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a26b96820b36e81688631374f94a7077dafc21c5]
stable/6.18: [26704da82187f0c0718e8b40304196b2bc23e1cf]
stable/7.3: [0eefa3621a08263ae03b9f86c8f6e8a204374c0c]

CVE-2026-157805: vdpa/mlx5: Bound the KLM count of the user MR

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157805

Introduced by commit 94abbcc ("vdpa/mlx5: Add shared memory
registration code") in v5.9-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ce544de43bf4fe732a9d45f1fbc98ef77b3a34a]
stable/6.18: [1157407290acf94ca7365c41bc93dc4f399f37fc]
stable/7.3: [74d3cb216ec961f9c2df0b5da3245beac34a99c7]

CVE-2026-157806: i2c: muxes: pca954x: free parent IRQ before
dismantling IRQ domain

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157806

Introduced by commit f211479 ("i2c: mux: pca954x: Add interrupt
controller support") in v4.11-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d4f750317ec2bee784c3ee64f598883b737ba622]
stable/6.18: [6b6f6665ccaec6113e5697eb3cc28400e5582d2b]
stable/7.3: [b6fd37598f9c9d20bd9080cb7e0a035ef98ce5d8]

CVE-2026-157807: i2c: mxs: terminate and unmap DMA before releasing
bounce buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157807

Introduced by commit 62885f5 ("MXS: Implement DMA support into
mxs-i2c") in v3.7-rc1.
Introduced by commit 5190417 ("i2c: mxs: ensure that DMA buffers are
safe for DMA") in v6.3-rc4.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [64d3fa5a315eb1cf3cfb6d8a6f2980e1dd82a927]
stable/6.18: [48886be181a6ff2bb94bf4d70b248c19f0b2b839]
stable/7.3: [395a155e861d091e47bc263a8f007c84a857e1cd]

CVE-2026-157808: i2c: mediatek: reset hardware before unmapping and
freeing DMA buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157808

Introduced by commit ce38815 ("I2C: mediatek: Add driver for MediaTek
I2C controller") in v4.2-rc1.
Introduced by commit fc66b39 ("i2c: mediatek: Use DMA safe buffers for
i2c transactions") in v4.20-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [a73c61c59bf9aa18dcc43b637fdad7f4b4b813e0]
stable/6.18: [eb4dd63ecf64d1a4f1b27cd5fb61dbe50d303a42]
stable/7.3: [53b71191e6f70afb56d568fba0d9e1484b9efbf4]

CVE-2026-157809: i2c: imx: do not carry the interrupt status over to
the next transfer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157809

Introduced by commit ce1a788 ("i2c: imx: add DMA support for freescale
i2c driver") in v3.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ddee1e5c8c392d6672604b098ab12f8a7f44316c]
stable/6.18: [621a4545303db837199dfebf12aa599bdf317ae2]
stable/7.3: [57fc49c9a1f4c41a87cd862b2366bf061de563b4]

CVE-2026-157810: s390/kprobes: Ignore exceptions from user space

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157810

Introduced by commit 2a0a5b2 ("s390/uprobes: architecture backend for
uprobes") in v3.18-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10d9c52ff957fbafe57b7991d6b20b83b3fe68ae]
stable/6.18: [9b472deed2a84d6b80fe2747914a5401561bd5bc]
stable/7.3: [c1fa7d5789c092376e3938dfddccaf11318dae95]

CVE-2026-157811: s390/probes: Blacklist functions to avoid recursion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157811

Introduced by commit 975fab1 ("s390/uprobes: common library for
kprobes and uprobes") in v3.18-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e50f9d9b004c8b20bf62edd92bda015fbe14258]
stable/6.18: [05c0d52575db50dabb92e46beba5c5a44f8bd4b5]
stable/7.3: [68a64a1f270e2148f703be31b06d6f5c3215a24f]

CVE-2026-157812: s390/tape: Cancel delayed work on device removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157812

Introduced by commit 4111796 ("[PATCH] s390: channel tape fixes") in
v2.6.13-rc4.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba86e97e95bef022fc3a63a1abfed6c4d7599dac]
stable/6.18: [065ec67a89818d8e2a05123569c90134c9fe3309]
stable/7.3: [616354720f5793f838272fb6d5e9ede669f5d726]

CVE-2026-157813: firewire: ohci: Cancel isochronous work before freeing context

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157813

Introduced by commit 5390813 ("firewire: ohci: operate IT/IR events in
sleepable work process instead of tasklet softIRQ") in v6.12-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8d1019d3c3b8f81d620a64e2f7d0e7a24ceb6b42]
stable/6.18: [7b49953381a3e52fba1a4be2acfe3bde874b53d9]
stable/7.3: [4dd2217d62c44a0b4e1e30aca24a6ba9b6e316b2]

CVE-2026-157814: Revert "i2c: virtio: Avoid hang by using
interruptible completion wait"

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157814

Introduced by commit a663b3c ("i2c: virtio: Avoid hang by using
interruptible completion wait") in v6.16.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [b707db9a2cb2c808f7012ad068941184eb4383e0]
stable/6.1: [21b19a5ac2ce6b2f28c39a5ea0464186ef884913]
stable/6.12: [7563fc79c4790a5ea5047ecc8b824a337bc246e3]
stable/6.18: [6f0df7e968af34ee825cd7c23a72a10c532d4c2f]
stable/6.6: [a037071edf42a46595441677ecf1b6ba303ffac2]
stable/7.3: [cf27bb966ff1789032e272384726ee229b404539]

CVE-2026-157815: watchdog: dw_wdt: Guard shared IRQ handler during
system suspend and resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157815

Introduced by commit 46a1946 ("watchdog: dw_wdt: Add pre-timeouts
support") in v5.9-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dbece9ccb781cf8414d41c04046ff3cf367ad5d5]
stable/6.18: [8bc2070ffc9eded3a44182de041bccd55eff15d6]
stable/7.3: [79093eb635305f512b51ebf5fd87b49ab3afd3e2]

CVE-2026-157816: watchdog: dw_wdt: manage reset line during system
suspend/resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157816

According to the .vulnerable file, this bug was introduced by commit
65a3b69 in v4.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7985dcee602df5b97c75362dbab24d3746f2f3ef]
stable/6.18: [30d08bf30c941e2d5ed0ffa7ca629dc7babcb138]
stable/7.3: [4f4432c47a19f6a3ffe0a86f42e0b2a969f216a1]

CVE-2026-157817: virtiofs: fix forget leak on submount unmount

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157817

Introduced by commit c4d361f ("fuse: share lookup state between
submount and its parent") in v6.7-rc6.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [19b83abcff62ebe2e32d8c1ff512ceabf7fafbe7]
stable/7.3: [d6ad420e9c05981ecddff8226a8d9dc70ed80e1a]

CVE-2026-157818: virtiofs: fix DAX range leak on unmount

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157818

Introduced by commit c2d0ad0 ("virtiofs: implement dax read/write
operations") in v5.10-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af26326fe13156b7352d6fb31300322703f7d276]
stable/6.18: [ba01203a31687c09a387bbb03f39d782a28084e5]
stable/7.3: [fedda84fc83adb5c446f0b9054f5f9fb3ac4155c]

CVE-2026-157819: nvmem: retain the provider node until device release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157819

Introduced by commit 1333a67 ("nvmem: core: allow specifying of_node")
in v5.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ac1ad9f9554c88ddfddb29f268387a4314575f9]
stable/6.18: [c4788ad3c2017e13f31569331996a732810dcb82]
stable/7.3: [e0ffdcce139c837b1614320cca3d7924b516cd1b]

CVE-2026-157820: misc: fastrpc: fix context leak and hang on
signal-interrupted invoke

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157820

Introduced by commit 387f625 ("misc: fastrpc: handle interrupted
contexts") in v5.5-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [28b1f55cba430c0a73e57bcff71cf1dabd511332]
stable/6.18: [d70612e028b7d960e6f869d031a6c7199ecb0456]
stable/7.3: [bbc173d0ed8fd5663fff60467cf495974aaeed88]

CVE-2026-157821: misc: fastrpc: fix init ordering race in rpmsg probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157821

Introduced by commit 965602e ("misc: fastrpc: separate fastrpc device
from channel context") in v5.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [3679721130657e2efd060b459e939cb070c375d3]
stable/7.3: [74eb0b0d46bcd60ebc63de28c8603dc8a82b7d29]

CVE-2026-157822: Bluetooth: hci_conn: Refuse new connections once
HCI_UP is cleared

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157822

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12-rc2.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [56abe5c17b4d7e3bdc83b9671549f407a7113ceb]
stable/6.18: [c58ca0849a89eb3767523e2b96584e437e9e7e64]
stable/7.3: [34683f7bb916e26d3b62431ed1c7ec2fd0abbc45]

CVE-2026-157823: sched_ext: Fix the stall watchdog testing and blaming
the wrong sched under bypass

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157823

Introduced by commit 2c91169 ("sched_ext: Blame the DSQ's owning
scheduler for a runnable stall") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [93b1512ca69fbe3da66bbd2bab76e9ed74277679]
stable/7.3: [bd0793f5e025ca6df88be10bd80bc09b0a2d8ce1]

CVE-2026-157824: sched_ext: Queue the kick_sync wait from set_next_task_scx()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157824

Introduced by commit 415cb19 ("sched_ext: Fix SCX_KICK_WAIT deadlock
by deferring wait to balance callback") in v7.0-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e2859566ffbc3a9f33308255114ccf167124e048]
stable/7.3: [7066781bd9eb8c2e9cebb6764582f4f1264ad392]

CVE-2026-157825: tun: reject iterators that are not user backed in
NAPI frags mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157825

Introduced by commit 90e33d4 ("tun: enable napi_gro_frags() for
TUN/TAP driver") in v4.15-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [892a4baa8285125e7463f40e462979e17063cdcc]
stable/6.1: [5d8ccd5f391b295b6b5f461137c51f930f817683]
stable/6.12: [7ec81991a63b2b7b7fe5b92949b489d033bf6b61]
stable/6.18: [7fddebd33df1b0b7a747efe3c42a1282e7afa2b1]
stable/6.6: [8ee9843bdb3a5fb985deb83a047fe3e17b9ab872]
stable/7.3: [c1e674d4d34875e136c11ec1b900b68de51c9a6c]

CVE-2026-157826: tcp: reset congestion-control state when the route
selects a new CA

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157826

Introduced by commit 8116441 ("net: tcp: add per route congestion
control") in v4.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3935b9d12fdc64bc09b683e6fc8a81f8f3efe717]
stable/6.1: [db022d5dbccbc9436100580a17f625740dfca5bb]
stable/6.12: [d5e62883e21ea2560ab83bbfb78784b4ec198c6d]
stable/6.18: [8ec8f6b0d13c355df7c7cd0c4c566831040e7524]
stable/6.6: [0e16068f439a071dcae99922b16d83d5583752b3]
stable/7.3: [c0260722e109290e472f34e138600be8c8d69943]

CVE-2026-157827: tcp: clear inherited congestion-control state for a
cloned child

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157827

Introduced by commit 8116441 ("net: tcp: add per route congestion
control") in v4.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb4241541b310b2f08c207a705e8aa6bc24b6194]
stable/6.1: [62f02e1052efc4561dbb0b2373d1fe8094aa2aa1]
stable/6.12: [7a6afb2aafac5b8a0480772a42043e58079ce48c]
stable/6.18: [567fad5a051978bd43b221c3473e991bbf9fb938]
stable/6.6: [f08a2e7f8a62baf1351cf1eb456648461bfc4a53]
stable/7.3: [e7fdc3c90fa97da45b8b4f02d12d7a407d3eae78]

CVE-2026-157828: splice: also clear FMODE_NOWAIT for io_uring splice
and sendfile

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157828

Introduced by commit afed627 ("pipe: set FMODE_NOWAIT on pipes") in v6.4-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af992e15b9c0696f8faf51e1dd5e6b3ee186de6a]
stable/6.18: [64a746f4e72cc3f3f43e514827ad4009e6e70dfb]
stable/7.3: [69637476da39befef610df7c2b44be674b406704]

CVE-2026-157829: splice: clamp an over-reported sendmsg result in
splice_to_socket()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157829

Introduced by commit 2dc334f ("splice, net: Use
sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()") in v6.5-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3b6bee7159cf66ac984c6e357780f2e3d2ff008b]
stable/6.18: [375a194054966c761a939df70ba65e4add55c946]
stable/7.3: [9caa08b7d4fb2b357119e9fe0ed6eb0254e8927f]

CVE-2026-157830: riscv: stacktrace: Fix NULL task pointer in
ftrace_graph_ret_addr()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157830

Introduced by commit ecbf894 ("riscv: Fix ftrace_graph_ret_addr() to
use the correct task pointer") in v7.2-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f6288ceeb7ead6bd9f528a9e4c7523ece423cd50]
stable/7.3: [b6080ae563b004c410095d958e4ed2615e6108b6]

CVE-2026-157831: vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157831

Introduced by commit d8945ec ("vdpa: Support transferring virtual
addressing during DMA mapping") in v5.15-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bce99a83cb7e1165a2020bf8afcd1ea375d0ebcf]
stable/6.18: [d2b9b1f7db5c447ff56ed75dedc6f28547200d6b]
stable/7.3: [fad99dd10b760431df5aaf9cadfe7b46e910c266]

CVE-2026-157832: net: x25: serialize route updates with device teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157832

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12-rc2.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45bacdddb52a72fa32f4e46eb00b5f4219c46d97]
stable/6.18: [a652efe9fc8fd7e6c08bea0c8c5539c55a2ee76b]
stable/7.3: [aae8c0d50456999c829775a18448e213685fb575]

CVE-2026-157833: net/sched: fix rate estimator use-after-free when
clearing NOLOCK

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157833

Introduced by commit 8a53e61 ("net: sched: when clearing NOLOCK, clear
TCQ_F_CPUSTATS, too") in v5.2-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [870e839194aea76533bed416cefc83355aaa0d39]
stable/6.1: [e9d8b76e0ea8971875ced9240b1c572114f390ad]
stable/6.12: [1551d168d477e0f36dcd46d0d1cfdd96fdc8179c]
stable/6.18: [5755671e66dee57b23d4e41b1915a4d4486df8ea]
stable/6.6: [ffb005801c8a3eb9f3d22900ea8f247fa3d4152f]
stable/7.3: [aed5859d76c343875e50583c28655c76364e2c02]

CVE-2026-157834: mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
before the huge_zero_folio load

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157834

Introduced by commit 6fcb52a ("thp: reduce usage of huge zero page's
atomic counter") in v4.9-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [09462829c7cb71d458fe3214fbf169e15c031adf]
stable/6.18: [ac883d22d05b86c9b127f6e661d2a1e75211de3e]
stable/7.3: [d5aa8f3aebac58ecf7df470f164bfd09bf0e147d]

CVE-2026-157835: macvlan: drop the conntrack entry of source-mode
clones to fix a double free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157835

Introduced by commit 79cf79a ("macvlan: add source mode") in v3.18-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3b06e1686f150fe7dd68d44db88cb9fae805eb89]
stable/6.1: [cfb0601de981cee3e81490fd2c3b667736cac74a]
stable/6.12: [5e04001aa556072c69eac5a3233bae16d3c3f076]
stable/6.18: [53749853861845d2991041b0d473abcddbfa58a2]
stable/6.6: [10a1362cccd26087971bb1985694500350649174]
stable/7.3: [97ea131abfa7a36df9ea64ae344fe06f3aceb3a6]

CVE-2026-157836: macsec: drop the conntrack entry of delivered clones
to fix a double free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157836

Introduced by commit c09440f ("macsec: introduce IEEE 802.1AE driver")
in v4.6-rc1.
Introduced by commit f428011 ("net: macsec: support
multicast/broadcast when offloading") in v5.7-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81da8512a8c6206fcf4b7e19a1ed22c38b0c25c6]
stable/6.1: [f9b537291e8843acc553d1937b925f1b40a582d8]
stable/6.12: [3cead86353ccd97b98447d4dc44946ea32bbc989]
stable/6.18: [e0632743eacb8fb7560b9e43447d0ce905947db7]
stable/6.6: [0a07d297205d3d63f8f48e131de92d3533d800d8]
stable/7.3: [59cf735636001ce94afc8c2f72fab02a2749c213]

CVE-2026-157837: tcp_metrics: use SipHash to fix remote infoleak of
client addresses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157837

Introduced by commit 51c5d0c ("tcp: Maintain dynamic metrics in local
cache.") in v3.6-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49e60a8b61018f6882b6f81935f57f1495a8c613]
stable/6.1: [2d638850f74e30587e63e810a7a8a038240274ac]
stable/6.12: [b47322154e9dabd328232d134c5cf32e08e0865e]
stable/6.18: [f3b59e8bb958dae941feb2408ab893f8158cbeb0]
stable/6.6: [bd79820be9619e6a540e67975a430a0d3bef0e42]
stable/7.3: [7964ace6c9f2777810d7a1855eab6e2c1eb74250]

CVE-2026-157838: ipv6: mcast: do not send empty MODE_IS_INCLUDE records

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157838

Introduced by commit 5ab4a6c ("[IPV6] mcast: Fix multiple issues in
MLDv2 reports.") in v2.6.15.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [611c047256d4fe817c68a0a8561a0e27fe57c7f3]
stable/6.1: [7794ef69ea7bcf5cd463a2d7904335a71b22fb40]
stable/6.12: [d93052c156cac6e833183960d2d803c7f2954b0c]
stable/6.18: [8991fac811c159a0c3c420df42fb905877131ae4]
stable/6.6: [67f2a4998cbd120c21a62fb9dee67d2c2017b529]
stable/7.3: [98a125030bd9347339184f7081c5dcc261fae818]

CVE-2026-157839: tcp: fix IPv4/IPv6 type confusion on receive

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157839

Introduced by commit 41063e9 ("ipv4: Early TCP socket demux.") in v3.6-rc1.
Introduced by commit c710998 ("ipv6: Early TCP socket demux") in v3.6-rc1.
Introduced by commit dcc32f4 ("ipv6: weaken the v4mapped source
check") in v5.12-rc5.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt

Fixed status
mainline: [e84bb99b8176a962ac79f64540e25c23efbb72e5]
stable/7.3: [5773d539698531ffb6e9dbbe425c96c313700be9]

CVE-2026-157840: ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157840

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12-rc2.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10d1066aa67c856816581a4c474dc57db092078e]
stable/6.1: [363329ee9936c04181a1b1442193365daf27397b]
stable/6.12: [5cba3d0c7932668cd32212844f7141672c735b65]
stable/6.18: [6c23601a4d48029c7193d2727be3395cdb704cd1]
stable/6.6: [ef446b3d0f9b77ecfab2f310d9bf59bed2d1534f]
stable/7.3: [3def4b95fc3d6f484147f215b5dc8fe3c136e59e]

CVE-2026-157841: ipmr: Fix use-after-free when resolving queued packets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157841

Introduced by commit d24406c ("udp: call dst_hold_safe() in
udp_sk_rx_set_dst()") in v4.13-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [091fd658d7b2db6de0536e994f9ad76f1dc40731]
stable/6.1: [94305598d5a2d74c4a159b12a9959bac937a8996]
stable/6.12: [2d40bbd6b96c1fe441056a15c4aa617a6fcc4938]
stable/6.18: [4f7771815c8a884c250548f153d4866a6dc57159]
stable/6.6: [388645c1178be5d30223bc4e9f29a96772959b84]
stable/7.3: [96953cbba8322e994efa477c645fcd2ab6838083]

CVE-2026-157842: iomap: don't read iocb->ki_pos after queueing a
simple direct read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157842

Introduced by commit 335d4b6 ("iomap: decouple simple direct I/O reads
from iomap_dio_rw") in v7.3-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d37b09996f60793945cba3e267082537c04b639a]
stable/7.3: [3c1c384a6dbad49b0c54a4d8d338252e7f27e0bf]

CVE-2026-157843: hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157843

Introduced by commit f1fd4a4 ("hwmon: Add NPCM7xx PWM and Fan driver")
in v4.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d6353831588bdc225e0657a2c7b39e540c36dfa1]
stable/6.18: [90bf9991950a76a523da1cbd24aedcb86565cc53]
stable/7.3: [7a21aa127f427800c8b42c19a1792107d4d9ca6a]

CVE-2026-157844: hwmon: (max6639) Fix NULL pointer dereference in suspend/resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157844

Introduced by commit 4e2271e ("hwmon: (max6639) Add regulator
support") in v5.18-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4ed2256743af12f2f2912ab38e633c01078889ac]
stable/6.18: [9cb7d183d95543169682acae73dd7d39fb1ebcf6]
stable/7.3: [bdcfe3300575a37ce38a43864efac09f4f27713a]

CVE-2026-157845: hwmon: (lm93) fix out-of-bounds read of lm93_interval_map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157845

Introduced by commit e46957e ("hwmon: Add LM93 support") in v2.6.23-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06a514a3a8002195be545e99c5b9e9208a955e3e]
stable/6.18: [db1dda19b028fb6701fb665567201483e3aee45c]
stable/7.3: [f5f95dbe623a99b6ee72b6ea6e41fc83e3e62aca]

CVE-2026-157846: hwmon: (core) Only set show/store callbacks when
permissions allow

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157846

Introduced by commit d560168 ("hwmon: (core) New hwmon registration
API") in v4.9-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b52d535e548a87ccb0fe8e3c263c22d6e6b41570]
stable/7.3: [785ec376e27b74cd8296f29f307e9773389fdc99]

CVE-2026-157847: hwmon: (aspeed-pwm-tacho) init cooling device before publishing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157847

Introduced by commit f198907 ("hwmon: (aspeed-pwm-tacho) cooling
device support.") in v4.14-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cdf37e29ae89ac756edc7ce3e4ac60224de6f3cc]
stable/6.18: [6bc15fc41b1b3acd9d9876603303083dea5a452b]
stable/7.3: [df0b63df93a48e29e2f68d09d97909a9a468d369]

CVE-2026-157848: hwmon: (adt7462) Handle TOCTOU in fan_show()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157848

Introduced by commit c0b4e3a ("adt7462: new hwmon driver") in v2.6.28-rc5.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e0acf8baf5f42b29bdbe4ef6fbc95b3a8cdb7fc]
stable/6.18: [5d358f6b456754bd047959b6e3b7bf3119cde30a]
stable/7.3: [09880b92045d33e8315a8021d11ff2f05a12c203]

CVE-2026-157849: gpiolib: Avoid undersized array bitmap in set fastpath

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157849

Introduced by commit b17566a ("gpiolib: Implement fast processing path
in get/set array") in v4.20-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90c87ac3faf17ce336bc6cde1da63409877113a3]
stable/6.18: [b801c9859803d8d667965a80d8e54c3c46759ef7]
stable/7.3: [69a727a54f8b08ab92ef80bf3b5018bbde4bc443]

CVE-2026-161595: gpio: pcie-idio-24: Fix COS_ENABLE_RISING bit definition

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161595

Introduced by commit 1a200a3 ("gpio: pcie-idio-24: Migrate to the
regmap API") in v6.6-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9c028d8718fce795bfb9299bb040179a8b135af5]
stable/6.18: [302e866b0dae44e227bc54b212be0642d20ac916]
stable/7.3: [c854126ada6424011cf98b007e8e9631ebb846e3]

CVE-2026-161596: gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161596

Introduced by commit caf7e13 ("pinctrl: nomadik: use
gpiochip_dup_line_label()") in v6.8-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [567d998a3ecad398fdc3c2d9bdc9d2afdbd01379]
stable/6.18: [2dba0b345d2d244e2e72c5f5e162dbc5320c3675]
stable/7.3: [15c7e67b7bb7c791dfad230f20410e6c9d632676]

CVE-2026-161597: gpio: grgpio: reject irqmap values outside the uirqs array

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161597

Introduced by commit 08ffb22 ("gpio: grgpio: Add irq support") in v3.10-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d001dd2545e790e3c193cd96899c611b7ac3ed53]
stable/6.18: [0f34948c1a05b75441e290069e8a16aabd42b944]
stable/7.3: [fe61b3e4b9e43f073c2f1b603bac115d538a02bc]

CVE-2026-161598: gpio: grgpio: compare the irqmap size with the number
of entries used

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161598

Introduced by commit 08ffb22 ("gpio: grgpio: Add irq support") in v3.10-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1538059fcfef8b81de9595a6171172b83b818ffa]
stable/6.18: [5290e51aa0e2e4ba66611e0cf6088b543c334e45]
stable/7.3: [461b1537adbf850cb49ec637f7990bc706235027]

CVE-2026-161599: gpio: davinci: Validate ngpio against MAX_REGS_BANKS
in davinci_gpio_probe()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161599

Introduced by commit 8f7cf8c ("gpio: davinci: Remove gpio2regs
function") in v4.11-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [05a86b7a2153f94da495e48f5c57fa67c8a0039a]
stable/6.18: [3cb43dae4a2089954c4c2b560289c727a235c1fd]
stable/7.3: [3ee1a52a7a2e7936b5b9900a3895019bf7cac793]

CVE-2026-161600: idpf: keep the mailbox up while tearing down vports on shutdown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161600

Introduced by commit 4c9106f ("idpf: fix adapter NULL pointer
dereference on reboot") in v6.15-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [2d03acea61cb79ce97a2a3ea32f5f44695130b13]
stable/7.3: [fb68a3728f7d61e494b278ef40fee87ac2198dae]

CVE-2026-161601: idpf: ignore link events once removal has started

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161601

Introduced by commit 02cbfba ("idpf: add ethtool callbacks") in v6.7-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4ab1095faaae0f63334423b8044727c6ac5808d7]
stable/6.18: [f584fc89da51742d907a9506981b49c6d173d597]
stable/7.3: [27c9510dbd31526f4c2a15987dcc355ee8d8e8f1]

CVE-2026-161602: idpf: ignore Tx timestamp replies once removal has started

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161602

Introduced by commit 1a49cf8 ("idpf: add Tx timestamp flows") in v6.16-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e2f982de55b0eeeb8df05412f39158c169ea99e2]
stable/6.18: [f50ccddc6ee03cb221298484ed363b6839f176d1]
stable/7.3: [3cf7f46755deae27ad6d641deb9c911d04656397]

CVE-2026-161603: ovl: reject file handles with len below the header size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161603

Introduced by commit a9d0195 ("ovl: lookup non-dir copy-up-origin by
file handle") in v4.12-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f2d8ec9e5f87a59a7ce8508f6a0db7c7b98560fe]
stable/6.1: [2844bc7ee3007c1f585f3ee8f803ea9818d9c193]
stable/6.12: [6c8e075506bfbc3de2592262a5160b2d3133b349]
stable/6.18: [1ca04c0bd256b15ee44b7750d878d257cd05bd01]
stable/6.6: [22e6110f21a4c7f35ac62a6490e8b3e574637316]
stable/7.3: [3195a307e6d2f8a95ca8a9a0859447e77b9a6ceb]

CVE-2026-161604: writeback: pin bdi in inode_switch_wbs_work_fn() for root wb

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161604

Introduced by commit e1b849c ("writeback: Avoid contention on
wb->list_lock when switching inodes") in v6.18-rc1.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [24f91aae050e10d3744a75bb3c93d357dd54f44e]
stable/6.1: [121e106c72bda6a28dda4bf822c2beaa34db0cdc]
stable/6.12: [a755f707ab9903992cca74a0a43ed06b3a1f611e]
stable/6.18: [03f97fb6322167277f4eb7b6f8f3f27e5f4db191]
stable/6.6: [7ef4a0508b55ddae27d358909f2d88645ce0e379]
stable/7.3: [0706bc963b7c1fecf6f12280ad70dea247b9bbfb]

CVE-2026-161605: platform/loongarch: laptop: Fix backlight device
lifetime on unload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161605

Introduced by commit 6246ed0 ("LoongArch: Add ACPI-based generic
laptop driver") in v6.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d80805f5e466fe4080aaa8e2889800aa519c3931]
stable/6.18: [c1a17ebbcaf0e2f3ab4f87a2641e75f0304fa5e2]
stable/7.3: [a859ff89006fb70923da7dc3292f5d62d8f91905]

CVE-2026-161606: uprobes: Fix 32-bit offset truncation in
find_active_uprobe_speculative()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161606

Introduced by commit e0925f2 ("uprobes: add speculative lockless
VMA-to-inode-to-uprobe resolution") in v6.14-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82bfb65d8a7ce5b6c12a85a2fee694b73a9a55dc]
stable/6.18: [16af453ad4db282a7c8f718fcc4bdf5681b64403]
stable/7.3: [74be3d35f1aa29e82992559bd6459909d0efcbb4]

CVE-2026-161607: kernfs: check the active count only before a node's
first activation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161607

Introduced by commit 783bd07 ("kernfs: Implement kernfs_show()") in v6.1-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4ac90b9c4e94981da57e50768ebc1fcd2db79a94]
stable/6.18: [885279b1e632515f1e9b605728b346fa99b4da59]
stable/7.3: [e70bbceb2521fcb0f756eb862ef7e3b9a2b29f8e]

CVE-2026-161608: fsverity: Hold inode lock while building the Merkle tree

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161608

Introduced by commit 3fda4c6 ("fs-verity: implement
FS_IOC_ENABLE_VERITY ioctl") in v5.4-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dd909128b1cd7866516c8e1874f849d2d441a0bb]
stable/7.3: [5ef14423ef69273a7cd10d27fbaa5badb8c1de44]

CVE-2026-161609: fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed
and dedup files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161609

Introduced by commit c613269 ("fs/ntfs3: implement llseek
SEEK_DATA/SEEK_HOLE by scanning data runs") in v7.0-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7439320e04f3e63ff93b69ae462c96056142b40e]
stable/7.3: [94057f13ec13278e2edc0af8dcc897071623f556]

CVE-2026-161610: mshv: Don't free overlay pages after a failed unmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161610

Introduced by commit 19c515c ("mshv: Allocate vp state page for
HVCALL_MAP_VP_STATE_PAGE on L1VH") in v6.19-rc1.
Introduced by commit d62313b ("mshv: Introduce new hypercall to map
stats page for L1VH partitions") in v6.19-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9af12366007691bfd3d47c0f1db20a06bf984c78]
stable/7.3: [f1205ad47a8dd244752863462ac2e4a915f528b3]

CVE-2026-161611: Drivers: hv: vmbus: copy dynamic IDs before dropping the lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161611

Introduced by commit fc76936 ("vmbus: add support for dynamic device
id's") in v4.10-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3b82a2c423180456a2b0c18510d00a63caebdc75]
stable/6.18: [44d7ad8f9dbfb714e6aac738c17c085aef1220eb]
stable/7.3: [466a87f0aba0f66f3059aec57047ef41c1f9b2cc]

CVE-2026-161612: Drivers: hv: util: Fix transport teardown on
util_probe() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161612

Introduced by commit 07a756a ("Drivers: hv: util: Avoid accessing a
ringbuffer not initialized yet") in v6.13-rc4.
Fixed in v7.4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [ee553219316d2012856d24e2bcf47c750030b64b]
stable/6.18: [d80c737e769f5b43144f4952ce6b8d36a567730b]
stable/7.3: [e8c9559249f386e836b9d061cc20c1a06887a4a7]

CVE-2026-161613: s390/zcrypt: Put the opened zcdn device in zcrypt_release()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161613

Introduced by commit 00fab23 ("s390/zcrypt: multiple zcrypt device
nodes support") in v4.20-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1624c4127d3a9e846cd1fbf5afcfc48b90453461]
stable/6.18: [b24095a59b5f52e0cc43cde1360e8f4d213974fa]
stable/7.3: [24c51818b3675706592e9f7ad0308cc120005057]

CVE-2026-161614: can: j1939: fix "struct j1939_ecu" refcount leak

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161614

Introduced by commit 9d71dd0 ("can: add support of SAE J1939
protocol") in v5.4-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b66149381ebe95f37deb294b55002d0ed241321]
stable/6.18: [c2c451e8bf450a32a9ac33af2d050d370d20f9ff]
stable/7.3: [d2083787d7d174f4d7e51c7f93c32aab50825c22]

CVE-2026-161615: can: gw: reject frame format changes in UID updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161615

Introduced by commit 456a8a6 ("can: gw: add support for CAN FD
frames") in v5.4-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0fba90969c68e1831ca8e3502a4a00a80033dd42]
stable/6.18: [2007bb82ffe1cfe8ed04adb6ecad7683359f10b5]
stable/7.3: [bef5dae398e13ec086d65ddcb86bd85f0f8bc250]

CVE-2026-161616: kprobes: Fix reuse_unused_kprobe() and unoptimization
when disarmed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161616

Introduced by commit 6274de4 ("kprobes: Support delayed unoptimizing")
in v2.6.38-rc1.
Introduced by commit 0490cd1 ("kprobes: Reuse unused kprobe") in v2.6.38-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [60d7b31ffca306d1f6b43daf09d83728a1553cff]
stable/6.18: [e821598a74fc43e770f1e7da26f410381e9912d7]
stable/7.3: [d571c1e0b5ad04f64306329869dfde5ecb2d1ac4]

CVE-2026-161617: sched_ext: Don't enable a task twice when it migrates
during fork

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161617

Introduced by commit bf9dee5 ("sched_ext: Re-home tasks on cgroup
migration") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c65f28c86c4b80643df67e5835c2f6fc3e9dbefa]
stable/7.3: [572d3f00d27acd62b306e1aca54176b91b88b02e]

CVE-2026-161618: net: skbuff: limit folio refcount when rearranging skb frags

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161618

Introduced by commit 800d8c6 ("shmem: add huge pages support") in v4.8-rc1.
Introduced by commit 99cb0db ("mm,thp: add read-only THP support for
(non-shmem) FS") in v5.4-rc1.
Introduced by commit 793917d ("mm/readahead: Add large folio
readahead") in v5.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4c0e59c6b75b620af0bbfd09417c4b314cf658f]
stable/6.18: [2911798fa8b891107c2213003a2fcbf271b663b8]
stable/7.3: [8ef55237b4188b89af39a60fb1e124211b25db38]

CVE-2026-161619: gpiolib: acpi: Hold gpio_device reference in
acpi_dev_gpio_irq_wake_get_by()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161619

Introduced by commit e348544 ("gpio: protect the list of GPIO devices
with SRCU") in v6.9-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e0559bc121228b6b7265cbf0a7749589cbe2b6b6]
stable/6.18: [dfa2594a2b4f9bb64111c8c4f01e1e99678ad47e]
stable/7.3: [dd8f48827929a996803bd83f55f669679e806536]

CVE-2026-161620: tracing/probes: Reject array count on non-dereference
string sources

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161620

Introduced by commit 40b53b7 ("tracing: probeevent: Add array type
support") in v4.20-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0941144ebeaf3ce46c80711f00e935921eb28b21]
stable/6.1: [bceb9952401fb4e81f5c697f91c2ebd1c449b3c3]
stable/6.12: [955b9263d63155bd32c1cb2b146581a188b66f02]
stable/6.18: [26cb8ef4210e044ef9956a073e741d92b7cc9307]
stable/6.6: [60474de5aaa307cd9900d9da8c7132155bb0f3df]
stable/7.3: [8a9e361a91947163dfbb797191c3fe6e0da19abe]

CVE-2026-161621: ACPI: scan: Do not hold physical_node_lock across
device_offline() and device_online()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161621

Introduced by commit 683058e ("ACPI / hotplug: Use device
offline/online for graceful hot-removal") in v3.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [17654aa629cba9a70e31cc1b7226a4fc1a1c801a]
stable/6.1: [3010aeb5490de605eca44b858b758f295b7566da]
stable/6.12: [ea363c59b26460a7a06af7792d0d1aec5fd324c1]
stable/6.18: [b371ece67088a861e9ce70b21cb81140d2cdc00f]
stable/6.6: [4a58ed19cf70355018dbcd39611c5da27e65a1b7]
stable/7.3: [3fc7374e642ec4c06cf403a38e0c837ee8f351f9]

CVE-2026-161622: Bluetooth: hci_core: Convert hci_conn flags to a bitmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161622

According to the .vulnerable file, this bug was introduced by commit
12917f5 in v7.2-rc3.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [1eebde8ecede18e351ccf438f17b53d3b62a75a9]
stable/7.3: [245ac1600098ddae0cceb262b86d5e2c732cf8d8]

CVE-2026-161623: net: stmmac: re-apply taprio offload in
__stmmac_open() and stmmac_resume()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161623

Introduced by commit b60189e ("net: stmmac: Integrate EST with TAPRIO
scheduler API") in v5.6-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [23d96de472f735858a7dd227c77aebff21ea09f5]
stable/7.3: [84310e6551207994609a494a4bf1096db3387d3c]

CVE-2026-161624: bpf: Use the inner transport header after a decap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161624

Introduced by commit ec20dee ("bpf: Clear decap state on
skb_adjust_room shrink path") in v7.3-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [33be492c2e239de8c525254e593357ae5e80852d]
stable/7.3: [70f8dcb65299393ab599a495d3a8e3c84f39a607]

CVE-2026-161625: virtio-blk: clamp max_segments to virtqueue ring size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161625

Introduced by commit 0864b79 ("virtio: block: dynamic maximum
segments") in v2.6.29-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [434d2bc41bd0c0ac576d4d259bd9f2ab49071174]
stable/6.1: [e494b7a6101d4497c5ef1df9b6dc9fdf7e479bc9]
stable/6.12: [57a8b40bb61f15c93de2106b05b921dacc089d3b]
stable/6.18: [a3f66ad9db660ba0c66d5156948a252dae8b986f]
stable/6.6: [329adb7cd18dc0f6f6a4f347633ed16f1dcc2a95]
stable/7.3: [ca954b2729038abbd679a5a9af96e791502aeb73]

CVE-2026-161626: bpf: Fix the join of fp+0 with a value that is not a
pointer to stack

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161626

Introduced by commit bf0c571 ("bpf: introduce forward arg-tracking
dataflow analysis") in v7.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6185d4fc6e64439cad415d9bf527f8ffb3fa3db4]
stable/7.3: [4575f5424d7c2c1dade63f790d14e80181f4267b]

CVE-2026-161627: s390/dasd: Don't trust userspace-supplied result
field in format check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161627

Introduced by commit 8fd5752 ("s390/dasd: Add new ioctl
BIODASDCHECKFMT") in v4.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7cc2dda4f7aaf596c1796184649007151ff98f8d]
stable/6.1: [9659f983ba58b65135208f0a0e7c9eb5c22ec382]
stable/6.12: [0bd5681031f9cac95bdec7f34d694d15a72d62d2]
stable/6.18: [88c9b4d467981e5a85db33232c4d533c3dbe9e00]
stable/6.6: [2cce3d07b8df7ad12d50374b5fc829843352f3bc]
stable/7.3: [6a2743fa47f00fc77548c302e756b903b79fe5f8]

CVE-2026-161628: gpio: keep the chip reference when deferred setup fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161628

Introduced by commit 16fdabe ("gpio: Fix resource leaks on errors in
gpiochip_add_data_with_key()") in v7.0-rc7.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [7e899fe007d2ffc753e6aa5bc8f2ae0a802b9e07]
stable/6.12: [25a19cbc6c831aad706d0a0ab4a4f0dcee760e31]
stable/6.18: [0b94425d95594f271317460eb7378529e87ace43]
stable/7.3: [6e7540a1e3f26d7d4cf6b9c1a352c229327d373b]

CVE-2026-161629: dm crypt: fix use of uninitialized percpu_counter in
ctr error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161629

Introduced by commit 5059353 ("dm crypt: limit the number of allocated
pages") in v4.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ba1ade3e6b595b9091040feaa3341d7e45ba95d]
stable/6.1: [795f46d8258056cf50570a23476d60f1a5b913fe]
stable/6.12: [c93c0282f0cc2b97b443731b278e14b9d2cea5e4]
stable/6.18: [263652c471b0f2e81e4eacb0a665a7aef61106d2]
stable/6.6: [ca7beb5f0e1d2cd66d265fa03508d4543eeec423]
stable/7.3: [d9f0547f149110fb4403e21491af4f292c56b141]

CVE-2026-161630: btrfs: reject refs=0 subvolume without DEAD in SUBVOL_SYNC_WAIT

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161630

Introduced by commit 6c83d15 ("btrfs: add new ioctl to wait for
cleaned subvolumes") in v6.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9a58e56e70f610e29b53821e9c706600e529cca3]
stable/6.18: [8d3b2a8bb6d9a23887b9a8ec21698e7a03f7e04a]
stable/7.3: [82356969bd8125c6519737dbe8afb4c5b0cecb75]

CVE-2026-161631: vhost-scsi: reject delayed virtqueue setup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161631

Introduced by commit 25b98b6 ("vhost scsi: alloc cmds per vq instead
of session") in v5.10-rc5.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a543346b96a174fcee6812ac2764acc8dc993358]
stable/6.1: [62c84409f095ec9d84480d091fb20043b566cb2a]
stable/6.12: [b19117c64007df5855298724af0b7a65bacd0af1]
stable/6.18: [144adc1fd2fd0028f163b92f50dd5ae000d6efeb]
stable/6.6: [e21818570f8ff2964fe2758e867aeab2a01f2e40]
stable/7.3: [db9af3f03bafcb1bdcc28a79600d2a32692c4d63]

CVE-2026-161632: backing-file: pass RWF_NOAPPEND to synchronous writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161632

Introduced by commit 73fa754 ("vfs: add RWF_NOAPPEND flag for
pwritev2") in v6.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [afa735786a89bde4959db52f20e3579de54ec740]
stable/6.12: [d5f589cae81e9d648906356920cee7d59c19cdc7]
stable/6.18: [dcd0f4b14395ad9a0e102d8da5d2765d17e43ed0]
stable/7.3: [a00454f04c77eed67b53a446fb8490d8fc3f2ae1]

CVE-2026-161633: iio: proximity: hx9023s: Allocate trigger before requesting IRQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161633

Introduced by commit 60df548 ("iio: proximity: Add driver support for
TYHX's HX9023S capacitive proximity sensor") in v6.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bfa3b177d839bb303d0187335115b572a2644920]
stable/6.12: [1d30c0617d52f36f1ca38df93e714b2dfe8e8438]
stable/6.18: [c6763a28015ff9de4419aeee34bc69cd563b7c85]
stable/7.3: [315eeb3e697e1dd101db19266ad490f9e2bc4a26]

CVE-2026-161634: Bluetooth: mgmt: reply to cancelled mgmt commands
instead of silently dropping

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161634

According to the .vulnerable file, this bug was introduced by commit
e6ed54e in v6.16-rc2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [c0bb764fc082672678d371c375597a6a9f614cf9]
stable/6.1: [375a6717431f1736c5165de410d8b20818ae6607]
stable/6.12: [bc0a2a29bacade4f943003e732854de9ac4d849a]
stable/6.18: [eece77a5839c28fb276fb9e221cf6e2d36372bd1]
stable/6.6: [3d4655aedc02b513f3f17b1ee5825f2923dde06e]
stable/7.3: [d5fed67b97fa3ab5b2f7a92038d176b3600cb2f1]

CVE-2026-161635: Bluetooth: reject invalid LE supervision timeout relationships

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161635

Introduced by commit 8757825 ("Bluetooth: hci_check_conn_params()
check proper range") in v4.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1d50a71cdee90a0c68b7a67221d8aae96d14a0c]
stable/6.1: [534f05f0feb89a8fb528d9bf87803efcbfafb25b]
stable/6.12: [aca828a59aa851a0ffbd99c7ad560ae0c9f082c5]
stable/6.18: [eb0d8fea8921748c4d080f872492bfbdd9ce3949]
stable/6.6: [ab56d8f643962f4b39e7b2fdf1d440df45438b60]
stable/7.3: [03ff634f8055371de18111cdbd740b213114f374]

CVE-2026-161636: s390/dasd: Fix wrong free and refcount leak in
build_check_tcw error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161636

Introduced by commit 8fd5752 ("s390/dasd: Add new ioctl
BIODASDCHECKFMT") in v4.7-rc1.
Introduced by commit 5e2b17e ("s390/dasd: Add dynamic formatting
support for ESE volumes") in v5.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df56f7a6c20a5eb2794c0a7391bde50ba7c8c54b]
stable/6.1: [e68ed90c7e45815c997ec1d520d01d29d02f78a3]
stable/6.12: [d5cb07d85f39783da1ab5b31b08290fe7c231b46]
stable/6.18: [099f7e35e0126f0ef399347595d5dcadf157c3b7]
stable/6.6: [09386b32a3954acd0146e45afc850069bc8e1e3a]
stable/7.3: [0896dfa705da176eb8dee01e9e7861e886f166d5]

CVE-2026-161637: gpiolib: fix stack out-of-bounds access in gpiochip_add_hog()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161637

Introduced by commit 802c51a ("gpiolib: fix hogs with multiple lines")
in v7.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f8a4fdf57cedb9cb3f47d94269ff27fea8e819e8]
stable/7.3: [eb2be1b930558aa1ae202bbce949002826fd9cfe]

CVE-2026-161638: smb: smbdirect: don't warn about a status changed by
a concurrent teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161638

Introduced by commit 1adb2da ("smb: smbdirect: introduce
SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()") in v6.19-rc1.
Introduced by commit d1f1876 ("smb: smbdirect: introduce
smbdirect_connect[_sync]()") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [c6173c363f6cf1d61a2182593d7d02aeac5968bf]
stable/6.18: [df9b68c9453fbc72ad44220da95a3c5bd7e0f0f7]
stable/7.3: [a472cf80800c6950f33305e3192a558c63a5e33a]

CVE-2026-161639: smb: smbdirect: don't warn if a teardown races with
the connection setup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161639

Introduced by commit d1f1876 ("smb: smbdirect: introduce
smbdirect_connect[_sync]()") in v7.1-rc1.
Introduced by commit eb3ed1e ("smb: smbdirect: introduce
smbdirect_accept_connect_request()") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d62f9f0148dc449ca1ef41cfd48d47f7329f6c8]
stable/7.3: [3129440b9ae6fa6585d4dae62dbd470a467b2ce6]

CVE-2026-161640: smb: client: unlock reconnect_mutex before putting
session on terminate

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161640

Introduced by commit ee1d217 ("cifs: handle when server stops
supporting multichannel") in v6.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [61c581ea62ee3dcf348b5ba30448b993cf1c1c74]
stable/6.1: [54973b3919016e2ac6b6b6bbc165a48313208c1b]
stable/6.12: [f0c815d61ec7e98f172bb6c65db173303463d7ff]
stable/6.18: [4153980182a72b8f721e23048d64a023d4cafe7f]
stable/6.6: [b13b1f4d31a406173b4e3170a9b20ef74d59acb3]
stable/7.3: [a53c47825cd398f275a3f52ffd162596ee58d64b]

CVE-2026-161641: mptcp: pm: kernel: c-flag: keep local_addr_used in sync

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161641

Introduced by commit 4b1ff85 ("mptcp: pm: in-kernel: usable client
side with C-flag") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [0311dc00b4c1c69373b2051cdf952821e1e16af9]
stable/6.18: [da4b4c16c5cc3dd460e65b241a7f9eaa3c9fd0aa]
stable/7.3: [a20d46f409786d75d956cdefa2efcd333dfbe786]

CVE-2026-161642: wifi: nxpwifi: fix UAF after skb_realloc_headroom()
in bridged RX

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161642

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df1b6426e3867efbbcfd2e656b7f5d75f0370d53]
stable/7.3: [4419ebfb3531428da83006fcc1c04c89a62ffed9]

CVE-2026-161643: wifi: brcmfmac: skip bus_reset cancel when the work
was never initialized

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161643

Introduced by commit 43b2587 ("wifi: brcmfmac: drain bus_reset work on
device removal") in v7.2-rc5.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [fadacc688ceb08e31535b4384b05a6ae9d3701aa]
stable/6.1: [2b2c0736c55ff119c7c8b0519b5b1602bcc048f0]
stable/6.12: [a44e1d2675000beac7cc2946ab0296a43d350fff]
stable/6.18: [48940d1ea8bf1d63ffb90aa17cb149239da0997a]
stable/6.6: [7fc8b4f88e8393658c9a7add394d0a8288c0c078]
stable/7.3: [afea0caa9029dfddfdbef4ad074031d0741251b2]

CVE-2026-161644: parisc: Don't sleep with pdc_lock held when taking down a CPU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161644

Introduced by commit 88b3aac ("parisc: Implement __cpu_die() and
__cpu_disable() for CPU hotplugging") in v5.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b354368e9b4a0219a4c7585387048974e3627e1]
stable/6.1: [f805bbe989f2d127746e46c33deaa8c1adf07db2]
stable/6.12: [bf343899f4909d76189cacb8ba8f3283fb4a1e54]
stable/6.18: [b9844af849e74b4d685436b406e516113c517031]
stable/6.6: [87e4abec725bb200cb615dadb94cbb9c25ba0854]
stable/7.3: [3f64749b836a3ba5f38bc2c845b143d545b61a6d]

CVE-2026-161645: parisc: Don't enable interrupts in ipi_interrupt()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161645

Introduced by commit 7085689 ("[PARISC] Allow nested interrupts") in
v2.6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [644c62060ecd36f913771428d11f3d232d611864]
stable/6.1: [f1b6cd56169f29a44771c225146e828d94913ae4]
stable/6.12: [63b08f313e58a5df2e28a4252083abdbebf30600]
stable/6.18: [084e5a8854005fc835692dee5b1d4fdb79ad57a2]
stable/6.6: [ebca1f567fc8ec05cd870e960fe3c36a0cec6936]
stable/7.3: [7e8f64c400c8d9691c2a9ca4e87662c71dab13aa]

CVE-2026-161646: phy: exynos5-usbdrd: Use dynamic phy_cfg size to
prevent OOB access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161646

Introduced by commit 5902588 ("phy: Add new Exynos5 USB 3.0 PHY
driver") in v3.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba6618a1e7c02f384069f7817133ff8cb5c793b8]
stable/6.18: [67574a4ef58de68f4f8f68b8c1764f0665e8742e]
stable/7.3: [bef863ece66590686825ed1b2ffe4d945f24a8b4]

CVE-2026-161647: power: supply: max77759: initialize registration,
configurations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161647

Introduced by commit 70d7dd2 ("power: supply: max77759: add charger
driver") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f49a9afecd6d55842dab3f9b0ccb702d49db6654]
stable/7.3: [284a80299ff21cf3b3317e93232435c24d729108]

CVE-2026-161648: devlink: fix bus name copy size in notify filter set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161648

Introduced by commit 13b127d ("devlink: add a command to set
notification filter and use it for multicasts") in v6.8-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4f9ee510c55e7a476625963816dcf114abfe3d29]
stable/6.12: [3d9471bc63bd960c96c20840e1ddd42f92082dd8]
stable/6.18: [915bd23b53ed6a94898b2475872b6313e9dddd90]
stable/7.3: [cb4b4c57c54307351fbf56e35b275796f6114ad0]

CVE-2026-161649: bridge: mcast: Fix source list rollback on failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161649

Introduced by commit 61f2183 ("bridge: mcast: Support replacement of
MDB port group entries") in v6.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da4a53461d46577545bfc6533a2f039e3f525b14]
stable/6.12: [087908ee9483bfd712974f2830081273eda3838e]
stable/6.18: [404aca265ec9e41965755110e90795201a0cf5dc]
stable/6.6: [e65e7da0394b081619d7dd728cef6954e3115fe6]
stable/7.3: [8f36844e4f51c971fe4520fd34618da4a04f7006]

CVE-2026-161650: usb: mtu3: don't run gadget completion callbacks with
interrupts disabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161650

Introduced by commit 1311895 ("usb: mtu3: register mtu3_irq by
threaded irq") in v6.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [625dd9076e35268f3eedab32391027cf7bd9c6a2]
stable/6.1: [622cad11ccd80b2fedea58ef8cdd301d18c4fa28]
stable/6.12: [64101cfa728bb87d1f13551912fd26ac80395c56]
stable/6.18: [e0df2427531622d4148b98dbe442dbc5b2ba023a]
stable/6.6: [65a172a16b86e7d456a5eaac366d353cfb19d3f6]
stable/7.3: [e6a5c43da4796cb69a9e72bd9b6781c98d56cb87]

CVE-2026-161651: drm/amd/display: guard NULL secondary pipe in
dcn_validate_bandwidth()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161651

Introduced by commit 74c49c7 ("drm/amdgpu/display: Add calcs code for
DCN") in v4.15-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ff37a7367d76adb77db543009fd1a39a80ab649b]
stable/6.1: [79fe9ea5c7f18eb1e3c15b085b1292bc93ef5660]
stable/6.12: [8e71153543835a04d43de529bc6459fe9ec5b6fa]
stable/6.18: [7dc8d87bf89b89797d216eb2bf76b7a1f0c96d9a]
stable/6.6: [c238235f90fe3a656680bb6f0df49ec0d8025caf]
stable/7.3: [d4c6958fa6c304928dd11103f3d882a0568b5c35]

CVE-2026-161652: pinctrl: qcom: fix a use-after-free bug in system shutdown path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161652

Introduced by commit ad64498 ("pinctrl: qcom: Hook pm_power_down for
shutdown support") in v4.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c940958950e5df52831fb8c78a045d426b09f1b]
stable/6.12: [7e6d41334d9c85ffe60ee8ed9f8b3d671d272cac]
stable/6.18: [fd8c3eeb462ab45678405c873935ec06bd636588]
stable/6.6: [ae9fb06270b9e642b08e77269d25faf8352658fd]
stable/7.3: [24032afcc5da4601f4257a54d8e8c2f50bfdadcb]

CVE-2026-161653: pinctrl: tegra186: Fix register bank for AON drive pin groups

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161653

Introduced by commit 542baf7 ("pinctrl: tegra: Add Tegra186 pinmux
driver") in v6.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5bf05d5868038013d8bbf9e1cd93e4c56c859820]
stable/6.18: [aa0d5518acb0e14496a5abc6bfde59ecbfc00801]
stable/7.3: [5fa4e6de365a469b53a4c9755d1074ee1b06fde7]

CVE-2026-161654: scsi: mpt3sas: Validate data_out size before SMP
link-reset check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161654

Introduced by commit f92363d ("[SCSI] mpt3sas: add new driver
supporting 12GB SAS") in v3.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [efd68f17acca65f581b9f2fa9ba50c8643ab544d]
stable/6.1: [501dfc59024f5c383db22f490dcb57b99b895ad8]
stable/6.12: [480644eba4cb24fd5d673c875cc9ad3e462ca2f6]
stable/6.18: [40c495ed4332997faa376224f657060625bd9cb8]
stable/6.6: [f8074224c0b29d52b9640a8d701316eea3519de6]
stable/7.3: [b102c64999606ca36802bf0c10b94f8e573cf42a]

CVE-2026-161655: memory: fsl_ifc: Clear fsl_ifc_ctrl_dev on probe
failure and removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161655

Introduced by commit 8e0d09b ("memory: fsl_ifc: fix leak of private
memory on probe failure") in v5.14-rc1.
Introduced by commit a20cbde ("powerpc/fsl: Add support for Integrated
Flash Controller") in v3.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt

Fixed status
mainline: [a78ee2e05f7c7dd09e58ea615960105f78dc3c75]
stable/6.1: [7653e101d5a68582a5f97b363b39bd837b5154ee]
stable/6.12: [495bf1bd52e14ba4d96e13befcd52f9f0423c4de]
stable/6.18: [0d14bb6768af27cee01863f5fc2e57e850848baa]
stable/6.6: [7f32faaa1cae7026973e807aa6f335bd3a5f4b37]
stable/7.3: [5071a76b161249674ff416077322da9d5055e0b2]

CVE-2026-161656: net: make room for the tunnel header in skb_segment_list()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161656

Introduced by commit 3a1296a ("net: Support GRO/GSO fraglist
chaining.") in v5.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [abccf171fa8e97954e74934bde811d76a5410cbd]
stable/6.1: [254c612d821ee6ebec57ef32cdf6a6fb3ad83096]
stable/6.12: [d1a756d91cec4beb22bbb2e92dcee123bfd95a94]
stable/6.18: [c421351b29b3127b4f9e8abd9d968664e9b9b5e7]
stable/6.6: [9cd2d82243c0660cc206578db3cda1ddeac03950]
stable/7.3: [ae21e36707b7db16ed9fbbae6a625de11c217d6c]

CVE-2026-161657: ring-buffer: Do not WARN when trace_rb_cpu_prepare()
fails to allocate

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161657

Introduced by commit b32614c ("tracing/rb: Convert to hotplug state
machine") in v4.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [63714f698ffa52563a8978636c2e05929736b608]
stable/6.1: [aaff354ca2986e38ecc49ed8f03b865ce9cce0f0]
stable/6.12: [732e0969d1d92e2f4f946844768646ab9f941a84]
stable/6.18: [1b2aa5739a736352b45457d2abb277d809764132]
stable/6.6: [36d5b65db102d5faae1c7dc059b6c3c79fa05167]
stable/7.3: [708be0146abb237f771392600e865f196a4604ac]

CVE-2026-161658: net: sparx5: fix RX ring stall on frames from inactive ports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161658

Introduced by commit 1061590 ("net: sparx5: switchdev: adding frame
DMA functionality") in v5.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81d2cf1c6d567260e3195d2ef049f44446a462a7]
stable/6.1: [6da9ef96dd88c5e2ee1d1f6737b0d18f1275e063]
stable/6.12: [12c5e4aa6a30c7660925b7ddbd619df1ceb08436]
stable/6.18: [1fddfdaf9b7dadfd018596666d4c2f1eb34f3505]
stable/6.6: [d60f0b129fda9cbaa92df7d4f6bf7b1f169cdad5]
stable/7.3: [12d69dfcdc9a7fc906631f9baebdb2692433c80e]

CVE-2026-161659: Bluetooth: hci_sync: Disable connection works before draining

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161659

Introduced by commit 76727c0 ("Bluetooth: Call drain_workqueue()
before resetting state") in v3.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ea7a0946b9ea0a962640fc314bdef268e7c2791]
stable/6.12: [76655c38c407cf9841f77d522a8c5c1e44a29557]
stable/6.18: [3dbc7cbbf003b6fdfe46848da3100c778897cb8f]
stable/7.3: [19b62a224dd99e4868cac9b437fb73347d8d4899]

CVE-2026-161660: cxl/region: Restore a target's position from its slot
after sorting

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161660

Introduced by commit 0cf36a8 ("cxl/region: Use
cxl_calc_interleave_pos() for auto-discovery") in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [1731c729762b54e41965a822415dd35b91570b81]
stable/6.12: [7048f01ba91217a5b67a071c2a7b0f546db1f63d]
stable/6.18: [faf469d6691d1b24798188b217a20071ecb3b076]
stable/6.6: [dfc6ed252981f40d313d4e2124575c2ea022a7b2]
stable/7.3: [592d73af0f627de153ab836284c2020810a2fc02]

CVE-2026-161661: Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161661

Introduced by commit 11e3ff7 ("6lowpan: Use skb_cow in IPHC
decompression.") in v3.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d8f6981f55e28d8fac703bbd0e29bd9496c8b5b]
stable/6.1: [127db08129279837129430a7a75248cabc79ff6f]
stable/6.12: [c72b02b7978789eab3177a9dca62ae3c7972f7b5]
stable/6.18: [9dd68735550bf3c55634e5cc9d0226a84c283308]
stable/6.6: [171b916b58d01552ecd2ff0907ec7d555279d465]
stable/7.3: [32aa21175ed9748d267b4beae73f941ece443648]

CVE-2026-161662: ALSA: usx2y: Count completions apart from the URB array length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161662

Introduced by commit f5cc9cd ("ALSA: usx2y: Annotate struct
snd_usx2y_urb_seq with __counted_by") in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bd691dfae024059d79eae38230c883e52ce9842f]
stable/7.3: [dd4d1eda8abdb5f80974238540c8f1addf75e9f2]

CVE-2026-161663: tipc: check the monitor record length before reading it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161663

Introduced by commit 35c55c9 ("tipc: add neighbor monitoring
framework") in v4.8-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8fe5b963ebd5b51df301f70ce2c686987df3af32]
stable/6.1: [76c9a540d4a11497916bca6008612225a0aa2d7f]
stable/6.12: [f2f721bc6f7b0b0417f840daaa2f4f79c9e5d9de]
stable/6.18: [628b0c7d9c1c8253996f78d1c867cd125e0fe137]
stable/6.6: [587f7391630f9afff87eebdb952352192be24a7e]
stable/7.3: [b9b7fe0c3fff75bc2f062d0d662a1c0c6a6b274d]

CVE-2026-161664: usb: gadget: r8a66597: free the IRQ before deleting the timer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161664

Introduced by commit c414424 ("usb: gadget: R8A66597 peripheral
controller support.") in v2.6.32-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e1af5eba00a4fd13a8e638eefaa00e00e3d7fa1c]
stable/6.18: [f93e4e703e20e34e27c709eace86c9ebe8ee13ed]
stable/7.3: [f838b27d1e9ec5121172b17af13cc69c2743d09d]

CVE-2026-161665: Bluetooth: hci_serdev: serialize flush with transmit work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161665

Introduced by commit 82f5169 ("Bluetooth: hci_uart: add serdev driver
support library") in v4.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee43bade37c4578b52a76cf0cdb199d3c0019506]
stable/6.18: [19378aa9b018556e63c4ed6749f47ada6154736e]
stable/7.3: [c02fe1bbf223c7cc22a8c9ff113275af902ddfa2]

CVE-2026-161666: Bluetooth: hci_qca: Don't use the serdev port after a
failed reopen

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161666

According to the .vulnerable file, this bug was introduced by commit
fa9ad87 in v4.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45e28b01e4d06282d03f08888f09722709d4b552]
stable/6.18: [ff67dcbdde7fd88f8f8b697c4a026da97415febf]
stable/7.3: [e1c7f0872da3754ccd94abadbbe2c7ba33a5e8b2]

CVE-2026-161667: memstick: rtsx_usb_ms: disable poll_card work on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161667

Introduced by commit 4676741 ("memstick: rtsx_usb_ms: Fix
slab-use-after-free in rtsx_usb_ms_drv_remove") in v6.15-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [b3aebfc62ab0efef6c57034ab635dec8b7b30663]
stable/6.12: [bd88b7e73d2cfcc3e092c395cc879a14c85ba684]
stable/6.18: [42950bfb484bc13203b4bf2a46fc0ff6a838a19c]
stable/7.3: [480fda1671aedc2e9ad14f167ab2030b564fae41]

CVE-2026-161668: memstick: r592: shut down the detect timer on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161668

Introduced by commit 6326442 ("memstick: r592: Fix UAF bug in
r592_remove due to race condition") in v6.4-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [3552d128d3d31c2102061e11cdac3468cf3bb592]
stable/6.18: [dc52f7f856521f392f47c33373c8fd18e99475f1]
stable/7.3: [1890ef0c8e26be5e897f1abe857d421ff863eb81]

CVE-2026-161669: usb: musb: dsps: free the VBUS interrupt before the
child teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161669

Introduced by commit 369469a ("usb: musb: Add support for optional
VBUS irq to dsps glue layer") in v4.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [689f6a638d2e0dd977ac1fe0986a9399ba242504]
stable/6.1: [74188b2ab84193c0c7b7861cd9b4ad540e995be8]
stable/6.12: [ba25209f41f51e04e871420f9c8bdf9d494819d5]
stable/6.18: [1142ff2cab9db7475c2ab70d3984428f49289b1d]
stable/6.6: [0e30510e5ba4454e6d15f8c37d8c7da9ac76f843]
stable/7.3: [203f57a0f9a9ad1016c2902da17d24da20e48390]

CVE-2026-161670: usb: musb: cancel the delayed works after quiescing
the interrupt

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161670

Introduced by commit f730f20 ("usb: musb: Split PM runtime between
wrapper IP and musb core") in v4.7-rc4.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cea2b866edae835cc272cb7ac5b4cc5f99db3ae3]
stable/6.1: [191c300b96be1588af240411c533ad822354d70e]
stable/6.12: [9ce8d485e1e9fbe433e611530d163b152d2385d9]
stable/6.18: [cd5e72c39bcccdaa08307ab2eabe30e416185cb0]
stable/6.6: [16d45e4e40082f42f8cc65a28f7b7cf69f9832af]
stable/7.3: [b453b74a44aa0347945ecef1a5583ac54fa2cce0]

CVE-2026-161671: ice: skip the SW pin description on boards with
generic DPLL pins

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161671

Introduced by commit 2dd5d03 ("ice: redesign dpll sma/u.fl pins
control") in v6.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5173a63cb747b8fdfa4f546583e234f02b402c88]
stable/6.18: [85e9ce28600e98c271f03b85b20da1646560fe40]
stable/7.3: [9a127376fae4920502895c3fc5b6938946cd0a0d]

CVE-2026-161672: arm64: dts: qcom: sm8750: Make the ADSP remote heap no-map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161672

Introduced by commit 0bcf9ca ("arm64: dts: qcom: sm8750: add memory
node for adsp fastrpc") in v7.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [730aae8cf388064ea5ff8df5293019f53a7422dc]
stable/7.3: [ab5e7c38c1226b0445ec1981fd95a86099521e2c]

CVE-2026-161673: arm64: dts: qcom: sm8250: Make the ADSP remote heap no-map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161673

Introduced by commit 531ce28 ("arm64: dts: qcom: sm8250: Add
memory-region for audio PD") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c5e78d1c30a53ca7130223c2c742c8840a8c9970]
stable/7.3: [9ca0d4618c2f0a0cf7481b703b0ab2164b2307e1]

CVE-2026-161674: arm64: dts: qcom: glymur: Make the ADSP remote heap no-map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161674

Introduced by commit 6764124 ("arm64: dts: qcom: glymur: Add
memory-region for audio PD") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcd702e52ae0a480b3f24f8838aedb1ee1ec25cb]
stable/7.3: [72ab9009b618a1e591824804b4ce38cdbd8c33a2]

CVE-2026-161675: arm64: dts: qcom: kodiak: Make the ADSP remote heap no-map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161675

Introduced by commit 9d7d847 ("arm64: dts: qcom: kodiak: avoid EFI
overlap for ADSP remote heap") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0848803d3508bcc5ebce717e049e3b0066059037]
stable/7.3: [18c2e3ec792f1b3b3d12a240e0c746d977872653]

CVE-2026-161676: arm64: dts: qcom: talos: Make the ADSP remote heap no-map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161676

Introduced by commit b0b51a5 ("arm64: dts: qcom: talos: Add
memory-region for audio PD") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [99c8bf54fb62f458b4bd69fc7b42c6d344d16758]
stable/7.3: [bc88edfa17daf3884955ada44b78be94747c3a87]

CVE-2026-161677: tracing: Validate user addresses in faultable buffer copies

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161677

Introduced by commit 64cf7d0 ("tracing: Have trace_marker use per-cpu
data to read user space") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c62206dfe9c80490de8cc2d211fb28eea4958240]
stable/6.18: [58de5010c6ddd83439ed40aedc416221bfed7f7d]
stable/7.3: [f1319fe3358bdb0f22b85aa3572e8e3e51f7afc4]

CVE-2026-161678: mm/huge_memory: prevent losing PG_waiters in
__split_folio_to_order()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161678

Introduced by commit c010d47 ("mm: thp: split huge page to any lower
order pages") in v6.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7183af7f01c839ecef87840a90c0d8c5843f37d7]
stable/6.12: [05ec3ac12b4ffb72936ad5555a32faf438f98e73]
stable/6.18: [00861c32297a12a1dfecfb905a98765d6b73b934]
stable/7.3: [50f7a3f70ee7b2149942b49d8110b92273f9efdd]

CVE-2026-161679: KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in
kvmppc_xive_cleanup_vcpu()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161679

Introduced by commit 5af5099 ("KVM: PPC: Book3S HV: Native usage of
the XIVE interrupt controller") in v4.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7279692d70f3e399b3dd2d07ffa365e9f533761f]
stable/6.1: [cee56af8c86fec32eda87b6b797bf653ea90b74c]
stable/6.12: [fc4f6e8bcc434cffaa5d69e5c4f8caf5b5f2e7ec]
stable/6.18: [0cd5b7d6884865f6fffbba477e94dd0040c9d276]
stable/6.6: [345c3aa87595f1857c91e323501a92ac3b068fa4]
stable/7.3: [dfa561b869230e82a6fe2dc3a76e54ec6e19a0f3]

CVE-2026-161680: drm/vmwgfx: avoid underflow when stripping short
GuestInfo replies

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161680

Introduced by commit 89da76f ("drm/vmwgfx: Add VMWare host messaging
capability") in v4.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [05ee42f3dd5484415fac587d0efb8fe846b74c2c]
stable/6.1: [1d336bc36029972626ed5d5ab8692a1fe15527c0]
stable/6.12: [ba3d226fb00dbd7b129939fbad322910f3e03a28]
stable/6.18: [3948ef2f5be3a4c46fd1c893396ca7e805604579]
stable/6.6: [cb13536597a989dcad3f535658b088f2b700ed9b]
stable/7.3: [bfa73ced1176650d11f29feab037bb7ab0fc8580]

CVE-2026-161681: drm/amdgpu: only unregister the ATPX handler if we
registered it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161681

Introduced by commit d38ceaf ("drm/amdgpu: add core driver (v4)") in v4.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [53fc1be11892a8e695937fdbc24db2699d23dabf]
stable/6.1: [2f409fbd6a5968718a2c81800686f1c47732dab7]
stable/6.12: [c600dd1c6b74d4a14db9d3088e0e8a8ebbae8e19]
stable/6.18: [ccf7ea76a0a68bc351c8445564c66862b01aed10]
stable/6.6: [1201e9f25c07ed5e10a1f74a522978d36c3f1e55]
stable/7.3: [bb5c467e53191425991d2a54f77eb3b26e2fdf69]

CVE-2026-161682: perf: Fix sigtrap vs fast-switch

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161682

Introduced by commit c5d93d2 ("perf: Enqueue SIGTRAP always via
task_work.") in v6.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [34dc983cc1628dea5054baa8687477cbb8683e28]
stable/6.12: [17f68b0dc230cf4dc8d07f77f7e2410affe22196]
stable/6.18: [2a02b19871f34679772c357db82945dc321c1e6b]
stable/7.3: [2247a20d6aa24ff7f2e774868cc680dbe3fdf008]

CVE-2026-161683: btrfs: fiemap: deal with inline extent in
fiemap_find_last_extent_offset()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161683

Introduced by commit ac3c0d3 ("btrfs: make fiemap more efficient and
accurate reporting extent sharedness") in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd573263740371f76cad610cbcc70629b27f6c0c]
stable/6.1: [e2514958c800582998c73fada1175c1e6135ed57]
stable/6.12: [cde35072dcbcacaa446e408a909880d5ce51f7a9]
stable/6.18: [234ee51f2d4d6f05d5263ea424f9ff2f8a3537c3]
stable/6.6: [e254e8cae9af25c7d83c70cab4306c0925de8259]
stable/7.3: [d8dac89055052eb907efa5f0182fe5d68551998e]

CVE-2026-161684: s390/cert_store: Check key_lookup() return code in
invalidate_keyring_keys()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161684

Introduced by commit 8cf57d7 ("s390: add support for user-defined
certificates") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a102f513a68ef6771e1cf107c7f98985686ad71]
stable/6.12: [e20758602baca321fd6acff508d904c99667e7c2]
stable/6.18: [4d74a034c4bb12b1a09ff422a3106e4332b4d4fb]
stable/6.6: [7d71d0e07f7d7817157e8d83ad9a389457f6e885]
stable/7.3: [b25a021675d4fabe2ba11d0af80a7dec6c17a0a8]

CVE-2026-161685: Bluetooth: hci_event: Validate sent command length in
LE Set Ext Adv Enable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161685

Introduced by commit de181e8 ("Bluetooth: Impmlement extended adv
enable") in v4.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad7c1f067df2772d73a3a34218a8f5db57ceb41c]
stable/6.1: [81af034c3703a437f730721393ecd218abc90d1d]
stable/6.12: [4d46f1295a52786abe5e830a28dbd5da2ce71338]
stable/6.18: [4b480921f731d3d71ef3bf7f71ba0eafff599f94]
stable/6.6: [041126db7ac1317c3152078b224ec803369bf7bd]
stable/7.3: [80ec409e8537d9ee21079e91af287f83bace23c3]

CVE-2026-161686: ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161686

Introduced by commit 3117bb3 ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI
and platform drivers") in v3.17-rc1.
Introduced by commit 36124fb ("ASoC: fsl_asrc_dma: Fix dma_chan leak
when config DMA channel failed") in v5.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [0d02516a94b47637acaad8e7a83c3a810402e70a]
stable/6.1: [bb5a2af76b206732e31065ee9980c5ca897a0a9a]
stable/6.12: [b0e08e1144c697a487208d7c6de0184118c5289e]
stable/6.18: [1d6ddc61915443a005094d12e606da624703be63]
stable/6.6: [8b8e1ebd9bcd16df449f7f2ea1a29eac417d6489]
stable/7.3: [4ba998aec028fcaa65128dae39bf61dccedb52a8]

CVE-2026-161687: smb: client: let umount -f stop waiting for
reconnects on hard mounts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161687

According to the .vulnerable file, this bug was introduced by commit
7b7abfe in v2.6.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f8ea398448ce4adf32493649ab6665ab1f858d10]
stable/6.18: [e71308f96bbe6ffc6a8f8264d9578380d99d84cc]
stable/7.3: [58d372071f1f2ca1a8683d43e7433e34a459f2f9]

CVE-2026-161688: smb: client: don't fail writeback preparation if the
task is dying

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161688

Introduced by commit 3ee1a1f ("cifs: Cut over to using netfslib") in v6.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [29ead886deaa1344a43ab68b1ea305ea2c86c378]
stable/6.12: [84d7e86a84129f5a79a149ba4aa6f0e011fdf806]
stable/6.18: [4036fd9b83808d1be9b35520c517db58d32d63ef]
stable/7.3: [2504375fac5771807ffee85023e1efe3649155e2]

CVE-2026-161689: fbcon: Avoid cancel_delayed_work_sync() in atomic context

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161689

Introduced by commit 3b0fb6a ("fbcon: Use delayed work for cursor") in
v5.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3a3f241dace3d4a775e1401b53a3f6d304534f0]
stable/6.1: [014276b5619cc6ee3b7ea70a434b40e13a7de4f9]
stable/6.12: [ee6a860e7dc5a02c9397912567d7c74f4be68784]
stable/6.18: [03cfbbf124233f5b891168f242225f8e82bc89c2]
stable/6.6: [f849a3c579dd40a1b0f48124aad002a151ee5c06]
stable/7.3: [57c76b3a32f5ba8617e43faca6eaa3e8ce6e015e]

CVE-2026-161690: jbd2: set JBD2_LOADED under j_state_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161690

Introduced by commit 470decc ("[PATCH] jbd2: initial copy of files
from jbd") in v2.6.19-rc2.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [40e53dad45a92e932156de23a69c991f3e2512c9]
stable/6.1: [6941a841be4f36ea1e3a32a3470889024ea26af9]
stable/6.12: [341b617ebd24b4440c0bfb659c951e5b2a132bc7]
stable/6.18: [d640d01b0007156a2cdc6f7cff68afa248e3c615]
stable/6.6: [9d897f449323feeafc66e9b8d0a9fd79c2cedea5]
stable/7.3: [b56c61b3771cfd0eb6ba8357e60eb416cba1b8e0]

CVE-2026-161691: usb: host: ehci-orion: fix the probe without DT

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161691

Introduced by commit c63fe1c ("usb: host: Add ac5 to EHCI Orion") in v6.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ec58903a6edd763948653d1b04d3515804fccbe]
stable/6.12: [0f56a8ce33ab6c155485c4224c6469f02f261c8a]
stable/6.18: [7567fd9f6bcd07927c14f317fd4cc11a183d44eb]
stable/7.3: [cbd858951a169db0f885ca5d8c85a9d4b6899000]

CVE-2026-161692: usb: dwc3: host: fix props[] overflow when all quirks
are enabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161692

Introduced by commit 8da7644 ("usb: dwc3: Specify maximum number of
XHCI interrupters") in v6.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81cd3d5170197e618526927d23619ae6ca22a2ae]
stable/6.18: [fdda89bac7f1cc00a5b1f3844bb12492ca6b9113]
stable/7.3: [18bf00c6fea479446f1cc8049b3e610c8fadd6d7]

CVE-2026-161693: usb: dwc3: host: fix dangling xhci pointer on init failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161693

Introduced by commit d07e881 ("usb: dwc3: add xHCI Host support") in v3.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a3fee4e3cebe7094864b0c9d0a6176fc7941ff45]
stable/6.1: [d6e626757e49a49e34cd90040e0a107ad13b1905]
stable/6.12: [10c66eae27bc4381e7fe8829ebf3498d65e477ef]
stable/6.18: [e268ce18c8bc767adc04301086344d72f0c21040]
stable/6.6: [5f89d18de23884c5f75af118bb19acb5a2bc5521]
stable/7.3: [e314ab584400d38502cf3712921966529075ff64]

CVE-2026-161694: usb: cdns3: imx: fix kernel panic on remove due to
kfree of static platform_data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161694

Introduced by commit ff6d6e6 ("usb: cdns3: imx: add glue layer runtime
pm implementation") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce05cc49d8c4d41549f53c382a1588a43cb1c0be]
stable/6.1: [b72a74802d03e44b17e71f75ed30f6ca45aa2e06]
stable/6.12: [7e16ed4c6b578f116eaea23114840cf3b3062726]
stable/6.18: [b7cca362975a7d816669192f787003b8070c52b8]
stable/6.6: [631dd9773920d94bd0fbfd5c3653c08d66ccccd5]
stable/7.3: [a792cb51a4029ac0272741b00a7efdbd0b7b5f4a]

CVE-2026-161695: USB: gadget: Fix UAF in gadgetfs_fill_super()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161695

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12-rc2.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a784e99201af43d07fcd5cebd4ac00c1c7865443]
stable/6.1: [2b7f304a3a93645c0ace23e60882f61a9a6277fc]
stable/6.12: [54a9935b1ef003cd99996cc17c64ed1a5e105e6d]
stable/6.18: [c26d2f1e5219236d02e8b9a24bf12c458abf42f8]
stable/6.6: [0d9502205e27c718012fa387d80720b225637cf4]
stable/7.3: [479649a16383ea245a56a302f8bfe53a2fffb83d]

CVE-2026-161696: usb: dwc3: fix use of destroyed dwc->connect_mutex on
gadget exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161696

Introduced by commit 1ff77cb ("usb: dwc3: gadget: fix IRQ storm on
invalid event buffer count") in v7.3-rc6.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [b2fdb6d0bb146b84479262492cc94796b4d528a6]
stable/6.1: [7e984b80e243ecc475bf75e922753b3ca338c146]
stable/6.12: [6940ed599dd0ffddd31ea0e6426d13a27165e484]
stable/6.18: [9d03e8c9fa1bca5e2fbf1ab943127fe8d1a7039a]
stable/6.6: [f0941b7699dda2f4578ee123fa30c647a2a69d7b]
stable/7.3: [b1f5676f61ed84536ec0d3c88b3815fdedd11d20]

CVE-2026-161697: usb: dwc2: gadget: fix off-by-one in ep_from_windex
bounds check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161697

Introduced by commit c6f5c05 ("usb: dwc2: gadget: add bi-directional
endpoint support") in v4.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [232ff0632f8ca3f212c3fa97521419a640f9c8f3]
stable/6.1: [5f62e5b1884eaff4ed81eeeb65ae784d54a74fb7]
stable/6.12: [ed8cceb1a76b1e2f969b6672bbc34680860bd105]
stable/6.18: [9415439014d1b5886ca24089820c6adbe1f8b9b0]
stable/6.6: [1eb0b870d3e0937031289a84ea723d4120f26aed]
stable/7.3: [6ec51b252eaf64ece0126e12ad6535241b2e5f79]

CVE-2026-161698: usb: gadget: u_ether: Fix NULL pointer deref in debug logging

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161698

Introduced by commit ec35c19 ("usb: gadget: f_ncm: Fix net_device
lifecycle with device_move") in v7.0-rc4.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [018e3bf95e6360b7d528d3094b5302fb4e2fbed0]
stable/6.12: [4015f6384124c29cac645a6392a66ecbdaaf755b]
stable/6.18: [87e4e389f0a11ea26e2a7956f4ebd17f54709926]
stable/6.6: [a569a42e8a257c087752e1bd3ec6ec7e91f5a0ca]
stable/7.3: [a83f0fdd2bd239ebb6dadc6ec2dcd9104c95d836]

CVE-2026-161699: pmdomain: rockchip: Only put clocks that have been
successfully obtained

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161699

Introduced by commit d8b3847 ("pmdomain: rockchip: fix clock leak on
domain probe failure") in v7.3-rc7.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/5.10 cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12
stable/6.18 stable/6.6

Fixed status
mainline: [c671660ea0afeada9b6694a5a25a276bbb81e2dc]
stable/6.1: [a432155d4729d5ff4b978f3b365aef158f898664]
stable/6.12: [997a49eb18f08e91f601f6917e54a576578a1351]
stable/6.18: [30026e88c0458e24349c4e573048446b49f4a257]
stable/6.6: [a04057703ba8ca4cf646b56caadbc5968e273e72]
stable/7.3: [7b2113b1161e04c783407752716c8ac4d2ebc9f8]

CVE-2026-161700: ptp: vmclock: keep the device state until the last
file is closed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161700

Introduced by commit 2050327 ("ptp: Add support for the AMZNC10C
'vmclock' device") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e6474ead54b8acecb8b0462dde2d77f46d2b7dc1]
stable/7.3: [85bfc47084a0bf673bd153922f7ecb201b3e0fad]

CVE-2026-161701: xsk: set network header on skb at generic transmit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161701

Introduced by commit 3914d88 ("xsk: Respect device's headroom and
tailroom on generic xmit path") in v5.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [ef7bf0628915c18d9391fb0c1fa78b581ab2c4be]
stable/6.1: [f5af49d499465e621159b99382de3ef9594b3c6c]
stable/6.12: [aa642fce3de7e20cf9ede4342362a4e4430303b1]
stable/6.18: [591fb85f022f15d2fa348e82f55ae07e509a0630]
stable/6.6: [96fb3f21d4e4400405d3e842b0d982bc0c2d860d]
stable/7.3: [7bafeb4adf7a734edc993dc823e23e0f0dc95ed5]

CVE-2026-161702: lib/buildid: Check FMODE_READ before __kernel_read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161702

Introduced by commit 777a856 ("lib/buildid: use __kernel_read() for
sleepable context") in v6.19-rc6.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [cb634df2b91e1f9c9ee476458b2757ca31188cc9]
stable/6.12: [14ec20ce978b0f16e557efa5703be147191d49f8]
stable/6.18: [03ff70de412c1909facfe17aa6e06118c2ad1e3e]
stable/7.3: [347415b6264224d102c90ad95f382b54a663e0d8]

CVE-2026-161703: gpio: ep93xx: skip IRQ state update before resource request

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161703

Introduced by commit 4250958 ("gpio: ep93xx: use handle_bad_irq() as
default IRQ handler") in v7.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4d2c4f14086400519d45ef0611c8ea4b0ac39e4]
stable/7.3: [f87700bd859023f436d9b9c36293bdd7601149b1]

CVE-2026-161704: tipc: require a NUL-terminated media name

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161704

Introduced by commit 46f15c6 ("tipc: add media get/dump to new netlink
api") in v3.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a459df8f58b768e97b3916c2fe1b448c423ed46f]
stable/6.1: [1a3b49bd5bd1226163537c0149c0b32930a15924]
stable/6.12: [447c4c2b2f04af668a1ecdba5abf232a8b4ca672]
stable/6.18: [445e98f0c8f93ca6baf1e5b55612bba29e953c98]
stable/6.6: [caaeb88ed3aff25c2eaf0179b1f8e0073371e094]
stable/7.3: [d0ed108a36d654f7a983f6cef9b814d74a468602]

CVE-2026-161705: iomap: don't update i_size of block devices on buffered write

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161705

Introduced by commit 487c607 ("block: use iomap for writes to block
devices") in v6.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dfd4ce60416c46e4ce997300a77c54029d2f25e5]
stable/6.12: [93bc447ef4406777d1236eb7eaf74faa217751b7]
stable/6.18: [560a2856a3e1a0c0d212b975baab58f067e73155]
stable/6.6: [ec0c8cebeb447c34a5b577a3066f2ee99a05d44b]
stable/7.3: [2260478468acaf291505f07f88ea4f9cefad58fb]

CVE-2026-161706: ipv6: fix MSG_SPLICE_PAGES with a dst trailer in
__ip6_append_data()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161706

Introduced by commit ce650a1 ("udp6: Fix __ip6_append_data()'s
handling of MSG_SPLICE_PAGES") in v6.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fad0d57b12f6979bc0127f0a4f704c6d7177ca78]
stable/6.12: [8a580658317ea73e6f4f6b6119e8bdd229dda14a]
stable/6.18: [b62cb523fa7345f0557b7c87daebf6ced1e148d1]
stable/6.6: [36b6bd7282506115260332e281720b0b5d870274]
stable/7.3: [81412fb3620d5df220ef62a2dc5eafe8d4b01291]

CVE-2026-161707: fork: Don't let copy_exec_state() fail before
rt_mutex_init_task()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161707

Introduced by commit 6b1c66c ("exec_state: relocate dumpable
information") in v7.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c3668a2081d1f10832b7e2f488d2c44f50eace3]
stable/7.3: [09197d4edc60e9854e532bc8d5af982f40a76896]

CVE-2026-161708: Bluetooth: RFCOMM: hold port reference during TTY registration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161708

Introduced by commit 5b89924 ("Bluetooth: Release RFCOMM port when the
last user closes the TTY") in v3.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3f785ac73b3abdc9c2f8353df4c5565fac7f1bc0]
stable/6.1: [66dd9d4762de1844eb26ee103ef435ab25cfeb0a]
stable/6.12: [5141a380bc5e7eca30d759e87041efe8cd682b06]
stable/6.18: [a640b4a259ff1ef261a1416f00b44d76c47aca88]
stable/6.6: [2074a28e815173618eaf8da9099e528eb61069cd]
stable/7.3: [1d90cc0e40577e038f5edbf5f5a47c80910bc819]

CVE-2026-161709: futex: Don't check lock_ptr of an unqueued requeue-PI waiter

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161709

Introduced by commit bc7304f ("futex: Prevent lockup in requeue-PI
during signal/ timeout wakeup") in v7.1-rc2.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [8c85b034ff02a8fa6ec0111c68a049e992ca29ef]
stable/6.1: [4682f00521b83f21bcdecae20fbc68adcf09c567]
stable/6.12: [17a586d2da5e731072c1ca61a45f51eb9407a7c7]
stable/6.18: [ba37d30e7876d55d4b0d76a99d4c17f9ef1a36d2]
stable/6.6: [226af744948e7decea5c44fbb8e829a685aa1efc]
stable/7.3: [5355d0e2694b39a8c94ec02d215ad17fba904de1]

CVE-2026-161710: efistub/x86: Fix the size type of the Apple properties protocol

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161710

Introduced by commit 58c5475 ("x86/efi: Retrieve and assign Apple
device properties") in v4.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b2210d8ad09eaad479a91835493cfbc54e5384f3]
stable/6.1: [4159e0a6269cdf78af6b2e8033ccd5b61bd798db]
stable/6.12: [8b0157ad257b3b089af61fd143324ac2847c17f2]
stable/6.18: [fdd3f74b4e4a0889976d2df5fe82010dc3e4d438]
stable/6.6: [044e6cd2eceb96b0edc4434e6ed2be8248019c9f]
stable/7.3: [eacc4d0883536b08fb9ed7aa333d106a2b558c88]

CVE-2026-161711: mm, swap: fix potential NULL dereference when trying
a sleep table allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161711

Introduced by commit b197d41 ("mm/memcg, swap: store cgroup id in
cluster table directly") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [103e9222968e9fefcdf8c4be0c60c647e0577e29]
stable/7.3: [751dddec9ed1d6185b58463815a9ff8e2b339e45]

CVE-2026-161712: kernfs: recheck of->released after acquiring the
active reference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161712

Introduced by commit 3c9ba27 ("kernfs: Fix UAF in polling when open
file is released") in v6.17-rc6.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [8996b7c8174a28ea4a490833c04b99bb08c3f84f]
stable/6.1: [0d3a52fe8474ab683c65b5330645fbddd3c035a7]
stable/6.12: [1df51394f0c119d48d4b5e0a7d3b509fbe2825c3]
stable/6.18: [aa6caa4199155bde55dca4de11532504ed72bf2d]
stable/6.6: [a534ba79c55806bf2f3837a674225f55201558a5]
stable/7.3: [25d1b09600c6ac4d9f96a7c0cbed1e0fdad7e95c]

CVE-2026-161713: mm/vma: drop mm asynchronously in vma_start_read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161713

Introduced by commit bee9ef4 ("bpf: switch task_vma iterator from
mmap_lock to per-VMA locks") in v7.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [44926897b6c21a5fc2ab034bf0b72d358309655c]
stable/6.18: [3b2c62129299c338c7cddd4b0de543a4a40b529f]
stable/7.3: [65d98e2c316a69bc923715cd4b86b1fe80cc4da0]

CVE-2026-161714: x86/mce/amd: Fix bank lookup in amd_mce_usable_address()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161714

Introduced by commit 821f5fe ("x86/mce: Add support for physical
address valid bit") in v6.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d734667216e3fe13f0d81231f0e5691816ec42f4]
stable/7.3: [6c1e267b582e4e66d42b2bfa83a7ee44108a0766]

CVE-2026-161715: netfilter: conntrack: prevent helper extension relocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161715

Introduced by commit 857b460 ("netfilter: nft_ct: add ct expectations
support") in v5.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9efdefb098e568d077a0a6223b1de27aab44dcd1]
stable/6.1: [acc05f6ed3e842197643c621c3be81ba2ffb3681]
stable/6.12: [041f42b4fad1e0c98f136e7ecae31cc89aad7647]
stable/6.18: [873849c36ef54dbfab80bc38eb0b3f1f04f4febd]
stable/6.6: [0beab76bbb3b1c1b6640662da0bdc8f1ab3e2546]
stable/7.3: [9810c71fff024d0d9582c166c60f8d4d3fb2967e]

CVE-2026-161716: Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO
dlc->session dereference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161716

Introduced by commit bb23c0a ("Bluetooth: Add support for deferring
RFCOMM connection setup") in v2.6.30-rc1.
Introduced by commit 46f8ffd ("Bluetooth: RFCOMM: fix NULL dereference
of dlc->session in RFCOMM_CONNINFO") in v7.3-rc5.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-st cip/5.10
cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12
stable/6.18 stable/6.6

Fixed status
mainline: [77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60]
stable/6.1: [10b3566ea3eb292057bf451947a37379d4c5a616]
stable/6.12: [5fda5e28e4a8d17fa63eda3a0ec09afac4c2eace]
stable/6.18: [33328be56a4e2aa7d46b5e9db14a8db3966d8baa]
stable/6.6: [8a6e31fc441dbcebe52723523811d058b36d43cc]
stable/7.3: [67fc295105efd17d7e83f14814aa7f635a21e6a8]

CVE-2026-161717: mm/swap: skip relocation of tableless clusters

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161717

Introduced by commit 07adc4c ("mm, swap: implement dynamic allocation
of swap table") in v6.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f6f10d976c8ad7c96c33eb90ef071e15f79010b6]
stable/6.18: [993489a3ad303e30007bef601bac2d0c1f16aaeb]
stable/7.3: [d55d8e8fc2eb496a4946baa2f6ebd85e15505c7b]

CVE-2026-161718: tcp: purge Fast Open RST queue when listen() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161718

Introduced by commit 0536fcc ("tcp: prepare fastopen code for upcoming
listener changes") in v4.4-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [342e62fd34c2674e82bffc89cb5c7091924986d9]
stable/6.1: [2bd0758af66a6fd05606fcabf9dcc370c8a18482]
stable/6.12: [fdc589c09c404c6d661a620d6f928f63bb805564]
stable/6.18: [949c7e8e73704c34af1595dcdbe5fa1992019d4e]
stable/6.6: [4057f7708c8887816eee3ced000d6952a4931ffa]
stable/7.3: [4a07f82b7381d8a2e4a0605b0fbf3b64f70deb7c]

CVE-2026-161719: tracing: Fix trace_event_file leak on read-only instances

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161719

Introduced by commit 2c79da0 ("tracing: Make the backup instance
non-reusable") in v7.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e78d3e4a9d72dbd17395118ae896b2a4d2da546d]
stable/7.3: [b84d5aacde421b283463101b88d3bdb30db6facb]

CVE-2026-161720: xen-netfront: unregister the XDP rxq before
destroying its page_pool

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161720

Introduced by commit 6c5aa6f ("xen networking: add basic XDP support
for xen-netfront") in v5.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [98a283a1f3d66342eea6d766a836eaf23694e0a0]
stable/6.1: [0f6096add671785e0539bad9e0a25ed60c23b88f]
stable/6.12: [611dc5d1ce8d62547398841bb5002bcf10d16d75]
stable/6.18: [077faddca4e1d3ae614198b925898bce967da1c1]
stable/6.6: [ff32acd2e7d7743ecee8a2668f9170003b30aab1]
stable/7.3: [6f4929ada49aa07bb3b56ef160af9e87782915db]

CVE-2026-161721: net: lan966x: return an error for XDP frames that are
not queued

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161721

Introduced by commit a825b61 ("net: lan966x: Add support for
XDP_REDIRECT") in v6.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0651cae60e847cb947311167cf1325bb8ab64d31]
stable/6.12: [339c9365b97720a4a1df6deacce189d809bad4c0]
stable/6.18: [c2d03318e3e09f36477b9eb2f49e9aec25ddbf63]
stable/6.6: [cf12cde1fd3ec8c6c5b33bccda0756df594a0ad0]
stable/7.3: [37730fbe2b87cb798669ea5f2ce7ba2e3c722430]

CVE-2026-161722: KVM: x86/xen: Pin kvm->mm prior to borrowing mm when
setting event channel

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161722

Introduced by commit 14243b3 ("KVM: x86/xen: Add
KVM_IRQ_ROUTING_XEN_EVTCHN and event channel delivery") in v5.17-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d6d94b952ac457d3c34aad172cacf00ef01eef8c]
stable/6.1: [ee5d04c23c3cbcbcd809d181ddbc29ab7cbaea69]
stable/6.12: [a967ba308633df3d8f45649eecc3b1cae3d3ad58]
stable/6.18: [d9dc2af9dc457a89b732ccae0ab4d4847f901ef1]
stable/6.6: [f2e5533823166160c12c1e3456e29cc21ab7b814]
stable/7.3: [f9cd34f7b26476f8a9f50e39c65733fc07c337e4]

CVE-2026-161723: tracing/filters: Use atomic bitops and READ_ONCE()
for trace_event_file::flags

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161723

Introduced by commit 0fc1b09 ("tracing: Use temp buffer when filtering
events") in v4.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86020484c0cf36a72ab998274d051f9a14ff4f40]
stable/6.1: [6da97d379e0e8cfee317565ba4f2ad9f04e41048]
stable/6.12: [d604006e37ca438edcd2d759631c445e68b94a07]
stable/6.18: [1d363bae94de8165a59ba143ada3534002133e22]
stable/6.6: [84c28cbbab901e1fcb38eb9547843e8a3d068f3a]
stable/7.3: [95b6f1f3db29ebca54944dee4ab8123d1011c9a8]

CVE-2026-161724: bpf: Fix stale skb->csum in bpf_redirect_neigh()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161724

Introduced by commit b4ab314 ("bpf: Add redirect_neigh helper as
redirect drop-in") in v5.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e52523bdef238da29c42b6eff1dce00b09685fe3]
stable/6.1: [3cd96a5b261d503b47547ee376893f7760d3abd0]
stable/6.12: [5d62ba14d2d39fab65a4b3ea72cd955f1fa8fcea]
stable/6.18: [9818e5f5f72776f39dd4b17377309a53d2d7ece0]
stable/6.6: [77cbe269d3461821fd007a01b91fb639d6cca95a]
stable/7.3: [1f522046d6a6eb6aaa395087ea16d05b456ba819]

CVE-2026-161725: gpio: virtuser: refuse the atomic attributes for
lines that can sleep

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161725

Introduced by commit 91581c4 ("gpio: virtuser: new virtual testing
driver for the GPIO API") in v6.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d6b9cf7be9315cde6470a760d047c3b358625dc1]
stable/6.12: [9b8e78873bc97c86a68fb5fb4590549f8f8c9f48]
stable/6.18: [aa1d5f712e438547b8246fc548710bfb41b06a37]
stable/7.3: [2a94c4cafc1dd9edd8d1e4fff8bc4bca45f5ab5c]

CVE-2026-161726: net/mlx5: Fix left shift overflow calculating sf_bar_length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161726

Introduced by commit 90d010b ("net/mlx5: SF, Add auxiliary device
support") in v5.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f8829325889c7d2a600f2fcc8b4b89085139eec]
stable/6.1: [18c0579f5df381bc3427f39637b424714c7c055d]
stable/6.12: [f9c73ba4b78f93d53a6b38056b9b4770460b080c]
stable/6.18: [8b96eee2fdb5655f9567340c0b6c85c898a45f68]
stable/6.6: [a6aa9f80232b27a861eada69e22413e6c9e9a4e6]
stable/7.3: [1902bba0aa97ea95afa847ff22fac8cf065e2782]

CVE-2026-161727: tap: do not take consumer_lock in tap_sock_destruct()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161727

Introduced by commit 362899b ("macvtap: switch to use skb array") in v4.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b0d3ff0f5a22f6cbe8816815809b2ac6ceac00a1]
stable/6.1: [efb1ee861f4a3bdbe43734cc54dc9790dedc8766]
stable/6.12: [678cd396ce741010660f03be7d473df5b66bd095]
stable/6.18: [d419efb8f43c0d577b7c0ef4e6551936170d33f6]
stable/6.6: [f11317844bd043dab1bab0b828c54cf86ac081dd]
stable/7.3: [49504f4e504d49a411361b53a898311a092017fa]

CVE-2026-161728: tipc: initialize the whole connect retry delay

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161728

Introduced by commit 6787927 ("tipc: buffer overflow handling in
listener socket") in v4.20-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b978a3a745a650488570a957256f9c1d06621bf7]
stable/6.1: [7a026c44711e8376bc97652ca8f8929a61a26cfe]
stable/6.12: [8286eb946b41a2806db8030ec9bef494467debc1]
stable/6.18: [24e3bd20b660bf8604eb92d95f4f39629a57c7ff]
stable/6.6: [d4b9a2c747d76178fea1d11528a9e9801e3a20d8]
stable/7.3: [fefb9bd85de6f832d8d9c1b664f99b709e668bba]

CVE-2026-161729: bpf: Don't use an unset inner transport header

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161729

Introduced by commit 33be492 ("bpf: Use the inner transport header
after a decap") in v7.4-rc2.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/7.3

Fixed status
mainline: [90224f13bdc7046a0ae1ead05253bc096c13ef10]
stable/7.3: [86ae121b565040cc47b97917c672f1549adcd311]

CVE-2026-161730: ipv6: skip walkers of other tables when a route leaves the tree

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161730

Introduced by commit c71099a ("[IPV6]: Multiple Routing Tables") in v2.6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e16fbd6c96b58d0684cf4f08c309cd114b66283]
stable/6.1: [a63f0ec440c98c60a872f79aae6714f8ea54ad1a]
stable/6.12: [300fa13c24bcf0ef9db95f5711949294f9a7e8b1]
stable/6.18: [c65ef1f5535ccd3e394de5e314ec78887849d4f0]
stable/6.6: [66974d9219fd18423dffc25b758361876f682783]
stable/7.3: [aa3f6c82e2f1814774594e2beda6d7d04df38b39]

CVE-2026-161731: nvmet-auth: store the DH-CHAP key offset instead of
hardcoding it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161731

Introduced by commit db1312d ("nvmet: implement basic In-Band
Authentication") in v6.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62dae895f986f7459fea1deebd89a0bce76a886f]
stable/6.1: [1ccb305b49fc1888ccd9a2f5728675b5b2d535b5]
stable/6.12: [2d7ef948611df92dd34f02667acda4912e7a40b6]
stable/6.18: [dcb66dd607052b05e8d360c85ce1a60b83cbd227]
stable/6.6: [9141da6483b7086d976df1a39ca5705d6cc8e753]
stable/7.3: [c5387db6ca6d841c43c64b3171ed2c4ec16f7c53]

CVE-2026-161732: smb: smbdirect: don't let concurrent teardowns move
the status backwards

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161732

Introduced by commit d856148 ("smb: smbdirect: introduce
smbdirect_socket_schedule_cleanup[{_lvl,_status}]()") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [571b54ba0fd217c5e14bb446fa54c7489362f88a]
stable/7.3: [3732e506888c121c2f4cb41e1b490613b7f9e438]

CVE-2026-161733: smb: smbdirect: don't let the connection setup
overwrite a teardown status

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161733

Introduced by commit 1adb2da ("smb: smbdirect: introduce
SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()") in v6.19-rc1.
Introduced by commit dc691b9 ("smb: smbdirect: introduce
smbdirect_socket_{listen,accept}()") in v7.1-rc1.
Introduced by commit 5c171c9 ("smb: smbdirect: don't hand out already
failed sockets in smbdirect_socket_accept()") in v7.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18 stable/7.3

Fixed status
mainline: [869dfd99deef4de3a5cc8627d8b26734c0b91c1c]
stable/7.3: [c59fe227784a871d39190447143cc086da17ceb5]

CVE-2026-161734: nvme: guard nvme_strlen() against all-space strings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161734

Introduced by commit 2f0dad1 ("nvme: add bug report info for global
duplicate id") in v5.19-rc3.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5819086dff9a5662425f45997fc95ca0e62379be]
stable/6.1: [9536272da15d61dbacc7a122b0e40f851ea65fc2]
stable/6.12: [3d31d661af75e1853e798544b37e6e32ea5c9232]
stable/6.18: [baef2aae1b27149ab08c669f918c9325944578db]
stable/6.6: [bb83b85b28b60a1befa58617a7977d8237380ef1]
stable/7.3: [7adb815930bfcdab7048969d3a2e11b97e9f2e87]

CVE-2026-161735: firmware: stratix10-svc: Use proper atomic to fix
possible double free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161735

Introduced by commit bcb9f4f ("firmware: stratix10-svc: Add support
for async communication") in v6.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4b00d3b2f84324af9732d663cf0d228a074a37b1]
stable/7.3: [e279b0db2084ffd76d5794fc2c7abc5d7d0e6814]

CVE-2026-161736: usb: gadget: f_printer: use the active RX list in soft reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161736

Introduced by commit 25a010c ("USB: add Printer Gadget Driver") in v2.6.25-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b1b2382b2df42e5ea347b952ea7211aed7853cd3]
stable/6.1: [d560452e0aca7af9455da894d43df31e2b59c335]
stable/6.12: [ac574ca27f70b0322a8b2360d0f25ea4153abbe9]
stable/6.18: [cc877ed8cbab161db5a8ad2793a898be7f4dea57]
stable/6.6: [6ea06d57e9d3dc0d29ee7e41ee50c2c35aec93f9]
stable/7.3: [a6fd2faa404b094d9d33b6d49c05bf0dda798d35]

CVE-2026-161737: drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161737

Introduced by commit 55991d8 ("drm/xe: Fix build_pt_update_batch_sram
for non-4K PAGE_SIZE") in v6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [12c25fd4c2db61014c3f80447b94ae49dc1b1685]
stable/7.3: [189050ccc82a8760b052f9deb3b400c52a31a17f]

CVE-2026-161738: ext4: fix the logical block counter overflow in
indirect migration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161738

Introduced by commit c14c6fd ("ext4: Add EXT4_IOC_MIGRATE ioctl") in
v2.6.25-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e04e396207027060055119ed45925bc89843a12]
stable/6.1: [5429b22b9f4b46a26c445cd7349aecbeff50c725]
stable/6.12: [4ac777422c81881cc37817c765b28d97f2c2e0ef]
stable/6.18: [bc4d5f784812ffc4954662ab82a7aeda9af9053f]
stable/6.6: [2ff56221310a5e3f8d422cbe913af3c220eb7bc1]
stable/7.3: [e12dfb92fe2d77a9248aefd5a3f92ec3f9e81e36]

CVE-2026-161739: ext4: check return value of blkdev_issue_flush() when
initializing inode tables

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161739

Introduced by commit a107e5a ("Merge branch 'next' into
upstream-merge") in v2.6.37-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a72b083d8bcdb37bff6d42da679df528b16b452]
stable/6.1: [d808255a97f1fc2db2eb3a72d71ad2367967a5fc]
stable/6.12: [0f9dafa90ba07033be2c1c0db24288bc2ef7a247]
stable/6.18: [e4537c45f73c94c5edab73cf13cbe5b6cfe2a60c]
stable/6.6: [775c74ca013529363e74b8c2f043266b53fedc08]
stable/7.3: [14f3fc090bd349bdb9d30e34024112b30d34690c]

CVE-2026-161740: ALSA: hda/realtek: Fix incorrect fixup definitions in alc269

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161740

Introduced by commit 35fdc6e ("ALSA: hda/realtek: Add subwoofer quirk
for Acer Predator G9-593") in v6.12-rc5.
Introduced by commit a4517c4 ("ALSA: hda/realtek: Apply dual codec
fixup for Dell Latitude laptops") in v6.2-rc2.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [e93088bd28c79c86290ea1c6e8460cf67aa09001]
stable/6.1: [7aa7cfd5c0938d1a52a2a32033f6286c452f5f85]
stable/6.12: [edafb638b608a2b5b64a995255784eaf804ecb9c]
stable/6.18: [91573e1deecc49cc97790e2735d892add1048572]
stable/6.6: [90f040ba0e082a2769202e700666520e5b0ea487]
stable/7.3: [d6f3a3688f10bb512d46561d78f5aaa60ba1f96b]

CVE-2026-161741: s390/sclp_ocf: Fix calculation GDS values length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161741

Introduced by commit 7eb9d5b ("[S390] get CPC image name") in v3.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c102427a00a2521b5a43bd4c9024de6d90b53c5]
stable/6.1: [077165e831bca1a59250b00c52a6f98fe4c2ec4a]
stable/6.12: [907ca4e4d6aceb7b2b0ebf0b52f943747f12c2a1]
stable/6.18: [c3ed883d53a8b7a4f68c05588abd56b9f194a52b]
stable/6.6: [2e631aa6493ab1e2c43738faaca7d457dcb7922d]
stable/7.3: [32f6d0bf02e58cb68b947da8637f5b1f2efdf096]

CVE-2026-161742: tee: optee: allocate a bitmap for all valid notification keys

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161742

Introduced by commit 787c80c ("optee: separate notification
functions") in v5.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a06ba9d002b09160f99b19996ea244726765811a]
stable/6.1: [a299a4c2ff99bb8ac1f3763b63970ad4012051ee]
stable/6.12: [c147bb890307b2d32f3c80a06f59d7c45294037b]
stable/6.18: [73779de9aea29133aa6ef901330df6ad05a1d0bd]
stable/6.6: [8ac5ee8be287a2b102e1cf5f4def1e20fd0180cd]
stable/7.3: [b2da239d87d463210dea8e3786f46541e5f42b58]

CVE-2026-161743: kprobes: Make optprobe optimizer multi-generational
and asynchronous

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161743

According to the .vulnerable file, this bug was introduced by commit
a30b85d in v4.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06e0d3b89da12f24ed5ed434acc8e2cb504f5e4f]
stable/6.18: [2e4e77ec4f78da4adb2b08bc527c8d84f2cbbe05]
stable/7.3: [4afa8044dbdd35e98be96a7a305bebe7910f1a18]

CVE-2026-161744: misc: fastrpc: remove dead context drain in fastrpc_user_free()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161744

Introduced by commit e85eb5f ("misc: fastrpc: fix use-after-free of
fastrpc_user in workqueue context") in v7.1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [e8ac43ce9e5e4e700ae6ecb627c631ae44a0f0e2]
stable/6.18: [e0ae27bb77194942a5008fc7d9307e9a6887d436]
stable/7.3: [f24d72abccc74cdbe716d9c4247c426ec24cafdf]

CVE-2026-161745: ipv6: rpl: unclone the skb before modifying the packet

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161745

Introduced by commit a2f4c14 ("ipv6: rpl: Fix Route of Death.") in v6.4-rc6.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [322fe17ee64e65bab4788a68f40879fe700a54ba]
stable/6.12: [fc89e577b7ae128eec30e014a6a6536c869dae8b]
stable/6.18: [0e9ebc4fd3606eca07fba64ed22ce25c74ed505e]
stable/7.3: [0fd6f4d8bf1ffdf77c0db1076a469ed933e41ceb]

CVE-2026-161746: ext4: do not accept rec_len 0 for block sizes below 64k

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161746

Introduced by commit afa6d5a ("ext4: remove PAGE_SIZE checks for
rec_len conversion") in v6.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [474b6405c0f6a29ab3ae749647c2bc06970bff53]
stable/7.3: [1cf55eefc2431bf4327b0e813aec59d8d2ed70d2]

CVE-2026-161747: fou: unclone skb before changing the outer header on receive

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161747

Introduced by commit 2346155 ("fou: Support for foo-over-udp RX path")
in v3.18-rc1.
Introduced by commit 37dd024 ("gue: Receive side for Generic UDP
Encapsulation") in v3.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [89ca1693647dd3118c4185a02044ec913a3e890b]
stable/6.1: [215f9b5f631508327b9ba66e184721fe0403dca6]
stable/6.12: [1ec2b31cc215bc6cd1c42ad55dedca2e8085fb69]
stable/6.18: [74f31eafe5d7f1b679f5787fa63ae7ad3a481e63]
stable/6.6: [383e52ba4e94d57853ab891d75fd360823c4fd2d]
stable/7.3: [c7709888661ebeebe5961d16ee8131b0c7ccac00]

CVE-2026-161748: bpf, sockmap: Don't let an SK_PASS verdict cover the
next message

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161748

Introduced by commit 4f738ad ("bpf: create tcp_bpf_ulp allowing BPF to
monitor socket TX/RX data") in v4.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f4c044966d6c896c46ea0fd929df3b7c06529ef8]
stable/6.1: [17d3ef0e335a9d844b8c8efe817411cd27d036d6]
stable/6.12: [6a1970b29e0a2588481c9ca0cf59c0d51323cc71]
stable/6.18: [0d12f1771252cd2f1d4554da41c0d34a94616b09]
stable/6.6: [5e51a277306035c79538d1e1258c7f9c20837b99]
stable/7.3: [1fbebe6bf825bc0b9e48c9ee706f3ed54d475fbc]

CVE-2026-161749: tcp: clamp RTT samples in tcp_rtt_estimator()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161749

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12-rc2.
Introduced by commit 740b0f1 ("tcp: switch rtt estimations to usec
resolution") in v3.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa472d53d9b7aaff384d25f4ca86540d63815113]
stable/6.18: [a426a323bde7e86be3ad2b783502ac04499d6800]
stable/7.3: [8378a7cfa5d4414ba8a12d7efaebc7d014fa2f51]

CVE-2026-161750: io_uring/rsrc: fix accounting for cloned buffers with
huge pages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-161750

Introduced by commit df0a525 ("io_uring/rsrc: add huge page accounting
for registered buffers") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [efde156d91ba123f5db61b2b47ca94a5dd29c945]
stable/7.3: [3c1a5691ec291f7141fddcde879257639b9ced7f]


* Updated CVEs

CVE-2025-68304: Bluetooth: hci_core: lookup hci_conn on RX path on protocol side

stable/6.12 was fixed.

Fixed status
stable/6.12: [7dc10e172d69e72b6be4a962b7957ccbdb67d099]

CVE-2026-146253: udp: only quit inuse scan early on identical
SO_REUSEPORT sockets

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [d7f433ce85f4542129fcdf26b4f2c8d2d4388e4c]
stable/6.12: [281022dff49536bce046bebcabf1e548cf77ab17]
stable/6.6: [4fa30d232d00f1a43046fb5ba5c8935e4f78ccda]

CVE-2026-146366: mm/rmap: avoid reusing batched TLB flush generations

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [227a1db6ad142b31081e56b4f496edf3d19e3332]
stable/6.12: [e5f281c8a70f25c487eaa4ce52171c0415f31d32]
stable/6.6: [e5c6d57440d48973c7336a29c9f22a652d53a895]

CVE-2026-157697: ovl: check ownership before changing system.* xattrs

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [7514842751aad9440b847b31aee0c747fb048b59]
stable/6.12: [970599bf948329131a10edaf968d9b2dd786fa03]
stable/6.6: [92f9a5c3873ed842f04fe839125911529822aef2]


Regards,
-- 
Masami Ichikawa
Cybertrust Japan Co., Ltd.

Email :masami.ichikawa@cybertrust.co.jp
          :masami.ichikawa@miraclelinux.com
