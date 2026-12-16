Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8899.1797462326294651147
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 15:05:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@miraclelinux-com.20260707.gappssmtp.com header.s=20260707 header.b=FjA8gyVI;
 spf=pass (domain: miraclelinux.com, ip: 74.125.224.51, mailfrom: masami.ichikawa@miraclelinux.com)
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-680abc553baso611403d50.0
        for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 15:05:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797462325; cv=none;
        d=google.com; s=arc-20260327;
        b=suXdMxzc0pq2Z0jUphMgEl+A2t09rhbe+MuBtJg2JkDlWzhUSQNWZwP6Vp3Wb5Tkni
         k4MNSKux3+0yLWPmRVnb2ogpjVLg9yQNNWbdq2KbhBDK73AB0EXlyz583YHSKp968yd6
         IpueOnr5tlkCG0uzWzGnZsdNWkVw5+adWF2M4mYmyRtui9mrpKbHmupBNIeW5wmIe1zi
         nPEjygfiZApv5SVP9e2D4906hnrC8dyidpp9mTlt7aUDY4obe43cLVQYLTEXag+A6PiU
         EbEEH58z9NrtemgtYR6gtFhtUbfVXutW7BZB+lgH3sw/2hfCkzPCSraTTFJr2uIrbIG5
         jhxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=RzPuRmMnwnmI63XGydcB7qWnukxXy274RKIrSJL5EzQ=;
        fh=pMdhRv1kyG5MNR0BUSVIPLHum9zPZW2mYB9oYwYp5mc=;
        b=LiMa+aSNh3t+qF47AUCYu0YnugFQaeEvSPxV0hC47yZWIRf1eJD1CDdfYk7LCQxJF1
         GEEoMRYOHRyIgBjTt79ffTORAzplPErchKbJPeS/BJQ4TPA8TP3D7lySgG8s1ITAT/+1
         Lo7EUejpyoxyOGU+ft3axGi9W1+RlnhhabssfQuRauwyob3FNfx0dwyJAcvLJ35HMD43
         wsW1+qCNKsXhDtkECdaZT/ZZFnKD89eYioA4AgQ1l+pPtbaLcm8cd/CkRdYl6v/wjK+k
         +n1CDGyeL85XOoATndRCuyOu1lbxg1x13Hl9/cKd8yIIt6FhI5D5ie4evO6YLKuSqwyp
         zUZA==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=miraclelinux-com.20260707.gappssmtp.com; s=20260707; t=1797462325; x=1798067125; darn=lists.cip-project.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RzPuRmMnwnmI63XGydcB7qWnukxXy274RKIrSJL5EzQ=;
        b=FjA8gyVIEhtXD2GxHpcLtiyZyaQMGIR4bu/Nh6mGDvny0aKezoKzbRUVrwQKwWG3Is
         vEQUSPC5K0jHL5uoX+/wgct/3BrD1Y2ORyXq+Q6MFqsnEsxTZb2KwHzlzBcOvmyjbrCu
         xEVG+2d2ZAS0EkCL2DDOrGJUXNGx5N5MHIECWR46N780+bAKVxfpiSQtJmBWJZktzDun
         SbBCLdGPqqO284Y4ah+Gk3kfTcP1nW1qhBotDcPDZJ/q53iIWxOOl424EP9A8u8u1xwy
         mv2TfWCmTWDRMEBNOH0uDeFkEtj7chdh7Q/iISR21wqyzKq66HfGuQq1TxNiT/73fMzy
         mrTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462325; x=1798067125;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzPuRmMnwnmI63XGydcB7qWnukxXy274RKIrSJL5EzQ=;
        b=I3yStU6DfITNvqWm5wZzORh1XKzzZ5RhbsWiNbANy7/2sFf5x/nAfJYmcxqZ4kReSJ
         84r7b5HkdjPa2psZWq7KKkAmfMT7wxDIzhQmy3N9h3Qgqd9O+Rahhr5fgitMTYLxkc38
         vvn/jFXJ+RPm1QCUmLaAC41rsjExQMuB5NX2LyNTmrvMZ89y8Xj1QnR7sUctMfVcckPv
         XppiGID0Dcy3BI60gL4JSLFeam0ccDrnx80kIy6N+h88SVsGLmVHfrUagx63P3g14Tlp
         igXP9qaGendc20+xTWfaM/4ga5i/d+AW5/9J9CbcrLLhdjnt63QKDSbBpLJNaGJPR0zj
         Uoig==
X-Gm-Message-State: AB4q+uEDI/tay9cmJdg4I3KtnbgGE5gygmsAueADqTJw6A5DuNrlkd7H
	aboTxorDFVPx5lFhzagt2o9O33BOMz+/wXkZKdNAhbVmLAP38hDFZ2f64F1dJb84T2e28MMWoUK
	1B/kp446ZK09NTrufouPH5MVLZpzGXwlRnF2uM8V8ftaJjHzPrUdvXsJ7aQ==
X-Gm-Gg: AZFdTZehOuaPxpDmfbfm2DtoRJ1AYG25W824To77L/cVoeXOaEWvsS0WksgypdtAPfp
	EDlyhzsm8TslAM6v2SIvzzNf7/BmR1ThAkyt1nX0tp0OHwJOAO0UTw1t2B77LmPNvq3swoTvM6n
	E99hjC6WowI8AfQmm9PDhRlv/6CTLtXipxIwtCqbBQAcc/cliwbCCvw4YQnvleYu5ontbU0H4Et
	MaWMmvfZHn6izqVLX/EnnJIK6NDKLuq4D9ZUCIZc0CekUr1uIz8bmG8o/T+sns3FUbPbeR1ThWN
	LDsucE4U4XmkiIXOF8WIiqj07+PI6T67Q6+V1pgcCoBhrguEbfoddV43HI+k4J4pC45buUGeHsE
	18KOMsCJ8N9A/wGQkpeCBtT22CSh2U7DnxKpv6IrSg64S1xs8+iInHNUk6syy+bEaOX47SImrYZ
	ilJSvQat4ujTwMRCWLkNpMgD6xx1HSYA==
X-Received: by 2002:a05:690e:1593:10b0:67d:c878:7dff with SMTP id
 956f58d0204a3-680b4f12a02mr515595d50.20.1797462320080; Wed, 16 Dec 2026
 15:05:20 -0800 (PST)
MIME-Version: 1.0
From: Masami Ichikawa <masami.ichikawa@miraclelinux.com>
Date: Thu, 17 Dec 2026 08:04:43 +0900
X-Gm-Features: Aa3M54oIuA6YwiMH27gZRfsSA0ysDti-OEtfOw2l7876Xorwls_NzobOrF-Q_mk
Message-ID: <CAODzB9pRzZLDbhcV_ZFmTTHzfnFAF0+66G=NCtNHWGN3ERv3Dg@mail.gmail.com>
Subject: [kernel-cve-report] New CVE entries this week
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 23:05:31 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25433

Hi!

It's this week's CVE report.

This week reported 318 new CVEs and 215 updated CVEs.

* New CVEs
CVE-2026-145923: xen/events: take xenbus device reference for events

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145923

Introduced by commit 06f45fe ("xen/events: add per-xenbus device event
statistics and settings") in v5.12-rc1.
Fixed in .

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d03e35d8317a1bf2d8c0878472c37fb0aa181307]
stable/6.1: [32677c4e49528dd6bd6e91378f46fdc7a2bdc120]
stable/6.12: [16c47eb5adcad9aee26f3df8a60d9281f06d083e]
stable/6.18: [32f2d674c0b1f5f0a803f6327bf29357eb2a4bca]
stable/6.6: [83dcfae13217ab4f97e14aa996f5973391dde9c8]
stable/7.3: [5c1bc78775bfa6cfe47278d0a52947a6d4e020ff]

CVE-2026-145924: xen/pciback: fix config space access validation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145924

Introduced by commit 30edc14 ("xen/pciback: xen pci backend driver.")
in v3.1-rc1.
Fixed in .

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dfcc1c2997bae07570f819a21d1a6cf4c904e955]
stable/6.1: [fe275168884f8f4cf70d95b4f2a26fff7a7aac3f]
stable/6.12: [97fed5b967f16fbafda217199ba17087a66da6a3]
stable/6.18: [9c77dbde5e2c9a775b35f3d75b91b82d5813360d]
stable/6.6: [43e9b2051d19269f88c28963229d7af9bb27bf23]
stable/7.3: [6e96eea17a7c15719cd1f8d15bc5a2df8c61e575]

CVE-2026-145925: xen-netback: serialise multicast filter list updates
across queues

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145925

Introduced by commit 210c34d ("xen-netback: add support for multicast
control") in v4.3-rc1.
Fixed in .

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eefd1a52182c4b44dfff3eaaf2b987bbf25ca23d]
stable/6.1: [a72e7896d65bbdcac1b1ea8654b9fb62786ee7b6]
stable/6.12: [74f80df37c7e3cabd3a6d2fafb5bcaebf1939d06]
stable/6.18: [9d9c2bcfca4308c5d722ae361b7e4e3e24543fe1]
stable/6.6: [7eb62989b352bd8c87afd01098b85b1723f5803b]
stable/7.3: [5b8278bd002910797756a30f6ec8a7009478d522]

CVE-2026-145926: xen-netback: reset the hash configuration when the
control ring goes away

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145926

Introduced by commit 40d8abd ("xen-netback: add control protocol
implementation") in v4.7-rc1.
Fixed in .

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d369d8cad458e6d1cc66b92a3f9e03c7286b7b45]
stable/6.1: [b3a073bb68aee27670edc83c1cae736de3a8c041]
stable/6.12: [a030d0a7f56af4a0f993b15fef4a00e210e1dbee]
stable/6.18: [b3ac1cb3df61ee23e2593223c2dbe0ee31cdc7a7]
stable/6.6: [55f3ee8af32ed403ce9dd92a91541e4dd26517df]
stable/7.3: [3aa9fd6ae6b4d1e8ef11b991f453dcd3c99993d9]

CVE-2026-145927: xen/blkback: avoid freeing xenbus-device before end of use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145927

Introduced by commit 814d04e ("xen-blkback: defer freeing blkif to
avoid blocking xenwatch") in v3.16-rc1.
Fixed in .

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9a4a429a9682a019397fe138615ea4aa99c6203b]
stable/6.1: [7171262a5cdb9aa7ea786c7587c061c3a451d96f]
stable/6.12: [fe8d74082fd88e1ea02bdbb6083d8483c9a3455f]
stable/6.18: [2f5d0c6f88975485036a1bd01cf357ad96122026]
stable/6.6: [2bcd115cddd80b5d34e20ba1ccc72209f06e36dc]
stable/7.3: [17982623c01d239eb47a25472e941dc81a866067]

CVE-2026-145928: fbdev: smscufx: allocate the size advertised in smem_len

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145928

Introduced by commit 3c8a63e ("Add support for SMSC UFX6000/7000 USB
display adapters") in v3.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae14fe6f367a9779e108449b4af41791bd6aaa47]
stable/6.1: [722a11a3c4a970e676379bd6937015eda4816fa2]
stable/6.12: [476837ff347a127392b5ebe0eae9d5273a9c334d]
stable/6.18: [7c353eebdd0ca3045342ae3eaa9ec2a49cfa2454]
stable/6.6: [1493db5fa4ce962a6805fada719b510f988a20d5]
stable/7.3: [02510983258d5d8371507c93c47e469a0261eff1]

CVE-2026-145929: KVM: arm64: Validate the offset to the mem access descriptor

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145929

Introduced by commit 42fb33d ("KVM: arm64: Use FF-A 1.1 with pKVM") in
v6.11-rc1.
Fixed in v7.2-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a6b49d27c17909608d54523220bb6f3498d4a1df]

CVE-2026-145930: tls: set the copy cursor before cloning plaintext

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145930

Introduced by commit d829e9c ("tls: convert to generic sk_msg
interface") in v4.20-rc1.
Introduced by commit c5a5950 ("net: tls, update curr on splice as
well") in v6.7-rc5.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [80a141905909ae1f46938180e7fb8c7291363c9a]
stable/6.1: [6d1faf94e3126a07d23a9de37452ec41a5944988]
stable/6.12: [97ae4cfa3f287c2e5ed151a3e3de77f79bab975d]
stable/6.18: [77c9d3270972304ee0b961fd1f83a99b53999b2c]
stable/6.6: [755292ce52d3f58ca2b120a6ced0b5148aeeb3d2]
stable/7.3: [8e14e50420794e31475a25531b0fd63a87fabf3e]

CVE-2026-145931: ntfs3: fix OOB write in attr_wof_frame_info()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145931

Introduced commit is not determined.Fixed in v7.1-rc1.
Introduced by be71b5cba2e6 ("fs/ntfs3: Add attrib operations") in v5.15-rc1.

Fixed status
mainline: [859d777646b56dd878b136392f3d03fb8153b559]
stable/6.1: [96ac304c3009ee0343a927bc22feeaa6d65c692e]
stable/6.12: [f3ab3c2e6a08087676e1a9362b2e22f92263522f]
stable/6.18: [ff6a30822fb99aae20b451304cef529b53f57092]
stable/6.6: [ea03575fe33e87cf8ee01414ed431810042c41dc]

CVE-2026-145932: drm/amd/display: Don't warn about links without an HPD GPIO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145932

Introduced by commit def3488 ("drm/amd/display: refactor HPD to
increase flexibility") in v7.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb3d0ee0f7cf41488aff58c45f1b31a8f54f3372]
stable/7.3: [6451387e3765a32a79bcef4bec47d587783c0c0e]

CVE-2026-145933: iio: magnetometer: mmc5633: leave cache-only mode
before the cache sync

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145933

Introduced by commit 6e5f6bf ("iio: magnetometer: Add mmc5633 sensor")
in v7.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c794a0a82fb189d98c635c5791c67c672ad80eb8]
stable/7.3: [f78197b4c5e8936442e8f684cfe935b36e2f7f8f]

CVE-2026-145934: iio: magnetometer: mmc35240: leave cache-only mode
before the cache sync

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145934

Introduced by commit 553a776 ("iio: magnetometer: mmc35240: Add PM
sleep support") in v4.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [38e05cf38df705b7fa9e8ada931589fa96816f09]
stable/6.1: [201c255eac73fc4cd4a178db0fb513dc64f38e15]
stable/6.12: [8aaaaef43bc223d22dcaff2f0e464c19f3db85d1]
stable/6.18: [9d495a1ccf5f5da307711a699e70c923dff7f43c]
stable/6.6: [7c170ac348cddf8263e85d658ca91655a6a96f40]
stable/7.3: [acc38eaddcfe548730b30aaa3c85f93b1227ba59]

CVE-2026-145935: USB: cdc-acm: fix NULL-deref on hangup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145935

Introduced by commit 3b563b9 ("usb: cdc-acm: add PPS support") in v6.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bc9dd21ec61acd152d9e7c12cb07db37c63ad41a]
stable/6.12: [9cb006f18cf288ef59709de52989857b1093468f]
stable/6.18: [81cc4a777fa00129b090e4d131a33f51a1c1e3bc]
stable/6.6: [4c382d43fb7172c358dc467647ad59b5bb1fea7e]
stable/7.3: [5c3fedbe2c742a26ce7cce93fa119e940da31d86]

CVE-2026-145936: serial: 8250_mxpcie: handle hangup during break

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145936

Introduced by commit ade78d3 ("serial: 8250_mxpcie: add break support
for RS485 using MUEx50 features") in v7.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [899e3c6e30ff34cf7a260b806fdedb56749e36e9]
stable/7.3: [42c99ce53f3c28b45f42ce9299327a5ccc940c82]

CVE-2026-145937: dm-integrity: don't attempt to commit journal on
disabled device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145937

Introduced by commit 7eada90 ("dm: add integrity target") in v4.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e5e03918fbec31f0c896f4f43c2bd2aadf35d43d]
stable/6.1: [b5fdf3d05c50ecc16366e6cf66556a5bbe2fa813]
stable/6.12: [6b60c82ee5125f9e7088850fa290f1310a13951c]
stable/6.18: [1bc26efb5dda9e01cfc1b9898f7488afdd874231]
stable/6.6: [0d2e3d8667024f7ef822337ba9d065a33c4462c3]
stable/7.3: [ff738a559c64849a5eab7485601bbaf63ec251c4]

CVE-2026-145938: dm cache: validate the discard block size before narrowing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145938

Introduced by commit 08b1845 ("dm cache: revert 'prevent corruption
caused by discard_block_size > cache_block_size'") in v3.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df8daa4d916c88ef7888c738e0eb3b6f11714a6f]
stable/6.1: [961eb9f4951a3a8bc663e3dfc313ffdd51ea2cd0]
stable/6.12: [1ae3ce311c158ca4bc2cfa7bc192b799550d13f7]
stable/6.18: [4d4b7e1eaefc188b7fa1289c9c1c229139b66453]
stable/6.6: [ecbe46c0923910f6827a8eedfb4605c74ce3c291]
stable/7.3: [30084cba42d2123810d5eb797b61f5b584a5ab65]

CVE-2026-145939: dm: Reject table setup after queue or disk teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145939

Introduced commit is not determined.Fixed in v7.4-rc3.


Fixed status
mainline: [ae310e4ad872a42f4707a596e66417f2aaa52826]
stable/6.1: [6b792577595553da5aacea42e333cd9be62a4a53]
stable/6.12: [447eaa8f5c870e44c44a5e179497c79d693c8bf2]
stable/6.18: [fbc4647710b6c5dd09b3ddcd95252354cc8ddbea]
stable/6.6: [6bceab5803d464f11f6ef51a99ca8efee2038a34]
stable/7.3: [2b91c492f2e1708088074b04f725e4d831afcf6b]

CVE-2026-145940: LoongArch: Restore KFENCE pages through DMW on resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145940

Introduced by commit 0ca84ae ("LoongArch: Make {virt, phys, page, pfn}
translation work with KFENCE") in v6.9-rc4.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [40d7a3e63c3d88b43e9115d23d9937dd506bbd02]
stable/6.12: [033bed8954532ba008a9140ce8f73170a722e2fc]
stable/6.18: [c2ff4739a617dff9e446db4ab046bd34c835ed2c]
stable/7.3: [29d7ef8d2905b5cf014a71d86aa913010f62ae1b]

CVE-2026-145941: sched/core: Do not touch SMT siblings that have not
joined the core yet

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145941

Introduced by commit 3c474b3 ("sched: Fix Core-wide rq->lock for
uninitialized CPUs") in v5.14.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ec6f6731538e0d45872eb279fdeb477bed152d6f]
stable/6.1: [968958fe1cfd4f7bfbfa79822f82e99035408285]
stable/6.12: [fe59920f3cad66169cb12f7857ab9750fd9e11c0]
stable/6.18: [7527febf60f1a2323b22ecb92b2391685be1a405]
stable/6.6: [b00acea58a204dc2f0c2a2fe2bbc0c8815ca3ad5]
stable/7.3: [0f816aeb3884db9bcd55ce64df98c29e72919eee]

CVE-2026-145942: arm64: suspend: Only track cpuidle context for idle tasks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145942

Introduced by commit 19235e4 ("cpuidle, arm64: Fix the ARM64 cpuidle
logic") in v6.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad3fc05c7e65009355effeea06aa629a687acef2]
stable/6.12: [8fe4d18f7600a479e17d6e1bcaee730518984c1c]
stable/6.18: [fc5063ce9790b5c979710aad3b770acc9a956bac]
stable/6.6: [2b8f5e12fc06c10f66b5cf47451f2ea2dcad1cb6]
stable/7.3: [4a378c44d3152877e9a27de79d3ee077c4278db4]

CVE-2026-145943: netfilter: flowtable: extend ct timeout of offloaded GRE flows

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145943

Introduced by commit 03428ca ("netfilter: conntrack: rework offload
nf_conn timeout extension logic") in v6.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [46ecda278f6eedffb2898d41e3e56757c996a41f]
stable/6.12: [55583d77849ea93e3a8e733aacce9934f66da3b2]
stable/6.18: [c52a0d27f6370cbf42c9fe34fbe754569afce6cb]
stable/6.6: [ac7d3126fd568d0de457d2683ba5575c73cc22e5]
stable/7.3: [1719ad367083ce2ce8fab2c9d124eb97504adb3e]

CVE-2026-145944: net: dsa: microchip: initialize the IRQ access mutex

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145944

Introduced by commit c9cd961 ("net: dsa: microchip: lan937x: add
interrupt support for port phy link") in v6.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba1dc196502f3435f4ae53ed6745caacf066f83e]
stable/6.1: [2e968c070e4707c9721d7ecc5161052550bf509e]
stable/6.12: [c511863578b6bc7198f77c191fa0c6954739406b]
stable/6.18: [f9f0914a0c870e5b486d133f35af7a469e6d9d75]
stable/6.6: [390b225654acd1a3b72668d819e376fc86f50928]
stable/7.3: [3fc2e8afcaed6ad571fa2a8d0ef0ce46b2b56506]

CVE-2026-145945: mm/mmzone: read each zoneref slot once when filtering
by nodemask

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145945

Introduced by commit 11cd863 ("mm, page_alloc: remove stop_machine
from build_all_zonelists") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e55119ab611a0e47595db7e1d2ac1e69f7a73ff0]
stable/6.1: [74e3a3b790f64f5aaa136d33bb5a148063cc6882]
stable/6.12: [542c8f5a25a794d17191ebdea5986894f5d439e4]
stable/6.18: [9fd3d9e3c8085f496941b9b97cd5702f7fa55fd3]
stable/6.6: [48cdbd1a3d02b4ba15bc43e0b368ce64709eb278]
stable/7.3: [5c9c3f7591547ecc8414fbf966183864bddd7b64]

CVE-2026-145946: mm, page_alloc: pass zone pointer to trace_reclaim_retry_zone

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145946

Introduced by commit d379f01 ("oom, trace: add oom detection
tracepoints") in v4.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c48b3ab4ee435c41c3395d31e8ec3dbccc3478c]
stable/6.1: [ab4dcd4d3d9c14e10d604b614d1430879495a4f7]
stable/6.12: [8af63da2c1788f9d2d24e7f1cf49389e06f5e6c4]
stable/6.18: [be4d075a2622882b58b4e88b4d5c1db2240986e1]
stable/6.6: [6b4d69800adf7ac9a05162f459efb54cd2eadb35]
stable/7.3: [9b0dbf9484265e1060d15ab98674c17124321a8a]

CVE-2026-145947: kprobes: Fix double free and NULL deref in
unregister_kretprobes()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145947

Introduced by commit 73f9b91 ("kprobes: Use rethook for kretprobe if
possible") in v5.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2053bac1d6e47b33fa2e570c87518395e64f7da0]
stable/6.1: [5af1ada2af699b433920c347399e3394805d2090]
stable/6.12: [57b255ad59beb6acc972d188ec81c43479eeff8b]
stable/6.18: [3c04c042d10736b58ac3c8f52eb5b964d3f509c3]
stable/6.6: [52193ce61f172f50a984cc7b0e2068790ded373a]
stable/7.3: [df4d20bd67eb1b594856b80b42dd2061af40fb73]

CVE-2026-145948: net/mlx5e: Fix false WARN_ON_ONCE in flow steering
cleanup on RX init failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145948

Introduced by commit 8c7353b ("net/mlx5e: Fix VLAN cleanup flow") in v5.9.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [3962ded998c1df8a449fdf986f44f478e9c09675]
stable/6.1: [30dcc7443313d4040230fafd33318bf1a499d600]
stable/6.12: [61d61f2d1f751e3eb66dd1c79614e09825d1d882]
stable/6.18: [2bffb312421494635eabf81be1fc24acf5fb349a]
stable/6.6: [385a9ff99b4dfc0f538541243bca057188bf6a34]
stable/7.3: [22520259b896bb72c1eefe7b3097dda3b91b21ca]

CVE-2026-145949: amt: tear down every amt device on an unregistering lower

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145949

Introduced by commit b9022b5 ("amt: add control plane of amt
interface") in v5.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7262e999ebec0a10ecc97ba4739f12255b7c6da8]
stable/6.1: [96fda49bc0cd463ae5e2561ff86b2d066459bdb5]
stable/6.12: [3765373966c5b5e79a535cbc1fbbb871a57fc30f]
stable/6.18: [01ae98c5f216d04e29d1746f92e6bc405e315135]
stable/6.6: [08c94680d20ae9965b76d4f0843dd674cfd4cc9a]
stable/7.3: [cd0ec1f06a0e30959ba347116aec6415ef6d7107]

CVE-2026-145950: xen/grant-table: annotate on-stack work in
gnttab_unmap_refs_sync()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145950

Introduced by commit b44166c ("xen/grant: introduce func
gnttab_unmap_refs_sync()") in v4.1-rc3.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [704f812cdab8bbf30987653c1c76c0d2c1e135e7]
stable/6.1: [a5ba220a43ace1c36326ed0208af221ce7b42975]
stable/6.12: [e2831718e43b77263614eb0d6be844f448bbc529]
stable/6.18: [04e579f6ac9d706ddad060ba1bc9581e1f9aa693]
stable/6.6: [25f24044f60e5ceee9ef65d05e871a37146ad6ef]
stable/7.3: [ed7285187eba1ed8004eea48a65b0cf9925fd617]

CVE-2026-145951: udp: check frag_list IP family before using skb_segment_list()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145951

Introduced by commit b936a9b ("net: ipv6: fix UDPv6 GSO segmentation
with NAT") in v6.15-rc5.
Introduced by commit c3df39a ("udp: ipv4: manipulate network header of
NATed UDP GRO fraglist") in v5.11-rc7.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [22b7cb932c6a0f7566d41072be6956cb6c8af4e1]
stable/6.1: [daa99e3a16786d8c49d11ab7d74d02899e942a1c]
stable/6.12: [528e7d4b0400aee07f8ae9a1118676c3ecc4f8cf]
stable/6.18: [ff35983adf21f226492b5b733e430cfa14bcdb5f]
stable/6.6: [e06afd55963d99ef91b116a842d3fcd34049ee2d]
stable/7.3: [187e7dffab7e42dedad1793f57bd7e4bed364062]

CVE-2026-145952: NFSv4/flexfiles: Hold a device node reference for
layoutstats encoding

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145952

Introduced commit is not determined.Fixed in v7.4-rc1.


Fixed status
mainline: [dbde656f2f7a8dced33413c83a0cb6b634bfb26e]
stable/7.3: [6c1ee62fc9b9e0625d385cda1db9666b4d97bb6a]

CVE-2026-145953: net: usb: lan78xx: resume phylink on non-reset USB resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145953

Introduced by commit e110bc8 ("net: usb: lan78xx: Convert to PHYLINK
for improved PHY and MAC management") in v6.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [be9587c47db16faaca5415f533637755c65a4eb0]
stable/6.18: [302a1143b0b55cf0403a3b73f6efd4f6f05d4762]
stable/7.3: [4630cac24f1e7b7218a7ff2cb091f38365c609e7]

CVE-2026-145954: btrfs: handle zero num_stripes in btrfs_chunk_item_size()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145954

Introduced by commit 2a9bb78 ("btrfs: validate system chunk array at
btrfs_validate_super()") in v6.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8416012aa6e794a6464e073ab236f4ff862935ac]
stable/6.18: [3b4dcc1aa94e0572bb7c8c2db4dfd65b0daadc97]
stable/7.3: [b063934a63177442c19d3f8bb06efb2a3a416385]

CVE-2026-145955: ASoC: amd: ps: guard adata->sdw dereferences with
NULL check in IRQ handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145955

Introduced by commit e1cb350 ("ASoC: amd: ps: handle SoundWire
interrupts in acp pci driver") in v6.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [41e06aaef9c000c1bb52d8a6f73ae66c9bd36d83]
stable/6.12: [23e2faeb0a616b284ce3ae581cbe39213d402a29]
stable/6.18: [5338a54b565060f3c450320ac11dadc7b8167bc3]
stable/7.3: [793dbee1b36537a66f2a898b8afdb15129bfead0]

CVE-2026-145956: drm/xe/pat: Return error from xe_pat_init_early() on
unknown platform

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145956

Introduced by commit 152d7f2 ("drm/xe/pat: Handle unicast vs MCR PAT
registers") in v6.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7539edbca32d63ce309f5e29cb9d595b0959466a]
stable/6.12: [35a15882452670db8619399e4f66003fbfa515f9]
stable/6.18: [cf51fd42b25cfe1a5f9c1bac3fc21903064ac1b9]
stable/7.3: [ebf5399d75dbb4d32f638c8a01f7b3b319d5e36b]

CVE-2026-145957: kho: check fdt_phys in is_kho_boot()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145957

Introduced by commit d6d5116 ("kexec: introduce is_kho_boot()") in v6.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [58c5852ca96c58cdfdb9646870b217fc54d06a97]
stable/6.18: [b14d99a4a1b3e1049ee98b1f4fae18731c1a2b5d]
stable/7.3: [174f2251875bd179bdef4f80f47638bb759d74b5]

CVE-2026-145958: PM: runtime: Fix check_flush_dependency warning from
pm_runtime_remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145958

Introduced by commit 29ab768 ("PM: runtime: Fix a race condition
related to device removal") in v7.0-rc5.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [1f65b45f0f16e1c80a68a5757c9556f78bb39f19]
stable/6.1: [d6cf8fc3c8ce71223ca94e679509b02e984d32bc]
stable/6.12: [e5f04cdf6d82f532b7e1d60732e5cff9db93e3d9]
stable/6.18: [077641005aa08b24548a41e404c648dfad4d3422]
stable/6.6: [8468023d0476b6fea588b98caa44796853aadcde]
stable/7.3: [e6afcaed408602ef6b3b37fbadebaab5533a5654]

CVE-2026-145959: printk: Avoid multiple unregistration in
unregister_console_locked()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145959

Introduced by commit 76f258b ("printk: nbcon: Introduce printer
kthreads") in v6.12-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a7f26aa072a4e63bc3b1adfe649546709db722e]
stable/6.12: [69b8ff4f1d99aa4d4cb6b3d4ffa808940db0575d]
stable/6.18: [0d3890e38b7b27d29aad5b5312431e2eade33b89]
stable/7.3: [5aed9c2e16c302a57a49094edfaa4ce62b1f9f61]

CVE-2026-145960: vhost: reject backend enable without a kick file

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145960

Introduced by commit 264ee5a ("tools/virtio: Add --reset") in v5.8-rc3.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [509f6bd229e94fc39506e01be692c4aa22338b49]
stable/6.1: [652a50ecd933033a6bc58668d3f0aa65f5d651cc]
stable/6.12: [daeda6f4fc4bfb46c1b0f991c835ed4a0522583d]
stable/6.18: [c8c99326974aca49a3e943c4fe96e0e1abcb3d0e]
stable/6.6: [d5d4c43778e5b2f9975e155cf793b06326935517]
stable/7.3: [685a15010de7b40cdf2a6a0bc2d8704bc83c6a0c]

CVE-2026-145961: ksmbd: require NUL-terminated EA names

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145961

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e49296d51ccbf2ad0ed0484db1382f1d7217bd6e]
stable/6.1: [6c10be826ccefb495bc1b3e38d0c7f33efff1eda]
stable/6.12: [7d875389258f7d33d5f7987b8fb4df8321b4626d]
stable/6.18: [cd045fb120debaca32cf387ae2001ef3d0f62bd7]
stable/6.6: [75115458097ddadeb6c5c62d9d3aec48b143f6ae]
stable/7.3: [c221d089e0cee4d5f6413c215ddff387beb2bc61]

CVE-2026-145962: drm/i915/cmtg: Disable CMTG after encoder disable in
hsw_crtc_disable()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145962

Introduced by commit c588a32 ("drm/i915/cmtg: Add trigger to
enable/disable cmtg") in v7.3-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0a5bad4cd8b87b8d575e3efccaa06c02158db32f]
stable/7.3: [f2924da5a444b36a0d50b4d7c9c8644c30abe1e3]

CVE-2026-145963: ntfs: avoid overflow when limiting attribute read length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145963

Introduced by commit af0db57 ("ntfs: update inode operations") in v7.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4b927614d92d7326f265d22b50ba7b4a33966e48]
stable/7.3: [e7ed79cf55cdb9cf2e9e917bec9dfe3898c435c0]

CVE-2026-145964: 9p: do not store the create fid on special files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145964

Introduced by commit 30d9049 ("kill struct opendata") in v3.6-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [56894cadf21c34abbba7f74b8f5d78dabf69dd39]
stable/6.1: [54e2cdf7115c1c61c29be9bd836a437e6b19153a]
stable/6.12: [cab764a0f8f55cc4fcf2921d7b2ba969c4d4fbab]
stable/6.18: [6c3cd41675afbfbe930ff831368da64f82027cc2]
stable/6.6: [ab2df30df2f448f39fc59b858394d3e6c53483f0]
stable/7.3: [9f96f35e353edb6057b31f0be9383607fc1208b7]

CVE-2026-145965: batman-adv: avoid WARN_ON for orig_ifinfo allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145965

Introduced by commit 7351a48 ("batman-adv: split out router from
orig_node") in v3.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dfa953ba5366b0a80c303700dab2bbcbdc5c27e9]
stable/6.1: [158e1b75c5870ec842596ef8592850284117d911]
stable/6.12: [4d6e082cec61d21abd946a9f0bcf43244bd5136e]
stable/6.18: [c48abd3aaaf95223be0b2a0990a37515d0e4b35e]
stable/6.6: [30c0ce4304e8c4391d77c64f2b590b26c22b0f7b]
stable/7.3: [3fb765116c09040fab08b2b829b45069467d3a70]

CVE-2026-145966: bnxt_en: Take RTNL before netif_close() when aborting FW reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145966

Introduced by commit 004b500 ("eth: bnxt: remove most dependencies on
RTNL") in v6.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bf83b257423bb557b970df3d7ece32fbd85f3bd4]
stable/6.18: [6538640af6beca6e03f5311fe7d8b511b1b9cf43]
stable/7.3: [e0d529a5d9f149947818adf2951e6a3c0ec2c5d9]

CVE-2026-145967: sched_ext: Read exit_kind before flushing in
scx_flush_disable_work()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145967

Introduced by commit d99f7a3 ("sched_ext: Fix scx_flush_disable_work()
UAF race") in v7.1-rc2.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [3133107d98057595c0af39ff907c852134926912]
stable/6.18: [78a391265e6fcfe3e2f2ec21976bd4f19f9779f1]
stable/7.3: [f6bcfe0ac0e091d8f1bb5a50480903aed3b88382]

CVE-2026-145968: wifi: nxpwifi: guard the 11ax response handlers
against a detached command buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145968

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a5cf549f4dcbd502db8cd00c5f49d20a2b9648f]
stable/7.3: [e848bb63d24d5ef03d90b1f1de07a91d1fd40cfb]

CVE-2026-145969: gpiolib: wait for pending label frees before cleaning
up desc_srcu

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145969

Introduced by commit a86d276 ("gpiolib: fix the speed of descriptor
label setting with SRCU") in v6.9.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c901e8fddd3a23353bb12c9d93b9a5fc482ac8f5]
stable/6.12: [340dd97a13ac5c366d4578cb170d1ffea634b0b4]
stable/6.18: [4604b398d2bf275199a637202294bd38794a1c43]
stable/7.3: [19354da37c739a8672197aada3294bbdaf16854b]

CVE-2026-145970: x86/rust: use `-Zindirect-branch-cs-prefix` for
RETPOLINE builds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145970

Introduced commit is not determined.Fixed in v7.4-rc4.
rust support was introduced in 6.1.

Fixed status
mainline: [1eaa31fa41125db78a50abef7f0a35aa22af40d0]
stable/6.18: [99598587d1b17b1ea2c9306579f4e40b93d62c6d]
stable/7.3: [0c6d023d7c801857db61b417330212ed65dc73dc]

CVE-2026-145971: userfaultfd: clear the inherited uffd bit in move_swap_pte()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145971

Introduced by commit adef440 ("userfaultfd: UFFDIO_MOVE uABI") in v6.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50abb4245e1ecdd679aef504543bdbc055dc9247]
stable/6.12: [d80c367d55fab618d500dfb628b69a510137f221]
stable/6.18: [d9b718909141be5f8e3f87051ec1ed8c2c8333f3]
stable/7.3: [3d86b74d6396e8af86241af22fb678c3ea7f2f2b]

CVE-2026-145972: xfrm: interface: drop non-IP packets before
pskb_inet_may_pull()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145972

Introduced by commit 86de3a1 ("xfrm: interface: validate the IP header
on xmit") in v7.4-rc2.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/5.10 cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12
stable/6.18 stable/6.6 stable/7.3

Fixed status
mainline: [e509726660dd06ce107437aecf7c106c9d3fc1e7]
stable/6.1: [135b04665d0d4613ca73865789f49c4b7048ab1e]
stable/6.12: [3cf87fb868b492b11be4a6c4fbf0841bd6175fca]
stable/6.18: [3245d6da061e04417982292e407fb147aee68da7]
stable/6.6: [f0130d1f54856e0d321e7fc10fbf54b6efa6006d]
stable/7.3: [f1880d435f6f9c0c588d0c2afd3fdccd6ab9c776]

CVE-2026-145973: KEYS: trusted: Update static calls before init

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145973

Introduced by commit 31de287 ("KEYS: trusted: Rollback init_trusted()
consistently") in v6.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [f8b462c497549e9991299156ed0e019eae8524f1]
stable/6.1: [ab53cd1eabd7c87bfa8febe9ac531ba8148f9144]
stable/6.12: [36055cb8c1d37f7d35d2bc60372b91223b99ff3c]
stable/6.18: [37f8e87923a53a5735ea8ccb8e3211b4ac42e838]
stable/6.6: [1032dc003a4e978ae78da0f28c5bfb076d22b5d6]
stable/7.3: [2ef1a3ce843da291888afc07c978c3875ca3ca58]

CVE-2026-145974: net: e1000: fix warning in iounmap on probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145974

Introduced by commit 13acde8 ("e1000: cleanup CE4100 MDIO registers
access") in v3.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cf704cc62ffaf9206f1cbc12c2a3baec316b0ac1]
stable/6.1: [e06abb1bc0a382123858a39a85c5b77a7c217139]
stable/6.12: [8bf3f2becb8e7f13b54c8168d034775f5e760938]
stable/6.18: [62ce827e7b5c046f40b28a2869223f82f4e3c7ed]
stable/6.6: [61d906b69737a163d89a49fdf0b7b6b61ec3d2e5]
stable/7.3: [2abf939263a0bc3a659e5a6b7a3fe15ffdc1dda3]

CVE-2026-145975: vgacon: Fall back to the dummy console if mapping VGA
memory fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145975

Introduced commit is not determined.Fixed in v7.4-rc4.


Fixed status
mainline: [e3512c7628621f7048a9615d21fd7cf63173c518]
stable/6.1: [675b0f9cda2e5deb83eda826c502ca11407a08e6]
stable/6.12: [8d7f8424a42b31ec28ce0e79124232f5af9c7b7e]
stable/6.18: [fdcbc7a5bb9a44007f6aafb1f6cd2f719681b7dd]
stable/6.6: [2fc4da3bb12e5af13c3a473f68680d94c2291142]
stable/7.3: [1aded8c35716a3f9b19fbfe71003992a99103a75]

CVE-2026-145976: parisc: irq: Trace hardirq state in do_cpu_irq_mask()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145976

Introduced by commit 366dd4e ("parisc: Fix ftrace function tracer") in v4.6-rc4.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a739c9192173c0437ed3c76f87f5a39532ef9fe1]
stable/6.1: [14cdb986f5a7668602fdac0f6823dc9ddb70426f]
stable/6.12: [f3c3fe019dce359f8212596709cc21df9568ca64]
stable/6.18: [e0aeb7618f5a53d1dbfc4a6ae130c8adfb1dbff9]
stable/6.6: [b86c37ada17ae297d32c439d3a5502bbeb0db7ca]
stable/7.3: [0e330ce529e5cff33d962154b47cea52d9c13f18]

CVE-2026-145977: hugetlbfs: move hugetlbfs_free_inode tracepoint to
->destroy_inode()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145977

Introduced by commit 014ad7c ("hugetlbfs: use tracepoints in hugetlbfs
functions.") in v6.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ccf8bda05b19dc144bc7051936b08573476499ee]
stable/6.18: [18d8b7f635e49869b42a22c8b346ac0d67395f8d]
stable/7.3: [8c4b97a80672c8803cf89c79c23c8a2f909fe7d3]

CVE-2026-145978: fgraph: Do not mark index 0 in every shadow stack frame

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145978

Introduced by commit 7aa1eae ("function_graph: Allow multiple users to
attach to function graph") in v6.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [65f42f1fa03829e0ab1473369461a7aabf525cb2]
stable/6.12: [a78c3bebe6d5663c185942ab7f4d87b1dfea58e5]
stable/6.18: [6c12f05992913eae1924dda0abe5f024f06acea3]
stable/7.3: [669f757f0528a62915dd992f3c2b5d1783491e41]

CVE-2026-145979: EDAC/i5000: Fix slot number passed to determine_mtr()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145979

Introduced by commit 64e1fda ("i5000_edac: Fix the logic that
retrieves memory information") in v3.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a088b092a8962db62327690ae2d0d68827e81229]
stable/6.1: [773e422f6316579140b9adb0eab53cdbed508f6c]
stable/6.12: [a53a2092ca08be445b5b376737c14702e94e7e8a]
stable/6.18: [d0fe2eb2a85fdd9d051d1e0d2b870c501b487de5]
stable/6.6: [9fdfbe9359ae2212b5d794ed0ea52243ceedbbea]
stable/7.3: [7f6b618132c045a90b6f4e4787aef880ed5041d4]

CVE-2026-145980: ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145980

Introduced by commit 25ab80d ("ASoC: qdsp6: audioreach: add module
configuration command helpers") in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [feb416ba626e95b12fc238587f8fee93cae66c9c]
stable/6.1: [5526aa8dbbe11e628b2e8d11063eed83c99110d0]
stable/6.12: [6372e13f843471e1dace280cd374f9e865c26b38]
stable/6.18: [2d28e90a44ff27039c9511d2e1ab7a2ced20f790]
stable/6.6: [bd091ce63f90239d51289cfd3eca18dd0384c1fd]
stable/7.3: [5aa92939997f6515c15b5cea8dd218f6d87605f5]

CVE-2026-145981: drm/xe/guc: Treat CT-disabled TLB invalidation as cancelled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145981

Introduced by commit db16f9d ("drm/xe: Split TLB invalidation code in
frontend and backend") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b865310c41f5b68c7de3bec86f205ba8cd284fd1]
stable/6.18: [6b17f4c2bbbb895ebc528bc3f929bdfe1f0ae4fa]
stable/7.3: [5b73d3f04a7d0d48adab8c6c440a7ef222356a53]

CVE-2026-145982: bpf: Add the symbol of a prog before its id

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145982

Introduced by commit 3dec541 ("bpf: Add support for BTF pointers to
x86 JIT") in v5.5-rc1.
Introduced by commit f18b03f ("bpf: Implement BPF exceptions") in v6.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7a40c2de8d4abdea6d1e21122b447b593e28bd9]
stable/6.1: [e9356857fcf7b807a06450a3a2093196bbbb6ca1]
stable/6.12: [bc9b3a96942313979b607827da712ce052181cd3]
stable/6.18: [1b87563eeeb32636f0a7aa756728fa46e9b040ae]
stable/6.6: [c6d81feeddebe3d76efa935b5a9d729c59157f54]
stable/7.3: [565c58ceb5d841220384a53a1aa98f9e2eb68c00]

CVE-2026-145983: bpf: Leave nothing behind in the frame of bpf_throw()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145983

Introduced by commit f18b03f ("bpf: Implement BPF exceptions") in v6.7-rc1.
Introduced by commit ec5290a ("bpf: Prevent KASAN false positive with
bpf_throw") in v6.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86cedb416c4651dde27cfb8142541de8dd2801d9]
stable/6.12: [d6b00df556224f358e6ceab5b29d576e8c54f06d]
stable/6.18: [c09387154d4a516c74b8654f9122b3057625a1bb]
stable/7.3: [e12bce2746af0a4ec423790db8de66afb8766347]

CVE-2026-145984: riscv: efi: Map runtime MMIO with device attributes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145984

Introduced by commit b91540d ("RISC-V: Add EFI runtime services") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d49d6e0898680925ea410cbb9d1a6a0e6441462]
stable/6.1: [2b854ddcdb29f4aa3d23b7bc13e558c812ab9475]
stable/6.12: [aa8c4c939a18d3eb7c737791b782c8cf1f8297f5]
stable/6.18: [a9ca4bcf357a0af1c28068947bfc2c15bdebc80a]
stable/6.6: [8f86ef4831ed8bae653589c39b68bb47c0ae7332]
stable/7.3: [f4ec2842d9e221025f986b5cc18d81e55dcd7619]

CVE-2026-145985: ipv6, calipso: fix data-race in calipso_cache_add()
bucketsize check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145985

Introduced by commit 4fee524 ("calipso: Add a label cache.") in v4.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18a7abf1a0b168ea6a50f08562de2f286d6f5a86]
stable/6.1: [924416d043f736ababbbb85ef21970c41164c215]
stable/6.12: [840f47a66c081c914bd367f1542dc2f61df7179f]
stable/6.18: [c9ec7909bcffc756086c52a3dab9fde187aa1548]
stable/6.6: [cc36e227db3cfb1304c42183acbf306c093185ec]
stable/7.3: [e6059bbd47bf74c11c60004579de68ea050e2806]

CVE-2026-145986: Bluetooth: SMP: Check smp_data before using SMP_DEV()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145986

Introduced by commit 94f14e4 ("Bluetooth: SMP: Fix trying to use
non-existent local OOB data") in v4.19-rc5.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e8764a6946341e9ee809393386e7b815179c5f5f]
stable/6.1: [e40ede6ced216358e6c923ad13e6e84d2df1d6d4]
stable/6.12: [648180a5a853cf362ab75ecac5fe61e47ba16044]
stable/6.18: [66a9fb9c70723aea7836184823ea5981506f48ca]
stable/6.6: [27bd9f23f7c5575163f5ef5a8ee6e6015a3c1be7]
stable/7.3: [3b7e4b36e21f5db27cf7bc46e678191ba85fedda]

CVE-2026-145987: reset: scmi: Set the device for the reset controller

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145987

Introduced by commit c8ae9c2 ("reset: Add support for resets provided
by SCMI") in v5.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e3e068a457cebe2e475535685c325d5ca305f44a]
stable/6.1: [31cc3a8b339a05851d867052d84a63e39c3ebdb9]
stable/6.12: [2dc94fdd2c3ccfb1b894b721ff97b2662e10b3c1]
stable/6.18: [f3648de686c1032a143f2a7e0bf4404d0849f774]
stable/6.6: [67851d6daee81ede0258e89506ed9fefe3874340]
stable/7.3: [5cc06b68cd26c492eb0ddd294baefee49ed0dfd1]

CVE-2026-145988: i40e: fix freeing of TX rings on RX allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145988

Introduced by commit 74608d1 ("i40e: add support for XDP_TX action")
in v4.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4957f668681a2e1e2dab4731d75a2c53c6017319]
stable/6.1: [bea82da613c570a4cda2caeffdfdd9ee6b41963f]
stable/6.12: [9d0354fd7aa39f917c7fa14b70ee4b93af71603c]
stable/6.18: [5098dedeb80b49e79ec302c7c0d8838770f10377]
stable/6.6: [d7feef7104e6ea8d940dd6b962a4b7b83b731685]
stable/7.3: [7b9a7bad39837f7f46e1f6b6c2b974ed4e2dc682]

CVE-2026-145989: smb: client: retry writeback after losing the
connection, share or handle

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145989

Introduced by commit 69c3c02 ("cifs: Implement netfslib hooks") in v6.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [59d223256f5912263a1a8d2b5b0c5abf9542cf7d]
stable/6.18: [be7c1e6e0e87f89d559acb8dee2825de97a0d076]
stable/7.3: [07d02c61434fb3ce4ccca640877c8d2a59d87721]

CVE-2026-145990: usb: typec: tcpm: don't wait for the VDM discovery work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145990

Introduced by commit 205dc9c ("usb: typec: tcpm: implement retry
mechanism for Discover Identity VDMs") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b1c46affc9961efabd8548013cd4197688ee489e]
stable/7.3: [0fd18a41afcbc500604495cffe8a36805e975a49]

CVE-2026-145991: usb: typec: mux: tusb1046: fix oops on accessory modes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145991

Introduced by commit 7c561b8 ("usb: typec: mux: Add support for the
TUSB1046 crosspoint switch") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0baf734efbcc833225e087a4b71bce5c9f402beb]
stable/6.18: [3cec76ca2c4ca4c52301481df3f24aa81f8264d6]
stable/7.3: [0cf5f1a839088409068448efdd5a93195266b8cb]

CVE-2026-145992: usb: renesas_usbhs: link URBs with interrupts disabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145992

Introduced by commit 034d7c1 ("usb: gadget: renesas_usbhs: add
mod_host support") in v3.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7b7f7dd39b967156dfbd49631a8ca3ff641b3653]
stable/6.1: [f071106660b2b43788c116a22c309fd499a76d1a]
stable/6.12: [0536596654785c3479f82b4d79b01c965ef425bc]
stable/6.18: [61abac047b131133cd109e1b5b2c65176793e30e]
stable/6.6: [24f33f9602717bec8a4a19d915c77ba1cab08f73]
stable/7.3: [6e4e797d0adf3b8aa4e8f86d1084a5811d60d755]

CVE-2026-145993: usb: isp1760: wait for the TT clear in endpoint_disable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145993

Introduced by commit 74ad602 ("usb/isp1760: Clear TT buffer on
interrupted low & full speed transfers") in v3.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49d3668edddfb442836558963de2797ab5ee076e]
stable/6.1: [debb8bbdecf2464b6f8dca7e912909b9ace43903]
stable/6.12: [25455dbc066c12ba0115b4092b16a9d358eebd79]
stable/6.18: [2c8a915b045c07c3482f5ee39802535718231544]
stable/6.6: [81ea57a672da73b4e04ec494ff48b7b02e15cdb4]
stable/7.3: [7af1e8d47b7bffaefa4cbc33d97171a85fe7e070]

CVE-2026-145994: usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145994

Introduced by commit b92a78e ("usb host: Oxford OXU210HP HCD driver.")
in v2.6.29-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [97002d33afe7c66aea1c76c783fbb2e8712a9564]
stable/6.1: [1b7f44d5fb4a3eefd47abf96e1fca20cd4831caa]
stable/6.12: [df2a8dc2adcf3a20084c4f2004c5bd6fb435193d]
stable/6.18: [b89c50f8187ddcd8df7e05f0d8b01013349047c0]
stable/6.6: [1254e78aa148cad026782dcc092de7052f96ddff]
stable/7.3: [68004b9c406dd89ca9fc4d0f39921c226365baba]

CVE-2026-145995: usb: gadget: snps_udc_plat: lock out the interrupt

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145995

Introduced by commit 1b9f35a ("usb: gadget: udc: Add Synopsys UDC
Platform driver") in v4.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6068ddadca55c8cdddb9e0d846101709a87fc0ee]
stable/6.1: [5864bf484e74b651cb627eed43eec09890674f9f]
stable/6.12: [8c39f4862fcca436d3be61e3a962d7f0ec1adc09]
stable/6.18: [52122873ca9d2a1a8097320aa05cf9d1b0cf2499]
stable/6.6: [55198db6c0041b8835050928528bd92fca0ae73b]
stable/7.3: [930115bf12ebcdbe7314767dbccbba1aed30b31e]

CVE-2026-145996: usb: gadget: bdc: the resume callback is optional

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145996

Introduced by commit efed421 ("usb: gadget: Add UDC driver for
Broadcom USB3.0 device controller IP BDC") in v3.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f859addb3f88d69e2a27c7361a3178e33951a99a]
stable/6.1: [909091da76c5ccee745a2b4f87d57499107dbf1a]
stable/6.12: [1bb3c5d72ac57a6c42a4412a97d12e2a01f5d325]
stable/6.18: [cf5566f9bf678026278f20f2b40ec00e13494d7a]
stable/6.6: [1ba8995f7ecc4897d722ce158e25a5bce3b34e76]
stable/7.3: [2186bed0a9815c76726658605b6773b3060ad62e]

CVE-2026-145997: usb: dwc2: wait for the TT clear in endpoint_disable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145997

Introduced by commit 7359d48 ("staging: HCD files for the DWC2
driver") in v3.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [826d8fe80db5450d5f526d57f33eaf3111428cca]
stable/6.1: [f881f172750d8a363fb66142923b2fe1a57c4381]
stable/6.12: [ed22d3b0ddfd7ae86c71a4e2fac7994d5a72084a]
stable/6.18: [3d197a5d86590c2a0bb768df2f0f313029886749]
stable/6.6: [35809f025af21fa6dc777bce87a3bfbb5c793ae4]
stable/7.3: [5b7305603d8d0e9c814d05fbff7d9bdd4c8f034d]

CVE-2026-145998: usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145998

Introduced by commit a5c18f1 ("usb: dwc2: gadget: Enable descriptor
DMA mode") in v4.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3424a1e60694124595926538bf04a4e127671538]
stable/6.12: [aa069aa7b1ae480d90b08fb220632720a37b4889]
stable/6.18: [09cb2fe6123d5033fb9c9f54aa0a6f414025de73]
stable/7.3: [e58df20448599e96a9525a03dbb157fd9d14cc5b]

CVE-2026-145999: usb-storage: onetouch: Fix potential use-after-free
on input failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145999

Introduced by commit 17efe15 ("USB: onetouch - handle errors from
input_register_device()") in v2.6.20.16.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d3edf3c408198df8c8acd8dd3fe6a7a85881ec4e]
stable/6.1: [893e724a55c1aa29b1b997dc6a634fe7d518a652]
stable/6.12: [149aba2421bf5ca4ebfb2f805a6622a5e64d5b11]
stable/6.18: [8e164b38084c1efc8fa6c2f97fa104b81f39a214]
stable/6.6: [4b9027f5c5427d65bf38e7071505c877a581615a]
stable/7.3: [906d055bd000088fb58f85c61e0d848c2b220c9f]

CVE-2026-146000: usb-storage: ene_ub6250: don't let the card-type
probe hang forever

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146000

Introduced by commit 445fc36 ("usb-storage: ene_ub6250: fix race
between scan work and probe") in v7.3-rc2.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-st cip/5.10
cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12
stable/6.18 stable/6.6

Fixed status
mainline: [0b2b2a995660491223fb117067278cb9f3de8d35]
stable/6.1: [722c5dc727c84e940a2a38090e7b0a5671474035]
stable/6.12: [a29695648b998331726d1d5f126fee84460afc95]
stable/6.18: [47a5617ee3c0ed7de1828fd9900bc74e9e35568f]
stable/6.6: [f5094c22ecd89f23a75340ac388dd8391bc9a269]
stable/7.3: [0ec4063c2b7810f2d13fd133beaa616ec6f9a24b]

CVE-2026-146001: usb: gadget: f_fs: let the request keep its fence

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146001

Introduced by commit baa6b60 ("usb: gadget: f_fs: Fix DMA fence leak")
in v7.2-rc3.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [ac78c8297a09ad31fae8020fbe8b51c0416c5a52]
stable/6.12: [c3bc997c09aa16d35a149a9b60144385a4020173]
stable/6.18: [81926c60c34754dfda3f9f4e2becf6229bca4671]
stable/7.3: [446c165d381f008a3d9991e5b5f7682a47616ae6]

CVE-2026-146002: usb: gadget: pch_udc: don't call pch_udc_remove()
from the probe error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146002

Introduced by commit 0f91349 ("usb: gadget: convert all users to the
new udc infrastructure") in v3.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [54d2414e0af19c2812590991335f8f0ed8c2e64d]
stable/6.1: [cfb17a95a8fd377c5454e3cae44f685a0aa59b25]
stable/6.12: [e82cb2aa6995e41506ea5b5179d1077cbbede130]
stable/6.18: [5dfad6a9f615f546174876458cb661532df171ef]
stable/6.6: [bbbc993af3fa00baff5e393799362368b8965358]
stable/7.3: [ae8e576da122b1448b36eddfdc3f4b5d6ff84b53]

CVE-2026-146003: usb: gadget: u_ether: Protect dev->gadget access with dev->lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146003

Introduced by commit e002e92 ("usb: gadget: u_ether: Fix NULL pointer
deref in eth_get_drvinfo") in v7.0-rc7.
Introduced by commit ec35c19 ("usb: gadget: f_ncm: Fix net_device
lifecycle with device_move") in v7.0-rc4.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [e6beabd9982c0e36a87d4741aa3b95acba3bc120]
stable/6.1: [b7f4d5e2e52cdc7b60ab5e53e66b501f6fbc102f]
stable/6.12: [ae80f3c4ebb650b0a235e6791516f322c6dff15d]
stable/6.18: [7b6c577bc0546450313efea82fcc7a7dd57532e7]
stable/6.6: [0b45341d2469e90771332ea719265749df4c115a]
stable/7.3: [d63be94e36a1442dbe46d681794e6b25869ef286]

CVE-2026-146004: parisc: Let RCU watch interrupts taken from idle

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146004

Introduced by commit 73cb4a2 ("parisc: Use irq_enter_rcu() to fix
warning at kernel/context_tracking.c:367") in v6.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [3bcf3b48cf5642d018e06f50debbc6625f81d7ac]
stable/6.1: [23fd5b69eeb3f4ad4a54967a3744cda1fd536c53]
stable/6.12: [42a4123f129300d366439cc5cd1d87ddc59e24f8]
stable/6.18: [ff4977308a11b3248b8a1b5f1f0606b9b322b49f]
stable/6.6: [a446a88dea5f416e3e5d527247fb3c46434c6192]
stable/7.3: [d581347423117c608372b63f83d4950812bbc302]

CVE-2026-146005: watchdog: core: Don't report time left for a stopped watchdog

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146005

Introduced by commit 452fafe ("watchdog: omap_wdt: implement
get_timeleft") in v4.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7ad760b1be330ae39e67fa0f405bb6518f82c861]
stable/7.3: [44f0b18053a2b245bf7a0fe1db126a8bba2f1347]

CVE-2026-146006: mptcp: push pending data after a sendmsg copy fault

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146006

Introduced by commit d9ca1de ("mptcp: move page frag allocation in
mptcp_sendmsg()") in v5.11-rc1.
Introduced by commit d9ca1de ("mptcp: move page frag allocation in
mptcp_sendmsg()") in v5.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [68f465e3d9ce46bf78c8543aadf147eefa9f9cf4]
stable/6.1: [ba7bff57ed152289a3c73782145302755b7c9d0c]
stable/6.12: [79832aa55ce7a39270aa77e0d8ff65bf10f9283a]
stable/6.18: [09949c6919c5183f9a9ad044e7c01055c5dd6f87]
stable/6.6: [eb4e51f95f118bbffa6321093f5824b341334324]
stable/7.3: [efe05b625a123abcb9300bdc44ea36b27c015f7e]

CVE-2026-146007: mptcp: leave an orphan's DATA_FIN to the worker

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146007

Introduced by commit bc68b0e ("mptcp: move the whole rx path under msk
socket lock protection") in v6.15-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7f1c51dce304a19ea03580f4ddcb5c2b3c0229bc]
stable/7.3: [dabcbf01d1e7c3943a044753d634d8d666c1bd49]

CVE-2026-146008: mptcp: initialize drop_req in subflow_init_req()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146008

Introduced by commit c905dee ("tcp: Migrate TCP_NEW_SYN_RECV requests
at retransmitting SYN+ACKs.") in v5.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ff3a60db8ee81cae9e4282b54c0ab979f5624153]
stable/6.1: [0a3c97dace19eb614b841500107d47458d4c2b1d]
stable/6.12: [0cc08a16d776167147c7d82ed6b1ef1cfb65ecef]
stable/6.18: [20952ca73c73d68773588d3eb771eec089288cb4]
stable/6.6: [48bf4263b2d795dbdbb7267b06d222da8fbf02d4]
stable/7.3: [1a40ece7cd536dd74702a1d68257ec58ac91d2b4]

CVE-2026-146009: mptcp: gate diag sequence counters on CAP_NET_ADMIN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146009

Introduced by commit ac3b45f ("mptcp: add MPTCP socket diag
interface") in v5.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7ed616970b652ae76d99a01b468588e491021648]
stable/7.3: [c6783ee14ee9695eb600f527034f988bdddac4ac]

CVE-2026-146010: mptcp: fix dummy mapping of overlapping segments

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146010

Introduced by commit 2834f8e ("mptcp: cleanup fallback dummy mapping
generation") in v6.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [3d064436b2872fa08537419e62d96951da6e96dd]
stable/6.12: [7ca89ca51baa2aad17ecb03bb1ef0df7dfb6aa74]
stable/6.18: [4de67195aeea224762d451dbca8e12c1604b8578]
stable/6.6: [0a9821ce04cca78d7c87fc9b780a603ef4271e0d]
stable/7.3: [ca1b893a94ce0cf714144095b19be0a79a6cb35d]

CVE-2026-146011: mptcp: drain the queues of a listen() that fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146011

Introduced by commit 76e2a55 ("mptcp: better msk-level shutdown.") in v5.11-rc4.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [767e6df884410553d22b576302e9b79487978645]
stable/6.12: [ba7d8a3f364cce2368672bc5c2b7bad66fd2f822]
stable/6.18: [cc22006637e0099e3a96f468a207780cc39269ad]
stable/6.6: [a61f79b1c2cdfd30c4c4af86f0f8fc8e3e6f9421]
stable/7.3: [d2807c769fd2598fb00189478e2e95780c3a2119]

CVE-2026-146012: mptcp: don't send a FIN before the pending data on fallback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146012

Introduced by commit d51991e ("mptcp: fix shutdown vs fallback race")
in v5.19-rc5.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d0e88ecfae68043ac9ed2c6991f001830af7ebdd]
stable/6.1: [a211b01b6406f98bd43ca37cfb3ca587b1652900]
stable/6.12: [4b605863b58eef3548789297dc51286010c872d6]
stable/6.18: [2684d25b98ff77479ee00437f9c4d2a08cb64b61]
stable/6.6: [679da5e53e1cb9aca34b476f946df6cd02cd4e65]
stable/7.3: [541f7020125547b5f9f861957a532d6c7ee2e6fe]

CVE-2026-146013: mptcp: don't leak an orphan when the PM closes its last subflow

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146013

Introduced by commit 27e5ccc ("mptcp: fix dangling connection
hang-up") in v6.6-rc3.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [78289c2e39ef95cccdf24873f92258830a4c95de]
stable/6.12: [7f4064df8691895751fbe6a2470088301a15ab2d]
stable/6.18: [b6cf8d7245495271a335e253cfdcc0c5b9803de0]
stable/7.3: [4ab752e45018e83edd15ea5411896ff3be5829b2]

CVE-2026-146014: mptcp: clear inet_opt in the child of an IPv6 listener

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146014

Introduced by commit cf7da0d ("mptcp: Create SUBFLOW socket for
incoming connections") in v5.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0eee4a53c8b27955b640bc424187ae13922e92aa]
stable/6.1: [607b682bb27f6f1b56e67a841b77da8127772c94]
stable/6.12: [4fc4e58bc9f9aaf93f894be7dec77fd7521f4829]
stable/6.18: [ca18c6808063f5bf1f95c68d8289d1b8c86aead4]
stable/6.6: [836ea0d0f44c82d8d9a8715e3e454e2b16a5b4aa]
stable/7.3: [492a101f3ee3cf2f4deb33d7ce25756a51cd4575]

CVE-2026-146015: vsock/bpf: release sock lock while waiting for data in recvmsg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146015

Introduced by commit 634f1a7 ("vsock: support sockmap") in v6.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cfd56c8720f897c65ff00d4815df06946739e445]
stable/6.12: [a311fc14a4515dcf6041de3e90924e39ba7d44b2]
stable/6.18: [5d3668e35bc986fb6873f41ed395d03e6ded02c6]
stable/6.6: [311027f7b2854eedb3e5456731e22cba04ce804d]
stable/7.3: [73beefcc816ba3ef01e503b206793df0175bf088]

CVE-2026-146016: vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE reads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146016

Introduced by commit 634f1a7 ("vsock: support sockmap") in v6.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a4b5c8d6de914d4a9d78b1f5a30e0e66c031d650]
stable/6.12: [fac015f5458ed2ac491a52c5e5463b2f0cdda45c]
stable/6.18: [a2aa3ef46d889d7cd48e325ac25f9d1d4a12cef1]
stable/6.6: [0b97c1d502ca59af2064bbb9fe6ac826e1669444]
stable/7.3: [1cc8c009586354982eb985a210c37d0577cec526]

CVE-2026-146017: virtio: Release the OF node when unregistering the device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146017

Introduced by commit 694a111 ("virtio: Bind virtio device to
device-tree node") in v5.15-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b31ad78b6fc87209556621f615020fc02390f005]
stable/6.12: [969aebb79d49d693ee2c30c5bdabd4b10432ec78]
stable/6.18: [efb3823786b4370efbb92f6ee51163733b5c4d46]
stable/7.3: [94b8b52fe3e4330f83665d8798de37e39c0b471e]

CVE-2026-146018: workqueue: fix cancel_work_sync() on ordered workqueues

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146018

Introduced by commit 58629d4 ("workqueue: Always queue work items to
the newest PWQ for order workqueues") in v6.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa3089a04a4d529b61d7749bd691d99f310e87f4]
stable/6.12: [3a091e641330273a6648146c022f3b2fa25085c9]
stable/6.18: [dd8cb8bb646186d249f45e524d7bdd7917cc6371]
stable/7.3: [f44097c0b7dc8a60a71cb9fb75eebfa3d705b7d8]

CVE-2026-146019: x86/entry: Make SafeRET robust also against NMIs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146019

Introduced by commit 7e7f81c ("x86/bugs: Make Safe-RET robust against
interrupt injection") in v7.2-rc7.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [86d477c009ed7f3a24b420b7f4aa314fabe36be3]
stable/6.1: [097bdadb0568e917d230eba97fed88aae02f6f17]
stable/6.18: [551f5b87581b9bed3164da747378372a4748f221]
stable/6.6: [4c34a21ff85ce1e066afac4023e56e5f193ab668]
stable/7.3: [14be33e1733f056c84f72e93437c591a3025d0d6]

CVE-2026-146020: x86/CPU: Fix FPDSS on Hygon

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146020

Introduced commit is not determined.Fixed in v7.4-rc5.
The Hygon support was added by c9661c1e80b6 ("x86/cpu: Create Hygon
Dhyana architecture support file") in v4.20-rc1.

Fixed status
mainline: [4c2abd86d10720ce4a2330c2ca01cca39bd727ab]
stable/6.1: [6c1ed5b4fd7474860d9a00a0ebe22af9ff73711e]
stable/6.12: [773a2ed8600e86905d15b573e1effee0ee096926]
stable/6.18: [f270f4d8d2e0b1cf71f1a39afb0b81ecc9c8dbea]
stable/6.6: [b849a8c3bbd2557ab8eddcf552e35d7b0a4d3080]
stable/7.3: [f343936beb842696a3e1ccd3944a5d1134929c41]

CVE-2026-146021: usb: gadget: composite: pass the validated interface index

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146021

Introduced by commit 2f55055 ("usb: gadget: f_fs: Add the missing
get_alt callback") in v6.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a26bd9acee2f35f9d9d7e8772740c8c8329adecb]
stable/6.12: [39f556ced2d68308e3aa72e7eb8333c54d72fb06]
stable/6.18: [c7cdcbc0de68eb440a831fecb68adbf5dddf5464]
stable/7.3: [6a2d0fede38b58f48e982e522000e33b1518f879]

CVE-2026-146022: sched_ext: Don't skip NONE tasks in sched_ext_dead()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146022

Introduced by commit 337ec00 ("sched_ext: Implement cgroup sub-sched
enabling and disabling") in v7.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e43576b42064a7ba6e706027ce08840ce1851df1]
stable/7.3: [56a35fc1aad0798d4198947852847c9f3fd769a9]

CVE-2026-146023: ipv6: do not wait for a running gc in ip6_dst_gc()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146023

Introduced by commit 1495664 ("ipv6: slight optimization in
ip6_dst_gc") in v3.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5584a17feee004afa77ffb0df938011d7239de87]
stable/7.3: [d393963cf13626cd1b55a9f5f76b90428a2e958b]

CVE-2026-146024: bpf: Keep skb->transport_header for ESP offload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146024

Introduced by commit ec20dee ("bpf: Clear decap state on
skb_adjust_room shrink path") in v7.3-rc1.
Introduced by commit 33be492 ("bpf: Use the inner transport header
after a decap") in v7.4-rc2.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/7.3

Fixed status
mainline: [b9402346df887f453f5d2f3993a8addfe5b6c0db]
stable/7.3: [ec7c654fa8fca5493a395bcbc8ce7b02011402dc]

CVE-2026-146025: scsi: target: iscsi: Run the Time2Retain handler in
process context

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146025

Introduced by commit e48354c ("iscsi-target: Add iSCSI fabric support
for target v4.1") in v3.1-rc1.
Introduced by commit 80647a8 ("scsi: target: core: Release SPC-2
reservations when closing a session") in v5.5-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b30d7199af282be0a0db7f92fd8916a8ffa3d3aa]
stable/6.18: [6bb2e98976d52ee52d61e1a4155068d8da430a4a]
stable/7.3: [c947a2fcc46d41be6b4e01c9b9c0cc0ae8634dc9]

CVE-2026-146026: selinux: reject a 65535-byte xfrm context that
ctx_len cannot hold

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146026

Introduced by commit 86c8db8 ("selinux: fix selinux_xfrm_alloc_user()
to set correct ctx_len") in v6.16-rc3.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [ccdf17db1bca87a0a8cce47d51a3cb21290b8536]
stable/6.12: [13d461036c9da30d8c7992dd47f1f30c91f4c5ca]
stable/6.18: [cbd73d7a06a2ead972805af2387f281696eb2fa7]
stable/6.6: [81fd17c03294a9fada6e645fcb8b160140a56146]
stable/7.3: [64b34aa88b619a8e586b4c4d5053c4f4d741f626]

CVE-2026-146027: xfrm/compat: pass on the translated length of a socket policy

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146027

Introduced by commit 96392ee ("xfrm/compat: Translate 32-bit
user_policy from sockptr") in v5.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1213df0bc5993e479706c5eba5830243d778f164]
stable/6.1: [c16e16a30dab9ec87f714187a23dd60c41da0054]
stable/6.12: [70d68117a150d2dbdfb8e06dc9806b39c274efac]
stable/6.18: [696a4028a814cc104b5209c8e9086ac3edc9c64f]
stable/6.6: [16decb92574d77eef704e64a050906e87660c094]
stable/7.3: [b6da6475446c9f592d01e3d4cda806b7ca304866]

CVE-2026-146028: xfrm: fix IPv6 first-fragment protocol decode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146028

Introduced by commit 7a02070 ("xfrm: policy: replace session decode
with flow dissector") in v6.7-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a1fcc50e87dc2d42f8b11059f875ed99d1ee250b]
stable/6.12: [7271a60f12d96d389e30a0a7e50fffefcd943aa1]
stable/6.18: [e15d1be819c2280e682ed2c5703825c71195117c]
stable/7.3: [d108eea625fd25c4b3508b79f23fa8a32b0d6125]

CVE-2026-146029: xfrm: fix selector matching for IPv6 atomic fragments

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146029

Introduced by commit 7e3a42a ("xfrm6: handling fragment") in v2.6.29-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0c21f107b22100840b176b244a54b21bdba8aa9]
stable/6.18: [6fd5e94543a02479174c0560fd2e850e57a81d13]
stable/7.3: [2edc83ea3f0cbf910ca4b0f584485c76facb7486]

CVE-2026-146030: xfrm: ipcomp: account full fragment pages in truesize

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146030

Introduced by commit 7d7e5a6 ("ipsec: ipcomp - Decompress into frags
if necessary") in v2.6.27-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [66a8ea84d849423c832910f3be3cabe1f2dd0d56]
stable/6.18: [6e26a632081a256341c8dc6621f10f443389ea62]
stable/7.3: [af0ab5ce2efa08e7a78d08badf610a27ac24a5ca]

CVE-2026-146031: xfrm: iptfs: make room before copying a continuation
in reassembly

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146031

Introduced by commit 5f2b6a9 ("xfrm: iptfs: add skb-fragment sharing
code") in v6.14-rc1.
Introduced by commit 0b352f8 ("xfrm: iptfs: fix skb_put() panic on
non-linear skb during reassembly") in v7.0-rc6.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [a914eda8aad70a9994a2ed326db4c09bc24dc101]
stable/6.18: [adb75ca863a4d84e587ee104bfaf1910e14979f1]
stable/7.3: [72a032d5ada1af81cda240157a4a7a8aa583d5e2]

CVE-2026-146032: netfilter: bridge: detach conntrack template on
invalid IP frames

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146032

Introduced by commit 3c171f4 ("netfilter: bridge: add connection
tracking system") in v5.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [75dc1bad7897766e722e1552e5408e2497d6be36]
stable/6.12: [ff04b6213c4eabcdfb6ce818895cf82f20b8863d]
stable/6.18: [e1605935bcbc4cfa1a879339ed4a6e148ca82fb6]
stable/6.6: [dc7ee72bb34aa69ce13cfc3be85ea30cc8115d52]
stable/7.3: [dbdb3fffc7b59bb416701b006e7188e6081d0e8f]

CVE-2026-146033: netfilter: conntrack: skip unconfirmed entries in
/proc/net/nf_conntrack

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146033

Introduced by commit ea781f1 ("netfilter: nf_conntrack: use
SLAB_DESTROY_BY_RCU and get rid of call_rcu()") in v2.6.30-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [09ef4f3696ff1ef50ff5fcf521ac33a7d4317246]
stable/6.1: [ad4284896f5658d7cbf0866137bdb6d6fe08b088]
stable/6.12: [004de63865d17619aa6ac49253ccee633ce6cb88]
stable/6.18: [53e4548f36eb233039f40b787fa0e3677e77e377]
stable/6.6: [f46d69c4b5c721e4cf4b1d7a3f03ce4945be6090]
stable/7.3: [2f75ee6da742756af7e4451bdc15fe990360b9f7]

CVE-2026-146034: netfilter: conntrack: wait for RCU readers before
freeing the hash

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146034

Introduced by commit b60a604 ("netfilter: Add nf_ct_get_tuple_skb
global lookup function") in v4.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46a9489976c3f23338e140608c0eb2db877d7df7]
stable/6.1: [0d53d7a91b33a09527f712349ed875ebdd0568b9]
stable/6.12: [40fc33191049f19122377a50db1250f687a72059]
stable/6.18: [9b99eb1a8f46b3cf8a233f582e3c9d971bf8dc47]
stable/6.6: [a16620826165ae0791495493ae4e0aae21ddd4e8]
stable/7.3: [ac491a4adbffddcce6877468b7d28f276b2ec4d9]

CVE-2026-146035: netfilter: xt_IDLETIMER: restrict to init_net

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146035

Introduced by commit 0902b46 ("netfilter: xtables: idletimer target
implementation") in v2.6.36-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f841ee30156dbfa9c3f4430be49c0ec4a5da6b0]
stable/6.1: [a1e390eef59a7b4064d04b8956c62d5f53e83e7e]
stable/6.12: [0b8514dc089e1807c5258da4b48bcf06c409823d]
stable/6.18: [f69d230be264e528d1ef9adaa7e62d7b4eb4deef]
stable/6.6: [a5b75c1254be9ff5929e0b49c96c22445b238cee]
stable/7.3: [cf9f95d0e6464c12556f65b5d5f06fdb02a951b2]

CVE-2026-146036: net: fix xfrm_state refcount underflow and leak in skb_ext COW

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146036

Introduced by commit 4165079 ("net: switch secpath to use skb
extension infrastructure") in v5.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f48b1d42710f417bfb005f776423cd740ca86b5]
stable/7.3: [c2cadfee5c7899081cb7c8b7f8123cf58511bb2f]

CVE-2026-146037: kho: don't release incoming bootmem areas when kho_init() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146037

Introduced by commit c609c14 ("kexec: add KHO parsing support") in v6.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0e88c65680e2d0afd0abc557d138aed52ed43593]
stable/6.18: [f387a8080a158a52acc80829c00d1fd7e12ae3ed]
stable/7.3: [2d8af526415df5e66b7b4f06f57962cb677d48eb]

CVE-2026-146038: net: skbuff: limit folio refcount when copying skb
frag references

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146038

Introduced by commit 800d8c6 ("shmem: add huge pages support") in v4.8-rc1.
Introduced by commit 99cb0db ("mm,thp: add read-only THP support for
(non-shmem) FS") in v5.4-rc1.
Introduced by commit 793917d ("mm/readahead: Add large folio
readahead") in v5.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee5c8fcd02634e5a694f7fdcd352a0b0eb90de6a]
stable/6.18: [1047fd639b492530897b4ceb95e52703c5632a25]
stable/7.3: [ce692df4f402ca54045e1e6fecd3187412c95d04]

CVE-2026-146039: mm/swapfile: drop a large unmapped swap-in folio in unuse_pte()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146039

Introduced by commit f1879e8 ("mm, swap: never bypass the swap cache
even for SWP_SYNCHRONOUS_IO") in v7.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [65f208e1e60850d6cb812661289d67ac12da37cd]
stable/7.3: [65ce84bcc45c1f4153385cd350ca4bce17a25b4c]

CVE-2026-146040: mm/swap: publish cluster tables after reacquiring
allocator locks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146040

Introduced by commit cdd77f8 ("mm, swap: consolidate cluster
allocation helpers") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [afc0507d6e15cb21244f2b570dd57ced09375350]
stable/7.3: [704da61cdb9398662662df3190f3c9ffa97c3363]

CVE-2026-146041: mm/huge_memory: use NOFS when allocating while splitting folios

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146041

Introduced by commit 6b24ca4 ("mm: Use multi-index entries in the page
cache") in v5.17-rc1.
Introduced by commit eef88fe ("s390/uv: Split large folios in
gmap_make_secure()") in v6.11-rc1.
Introduced by commit 7897635 ("xarray: honor XA_FLAGS_ACCOUNT in
xas_split_alloc()") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [b4f63023d7cc2cd824f982a6f76ceb462b51fed7]
stable/6.18: [10391b8b2febf4332953119188c0dc2e1230d3d3]
stable/7.3: [5bd03b598e3e1e0691b13778463b2bdef219a494]

CVE-2026-146042: nvmet: fix one-byte overflow in configfs string show callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146042

Introduced by commit a07b497 ("nvmet: add a generic NVMe target") in v4.8-rc1.
Introduced by commit db1312d ("nvmet: implement basic In-Band
Authentication") in v6.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da4d3b7a809a62d230d05aea80272f7682e890e2]
stable/6.18: [41fe3d56a6db49596987dbaeee6ffce4b7ddb94b]
stable/7.3: [2b705b8039cf8f9851ef0ea7acf30383fd4220f9]

CVE-2026-146043: tcp: drain the queues of a listen() that fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146043

Introduced by commit 079096f ("tcp/dccp: install syn_recv requests
into ehash table") in v4.4-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90fecf4749729166fc823ffe101d27e595cb5fde]
stable/6.18: [b1aa5f104cc216d3b8d9b7a531c83bf1d2ea8779]
stable/7.3: [d74ee755e753cbb1a50b02bc9a1b08c01eaca762]

CVE-2026-146044: xfs: force all shared extent swap to use rmap shared path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146044

Introduced by commit 1f08af5 ("xfs: implement swapext for rmap
filesystems") in v4.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4f79502c168f1694109ab91afa5e57a678787e1]
stable/6.12: [68115cfba46aa93b322d4c995b8eba033866cca1]
stable/6.18: [636c6561a2f47b1285ddb6032ac51f470d41d868]
stable/7.3: [431c246b424b4012379e8d697e5c309307a68b01]

CVE-2026-146045: nvme: reject a controller type change on reinitialization

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146045

Introduced by commit e715b87 ("nvme: add capability to connect to an
administrative controller") in v6.17-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b7fa6736fdffd4a04ba18f4c96d926b4e96b66a5]
stable/6.18: [32ab51a67a7ae24b924e5d4f79c07232c876c81e]
stable/7.3: [152ce1d9a451d67e8db33643ddbb35322ceccee6]

CVE-2026-146046: xfrm: esp: reset outer TCP GSO metadata on espintcp input

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146046

Introduced by commit e27cca9 ("xfrm: add espintcp (RFC 8229)") in v5.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49d6c6c88b9d6f495f45dcf622f86de65ade5eaa]
stable/6.1: [07fd12cce7ac516ca9281fa839f857b88bd67894]
stable/6.12: [c08e82345cfbda47185f576e4e5aeb58702b0912]
stable/6.18: [3df9f78a31fbd38acac1bde5c1b168ce98535d21]
stable/6.6: [d565b0fe3c9d9be53ec84efa88bb0dc5a63fd6dc]
stable/7.3: [625558a9c44b5d2119d1611cf800bccba3f31573]

CVE-2026-146047: cgroup: Fix divide error on long fractions in
cgroup_parse_float()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146047

Introduced by commit a5e112e ("cgroup: add cgroup_parse_float()") in v5.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4ac4766e93f3873844ce4522d84c95e67f6dd2ad]
stable/6.1: [e4c1bc3d980063d53b504902a1cc72913a04b716]
stable/6.12: [23ab4feb632e367af44bf236c7db9e47f9ce53c9]
stable/6.18: [8fc1493270d73795a7c8a75306329577f46ace60]
stable/6.6: [68203fb5b13ce689db3b14fe70581c89303c0dc8]
stable/7.3: [44214dbe7f26f1815e47308b50e6fa1e9dfeb9ff]

CVE-2026-146048: usb: storage: shuttle_usbat: set the ATA sector size
at device init

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146048

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [39cbb13df4c3eebd3285407ea3c6df0ad7f22136]
stable/6.1: [85e5559a943f1eb9efc00f96299f857d3bc1bb92]
stable/6.12: [a88e19b6d77c8cc322be0c66fb0ff39765263218]
stable/6.18: [57eb7cebf14077492fd6b1c915e1810e7dc3a341]
stable/6.6: [3b7e9930cdb1a8092ac596936a395aacb44826dd]
stable/7.3: [2e3d89846e57269ba9061f8f3762c70364ddd2df]

CVE-2026-146049: scsi: mpt3sas: Fix off-by-one in NVMe PRP list
transfer size limit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146049

Introduced by commit 04631f5 ("scsi: mpt3sas: Limit NVMe request size
to 2 MiB") in v7.1-rc3.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [dd6ff53a2706628cdd08edb202e36153de22fec9]
stable/6.18: [42eb663fbb1e6f8afdc0bba08ad8032b07ad6c02]
stable/7.3: [73c05537a6b1b6cca1895f019d258a5ff3d4aaa7]

CVE-2026-146050: scsi: target: core: Disable protection processing for
zero-block transfers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146050

Introduced by commit 5835812 ("target: ensure se_cmd->t_prot_sg is
allocated when required") in v4.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6b745a4ae88a38871421eef2fd995cd308abce0a]
stable/6.1: [19c44c7bd6b826f67220c5298e67f1175409b143]
stable/6.12: [60130094236fc258ee4e0bc0ca090d9001a31d8a]
stable/6.18: [b228dbf02a4f9f7948343abbc4c3099b72ef4544]
stable/6.6: [7cb77820a4ff700e71ffe20cd4b5ae3aea8700e0]
stable/7.3: [6e6afa773ac628872a36e05a3713cf90592ee7dd]

CVE-2026-146051: media: amd: isp4: hold buf_list_lock while sending
buffers at stream start

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146051

Introduced by commit 2ccf48a ("media: platform: amd: isp4 video node
and buffers handling added") in v7.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c6b3f2e6b537ae78a01671513bf8437dc2c1fb2]
stable/7.3: [cfcaab6e82665a902895655fe1c1629da5a44ead]

CVE-2026-146052: mm: report all-zero cachestat for DAX mappings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146052

Introduced by commit cf264e1 ("cachestat: implement cachestat
syscall") in v6.5-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a0b98d51112dc0f369c26d0b5db0e5a787d431cc]
stable/6.18: [08eb9bf4a4aea11dd5fa183b777b16deb6d793a8]
stable/7.3: [bcabc2555b14b057aa5abc7aa099169e185a34ee]

CVE-2026-146053: tracing/histograms: Reject non-string fields for
synthetic string fields

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146053

Introduced by commit b05e89a ("tracing: Accept different type for
synthetic event fields") in v5.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c7868604fda5e937678653b8a7f67bdbeed3cb3c]
stable/6.1: [c192f063f43213d0e078a63f977eb24b2fc64480]
stable/6.12: [b4ffd33324dbfad3be322b51898e672cae606216]
stable/6.18: [54e5f2241ae7bb3ebc2292a332d88c4d15483e74]
stable/6.6: [da7763e742587a54d218ba94e3fea99cd88e6ba1]
stable/7.3: [02e62f837a592551fe690c76f8e3771bab9ba25b]

CVE-2026-146054: tracing: Fix crash on lseek of recursed_functions
file in WRONLY mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146054

Introduced by commit 773c167 ("ftrace: Add recording of functions that
caused recursion") in v5.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [498a0cd25dc6beb2df2872dc72c082ff6b4813a8]
stable/6.1: [e19600f6636ac1df76e80a7427bdd75060c88659]
stable/6.12: [9c88282cb63744fa02fd6472695d9456cbb5819a]
stable/6.18: [a8d708777b2bb5f614015766b0063788578aa2d5]
stable/6.6: [1ac7318c3bedf489c052016131a0bc9b05dfebd4]
stable/7.3: [3cddf8fd37e3d310f5319be34f2bfaa1c86c5f1d]

CVE-2026-146055: tracing: Free all event filters after RCU synchronization

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146055

Introduced by commit a9d0aab ("tracing: Fix regression of filter
waiting a long time on RCU synchronization") in v6.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [83df541b1f18c8cfde571fe1a9e23ecb61c93613]
stable/7.3: [113b38aa989c04ab06c4b74522312fc5f4c12316]

CVE-2026-146056: tracing: Fix deadlock and UAF when rmdir races with
backup autoremove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146056

Introduced by commit eca33fd ("tracing: Remove the backup instance
automatically after read") in v7.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f19be31878d4ad53a0ff709056a697109aec4bce]
stable/7.3: [5e50c77a062be99273f49bf59211f139e6a315f7]

CVE-2026-146057: tracing: Hold file reference in splice buffer_ref

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146057

Introduced by commit 73a757e ("ring-buffer: Return reader page back
into existing ring buffer") in v4.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b26dd76962f7f80947e7b346e2e479a3d7b2953d]
stable/6.12: [cba67732fca175a59917400d42188c923687fe1d]
stable/6.18: [fa9857a1479ffd3c5292df6aa04b34264e862176]
stable/7.3: [1847890de94acddc28ca4ca6da869a093a2d4495]

CVE-2026-146058: mm/damon/core: fix damos_walk() hang with zero
watermarks interval

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146058

Introduced by commit bf0eaba ("mm/damon/core: implement damos_walk()")
in v6.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c66912d6e0beb291786154849f4ab69901d1e607]
stable/7.3: [3d7e3b883cb57c4d2b05186d6f2f5ae1f29a2e2d]

CVE-2026-146059: ntfs: don't let a fatal signal interrupt metadata reads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146059

Introduced by commit 11ccc91 ("ntfs: update runlist handling and
cluster allocator") in v7.1-rc1.
Introduced by commit 115380f ("ntfs: update mft operations") in v7.1-rc1.
Introduced by commit af0db57 ("ntfs: update inode operations") in v7.1-rc1.
Introduced by commit 495e90f ("ntfs: update attrib operations") in v7.1-rc1.
Introduced by commit 0a8ac0c ("ntfs: update directory operations") in v7.1-rc1.
Introduced by commit 5218cd1 ("ntfs: update misc operations") in v7.1-rc1.
Introduced by commit 6251f0b ("ntfs: update super block operations")
in v7.1-rc1.
Introduced by commit 8506a80 ("ntfs: validate and reserve bad clusters
at mount") in v7.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
stable/7.3

Fixed status
mainline: [136760737a7659518e5aaa17b2630246ad0b7f33]
stable/7.3: [4c8c24c89306e88b6e94b3e8926a5fe5164b9a40]

CVE-2026-146060: ntfs: fix rollback after MFT bitmap run coalescing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146060

Introduced commit is not determined.Fixed in v7.4-rc1.


Fixed status
mainline: [4d179eeb91a0ffd1e9c86484e2febf4dcca1137f]
stable/7.3: [20974590d859f0ed10aa925116aa59515880296e]

CVE-2026-146061: ntfs: bound the adjacent cluster in MFT bitmap extension

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146061

Introduced commit is not determined.Fixed in v7.4-rc1.


Fixed status
mainline: [3f5836568741bd761b04b6d4512ff7d924a4ef3e]
stable/7.3: [9813f898a079c452a70d8a1a45f28c64d4226625]

CVE-2026-146062: firewire: core: fix use-after-free in build_tree() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146062

Introduced by commit 05bfb13 ("firewire: core: fix memory leak in
error path of build_tree()") in v7.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [dc6e8c0b700a8ffc7b1fd5731c8fe8e6727ebc0e]
stable/6.12: [87fb3abc1707514d9f7fe60c6efa4f7a0fcf0510]
stable/6.18: [787e67185d7596a6be4f00e66f8848d2d97393a6]
stable/7.3: [624e40bbaa9937d34ce50a0291d1d934f9dd8a64]

CVE-2026-146063: bpf: Destroy inode storage after an RCU grace period

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146063

Introduced by commit 8ea6368 ("bpf: Implement bpf_local_storage for
inodes") in v5.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f6f85b59efbda05fcc03472f57012759879f9875]
stable/7.3: [93aa8823bb59a5ef40ca67f1eea408b4ef6973f0]

CVE-2026-146064: lib/buildid: Limit the number of ELF notes per parse

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146064

Introduced by commit cdbb44f ("lib/buildid: don't limit
.note.gnu.build-id to the first page in ELF") in v6.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [12af212c4ffacd548a78f9383977ce6ad1f7ac42]
stable/6.12: [5e057647aad02ab95dc76aa12708fc845fed1cac]
stable/6.18: [32c1342f2ba23894494901b28b1f28e8c7be9210]
stable/7.3: [b94c7e23dae08e9699cdda682b754590618d6a5b]

CVE-2026-146065: lib/buildid: Check the file type before __kernel_read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146065

Introduced by commit 777a856 ("lib/buildid: use __kernel_read() for
sleepable context") in v6.19-rc6.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [03b36597131397fc5db78306b3fae5e7513b0cfc]
stable/6.12: [e38d708502c185a8357cb966cd92524c90134e57]
stable/6.18: [0b3df64a8732dbef0fcd5faf25db1172f0335934]
stable/7.3: [f29746add43d1b39e0e2addbb4b5f5f8db67ee83]

CVE-2026-146066: lib/buildid: Check the offset before __kernel_read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146066

Introduced by commit 777a856 ("lib/buildid: use __kernel_read() for
sleepable context") in v6.19-rc6.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [adfc32b685e82b11c7a89dd7c3f489e0a30b27a9]
stable/6.12: [ab888c18212293dab51ba82a0bea703fcbe6f00a]
stable/6.18: [6c7da0a7d0638eea90851a5aa319e970278a15b9]
stable/7.3: [d98b0190c79c38dc3ab80b7f02a9e11d9da307c5]

CVE-2026-146067: bpf: Read the pid ns once in bpf_task_from_vpid()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146067

Introduced by commit 675c359 ("bpf: Add bpf_task_from_vpid() kfunc")
in v6.13-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22d31f270ef63db85c939a16224282aa199dfd78]
stable/6.18: [ce4426d0b1e8f3f70ebff23a47cbbc711f9545f6]
stable/7.3: [15de617c1f86c7ca3e900e8ccdbf9257a02de83b]

CVE-2026-146068: bpf: Reject kprobe_multi links on coming modules

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146068

Introduced by commit e22061b ("bpf: Take module reference on
kprobe_multi link") in v6.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3d6bc938760f3c228307df6a6e5989d057ed7781]
stable/6.12: [b41004214e9b0a29991cc378f880979ce3e347d3]
stable/6.18: [1df7c912092ecdc2fbc15760af7f9ba43a1c2027]
stable/7.3: [66ac0cbeed6b6b6122d82537265ea8c27bbf9baa]

CVE-2026-146069: bpf: Reject raw tracepoint links on coming modules

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146069

Introduced by commit a38d110 ("bpf: support raw tracepoints in
modules") in v5.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd535e97a1f3718bb744a6da9ba83ec80c6beb54]
stable/6.1: [d1070a2395c184865ff80cb00c5e992ac8412930]
stable/6.12: [0fadb7500dac805290048711a4d12191db0e15d1]
stable/6.18: [45746f6a1a9facd376e583f9e1f8f0a9946f204c]
stable/6.6: [04d2e2617d0ab8d1880a308a6c8848babd51b68f]
stable/7.3: [0227c2f8d61518e7e02be15e681bae58fb55f02e]

CVE-2026-146070: tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146070

Introduced by commit 51c5d0c ("tcp: Maintain dynamic metrics in local
cache.") in v3.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fe72539089a585e6f65f9d6024096b559c0c716c]
stable/6.1: [f9abf6da0b7546a82318209792b0e106ccce65b4]
stable/6.12: [c571da762079b9d3580c1161c15134d89403769d]
stable/6.18: [7d5e6142573c25b7d866f5b8006fe61216e5d061]
stable/6.6: [c8a20795e3a13bc52e14ae6658b57bcbd3afff2b]
stable/7.3: [95e944497c057575efaf4c61bb46690800da51e0]

CVE-2026-146071: gpio: pxa: Publish the legacy IRQ domain after GPIO
setup succeeds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146071

Introduced by commit 7a4d507 ("gpio: pxa: parse gpio from DTS file")
in v3.5-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f4379936003e4a233ed8d7b8ab299630bae85fec]
stable/6.12: [60105f199b04f6bb68a00a8c827bcd71dce4f756]
stable/6.18: [4cd3a5f1a097c3519283ff6f677caad732048de6]
stable/6.6: [91dd55f232cd57e5c5deb6edc58d8a779244f4dd]
stable/7.3: [fd7e5f579f1d4bda76db419e94e39e9cf44a143c]

CVE-2026-146072: gpio: avoid undersized array bitmap in get fastpath

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146072

Introduced by commit b17566a ("gpiolib: Implement fast processing path
in get/set array") in v4.20-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [539b7b053a247ccc6cd2eec6978d794730cd6d64]
stable/6.12: [4f8e4828e3c81c1da9484f7296ca52b6eb95ab51]
stable/6.18: [08bf680c62b3c6e59ec8504ae184acb0f9d32f72]
stable/7.3: [e2750092e35038930cd2f8f9ecdc00339426a7be]

CVE-2026-146073: drm/panthor: Fix iova_mapped_as_huge_page() for imported BOs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146073

Introduced by commit 8e7460e ("drm/panthor: Support partial unmaps of
huge pages") in v7.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b90f0094937e58a8dc46fac574eb85ac8da9b6cc]
stable/7.3: [84962df92c1de1a6a97c16470d5277126cfd2d20]

CVE-2026-146074: tcp: do not BUG on an unreadable urgent byte

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146074

Introduced by commit 65249fe ("net: add support for skbs with
unreadable frags") in v6.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7382c17cf306b95e4cdc118b6be1288855d87ede]
stable/6.12: [6ba06696094c62e895c78fcdf3a9bd5bd66bc0c7]
stable/6.18: [6bfb8dada046e56420a7b656bcade08eaa20507e]
stable/7.3: [f651a6714a42e0e38fc716240bda509324fbe73d]

CVE-2026-146075: bpf: Use the checked TCP header length in the syncookie helpers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146075

Introduced by commit 70d6624 ("bpf: add bpf_tcp_gen_syncookie helper")
in v5.4-rc1.
Introduced by commit 33bf988 ("bpf: Add helpers to issue and check SYN
cookies in XDP") in v6.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a4a304f126da4e4bc8122b6cedce4f28b4868e25]
stable/6.1: [fb15d98792147248843fdf840ff687c6cd0bdcae]
stable/6.12: [2e251429aa56063706a1ab101ea280ca350d16bb]
stable/6.18: [21eb686de06b8811e49638086b655aa0b69d0d1d]
stable/6.6: [1c8824b4e60235f97a21c51fb58d37c7a6242286]
stable/7.3: [408db2acb4a20aadb3b5f570b200cc2c6053fef7]

CVE-2026-146076: drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146076

Introduced by commit 8f83f26 ("drm/mediatek: Add HDMI support") in v4.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0743a8f035c5c4a043712d1e0e34776e7e41bc71]
stable/6.18: [d02651029237022945bf0321f859a289bd88415e]
stable/7.3: [ad7f5684d80ed5728c28f70e95a2aa5d5e90302c]

CVE-2026-146077: drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146077

Introduced by commit dd5080a ("drm/mediatek: add dsi interrupt
control") in v4.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fae85bb910f1c5c70d49d7d72e699ee1783902eb]
stable/6.1: [9bfb51de9f8dae1ba2b1e091749d0a31b14ae2c7]
stable/6.12: [fe11c2c23a629b8c253a9435994e1959e6ffc00c]
stable/6.18: [39a030dfa096f5518332dd566de6e800f6f93604]
stable/6.6: [c431f153f7617b5f3366e558c6f2e76712d6307c]
stable/7.3: [b3b20c3f85cfa974d81fcb3a038f166e6d446a66]

CVE-2026-146078: drm/xe/guc: Sanity check GuC-reported hwconfig table size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146078

Introduced by commit dd08ebf ("drm/xe: Introduce a new DRM driver for
Intel GPUs") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [768b0a41fe043deeacca43848f141cb8eff5eaca]
stable/7.3: [dfcbf311d9e597fa0db928f320c36ea0bdb0c9de]

CVE-2026-146079: drm/xe/guc: Reject a duplicate deregister-done G2H

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146079

Introduced by commit dd08ebf ("drm/xe: Introduce a new DRM driver for
Intel GPUs") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a8b342430e3529cb1773be45115a708213430517]
stable/6.12: [9663a63cecd292e458d4d73dc0a99e704baed2ac]
stable/6.18: [be3e60588c6a33e5a172425255add25dc96e6281]
stable/7.3: [c4181f5135bea197d432af92a53b1cd5e49cc3a2]

CVE-2026-146080: drm/xe: Unplug the drm device on probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146080

Introduced by commit 60bfb8b ("drm/xe: Unregister drm device on probe
error") in v7.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [4051da01a53317543a43efd3721349ac52644353]
stable/6.12: [0b0580cfa3d4f7028af5075f607154a5270d38c9]
stable/6.18: [15cf83392ed4cdc2d3dc6ced7a7022e76d139dde]
stable/7.3: [db607d2e2d17b75d17770e3617bcb7ffc0052c6c]

CVE-2026-146081: drm/xe/survivability: Fix infinite loop in aux info traversal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146081

Introduced by commit 5e94031 ("drm/xe: Add functions and sysfs for
boot survivability") in v6.15-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8e9468fa3a42c7d123889097290a7259f09841fe]
stable/6.18: [36019ba16d0b0988537eb82d4c0d6fe14ce5cad5]
stable/7.3: [eba5598aa07d1f49a0f0e89090cce8befcfababb]

CVE-2026-146082: drm/xe: Hold a fence reference while waiting for migration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146082

Introduced by commit dd08ebf ("drm/xe: Introduce a new DRM driver for
Intel GPUs") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9380796af998e82fc9165ccd98c6876a1afddac3]
stable/6.12: [70c2410625297c38415818e8d6c0bbd911ac330c]
stable/6.18: [07e7791c0ae0fd0fd1b9faba87064f6aefa51519]
stable/7.3: [5f5aaabebc9c94e870ee18a811bf06c80d7ff52f]

CVE-2026-146083: net: don't leave napi->timer queued when deleting a napi

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146083

Introduced by commit 6f8b12d ("net: napi: add hard irqs deferral
feature") in v5.8-rc1.
Introduced by commit 3fcbecb ("net: Add control functions for irq
suspension") in v6.13-rc1.
Introduced by commit 58e2330 ("net: napi: Avoid gro timer misfiring at
end of busypoll") in v7.1-rc4.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [c1c39137dcc3134010566ff29a81c93124efa539]
stable/6.18: [0d7be82ecfae739edbdb9c449c30ace834465c6e]
stable/7.3: [01673bf048fe920d6f3705a65e9dfc8aa92a902f]

CVE-2026-146084: pfcp: drop packets until the device is initialised

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146084

Introduced by commit 76c8764 ("pfcp: add PFCP module") in v6.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b6c8f45ed340f00bf2004d407cf7316fe3e24c48]
stable/6.12: [3a1f5b62fc15c0a2e89f0631514d88387ef8319f]
stable/6.18: [0a29635aac1d3618d0d0dbca1bcc1a797126deee]
stable/7.3: [cc18677ad708181882bf526999f1072b4917548a]

CVE-2026-146085: mm/hugetlb: charge the copy made at fork to the parent

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146085

Introduced by commit c2deb13 ("mm/hugetlb: charge folios to the target
mm's memcg") in v7.4-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/7.3

Fixed status
mainline: [858187069c7923cadd022db0fdbc563a57720287]
stable/7.3: [a309f55fcd23e7ad17fb18c57b58aa036fa4b446]

CVE-2026-146086: net: keep skbs that carry a socket out of gro_cells gro

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146086

Introduced by commit cf7fbe6 ("bpf: Add socket assign support") in v5.7-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a3ee12c2009393da41e227e39a6c034a8a9b471]
stable/6.12: [77da324dd52f082f628350eebfaaaa4c5a86463d]
stable/6.18: [311324cd50d689d7af825fd5a4466b983252a6ed]
stable/7.3: [6ee831766fa307ec8bbcc4842f02b573765bdb58]

CVE-2026-146087: net/mlx5e: TC, use the owner eswitch for encap neigh updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146087

Introduced by commit 8ce81fc ("net/mlx5e: TC, Add peer flow in mpesw
mode") in v6.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3de4ad91efcdc0a406331adeedd316b7f0a83ace]
stable/6.12: [37f4fca4af73c08a4d36dbf4fc188883ebe46637]
stable/6.18: [4d3eca9f38261d56ac9313aebbf25467827a2bad]
stable/6.6: [dd23173bf98a258525b6ca5199e6fb259b9ec5c5]
stable/7.3: [0e302650deb5145c7416de1068da957988e1f5a0]

CVE-2026-146088: xsk: parse Tx batches in packet units for all shared-UMEM pools

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146088

Introduced by commit d558196 ("xsk: support ZC Tx multi-buffer in
batch API") in v6.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d546d385c3045e9b76a3b62e490cb8e0a755baf]
stable/6.12: [2685661a4665b0e1c71f2fdeda7e5e819d9a31ef]
stable/6.18: [4cf11e5c24906bd18927720048aaa3fdd999cf17]
stable/7.3: [4002c277c7806d98603d9bb76a3ef0fd3a485c1a]

CVE-2026-146089: genetlink: Reject joining multicast groups no family owns

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146089

Introduced by commit 4d54cc3 ("mptcp: avoid lock_fast usage in accept
path") in v5.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6671b690dd5ed47ccc88ef2400e6d2de1e9dc5a2]
stable/6.12: [68092dc578df3881a2c59053b39e4e4460c98a51]
stable/6.18: [c6454f8cc644d108e2fcbfcf9fa0a1824bc09183]
stable/7.3: [723bc2617ccfe0750a1e9a733589199369360003]

CVE-2026-146090: tipc: free the tunnel packets when failover
tunnelling stops early

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146090

Introduced by commit 2320bcd ("tipc: fix changeover issues due to
large packet") in v5.4-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ad5ef488d42320cdec2cdaeef1ea4741c3207d6]
stable/6.1: [fa875ac47c715f83d21718cc8402c13fbd09fe33]
stable/6.12: [ff3c5d8dc8ac9b3baf53e672b21eb6bf49675e96]
stable/6.18: [b4402e4e5e7ee53ed88fd20c67aea51fa68bcabf]
stable/6.6: [0cb336ad18c2302d97d7dba39e71d5a1117de163]
stable/7.3: [75f87189fb7c7ac27f755ce478780481092cfa4d]

CVE-2026-146091: vlan: drop the promisc/allmulti references on the
real device on delete

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146091

Introduced by commit 27b9180 ("net: vlan: don't propagate flags on
open") in v6.15-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [04ca6fe63d63bafec1e97c187c108f2ddf2328ce]
stable/6.1: [07a80d34529b208e23bbb2ea609881b763f47362]
stable/6.12: [151d17f744dc91c05de476828ab9a4ccaa9d7df8]
stable/6.18: [38a025514426fed46d8aa1531f0ca6ab2a3ce1dc]
stable/6.6: [c0958bd736789ae84ea6d3b93e4d5ac7790993a1]
stable/7.3: [3bbc5bb98e27f8d7a892a29b020b2b35a1397b87]

CVE-2026-146092: sctp: keep the port of a bound socket when adding an
address fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146092

Introduced by commit 29b99f5 ("sctp: destroy bucket if failed to bind
addr") in v5.3.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a0c304e6db0f8e54831369725c305808e385e91e]
stable/6.1: [3bc00fec00a3ac14a0aea200cc6ff4df51e52571]
stable/6.12: [5550acd92407354d23205a18eb01f7e3256ab851]
stable/6.18: [47874a183b44d6c8e0c21af4e552801f24407207]
stable/6.6: [552787eaa737d7561d343231ceecf0d561dd892d]
stable/7.3: [9fe5fa0cedb104b8beb85c2fd1385efa38694beb]

CVE-2026-146093: net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146093

Introduced by commit f86488c ("net/mlx5e: TC, initialize branch flow
attributes") in v6.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce0791c3406eebf7e969c635da3b2feb30c302b5]
stable/6.12: [5886d6ba355badd26c7e1a75f28a2548542ff21b]
stable/6.18: [64772864a9f7af2970b8043295c0cc7a3317d7df]
stable/6.6: [e48292e127bd524fc76e54411ad017dce4d68108]
stable/7.3: [07837787e5e7039f4970ef04b4fefeab729dd651]

CVE-2026-146094: mm: kvmalloc: Bail if called with soft or hard IRQs disabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146094

Introduced by commit c630767 ("mm: kvmalloc: add non-blocking support
for vmalloc") in v6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [693c2e04e3f1d4c59af236e1211b7b8cb165a790]
stable/7.3: [f0844aaa1144955010df4f375a6f2d8714dfc49a]

CVE-2026-146095: iomap: disable I/O polling when direct I/O must wait

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146095

Introduced by commit 9650b45 ("block: ignore RWF_HIPRI hint for sync
dio") in v5.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a302736c8c0a9311280ee6b354eb10776bf68f2d]
stable/6.12: [d20af5200d056b5115f64f3306662c8a7c590bfa]
stable/6.18: [8034c49de0a2663b0263d3c0401aa4e54938c9a1]
stable/6.6: [2acf67b0739845e4a142e4ba5088d02293b1c88e]
stable/7.3: [aa66b27119fd1b6c08fa11f9953d9c843f555ddf]

CVE-2026-146096: net/mlx5: HWS, fix action STE double free on rule update

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146096

Introduced by commit 3fc44ca ("net/mlx5: HWS, update flow - support
through bigger action RTC") in v6.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7903980261cb4e87fdbb8b523a06d98fc0571783]
stable/6.18: [ab9d4be846c664599b02aa18d7085a24db982a40]
stable/7.3: [ff7584e563931c6d1c8268a6b39b9be70f8fe828]

CVE-2026-146097: ALSA: FCP: avoid leaking uninitialized heap memory in
fcp_ioctl_cmd()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146097

Introduced by commit 46757a3 ("ALSA: FCP: Add Focusrite Control
Protocol driver") in v6.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6649289ce691dfee787c3e5f3467f7cfd8bcec2b]
stable/6.18: [cba5965129e9509c86b781ae72ce622d62d9827d]
stable/7.3: [ade9c8146c26a7384fbfd5284929d9b18f6e168e]

CVE-2026-146098: bpf: Prevent reopening BPF token inodes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146098

Introduced by commit 35f96de ("bpf: Introduce BPF token object") in v6.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [290165095b08c2245d751f9d4a188b5e602c2bb2]
stable/6.12: [1e3aec3b598a30805f0a4aef7a79662427d19062]
stable/6.18: [ca7bde1e4d7b7c2f44b7c04e604ee2601a342082]
stable/7.3: [2cc764004a13db3a8b0d8c4145ac45ec6902e443]

CVE-2026-146099: watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146099

Introduced by commit 72a9e7f ("watchdog: Add new arm_smc_wdt watchdog
driver") in v5.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8cc8b1b3b062ad9031f1cb444763666f349c9eaf]
stable/6.1: [8bef1216e90d25b017dc8f7e0222f8a4e5bf99e3]
stable/6.12: [b1789b8e6666b14fd530899605a39b1fdc44ebbf]
stable/6.18: [e0510e5774dd52eeaa6bab83f5183fb128ae7651]
stable/6.6: [9bad06841f7c7d312d98475213ac196fd57cdcc1]
stable/7.3: [7dd8e7bf02f6cf6940a67ff54c6c2db862cd6ecd]

CVE-2026-146100: netfilter: nf_tables: only disable tables on a
dormant transition

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146100

Introduced by commit 31bf508 ("netfilter: nf_tables: Implement table
adoption support") in v6.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee5c04c7d9d5cefd08ca7eb6e9bf434fecf44f92]
stable/6.12: [f761e327d0f9f15814c92d8e07856839d07fcfcb]
stable/6.18: [c827da3102abbd020d053cd90e9e301ceb5b3b91]
stable/7.3: [51726f7204e2574d9fd9ba8e140db63be200e886]

CVE-2026-146101: netfilter: conntrack: limit master chain depth

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146101

Introduced by commit c1d10ad ("[NETFILTER]: Add ctnetlink port for
nf_conntrack") in v2.6.20.16.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fe32ee624fcc48f85bd798e37929ad110216ca71]
stable/7.3: [288fbccac0d19555eaf91c21e79327000576500e]

CVE-2026-146102: netfilter: nft_synproxy: only handle pure SYN and ACK packets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146102

Introduced by commit ad49d86 ("netfilter: nf_tables: Add synproxy
support") in v5.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3d348de3e99733c0791740914ad387e25145243]
stable/6.1: [9e565ee49ee41e4c666dd831134f6771000f3c23]
stable/6.12: [991f8396dc734dd5c955a91beb42d0feb94dc2d2]
stable/6.18: [f4509f020fed1e596989c3bb868a62eb0c97ffe3]
stable/6.6: [4fcaf85e98accea545b9c1dbd1b2f4c902ed75af]
stable/7.3: [955ffcd29eeea9b4c6eb3c0b2ccc1bb7f560e4da]

CVE-2026-146103: nvme-fc: initialize result on transport failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146103

Introduced by commit 27fa9bc ("nvme: split nvme status from block
req->errors") in v4.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d6beb0073327394bce5777bcb6c7583f9e91714c]
stable/6.1: [37c9e6901b22232e563c26de15f6f912035e7cd3]
stable/6.12: [44b45d8f65af796adeba7b236fd84a44b7614b25]
stable/6.18: [5c1221559d6b34f193f5813c93a44c3999b3f9d4]
stable/6.6: [d93380f45b7b250de347a6a3f87e17b61dac6cf8]
stable/7.3: [52c8358b5724a75476a543be120747cfe4fe3858]

CVE-2026-146104: drm/panthor: Fix NULL pointer dereference in sync
signal cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146104

Introduced by commit 4bdca11 ("drm/panthor: Add the driver frontend
block") in v6.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f333c38eac95cef6e1d54681b010c6531a7dcb2]
stable/6.12: [bd4186ee60476020d0dd0f872cdbd06bf0a6b87f]
stable/6.18: [fade59deddc43a8eeb5ddc1f67281eeed9c9e419]
stable/7.3: [b30b28799addcac5a18de38b3a1291297d8e3ed5]

CVE-2026-146105: nvme-auth: validate DH value length when reusing a group

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146105

Introduced by commit b61775d ("nvme-auth: Diffie-Hellman key exchange
support") in v6.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5cce12122887aec39b5b9d289cd058c8c5ca2d16]
stable/6.1: [5899eb7484d48ce02401c750418c416a22427df8]
stable/6.12: [a3c796c69bbbeb372201c0250381074fce9945f0]
stable/6.18: [e889b2858a5194d0887a1262badd76d999c52ef6]
stable/6.6: [baf72ca662dd699a9c30a7ea1410f7565f54dfcb]
stable/7.3: [ab6827c4dd8ebd0324efb5ceb79a313bff6182a8]

CVE-2026-146106: nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146106

Introduced by commit 1a9460c ("nvme-tcp: support simple polling") in v5.4-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dec3191a73935e2ed7eadffaa0bd3b723a7122a8]
stable/6.1: [cdbb7a870a7a1afc04e15e3248f955cd305b4258]
stable/6.12: [f734c243bfe5eba24967febf5bd5940ce0869b91]
stable/6.18: [90ac3b91081f280364274a17b6295ed852fe78f3]
stable/6.6: [52cad4f2f4cb84ebf422a33b2561e3dec3fa0729]
stable/7.3: [5e3267284bbc744bfaab78d0a58e22b3aa742cb8]

CVE-2026-146107: nvmet-fc: put queue ref after FCP IOD cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146107

Introduced by commit 619c62d ("nvmet-fc: correct ref counting error
when deferred rcv used") in v4.15-rc2.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6d92304f976ec23a7bfcefd505f0993ab5056ef8]
stable/6.1: [2a3a2bbaef03e368afebdaf3b673cdaf52168f75]
stable/6.12: [6fed54a412189ac72621a7fe0296bbc21f9395d1]
stable/6.18: [5dff7df74ecd8175123d3357b4a1da5055a6eadc]
stable/6.6: [c2c3c92a3ac3b3b08014ff4b440ff7da21489fee]
stable/7.3: [d395c4765bdc8c017bcdca16d8e04fa893ce2c67]

CVE-2026-146108: net/ncsi: bound channel walks by a valid Channel Count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146108

Introduced by commit e85e271 ("net/ncsi: Fix the multi thread manner
of NCSI driver") in v6.10-rc3.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [c37dc36c4bfbf145289be686bd5fe8950c66d83e]
stable/6.1: [97a29fb8199f7afb35426eff0eeaf3c0ef9b7dd5]
stable/6.12: [760a1e46195cc28af66a526353122ce7237213c8]
stable/6.18: [a999c1eae1a2b8fbba6e4bfdb1542a9606720fa5]
stable/6.6: [8ab9d36d38b95ea819d1d547bda948f3875976af]
stable/7.3: [0a18581e41e04479f2884cfb3fd305299fd02ae8]

CVE-2026-146109: net/mlx5e: fix NULL pointer dereference in arfs_create_groups()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146109

Introduced by commit 3c6d518 ("net/mlx5e: fix a double-free in
arfs_create_groups") in v6.8-rc2.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [21a41535cf1730fb2dceed58d6fbd53f6d297f8a]
stable/6.1: [fb61bcf82f248a95f8929b9925de49625e8b9562]
stable/6.12: [53c885cd7976a7c4881c72cbc1ae31a052b35696]
stable/6.18: [ed3ebc7c3f84b486f4c0dd503457cd311b61a0ef]
stable/6.6: [679f914eda9382b636e660922ef9f1f6a5229f0b]
stable/7.3: [ed599ddeff0cec76a6a6bf8f3a3f11c20f63527e]

CVE-2026-146110: gpio: xlp: Unregister the GPIO chip on unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146110

Introduced by commit ff71880 ("gpio: xlp: GPIO controller for Netlogic
XLP SoCs") in v4.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00d1323b10c6d34d7b47fd9a9da8026c6f43214c]
stable/6.1: [b7d81946892f89417e8f443bcf233fd785b8f504]
stable/6.12: [5d6f747fe3945ff0fb92a4a6fd015f6c56a7cd39]
stable/6.18: [30cab791ad6a34a1d2163b56ebf1a52742f70c29]
stable/6.6: [f8ba2f12dae8e781ef312a2fd45a219ecec30f03]
stable/7.3: [e95fa5e208684cc922fc3573598b3a32cdb4e9a0]

CVE-2026-146111: gpio: sifive: Unregister the GPIO chip on unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146111

Introduced by commit 96868dc ("gpio/sifive: Add GPIO driver for SiFive
SoCs") in v5.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [842e752b40bfd8c5becab4edef14e87194abc88b]
stable/6.12: [646a0b42a872a0f63795421b5ddd8080250df747]
stable/6.18: [cde9c8d5e71330d035a86c79be88e6720cc4927f]
stable/7.3: [ff3c8c345a3d0ffaf7e93664ddeb2b69568ab59b]

CVE-2026-146112: gpio: loongson: Fix potential use-after-free on unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146112

Introduced by commit 70e703e ("gpio: loongson: Create a dynamic
platform device") in v4.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [001879cb06d3a1ace78a2a36f1c8a1024eb39a14]
stable/6.1: [f3ce605e8473e40b749a8ebaa2a36840a6c52734]
stable/6.12: [b00a464d4855aa1fdb6690293f48dfaab1ee3f59]
stable/6.18: [cc6093417f2b6b299b2de6563bff0d26d83e7197]
stable/6.6: [0a00057efd76e81950436c3750c85292be95c76f]
stable/7.3: [e985fedc344dc2b642abb7c254900f854e27c879]

CVE-2026-146113: tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146113

Introduced by commit 8116441 ("net: tcp: add per route congestion
control") in v4.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [431f957cb67c29426cd056bb2f3bbcbedb01c314]
stable/6.1: [6a7149d29ef9556ba5b9575376ac702f79f5ecef]
stable/6.12: [ed8fd69b9daf33a7dc563e4d0f49c5d4d6820b2d]
stable/6.18: [ec23fdad7897f1515986108d5b13c1aee2961170]
stable/6.6: [c4f1f9ac12bf613e03ed9c6cbe7650a02a891536]
stable/7.3: [f268bce221db0686e4ab4d4ae8788b13518926ce]

CVE-2026-146114: net/mlx5: fix a stack over-read in the QP debugfs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146114

Introduced by commit db81a5c ("mlx5_core: Improve debugfs
readability") in v3.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [622f31147e578d19a509fd55fbbc68119c0f0c77]
stable/6.1: [f894964d1fcb7b87db079df1550eafc5873e6a2d]
stable/6.12: [86dbad417fa710f87cf13fc4219d03eb8b22e321]
stable/6.18: [1b0b844e787e83f4a49f6b08a5ad61afa36336da]
stable/6.6: [b85ce8acfa315876e22000855437c647eaa50b19]
stable/7.3: [e2aedc5ee28290e57ed39b3e1bdd5b71a5f35613]

CVE-2026-146115: xfrm: Wait for an RCU grace period before freeing device state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146115

Introduced by commit 07b87f9 ("xfrm: Fix unregister netdevice hang on
hardware offload.") in v6.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [d4a171f1bcd67668f107ecf7ae169749c6155a29]
stable/6.18: [013c26b67dbd4604a5bf594d17f8de0b2a19d45d]
stable/7.3: [588ce82c52275fbf16a2be833099ad2012e67ae2]

CVE-2026-146116: xfrm: Serialize device state teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146116

Introduced by commit 07b87f9 ("xfrm: Fix unregister netdevice hang on
hardware offload.") in v6.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [fee0b300b693f5dcfdc5dd9170a4990558d16640]
stable/6.18: [6187ade820eb949c6052d00e12befcd1eedbf6da]
stable/7.3: [8dafa6a74fd9443902e642e324397eebfd90dc63]

CVE-2026-146117: xfrm: Give GC list nodes their own storage

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146117

Introduced by commit d737a58 ("xfrm: state: don't use lock anymore
unless acquire operation is needed") in v4.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae12bd0175b218deb33f013587d56e17dcd7d2bb]
stable/6.12: [cdf159dd8d22e759f677ddd42a1b9a1874b7ffcc]
stable/6.18: [1f6d1f7615b29f66efe231df7ae986175dba5ee1]
stable/7.3: [27de17e95afedd6cfbe3958738319fd898226c3a]

CVE-2026-146118: tipc: compute the rekeying delay without wrapping

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146118

Introduced by commit 23700da ("tipc: add automatic rekeying for
encryption key") in v5.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e2fb9368a41662bc54624f9be87ea8989b109306]
stable/6.1: [3d6f9f3f07abedbf65645eba96927c97195af233]
stable/6.12: [f98c674d1b5e8f232d0858ed965e79b987805a2b]
stable/6.18: [02aae4afa1102942fda3b985c6f248d4f12cfa39]
stable/6.6: [68c67b9fc9f1d5f7a78e4600e414a0d0e374e54f]
stable/7.3: [f4d1640e9238fd5e69a7a2e3b94df34e189d5094]

CVE-2026-146119: net: tn40xx: terminate the PHY software node property array

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146119

Introduced by commit 25b6a6d ("net: tn40xx: create swnode for mdio and
aqr105 phy and add to mdiobus") in v6.15-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [274e154322b0c09a986a20f5932151be15c90702]
stable/6.12: [fd76b1d123a6f148630047ff3ba489087072f441]
stable/6.18: [aceb44c3f96476ad779709d9b9a6239430cd9242]
stable/7.3: [e5990fc3d6910d5bd340f83b84359d7664d57b4e]

CVE-2026-146120: sctp: pick the AUTH key by the data chunk type that is sent

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146120

Introduced by commit 0c3f6f6 ("sctp: implement make_datafrag for
sctp_stream_interleave") in v4.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ca5a3b4c2350c7b5850d8c12cdb9bfad6f2c8ac]
stable/6.18: [77fc6b81c5cb41c825bea9800ac6f02013d86814]
stable/7.3: [84dca09a3f87d27009f610cd2d02f9153bf3f3be]

CVE-2026-146121: net: marvell: prestera: Fix skb leak on error in
prestera_rxtx_xmit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146121

Introduced by commit 501ef30 ("net: marvell: prestera: Add driver for
Prestera family ASIC devices") in v5.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ab65bae7b4d788b83dbe349ecc0b5dd7aa902b6f]
stable/6.1: [fcc60f217a55732bc40468d23b57a3b9ae57c4c6]
stable/6.12: [0e21e8ba5afe8f88236185fcbbed7a685d3e5a71]
stable/6.18: [d52cd29bc199af18dc663743d43a051cd31fa47d]
stable/6.6: [084b5d040b31f43bc2872080e183043b660ad282]
stable/7.3: [3d797c64ccbb119c66e62bfb703dbed1a2186062]

CVE-2026-146122: netfilter: synproxy: prevent unbounded recursion in
transmit path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146122

Introduced by commit ad49d86 ("netfilter: nf_tables: Add synproxy
support") in v5.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62d0ccd038ec03544d10da71ce8115a252ca9d88]
stable/6.12: [c8d1340a0ee3cdf4f3dc6b78b5b3122343feaf14]
stable/6.18: [afd64214211ef53ff6488a809409800641157f79]
stable/7.3: [6dcbf5427843f1c27185451bae0e4c7d5df0a7f7]

CVE-2026-146123: ext4: don't use the kiocb after a direct read was queued

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146123

Introduced by commit b1b4705 ("ext4: introduce direct I/O read using
iomap infrastructure") in v5.5-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a63f17c4cacafcc9ff8c88651b42cd62b936d729]
stable/6.1: [9147f2abb40e3ae2e402fec4c219e68d595363cc]
stable/6.12: [74f63d39b418ee61f3d6c2958e0a686e58084d8d]
stable/6.18: [b5600e8b18ea87e1da396d2f326fb7276141e8bf]
stable/6.6: [e7f5372c6b99df5b92e5cba3d5b292134c17acb9]
stable/7.3: [2e48dbb13cef15a9b204dc8d51bc77e86e25a10f]

CVE-2026-146124: signal: fix lockup in complete_signal() racing with mt exec

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146124

Introduced by commit d639cf4 ("change next_thread() to use
__next_thread() ?: group_leader") in v6.7-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcf94025ade670a86ed9876d61fb0864a1aaa9fc]
stable/6.12: [482702467026002ef09606c213dd407d8bfabd45]
stable/6.18: [7c11d004d4b33786403aeaae03b1ad51f0095a8c]
stable/7.3: [ed5b9a1a15290889dc2bf335354300c25a3e4c97]

CVE-2026-146125: btrfs: fix return value to report partial success for
direct IO writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146125

Introduced by commit 51bd956 ("btrfs: fix deadlock due to page faults
during direct IO reads and writes") in v5.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d7e82cd9c99ecc0deedce8f90e2ecd558e3c3255]
stable/6.12: [130677b773903d6a1f8656a637b41300db9a2068]
stable/6.18: [600bb6c2b85529e76c74d61fd0fa714a837b7724]
stable/7.3: [cb5a994d865c26b926b46b1b4768acd01a167de6]

CVE-2026-146126: btrfs: zoned: don't release active zone reservations
for conventional zones

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146126

Introduced by commit a7e1ac7 ("btrfs: zoned: reserve zones for an
active metadata/system block group") in v6.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2620bd97e03446f9497afc98297608242abd3e01]
stable/6.12: [0716a41118b51351c37a31cc4fb280e3ebb6e706]
stable/6.18: [a9ad3297535964a567f8faec437dcdc4b6f3ef9d]
stable/6.6: [be4e22642be746af289d07554c2440e9ee0f841f]
stable/7.3: [67b51be075a3333edd8063b119a79709b4a29ac9]

CVE-2026-146127: btrfs: zoned: don't treat a negative zone reservation
as free zones

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146127

Introduced by commit a7e1ac7 ("btrfs: zoned: reserve zones for an
active metadata/system block group") in v6.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d459ee05a113f4d6abd2722ed0361a219bc6eaa5]
stable/6.12: [2129c44d49917c1654cf395daf88f613de0e474e]
stable/6.18: [3d911ac72168a9bd56c8586c0a2b07cc47d2ab82]
stable/6.6: [c5fdb2ca901e0f7a945bbc55c0c6716cadb9777c]
stable/7.3: [0d29e26d750e44c986739b5b16a744046b705401]

CVE-2026-146128: btrfs: zoned: finish the zones of a relocated block group

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146128

Introduced by commit 7ae9bd1 ("btrfs: zoned: finish relocating block
group") in v5.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c3d1c20617ed449290075db7ad09bde0059b80c]
stable/7.3: [4c47be5cff44d5b584aee23d8013d655dfd5bf39]

CVE-2026-146129: btrfs: fix double free of anon_dev in
btrfs_get_root_ref() on -EEXIST

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146129

Introduced by commit 2dfb1e4 ("btrfs: preallocate anon block device at
first phase of snapshot creation") in v5.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0dc26e19f41e292fb97b171e4e93ff112a1e3ab6]
stable/6.1: [91e9614d0ec7746183b464bb7677172b51749770]
stable/6.12: [b39b1f3511c71893e7cac85aaae8ab2e7d539b45]
stable/6.18: [36f97f885f1566a445fed59e2b09e292bfedc905]
stable/6.6: [e2e3301467fd725cff10caa2f30ec1da4e461a0f]
stable/7.3: [63427af34d0edf1a86be463bc826c719b84cd978]

CVE-2026-146130: btrfs: fix anon_dev leak when snapshot creation races
with a root read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146130

Introduced by commit 2dfb1e4 ("btrfs: preallocate anon block device at
first phase of snapshot creation") in v5.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3d636a60fcafca5fa70a5d419111708429c53d48]
stable/6.1: [eb867ba9f6d2f218a195e324dac0496ae7a568f3]
stable/6.12: [703d3f9ef626778e904121819e36907453ccb57e]
stable/6.18: [6b2d722f1c2a33060e6c6f078f349ab87e61d2d0]
stable/6.6: [2bf5bd295ed4b6df3deaa4131147f2e9fdf1c7a7]
stable/7.3: [01ddfb2f340eaf3308806be363a16968e5fe1ee9]

CVE-2026-146131: mac802154: look up children by extended address

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146131

Introduced by commit 601f160 ("mac802154: Handle association requests
from peers") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b6148aaa5eb5b9f5471cc215f37eafb1299afe1c]
stable/6.12: [1101f19ad2bf5e803cd53d9e6b560486b90106b3]
stable/6.18: [745756cc1e81a062928171ad142257f4c9fada43]
stable/7.3: [bd10dd5253b560b783140b354df8870fe0a0e953]

CVE-2026-146132: mac802154: free a replaced child

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146132

Introduced by commit 601f160 ("mac802154: Handle association requests
from peers") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4022afee311607fcc7b18baa30c5fc4b03802bf1]
stable/6.12: [2619f3cdd9ddf4aa11cff9c320273ab18b522087]
stable/6.18: [fc3362122b500aea9b0f81e6647c6f6bd93f3e86]
stable/7.3: [b222990c4be380a83fffc7f0c12b9429f18ee8ba]

CVE-2026-146133: mac802154: Cancel scan work synchronously during
hardware teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146133

Introduced by commit 57588c7 ("mac802154: Handle passive scanning") in v6.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f89a03c1e1db40791665512cf0262fcae6f52560]
stable/6.12: [d2e85fe0f9f9c96ada1b6215e2955d86ff51648a]
stable/6.18: [1a05455995d49b038b67f90e6c07d81c090a547a]
stable/6.6: [2bbaec3f93701aca68ebc6ce46258ecdfc0d5eaa]
stable/7.3: [b3250792038cadc8a68a7d81b3ce3b3068b7237a]

CVE-2026-146134: fs: validate atomic writes after O_APPEND and limits

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146134

Introduced by commit f096207 ("xfs: Validate atomic writes") in v6.13-rc1.
Introduced by commit 43c696f ("ext4: Check for atomic writes support
in write iter") in v6.13-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bca5d7312f3772083a84f1fd172d11b7fc893701]
stable/7.3: [ccfdc959db58a28fabc3643d848a7f1e793f9f1c]

CVE-2026-146135: Bluetooth: hci_conn: Terminate a BIG before its
periodic advertising

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146135

Introduced by commit eca0ae4 ("Bluetooth: Add initial implementation
of BIS connections") in v6.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8b55108e8ebf0c8b670035066afc42f70e9543e0]
stable/6.12: [e0b83d062c1ca0573cef8bf16bbcf35c97c1718d]
stable/6.18: [0aabddaa9cc67e081198f9c1de71d4031dad1c44]
stable/7.3: [547dc0fc0bc078451dd4e0649109b2f33e07af32]

CVE-2026-146136: Bluetooth: hci_conn: Fix BIG cleanup while BISes are
still bound

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146136

Introduced by commit d36349e ("Bluetooth: hci_conn: Fix running
bis_cleanup for hci_conn->type PA_LINK") in v6.17-rc3.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [a803233ce7a020f8156bf7ebf44ca3b7babf34ad]
stable/6.18: [7d0c3d6202f188dba7f190af14134432236d1853]
stable/7.3: [2d475532f85754082837ef69a73217a57645e2e8]

CVE-2026-146137: Bluetooth: hci_event: Terminate a PA sync nobody accepts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146137

Introduced by commit eca0ae4 ("Bluetooth: Add initial implementation
of BIS connections") in v6.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4d4a9dd600dfdb958465771cdcc6e470f7363c37]
stable/6.12: [bfab5453f8d7482611de85883b755621782ed39f]
stable/6.18: [00065866be2038c4ea095a60cec7e470ede154c3]
stable/6.6: [347f0b28b3a62cc60f75ef998a3b5e9dec81be42]
stable/7.3: [52dc8b08b079845cc1266759b3847168e092b400]

CVE-2026-146138: xfs: initialize error in xfs_getfsmap_rtdev_rtbitmap()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146138

Introduced by commit e3088ae ("xfs: move RT bitmap and summary
information to the rtgroup") in v6.13-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c43e28d4f2d2000777478a5b87946bba65c3dfdd]
stable/6.18: [a83040da5712300f78d2cd01d35c8f4a1cf9d573]
stable/7.3: [b1c789d54ee6dbc4705d226a47cb13d2501d51ec]

CVE-2026-146139: Bluetooth: RFCOMM: Close the socket before transferring its DLC

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146139

Introduced by commit 08d1914 ("Bluetooth: RFCOMM: FIX possible
deadlock in rfcomm_sk_state_change") in v6.12-rc3.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [56bc551ef79c96a4cf6d71ea75c86109e57d7524]
stable/6.1: [bc514151c362a02bcb68e36ffcbd1a30bcf66e2a]
stable/6.12: [1352d84039eaa456b95bba9b6d5d0ee15f4651cc]
stable/6.18: [1fdcfdf0b31263c77c1cb5d1840187753cd55a58]
stable/6.6: [c4b410d1ed9419b5144ec5b2ab2a7f58c7b6a58d]
stable/7.3: [1122137e1649b552b5e4c63c2809e49513cae3bd]

CVE-2026-146140: Bluetooth: RFCOMM: Hold the listener across child unlink

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146140

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22d1972f683493227c5c07da3c90daa232e644f8]
stable/6.1: [ddae71ab2973b2d8c80b87054f6d34b8cb53b0c9]
stable/6.12: [07f4edd56bd87a17ce9e5d3fdbd3b04fd822d4d1]
stable/6.18: [ba4890108b3922c180c456a78b83b2c36f763f93]
stable/6.6: [33f9190a018a66e7a5ae15c3faea46955ff91097]
stable/7.3: [45db63f49ac4300a57b236b091a532783ec8cb0a]

CVE-2026-146141: Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146141

Introduced by commit 5b89924 ("Bluetooth: Release RFCOMM port when the
last user closes the TTY") in v3.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cc0b0a62cbdec439eb67fd94dd6e7e2c061c62eb]
stable/6.1: [453907455fcf84c6c4791f9857537b441ac20cac]
stable/6.12: [6d1af69bdf8569d1dc1a41af6b049d4f9b42bf1f]
stable/6.18: [036bdb64780ec667f510bbac74e2c8c456e87f06]
stable/6.6: [891093dc10598ab5280b8b7e530b6bce1ac6d7dd]
stable/7.3: [4595eec52c24a193259c97224075ca0d8735c54a]

CVE-2026-146142: Bluetooth: hci_sync: invoke destroy callbacks outside lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146142

Introduced by commit 1c66bee ("Bluetooth: Fix race condition in
hci_cmd_sync_clear") in v6.3-rc4.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [f99caa0d2467c1b7f467a8acb8fc8dd006e48a8f]
stable/6.1: [838f20820dc30d74d41fdc47af9f0b1396ebd442]
stable/6.12: [0fde707326eac662fa707421a1926dca36fc6b4c]
stable/6.18: [781bfb5719fde432a920bc0938b270ca013fa2fe]
stable/6.6: [22000b7ad6b81d2af6c5b3e86723e8513074ea47]
stable/7.3: [54518c1aa9d341ef63d4f0ddeb888504024fdb7d]

CVE-2026-146143: Bluetooth: hci_event: Terminate PA sync transferred
while not pending

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146143

Introduced by commit 33b2835 ("Bluetooth: HCI: Add initial support for
PAST") in v6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [5e831a19ea7474eb79c8a569dd119714be134f69]
stable/6.18: [83594df2d5511b058b6f6042ffa9cb0416b145d1]
stable/7.3: [9bdb3f43d0d6f0c08899185316526e2c7f629d9c]

CVE-2026-146144: drm/mediatek: Validate gamma_lut size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146144

Introduced by commit 2f3f4dd ("drm/mediatek: Add gamma correction.")
in v4.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [55852b30d5f76746cca7a183d237f2219d91e1a3]
stable/7.3: [49ef30232263a8da5cfaed25598cac94caa9ea4b]

CVE-2026-146145: drm/mediatek: mtk_crtc: Pick the connector route on
every CRTC enable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146145

Introduced by commit 01389b3 ("drm/mediatek: Add connector dynamic
selection capability") in v6.7-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f0901b538b0e04c59ed9b762192636e1f80c957]
stable/6.12: [ca954c2d32846a0b70dd6ffc9c6ea9c015b8070f]
stable/6.18: [7ee05b7c132d92e2c90c38546419250204ca9599]
stable/7.3: [5e24034c9f73cf782bca4758205f3cdffc8eb75a]

CVE-2026-146146: nvme-pci: handle the missed doorbell write due to
passthrough req

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146146

Introduced by commit 1cc4cda ("nvme-pci: fix missed admin queue sq
doorbell write") in v7.1-rc2.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [4af3ea9d8049d883a912a5fab5eeb483982ad9a9]
stable/6.1: [2be387e7a73dfb497e1538c5973051a332217c18]
stable/6.12: [86835ad76d3610dd1f09b51ea450f15547c9ab2d]
stable/6.18: [a3812e87db6da353f8d020a56651492fb1e7bf2d]
stable/6.6: [7d1f8368fd8fdb171163e6eb303dbd2daf1023a7]
stable/7.3: [32cde43001ae2316b9eec81cc4b7d484cc7c419d]

CVE-2026-146147: xfrm: iptfs: force a dst reference before queueing an skb

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146147

Introduced by commit 0e4fbf0 ("xfrm: iptfs: add user packet (tunnel
ingress) handling") in v6.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b88c75488ecc768acadb14e980bbfa087b1dbf38]
stable/6.18: [0d5783965da3e5812bf15106218cd65e0e093dc1]
stable/7.3: [aa72614c7711349584f0ca7a2c4ae127b77727c4]

CVE-2026-146148: virtio_balloon: drain update works on probe error paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146148

Introduced by commit fad7b7b ("virtio_balloon: Use a workqueue instead
of "vballoon" kthread") in v4.6-rc1.
Introduced by commit 74cf5b1 ("virtio-balloon: remove BUG() in
init_vqs") in v4.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f92b9970303096810744aa4b59f14a98339a09fd]
stable/6.1: [df391f4b5c555926ad334f19bff2b25fa70e5bdb]
stable/6.12: [e9cffce89e25b0d1524389fc3600de77f181a992]
stable/6.18: [117961cee6221750540ed21fa179e307aead9bcc]
stable/6.6: [e16ce241baa613b341e028d29717a2b64baaf7d3]
stable/7.3: [78d82263b9ff30af3964155825dba58c379c17b2]

CVE-2026-146149: virtio_console: defer HVC polling out of the virtqueue callback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146149

Introduced by commit 203baab ("virtio: console: Introduce function to
hand off data from host to readers") in v2.6.34-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bf04ebd04ece76f4d1f52ea45b518e0da9fde1aa]
stable/6.1: [5d809e8f34eeb35ccbc93755f6bb55c387ba586f]
stable/6.12: [d2e5ec5d7fa5e35393afdca23f863e9394b37b26]
stable/6.18: [3f9186f4fc4db848b536075d63ed108c02a8f84c]
stable/6.6: [84c9663ec31bb97773b0b160c64f88a71040f50d]
stable/7.3: [9be86f54f137def491e23a993353abb1251091b2]

CVE-2026-146150: xfrm: replay: Fix late packet handling with ESN crypto offload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146150

Introduced by commit 50bd870 ("xfrm: Add ESN support for IPSec HW
offload") in v4.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [923cfbb140b613ce102b1a62c63a42403a749c35]
stable/6.1: [83782bf9675163348a4569db4e5776e7ecc2ff52]
stable/6.12: [90e457874c038ea320ee9b863cda0cef1070992b]
stable/6.18: [a14602fff7e5e30c309b6a0a26618d98ef4fbb9b]
stable/6.6: [448ed340f1de8a32c04273d939c45b3009905e26]
stable/7.3: [cbeebeec696d71b4acbd51db558ae405160d0a05]

CVE-2026-146151: xfrm: hold migrated states through rollback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146151

Introduced by commit 80c9aba ("[XFRM]: Extension for dynamic update of
endpoint address(es)") in v2.6.21-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0e68014f4ac1653b2980ab76744f4dfdffdbac5]
stable/7.3: [90a8e37142387286e4b311f02b4c534f0cb8daee]

CVE-2026-146152: xfrm: keep old state references until migration
deletion completes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146152

Introduced by commit 80c9aba ("[XFRM]: Extension for dynamic update of
endpoint address(es)") in v2.6.21-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c031a30a93c09e5f7db9499de7622d3b8b34d57]
stable/6.1: [d766ce9b686fdeb82649a82a1ab9e451fc98cd8f]
stable/6.12: [b875230665ddec74f07aa95f69146f465040be9d]
stable/6.18: [aab98ebc6aa0c51b196fde0e6920c5fde24180a8]
stable/6.6: [c5ce8fb2c6f3f76b9c816f895723f2673ea529d1]
stable/7.3: [3420d47175174c9be832032b75031ef7ac865dbb]

CVE-2026-146153: xfrm: serialize SA activation with state deletion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146153

Introduced by commit cc01572 ("xfrm: Add SA to hardware at the end of
xfrm_state_construct()") in v4.15.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d393ddcdd7e9ee247718bce0e8530759a3b89c54]
stable/6.1: [2b543620348d949b63fcd9c763231db55254db6d]
stable/6.12: [e8720fff644126678d1c0602766a8b6b3b8e7025]
stable/6.18: [0d055dbdf738b851ca8dd498bed89f044f76b23f]
stable/6.6: [dbd7dcc96b388158ad709489e90fe39df08f364e]
stable/7.3: [b9c86f317421b251da850ead74c872b2426e571e]

CVE-2026-146154: xfrm: keep the mode module pinned until destroy_state returns

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146154

Introduced by commit 4b3faf6 ("xfrm: iptfs: add new iptfs xfrm mode
impl") in v6.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f3afcc47c3c702ba7a556b3ee8567f2b95ef5fd]
stable/6.18: [b9b66087fa9c2657b4a1cac4e4ad8214d0dcdd4d]
stable/7.3: [def78d22d203d902d0de726588b2256994a3bb33]

CVE-2026-146155: ntfs: validate and reserve bad clusters at mount

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146155

Introduced commit is not determined.Fixed in v7.4-rc1.


Fixed status
mainline: [8506a8031ebfa0e60aaffe7cf4170826399b1f24]
stable/7.3: [5111cf12a0508acae751a99f791efe154be0f947]

CVE-2026-146156: ntfs: convert a named $DATA stream safely when making
room in a record

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146156

Introduced by commit 495e90f ("ntfs: update attrib operations") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ea04295b4f1f4c40b955e85f432ddde72f659ee3]
stable/7.3: [9176ba3c6da410fa0ac0612b0eabc9f5bd3ec4e0]

CVE-2026-146157: lsm: put the copy up creds when an LSM hook fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146157

Introduced by commit d8ad8b4 ("security, overlayfs: provide copy up
security hook for unioned files") in v4.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1868b4bac64325bf0059bd141d0185c0de5469c7]
stable/6.12: [590da51a8df35292321835c564616095b86356bc]
stable/6.18: [23587f14f9a267450dc1fe6e2d36b0c790a679c7]
stable/7.3: [25b9db2f61fdd51decf4cf897c25dcfd6aa355da]

CVE-2026-146158: block: bounce user PI when writes may remap reference tags

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146158

Introduced by commit 3d8b5a2 ("block: add support to pass user meta
buffer") in v6.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [348d25516523c3edfec477d56abde2b2491dbf9d]
stable/6.18: [2ac7f3047eb4a7bb01cfb4786cb932fc7e6de53d]
stable/7.3: [d90ac137c22c4fb83fb9c3bf59badf7343ed8b88]

CVE-2026-146159: ata: libata-core: Disable LPM on ADATA SU650 with
firmware XD0R3C0F

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146159

Introduced commit is not determined.Fixed in v7.4-rc5.


Fixed status
mainline: [eca06bf5923526338291ef62501b359596d2ac9d]
stable/6.12: [d5b84a594faaaa61b7f0797a78a5f574261ba909]
stable/6.18: [a704205735886dcee4a71e61337c03417114daae]
stable/7.3: [7429b7fb31bb95aa2b7dc9a398b213ba14c62b8c]

CVE-2026-146160: vsock/vmci: reject datagram binds in local network namespaces

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146160

Introduced by commit eafb64f ("vsock: add netns to vsock core") in v7.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00f445721c7f0e48aaff9813cfe1c065c6eb3b71]
stable/7.3: [c4100fabd24ecf280b6a1dd2b111b5b1346406b5]

CVE-2026-146161: selinux: initialize sport/dport in __ad_net_init()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146161

Introduced by commit dd51fcd ("selinux: introduce and use
lsm_ad_net_init*() helpers") in v6.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [930025b8606765079d168e3b2451151f03ed8e3e]
stable/6.12: [3df9a149905ab373eb5f323bf8ba4c746d433ce8]
stable/6.18: [ce5e63f30db458aa4b7dc72ccde7800bcc4cbf2c]
stable/6.6: [1821c7a5b9f8057f8479711dd3428b84b2f5da3e]
stable/7.3: [42f5a5840c886fc27e580410f54a615b99fa9ce8]

CVE-2026-146162: mptcp: pm: don't let listeners pin their netns

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146162

Introduced by commit 1729cf1 ("mptcp: create the listening socket for
new port") in v5.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [724ee40d2dda521f5d558e8905d2a5d503042602]
stable/6.12: [ca655ae3a41af924ff4772bea5c2575974f25454]
stable/6.18: [497375c3673b1627a5f1a9947ea416fde91bb31c]
stable/6.6: [b8cad38231e390aea416b69ca1522a926e6b877d]
stable/7.3: [ece447c7055fb8865338001a013c713e43ae8bba]

CVE-2026-146163: mptcp: fix use-after-free of the subflow context on
the delegated list

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146163

Introduced by commit b19bc29 ("mptcp: implement delegated actions") in
v5.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [308bf0d44e1d9e3d28c668f30f81f985c30612ee]
stable/6.18: [0222af1993b8057817e4772f20b4e69415fa53cc]
stable/7.3: [e895befd7724f42f593e35bab096affe20f17280]

CVE-2026-146164: l2tp: reject short IPv6 address attributes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146164

Introduced by commit f9bac8d ("l2tp: netlink api for l2tpv3 ipv6
unmanaged tunnels") in v3.5-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3bf0ed5695638db7e57b0d42768754bf29c3bb4c]
stable/6.1: [d3c7defde2802c32f5992fec259862452717f7b2]
stable/6.12: [5ac3b9772db1a52e0a2a9ec883f73382553ebe67]
stable/6.18: [0ca81f97a981ab7a4bc7ec1e4a54765306bd53a1]
stable/6.6: [698edabbe8bcced393eec3654661e8afb6dffb0e]
stable/7.3: [8a948940b22b2404c52155287e311fc4c3c0c008]

CVE-2026-146165: kcm: reject TLS on attached TCP sockets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146165

Introduced by commit c46234e ("tls: RX path for ktls") in v4.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [746dbdc5fa60f29bab06c08f2126f3ae7ee92506]
stable/6.1: [a16fee29b86ab862230a8dcecaa70eb1147c20ae]
stable/6.12: [0be9e276544ae1e708a5d48a63eebe44b756b8a5]
stable/6.18: [d412b8c5177e29d045af9a6b029a5e6719a87933]
stable/6.6: [897166fed3511d9a31b53afd4d23672695db17a4]
stable/7.3: [514c58485703117b31d31e6d98cbcb33100ec848]

CVE-2026-146166: inet: release newly acquired port on
inet_csk_listen_start() hash error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146166

Introduced by commit 28044fc ("net: Add a bhash2 table hashed by port
and address") in v6.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c13d5d5afb4ba2e8634fe5aa0a9f2bca235cb4b]
stable/6.1: [7c5040f9fcbbf4f9d0251916c4ab1e1df39118ff]
stable/6.12: [96f11c12b56b265b7970a6ae587664fd05f09d6b]
stable/6.18: [bd275297924759b0fd7c8fd35556bd9cc17590bc]
stable/6.6: [65ed81e898d76927df59a0bde95fcab97c4a9a7a]
stable/7.3: [30469acf914364e1a0feb479ea7dd65c343fa325]

CVE-2026-146167: inet: reject unhashed sockets during timewait purge

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146167

Introduced by commit 740ea3c ("tcp: Clean up kernel listener's reqsk
in inet_twsk_purge()") in v6.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt

Fixed status
mainline: [780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea]
stable/6.18: [e8f0ff0032ee14adef7e6dcd675886c813847585]
stable/7.3: [e78a9ef5f6ede2445696cbc91ac97f0b21ec4741]

CVE-2026-146168: fs: reintroduce SB_I_MULTIROOT

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146168

Introduced by commit f2aedb7 ("NFS: Add fs_context support.") in v5.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a9f0be2c5cb901d6a3df1aa59f8fa21bd327c1c5]
stable/6.18: [e6d7feb20e5451f7f725e1408851888ef4cffca0]
stable/7.3: [0ad9998ff71082ccd6ffdcb740ddac5849d0bf01]

CVE-2026-146169: xattr: require inode owner or CAP_FOWNER to write
user.* xattrs on sockets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146169

Introduced by commit dc0876b ("xattr: support extended attributes on
sockets") in v7.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [edc664da652c4c180af0c74b810ced2c78b741d1]
stable/7.3: [1a91b11bb3703cc9f38776ddfbdea50cdca92068]

CVE-2026-146170: user: don't let a chrooted task join a user namespace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146170

Introduced by commit 3151527 ("userns:  Don't allow creation if the
user is chrooted") in v3.9-rc5.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f5b01184af4dc16db2beb0baef57daaba74ec19]
stable/6.1: [a56f6d2c6ece1d26bfaae0b88fdde394ecae30cc]
stable/6.12: [01f6c1220f950547d571938be57c3fde28e776e6]
stable/6.18: [0f38f71e526e97920970525d04aa7588f0b84a02]
stable/6.6: [016aa59fbbeb6382bc8b1c1d6afa69198365be9e]
stable/7.3: [7b3f8133e91b360d4dcec0606df2d2a96dcd2609]

CVE-2026-146171: mount: don't let an empty mount namespace undo a chroot

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146171

Introduced by commit 9d4e752 ("namespace: allow creating empty mount
namespaces") in v7.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c58455f2c6583be779a92d4e041c598783c53dcd]
stable/7.3: [56a66b82aab35d5fa132054019b2186df8eb760d]

CVE-2026-146172: iomap: fix offset truncation in
iomap_fill_dirty_folios() on 32-bit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146172

Introduced by commit 395ed1e ("iomap: optional zero range dirty folio
processing") in v6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8b1737750979339165398897c3a805864ead5fda]
stable/7.3: [7006c08efe6b52767d044393e5e2f4bebb39e776]

CVE-2026-146173: fhandle: only warn about disconnected directories

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146173

Introduced by commit 620c266 ("fhandle: relax open_by_handle_at()
permission checks") in v6.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d7a30aa59b5815446466dfaa61145dfc68e12e8]
stable/6.18: [e06dbc7612f3f9476c95ec69b32f5619bbace345]
stable/7.3: [ce657dff923a70a704c10d3473da85c902a7b71a]

CVE-2026-146174: usbip: clear actual_length after a failed receive

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146174

Introduced by commit aabb5b8 ("usbip: Fix error path of
vhci_recv_ret_submit()") in v5.5-rc3.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [f55a3f02ab4162121d275125a96d74e6e96d721c]
stable/6.1: [60a2a599c0ee1d02ef65ea3884886c1a53becb5d]
stable/6.12: [5e4b1b9f17976d288d25eb72967410e782ad5488]
stable/6.18: [20ea7d492562935ac4b118f676d0842a22b08780]
stable/6.6: [d272bc539cef08555819a85b729b80e2eebd6c0c]
stable/7.3: [cc8aca5d99e38c150781ac2dfddc5e3a6b93d07b]

CVE-2026-146175: usbip: vudc: free the unlink item if the send fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146175

Introduced by commit d62ba98 ("usbip: vudc: Add vudc_tx") in v4.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [12b2057f6e6f5d7887cb9c3b3d2466514fee0f61]
stable/6.1: [412ce9b4cc271eed270e940e6d38ec90e8667f1f]
stable/6.12: [33c5bdffe22f8e94c7935fc0a43f7907968197cf]
stable/6.18: [4e3c118f36192df18ad52be0231cf9a3f9103c5f]
stable/6.6: [07427cc81fa917a129514e3dd0638eaf6bc63e52]
stable/7.3: [6865045126cb73425719675857b8f40aceb24083]

CVE-2026-146176: USB: cdc-acm: refuse writes after disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146176

Introduced by commit 7fb57a0 ("USB: cdc-acm: Fix potential deadlock
(lockdep warning)") in v3.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b92566b2648c5661a571f693336dba7a32d5dc3b]
stable/6.1: [5cc3ff361f44fdda3d66d95e3c149dc4f2ffee2d]
stable/6.12: [2b23d89862b44766cec0f55c976e64e21837a6da]
stable/6.18: [5be0feb98a5d730a78143b3709b21ea5e517162c]
stable/6.6: [f7645eb5c6e47b0425ef43112ee497462b282f39]
stable/7.3: [e054edce8b3b8b150cf3e91defb48ec673da624c]

CVE-2026-146177: net: skbuff: limit folio refcount when splicing pages into skbs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146177

Introduced by commit 800d8c6 ("shmem: add huge pages support") in v4.8-rc1.
Introduced by commit 99cb0db ("mm,thp: add read-only THP support for
(non-shmem) FS") in v5.4-rc1.
Introduced by commit 793917d ("mm/readahead: Add large folio
readahead") in v5.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7cdb6670b716c39b1fdb7e033d2f0f2b5d602ba2]
stable/6.12: [16871ca09d1483d0fb00a813654571d64d5e6dd1]
stable/6.18: [f81dadffa8e4ca271f59ff1b9305082fea8366a6]
stable/6.6: [7c74d60763eaf17263843365189efb64518ba876]
stable/7.3: [90d7c7c0412242efc37dd3a8ff51d3785a8ef03e]

CVE-2026-146178: net: skbuff: limit folio refcount when splicing from sockets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146178

Introduced by commit 800d8c6 ("shmem: add huge pages support") in v4.8-rc1.
Introduced by commit 99cb0db ("mm,thp: add read-only THP support for
(non-shmem) FS") in v5.4-rc1.
Introduced by commit 793917d ("mm/readahead: Add large folio
readahead") in v5.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee511454c59ba3d8a5a8e4118dcc659204db81ba]
stable/6.18: [d4bfa1bf4bd75e347cbe3555c89411830fd7723a]
stable/7.3: [d501ffddef3bd6457d7fc8dcb9979a901513ebf9]

CVE-2026-146179: mm/migrate_device: look up fault folio after a split

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146179

Introduced by commit 022a12d ("mm/migrate_device: handle partially
mapped folios during collection") in v6.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9804b9e0e796da9ca99d1a7d62ec40e97b132a50]
stable/7.3: [58d4641a873d9de25062007760849e7e280a7864]

CVE-2026-146180: mm/migrate_device: fix use-after-free of the anon rmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146180

Introduced by commit e778406 ("mm/migrate_device.c: add
migrate_device_range()") in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [11990871862e699dd41f16a77cd5bcefe33883db]
stable/6.18: [cfef6eb14bd4017a7b924c5d40815bb615e8d6c0]
stable/7.3: [693bfdb961c82074e16cbe36434078f39f6fbf80]

CVE-2026-146181: mm/migrate_device: fix ksmd oops on a migrated KSM page

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146181

Introduced by commit a5430dd ("mm/migrate: support un-addressable
ZONE_DEVICE page in migration") in v4.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f41c57aae7fb679e77e8a36f22acc34bc097fe8]
stable/6.18: [23235b87a977b3ee65c79b6b11a5e7b8712b17fa]
stable/7.3: [6118e79f1dd50816fa89ffc2094c4ac21faa6c0b]

CVE-2026-146182: mm/migrate_device: don't let go of the fault page

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146182

Introduced by commit 022a12d ("mm/migrate_device: handle partially
mapped folios during collection") in v6.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [20365e376b05d942bd9196e5a4b0486470b04b55]
stable/7.3: [ee24ad94b00c3c01c5eb37f8eb5e41099fe80f0d]

CVE-2026-146183: mm/migrate_device: don't collect a range twice

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146183

Introduced by commit 022a12d ("mm/migrate_device: handle partially
mapped folios during collection") in v6.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4fc9c04065870100c0a068b7868a282fc1a3bb66]
stable/7.3: [3f444dbfb2ec0de125da5987b52afb02cb41b987]

CVE-2026-146184: mm/migrate_device: allocate THP deferred split heads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146184

Introduced by commit fafaece ("mm: switch deferred split shrinker to
list_lru") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e983389736f21f3818dc060a986582f13454442e]
stable/7.3: [211b1e222ae23f27af2f02d5a18adb94e439944f]

CVE-2026-146185: mm: vmscan: allow writeout of swapcache folios
without anon mappings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146185

Introduced by commit 8479851 ("mm: Remove swap_writepage() and
shmem_writepage()") in v6.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4436e171b0a46e06c16b8eb7dcc9e7ff5436dcee]
stable/6.18: [730670bd6757c62e63cb6bc2733dc4c7864bd222]
stable/7.3: [af993cb6b246578503687e05f7376802d7f8f3c1]

CVE-2026-146186: mm: mglru: splice all generations when reparenting a memcg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146186

Introduced by commit f304652 ("mm: vmscan: prepare for reparenting
MGLRU folios") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9436a736a148e3499cc1932b866d840803fbf764]
stable/7.3: [05eaf7e921956c1ca320373a9ffae1967e7d2809]

CVE-2026-146187: mm: list_lru: fix NULL deref when a folio moves to
the root memcg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146187

Introduced by commit ae64f07 ("mm: list_lru: introduce
folio_memcg_list_lru_alloc()") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f6ed0f2a03045e4a059a9e6c14befa40c88e68fb]
stable/7.3: [79847d205582b70a384a9883b511cd9a660a61f2]

CVE-2026-146188: mm: flush stale TLB entries before installing a CoW'ed folio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146188

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a643a82e27eeb681cff6f8c1270eb565579d6157]
stable/6.12: [a5f78ea74a077aeac399847dbcfff97fcc0ac617]
stable/6.18: [480e7f0f8c9a63b75e12d9685872d3ccfa89879c]
stable/7.3: [96579abb286f9d6c9553a18153e316ed55b9f417]

CVE-2026-146189: mm/vmscan: flush deferred writable TLB entries before
unlocking the folio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146189

Introduced by commit d950c94 ("mm: defer flush of writable TLB
entries") in v4.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca13678be3c2a07a903210d92c1ad8f4a9bf1c66]
stable/6.18: [d035bdbdc3ebbc3102f9335fcbad1201f63c9684]
stable/7.3: [5cac0245ebe643f773302a96d9a68307b2a85741]

CVE-2026-146190: mm/mmu_gather: delay rmap removal on UP as well

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146190

Introduced by commit 5df397d ("mm: delay page_remove_rmap() until
after the TLB has been flushed") in v6.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7260adf3a1225a9476f65b50162f0a37fd0831ae]
stable/6.12: [9deb297b2e06c466855d779873a0c557a4f1a8b2]
stable/6.18: [ce13e9d6575926509c53a9aa7420f0a8fb70f22a]
stable/6.6: [4a73c02990ae8417b0fb70c810287ddb3711b5e8]
stable/7.3: [8a5fc533ae38f6517b138f834999f35318b29bce]

CVE-2026-146191: mm/migrate: allocate destination folios before locking a batch

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146191

Introduced by commit 5dfab10 ("migrate_pages: batch _unmap and _move")
in v6.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [51fdc28d34659c9a956ecdcc3554213d0ca34f99]
stable/6.18: [f95beede7687ba9f985df22305dbdef021d3ed2f]
stable/7.3: [c714212ba560c6339c4286cce36b00e241352aa3]

CVE-2026-146192: mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146192

Introduced by commit c89357e ("mm: support GUP-triggered unsharing of
anonymous pages") in v5.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e81dfb6df941a84ec004b1eff0a5492ca919d537]
stable/6.18: [4b0950b08a3e8068d69ad829a7b842372064d34e]
stable/7.3: [ae176b5b0f4df487fa5e1cd282cb7a1d993bde80]

CVE-2026-146193: mm/madvise: fix MADV_FREE handling for PMD-mapped THPs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146193

Introduced by commit bd4c82c ("mm, THP, swap: delay splitting THP
after swapped out") in v4.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18d1998802d770b29ec112175e0608f6c4bb0bdb]
stable/6.18: [349bd12961f4957d1fd223e07dd31eadcb4efc1a]
stable/7.3: [448109817a999633e7c68fdf393e08037760be16]

CVE-2026-146194: mm/khugepaged: mark ptes dirty and soft-dirty on mTHP collapse

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146194

Introduced by commit e22f2fe ("mm/khugepaged: generalize
collapse_huge_page for mTHP collapse") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7b317adeb7f39c294607fff54e9b8813534ee669]
stable/7.3: [096471afcafe67aa26c131642c415fd5c5c52e8f]

CVE-2026-146195: mm/hugetlb: fix mremap() racing with page migration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146195

Introduced by commit 550a7d6 ("mm, hugepages: add mremap() support for
hugepage backed vma") in v5.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [39e0ae8bf7291d0ab46b2323acb927dd132ce6ca]
stable/6.12: [f55efada8e10705dc728eb53e26f6f5892542b90]
stable/6.18: [85116c717048209559c178dfd3e449bf263cb6a1]
stable/6.6: [81f976ffb7b603f70fe423c5491029b2911b63a5]
stable/7.3: [1937e35b685addf6c1fdfb42a0cff65918cbc7f8]

CVE-2026-146196: memcg: flush nr_charged_bytes when the obj stock trylock fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146196

Introduced by commit 200577f ("memcg: objcg stock trylock without irq
disabling") in v6.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [391f7207cb876b1f68368f2f7aed5abfb242a5ea]
stable/6.18: [6de5fb281c724fb26353bd7d3ba86a7924ea4c6b]
stable/7.3: [108cd0aa068d3c727a580251bed9fd3107a3651f]

CVE-2026-146197: hugetlbfs: fix unmapping folios from private VMAs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146197

Introduced by commit bf49169 ("hugetlbfs: extend hugetlb_vma_lock to
private VMAs") in v6.6.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [da48afefa78d358da74e7cef435e18c28451277a]
stable/6.12: [2917f342e99fc9333f36d2693c3d79b57a81d36d]
stable/6.18: [09096672ce119e0b6ca9d4a760eb101740f61e97]
stable/6.6: [3f39d4730b7e0d396e1867d9c2247391afdfc032]
stable/7.3: [bd1193e2c9ace5976105277f3b7ddb0bf40e7f0f]

CVE-2026-146198: hugetlbfs: fix integer overflow in fallocate()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146198

Introduced by commit 70c3547 ("hugetlbfs: add hugetlbfs_fallocate()")
in v4.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49b51228a108b243dbe2ac41ae583ad3c7c5b848]
stable/6.1: [951e05f218fac3d758d8ef6b10bb78e92d0a3f37]
stable/6.12: [ff0247545f2b64063f168414ddfe95ee726c1796]
stable/6.18: [381d9e0f56772334c49623dc62eba10c59625dc7]
stable/6.6: [5cdd89c90961b0c6f06edc83305aec93e2aba12b]
stable/7.3: [89b78aaf88a539043326c28a06679294251c04e8]

CVE-2026-146199: fork: clear p->mm when copy_process() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146199

Introduced by commit 375637b ("perf/core: Introduce address range
filtering") in v4.7-rc1.
Introduced by commit 7c7e3d3 ("bpf: Introduce helper bpf_find_vma") in
v5.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dab101c9414da2c0efed8b8db07ba79d88fe2fbe]
stable/6.1: [8a16add1c50a3748acb01fd345d10918a46e5b7e]
stable/6.12: [5d703551925b722ef331ad27addbc1631e1ab05c]
stable/6.18: [b5cc4fddc57d5d6a8a8bf54383065b5313283ed3]
stable/6.6: [497a324d244a0c5963846a824fbdd64d99e51950]
stable/7.3: [efbf28c9c6979a8f150a2e80f381f6188b9526d5]

CVE-2026-146200: net/sched: act_csum: reject over-long packets before
adding the offset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146200

Introduced by commit eb4d406 ("net/sched: add ACT_CSUM action to
update packets checksums") in v2.6.37-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f544de87c3ee77f84e857c269ed6ee99226fe66e]
stable/6.1: [afa65f810521f7dccfdb669b224ba91ccbd4554e]
stable/6.12: [74c5700aebd97e3a0426cb9b1021271cdf97fea7]
stable/6.18: [ac253a53c50605e561b4f9ad4deebeeae8c56715]
stable/6.6: [8a15e23be3343170a3c5a09e4d08f0ff2ba205d7]
stable/7.3: [177ae64ac4e4de5814da24693dbe0e89d1a0546b]

CVE-2026-146201: net/sched: sch_teql: unshare the header before
writing and fix retry strip

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146201

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e3ff7927b61387cca90e4da7c5f63e3feddd8b8]
stable/6.1: [04f707f5df2e2f14aa08b3b00f7b9c166df70410]
stable/6.12: [e47aff54c5419958dea4e844412aa9b443ac4e64]
stable/6.18: [0c8593652908f39078e00bf06a9bc12545e064e4]
stable/6.6: [ec52cbbb71382f7a343c2c49fcb60fd37619ce9a]
stable/7.3: [658c9042642d941c37be9887fd50a655e80f1edf]

CVE-2026-146202: net: zero the tail of ha->addr when allocating
address list entries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146202

Introduced by commit cca8ea3 ("net: tun: set tun->dev->addr_len during
TUNSETLINK processing") in v5.12-rc7.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt

Fixed status
mainline: [0c79efef16805f443e7485881a2441fa899b0f00]
stable/6.1: [d0fb9ddeafdbc6468dba7b9b79ad6250a62e4e6f]
stable/6.12: [bc79e25ec59084ad01c5651b6ebd937e93861829]
stable/6.18: [8884f0aa472adb3a28e1742f5b1cbf696c07dce7]
stable/6.6: [b4b5ce9d95380a11da21b0dc2f9f05c61d27ce87]
stable/7.3: [39b370d6f0540a1d75190cd94448c9f4454a146c]

CVE-2026-146203: net: xfrm: interface: restore dst_orig on every xfrm interface

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146203

Introduced by commit 94151f5 ("xfrm: interface: Add unstable helpers
for setting/getting XFRM metadata from TC-BPF") in v6.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [552253ba07f65a23689423aabede8e56bf1b64c0]
stable/6.12: [e3319b705da6913279d7168e914fb0dfcedea489]
stable/6.18: [5401be92530b93f7968abc805581c9b4c48f3c47]
stable/6.6: [35057d98739d052ffa79da4b6f331a445582a7aa]
stable/7.3: [3205b895bef8efb5c9602eb1e115bcc404f4641f]

CVE-2026-146204: net: reuseport: honour SO_LOCK_FILTER in
SO_DETACH_REUSEPORT_BPF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146204

Introduced by commit 99f3a06 ("bpf: net: Add SO_DETACH_REUSEPORT_BPF")
in v5.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2b63c96c723cad8a69dc01a40789166199c98275]
stable/6.1: [c664fb630f3060d64336edc5825e525102469235]
stable/6.12: [33cb8b6a4173181fa2ee37052515c2fcdb956e27]
stable/6.18: [e494ea56dbe1499cb9e3d9b8e917bd675035f102]
stable/6.6: [d6bb9b1b1b070db406ca2149eb4828c76cf0738e]
stable/7.3: [24bcff5b897c13f64b09a4cbca2de3b4822a9c98]

CVE-2026-146205: net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146205

Introduced by commit ca99ca1 ("netpoll: protect napi_poll and
poll_controller during dev_[open|close]") in v3.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a233b32f1a124a0b878071aa75f3f85a6f1bccde]
stable/6.1: [69226e68246d03ac2e1ab9a4ab74e872f1cb242d]
stable/6.12: [0052fe231f8389002079d3bd89e243d21743c05c]
stable/6.18: [8da8c9ae6f915e40c31bb1d953076d0944dbc40d]
stable/6.6: [366074e73c3b7d151715a1eb0736d966be6772f6]
stable/7.3: [1394487359043ba751ebe1da385dbf7f0b9693d1]

CVE-2026-146206: net: openvswitch: make transport checksums writable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146206

Introduced by commit ccb1352 ("net: Add Open vSwitch kernel
components.") in v3.3-rc1.
Introduced by commit 3fdbd1c ("openvswitch: add ipv6 'set' action") in v3.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a428e36d7c614bf147c0b02253bd071d21f3c910]
stable/6.1: [4c94223857171be1ae46e84758feba6443821c22]
stable/6.12: [60b86ea9049cd8fa1558e5be32de733d6cce1847]
stable/6.18: [fdf82fc1c2d563f0bb9c71eca8873a06c6e55630]
stable/6.6: [7de9beb6c08fdf6b468f4be181b6c35e87c6bf03]
stable/7.3: [b339f7b05d0c61fb10477177f2222f25db5bd2dd]

CVE-2026-146207: net: mana: Set 1 usec / 1 comp as default and minimum
interrupt moderation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146207

Introduced by commit 433f482 ("net: mana: Add Interrupt Moderation
support") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [325e921a7aa170181e1cce235d9c652cb0ad3a5b]
stable/7.3: [015b54becd12632c8c7e68ecad9b351db91a18dc]

CVE-2026-146208: net: initialize sk_peer_lock in cloned sockets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146208

Introduced by commit 35306eb ("af_unix: fix races in sk_peer_pid and
sk_peer_cred accesses") in v5.15-rc4.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt

Fixed status
mainline: [ff73a2bb558f1279aa7d9c83285f93d2d644e558]
stable/6.18: [c46a4d78f664aa51453f8fc3b706ddaa2aae8929]
stable/7.3: [25d6162bb4e5543ab05ec7b69a3f1b4a6fc49efa]

CVE-2026-146209: net: af_key: fix use-after-free in dump_sp() on policy migrate

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146209

Introduced by commit 80c9aba ("[XFRM]: Extension for dynamic update of
endpoint address(es)") in v2.6.21-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af6737b9066832a2017c281159950ba92385ce00]
stable/6.1: [251063a4c1550a299358708b9cfd9d4c8b4fb305]
stable/6.12: [abc1293da4fd5554380d9648b1711558f3f2de08]
stable/6.18: [00905e2ab1bef8f85c217ed2f25604958935b271]
stable/6.6: [aa07dc82cbdbb9bca7c8041cf495bb795bdab37b]
stable/7.3: [f480004671bda7d4808a41b38897f17b278f8632]

CVE-2026-146210: net/x25: inherit the listening socket's security
label on accept

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146210

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c972b41fe1a548842a262f6ea2bc5efcf413c0a3]
stable/6.1: [0d6c4097753bb2d0a0ff0231ca9758c9293f13f4]
stable/6.12: [2086aceab2994523431be82acf23f7f026240a6e]
stable/6.18: [5cbd5f5053dd7217d71d92a15080ad3c413bc8b4]
stable/6.6: [56548fda389307efe9b91193629dce6820908ff2]
stable/7.3: [7ec2ce44ba866d2a2d12b553af06d5ac6134e92c]

CVE-2026-146211: nvmet: zero the reservation report tail beyond NUMD

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146211

Introduced by commit 5a47c20 ("nvmet: support reservation feature") in
v6.13-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [781066b4224d6fab8523720e0689b224c54d3887]
stable/6.18: [8002fb905cefb4d5f3f5b2b578766ddf75402753]
stable/7.3: [87c4f1242302845849b8a46cd3e69bbf8d2d713c]

CVE-2026-146212: nvmet: bound zone append to BIO_MAX_VECS segments

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146212

Introduced by commit aaf2e04 ("nvmet: add ZBD over ZNS backend
support") in v5.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c1b4ba4988fb8c2f28a8d3ddc92686f25c24225]
stable/6.18: [ab3bd0ac7687588dd62d6336536fc7f2010dbdbd]
stable/7.3: [536839abdfd94e4b0643f5905365819654efac2c]

CVE-2026-146213: nvmet-tcp: reserve connect header digest and align PDUs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146213

Introduced by commit 872d26a ("nvmet-tcp: add NVMe over TCP target
driver") in v5.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [04dcdfc5a636ae63f5674dc03703c2bf7b8b027d]
stable/6.1: [f65b93626e44c329ca2c78da98a9481ae24f559d]
stable/6.12: [0465e3c180da6ccc7d9d3ae58dc64c2187c593a5]
stable/6.18: [d6cd2b84165c39d1fe63dec6538f5783ef25987f]
stable/6.6: [2dc828dd865f2b093ba624a61a1ab47d36c6cb19]
stable/7.3: [27a554807a2123b2c2c23807f271c0af8e258df8]

CVE-2026-146214: nvmet-fc: skip hostport handling when the LLDD
provides no hosthandle

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146214

Introduced by commit 50b474e ("nvmet-fc: remove null hostport pointer
check") in v6.8-rc3.
Introduced by commit 8851756 ("nvmet-fc: inline
nvmet_fc_free_hostport") in v6.15-rc2.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e1aad0f1130a4057dff78f392f31d934c8b3bbad]
stable/6.18: [f64cabaaef14281a59cc83a56f39dee49990678c]
stable/7.3: [caa87153793c6f48a7683f2bfb5275c44798f678]

CVE-2026-146215: ocfs2: don't free a NULL chunk in ocfs2_local_quota_add_chunk()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146215

Introduced by commit 9e33d69 ("ocfs2: Implementation of local and
global quota file handling") in v2.6.29-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f437c9599d6906fd54fd09be6baebd7c6ef03e99]
stable/6.1: [26c484abac4652a4362f3419210ddbbaf5cf43a2]
stable/6.12: [6f23ea78bf12d8f5bfdb4b17435601c6047ede74]
stable/6.18: [87fb3ac34192e845db2fc9a425b6c3c8edc05029]
stable/6.6: [c4cca57f2c3216fa23cc1f72bf5fb1b814d6fc64]
stable/7.3: [d0f10143062051aa4dc6c1308ddce2376ff2017b]

CVE-2026-146216: phonet: fix use-after-free in can_respond()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146216

Introduced by commit c3a90c7 ("Phonet: do not reply to indication
reset packets") in v2.6.28-rc3.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [250b42eb17b7986e9a2cf7f1de6142aced72b64f]
stable/6.1: [5b3739a77f8828dd685c47fc7ac2ff6da3c84112]
stable/6.12: [cd6af1b4fd3447e2d38bdcb208fdeb2d4292d2dc]
stable/6.18: [d308824f6c90b46ce7333b146c1dac3884c317d6]
stable/6.6: [c0c54ccedfbcb3c07c1705207bc7b8330fc0b445]
stable/7.3: [02fe79ae7d70a657412a15dd3f293b87015f4938]

CVE-2026-146217: rxrpc: Fix kvec overflow when padding a path-MTU probe ACK

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146217

Introduced by commit eeaedc5 ("rxrpc: Implement path-MTU probing using
padded PING ACKs (RFC8899)") in v6.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90ae4042bd9f35a9098d14b1a12a43df9b326e2b]
stable/6.18: [8797bba569869860d0574a0754dc000089d479b1]
stable/7.3: [3748e6694f121892414da970fbef20fe57bfc09a]

CVE-2026-146218: r8169: clear RxOverflow before unmasking interrupts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146218

Introduced by commit 6994520 ("r8169: disable interrupt source
RxOverflow") in v6.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9d71a9bfd9cb92614d171af1b95b83db6a5d1d25]
stable/6.12: [adc74ef241cf0e3dd2ca53ee699ca33a053d91c5]
stable/6.18: [8a27003ad81db319e882a9ba4fe8266ac859c823]
stable/7.3: [ae0b89abd2a0b6391067ee5daffc7987d0982621]

CVE-2026-146219: tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146219

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Introduced by commit e6c022a ("tcp: better retrans tracking for
defer-accept") in v3.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f2264b0730ab53993fa67460597824edae708bf]
stable/6.18: [bd908317cd88ad6f32563f5efb1fc8093f96323d]
stable/7.3: [75408d1b05b2401aa38e76f1b17a746b2ba91df4]

CVE-2026-146220: tcp: fix shift-out-of-bounds in inet_csk_rto_backoff()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146220

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c5de2ce2fccdb7d3b48946179634eaa3d7ce2e7e]
stable/6.1: [6cb75869a33d09ecc4828688587f6558852f308f]
stable/6.12: [e086ed338a215f2f6c907629e4fe43ef3c235f68]
stable/6.18: [ef9932fa1b22d7b29ccc62a10d930c007e901fb9]
stable/6.6: [2e6e63336578e481a9bc4c35484feca8c72437b9]
stable/7.3: [6e318d1e71b3e225ed6daa1a8805c4b943a37912]

CVE-2026-146221: tcp: do not pass a BPF reqsk to an MPTCP listener

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146221

Introduced by commit e472f88 ("bpf: tcp: Support arbitrary SYN
Cookie.") in v6.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [84050f6a68923399b51c67bfb2275f6740fd3ddf]
stable/6.12: [d3bc6a3e3fe3fc75086c4acc300be649f9121ad0]
stable/6.18: [da1b98fa171fd0dd801777e111083accc36569b7]
stable/7.3: [67243b722daeffa26991fa170648aa304ce28422]

CVE-2026-146222: tipc: restore write readiness when a socket's group goes away

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146222

Introduced by commit 60c2530 ("tipc: fix race between poll() and
setsockopt()") in v4.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [39738c813c716c64a55767bfbe30da13f17e6dc3]
stable/6.1: [4fa4f0cda77b5ee8111c9374962f7095402364ab]
stable/6.12: [646244c11277961e89091548ee96bffb29c6c11b]
stable/6.18: [b95b3e32544e2b1e22ca43de1d4c2e844e2def85]
stable/6.6: [0898e0875354ad54a5f94d66006b60f8ce0b8077]
stable/7.3: [381c1603f9368de2e6ccbc634f00fde1231009bd]

CVE-2026-146223: btrfs: fix barrier usage in btrfs_record_root_in_trans()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146223

Introduced commit is not determined.Fixed in v7.4-rc1.


Fixed status
mainline: [1b934cad5c0e025e85f76aafec6edf55795b5252]
stable/6.1: [af3d784522f875ba558180a55f56197ba2cfc8d0]
stable/6.12: [d1845881c3dc4c1fdf4f255db1303d02bb266810]
stable/6.18: [0ac88722ec807e507d7aaba7ce7d691b06f5b5f3]
stable/6.6: [511352102406a3bb6251fb0c9fac25f8c1e024b6]
stable/7.3: [3d679555a3207d3f6bca60acc6f35f951dc04b48]

CVE-2026-146224: KVM: arm64: vgic: Linearise AP list pruning process

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146224

Introduced commit is not determined.Fixed in v7.4-rc6.


Fixed status
mainline: [504fa43c028d491fd772eb9c264d56bd68a75460]
stable/6.1: [e35a674018d507bcf3e380ef6df75a183772e542]
stable/6.12: [4a1c1d8f4c4a2a785253aa077a346e9d61eea18c]
stable/6.18: [3e7ff772e5580897694b9a3ba45fcd282e4661b5]
stable/6.6: [cfbc97a1da85f7fe400dacb341a31ed5c706be2e]
stable/7.3: [16c66d3dd43963d5470340053428db4379356c93]

CVE-2026-146225: KVM: arm64: vgic-its: Add signal checks in scan_its_table()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146225

Introduced by commit 920a7a8 ("KVM: arm64: vgic-its: Add
infrastructure for table lookup") in v4.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0403edd7fc1c8d1263e179e85d0e987dcc838193]
stable/6.1: [e5d3278948a9907f92cd431a9e1db54bd600580f]
stable/6.12: [788876e5be98d860a3d90e0384b770fb12c2872f]
stable/6.18: [e8edd8e6b3977221e696d73eb2f87127b6196ed0]
stable/6.6: [4ecbf602ae1146f13ae6756f449e7df394c254b7]
stable/7.3: [aad148ea6e90a28a3325173770916fb0e2294379]

CVE-2026-146226: irqchip/gic-v4: Contain VMAPTI vINTID to the expected
boundaries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146226

Introduced by commit d011e4e ("irqchip/gic-v3-its: Add VLPI map/unmap
operations") in v4.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6ddf1c750857c66c25bf1e7d13b29bcfd06634f5]
stable/6.1: [1b0dc530677b0ec496a4f36645d1cf690c2dcb85]
stable/6.12: [d4730445675ffb2a57af940745cf3e92e6690e56]
stable/6.18: [23231d560cf652ece94951ae0970f5f8985d581c]
stable/6.6: [8d4eccd3ecfec45af4fc1d5938b73522eb13edb3]
stable/7.3: [5be2d3c55e440d3da64f5ca9788e8b773cb39fbc]

CVE-2026-146227: KVM: arm64: vgic-its: Bound PINTID during ITE table restore

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146227

Introduced by commit eff484e ("KVM: arm64: vgic-its: ITT save and
restore") in v4.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e9b13ae786d3846a3722e88907e4f3b371c343f]
stable/6.1: [e40da82121d743f752f13804e488586a332d387f]
stable/6.12: [d8b1b72cfb0d5303a44af14e8a9cfe3fdf1187c2]
stable/6.18: [fbe69b4f02344030b43afb413efad67d470dd94c]
stable/6.6: [6f54779aab0a787861507d6f640bc0c6b5c88796]
stable/7.3: [3154ba22df50a5a7c88d03e80e166b7e5e088134]

CVE-2026-146228: KVM: VMX: Ensure pCPU is valid before sending IPI to
deliver posted IRQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146228

Introduced by commit d789fa6 ("KVM: TDX: Handle vCPU dissociation") in
v6.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [55abfb5917d39e9511ca89d37f86cdc3a1d1797b]
stable/6.12: [641e7cb7e111b2592d6fa5051fe769f635688b86]
stable/6.18: [980f033a7906b2f1fee4b016309451ec1269daf5]
stable/6.6: [7fa6a7f623415682ce468161a0bee58e86b09991]
stable/7.3: [b3dbf886737467d7af7b7a25dec4863566a42f40]

CVE-2026-146229: x86/fpu: Ensure guest FPU is resident in hardware
when updating actual XFD MSR

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146229

Introduced by commit b45f721 ("x86/fpu: Clear XSTATE_BV[i] in guest
XSAVE state whenever XFD[i]=1") in v6.19-rc6.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [98d7c3da6a83babc4b209656411adde144ba9ece]
stable/6.12: [5d2dcf0c511587e7ca615ded69f852da6c9b86d8]
stable/6.18: [aec72d9fc35f5da7ff1a3e4f2ee8aca93e22d71e]
stable/6.6: [30a53f9d31472730d11be53b973cdcceb403cb89]
stable/7.3: [b5f58086022e69280ba8870ac4d2093715bc4fd0]

CVE-2026-146230: x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if
guest FPU isn't in-use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146230

Introduced by commit b45f721 ("x86/fpu: Clear XSTATE_BV[i] in guest
XSAVE state whenever XFD[i]=1") in v6.19-rc6.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [28743b52a883547367ca1a8de86ecbc30fd9a660]
stable/6.12: [363b141cf9d58621fc98abfdb773ce266fb0f53e]
stable/6.18: [1e851e69cfcffccd9e02c882031af01d567af196]
stable/6.6: [7647ffb726a4ecb5499c0b60feb0776e86c421a2]
stable/7.3: [021a1c86e75694fc7d4212f278abda7747ab72c3]

CVE-2026-146231: KVM: Invalidate all GFN=>PFN caches when VM and/or
its process is dying

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146231

Introduced by commit 982ed0d ("KVM: Reinstate gfn_to_pfn_cache with
invalidation support") in v5.17-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4424cbaaf04f3d3113d838ef836529a533b390a]
stable/6.12: [3050da9f678f2b89fce70f8bf423c5bf41590a67]
stable/6.18: [77ebc4563c6a32ebc32650f2553e15cfe1a38e16]
stable/6.6: [6a1704dfed3bbc5e1d8fc064ae73048929abde5f]
stable/7.3: [1108acdc3e7c137c0376d56e34457962b0993ad7]

CVE-2026-146232: KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if
the unmap may block/yield

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146232

Introduced by commit e1eed58 ("KVM: x86/mmu: Allow yielding during MMU
notifier unmap/zap, if possible") in v5.13-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [27e2443f180a769a6e58a8f3821cacd01325bfc4]
stable/6.12: [5997a24d50908540479fead87f11ec13ca2b5804]
stable/6.18: [72674d89669688ef562f495f517c3eb652649e77]
stable/6.6: [1ae9fc878d3fc108d32626e5c6986606b5cf85d7]
stable/7.3: [f1360760d2b484292cff45ce9566b6e53934adb7]

CVE-2026-146233: KVM: x86/mmu: Flush all TLB entries, not a precise
range, when yielding

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146233

Introduced by commit f285c63 ("kvm: mmu: Used range based flushing in
slot_handle_level_range") in v5.1-rc3.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dc3709f44c9617c9fa6d5d0e71dc5b82f47a57b7]
stable/6.12: [1f8c9574855711091c50c7adfa0962313fbd2184]
stable/6.18: [d45e22ea2d8180208ff1cc75d794f3cc73c81be6]
stable/6.6: [f95711b30434c0dfc71ba11ca1cd440c3103d985]
stable/7.3: [02a044fdaa7883d07c5d4d35030bbd1e965640a2]

CVE-2026-146234: LoongArch: KVM: Flush TLBs *before* dropping mmu_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146234

Introduced by commit 752e2cd ("LoongArch: KVM: Implement kvm mmu
operations") in v6.7-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [42c613825bf235a07d112e50255c14f479814c98]
stable/6.12: [f9300a92d34bc90a60a9bbd5ed8235ef5d3ebfec]
stable/6.18: [fe3ef838b20c8f9de80b3b84151792f574675b85]
stable/7.3: [53e80f04d3b27595571cb4f75a32f78552e609fa]

CVE-2026-146235: RISC-V: KVM: Flush TLBs *before* dropping mmu_lock,
e.g. when yielding

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146235

Introduced by commit 60aa673 ("RISC-V: KVM: Batch stage-2 TLB
flushes") in v7.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [20bca73f7af4c9eae0e3a0c52a45549c9c910523]
stable/7.3: [c69ab0bebe7f4b5b6cf5ea9edda85dfe72e1538d]

CVE-2026-146236: KVM: x86: Reset local APIC timer metadata on RESET,
INIT, and KVM_SET_LAPIC

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146236

Introduced by commit c301b90 ("KVM: LAPIC: Apply change to TDCR right
away to the timer") in v4.15-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c876175f4bb87e3e19c6ecdf9b67beb895fe8bda]
stable/6.12: [6cbed3dec4a110804c4002536cad93586758a99d]
stable/6.18: [602980acda79517d38664582d686f111628d10f9]
stable/6.6: [c8b0c631f429bbbdb42352fcc72ac7897f9612e0]
stable/7.3: [97433dc6cf5686afb32084eac02d8b5a64d63fa8]

CVE-2026-146237: KVM: x86: Disable hypervisor (VMX Preemption) timer
if TSC deadline wraps

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146237

Introduced by commit 26efe2f ("KVM: VMX: Handle preemption timer
fastpath") in v5.8-rc1.
Introduced by commit 8003c9a ("KVM: LAPIC: add APIC Timer
periodic/oneshot mode VMX preemption timer support") in v4.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0b135caf3230bc4030c32bb7da5b8d4af64c379c]
stable/6.12: [64f3248d05f4f6615823c0422eb2acc0ae6d7b8c]
stable/6.18: [b61bafaec16ad7c16ddde160ec47b605dc007676]
stable/6.6: [59ab782485be7ce751aac139059859ad0c091072]
stable/7.3: [293ef787215faca6f5332fbf2850f5197660aa4f]

CVE-2026-146238: KVM: x86/mmu: Flush TLBs if child SPTE is zapped when
splitting a huge SPTE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146238

Introduced by commit 0378739 ("KVM: x86/mmu: Avoid unnecessary flush
on eager page split") in v6.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d31322f7c0003c4b3cba9d44c85fd73aa877c9f9]
stable/6.12: [5788e6f37853ff492529fc7e3d51a1dd2940434a]
stable/6.18: [675d6e57492318f02cc7682a02f19679ab046df2]
stable/6.6: [203c5c5c46a8d724709721d69786917cc8d1544d]
stable/7.3: [d96e0ad9e3bc78fcc36447064cffbdc87de136f5]

CVE-2026-146239: nvmet: synchronize DH-CHAP secret removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146239

Introduced by commit bb2df18 ("nvmet-auth: allow to clear DH-HMAC-CHAP
keys") in v6.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [706076f51eb78ebb4cc7fb06751bf09042fb515c]
stable/6.12: [b8c6d75d0c28886be96f6a34499f5f2fcccace07]
stable/6.18: [f09e14c816d8b2d14256e0c12d01cd1726440544]
stable/7.3: [eea41bc589a30d14fbe988920cfbbcfa782eb8e7]

CVE-2026-146240: drm/amdgpu: clear the entire mapping when partially unmapping

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146240

Introduced by commit 387f49e ("drm/amdgpu: fix clear_all and replace
handling in the VM (v2)") in v4.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8b899b15cb3f210f476e044760f0208f3182f9a5]
stable/6.1: [e1ce51b68555151e512660252aeeec2af3fff333]
stable/6.12: [21a5f89c394196184a4c8007ee38e89a76615245]
stable/6.18: [d159962868c15b3072b64b80f2e084cbbc52e459]
stable/6.6: [fc4bd72e0d75330add5529d0f3d9253d6d139812]
stable/7.3: [adc929d0ab81dc9122b2744d96969c799aa5c164]


* Updated CVEs

CVE-2025-38240: drm/mediatek: dp: drm_err => dev_err in HPD path to
avoid NULL ptr

stable/6.1 was fixed.

Fixed status
stable/6.1: [5cb5aea6fd0c56cbc2cd55c78c0947c0e868f294]

CVE-2026-142988: usb: xhci: disable the correct slot on alloc_dev failure

stable/6.1 was fixed.

Fixed status
stable/6.1: [dd93038f4724c56b0fcdf0bc40ffca5c8c5e6230]

CVE-2026-143032: smb: client: don't write back through O_DIRECT handles

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [169c76afb1d283616ef3391fa843bc106f522780]
stable/6.6: [e28560a1257a904282e35cca056f892c326e52e5]

CVE-2026-143038: smb: client: retry writeback on interrupts and
allocation failures

stable/6.18 was fixed.

Fixed status
stable/6.18: [7824f3a3f18644cc17a6a6abcc6b7fb45201b238]

CVE-2026-143043: smb: client: fix out-of-bounds read in
dfs_parse_target_referral()

stable/6.1 was fixed.

Fixed status
stable/6.1: [3a32fc1f89f967a13d2feaafd37908e802e48f0f]

CVE-2026-143045: smb: client: don't block dying tasks waiting for
writeback on fsync

stable/6.1 was fixed.

Fixed status
stable/6.1: [482eaef721d6b9d9167f1a1e22d9d328b7a10f11]

CVE-2026-143053: gpiolib: synchronize updates of descriptor labels

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [04d02b89c4f6b0d6bbda2f2f67f47cdd1bd8aef0]
stable/6.18: [c46217abaad021e90ed677673785ffc3c122637c]

CVE-2026-143069: wifi: mac80211: fix use-after-free when MLO link
setup is rolled back

stable/6.1 was fixed.

Fixed status
stable/6.1: [06723d91f74a712651fccd9a207da3185ea4395c]

CVE-2026-143070: wifi: cfg80211: preserve mesh A-MSDU lengths when
adding mesh headers

stable/6.1 was fixed.

Fixed status
stable/6.1: [3ad23dfb5593fabb231757c0a2e4f96d3eb66b44]

CVE-2026-143077: LoongArch: KVM: Clear device pointer in irqchip
destroy callbacks

stable/6.18 was fixed.

Fixed status
stable/6.18: [f8d330a31ee36c0c4033c3ddb32b9abd1119ff78]

CVE-2026-143094: spi: tegra210-quad: Unmap DMA buffers on transfer timeout

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [108fd14ce29474c94aa4ee007ba967eb0ae2c20b]
stable/6.12: [16b6e9fef6fae97cef74aee06b96f6bc6ee09562]
stable/6.6: [db6b521fad1537c11bb5f4c08ceb7b86b0e11a06]

CVE-2026-143136: net: gro: invalidate frag0 after a pull

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [2dce673cf5d197996b38e441e47b786cf7951de5]
stable/6.6: [90978c00ed9f8f51d88818ebff2ff62f9ddd2d73]

CVE-2026-143138: net: gro: avoid parsing headers from shared fragments

stable/6.6 was fixed.

Fixed status
stable/6.6: [720f625426f5a125bc15e16bf90ee6a0ea621b39]

CVE-2026-143159: net/smc: fix link group ownership in handshake abort

stable/6.1 was fixed.

Fixed status
stable/6.1: [09fd2bfc804395919543575333f839ee4c1dcddb]

CVE-2026-143160: net/smc: fix lgr/lnk lifetime vs diag reader race

stable/6.1 was fixed.

Fixed status
stable/6.1: [ba8800a25ef59b1384494c356271f2c6223c8e1e]

CVE-2026-143166: btrfs: fix bio counter and bioc leak when async
checksumming fails

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [d59b66d51eeb734a34c8fb5e7140a403a3c1304c]
stable/6.6: [577f5b177b96dc77736a30e4c5ac5899e86d2d89]

CVE-2026-143187: tls: Consume empty data records in tls_sw_splice_read()

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [0406f6dc4ba0e96d232eaa66822be23ed922a165]
stable/6.12: [b0c8139489928bc49f84363795340031f2db87c6]
stable/6.18: [849ca43818d3c33f14353a88fe9df85af850f4ea]
stable/6.6: [17d7317d31a22178c2ce93f5e1e4e13a81ee1f20]

CVE-2026-143188: tls: Break the connection after a burst of empty data records

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [35bbc3c8512e6d6a943dc7f7a2a15f59afcc18fd]
stable/6.12: [013ea18d48d3cd617eefa3505f90c4f1c6a78f0a]
stable/6.18: [f552915f27d9cf9a367f87095786e287fed31d54]
stable/6.6: [b4f9956fa9ab374ea211d84a6d7200238e286f4e]

CVE-2026-143194: sched_ext: Reject DSQ iterator kfuncs in tracing programs

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [e8739fd16e862c0a66683279d3714de92e57ec74]
stable/6.18: [b9b4dbb1237c62b03b14aa9172e027ca9e621715]

CVE-2026-143199: tcp: Drop any segments if DEFER_CONNECT is set.

stable/6.1 was fixed.

Fixed status
stable/6.1: [974b1a8c31ebf2c92d677eaef54499bd1b505c23]

CVE-2026-143200: erofs: reset buf->off in erofs_init_metabuf()

stable/6.18 was fixed.

Fixed status
stable/6.18: [497537052f37f3288fd65e4823339d45436af25b]

CVE-2026-143203: tcp: do not resurrect a former listener with
SO_ATTACH_REUSEPORT_[CE]BPF

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [3d2611bd17ec8eded50f107d2093d0bd228f5a33]
stable/6.6: [96330de86d7eac5212a0c093dd8b01646c95635c]

CVE-2026-143206: net/mlx5e: Block E-Switch mode changes during IPsec
state creation

stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.12: [4ecbafd936f435e7cb7e1eb39ba2d7acf4d7ae24]
stable/6.18: [e392eebf8d8b149705238428c65e2bb2786b8990]
stable/6.6: [1086aa14e99810df35944d0839f66e292e0995fb]

CVE-2026-143207: net/mlx5e: Block E-Switch mode changes during IPsec
policy creation

stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.12: [cc5cb61b0234466b1f099a63d713502bf6b7e313]
stable/6.18: [634d60f0857ec4183f5c2c1c35caf1cd39718ab1]
stable/6.6: [6aea36f56522df0d511209d6b1ab673f625bfa20]

CVE-2026-143208: net/mlx5e: Fix ipsec core device access during profile changes

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [65b977420aaa1c459435990ec8a7d7d385293e51]
stable/6.6: [42b65870952414d5b30c43c840d1ed7ca8799057]

CVE-2026-143210: net: skbuff: uncharge trimmed zerocopy frags on error

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [dbf3f0a617f16e03fef0222c1b9766b0a4230a56]
stable/6.6: [40dcabded2b48671af9276dd5372d8bfb401e339]

CVE-2026-143214: net: mana: fix XDP_REDIRECT of pre-allocated RX buffers

stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.12: [d78c053a8ac916a6421d7c53d35979620006ba98]
stable/6.18: [506e3d651285530be7f352773f3a60018630cf9b]
stable/6.6: [5728123e892ac67d4043aa2a87c2b422f7c503b5]

CVE-2026-143223: af_unix: Convert unsigned long to u64 for GC.

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [af876d04a649ffca9d611514bf178fdc9397bb61]
stable/6.12: [409b3a978cac30fe9317b99a76f5a309ef786b0c]
stable/6.6: [b8f19b29e5958c53ddb77e7387a60f8baae1e72b]

CVE-2026-143225: net: raw: fix ICMP unreachable sent when receive queue is full

stable/6.12 was fixed.

Fixed status
stable/6.12: [b57ec76e9b2fa6b989fcc3b546747ec257e3bc0b]

CVE-2026-143227: ice: xsk: free stashed Rx frame when cleaning the ring

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [07b3780bc417adb1520917e12ef02fcd3de05df7]
stable/6.6: [3d0ca0b1c5f8e3348dcb51172308dfaf417a014d]

CVE-2026-143230: ice: xsk: do not free in-flight frags on XDP_TX completion

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [a34303dee7f3a96f094ddab0ece4884ce86541c7]
stable/6.6: [ccc337f5e1fdfd1596e45123804ccc2f71a20927]

CVE-2026-143231: ice: xsk: fix leaking Rx buffers in multi-buffer path

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [b280265bf8f70bed6690dc73bdd016f8f59a8f50]
stable/6.6: [96c091520ccd2b957f80f82a6b67ef012797e451]

CVE-2026-143232: i40e: xsk: fix xsk_buff_add_frag() error handling in Rx

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [1e085c26b80f91b16b9ca81c6594b0d70c665b44]
stable/6.6: [4f80a34d9117d6d94ea8d0e39483b6b983bdad38]

CVE-2026-143234: net: skbuff: preserve fclone lifetime when freeing stolen heads

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [ecc3a8ce68d5e383de9560085f092589744400fe]
stable/6.6: [d67ae3487105e0ae14a0c011e382ce4a530cff3b]

CVE-2026-143235: ublk: publish a new device by its id only once it is set up

stable/6.1 was fixed.

Fixed status
stable/6.1: [d56129f695c7dfb2c4a23446527ced95778fb46f]

CVE-2026-143240: tcp: rate limit receive queue collapsing

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [20da6de608a342c90452817875011c4e0253353e]
stable/6.6: [0645a59030f2e0a627caed20ee8325e9fdde9fa9]

CVE-2026-143241: btrfs: zoned: don't wait for ordered extents in
do_zone_finish()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [def2afac4f4a4bbf6c816ec4a9a0900d4d94c047]
stable/6.6: [f508a91c82fc37fb05f1931494c155ac7ee13e40]

CVE-2026-143242: btrfs: zoned: fix possible UAF in wait_eb_writebacks()

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [a361ff7fd0164d93b0f0a2789db9a21719e4b1b0]
stable/6.12: [92cec8f121a6f41c33ace50aa92825204d033da3]
stable/6.6: [def2d2618bdf607d3c1e09967237bedccfa24f44]

CVE-2026-143243: btrfs: zoned: only change active zone counter on
successful (de)activation

stable/6.6 was fixed.

Fixed status
stable/6.6: [b895b08c7f95b4edf8060fd121ffaee6e647ddb1]

CVE-2026-143245: ASoC: qcom: x1e80100: recreate the headset jack on card rebind

stable/6.12 was fixed.

Fixed status
stable/6.12: [f3c02955b7437c7deb12e3b90d4607d9acd3415c]

CVE-2026-143246: gpiolib: fix GPIO descriptor leak in gpiod_get_array()

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [510f248e29632bd78e19a6390e92ed40c781bb36]
stable/6.12: [4959c450e7daa9c4585c6791867fe298df675c06]
stable/6.6: [2eb6727fa39121e916163c4f80ecdb0d22490f9c]

CVE-2026-143250: drm/xe/guc: Protect timeout handling from device unplug

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [9a771ec3f26b25da65d74ec56096c8f1b74e20d0]
stable/6.18: [e2cfac3deee0217e1e168a91395fee2fc3e433ff]

CVE-2026-143251: drm/xe: Prevent VF memory IRQ from accessing a torn-down engine

stable/6.12 was fixed.

Fixed status
stable/6.12: [3f63511015175a9e2a5ecd50d0137386c84963fe]

CVE-2026-143259: sched/deadline: Fix this_bw on class change of a dying task

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [c6b0c35e2f646c7ebd8131a0ca6f18ff6751f8dd]
stable/6.12: [c4eb53c52f2bed27399ece302b578093b05f9787]
stable/6.18: [3f2c741be960d3d8ad8a7f0a0857d560f55fe975]
stable/6.6: [34a81bcab53fc94f785a693c54f00f9b28ec6cba]

CVE-2026-143268: netfilter: nft_set_rbtree: check catchall_sync return
before queue_done

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [8dfd4826cbf372b093052aea8db7f4cc52a1e6b3]
stable/6.6: [525e40782d0f93adeb779dd062a374990d4bccbb]

CVE-2026-143269: tcp: initialize send sequence numbers before deferring TFO

stable/6.1 was fixed.

Fixed status
stable/6.1: [33cea6fdfbf3ada0c1a4ff71d69613d6ae8fcf03]

CVE-2026-143271: bonding: fix missing down path on speed/duplex
failure after FAIL->UP

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [2a9d1ed4eaaa2954856f46258ecf479687997063]
stable/6.12: [1b2250fdfc6a4da56c266e1efd5bce83fa732171]
stable/6.6: [abf791d86e8e12533b367668e5a6492efddd40b0]

CVE-2026-143276: tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [90231d41015365a07c1e792afbaecd0a118acd54]
stable/6.6: [ff8205451a0110bd149f2cf6893caefa44403934]

CVE-2026-143278: ipv6: Flush rt->from in rt6_uncached_list_flush_dev().

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [f8d93fb8497264033c548e6935859a0bf194e102]
stable/6.12: [e43ee1d97d70e0283265a7aa9ce00af451a65c7f]
stable/6.18: [3ab17801618a8b848459c99ed7f8e59b2fa2929e]
stable/6.6: [f55a55b1140fe57fd97bccceb323ea3038d80cd6]

CVE-2026-143286: nvmet-auth: keep the old keys if the new ones fail

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [0256766bbb32e1c232b9c6a13d33b67442b5fe6c]
stable/6.12: [dc4e8cd59ece314df0f21f6626aabf234c57e69a]
stable/6.6: [6cf3bc1367bb01d45da36514107bfe5955ff1df5]

CVE-2026-143288: nvme-loop: delete the controller if a reset fails

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [c1d2a6a719bd2a9bca3b4fa56566365dc681d036]
stable/6.12: [9c7c2780aae47159135480e66d31e477c00b3f8a]
stable/6.6: [d5efce191c69659b229ce96e649fa640a685ea76]

CVE-2026-143289: ipmr, ip6mr: queue netlink route queries out of band

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [dac80a93572ab2e80c57723ba8fa28b01b5b87f8]
stable/6.12: [7d30635bf2cf7f09ef87a447d4ec5bcd3efbc523]
stable/6.18: [b99663aae1eb89a814b3167f2b79d2ee788a3d8b]
stable/6.6: [e4bd79388ecc08d2fdacc85d6fa82844d8f932ef]

CVE-2026-143291: can: dev: can_tdc_fill_info(): don't read automatic
TDCV if interface is down

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [310f42fc30e1ce337712ee7eec7aa7553e1280e8]
stable/6.12: [6830592442e3f8e2309cae26c0033d0419827090]
stable/6.18: [44c2444f4745c8a0880ab89587691593a0a7462f]
stable/6.6: [5b3d1a24a950a1aa4d6d957e38e7eae96ede5b20]

CVE-2026-143293: virtio_blk: freeze the virtqueue layout at probe time

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [9cf717a4c33a1be3821ebe112e824e0137fd83c3]
stable/6.12: [5f6a7dc6f2a25dbabf64d4314a52a9f3e58b4cb1]
stable/6.18: [5babeac9c2b3e880d66af82cb9b7b69365bc3cfd]
stable/6.6: [4eba14601e2addca55392816efbf540cce065182]

CVE-2026-143297: blk-mq: reset queue state on scheduler teardown

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [d2d05fc86d9a532a3e7a30fa5ff3a43034867f34]
stable/6.12: [840ce257be5312e0af13dc3b49493546be3c6780]
stable/6.6: [d58d34f1b8838c2b970cc64dab07b641014a0f94]

CVE-2026-143302: vhost-scsi: do not count PI bytes in the data length

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [ee1b758a7b1ccb92201d08921ee1b9c0f844344f]
stable/6.12: [925b07da5ad500ac9fd9f74a433f0d379468e19c]
stable/6.6: [dd5dfd4ef197f3661456e6fb24e58e4aeecf707b]

CVE-2026-143306: bpf: Emit timed may_goto for JITed progs only

stable/6.18 was fixed.

Fixed status
stable/6.18: [d39c991c821100b1e2c764d705abb665f3b82f0d]

CVE-2026-143307: Bluetooth: validate retained LE Set CIG Parameters
command length

stable/6.1 was fixed.

Fixed status
stable/6.1: [01cabbc617fdea1f4d98a047a7eb32e2ee1902a2]

CVE-2026-143308: Bluetooth: validate retained LE Create CIS command length

stable/6.1 was fixed.

Fixed status
stable/6.1: [661d0480339dba0e43a78bef9aac17f3686894c8]

CVE-2026-143311: Bluetooth: SMP: Protect LTK encryption with RCU

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [4e007aaa53204b2fb7c9fe8c09243804b78b9bd2]
stable/6.12: [904889905e010b7c589ee09b4b2712f5f80c0365]
stable/6.18: [7384da5b34c405045fc8970ee27075d873f56c37]
stable/6.6: [fd43e271bfc8012c15c433c331db424c5dbcd721]

CVE-2026-143312: Bluetooth: SMP: Protect link keys during LTK derivation

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [5651d6eff7e0f798a569c05cd6c7503d412ea851]
stable/6.12: [e47d0c10aaf5d0bdc10427141dc5f41329cd3d63]
stable/6.18: [0083db49508f844fbacb3629d0f88f96a4a19298]
stable/6.6: [7a6637b8c3d250f1b7911d60d9cfbd369745d087]

CVE-2026-143315: Bluetooth: hci_sync: Copy the LE accept list under hdev->lock

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [f3f4c4d2ec58861335b5a217ab7658e791442bed]
stable/6.6: [c9307b4a3bc0c1a8d3a59d17021b02df6e05ca68]

CVE-2026-143316: Bluetooth: L2CAP: Hold incoming data until encryption
key size is known

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [70f72b71b28733986daf154b940e1698eb8854c2]
stable/6.12: [753cd11f5aab2f3204b884944b71c80819ee6612]
stable/6.18: [e6ce90755697808fa7a738dc276e2446514bae6a]
stable/6.6: [cb0e3033c8c07f6dd282db6c7a583f48f7a043ae]

CVE-2026-143318: Bluetooth: hci_core: Fix queuing rx_work while
workqueue is drained

stable/6.1 was fixed.

Fixed status
stable/6.1: [51ab92445bf7c95e264bf34964f1410ea51c21aa]

CVE-2026-143323: sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [ee4f1da283091ec950d0453713f241c5a2d46ff3]
stable/6.18: [030f949753fa09831ff1f6af2fe47432cba77dd0]

CVE-2026-143324: bpf: Don't move a MAP_FIXED address in
arena_get_unmapped_area()

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [b717fd631b71a6d8c0c14c6782c5049c98144ebc]
stable/6.18: [386c37542e07b5b0b1da06f025ae3c15a98dc72e]

CVE-2026-143329: vduse: avoid infinite loop when no affinity CPU is online

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [ee3090d458d18efd5b4880db986e30ad89460509]
stable/6.6: [db849044498c6f38eadc09c64b6dbe8ded0e59f8]

CVE-2026-143330: vhost-vdpa: drop the parent's vq callback before the
call fd is released

stable/6.1 was fixed.

Fixed status
stable/6.1: [d88bfeb0605b5b06aab87ef3ec9a2a809f4bafe4]

CVE-2026-143335: vdpa: invalidate DMA mappings before releasing memory

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [cb0be75bf62ae8acbb545586b71d915fe1983daf]
stable/6.6: [08013cca4cce2655d084108631031c057ac47a09]

CVE-2026-143336: vdpa_sim: serialize IOTLB updates with dataplane access

stable/6.1 was fixed.

Fixed status
stable/6.1: [030c9d05a2d5af066d02a312640fb905e9ab6cfd]

CVE-2026-143339: erofs: apply the stacked fs check to extra file-backed devices

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [b5bcf7200ef85b05bda91d35aeb8a670d906726e]
stable/6.18: [ef153f56edabf69e6f66bfbb8ae93afd61c82749]

CVE-2026-143341: net: stmmac: fix XDP RX buffer DMA sync length

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [018ab5fc5e41026dff559ee5d4085b4821968e1d]
stable/6.12: [0c905f9672dd1af50b3470f557d262593bc8f811]
stable/6.6: [31a7ac225ae2d86a9de1b61d0956e531b0757600]

CVE-2026-143342: net: stmmac: fix VLAN tag stripping on short and
non-linear RX frames

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [89c48b57f014cc9c7c0188642c90c330124fa7b4]
stable/6.12: [004faa5f6a28ccf8676beb7022a371ff916cc374]
stable/6.6: [0a516ecf1ffc90b7fc66b377ecc42a93d91f50b2]

CVE-2026-143344: net: stmmac: drop multi-buffer frames in XDP mode

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [506e618c4973cea5fcc921b155b90d2d39312167]
stable/6.12: [4234322d69e1dd386f28e0c702e42ab452b76e72]
stable/6.6: [39619cb29fc3a4b8b044142600c9184a0d66e80c]

CVE-2026-143346: net: stmmac: take ownership of saved RX state at poll entry

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [9aa76895366b231dbc18a3ad00a26e53607207c8]
stable/6.12: [fd8ccea9d484931dac49e7a23f23d611a7b5669e]
stable/6.6: [4ef808cb1146e288c1792d5d178f9942613c4d41]

CVE-2026-143348: ipv6: fix fib6 walker UAF on NLM_F_REPLACE

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [db351de94fcafea987042bb7bd04273c184afed6]
stable/6.6: [74cf900d219bd57d08c98c095d19069d627a3382]

CVE-2026-143353: bpf: Don't let lwt_in progs call into IPv6 when it is disabled

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [976478076678230a6d237c48ad7ff870a1e86fba]
stable/6.12: [517245564b3ee7427517853911d706f1790fe856]
stable/6.18: [7eb42b192c185eec2114a1d5dc8d529768178a5f]
stable/6.6: [a4eaa9e8264b4e469262d12ae7829af459559f85]

CVE-2026-143358: bpf: Set a dst for test runs of lwt_in progs

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [c725116a85991d1f2756ab715744936c889a2025]
stable/6.12: [52faa720a3440b7538e8b76dd0e84f9d905db5ae]
stable/6.18: [cec589ff41d16699983bbc8269db4d1edf635a06]
stable/6.6: [0b3a5858fa9c6a1091eacffabb500e4dcb8be132]

CVE-2026-143361: bpf, cgroup: Keep the skb network offset signed

stable/6.1 was fixed.

Fixed status
stable/6.1: [25d707fbebad5fd5cb639e5b1f582e94737001e0]

CVE-2026-143362: bpf: Require prog fd or capability for cgroup detach

stable/6.1 was fixed.

Fixed status
stable/6.1: [deea8d9304f59df5e020cf8c96a72d1df3a726e7]

CVE-2026-143363: bpf: Don't let bpf_arena_free_pages() see a half-set user range

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [8038fa635899e2d70769c9d3c71c2c0a8cee790c]
stable/6.18: [6f52e6cf348632cbd8159c469ff0e51579bf1cc5]

CVE-2026-143364: bpf: Clamp the trace length before the skip test in
stackid_init()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [4da40c24c72775eab9b4ec5c6deaa6b57afd42f5]
stable/6.6: [3531a64e2a74d6213dc53126f99fe5b66af0ff55]

CVE-2026-143377: bpf: Drop percpu_counter from the htab element count

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [904647858668e08f8983f817e97fc356c2ff931e]
stable/6.6: [98a10ed87471eb17e1bc61218177ee791adc98b3]

CVE-2026-143383: wifi: ath12k: set MSDU payload correctly

stable/6.18 was fixed.

Fixed status
stable/6.18: [e667fa59be62008e71274a26e808bb349b480d2f]

CVE-2026-143385: 9p: fall back to the normal open path for non-regular files

stable/6.1 was fixed.

Fixed status
stable/6.1: [57d489b6ea46b16b22fff07f27c1bab197aae7c9]

CVE-2026-143390: wifi: ath12k: Fix failure to create ath12k_dp_peer on
MLO reconnect

stable/6.18 was fixed.

Fixed status
stable/6.18: [edd668ad5737b5d894e7152337af4dbfebecdd02]

CVE-2026-143470: ipvs: avoid stack overflow from recursive connection expiration

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [cdc25e9ac47c0157ad45de4b4abbf7855b06600a]
stable/6.12: [1e655a289aaa81be320cc302197e14aa1ef6d08f]
stable/6.18: [1124fbfc5670639ba22c8fb3010780c784ab2e4d]
stable/6.6: [a357034ed251691c2f2b1ed2918fc277d812eb08]

CVE-2026-143471: ipvs: fix problems during connection deletion

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [3641c011d42b87906524d6df046df342c6cc32cb]
stable/6.12: [aeb314fb7998ccd9462366ec619c8e09fac74ccb]
stable/6.18: [d22ade28238fdafd9432bd1c554ccb75eafb58a1]
stable/6.6: [7082bcd4354c825b3acc829d86a13c753eb980c2]

CVE-2026-143472: i40e: avoid resetting BQL state when freeing
temporary Tx rings in set_ringparam

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [152650bd16cae044d03b7ed970bab6aeb3639459]
stable/6.12: [435b539c57fdfcc12059d02a09f92bf2c7ce4366]
stable/6.6: [34e7c64fa769cb9c4984f89e40099cdb9fd0849c]

CVE-2026-143483: ALSA: timer: Protect the slave instance flags with
the timer lock

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [21e9e62c49b6160e6137e1bb9628bfce1638df84]
stable/6.12: [f739e463a9ca9a5e812cd953388150c53dada703]
stable/6.18: [c6ce334638c7b6c7bfce37e8e5242860f12bcd42]
stable/6.6: [c3afde47678253873d97b308951ecf12ff7a8fd4]

CVE-2026-143484: ALSA: usb-audio: Don't queue playback URBs after stop

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [9f8cfb5787b362b2b5521cd4dbb8c492e5489318]
stable/6.12: [a18962705130febb7c40b9fd3c8a6637c66bd770]
stable/6.18: [3eb7a5755693e5c7cddd2c8c3b3f0e6fda945b60]
stable/6.6: [1b5f41cab0cd571982265e90fd1e123e7d056ebf]

CVE-2026-143490: vhost: reject used ring batches larger than the ring

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [e3cd860036ce64bf8b3b9f4cdcd4fb32e74716bb]
stable/6.12: [71ef5ad275882ed06b47585e182098c995dfdb2a]
stable/6.6: [1242d244a1c7493743d3e5545c22242721514e93]

CVE-2026-143496: tracing: Drop the synthetic event ref when clearing
hist triggers

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [6153232a63bffe4259e806b2b6c4bf307237b190]
stable/6.6: [a50714dc706126623a2b58218cc81d276ff96f86]

CVE-2026-143497: tracing/filters: Treat zero-length dynamic strings as empty

stable/6.1 was fixed.

Fixed status
stable/6.1: [aee9ff6a54e856cb29e2a142ff1f2bef6d4802bb]

CVE-2026-143499: tracing/user_events: Don't free an event that a
dynamic event still references

stable/6.1 was fixed.

Fixed status
stable/6.1: [635997827c3d715311a1a48049f1cbeaa32593b0]

CVE-2026-143502: smb: client: fix busy dentry on unmount from
persistent handle reopen

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [18ad4029b0f9ccd5025036b3f68a34875fc276e3]
stable/6.12: [ffd01ad57bba75dd1ea4b68e462ea3c974f9fcf3]
stable/6.6: [a19cc062159143010211f4de7060087614e9ca8b]

CVE-2026-143503: smb: client: fix busy dentry and inode on unmount
from late oplock break

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [915b672c4770fcc48058eb85139857a3d376d1f3]
stable/6.12: [2570204fc175ee613cb5b2c9b649a15fb0160326]
stable/6.6: [c4b69bbe8bd16831b4c20f94bf1b8572ffac171a]

CVE-2026-143504: smb: client: fail SMB2 responses with a bad signature

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [1b1a9ac784070e9507947ef87510cb0498b68a85]
stable/6.12: [452e0dafe3529ba0266c0efd92df14f1f7bb29c9]
stable/6.6: [e3eb2d004540879b51c817f2c2a7a8a8b40b90b3]

CVE-2026-143505: smb: client: don't use read data that failed
signature verification

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [283685b06a8e9ade2a43d49c7fe5ca6c669b9b38]
stable/6.18: [2b0c861d136c05b324ef64da6bfbfa4ce8fc96c3]

CVE-2026-143506: smb: client: do not let the server grow a write subrequest

stable/6.12 was fixed.

Fixed status
stable/6.12: [48d319b1b4fa773b5bd63c5c70165a8f77139edd]

CVE-2026-143510: nvmet: zero the entire Get Log Page transfer buffer

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [b2978c97b7bf844ccfa748de966c4f2acc150efc]
stable/6.12: [f59ac7546b5f80e08084bec55cc93ce1567a2ddb]
stable/6.6: [83b5cda0ce638efef792bde2d3882b84b3b27e18]

CVE-2026-143521: net: stmmac: drop the rest of the frame when
napi_build_skb() fails

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [a0f7fe7b00e570f975de2a69b3608e03e060211c]
stable/6.12: [9be324e4584f340c0acc51fc7a1286c539b44311]
stable/6.6: [7be12e8bc9cf3234382a28d4c400bb57feee0405]

CVE-2026-143523: net: openvswitch: use
skb_set_transport_header_careful() in parse_ipv6hdr()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [8da7c4c9aa84ec4e8e60523ecb2605cddc46b59b]
stable/6.6: [b57658f7b9b37ed5425392f26dd1c77ff3fdcf47]

CVE-2026-143529: virtiofs: fix use-after-free of fs->tag on device removal

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [45d6d3dd86258fd3cbe5320502f080430d251d1c]
stable/6.6: [5a0a337b7724459e8b6fac10321f6b702586bfbe]

CVE-2026-143530: userfaultfd: clear uffd state in child PTEs if uffd
is released during fork

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [d6481a32b8cf3cf72f459f0cc9cd3b8f5a84c088]
stable/6.12: [74261f454198a123de5b437b82e05eced5f07da9]
stable/6.6: [6f469768bf03fd3a730103e528dd32c3318acba5]

CVE-2026-143533: selinux: check MAP_SHARED_VALIDATE mappings as shared

stable/6.1 was fixed.

Fixed status
stable/6.1: [9014484a239c228177a121861ba320706b7c63e1]

CVE-2026-143536: ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when
write_end fails

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [a605bee8d7197c165d16eb7bebc6301cdf35db56]
stable/6.6: [3baec05000897a914fbe6e4c309fb54d20954839]

CVE-2026-143545: riscv: signal: protect regs->status RMW from
concurrent preemption

stable/6.12 was fixed.

Fixed status
stable/6.12: [2e2f419474411045a9598d20b07d574e0d3eea5a]

CVE-2026-143546: riscv: mm: reserve the DTB before scanning reserved memory

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [9dbaa3c3e38329eb4d49cb9b1c4f848973d5543a]
stable/6.12: [1975dcde84d5a7c2724cb1f8d7be77757e4101cc]
stable/6.6: [217d8aca88330b7d0ec75e4aa3a096ace3d2bda2]

CVE-2026-143547: riscv: Fix SR_SUM leakage across context switches

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [5860251e1710bab0fff3d2e7a3d7a96c47f1ab7d]
stable/6.6: [c8d24aec0a841670a3afe1151240ef6d3b144981]

CVE-2026-143556: mm/mmu_gather: flush pending references early before
the folio limit

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [9e327ee1267adb118e6680aad26134fc76d58aef]
stable/6.6: [c010f5d7928af2b356d48f39f1a1915c396754c5]

CVE-2026-143560: mm/vma: undo userfaultfd unmap preparation when unmapping fails

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [a98ad9ae261be79f13ea00ec163e2e33c64f16d5]
stable/6.6: [9090b9f2ad7d0105b5e7ea4c27d4e1c56e47cc05]

CVE-2026-143566: mm/memfd: handle GUP pins more reliably when write-sealing

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [a61f864110155a02bfdb2368b7309f2173d8f2a2]
stable/6.12: [63d60dc24f3ce2d956354365272c1dfa54578db6]
stable/6.6: [d9e1a553552f95be9c0da732bf659293e7d0c733]

CVE-2026-143567: mm/khugepaged: don't map folios that are not uptodate
in MADV_COLLAPSE

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [855e9b78d61c606c436cada234c571e8b028a59a]
stable/6.6: [b5494edf8052e263cd4d3b720f134df757b58dc1]

CVE-2026-143574: ipvs: wait grace period before reusing destinations

stable/6.18 was fixed.

Fixed status
stable/6.18: [319f4e68843a1c8efb5955e9571d0c1fbb733736]

CVE-2026-143576: ipvs: skip cport 0 connections in ip_vs_conn_out_get()

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [e68ffc353c448e6826be9d39cbd4ed77a4a98597]
stable/6.12: [1dcb667e21a9c0565db5e81722074c8f62a80172]
stable/6.6: [93c3e2b16e8936c4ba8c724aec2fadd8953bb285]

CVE-2026-143579: ipv6: gro: limit the number of extension headers

stable/6.12 was fixed.

Fixed status
stable/6.12: [767154f1f3c99791b4a4afaf5ad67dfe78899ae6]

CVE-2026-143581: maple_tree: fix rcu reader NULL dereference after the
tree is emptied

stable/6.6 was fixed.

Fixed status
stable/6.6: [6687bc611bf9ef0ce11a5513afec87c280d15e55]

CVE-2026-143594: gve: fix RX page refcount overflow from INT_MAX pagecnt_bias

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [befe1818eb7c5060cee18c0fa201b87d42736f27]
stable/6.12: [7f01d30bb6642cc66bf5663864f0cdeffb807208]
stable/6.6: [6ed99ad576d502059fd1b6f4b420917070efd99b]

CVE-2026-143599: gpio: mlxbf2: Disable interrupts around the chip lock
in direction ops

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [fe8947d5904c0ed709a9aa33f14b97b6f222f962]
stable/6.12: [8cae937fec1a517922da0fc611400cf23e1d7d15]
stable/6.6: [301f06c710c6c0695f6299ad8a1f0daa21bc3e3c]

CVE-2026-143605: fuse: clear the old EOF tail before writeback-cache writes

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [b3d204986b4d8fc3c21593d376f7865e747046a1]
stable/6.12: [d61e6e7038a4dd0ea10dad7166f6518f9a848494]
stable/6.6: [8fe56ceff8a49fad091727b478dac790c5fa22c3]

CVE-2026-143612: fgraph: Allocate shadow stacks inline with GFP_NOWAIT

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [717750a6851bffca6bfe5d7fac84baab7cf1a9ad]
stable/6.12: [94dd038d3b28ee5184b4855563bf6dbf62ade10a]
stable/6.6: [994dbfe35ae96758eca1face4a84bb184ca84a9b]

CVE-2026-143614: dma: swiotlb: Round restricted DMA pool size down to
IO_TLB_SEGSIZE

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [84bc15cf978d9cd4057c9ba53af447aa6ddf39fd]
stable/6.12: [dec2835911d4bd457d87b21ffb1071ab8f7922a4]
stable/6.6: [05d65ac3d5021c6adcdcb2715d1b69043e113ad4]

CVE-2026-143616: dma-pool: release CMA pages on atomic_pool_expand() error path

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [55a74be3e66bc4d6092fbfac2001c09baef319e4]
stable/6.12: [ea5c20726d4b71d87cf1ef9e9c1054a7d22577a0]
stable/6.6: [43405f5a6f1b6e57a3d0b2970ca87d1a8108fbef]

CVE-2026-143618: cpufreq: Skip inactive policies in cpufreq_driver_target()

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [5704efd9bf155ce8f190699b894526724f5e68d7]
stable/6.12: [0d08e447962d7381fc59ce8080bd6aa20c2dd6eb]
stable/6.6: [54c8c364434f2b282ebd91200973d9c4e57bff5e]

CVE-2026-143626: ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume

stable/6.12 was fixed.

Fixed status
stable/6.12: [713e50b74baf49ca3c2f0a2c977eec4a1f44429d]

CVE-2026-143627: arm64: cpufeature: Remove Cortex-X4 from the BBML3 allow list

stable/6.18 was fixed.

Fixed status
stable/6.18: [cf933d4b007b963db62a2136cd54e5fed499b39b]

CVE-2026-143630: drm/vmwgfx: close TOCTOU on guest_memory_bo in
surface reference ioctl

stable/6.1 was fixed.

Fixed status
stable/6.1: [91b581f89ea212fa4a67c3caf6ad1093bfd8df73]

CVE-2026-143633: drm/vmwgfx: validate backup buffer size in command
buffer processing

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [a4d622b1ed26370979e664468e160a9d8ff036eb]
stable/6.12: [68f2b9ae412258b60367ad99dc64d1790168d7ee]
stable/6.6: [10b958a315b8231f52dca33ddca756bec0e7ab14]

CVE-2026-143635: drm/vmwgfx: log MOB limits outside the manager spinlock

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [af43ce4de188e9d26993def867614eea3d532fb0]
stable/6.6: [8f0276c438fe2da17e5ceacae896a066c3dde50a]

CVE-2026-143640: drm/vc4: Look up the async page flip fence before
committing the flip

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [c1470341c137fffb4490d7f820249bf76ef533bb]
stable/6.12: [b6f56b2e43ef266630a37e03508412b17485c9e7]
stable/6.6: [c7c5f9ff152bb19239884b7132c819c4f32fd8f7]

CVE-2026-143641: drm/vc4: Complete async page flips from an ordered workqueue

stable/6.12 was fixed.

Fixed status
stable/6.12: [caa9849dff70785adc6f2162a062843f82ee4753]

CVE-2026-143643: drm/vc4: Drop BO usecnt before releasing the old FB

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [9166d2aac28e15d28a52be5a4be69ec482da5470]
stable/6.12: [692e24f35df306654243d330136fcbc41d6873ad]
stable/6.6: [c3b2a1afe9ca4856cf07a59cf0fbec22d77ed028]

CVE-2026-143645: drm/amdkfd: wait for the queue quiesce in concurrent
SVM evictions

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [ba4facaf18f72d6aa09eb1488c28ecc85d4570df]
stable/6.6: [0a999136da3a7111037a4172ec3ecf2bb9e48330]

CVE-2026-143646: drm/amdkfd: keep the DMA addresses of a range intact
if splitting fails

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [0a2de9874b3c094bc47f04fa0277429ba1aede54]
stable/6.6: [b68d810a61ddf3fb9207b1a04be994125ca81983]

CVE-2026-143647: drm/amdkfd: Don't reuse a VRAM page that is still referenced

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [6f7e037e8c5bd2ef8b1e6782e983f4d632dbd462]
stable/6.6: [0a657248266de210fb4faeb2ecdb5bd360c4adda]

CVE-2026-143650: drm/amdkfd: Acquire buffers in CRIU queue restore (again)

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [969b3c7c9368bb03c9582935257caefbf49e4dc5]
stable/6.18: [8c2f7223c1e781f8e988b8e745d0a46a55877284]

CVE-2026-143651: drm/amdgpu: wait for tlb flush before freeing BO

stable/6.18 was fixed.

Fixed status
stable/6.18: [63cdcea88740a4d9962c5a4443c66776a8b7eb7b]

CVE-2026-143652: drm/amdgpu: unwind module init on failure

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [1ddea68dc3571dec13aa3d0c11e821a73f7fba46]
stable/6.12: [17d8ba6a04876d4c4498d88ffd6aac7b3b879318]
stable/6.18: [697d04e1afa4b7552d09cf450e16ff65d90ec457]
stable/6.6: [91c28612749f9e53d4b2362fee0b7f21e45637bb]

CVE-2026-143653: drm/amdgpu: release the IMU firmware with the other
GFX microcode

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [32cb5a63dbd84ac77cfda89e1f4cbeee069a6414]
stable/6.12: [6d2a3a6280b6f9c42ebb4327e6401984769e8515]
stable/6.18: [51bed667176ffdd7b94d427972d1ffc8b3723b5f]
stable/6.6: [6ca18d79129a3f031a39d5694bbcf7204a7cb33b]

CVE-2026-143655: drm/amdgpu: fix TLB invalidation fence handling v4

stable/6.18 was fixed.

Fixed status
stable/6.18: [19006a680d15d93086c901a92affa33d2e4c2a95]

CVE-2026-143660: drm/syncobj: Limit the number of handles and use
kvmalloc for user-sized arrays

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [eff01b7e3e03e525a9abc8b17e15538d1f82604d]
stable/6.12: [93c12cb0fe83bdfc140932aacee89ead066100ca]
stable/6.6: [045f726762fb4ae0d65f5eadef978ac85891aa34]

CVE-2026-143661: drm/sched: Ensure stopped entity cannot be re-added
to the run-queue

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [e188973515403d952768befc8dc6210a2a4d1af8]
stable/6.6: [019fd524bfb487b88715abaa49061724be282295]

CVE-2026-143664: sched/core: Rank DL server picks as deadline in the
core-wide pick

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [d76e20cc6006099dd84e54186addb16804d020dd]
stable/6.18: [2b139a4e2a045e503f3a8b984d3841956acf1247]

CVE-2026-143665: block: fix BLKSECDISCARD zero-length range causing
page cache invalidation

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [48aa8d2fb30d2a8734e6f33807c9c6011eae1f93]
stable/6.6: [b75d1c43da47293fe5e604905c39b97cb3cc4420]

CVE-2026-143670: bpf: Emit nospec after calls and atomics that write
to the stack

stable/6.18 was fixed.

Fixed status
stable/6.18: [2f8f314f3871612c361bb8ac582369cb6b77e6aa]

CVE-2026-143673: perf: Fix sigtrap for software events

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [123cd21c1fa7de5dabf62f876b920442922dc16f]
stable/6.6: [e7d575d9c33c1af353794e890f98e566d077e8c8]

CVE-2026-143676: tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [5dd5222dfddd4d4bd7ed8218a0f30899450f3799]
stable/6.12: [2bef00299ccb8e23755ed8612180e91a67d1642c]
stable/6.6: [94e0a4cd080fedc935f1cca2cc66cde542c7bbca]

CVE-2026-143677: bpf: Check the type of R0 at the exit of a struct_ops program

stable/6.18 was fixed.

Fixed status
stable/6.18: [6bb854caee49954cca4af6bb5d80e99caf1ce989]

CVE-2026-143679: bpf, sockmap: Keep the parser and sk_data_ready in sync

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [782bf05df9999cdb6562a366a235cbe61a90b1fe]
stable/6.12: [8a55873315392877a9bfab514890be1f1808eada]
stable/6.18: [c085df73a7cbb80b295c62747233f88c1a015c3c]
stable/6.6: [99189b24c34085d073ee770770f5ac5b0587e907]

CVE-2026-143681: bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [6f282ddc249e52d5b82436ffdf2ece4cfa350373]
stable/6.6: [f3633fd8d4efb207c402cd9b4d616efc3d384a4e]

CVE-2026-143683: bpf: Fix slices behind the end of an XDP packet

stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.12: [ff15178702f3a247f376b84497a1aa70125ede48]
stable/6.18: [7fc890a8e0950ef107f02c24787e135a2b9544d7]
stable/6.6: [79a997615aa46ba57ae9ab4acfd9c2098854b434]

CVE-2026-143686: bpf, arm64: Restore the shadow call stack pointer
after an exception

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [2d831507e6cd8142ffe9a6e74e1e03955195ed67]
stable/6.18: [1fe41955e69f71a51fc74861eed0f6966bb72d94]

CVE-2026-143687: bpf: Require CAP_PERFMON for the dump of all storages
of sockets

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [cca9012fe37ca4b1a12d10b49a14ad0dc3c961e6]
stable/6.12: [1362039fdcd350c2a94dc513ccb1dec5d1655f23]
stable/6.18: [e3017082eda0a3ecccad8707e2482017a8c1ea5f]
stable/6.6: [e20bf262d9d6e4728ea6f644b91ff097f1ceacdf]

CVE-2026-143689: bpf: Require CAP_PERFMON to read pinned maps with
special fields

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [6ea83b798024704e78c95edb936b3a9889d06cd5]
stable/6.12: [cd1cce1a7ef51553351551ee2917166129eb0dce]
stable/6.6: [612e4ee1629ad2ee123d1546c45b47829d91b35c]

CVE-2026-143692: bpf: Limit reads of variables of the kernel

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [05737071683ff77b0a342c254da1ba4689f6bc4d]
stable/6.12: [1536ff01981e3a44f654f143568731b9585fe922]
stable/6.6: [b27b33a5366838c43e57f956e1c4d138cb5f9677]

CVE-2026-143693: bpf: Give syscall programs without CAP_PERFMON the
base helpers only

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [2d5cfe26cb0a8d3da04249b59bccba0297725c32]
stable/6.6: [6f4b5b8c7c7e99fcb22444ec14147818c3504d5e]

CVE-2026-143697: bpf: Check the attach type when a cgroup link gets
another program

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [02381bd0e64c6f79b01e5ed4e49fa51008454730]
stable/6.12: [080d7d79406b6183619b686d1dba28d223e787f2]
stable/6.6: [b9d91f27dab579550f2fc6f2da6cdf81f169324d]

CVE-2026-143699: bpf: Do not trust the neighbour of tp_btf/neigh_create

stable/6.12 was fixed.

Fixed status
stable/6.12: [9c678dd98cd2d224aecb05ca835423c343b5ae19]

CVE-2026-143700: bpf: Check that a program and a struct_ops map are
for the same struct

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [c64d55039a2b8832d38641277b7d3636516b291d]
stable/6.18: [06f915e350732db9559c2548d1a4c264d47b356c]

CVE-2026-143701: bpf: Reserve cookie and ip in the trampoline for tail calls

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [7c91d0e30e6c4c7e76ae242358b7b57edee2387a]
stable/6.12: [8835464fa2120b3cd1b07f549a71617118836cf5]
stable/6.18: [b3a22dd73525f60eea9fc6f164c143ccbc01b696]
stable/6.6: [36256a8e6d0eb287950c18fbd3b1fa7467e87a90]

CVE-2026-143702: bpf: Compare what a hook tells next to its prototype
at tail calls

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [a667d8319eff03a59b226d06e756be7b2a693928]
stable/6.18: [58914e9dfb9264992001cd3584e693858872d7fd]

CVE-2026-143703: bpf: Check that an extension fits the hook of its target

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [ac05c73c14274aa1f1b8ccfafe086659b9549d8d]
stable/6.12: [5d11a63d5ace318307788aee26086dac5062b0a1]
stable/6.18: [03b47801d34084a88de29dbc17721aeedd956266]
stable/6.6: [ea5aa7e77ba7de3a7144f8ff48f6045029fd9d99]

CVE-2026-143707: net: dsa: felix: fix NULL pointer dereference in
felix_port_enable()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [a1411e79647ed0df17175acdffe27db4e09de8a0]
stable/6.6: [a3e7806e76b88c0c6ae44a786e5c20904a765204]

CVE-2026-143709: bpf: Save irq flags on the stack when freeing a list
head or rb root

stable/6.6 was fixed.

Fixed status
stable/6.6: [e950a229777fb2deb66897d68c07291311b9cf4d]

CVE-2026-143711: tun: bound the NAPI receive queue

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [01e78e7dbbcb03bf7f014bff2c6f5682a6116acf]
stable/6.6: [1fea5d9c7434244e0a702a310d60e5240463b2f9]

CVE-2026-143713: net: bcmasp: avoid refcount drain on probe

stable/6.6 was fixed.

Fixed status
stable/6.6: [60cafae7670c5497318c0e0efdfe905f79622103]

CVE-2026-143715: net: dsa: b53: clear stale state when creating an ARL entry

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [245229d724a7d8c19292f6a314dfcc86674e68b7]
stable/6.12: [aeec68306741479364ff7a1fb7424e0b27460a80]
stable/6.6: [0aa7400db984d56f4afc9ba6a77feda9994c496e]

CVE-2026-143716: x86/efi: Disregard the INITRD and MEMATTR config
tables after kexec

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [5fb8fd1f84b09e2d408554aa8e5c77a0348bcc6e]
stable/6.12: [063f8f67b49b7fe2ad32eebbb86da9d295435db3]
stable/6.6: [50aeb64c4725ae5e96d942cdfd2a6cfbfee87e06]

CVE-2026-143719: btrfs: abort transaction on failure to update inode
after hole punching

stable/6.1 was fixed.

Fixed status
stable/6.1: [cd568af5d0ecdeb24818779efd9c031111bdcb50]

CVE-2026-143720: btrfs: fix double release of space when cloning
compressed inline extent

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [7a3b2919a15f4bb6291a9c10bfdba64b3114456b]
stable/6.12: [80392b1daa134ee695b53883309856785d4cd0ad]
stable/6.6: [bfb6719e23182b036df417ae68dfb783878d00c3]

CVE-2026-143721: btrfs: zstd: fix UAF due to race between putting
workspace and reclaim

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [f550821130887e7d91357a010e8dce26d8c45b53]
stable/6.12: [045ffb6777c53d4b0ad06a43f548ad0165261d93]
stable/6.6: [1cca6d41dc1e4bc487e05f70d2db4ca3eb8e90b8]

CVE-2026-143722: btrfs: fix race between concurrent sync direct IO writes

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [6d5076400fba73ea1671e5adbacfe63c9e6be1de]
stable/6.6: [a7eef48fee1ea4cff7f9c09e57c51dce4ae1262e]

CVE-2026-143723: btrfs: remove devid kobject when deleting a missing device

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [4cc05d5a298e485d16357f0b4aaed9822cbbf7a6]
stable/6.6: [6f5cd7b6c11e8ad1ce3779db6598e1d0402dd4c1]

CVE-2026-143734: tun: complete the zerocopy buffer of packets consumed by XDP

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [68bca8497025ca745c946886802ef792060a5247]
stable/6.6: [7b684a8163cc921c75e893e052c88e82dd634d7e]

CVE-2026-143738: scsi: ufs-mediatek: Use devm_regulator_get() for the
va09 regulator

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [18d78844bf63bff4c350ae828f5cf0472cdf8903]
stable/6.12: [e3abccb1a11bb31b476c81bcf06502ab5624fa9c]
stable/6.18: [12ff87d858f19d8f2cd3d72b6f4a0f7ac323fb6f]
stable/6.6: [4b1e845d8554099821b8259f670f160764d36724]

CVE-2026-143740: eth: fbnic: wait on the correct queues in fbnic_queue_stop()

stable/6.18 was fixed.

Fixed status
stable/6.18: [21d332d6c4a0d8e75c3bf3f7eedd630dbad33be1]

CVE-2026-143743: net: clear skb->mac_len in skb_unset_mac_header()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7b33d82a5e57dcb45d1adec01d180e23c8fb81ff]
stable/6.6: [89a66d8965569a5a24bd12999f1d9c34dd93f67e]

CVE-2026-143745: af_packet: avoid waiting for TPACKET_V3 copies at retirement

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [145dcdbcc298d20985684ad1278fcb17fe75dd43]
stable/6.12: [fa62513640f3def3df363e8cc7d2ad16cfbf570a]
stable/6.6: [03b825185731c8fb4e1dbef7f279f09ea9f72666]

CVE-2026-143752: tcp: initialize ir_rmt_addr and ir_loc_addr in
cookie_v6_check()

stable/6.12 was fixed.

Fixed status
stable/6.12: [91eae947ac71df625cb96128917bcde6ce0404fc]

CVE-2026-143753: net/mlx5e: SHAMPO: Do not merge packets with
different kTLS RX state

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [5e30e42e8bdf2be6661922eed978e7aa3b13fd06]
stable/6.12: [b1d8bf0590800f9da6c25d61caef9639c4f9c009]
stable/6.6: [54391486850ce4be0dada5cf85db42ffeb4bdcc4]

CVE-2026-143759: xsk: reject TX checksum requests that overflow skb->csum_start

stable/6.12 was fixed.

Fixed status
stable/6.12: [958be76fecfe1c6545c9cce3ddabf258178020fd]

CVE-2026-143763: Bluetooth: hci_sync: Fix remaining advertising instance UAFs

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [e486263e4d61657ab64d1b1085e6f8bdf26b3590]
stable/6.12: [f8daf87be9e1f50ca96d0db1fd81356aa2203b57]
stable/6.18: [2ce2a8e44a555d9d1ad3357dab434dd96ced1eae]
stable/6.6: [bd11eb9cd1b737a162bb066ea4b56a858ca09d9e]

CVE-2026-143766: Bluetooth: hci_debugfs: Fix racy toggling of debugfs
controlled flags

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [972ce16eebdb51bc891552113c083232f79baffe]
stable/6.12: [8243b7b052155878a8a68546b4c656d450950d17]
stable/6.6: [22454a0c79446bffbfc62edc86668d47c7eb5745]

CVE-2026-143768: Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()

stable/6.6 was fixed.

Fixed status
stable/6.6: [9c3a879617ce795067f25b964d3e5adede853e7e]

CVE-2026-143775: s390/cert_store: Fix potential use-after-free in
invalidate_keyring_keys()

stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.12: [df0a4a0cd08abce5d3249d5de67e5a0dc05a9755]
stable/6.18: [d68b3d54216628c2d8868b1c384c1191bd81f684]
stable/6.6: [13127200ae6b41be57283a50b85f5c6c9e8b8393]

CVE-2026-143777: Bluetooth: SMP: Serialize link key updates from
smp_notify_keys()

stable/6.1 was fixed.

Fixed status
stable/6.1: [d12b7b3a8ebd5f44d828e3d685db51965f0fa885]

CVE-2026-143779: Bluetooth: hci_sync: Lock the lookup in
hci_disable_ext_adv_instance_sync()

stable/6.6 was fixed.

Fixed status
stable/6.6: [d71c62f9284ecbc1c31e7843327d10ae168b694a]

CVE-2026-143783: Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS

stable/6.1, stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.1: [b7aef561e1dcd3dcaac771e9a74e02be29817a98]
stable/6.12: [367f068a96c0428d8a1b767ae035c841b53460c6]
stable/6.18: [cc00f8c251a70383173716fd079d185df2cfabce]

CVE-2026-143784: Bluetooth: L2CAP: return LE credits from recvmsg
under the conn lock

stable/6.12 was fixed.

Fixed status
stable/6.12: [1aab252c97b57d78109ec131b9710b2baded8b4b]

CVE-2026-143785: scsi: ch: Remove the minor from ch_index_idr after
device_destroy()

stable/6.1 was fixed.

Fixed status
stable/6.1: [32979bd2943ed853bf552e71b505d248b7c2dd08]

CVE-2026-143786: scsi: lpfc: Fix race conditions in ELS retry handling

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [955686c42f2772c7e7fdf3f8abb3500baadd55a9]
stable/6.6: [a21d78ea8c8cd666168c10d2897a7f799bf514d3]

CVE-2026-145909: smb: client: don't replay handle reopens inside SMB2_open()

stable/6.18 was fixed.

Fixed status
stable/6.18: [aa8eb62b2cc07a5708c5b8ddebfa8c170d3b2bb1]

CVE-2026-145915: sched_ext: make DSQ iterator stay drained after NULL

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [195931bc60f61232d2cca73269ae3c8d41315aa5]
stable/6.18: [1cffc7393cd55a2ae5493febe7d4a4ee55598f02]

CVE-2026-145921: gve: Fix race between stats query and queue reconfig

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [fa859c92de6cf39918d1e5c9ac582b6d0ee50753]
stable/6.6: [c91215a6c37a87950ded3c5abdbdfca1caab68cb]

CVE-2026-31579: wireguard: device: use exit_rtnl callback instead of
manual rtnl_lock in pre_exit

stable/6.6 was fixed.

Fixed status
stable/6.6: [2c69ddd6fc1944ae088f35f3b61d24895d9193be]

CVE-2026-45951: bpf: Fix a potential use-after-free of BTF object

stable/6.12 was fixed.

Fixed status
stable/6.12: [48bcedc7b76a361a7f20ed1ad246d2f4fd6677c5]

CVE-2026-46017: mm: fix deferred split queue races during migration

stable/6.18 was fixed.

Fixed status
stable/6.18: [53f7a0590b5567677d92b9d9682743fd1ae5936c]

CVE-2026-68094: sched_ext: Preserve rq tracking across local DSQ dispatch

stable/6.18 was fixed.

Fixed status
stable/6.18: [fb58c63ff1488ee9b387c1e3520dd246de19be46]

CVE-2026-72401: bpf: Fix insn_aux_data leak on verifier err_free_env path

stable/6.18 was fixed.

Fixed status
stable/6.18: [8aa6018dc1442aa9b0bc40532806e7d0b96f7e50]

CVE-2026-74702: vhost-scsi: reject feature changes after endpoint

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [c9ea99ccb8fbea9326acd81243c8a47e88b60b67]
stable/6.6: [87f6c38e2038fae523f7cca3e46820a2cdcc084b]

CVE-2026-80839: batman-adv: reject unrepresentable multicast TVLV offsets

stable/6.6 was fixed.

Fixed status
stable/6.6: [16be66dd85aca81fce1b7850c47a9435c145abe8]

CVE-2026-89518: sched_ext: Fix this_rq() assumptions in dispatch kfuncs

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [c35559fda7efc59a690fd7ba9ed565ac232b27ab]
stable/6.18: [9e584e651aa8285270fe828ed13ee9abdee8cba9]

CVE-2026-89692: nfsd: clear CALLBACK_RUNNING on failed delegation recall queue

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [0cf7905c3cccb2edf313764804c2ae4f2721bdc2]
stable/6.6: [73a4f27cf4385cbbe72de2ec970a3a28a3b1afd5]

CVE-2026-89708: nfsd: RCU-protect cl_cb_session to fix use-after-free
on session teardown

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [3d0da9be72bca6f538bd1e53c95fb9c24afa4831]
stable/6.6: [bc330e83739cac94292926a34f0b55dd1f4df7b7]

CVE-2026-89805: drm/pagemap: Fix folio allocation fallback and use-after-put

stable/6.18 was fixed.

Fixed status
stable/6.18: [1f0e81e2a1c632cdcb27a7cf9d6741df9eb1c801]

CVE-2026-90059: net: stmmac: restore NET_IP_ALIGN in the RX DMA offset

stable/6.12 was fixed.

Fixed status
stable/6.12: [2729c87b9b3d3263565a2cdbda1342002de6ad26]

CVE-2026-93216: mm/page_owner: use memcg_data snapshot to avoid TOCTOU
in print_page_owner_memcg()

stable/6.18 was fixed.

Fixed status
stable/6.18: [f139cec7224497b78bb1df20704ba7a62b4ea8f7]

CVE-2026-98364: xfrm: hold net_device reference under RCU in bundle creation

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [1c3a69c734bda388f4006f1c7129d3ac9ac6c7d8]
stable/6.12: [27b7bb5e12019a6931f512d1b6b165473294313c]
stable/6.6: [db4f1ea3b5e7211ed311099d21a1336c08cb54a5]

CVE-2026-98376: bpf: Use array_map_meta_equal for percpu array inner
map replacement

stable/6.18 was fixed.

Fixed status
stable/6.18: [babcfa733e53c39808d429e0ad81b6df6c5f427b]

CVE-2026-98571: net: stmmac: clear stale buf->page after recycling on
skb build failure

stable/6.12 was fixed.

Fixed status
stable/6.12: [cec7c9942c5f642e93190c6114d53484963d50d9]

CVE-2026-98747: serial: core: fix NULL pointer dereference in
serial_core_unregister_port()

stable/6.18 was fixed.

Fixed status
stable/6.18: [e480e82d549c6dff0b7e1b17341ff0ec3ce1c100]

CVE-2026-98966: bonding: fix the program leak when XDP is replaced

stable/6.18 was fixed.

Fixed status
stable/6.18: [05f220249e1f0c534a35360f807d512374652745]

CVE-2026-99381: smb: client: reject short or out-of-range FIND
response parameters

stable/6.18 was fixed.

Fixed status
stable/6.18: [2cf23e25a9bd60d39608a369b917d79c19ad31cf]

CVE-2026-99522: RDMA/irdma: avoid use-after-free in icrdma_remove

stable/6.12 was fixed.

Fixed status
stable/6.12: [850bfbad8aee6eabea9aadf88aea59824dbc570f]


Regards,
-- 
Masami Ichikawa
Cybertrust Japan Co., Ltd.

Email :masami.ichikawa@cybertrust.co.jp
          :masami.ichikawa@miraclelinux.com
