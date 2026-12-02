Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.553.1796250447304820712
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 14:27:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@miraclelinux-com.20260707.gappssmtp.com header.s=20260707 header.b=ds0Tk3Rn;
 spf=pass (domain: miraclelinux.com, ip: 209.85.128.182, mailfrom: masami.ichikawa@miraclelinux.com)
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b2d14968c9so132868877b3.0
        for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 14:27:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796250446; cv=none;
        d=google.com; s=arc-20260327;
        b=f9EtcjoAhrJfyKdu818ONndlG6/hQRQvg26Y5kIhTOp0plwRHB9hmql4slWfXhXjbH
         eY3KOCaxCS4Nhm6JIXYUqXRJiXDPA/Bfvw9NoHff7t4wXfPCGfrpqOzDj88tScL2lnWl
         XkvYn4dz3GG0wJMteJck3h/bDeHw3WjrMekhDvT9DXVNxf/wXJVV3x8XDFRexpAqdZeo
         pFR2Lsl4SeGh+TVTI5Rr8rixueUWfavO0VWTF0tWyM+maq7/U1hd59TlF2dptfcD/7Tf
         +Uldr1C6bTD9lRF6zOc4+Ns3dzTtrOLuHONxQFjv5BOVPmIHPoyeivZeyRRueWiqXifx
         xssw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qafpRCY1+/JFUFvWG1/VJeNxXMgMenA1lJGCMrllgwE=;
        fh=pMdhRv1kyG5MNR0BUSVIPLHum9zPZW2mYB9oYwYp5mc=;
        b=kXsHt55J9uRnOXZ+XH5QipJf92/6P2HEeep2VZ5l9xTdvC3XdeOTd486WYYSNofOL5
         b6yebqpataaqB9L4i8rjKfSJ5EgVzLDcM9Z5Hlg4B+IZz6S0CyzW+jwceE3NbQa0brgu
         avbN9Kpqr3qBTvS1l8fV9O7Fg1Au30id7JBU3cp11fHBfoXMbKLYeokmJk/queqR3stv
         7o6dBiRM9HFVpsY7bXYCmKL5oJK4zPUjWqTs8TcL0HEgMAGIfutPuPy5tWZfFgJUeUZh
         0gQP4GLGiov+Xsol0kWSNKVz8J3AMM3D3IxZIexsFqiZPWFWv4gSsLuIOWXhH68/uD1K
         UZzA==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=miraclelinux-com.20260707.gappssmtp.com; s=20260707; t=1796250446; x=1796855246; darn=lists.cip-project.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qafpRCY1+/JFUFvWG1/VJeNxXMgMenA1lJGCMrllgwE=;
        b=ds0Tk3RnNeTtt7bcPz6NG2N56eO56MGhtgxn9gNattJpr2/nHMCM0xrPj1k9lmOhdX
         8V90jQzKjx+CdpYoYqOs9THW6UP/zUWWGXP9FharFUtpvoRP28xFFq6NLIcCgtaRsbr4
         sltfr6DmgicexxmNHWdszCQ9P4lGQSzmKoC5mCD1SnCwfJEdNcCkyWGfNZFc9C7Hndy2
         2Z4+M+Vl5LQ4yUbrlxiWTdgXLQG9cMY9DvIutK788Le4OQmKMskaht2eqQssIpo8RjDD
         0HU+P6rCf1oafWdlPTKT/CK8saArws+bWZBa0TuDq+pURCjPx+CctFQAoRA/RGy0tfhF
         FGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250446; x=1796855246;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qafpRCY1+/JFUFvWG1/VJeNxXMgMenA1lJGCMrllgwE=;
        b=oaiBScB8TJqdfGNBzIfBWbwcTdvvJB5wIlYeXeBM40UjoXnJpf6MTzQzE6EZVP3CO6
         z0brY6xEJuyIhJkjA2oTdrvNz1JmQopbRhnqZfz9ESDT9MbilCYUfEIqrjwjlyDSTdjq
         5T5Ik5IZJ7pM39me1am8vFkfBW9iWrcxvtQ3gZjTSKhofIg08Age+8T2YcrN7vpAsvBm
         6k0Lgd9x+UlzkBCNqSCBX7Dtb3NM71E+qFSfSsRr5kaPnr3fiG5acVqeSt9ZedE2YkTY
         EdpOvshqL6cY/3BeGiMAUxABidf+72s1aNcFHYTu053MUv0eRLyBsIiGEuR9iKsLNdhp
         2yrA==
X-Gm-Message-State: APuU4Z/KA62gBd0fM26F4tXhY3zmyQwCNlcGEj3UFbxddoy/6Mg4B1M0
	mwL40K9jbwP+cgAJmu+7CgB4eTY649hYFBK+Hfbq2Nu69DUMe5U8ze6M6XqaRXj3XvGdoQOwE4/
	DFg/LFqb94RDE3gXoPnc9cf2mm9YOWC8WWB1PJz3nDchfgtni47iBiqyv/Q==
X-Gm-Gg: AZFdTZdnoulPPKTYc9bKjQwzgsjZ2c1yhxwWvAG/puZx9TmMuaoPfiaLcC/QNmVdlrF
	JjeU070zIsN5Yc0K8CpIzw0y6n9OAOhPQSiLcVAKcqzeUcEsmxb3sh9XRT3epuJO5tjw/6w5Smu
	CNnLKec5agC0nmwAYgX7Q4JctiHR4VleyBJ7K6Y8Ix+X/JvBBIbLv3A1KopA9S7Os+v0pUgATgN
	KxLijQk2ZyyPv+vze6eWqDAxK7QUjaenFw5vJoB7xA1aVS0gxo7e//gVqQNCrkngZIK+leunHTp
	QyKnR/Xg8hfVROWVKDpgqd+7AQiN+udosqgOqhEaqBrtc6T6FhNCg2+U1vipermg5U41rEoIIvm
	rha0PgiBhDKLvQx/wNx9Y9PLjTtwwOCiae9NytKUrps1OIyb/13VXAKZTbeRp1kINgNa9b9q8mM
	YVDl5MegVh
X-Received: by 2002:a05:690c:7409:b0:8b4:d9d3:5740 with SMTP id
 00721157ae682-8b52032cb00mr145972667b3.4.1796250440961; Wed, 02 Dec 2026
 14:27:20 -0800 (PST)
MIME-Version: 1.0
From: Masami Ichikawa <masami.ichikawa@miraclelinux.com>
Date: Thu, 3 Dec 2026 07:26:43 +0900
X-Gm-Features: Aa3M54rL14mBaYqq6gAu2G2nJwstzc_DkxSgzg4jYMGNgPvZcS_z44YbRM4-8DY
Message-ID: <CAODzB9o3-FNB8fbw-DhwTDNCpjPD5q3kF--wkYz-=1QWo2ScYg@mail.gmail.com>
Subject: [kernel-cve-report] New CVE entries this week
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 22:27:37 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25286

Hi!

It's this week's CVE report.

This week reported 1261 new CVEs and 27 updated CVEs.

* New CVEs
CVE-2026-100002: ntfs: fail the mount when $MFT needs its own extent records

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100002

Introduced by commit b041ca5 ("ntfs: update iomap and address space
operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5562eaecdaf9deb3f750441c95a5f2c440b3293b]
stable/7.3: [ccdb67f6bd08242bf98002db6a98e2efc7228ff3]

CVE-2026-100003: ntfs: do not map an unmappable runlist fragment as a hole

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100003

Introduced by commit 495e90f ("ntfs: update attrib operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2b451a65658fb44017480be8818ab93e9115b420]
stable/7.3: [7721a5eacab2fbf677ae03b2bd5cc2f355064556]

CVE-2026-100004: ntfs: validate attribute-list sizes before allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100004

Introduced by commit af0db57 ("ntfs: update inode operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca43660672050337f4b845e36f732e3af1e308ca]
stable/7.3: [b5bd03b9ca1db8ee5cb1ff1119dc291b2264490d]

CVE-2026-100005: ntfs: include the final partial cluster in sync writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100005

Introduced by commit b1d732e ("ntfs: repack $MFT/$ATTRIBUTE LIST") in v7.3-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa5489ebc8bc7c663311b0f35943fe7edd0dfe56]
stable/7.3: [bc3c7da859f215868a42def63bfc605a982a3076]

CVE-2026-100006: ntfs: fail remount on sync errors and keep the dirty
bit on SB_FORCE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100006

According to the .vulnerable file, this bug was introduced by commit
47503f9 in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [17a1edda75fd371f36085b1568e0b70baff99969]
stable/7.3: [a3ac83cb22988f812f7b695728c1e09bbb401a44]

CVE-2026-100007: ntfs: persist the dirty state after the final
put_super() commits

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100007

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d0e57ea8e37db3e32d1b1b7fa4f3c7a94ff8e56]
stable/7.3: [05cedea3e1d982dd84c4a5b43e59f74088e2e51d]

CVE-2026-100008: ntfs: sync the volume dirty bit with the recorded error state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100008

According to the .vulnerable file, this bug was introduced by commit
6251f0b in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [521978c4f4441953d67297286e5804485ae05698]
stable/7.3: [2254d06b1795e0ca1ed977bd604d5c5e633937d9]

CVE-2026-100009: ntfs: set the volume dirty bit unconditionally on
metadata changes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100009

According to the .vulnerable file, this bug was introduced by commit
af0db57 in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [55af94ca0ee3512c08d12ffbbb948229da4e1565]
stable/7.3: [6d39bee71241792d4d3130f80916b8160bf5d010]

CVE-2026-100010: ntfs: fix volume flag update races

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100010

According to the .vulnerable file, this bug was introduced by commit
6251f0b in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [56a64ee0f99d4ca1756cf743f951c110d39401e5]
stable/7.3: [a3f524d243100c952a44fdcd1382916609b49b03]

CVE-2026-100011: ntfs: avoid truncate and writeback deadlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100011

Introduced by commit 4e646ec ("ntfs: drop stale page-cache when
shrinking a non-resident attr") in v7.2-rc6.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fca746064d56329cd81b4f2b1961a3b928c3fe5a]
stable/7.3: [e24ee790c71ed74422a851dfb5962098d1d705c6]

CVE-2026-100012: ntfs: wait for attribute folio writeback before update

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100012

Introduced by commit 115380f ("ntfs: update mft operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [418452b43d722b3c1e9a711c9f49f3dbe2afaf34]
stable/7.3: [e867437ea95f1af5d0fafafeeaa455aa763bc419]

CVE-2026-100013: ntfs: write MFT records through containing I/O units

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100013

Introduced by commit 115380f ("ntfs: update mft operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4437d9d787185520c4798a942de9b5ef986d2141]
stable/7.3: [121ab44b9deeb2c810b94b51459f3cf7bde9b819]

CVE-2026-100014: ntfs: read MFT writeback bounds under size_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100014

Introduced by commit 115380f ("ntfs: update mft operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50ed298b6a4be68cac85801d21a5e25555f64668]
stable/7.3: [aaecfeddac072f1ad156f9268ce23153bb17705c]

CVE-2026-100015: l2tp: snapshot sequencing state when building transmit headers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100015

Introduced by commit 3557baa ("[L2TP]: PPP over L2TP driver core") in
v2.6.23-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d06ae66516e1aaf023808912af6292aef09d46c3]
stable/5.10: [be698ca27c77f831b8ac59cfb55d290cb5907033]
stable/5.15: [0ed9402cb206eb5ed6e8529ab95352d8ee8b853b]
stable/6.1: [d9435103655e01a41d6398375d750af32c9dd46b]
stable/6.12: [602b40d65db6c77e2dc095697087f0ad3ba440c1]
stable/6.18: [db15f8541e9d968a06d1d5e500ac501dea93781b]
stable/6.6: [56df5e2ffc79a24842c6ee2b690e9806f303e68d]
stable/7.3: [69effda293ebbffe2a19fef3b2b0ba12ac55694c]

CVE-2026-100016: ALSA: compress: reject buffer geometry change on
gapless next_track

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100016

According to the .vulnerable file, this bug was introduced by commit
7ea9ee0 in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82da1acad6fd60b6072dd5f3383e6a55efdd2ac7]
stable/6.12: [04bb6a7e76313046a3f5bd05862f9ab4ac2b503e]
stable/6.18: [bda1fb7c15d9c7a293cc974d0325125ec577992a]
stable/6.6: [6233b4879c0a71b00791f57964bc1fd2623309c1]
stable/7.3: [eadf0118ab295a5a2556388f13df6bec1615e556]

CVE-2026-100017: net: gro: don't chain linear parts larger than
gso_size into frag_list

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100017

Introduced by commit 5eddb24 ("gro: add support of (hw)gro packets to
gro stack") in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [679f6929a66db9f5a6611dad37545fbd705962d5]
stable/6.1: [2cbbd34e0e56d294f6195915501436bf3ab9ea84]
stable/6.12: [4463a1e19c7f12fde46e5570ed4c016701001565]
stable/6.18: [d43792f4263a309705d495bec65496b802cb40e7]
stable/6.6: [3d449cd11ddee7bfc0bfa72374bf02d00987530a]
stable/7.3: [15257bdfbdc25cad12674aa3f56cf19e963ecf11]

CVE-2026-100018: netdevsim: reject cls_bpf programs bound to another device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100018

Introduced by commit 31d3ad8 ("netdevsim: add bpf offload support") in
v4.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5820ca58b409402505b9e904d1ded4908e0b6b81]
stable/5.10: [40a0adc98895d09b42d9bb9f835f6dff2f33c4e3]
stable/5.15: [dcc30b18a028cce7679cbcbb49c72921f8f5d52a]
stable/6.1: [349f1e431d03a97e9bd160429fd0fe0a67a063b0]
stable/6.12: [16ec59a2a59a1beda422c24f33bba5b09ac1a36c]
stable/6.18: [c59b5fcbc7b777bcf89a976af57f52a95ba42b6f]
stable/6.6: [6f5e04e73f60e122b1a9ff20256a74617f8954dc]
stable/7.3: [6b48deba1968a573eba8a26981c8431366779518]

CVE-2026-100019: cgroup: fix cgroup.kill for exited thread group leader

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100019

Introduced by commit 661ee62 ("cgroup: introduce cgroup.kill") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da13e0e72a7329c95642c44b2d03d194ab071e04]
stable/5.15: [c43994bf3b82d13f579b559af00eb5daf9be5be4]
stable/6.1: [c40e6b37041142c4d4e3fcfd9f2d7194374125e8]
stable/6.12: [a5d11d0fd70ec90c8a45e447099331b1f26bf043]
stable/6.18: [dba86614860210064742fa38ae2db0c9030dba27]
stable/6.6: [487ff40b919bb75f3cb5bf34cedc4d5c94295b4f]
stable/7.3: [d148bc1f49ac73ca9ad75cd44bbf71f9806cf635]

CVE-2026-100020: sched_ext: Reset runnable_at when a task leaves its scheduler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100020

Introduced by commit 8a010b8 ("sched_ext: Implement runnable task
stall watchdog") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [993e8fbfecbbf284b9644c6f10741b28fb914094]
stable/6.12: [9620287d0b8526a4cda8d8f7e56d904cabd3cd8d]
stable/6.18: [f8ecabfe21d42d94169e9e92b538ad8139ce94a1]
stable/7.3: [73f7fd0f75dd9f37063377a29a6f33250e921dd7]

CVE-2026-100021: Input: always accept EV_SYN in input_event()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100021

Introduced by commit 0cd5877 ("Input: preallocate memory to hold event
values") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1d13bfdb9c75c2885d10332174a887349eb0b51]
stable/6.12: [ff61f9a59e2dfc4e671ea6907c8114762652ee93]
stable/6.18: [8803593347710323494c1bbeefe2f0781cee7950]
stable/7.3: [523b2387d7869b277fba5e15987a199f4df0d602]

CVE-2026-100022: rtc: pcf8563: pass the driver data to the alarm
interrupt handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100022

Introduced by commit 00f1bb9 ("rtc: pcf8563: Switch to regmap") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5831f5fef10030c175e585d51b0e793dc6fef6ab]
stable/6.18: [5cc7fddfce17f86c9267eda1109efba234a156e5]
stable/7.3: [f711f8f5af0bede8881c85220cacde601774af4e]

CVE-2026-100023: f2fs: flush SIT journal during filesystem resize

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100023

Introduced by commit 04f0b2e ("f2fs: ioctl for removing a range from
F2FS") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a6ede405455106bf42164ec96fd84008c5aabdd9]
stable/5.10: [032933049312b7bd8adaef8c1ea621f1ed3522b4]
stable/5.15: [8e39b0b84a8ff6dd7b0952cda3e3abc37c73df70]
stable/6.1: [c98e405a5621863663b718bfdb982ed08f356ed6]
stable/6.12: [5beff8567fdb1a3ff6e1c34c07901e0a52464ed3]
stable/6.18: [9738228aeaf27ed26b9815b79dde9574e124148d]
stable/6.6: [8ec81bc7a843ddbb397c374cb41ce2704e25c126]
stable/7.3: [01632055d9671ee367f28c518be32b91df7e5b05]

CVE-2026-100024: bnxt_en: don't leave an XDP program installed when
the open fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100024

Introduced by commit c6d30e8 ("bnxt_en: Add basic XDP support.") in v4.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [78731b46967e3e7102b5cd5062bef185f3404b5c]
stable/5.10: [4d3b1a25c3d075a844c3f62171ca4e6d839bf0b0]
stable/5.15: [7aef64156a6b78cdf6a1dc2b73a709f173c0cc1c]
stable/6.1: [c6669e9d4d2eb4540d0749db4707c06d4b770237]
stable/6.12: [cefdb9e57ac0067918c8c9f8424f495304766a82]
stable/6.18: [90d4cad8854fb79d6a5e1860f75f8dfab032fc9b]
stable/6.6: [1cf920ef0ba00bf754cd7aca4d67965a344300fd]
stable/7.3: [04ffad0d08eb55c6b2d458c861d9f912444ebbfd]

CVE-2026-100025: hwmon: (gigabyte_waterforce) reject short input reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100025

Introduced by commit 42ac68e ("hwmon: Add driver for Gigabyte AORUS
Waterforce AIO coolers") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [400be69515c327ced60082b27ede902a8d93cbdb]
stable/6.12: [5d66830abd770fde5a5a7c2a75d1b1230c8d8793]
stable/6.18: [e1db6d1f020ea94f16c3f6149a7c9d4ebcb9fb02]
stable/7.3: [92cd44de2d261356dfcf5988a77fa8e766c7d777]

CVE-2026-100026: netfilter: nf_reject: initialize IPCB at inet ingress

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100026

Introduced by commit 117ca1f ("netfilter: nft_reject_inet: allow to
use reject from inet ingress") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [73a73d442f9986353fe284bd1b504d0313d0f153]
stable/5.10: [f632c1de908d7a1fbb38eb03d2d6e1d66acf67f3]
stable/5.15: [1510864608ef10479b668d8ab25d1b304e3cc655]
stable/6.1: [67b669e40106676dd86b694ab5a91851f3aac892]
stable/6.12: [a042722d9f6a3c21599cba1e5d7a24e61a90439b]
stable/6.18: [306a7db6aaa192e6ff1bd235bae4613d855af87f]
stable/6.6: [bbc829f4f9886218f1c42672a36f3ddd7dc78fdd]
stable/7.3: [b5ed456d3b474204e3152b36abe2e8035025f026]

CVE-2026-100027: lib/buildid: reject file offsets that do not fit in pgoff_t

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100027

Introduced by commit de3ec36 ("lib/buildid: add single folio-based
file reader abstraction") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0007654a7bf13ef2a19afd398bbc6507087f19fd]
stable/6.12: [3e385811176cd7968b0ad687a4118e90632018f4]
stable/6.18: [78b8738d6656acec8a0d812bf826a9a412f16971]
stable/7.3: [34bd3e5f44a327e15c1a6513bae8267bda19b43f]

CVE-2026-100028: hwmon: (corsair-cpro) Make wait_input_report_lock IRQ safe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100028

Introduced by commit d02abd5 ("hwmon: (corsair-cpro) Protect
ccp->wait_input_report with a spinlock") in v6.9.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/5.10 stable/5.15
stable/6.1 stable/6.6

Fixed status
mainline: [e4fdc82f55cf0e3d5df5c88278da5baa76a109d1]
stable/5.10: [1e627fc2354771ebe5193ba44d3e988e15b33502]
stable/5.15: [7ecbad169fc16814458b2bae20f150ca436fc965]
stable/6.1: [2a6ca31b18b67749b90abc1c16aae88a4801d723]
stable/6.12: [c20e2c5505e8c39e889f6a9c34fd4a97a6851d7c]
stable/6.18: [2affbfaa1db576a7612ae11d5ca8b97f8fd30bdd]
stable/6.6: [8f01928d0bee1f9e42fc7db420fa4df4a7e25edb]
stable/7.3: [11e2624fff7a12c82d48679d64d560729c342172]

CVE-2026-100029: hwmon: (sht4x) Fix jiffies wraparound in heater-ready check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100029

Introduced by commit 0eed6fc ("hwmon: (sht4x): add heater support") in
v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce3ff350c4a3b9466bd67bfe2adb2e3bea732b9e]
stable/6.18: [580203eaebaa611f43c07793c77c9c97df9d4a72]
stable/7.3: [979ebd599c5ce68066baa30601596220b85dce58]

CVE-2026-100030: spi: ch341: handle transfers without a TX or RX buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100030

Introduced by commit 8846739 ("spi: add ch341a usb2spi driver") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [84182c48999f856c3865e4a537c244f9569c9f6c]
stable/6.12: [2481f9585c843728cffe5d75d0104552e834f0d1]
stable/6.18: [90cc16ecf4a70aad6f8b3ea5af8ec38064b03428]
stable/7.3: [f1e1d3a1014aee93bc33e8cb4994123684f1cf38]

CVE-2026-100031: RDMA/uverbs: Fix uobject leak in DMABUF release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100031

Introduced by commit 0ac6f40 ("RDMA/uverbs: Add DMABUF object type and
operations") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4a953ee228f5544a3e5515eed88bf09d1a5adb94]
stable/7.3: [28435e18a0dc1316e7b4bd702bfe10457f729c8e]

CVE-2026-100032: alpha: do not skip TLB shootdown IPIs for kthread-borrowed mms

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100032

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fe221b7b2d3ecd042dd391f74ff6a6fdeb7c2038]
stable/6.1: [9bd62e1fd11c6fdc2145b449f067ae73f3b8960c]
stable/6.12: [398aee3dd326d709801c8b530c30cbe6ee7dafb9]
stable/6.18: [1ded6b545bade7167471e2b3f2d4fe0c6489cd6e]
stable/6.6: [5cb3129c30e0b6ea9700ad4911c8a4c842dc285c]
stable/7.3: [643c1e5912592d14de28643f0d30fdef5a85bd23]

CVE-2026-100033: alpha: invalidate the local context in flush_tlb_mm()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100033

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [721bb7a129771f0ff9cef1dd5abfc106ef65feba]
stable/5.10: [def2772f486665f1144ec5aa347b26ac1fbdfc90]
stable/5.15: [9941bdb511b7771f51190a10ae141088f8a9af92]
stable/6.1: [c5ca925c464371b099837aa8ad057f64611ee409]
stable/6.12: [c25050f8e22e1f65e244970c0f641d4413287991]
stable/6.18: [4f2aa02c8865810c9dbeec767e78da9e2bd8ef43]
stable/6.6: [dc61db41a015cbfa38b6446fd37e4d15e1dbdbb2]
stable/7.3: [f763165bb711567c18ede8f3cc20943b37b2b82e]

CVE-2026-100034: alpha: fix the local TLB invalidate in the UP flush_tlb_page()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100034

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c825bf802a7a43fd302c879ef25c975e067a2e94]
stable/5.10: [34fb798415fd96935016ec7a4791d498602dd601]
stable/5.15: [e5f0ff4d4fb84eed8b5c38c59f0b2c6bb45be293]
stable/6.1: [922524930dad8f2bff01af0476fdc078bbd03931]
stable/6.12: [c127e7860409390f4d8fc923eec4c3538b80466d]
stable/6.18: [8002dacea4708c7092ae4b00927b3861de608873]
stable/6.6: [965ff8041405eae02e91d8f164d2599b41898d0d]
stable/7.3: [023d39b78a8864013aedba08d5fa9934c72170d3]

CVE-2026-100035: alpha: fix the local TLB invalidate in flush_tlb_page()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100035

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [32f4dd420d626f96128fcfeea2ab24760b4f21a6]
stable/5.10: [5e5d66a01e9306419a8ee6a50eae96faef7362bf]
stable/5.15: [f41baa3acba2a7c776b01bc71292e74ef4f159a3]
stable/6.1: [6c7a76f34009ed54c23ded11a5c6384d550808e5]
stable/6.12: [3d6546c65188befd9ee3cf65ce7dcf08b5e08610]
stable/6.18: [be818ec671dba143030e5924cb44a768114042ca]
stable/6.6: [b456f8b7c70800e8333c5891065dcb48a48e2732]
stable/7.3: [8f7524673fcd6a8d854f99b9a317481c475100f1]

CVE-2026-100036: alpha: invalidate the local context in flush_tlb_page()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100036

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0db730bf05eb3c10c1fae64b19f6913dce129fc]
stable/5.10: [c772377b6eb98f596a588923be260b40b89bedc2]
stable/5.15: [c93a6fe9de0256d5b1d493a031a8bc9bcbb89e7d]
stable/6.1: [ab0678412cc7ebfcafbc7b958f3afc50a9d2c47f]
stable/6.12: [d67bdaa88078da5ffa8d7b26a42f0d7e9e534934]
stable/6.18: [5aa85f90a825b7eb9d4b6d0dd956d652715fa108]
stable/6.6: [b6304897bfdb383f2f6e9655bf05a041b29bc513]
stable/7.3: [393cdca8e239b50ab2fc237cdbc5adfee14eab0a]

CVE-2026-100037: alpha: only use a targeted tbi() when the target mm
is really current

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100037

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d92845ac5dbc79e4ac4810b33c673f4c1c227e3]
stable/5.10: [503b7e6c86992f437bbb1cdbcb9745bbf32f827c]
stable/5.15: [75ebb4ec43df1c0f01574a905d3824b38ffc5705]
stable/6.1: [167012cac793270c958e8e1e788c33c5bcab87c4]
stable/6.12: [f04da607615b457b6e797f2139fbf05de8f50a56]
stable/6.18: [a26392e2fde8ca95ae4fee99abaa1516c32cab3b]
stable/6.6: [12cfa89da074c1bad9b8941210806db19810b3cb]
stable/7.3: [3726ffa1e710509131c460d415cec71628a2cbb4]

CVE-2026-100038: alpha: run check_mmu_context() from
finish_arch_post_lock_switch()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100038

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [020d2e70b7538b66eee3c3480d2b8921fb182f0c]
stable/5.10: [7405a29356b5f519434f90d04b1d6dd39e9fc858]
stable/5.15: [9928b715e2daaa7fe12e810d213a2b0d8f4db5f0]
stable/6.1: [21c5041e79a4764833e3b66e3efca508af0ddf90]
stable/6.12: [e47f875879259e16a0a16ded3236687b372efbe1]
stable/6.18: [07b4cbae2060778e53e4b102f28b042abf1331c5]
stable/6.6: [79c636dffe63ac63a33145a9281cc7774ecb27d8]
stable/7.3: [1460d772e2f28bf87f49414bc15886a26c15933c]

CVE-2026-100039: alpha: load the MMU context when switch_mm() switches
the current task

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100039

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b8be19d5dc9525a408942e2e8012873199e7455]
stable/6.1: [f46ad7a6fb199acbb70fbcbee74f42368aecbb03]
stable/6.12: [e4223344d89d70ad289494a0e92eef3ef58ccaa1]
stable/6.18: [bc958129a57392adff6f2d374bbb0f32bbf9a5de]
stable/6.6: [c92003e46cd818c339598a77c1bcad5a517f6aa9]
stable/7.3: [1af35afb40a355e5e50678792463509e0405d1a6]

CVE-2026-100040: alpha: handle VM_FAULT_HWPOISON in do_page_fault()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100040

Introduced by commit fc71884 ("mm: userfaultfd: add new UFFDIO_POISON
ioctl") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4bef20bbb9e02568a009efa4d404ce2621289be5]
stable/6.12: [c2ba5464ab93186f62128a6b77e0570f50253b7d]
stable/6.18: [11452dc2e6bb4f42f700eb052dbc700f11b6764f]
stable/6.6: [c97972297b3b086d02de80c44696cac98db86b05]
stable/7.3: [8685a6e72d1f9171e652673fa12c4c413eb1ff02]

CVE-2026-100041: KVM: arm64: vgic-its: Don't map an LPI from more than one event

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100041

Introduced by commit 196b136 ("KVM: arm/arm64: GICv4: Wire
mapping/unmapping of VLPIs in VFIO irq bypass") in v4.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [de81b28f0b83b22163d7d9a9b708d7aa912e0ef7]
stable/5.10: [db94fea3a82f7fd8e6827f2affd4ad40243dcf15]
stable/5.15: [36c278e03b9ed9022529860c8f5a046e7e97be77]
stable/6.1: [cea825f669baf8bce8056c9ec8669c54357e47fc]
stable/6.12: [a3ed074678869ec13796f9302ee2ff2601eccea5]
stable/6.18: [91659e1f13feefc5036ee42ef205a50085f942d2]
stable/6.6: [784e18324c10c283f32ec4cf1a0e26d73da1bf49]
stable/7.3: [5d8167f64801ada091f3275553e394f453d0f1a1]

CVE-2026-100042: ALSA: seq: oss: Skip events until fully initialized

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100042

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [68d4a6ea6cc6091a05836f783bc17d525d266d0b]
stable/5.10: [52a651073a97c80cabc535db4f5f89a11ac1d178]
stable/5.15: [85e77d9438204f1a53e92167a0ac5959934fa89d]
stable/6.1: [446e98dfcd4cda82fa5fa3b9723f008353a0ac13]
stable/6.12: [00b7c7d7a6168ccece7a5bd84331326987ead645]
stable/6.18: [3c4c6b318e7f52fa44a9ae2bfab03b9e9c782be1]
stable/6.6: [a9b7d6f67ef03ce84c4e3e3b97a3a606d017971c]
stable/7.3: [fe221b7537a7be45b71c07e11b2900e774cd03e4]

CVE-2026-100043: ipc, msg: Account msg_msg allocations with
GFP_KERNEL_ACCOUNT again

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100043

Introduced by commit 734bbc1 ("ipc, msg: Use dedicated slab buckets
for alloc_msg()") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c57fbbe42e907fa26c5ffada52d913d4ca5fa66e]
stable/6.12: [9635007b7231d656f5e0b5a047a5575b64307864]
stable/6.18: [ab36779bedcf1d0fcd309976e16f6c203f43bd8f]
stable/7.3: [9aa68be2b1981a7645872bbab6ef6c9e1e0c213e]

CVE-2026-100044: ublk: pin module while release work is pending

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100044

Introduced by commit c5c5eb2 ("ublk: avoid ublk_io_release() called
after ublk char dev is closed") in v6.17-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [afc9cde716b29ce814798d649a95f9128ba42b43]
stable/6.18: [448dba9b2af31f445933a1f3026669619280f20c]
stable/7.3: [20b5467b12954359dd65120cbccb63b4083b9931]

CVE-2026-100045: fuse: fix copy_file_range reply handling race

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100045

Introduced by commit 7a37f55 ("fuse: add COPY_FILE_RANGE_64 that
allows large copies") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bf4ccbaad8bdff8c90fd290ed6135b63f89ee8a7]
stable/6.18: [0e49fbd593ed3c9876d72c0ba481a5e70b3e59b9]
stable/7.3: [0d503ae692491cfeb09050ea5680ea08f0e9fe54]

CVE-2026-100046: virtiofs: validate fixed-output response length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100046

Introduced by commit a62a8ef ("virtio-fs: add virtiofs filesystem") in v5.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5364d081125a34e90851fbb46ecc93f79339ce78]
stable/5.10: [892a5d212afe2e645157272f645e0d6443f226c5]
stable/5.15: [0c16df0169b9781b1c404c2cbf921210f98c14f8]
stable/6.1: [5b6dc6c2fe2013e96fb7d3bb7452db5dd2ef27e7]
stable/6.12: [d187f259ddeb8b9ad4c713b5871c0eb774879002]
stable/6.18: [9aade9e78aa3ba0d083e7304a4db28fc14743fa5]
stable/6.6: [ac87235dd0355ea25ccdd66c21a82db2fc951b16]
stable/7.3: [0602ba498ff402df87f51f779885b8590a1deae9]

CVE-2026-100047: fuse: don't launder folios of a bad inode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100047

Introduced by commit 5d069db ("fuse: fix bad inode") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [01d0f3d294af126f517d92c11e100525537f8be4]
stable/5.10: [d845e4306bcb56cecf47006e12d4a9c2424b76dc]
stable/5.15: [c469b5b6ed441f39073e1a0c5761e85380ca51f1]
stable/6.1: [e5aa194300693af04753fadef575cc78581c051f]
stable/6.12: [386a2e9de329e1590152f6f4628ced700af7e73c]
stable/6.18: [d75a44d360b6410eb89d0029b3eb1eea0571e2f9]
stable/6.6: [ae29ed93288e8aa0e92fb849a52e68abbe9fcf30]
stable/7.3: [5f8b531d751ca2998df4fbabf70855408cee5d01]

CVE-2026-100048: net: bgmac: enable interrupts only after NAPI is ready

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100048

Introduced by commit dd4544f ("bgmac: driver for GBit MAC core on BCMA
bus") in v3.9-rc1.
Introduced by commit f3537b3 ("net: ethernet: bgmac: driver power
manangement") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ac1f6e58cb77bb66b8811f7d98703e0f076a8f65]
stable/5.10: [9b7e91b6378de9e97edc2965aae39e3b15b3c842]
stable/5.15: [1c28fd0d1f6204411ec9423bcbb5ee5e2f4edabb]
stable/6.1: [8bbfb94a096c14ea84c5ff75d69a181e3005896a]
stable/6.12: [14a6feb58d572a27bb440083985ed4aa90f42434]
stable/6.18: [bcbc4a350e3eafd824fb3c7ad17283dc40ebd34a]
stable/6.6: [576b0fe7ad66d242f49e7e3c25c805c0ef967117]
stable/7.3: [f11bd78beaaa8a01c9bf37c3155cf7f6191ab70c]

CVE-2026-100049: RDS/IB: validate receive fragment completions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100049

Introduced by commit 1e23b3e ("RDS/IB: Receive datagrams via IB") in
v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [65cf6863606b0507a7c3bd1711317e4f5d6b8b7e]
stable/5.10: [d968885693074d458d3cac46319bcda9b5c1f8ed]
stable/5.15: [6981ae0240261d1e7fcf7fcd908e60817bf5131f]
stable/6.1: [58c52d9721f717601a6c81873a7cb874ce823697]
stable/6.12: [a677ab813e65019351c45641f6cafbee6e9cb491]
stable/6.18: [4980879032bbc2d63f976f5b7f222105cea20ecb]
stable/6.6: [72f19e8e0ca567c049b12b0e6555bbcd21381f32]
stable/7.3: [c6adad6d0e4daed47728e1e683122833ef476c67]

CVE-2026-100050: ipv6: defrag: orphan skb before queuing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100050

Introduced by commit cf7fbe6 ("bpf: Add socket assign support") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5dfa91a5ec53cfbf907a1fca095ac3ac7a4e94c9]
stable/5.10: [251df6622a1cf010f3a27deed4d7f5c5e7f33895]
stable/5.15: [99119a8957b5572352c6d9f79e77b913d1dbd837]
stable/6.1: [b9909df42e08f743a29be0a4d852df17ecff9cb3]
stable/6.12: [81a43a0e3057804a032e5b7b64e21e742645b788]
stable/6.18: [6f511bbaa33b903b1ca360a8e97eb735e3dad25d]
stable/6.6: [90f2e0e7c21c2c3b6a3d680dd6e2cf9969779e18]
stable/7.3: [230fc648e85bea394e6b7b7e12102308438f82f4]

CVE-2026-100051: rds: fix out-of-bounds conn_path walks via handshake exthdrs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100051

Introduced by commit 840df16 ("rds: reduce memory footprint for RDS
when transport is RDMA") in v4.14-rc1.
Introduced by commit 905dd41 ("RDS: TCP: Track peer's connection
generation number") in v4.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50f2103fce43922b6e562937b2d2fc62089ff7ec]
stable/5.10: [a5c4de68302e695b097f91e7eb86eb709f68d817]
stable/5.15: [328dfc8d1947b12c67eb275558de94c28de9a7c3]
stable/6.1: [67562aea965e0c22f958bd3ab147cfdad30c5958]
stable/6.12: [42c58653fdab4fe10ade9e11d9a232edf488f09b]
stable/6.18: [1054a6a377ea03802edc85f9747cd4f28e3673e5]
stable/6.6: [4139e84bea83104ac1ea7f80314eef6660f41b70]
stable/7.3: [1402ffd54f2f338b91f4f1765b43e33d107892a3]

CVE-2026-100052: net: skbuff: don't BUG() on a bad csum_start in
skb_copy_and_csum_dev()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100052

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [56453199d28f0072a8196fba14b2d702632e2219]
stable/5.10: [f31a1f4c18edba84b61c016f3d68fe5f945b75e2]
stable/5.15: [8c0d59fd1402c989fe6ec1ab3a015b3e2974862d]
stable/6.1: [fbe0784189f28079a23991e1fc385efcaf7beb8a]
stable/6.12: [77ef7f1d47d50501f4730075ede2bad23ca84d03]
stable/6.18: [818fb17d609baf8e9646425c3efea6beba14379b]
stable/6.6: [c59aeb403f6cc4205a9ebb7217e7d3ec62624bf1]
stable/7.3: [5fe6757584ab7fdeeb2bbd3b82120769dcdbacd9]

CVE-2026-100053: ublk: let STOP_DEV cancel the server's commands
before its release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100053

Introduced by commit 85248d6 ("ublk: move ublk_cancel_dev() out of
ub->mutex") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [c8b349f9daf6d88ff21033028167d00e819dafb6]
stable/6.18: [e5d84d6ebec814039f40a0366a7272fd330678d4]
stable/7.3: [301e34ccf9a63705a197904ccc03e9eaaf442a37]

CVE-2026-100054: ublk: mark the batch fetch command cancelable before linking it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100054

Introduced by commit a4d8837 ("ublk: add UBLK_U_IO_FETCH_IO_CMDS for
batch I/O processing") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b59e96011d22e322fbf4d5d1d1124de538c278ed]
stable/7.3: [de0967c9aa6bb63d30e835c79fd935310f30402b]

CVE-2026-100055: ublk: mark the io command cancelable before publishing it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100055

Introduced by commit 216c8f5 ("ublk: replace monitor with cancelable
uring_cmd") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a261f0cacacc022e4fab5b8e38c59f74ce4942e8]
stable/6.12: [f1de3e25aa13a74c6580cb922be3522c51407885]
stable/6.18: [49e950f877abdf49427c252d328727a4fc9e8625]
stable/7.3: [9a735ee97f7f381374cf10e53acc4c97829c8939]

CVE-2026-100056: ublk: keep a canceled FETCH round canceling until the
server is gone

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100056

Introduced by commit 728cbac ("ublk: move device reset into
ublk_ch_release()") in v6.15-rc3.
Introduced by commit 3f38507 ("ublk: fix batch I/O recovery -ENODEV
error") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4c454b5b2634d982caf797fbe477770c3edfc983]
stable/6.18: [f715e4324b821f051dbd2832c6bd974642b803f2]
stable/7.3: [1f866a06b65ec13d37767843d2e991df2dcd1a00]

CVE-2026-100057: net: erspan: set lltx to avoid sch_direct_xmit deadlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100057

Introduced by commit 84e54fe ("gre: introduce native tunnel support
for ERSPAN") in v4.14-rc1.
Introduced by commit 5a963eb ("ip6_gre: Add ERSPAN native tunnel
support") in v4.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2d36ec73836e83175deb467fd494c61006107e5d]
stable/6.12: [2de2d50910c4e18ee4a541844d551bd8b4bcf59d]
stable/6.18: [410afd6edd3ec81bb075d1a3759e3e0667a54e5a]
stable/7.3: [60a8dd118843c329d6142fb72a836f6b3dd25ebf]

CVE-2026-100058: dax: Return errors from dax_core_init()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100058

Introduced by commit 9567da0 ("device-dax: Introduce bus + driver
model") in v5.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4da700e2cadf84a6e858391d5be51d64dcba080f]
stable/5.10: [66baca1a7a7b6538d8ebc9deaf43b5fe23ff2bce]
stable/5.15: [e61f7b0641c6fbd92ae2f4654ad98e301d1fbfcd]
stable/6.1: [ff3cfcbf8e336af110b91e6a1dd421fc21ce65b2]
stable/6.12: [d11e3dc0ea241ad2564444b76c585885fa5636e1]
stable/6.18: [faef48ba428669db18c400e816f66f3446187175]
stable/6.6: [b17bfa02e55dd584f23467d89d346fd93d3f334e]
stable/7.3: [5f5800d075bf4a8fbc0eca136b47373b5bb1b7a9]

CVE-2026-100059: ring-buffer: Take cpus_read_lock() when changing the
subbuf order

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100059

Introduced by commit f9b94da ("ring-buffer: Set new size of the ring
buffer sub page") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [453d0f47b174cac387af48d303c503b84f82212e]
stable/6.12: [0677adb0db3cae7489db0ca6b7556d97a7ac1bfa]
stable/6.18: [2c5a807800b5f3349e16af591c9081a65fb4d23d]
stable/7.3: [04162e64f014b90acc5745b28d194eaf596da168]

CVE-2026-100060: spi: amd: fix len==0 underflow and FIFO overflow

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100060

Introduced by commit bbb336f ("spi: spi-amd: Add AMD SPI controller
driver support") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e2f4edfc061e493fddde16c4bbe1c4f230f41e4a]
stable/6.1: [887f483a5a0fb992854a810f50a2de86b3df6748]
stable/6.12: [51faeca5d332e0cf8b930b760c3536aadd171425]
stable/6.18: [bf56e0e3cd67806a15dfaf637cd941449ca54a49]
stable/6.6: [f1ab07b264cc94625df4b84db2b88f5500669a85]
stable/7.3: [f64e8fccdf73e03a9a42e548a2f894e4c689c5c3]

CVE-2026-100061: spi: bcm-qspi: reject oversized dummy bytes in mspi exec_mem_op

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100061

Introduced by commit 5f195ee ("spi: bcm-qspi: Implement the spi_mem
interface") in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9e44f0df3fff215d9033089e85980048c3ac132a]
stable/5.10: [40bdc484f11538e20636a6ac864fddd013bf353e]
stable/5.15: [4779e14965a5c193c2053cb3e584f281fb478619]
stable/6.1: [8fde99eeb07d1f709e3e78bcccf4c7690f7d8e61]
stable/6.12: [7fdfd92092179b3670c401c9083660d308e7d717]
stable/6.18: [67221e6133a92aeabebb1ec4497234643a7b7745]
stable/6.6: [fc3779e2eb7f74faad522919ff0b9822f8803e5b]
stable/7.3: [25ce0404c9f72295aef347f6c071cf8378f5b679]

CVE-2026-100062: iommupt: Do not allow PTEs to be split when dirty logging

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100062

Introduced by commit 4a00f94 ("iommupt: Add read_and_clear_dirty op")
in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [04bcf84613346b973a8cc0c59238b6b5bc902688]
stable/7.3: [b81d6ed1e542dbe7204138fd0acf502aa8299b02]

CVE-2026-100063: mfd: tps65217: Use devres for IRQ domain and wake teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100063

Introduced by commit 6556bda ("mfd: tps65217: Add support for IRQs")
in v4.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cffd44d2d89524e2dda6adc7b0dd59363be1c8e6]
stable/5.10: [c879c50d4019af0cde5baa2355a20cb96477de20]
stable/5.15: [0159dd82ca05a23f5512632f569635fc51c50897]
stable/6.1: [3085eccfdab176c4b4957b5cb78e61d30580ded2]
stable/6.12: [cf662773b6bc3dd0c2807630d153e0b9332fa21e]
stable/6.18: [42e39e25b62e2d0b63e8cf0426b720b486353ecc]
stable/6.6: [bbf6326db27f400d59c673b61bcdfec0789af437]
stable/7.3: [9be904fdb42eec5cde37587958f585e76be6f487]

CVE-2026-100064: KVM: arm64: Turn vcpu->arch.pause into a counter

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100064

Introduced by commit 3b92830 ("KVM: arm/arm64: implement
kvm_arm_[halt,resume]_guest") in v4.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e64309198eda29415a95113def92aa40196cd422]
stable/5.10: [2e86fbc88a34d93081ec749be557c0c25fc8be29]
stable/5.15: [55343e8e8af6cfc37c8b2b37147f11b333427d93]
stable/6.1: [28591ca55193d81a1bfb5af8d62b44e81c82a8e5]
stable/6.12: [872d4852c71bd605bcaf1c38501485777419ef92]
stable/6.18: [a2045078fe85918054462348c3e3ee9d628a125b]
stable/6.6: [e88af15b7fe07ed60b3acda1a7894ddeca9e482c]
stable/7.3: [ce46af845eb296dbc9f451376932d026587c3eaf]

CVE-2026-100065: KVM: arm64: Move IN_GUEST_MODE ahead of state being loaded

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100065

According to the .vulnerable file, this bug was introduced by commit
1a89dd9 in v3.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22b6557ad05bf05c73246f62c19af3e04017270e]
stable/5.10: [26bc56b6558489891549b7a5c2a51fbfd102dc70]
stable/5.15: [ad3402197df6da2241a581b822329d3c98905e62]
stable/6.1: [d04412a2387fe5ea9e8f73c864487bde0a35bf91]
stable/6.12: [1df93e75cd401254d291fd47e5a1b14e1bb0fd01]
stable/6.18: [cbf52d6ce1d9861b15adc8a5aca90791361c6415]
stable/6.6: [f8f2aa545c0273800fa24bfdab33684d0f1fadeb]
stable/7.3: [38f27e0f70f8676ab1ed05c89de61c7d0cdcf52a]

CVE-2026-100066: KVM: arm64: Move OUTSIDE_GUEST_MODE publication past
context being saved

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100066

According to the .vulnerable file, this bug was introduced by commit
1a89dd9 in v3.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1d4ce2901f1e25b06d447c0b02d105d6dd3550d8]
stable/5.15: [1c8c633033bd2bd162daec5c7c5be4247ee0fe11]
stable/6.1: [2822c4df4ca2836994e1f1dd4189cb1447f0d9f3]
stable/6.12: [6a01c65cdde47fe5a1906e3b7868a478cb823199]
stable/6.18: [4c5b129a54498f18d9171e58dbc15e4800387274]
stable/6.6: [0a9eae2b650037f7b77cf8dcb712a2f1c487e8b1]
stable/7.3: [da4d9aecba3ce30f3e5b1ff26fc905d2c819a754]

CVE-2026-100067: iommufd: Keep dmabuf PFNs MMIO when filling another domain

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100067

Introduced by commit 74014a4 ("iommufd: Have pfn_reader process DMABUF
iopt_pages") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [769f2cd9226c96619d77fa16af84de74cae41b6b]
stable/7.3: [41a4026054ceed3539efa18e92cf6ac6282d5c7b]

CVE-2026-100068: ARM: 9523/1: topology: allocate the cacheinfo early
on the boot CPU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100068

Introduced by commit a9ff944 ("ARM: 9433/2: implement cacheinfo
support") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2d4234f99900403842b2c031fefb4c5816ac4df8]
stable/6.18: [9d71a347dcee1652e15b8ff66e4652ae26a9a53e]
stable/7.3: [2c5e9d8f59b7b3e72a3c967feea8da867f2d399a]

CVE-2026-100069: ARM: 9491/1: alignment: restore uaccess state on
emulation fault

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100069

Introduced by commit 274e91b ("ARM: alignment: fix alignment handling
for uaccess changes") in v4.3-rc3.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [80dafbcb705cead6d25cb821cf29c47da8860c8c]
stable/5.10: [69e837526d62c738290d624c79c8ee11cd4d8459]
stable/5.15: [30b6f208dca0dc55bfdf160dca7555507470df55]
stable/6.1: [44d29cd88e81ac4a972913dc660bc93671574a2f]
stable/6.12: [5928e61bc92140d235fe531b5d9554397b90bd84]
stable/6.18: [06d167658ab538cfc9653fda92405b651e1c095c]
stable/6.6: [00ff2aeae91f74559a5464a0ae26b4b3fc2f8e54]
stable/7.3: [20b0685790775cd5152288405226bc8282a5f756]

CVE-2026-100083: spi: cadence-xspi: fix stack buffer overflow in the
Marvell b0 path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100083

Introduced by commit 5cb7651 ("Marvell HW overlay support for Cadence
xSPI") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ef9690269999ddf9b204731baca1bd6b7aea1aa7]
stable/6.12: [8e19b4b77d279d7b9e3a0c543b6f54a03ce4521a]
stable/6.18: [874ed54f09c608e0e1bb3704ab05cd60949c13d2]
stable/7.3: [6dd268f4d8f36cc20da6ce81408c5ddd046cd849]

CVE-2026-100084: nvme: make the DH-HMAC-CHAP secret attributes
readable by root only

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100084

Introduced by commit f50fff7 ("nvme: implement In-Band
authentication") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bbca7c312ab25efd0024eb87545c51a76ab2ea39]
stable/6.1: [27e435a96478ed724bffbbbeab7dea541f4253af]
stable/6.12: [7b889c448fa5777bdc10f2bcf72a4b1d6caa3ed9]
stable/6.18: [1927f66f8ca6fbf1ff06e7af1dd5098e2ae69e43]
stable/6.6: [dc4486e79b8fb1376b3deb078acd04152c06d1b2]
stable/7.3: [d13aa384a56ed261d9ffa713e4e7a3085a0deac4]

CVE-2026-100085: serial: 8250_omap: set priv->line before enabling the IRQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100085

Introduced by commit fef4f60 ("serial: 8250: omap: Fix life cycle
issues for interrupt handlers") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8276a44f0a0b68c07b2331cc0058036ac4c4190d]
stable/6.18: [0517d5fa233b15ff6c355ce5f47ec01b70906ec8]
stable/7.3: [3a58b317d7f38484339391050a575c423dd255c8]

CVE-2026-100086: platform/x86: hp-bioscfg: NUL-terminate the SPM auth token

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100086

Introduced by commit b2715aa ("platform/x86: hp-bioscfg:
spmobj-attributes") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f2769668959f6411ac69e83080a240f8a8785e05]
stable/6.12: [a270d509427b20af6ae959b971ff135a19611546]
stable/6.18: [c04cd1d0818221f7ee35893fe5524865509b1103]
stable/6.6: [a457586335aff3a56f450bb9664ed86c58342f91]
stable/7.3: [16ca1aac1c3dbfb77633fee2b7fe2c206f332e64]

CVE-2026-100087: platform/x86: hp-bioscfg: fix OOB reads in
hp_get_string_from_buffer()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100087

Introduced by commit a34fc32 ("platform/x86: hp-bioscfg: bioscfg") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [176b38b84ae5e075850b3ebb25f906d66f95a46d]
stable/6.12: [f3236f00b8fbdef61c2fa482e06c8fcc6599002d]
stable/6.18: [e7e97446125b7990055a60fe3584996f7579d75c]
stable/6.6: [b2039a10cf7578f89c3c24fdb7f94252ef471c27]
stable/7.3: [c32fadf0c7b371fc9874f4799e0787a948b94288]

CVE-2026-100088: tmpfs: fix unicode_map leaks in casefold option handling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100088

Introduced by commit 58e55ef ("tmpfs: Add casefold lookup support") in
v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f439d79e8cd19f89e04cbb3b532347edacd72c79]
stable/6.18: [075a08d5160c13571160c56aebaffb0a8ece7f36]
stable/7.3: [543c0f3386e41326f1b1f4a3b52f97bad3663487]

CVE-2026-100089: ocfs2: update xattr count before moving bucket entries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100089

Introduced by commit 2f26f58 ("ocfs2: annotate flexible array members
with __counted_by_le()") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd6920b6f3e5c6402d49e1128d0e53ee1c7c9b55]
stable/7.3: [ff2d64cb1fc1356b9be95d0aa220776edb393cc6]

CVE-2026-100090: lib: decompress_bunzip2: fix integer overflow in
run-length decoding

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100090

Introduced by commit bc22c17 ("bzip2/lzma: library support for gzip,
bzip2 and lzma decompression") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b822ad8d702df0be9fe3f24f71caeb0522d72319]
stable/5.10: [66198c387fde00497da3eaadae8468d7c087d709]
stable/5.15: [ee4e149f40a3fc34cf48d2d6eea066ee6d8c59bc]
stable/6.1: [33ed98d877186d6380db6c043e6c4c1faf84443f]
stable/6.12: [62d46d12a632f354c829da8b1f6718d662597ae0]
stable/6.18: [664ef42230020ddb24cf6e4e791de9e70119ca17]
stable/6.6: [527c459eb4c20cfee7062b19f5cb39bc5ff0545d]
stable/7.3: [f79c63b27cb657f990b29c02b7c0ae67392d1663]

CVE-2026-100091: spi: ljca: validate the response length before copying the data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100091

Introduced by commit caee8e3 ("spi: Add support for Intel LJCA USB SPI
driver") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0fe4573c822c4c9152e2fd5269ab85410c9e458f]
stable/6.12: [35dfe02e19f3b30c2c2711bedd59cdf6046bae0a]
stable/6.18: [3c50eeaf05d5065b0970c1db0c1862a987a6445a]
stable/7.3: [baea448d490090499cc49f35f10a8b8be85ab92f]

CVE-2026-100092: f2fs: fix to use bio_in_atomic() in f2fs_read_end_io()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100092

Introduced by commit 08a7efc ("f2fs: vm_unmap_ram() may be called from
an invalid context") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [a605d5d71a6d280c43c7ede9778dda63fb5c3f22]
stable/6.1: [e08cb38f91a8f7cc4a6f96dfb0c3a4958a2227a6]
stable/6.12: [974a545e94e7b3c101ee1aaa9e0672655c94b598]
stable/6.18: [b7b1a54e3e1ade64a81a44d19e16cb76185d60b0]
stable/6.6: [4dd9b48ee2eb23d524d76cab670090fda5ae7bb7]
stable/7.3: [f0abf244bcbb361b0d00a2ae4606294694c0e424]

CVE-2026-100093: f2fs: disallow mmap write and data-modifying
fallocate on atomic files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100093

Introduced by commit 3db1de0 ("f2fs: change the current atomic write
way") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06dfe4a7eb696d868b196c2a49873142f19bd862]
stable/6.1: [e40ae42d992ebec22e073a19d62555635b96aa1e]
stable/6.12: [8dca8bd7f58137b11d7b6b64b44f7c1cd5ed8817]
stable/6.18: [5e93214d8ccbf8fd0e955faf4f4070df1f4175e8]
stable/6.6: [3c818534db37f5cfe72c19a78a436bddcb13a177]
stable/7.3: [41f17fbbd2199e6cfc6edcbce6f7e33885c1aea8]

CVE-2026-100094: f2fs: fix defragment writeback range truncation on 32-bit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100094

Introduced by commit d323d00 ("f2fs: support file defragment") in v4.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [92154fe28c3701bebf75176dc5522bec62519a8f]
stable/5.15: [465d1f88b83828f969113faef1978fe6da0ca17f]
stable/6.1: [159489fafc3f9a5c8b2c2c4778b93b5b7f4ee4b1]
stable/6.12: [55e004e52af96801577b6c3c4d52a578f369f4b5]
stable/6.18: [16cb21f3f99296c2c93da11158d2c6a3577ba370]
stable/6.6: [c58db6d7e4ac63921940abd6c506621de78fd972]
stable/7.3: [ff39a2d5d66e6cd74f04d40ac36db5952a302271]

CVE-2026-100095: f2fs: check every cur_*_segno[] entry on readonly images

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100095

Introduced by commit a7d9fe3 ("f2fs: support RO feature") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9c4ee79190c8c23a9fb5c07d3bc87eaac514b2bb]
stable/5.15: [8f8ccd227fbbd31d3eb4c2e38fbea77b0e5715a7]
stable/6.1: [ff71b66629d4c770d7d60f24482f29a6969a6688]
stable/6.12: [7d671f85cb844645d65f43283b019f4bbecdde46]
stable/6.18: [7f050459206298020b028243ce3caef3ed9949b6]
stable/6.6: [2e4cd3d492510fe4108233ebbbbb3a46494d69ff]
stable/7.3: [2061dcbb7750a00247eec17eccd6241365f99b7e]

CVE-2026-100096: accel/qaic: Cancel Sahara read data work on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100096

Introduced by commit 7fb19ea ("accel/qaic: Support the new READ_DATA
implementation") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [018e5a021904707b91cecd77e7f759937ec04643]
stable/7.3: [64e80d187ccfc3aecf7c5d405463e7a4abcf566c]

CVE-2026-100097: f2fs: convert inline quota files when turning quota on

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100097

Introduced by commit d7e9a90 ("f2fs: Support Block Size == Page Size")
in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a85e09bd6cc80059b9e0ef5cd1467719aa3129a8]
stable/6.12: [aeeb55044b0af2168c4f5dcd91289f73031efbbd]
stable/6.18: [1f49d6a95e9599430c69efeaaae55f746f1b89d3]
stable/7.3: [e14dbb9eda4a4bd9edc09f26b5edb3f760617c7a]

CVE-2026-100098: nvmet: zns: don't leak stale memory in zone management receive

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100098

Introduced by commit aaf2e04 ("nvmet: add ZBD over ZNS backend
support") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [31b8a6af19b73e6167c4b655cd5e86681bac1c41]
stable/5.15: [df4a9d82bd9b877590af26473bd73b8e69591688]
stable/6.1: [a57cf3f31a93402127373b0eab6dd7908dffac64]
stable/6.12: [e169946cd8d553ff4ac691b2b8e435b0d3b0bf49]
stable/6.18: [124db30f332f644e900cc9d92a9fb4293d63d4f7]
stable/6.6: [c719c47ffbe310a7bf3072bf83793226a7c0ea60]
stable/7.3: [06afe122a65a326e068751bf525f39ac64f68b7b]

CVE-2026-100099: nvme: bound FDP config log reads to the received buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100099

Introduced by commit 30b5f20 ("nvme: register fdp parameters with the
block layer") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3cf6de080d97d0d9641fbdb613d546c0734905dd]
stable/6.18: [88d7fce496e65b6904daa7286c42a735fc7765d8]
stable/7.3: [bd85055ca4cddffb13b638c021f92dd9cb05a8f3]

CVE-2026-100100: nvmet: require authentication before property set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-100100

Introduced by commit c91a201 ("nvmet-auth: authenticate on admin queue
only") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [44512543ff0413031516a02cde67323a55e0f769]
stable/6.18: [b0c652a11e536da6eb133d365bb936b081b6b70f]
stable/7.3: [68f15bd32d74a9836e1dce756ed03b6c4a5899f5]

CVE-2026-138813: nvmet: free the bvec on file namespace range errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138813

Introduced by commit 50a909d ("nvmet: use IOCB_NOWAIT for file-ns
buffered I/O") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9d820d55b3cb4859c7cf42a74dc78f6154f97398]
stable/5.10: [44d71f6d84dcea7ba11874cae075c9fa552829eb]
stable/5.15: [50d4554df460676538753d7c71c79d8a49e19e47]
stable/6.1: [58e624d9cf2c1e6fa4bb0697c771c1783c36c403]
stable/6.12: [1cfc0f64b3fbbfca2169213f63f7811447240a96]
stable/6.18: [ef062530729f0ddc738ac60a7966567836573e67]
stable/6.6: [9c53aff85435e3ba0a8b33d8b2f50ef7464f138c]
stable/7.3: [19c237734e1f83f4fd7fbf29eb817f8f0c831d99]

CVE-2026-138814: nvme-auth: fail when the controller does not
authenticate itself

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138814

Introduced by commit f50fff7 ("nvme: implement In-Band
authentication") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f9e43d924bc74feeb56197de82b2845de2a4b85a]
stable/6.1: [f6f549724abbbd5d9bb5e41c6ea591236149200f]
stable/6.12: [d066d556d1ccb12b07acd4b72537d1a6e9551a43]
stable/6.18: [81b9f59167067b5fbb4f2ae65498194085bbffe3]
stable/6.6: [6377319ad353a406c99eee6d9d70b4692cf07cd4]
stable/7.3: [fba302332547210e81c7d26778bad245de580e8f]

CVE-2026-138815: nvmet: fix preempt of another registrant by the
reservation holder

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138815

Introduced by commit 5a47c20 ("nvmet: support reservation feature") in
v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d9e84d4e19994818b80846bd2abb7b396e4116a9]
stable/6.18: [7a4ee76f0e8f47f5eee3f63d8a3ed20f5c672e6a]
stable/7.3: [53e5b0b2a2be40d09ed2a3e413e3ab9ed60b7cf2]

CVE-2026-138816: nvme-rdma: don't complete a request after a bogus
remote invalidation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138816

Introduced by commit 3ef0279 ("nvme-rdma: Check remotely invalidated
rkey matches our expected rkey") in v4.15-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [909307cea08aff4e486cdb7491de5c76a2c31341]
stable/5.10: [05f7cbf026f76222512e8e8860390700cc9ae12f]
stable/5.15: [61faf08159ba3926db91d2053f7667d539b0cbf1]
stable/6.1: [fd797069f18c66c1b75743a93773028b55a8dad9]
stable/6.12: [5c8032e3c7baa7820b524fda81dd5a683136a442]
stable/6.18: [5564d7a654a7be040d7dd55fd9dd20dd4e0beab2]
stable/6.6: [0ca849f565874ff3638fb673aced5a4d208aaa67]
stable/7.3: [08e4d674c109f4a4002efdb1b3066430abe62404]

CVE-2026-138817: iomap: don't lose a fiemap iteration error when
emitting the last extent

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138817

Introduced by commit 7892386 ("iomap: switch iomap_fiemap to use
iomap_iter") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d0104adc2c8316433b660cdf6d182a09881864f]
stable/5.15: [904e6876bb9924c8ce8eb83786c68e6404bdb042]
stable/6.1: [635bacc0c05d369a0bea6855b354aa08cc0ab690]
stable/6.12: [512d832beec8d2487e058befb90258e2bce89319]
stable/6.18: [d6c4a5d2cc6ad695bdc89ce6ac028eac17484b9a]
stable/6.6: [29d93cc25328ec27d34098c722ef837778612dd7]
stable/7.3: [5d6f21538389fa2b9fa143afdebb4cbe170ec900]

CVE-2026-138818: misc: tifm: don't clear dev->driver in tifm_device_remove()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138818

Introduced by commit a995fe1 ("rust: driver: drop device private data
post unbind") in v6.19-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2b23952d70d43321a90dd8a06bcaab04a1a73118]
stable/7.3: [f1e465275afb9a09bb0f552b3cdaae051c7ffcaa]

CVE-2026-138819: serial: 8250_exar: store the GPIO platform device in
struct exar8250

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138819

Introduced by commit d0aeaa8 ("serial: exar: split out the exar code
from 8250_pci") in v4.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt

Fixed status
mainline: [33d337816e00994daaf670243186d9e537ee090d]
stable/5.10: [3a59d55604f47c48f069225a8bebedcb2b2a20d8]
stable/5.15: [72990547fea5a865a5fb17480151826e9554d650]
stable/6.1: [68825efacafc23872eb346b0c9caaae9f23e4669]
stable/6.12: [c16555815d4b7aae2b2b2aa2ea320c714d0fee6d]
stable/6.18: [55265c0f41ebe877b00b09a3d0cda796e6737e03]
stable/6.6: [9eb168ad47c80910016a0d0c14eba30de0647cf4]
stable/7.3: [3279fe10b300a97eac23a192088491b6a99cdbd1]

CVE-2026-138820: arm64/mm: Treat faults taken by EFI runtime firmware
as kernel faults

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138820

Introduced by commit a5baf58 ("arm64/efi: Call EFI runtime services
without disabling preemption") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [171be684bfa3020f81bf0b85bc7ac42024575fbf]
stable/7.3: [542651d0ad028b034b649d44656180efba47f0b2]

CVE-2026-138821: fbdev: sh_mobile_lcdc: check for fb_deferred_io_init() error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138821

Introduced by commit 56c134f ("fbdev: Track deferred-I/O pages in
pageref struct") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [5192201aaac2a923ff98306e3ccda58718ee395f]
stable/5.15: [ccd7d2a7ca8eae95afa2ef8323bf185bf275205e]
stable/6.1: [ac709b87bd958ddb69541c1a3e21e2171aaab121]
stable/6.12: [4a9ad942a4b32138ca9167de22c6df02b02f8b09]
stable/6.18: [8e21bbb7c2ce772ea3d672c1de662c5da1e9fbeb]
stable/6.6: [e34ec5752ac1bcf012b294562a0426ee9ad5b156]
stable/7.3: [3ec236beefafd91734f5539f12e1918a1392a60f]

CVE-2026-138822: fbdev: smscufx: check for fb_deferred_io_init() error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138822

Introduced by commit 3c8a63e ("Add support for SMSC UFX6000/7000 USB
display adapters") in v3.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ea6c6e77ccf887f3e68c64f4c261071a345da1e]
stable/5.10: [1bdc84c2f4bc95053eb9dc377dddc693c9c882da]
stable/5.15: [76e1fc68b4c6147477b69542772ea2559d1342dc]
stable/6.1: [66863d15504d5c039a9c0cb57ea763253eaa3b33]
stable/6.12: [78e9ae9d0ff757e6f3d4477111f8d96d5ad028be]
stable/6.18: [db62efc3ecbd4447d90714a8c613955206179b33]
stable/6.6: [b3b1f1fbf469983ef4f12510ac3b4468ded7b206]
stable/7.3: [4310425b130e4b66c4a8e02e9ed2e88afb265622]

CVE-2026-138823: fbdev: udlfb: check for fb_deferred_io_init() error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138823

Introduced by commit 5bea1fb ("staging: udlfb: fix incorrect fb_defio
implementation for multiple framebuffers") in v2.6.37-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eae055f33e41e1d3e1a7e905bdcb1e9f196ed31d]
stable/5.10: [04e56b8f72c6dd7378d394a84d218ac2631f7bcc]
stable/5.15: [a88b2d3c78d92a3c4ff7fdfff6c5c322283f0e33]
stable/6.1: [1efe1012f6c2790f8c75034dbd0ce7cddd2f1d89]
stable/6.12: [33763f4ec91602db6bc21633b18e563ae1b1b44e]
stable/6.18: [b4165e730e7807b90fd1b0e847f7fb826c674027]
stable/6.6: [49e594079d7e741016ca4bd70c40964bc75cc72d]
stable/7.3: [b8d058d9520315db836b07c4d0ef04d170b9f9a5]

CVE-2026-138824: fbdev: xen-fbfront: check for fb_deferred_io_init() error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138824

Introduced by commit 56c134f ("fbdev: Track deferred-I/O pages in
pageref struct") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [5b234b0dd29d79207c059c7b40851dd1e934fa3a]
stable/5.15: [97548e8160cbc433bd66cdc6d974018ffc2922e5]
stable/6.1: [42271c979961a5e58c59791328e869521ea9fa31]
stable/6.12: [6699431359c8d6dd50b94eeb31f29ed2219ff03c]
stable/6.18: [99059dc7ee7bd0f4d9a695a7404e80efac5fdde3]
stable/6.6: [20bd45d774b79d90842c394eb8f2fd8932c00294]
stable/7.3: [4f511fa01d682c50f6c9e1c71fe5c98efa113cdd]

CVE-2026-138825: fbdev: core: Initialize modelist in framebuffer_alloc()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138825

Introduced by commit 3b0ed04 ("fbdev: s3fb: fix potential memory leak
in s3_pci_probe()") in v7.2-rc1.
Introduced by commit bb019d7 ("fbdev: tdfxfb: fix potential memory
leak in tdfxfb_probe()") in v7.2-rc1.
Introduced by commit 7a35ec6 ("fbdev: tridentfb: fix potential memory
leak in trident_pci_probe()") in v7.2-rc1.
Introduced by commit 5936063 ("fbdev: i740fb: fix potential memory
leak in i740fb_probe()") in v7.2-rc1.
Introduced by commit 6fcca16 ("fbdev: carminefb: fix potential memory
leak in alloc_carmine_fb()") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/5.10
stable/5.15 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [0c9cb9321cb3863b52bdea4b8ae5a27705762c9e]
stable/5.10: [0ac836741b782fe2b463478f7e61e3a2459c72fe]
stable/5.15: [aeb9ab8009b5c4f44c8aa06033586d3b4cb4a052]
stable/6.1: [5ba5a7d6cffc85f6e2ec94d3f2b422e8fe74c222]
stable/6.12: [06f03a1313b8e9673761e2521219cc31228df4c1]
stable/6.18: [e138768e628bd18f0b7c769b102b1317e9614796]
stable/6.6: [e43f63fce2a9e01a99885ffced90f40529aa86f1]
stable/7.3: [439dcd4dce386c304fa7c1b56635195366c843a2]

CVE-2026-138826: fbdev: sh_mobile_lcdcfb: Restore the per-overlay
sysfs attributes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138826

Introduced by commit a979182 ("fbdev: lcdcfb: Register sysfs groups
through driver core") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [317a8be730919177956be32422ebe00cf7e46710]
stable/6.18: [63940f48d6611e67ba37d640e56086f1ac7c21c2]
stable/7.3: [0fa0e681da02ff63dfffd033279b792b8b2e7cb0]

CVE-2026-138827: platform/x86/amd: hfi: Fix out-of-bounds reads when
parsing ranking data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138827

Introduced by commit d4e95ea ("platform/x86: hfi: Parse CPU core
ranking data from shared memory") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b7b273844b94af9cc64907dccd9e7997c2b60f1a]
stable/6.18: [70ef07bf84276694597697c17d439c945084fe61]
stable/7.3: [2a70ce6a31689b3c4c1b6ffba81742a0c6336d35]

CVE-2026-138828: platform/x86: asus-wmi: Serialize WMI method
evaluations with a mutex

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138828

Introduced by commit d33da3b ("asus-wmi: factorise wmi_evaluate_method
call") in v2.6.39-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9428edaf4109e86a97254228d831767d0acc1f8]
stable/5.10: [a719e184cb4fc99d94319a3566ab10f98282de24]
stable/5.15: [810c9803e1eb596ab4347c7d3cce622754899799]
stable/6.1: [b93fc943a84596c2485a3baa13ee213e79918928]
stable/6.12: [9a71513c06f7fc31deeb1b853d18ef3205af60c5]
stable/6.18: [34bc757cf0252a41047fb3b8c6cf111c7cd16f5a]
stable/6.6: [347fa14371468d3617facf9e5d10a6d80142067a]
stable/7.3: [7fb5483040ab3fb4ceccc3f5542d5844981f5530]

CVE-2026-138829: platform/x86: hp-bioscfg: fix 16-byte heap overflow
for empty auth token

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138829

Introduced by commit b2715aa ("platform/x86: hp-bioscfg:
spmobj-attributes") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [540b8ae192afb5566c1b13b6884aee87107a26b9]
stable/6.12: [db227d32b6362aee017d8884887e3c93a5d33572]
stable/6.18: [b34024fae1d6f6dfaf9812adbe8967082c793c51]
stable/6.6: [c77454404d519e425ab324af68fc16be4e5799b6]
stable/7.3: [6d5ff41da9f79c2cae13c16b8b6c12dc3aed0173]

CVE-2026-138830: mm/shmem: don't release a swapin-error marker as a swap entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138830

Introduced by commit ac2d326 ("mm/swapfile.c: remove the unneeded
checking") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4b92891aaca0d37b5973362dd14747a65406650]
stable/6.18: [b08ff965d67a083e23262a87738bab222150085f]
stable/7.3: [477c6e65a18a13b38b3036f65465bbcc9264b38f]

CVE-2026-138831: mm/shmem: report RCU-tasks quiescent states while
undoing a range

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138831

Introduced by commit 8315f42 ("rcu: Add call_rcu_tasks()") in v3.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ebd1a08c192109c83a87ddf42793ed6283180faf]
stable/5.10: [1aefb97c6663c120f8643f94963ea8d907569ca8]
stable/5.15: [72d72aa2b437c9c4d9742c138ec65f3399ee4ae6]
stable/6.1: [958a8aa3f1abc9b6bbe501d1c88ad324f9bbab32]
stable/6.12: [2edb293e97e7f64a75919e28075763c6241c489b]
stable/6.18: [b5b95b5176045583130799e05cdd6d00735536e9]
stable/6.6: [96c426b253ebc77d46c817ace18c42b78e4c4d23]
stable/7.3: [9f8f6a2df0f9d3ce5406e4003da62f0a56771536]

CVE-2026-138832: mm/madvise: reclaim isolated folios if PTE restart fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138832

Introduced by commit b2f557a ("mm/madvise: add cond_resched() in
madvise_cold_or_pageout_pte_range()") in v6.7-rc5.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5445a6359d717354dd76d509b8e693f13403ec61]
stable/6.12: [52202745c8b3835119f4f6d00060df416e49b329]
stable/6.18: [06eebc180008290a042403e66fff2e80542c99a0]
stable/7.3: [380fbb3a43228a3f439d64549a9d854a23d336b8]

CVE-2026-138833: proc/task_mmu: handle special PMDs in clear_refs and pagemap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138833

Introduced by commit 3c8e44c ("mm: mark special bits for huge pfn
mappings when inject") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d350956d829f4b620faf294c86116de640f1518c]
stable/7.3: [ce52ddfe06174e90bf79cbf5ad591edb3c8ce938]

CVE-2026-138834: xprtrdma: trim head iovec when the payload arrives
via a Write chunk

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138834

Introduced by commit cb0ae1f ("xprtrdma: Do not update {head,
tail}.iov_len in rpcrdma_inline_fixup()") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ee534a75912361308b1f956bc3e7895a082a422]
stable/5.10: [5efe2b84533da40717fb04567a810c3d706b5e3e]
stable/5.15: [59b974dde5146982f98d1c72cae4fa303de2d75d]
stable/6.1: [b476d382e73a00aff0a203e9bce7bd04c516461d]
stable/6.12: [eb731fe0e4ddc2085a6f468add36574f85e1f80f]
stable/6.18: [85eaf47588492bc75206b27b0c679610e49d2a81]
stable/6.6: [fe91fe83f2d958aec8e70ed039702550790028e0]
stable/7.3: [7589b3a3d006813f4192b122123e46a9339ba06c]

CVE-2026-138835: arm64/efi: Clear PTE_WRITE when applying EFI_MEMORY_RO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138835

According to the .vulnerable file, this bug was introduced by commit
bd264d0 in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [215d7b6622733603751f546b9faf9b84b0c281d4]
stable/5.10: [73e3901a410e489dd97fb186c9970243911fc959]
stable/5.15: [af64ff1c56ee76967fdad7de5cb6e870dfbc2f13]
stable/6.1: [fec18f66bbd815b5220b46fe0f44bf6cae130575]
stable/6.12: [d83c9682c2e04f4cd35ee94e5b3c8c519278bb40]
stable/6.18: [36e0970b8217d9b1aba6e773070624e337f595af]
stable/6.6: [bb06db0465cf8d7256b24d27e47bd20cd16a1765]
stable/7.3: [74a80eab32bc51de0a99256f2ccec5ef2e475e27]

CVE-2026-138836: ACPI: APEI: accumulate the queued flag across error sections

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138836

Introduced by commit 7f17b4a ("ACPI: APEI: Kick the memory_failure()
queue for synchronous errors") in v5.8-rc1.
Introduced by commit ccb5ecd ("ACPI: APEI: fix synchronous external
aborts in user-mode") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [f341307a14895e5da056fb419a31ef7fb534ab18]
stable/5.10: [f776a22b8adf066d60eddcbe548fc8356cfea6d5]
stable/5.15: [3d55340381c2f54d133e2d4450c00a87b98cc862]
stable/6.1: [cfba2b18c4703f0946c23bc3b78ed1a3e9d6cd77]
stable/6.12: [e8d43ef48ccaec8d2bc8d0b3e949f7d62fd1be43]
stable/6.18: [0d4e15e25733ea9646383df16aee5077fd03b873]
stable/6.6: [55c62091ac6fcdd0dd99a19ee9dd347c2d5fea74]
stable/7.3: [2fff1193c6994bf178bff67acf27a2d419fe9adf]

CVE-2026-138837: dm-snapshot: fix crash if dm_io_client_create fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138837

According to the .vulnerable file, this bug was introduced by commit
6cca1e7 in v2.6.22-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [829c4d21148a205eca864429e06530319e1f92d5]
stable/5.10: [d1941a047ab477ace3ae3b22c4e552cff86d6661]
stable/5.15: [5598210206d061f1c4c5a220f0f73ada7821a388]
stable/6.1: [0b2a42b46f9341f1750179440cacaaf41cbd4500]
stable/6.12: [202187569441cf41663f5352288bc338839c8307]
stable/6.18: [6b84be6acf4a1e0bc33bbe13faa36ac768e7e1e2]
stable/6.6: [e233fc4f76029af00004f7a37d11627bbfa1de6d]
stable/7.3: [e7729f8e7f7773604b8b3003101f9fa392109a71]

CVE-2026-138838: USB: serial: sierra: fix urb leak on write completion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138838

Introduced by commit e6929a9 ("USB: support for autosuspend in sierra
while online") in v2.6.32-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e7daa54802c566ed3f22e81513f84c8c9197c5d1]
stable/5.10: [88aa0d5110cd77263f7ba1b33b2f52f7f33f9415]
stable/5.15: [b547f1515333b7b132c8f6b20d035f963851e54a]
stable/6.1: [70184c0c48640963487c67d809542ae4d5ac62db]
stable/6.12: [9fbb7228e438ee12fc9676135895ac9bdeac1f7c]
stable/6.18: [f5a35fc0dcac6d30aa84fce73b343369e3d7753f]
stable/6.6: [848b3c7f36a20043e1cdc7020f977e7177cf49fc]
stable/7.3: [57cfd597be44e83221ef39e2583651e25b93453c]

CVE-2026-138839: m68k: Fix seccomp filtering on ColdFire and 68000

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138839

Introduced by commit 6baaade ("m68k: Add kernel seccomp support") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [48859f8018d93bd93ef35f7430fdf5b97f2f9715]
stable/6.12: [e8a5d8be883d7d47ba09ae187092b13ca87b71bb]
stable/6.18: [51e553a273d05df47d98d2bcbbdd2b8b9c9ebc57]
stable/6.6: [01cbc458da4d083f513df6bfa7a9cc8d4fe9eda1]
stable/7.3: [faf008eaf133a667923d33a6dbc282fec2a4cdce]

CVE-2026-138840: mailbox: qcom-ipcc: Guard against NULL con_priv in send_data()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138840

Introduced by commit d6fbfdb ("mailbox: qcom-ipcc: Fix IPCC mbox
channel exhaustion") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [7b3cc361b5942ac600f38e5dff7aed009be34964]
stable/5.10: [9be61e41d90ba2776093dbd3d3948a55c287d06a]
stable/5.15: [49507f3317ec096f7b1946621854d8f452192d29]
stable/6.1: [6a138f4b77a0f2915cb04faacee979a69a597321]
stable/6.12: [55b841a90509a1dbc61cf8fc6f72aba3e51c4d84]
stable/6.18: [f1f969a1903573128ef2cad84cbcaa8e1fed5c96]
stable/6.6: [f99aa28e8aae941d4743c7f7b41e3cb3aa9831cf]
stable/7.3: [6cfb1529c5398c8f68ed79f03c3c409436555286]

CVE-2026-138841: mailbox: mtk-cmdq: Fix runtime PM leak in cmdq_mbox_flush()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138841

Introduced by commit b0524f7 ("mailbox: mediatek: implement flush
function") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18e3e979826795b62e8916743bec4de660e7cb22]
stable/6.12: [429b2ad4a81710e2c9d9544c3de897db18ecf5e0]
stable/6.18: [35ee206bdab6cb32e69798da9a29a68bceb1d593]
stable/7.3: [b840ba611e00cea98d0fa64b0d645b7ccabcd3e6]

CVE-2026-138842: xhci: Prevent invalid vdev dereference during
sideband unregister

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138842

Introduced by commit de66754 ("xhci: sideband: add initial api to
register a secondary interrupter entity") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd616dc74e8f58f351f2b295620027116cd6e92e]
stable/6.18: [857ba63871a010cd62a3a90ff3d6d401dc769ea4]
stable/7.3: [9428026a1e82d2237cdb099f71e10ea92dee6845]

CVE-2026-138843: usb: typec: ucsi: ccg: Validate altmode index in
GET_CURRENT_CAM response

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138843

Introduced by commit 170a672 ("usb: typec: ucsi: add support for
separate DP altmode devices") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [02ee864e8d2142c5648998944c3306ea6a763c26]
stable/5.10: [24376aa9ad111077bd018796ba22848db52db920]
stable/5.15: [9b73d02a9d5d56efa4528622370db1e364628b24]
stable/6.1: [b46052b769919a02b1be360a93ff9379b1a5fd49]
stable/6.12: [7eae4d201b568ee3a6dc5f143b5f5ee9563c3d60]
stable/6.18: [5d254d1e59da5b4bb05025924220faabb255b48f]
stable/6.6: [906bd29c833c0c21835da69044b85b9dce723f80]
stable/7.3: [8e3cb6de2c5108cad19541055b60fc4400f97dde]

CVE-2026-138844: usb: core: don't set drvdata to NULL in usb_unbind_interface()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138844

Introduced by commit a995fe1 ("rust: driver: drop device private data
post unbind") in v6.19-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8f0d16174102863936d583c90258ea02bf06205c]
stable/7.3: [c460161d08103ee44c670e94da8c3c70ae82f4be]

CVE-2026-138845: cxl/port: Clear cached dport pointers when a dport is removed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138845

Introduced by commit 8330671 ("cxl: Add helper to delete dport") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [019560d23450a320f4060ff235563a5277ea8033]
stable/6.18: [5b7d1d7287a82460e4863a7305ad05fbc33f5ae8]
stable/7.3: [988997e24b4f4680bf5f9eefd4c8e805474db318]

CVE-2026-138846: vfio/mlx5: Fix boundary check in set_report_output()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138846

Introduced by commit 9c7c543 ("vfio/mlx5: Align the page tracking max
message size with the device capability") in v6.13-rc3.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [37b2ee6747b7857920ebc71eabc25208a39164a4]
stable/6.1: [3f4eac17566540ac4932877654710f2d44832a36]
stable/6.12: [82e475e6f6743a92a25629a49e766ec2e3f0db03]
stable/6.18: [03c8debe85948e3950cda38b737777f9d7acdee1]
stable/6.6: [724829039c3ff257a2d62ada658a1228cdcac6ca]
stable/7.3: [283fd5c240c0972fb8739c07522d82ae7188cb7c]

CVE-2026-138847: xen-blkfront: Fix IO race during unplug

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138847

According to the .vulnerable file, this bug was introduced by commit
05d69d9 in v5.14-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [61b6d1df1d6234c38a6ea7e4f58e7da035ef6ab4]
stable/5.15: [8815f5221e993d16674bae18e4d7363f0c036adf]
stable/6.1: [499be56511b46ad154051e202a5e9731a35a0ac0]
stable/6.12: [07fc8d43742a0e5a6f114c39999112ea165bfa51]
stable/6.18: [24f7f97d3051299bc58f5366182662a7e31a5a24]
stable/6.6: [b83510f2053446bc291ded824b8042e42c1febf8]
stable/7.3: [5522da98153e39a9ddd0a59a41604a14114b63b4]

CVE-2026-138848: slimbus: messaging: fix leaked PM vote on tid
allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138848

Introduced by commit d3062a2 ("slimbus: messaging: add
slim_alloc/free_txn_tid()") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c26cc979e28f5193310e4379e14aa6417375c565]
stable/5.10: [8404a5dd7212028e1ac15891994f18296bf6a8c9]
stable/5.15: [330e54deab2f316de2ed8f3725d5261428e6e264]
stable/6.1: [c11cac82c1230ac607f5d872e02c224d461798a5]
stable/6.12: [6575ea340c78380552d9bf62d12cf08d110ccbf9]
stable/6.18: [f307ab1738e77d7e7c8b23406ceecce584de5d49]
stable/6.6: [e200e98a99a7e5a253a753e5ed573381321a8d1b]
stable/7.3: [fd3c45407873f0ec4c939eada01615b158676286]

CVE-2026-138849: misc: fastrpc: Allocate entire reserved memory for
Audio PD in probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138849

Introduced by commit 0871561 ("misc: fastrpc: Add support for
audiopd") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9e47ad9c562e82cabfbb9afa6c2b0dcdf2702a39]
stable/6.12: [718e48550419fa95b699cfa6fab7835220745600]
stable/6.18: [b6211aa495a38145c9222a5a148abc8c3ff04a58]
stable/7.3: [827cf4797be48722c06d25771d32a42e1cecfad2]

CVE-2026-138850: misc: fastrpc: fix double-free in
fastrpc_map_attach() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138850

Introduced by commit 334f1a1 ("misc: fastrpc: Use fastrpc_map_put in
fastrpc_map_create on fail") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [09fa66ec1b4896ab841da085ca58b6433f28f07f]
stable/6.12: [0bde6e438035a3bb80ba4f735b8c61a68001f8aa]
stable/6.18: [5ba8a7ebd96d2e271905348e8aed19fe726e3648]
stable/6.6: [3a05f8579fc0a3d04e1e9de766630a722d7ca6b6]
stable/7.3: [51731e49fe9a7359d4dd17e77189a21b29115233]

CVE-2026-138851: USB: cdc-acm: fix urb leak on disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138851

Introduced by commit 140cb81 ("USB: cdc-acm: fix broken runtime
suspend") in v3.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [648b08aa37c1b24a61662ad78964f2bca659ca26]
stable/5.10: [db735e95f1a42d94a9562fcc5ec9a59f7a3c07ac]
stable/5.15: [5b1a6a7f4d49fdc10d992427e208b3ae3226229d]
stable/6.1: [afd59f743ba673044fdf2fe366bcdd41eef272f3]
stable/6.12: [c762a9171a22ba67fb821bba95cc28c4383ae9c4]
stable/6.18: [6a206ea1cfce608a0373de5e35badf0fa8ac9373]
stable/6.6: [ed25ebf99cb9bad928597868479a644e209bfbb3]
stable/7.3: [62e8367b36e911778329b89df5295bc0ee11d818]

CVE-2026-138852: wifi: ath12k: validate MAC/PHY capability count before saving

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138852

Introduced by commit 062ade2 ("wifi: ath12k: parse and save hardware
mode info from WMI_SERVICE_READY_EXT_EVENTID event for later use") in
v6.16-rc3.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86f2537877d6029487811bc3e0cd9e086a196000]
stable/6.18: [ada2a9bcb9c49bce7091a30a6bb4e4551fbdd0d9]
stable/7.3: [3ba642864653dbcece500b510e330abec42fc128]

CVE-2026-138853: drm/ttm: return an error when kmapping a BO without pages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138853

Introduced by commit 75a5766 ("drm/ttm: add ttm_sg_tt_init") in v4.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd485d47437ba1700dd47205a63b9f389a00aa36]
stable/5.10: [704be250bb97fea86d067a0068a34ac66eb844d0]
stable/5.15: [853100a20c1f3e5f1ceced93ce7ec97b5ab6c301]
stable/6.1: [0c767d9b0d28ea8699804f4360b4bf9bd5254e80]
stable/6.12: [e3652a5d4cd7726fa4805c2d7890643cd22be2a9]
stable/6.18: [428eeed252ba1dfc84ad10354ac27118a6bf84f2]
stable/6.6: [8b5e12139ca8982c4811a6ec2b4252b3e83094a6]
stable/7.3: [5c1cbd955faeffc4809da80bfd2b1c567337baf9]

CVE-2026-138854: iommu/dma: Catch scatterlist length overflows

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138854

Introduced by commit 809eac5 ("iommu/dma: Implement scatterlist
segment merging") in v4.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c8f6308e557f32412e9d4678b3f029f47f6d9aa]
stable/5.10: [c267a09141bc992fd59f1b09017ed86290478221]
stable/5.15: [0ae29e4fb90f019ac88672e6a268ef76de47b22f]
stable/6.1: [e092174b31d8591e13bbcfeb96553912a315d66e]
stable/6.12: [5b5fc4c1bf4745e208d113cafd3a00d2a3772889]
stable/6.18: [0ec1d83baa7b319374e3071f48946240149efb74]
stable/6.6: [5706fc3df84087b067804019e664338610437b6b]
stable/7.3: [621e1976d48b2b345e1e2cee8efb21efe4a43487]

CVE-2026-138855: xen/pcifront: check that an AER callback exists
before calling it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138855

Introduced by commit 956a920 ("xen-pcifront: Xen PCI frontend
driver.") in v2.6.37-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3b4854b69ee70fffb2fa7acac09e715a7efcbae1]
stable/5.10: [5d4bc31697522641c67cdb36d8bcc894221c72bb]
stable/5.15: [775ef9c6f0323f84de8c111e31cdb68e5fa2fd4f]
stable/6.1: [c2acdd425096223983e588f55b7c23a26cee8246]
stable/6.12: [a2d3398e3a67d0bab64e16fc72b4ee460c275f92]
stable/6.18: [01ed474a52876987c60689af1501a5824e87836d]
stable/6.6: [d2910fe96d6c82f77b9138aa117bad132c614ee7]
stable/7.3: [5e3df51d4699300f8cf5f30c84ee5944a4b87e40]

CVE-2026-138856: xen/gntdev: Fix gntdev_dmabuf ref leak in
dmabuf_exp_wait_released()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138856

Introduced by commit 932d656 ("xen/gntdev: Add initial support for
dma-buf UAPI") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f165abe2b40ede71c98956cd74cd17c18505e75]
stable/5.10: [3a299dad67139c3dbc1712b6d79472cea0a3a5b3]
stable/5.15: [46a461d1c3230d0d10946431cceba70439623904]
stable/6.1: [d93be1f126bd12eb1e3976f1809511f5cc5fa012]
stable/6.12: [653e99fad6aa70f444357b1edc624ab40da1f5c6]
stable/6.18: [40f3e62921fb559dba4ae89c9086ba757f2eb086]
stable/6.6: [20000d5c335d3b4cadc2d926263abfc9e3f36c9e]
stable/7.3: [90aa20dcd08586be5b57bbc8db3a80a46c1990e6]

CVE-2026-138857: xen/privcmd: Only claim ioreqs matching an ioeventfd

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138857

Introduced by commit f0d7db7 ("xen: privcmd: Add support for
ioeventfd") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [908019e5999161ca89da310c05ddbf7fc89c129e]
stable/6.12: [79ec674264e29993162394b8d2fcdbcab6be1e44]
stable/6.18: [b766cd114640acf06d7589232a23ba456478c073]
stable/7.3: [085c0bf53f3071e01f4cdc530cbc0f35760897b1]

CVE-2026-138858: soc: fsl: dpio: Free the IRQ before releasing the I/O object

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138858

Introduced by commit 993fec7 ("bus: fsl-mc: dpio: add the DPAA2 DPIO
object driver") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a7831c657c90e8f9165f6bbe0cc56262fee075e8]
stable/5.10: [45f2a94f4feed5eb380feca4a91a67259c4db972]
stable/5.15: [a799df8a618f8dc59b33e53368942f88ddc10610]
stable/6.1: [f05ac5b76b5ee29c1b44234ac87e516e2697bafd]
stable/6.12: [af6c94650761ee506f069e5a9150cae7c6f4d1cc]
stable/6.18: [c3575058ef57d31dc12c544cee9653289b851036]
stable/6.6: [e628d0b0145c3a177f1c21f6879ed5405e87489b]
stable/7.3: [bf413f565ad9bef90ebfb91668de3ae28d3965a6]

CVE-2026-138859: soc: fsl: dpio: Fix cleanup on IRQ registration failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138859

Introduced by commit fe8fe77 ("soc: fsl: dpio: register dpio irq
handlers after dpio create") in v5.6.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45ecea8c55521d424513178fb612cefffb09a9f5]
stable/5.10: [7aa60cbcb05e5f2dec025713aee25b7052a9d92e]
stable/5.15: [238578499dc0585ff948158350e715e86b9bfde0]
stable/6.1: [fc0d0436059b9beccb2b45710c4642feb86bdc5b]
stable/6.12: [227c101eb5fe1ed1c2df5a6812f1150997c909e1]
stable/6.18: [e3b89306967275b927d7812cd9ab5bd6bc0e189e]
stable/6.6: [3410f2493c4be8d617f8196a0d84a4517ed333e7]
stable/7.3: [49ae55c52765cd38c08964e144bd99ced978f35f]

CVE-2026-138860: soc: fsl: cpm1: tsa: Fix clock leak in tsa_of_parse_tdms()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138860

Introduced by commit 1d4ba0b ("soc: fsl: cpm1: Add support for TSA")
in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46201d760c48e771fa2febfcb0787f22c3b71387]
stable/6.12: [bc9b557bff30d005cc92de4ba58425c461890ebc]
stable/6.18: [7bc4323b464d134ded51822fb5b9930c8f682e46]
stable/6.6: [ec692d8787dc8ea2d21716131b28a96d4c1221e5]
stable/7.3: [c074497c77c10504dd25702d660784147ff9d4c7]

CVE-2026-138861: xen/gntdev: prevent private mappings from becoming writable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138861

Introduced by commit ab31523 ("xen/gntdev: allow usermode to map
granted pages") in v2.6.38-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2176dea8d8c19cb43a9b3651bfa1cb21eab1b31a]
stable/5.10: [819bbbdd67e6f00bc03e2e49ed0edd88d1f65af2]
stable/5.15: [a327701804bb7d806da6764f7662f5290c4a929e]
stable/6.1: [7ff2ed2ffde048b17697cf5fa019aa1409a293c1]
stable/6.12: [021d9c95a79b55cd21ae085a8e919b251a329b3d]
stable/6.18: [a0e83ac1d99e923a01a00fbe6cd000ee9646e62d]
stable/6.6: [4f6a4856d5cbf42610cca5d7ac24a7768591bfe1]
stable/7.3: [f4a35345d97e9007028693ee32058c956dc3b09f]

CVE-2026-138862: mm/mempolicy: use vm_normal_folio_pmd() in queue_folios_pmd()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138862

Introduced by commit 3c8e44c ("mm: mark special bits for huge pfn
mappings when inject") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9057170a941f0c5f4058f6fb9ab5d5fc9fcc9e83]
stable/6.12: [5e3097e128cd92ac663849164af18220cf12eb0f]
stable/6.18: [2e10d5209d83196d1800a8199e69139454c298a4]
stable/7.3: [8565957d9047029904b7541ba87f08a9e860b59e]

CVE-2026-138863: mm/mglru: fix ineffective memory protection for
non-kswapd reclaim

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138863

Introduced by commit e4dde56 ("mm: multi-gen LRU: per-node
lru_gen_folio lists") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [15da1e4978dd4ea8f5faa6e15ee967ba4ad9a30a]
stable/6.12: [8f0b9bcb30a3e551350e71a6ddb0726761e5526d]
stable/6.18: [2f0a531cf436c494f1b8c27ca691587b54a3d4b9]
stable/6.6: [b5b0c4e3096185d0da2819c8a57f3fa5cd631fb6]
stable/7.3: [269a9370df2c39f741a2dd673358af397c47078a]

CVE-2026-138864: mm/page_counter: avoid integer overflow in
effective_protection()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138864

Introduced by commit bc50bcc ("mm: memcontrol: clean up and document
effective low/min calculations") in v5.7-rc1.
Introduced by commit 8a931f8 ("mm: memcontrol: recursive memory.low
protection") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7809ce47b05671e1fa6d74bead892d6ad6c1403b]
stable/6.12: [c380274c205add299b48135ef6cd11e67aac29b2]
stable/6.18: [d8957533806e9f291e8e65ee2bb12163ce5ecebc]
stable/7.3: [2748bfeb1c12aa99670c08a34f5ff07ba6945c89]

CVE-2026-138865: mm/hugetlb: fix subpool minimum reservation rollback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138865

Introduced by commit a833a69 ("mm: hugetlb: fix incorrect fallback for
subpool") in v6.15-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4949a80f3b07e52dca76c34ce353633927a28a5]
stable/6.18: [4b10d04a68b8e17bb805df65f81a36a9041dd7bd]
stable/7.3: [156cd6874ed93737820d7818f09aff59ae50f6c7]

CVE-2026-138866: mm/execmem: free ROX cache chunks only when they span
an entire vm area

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138866

Introduced by commit 2e45474 ("execmem: add support for cache of large
ROX pages") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [52d95a55a0113408acd2d4ce0294a72c527f5092]
stable/6.18: [e4dcde9709a25f5301f0a1cc5f6f76485aea2c48]
stable/7.3: [8c60564f03e0f83dfe4ee4484a3adcd4426f1594]

CVE-2026-138867: mm/memory: constrain generic_access_phys() to page boundary

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138867

Introduced by commit 9cb12d7 ("mm/memory.c: actually remap enough
memory") in v4.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae0298a5fbeff32951c0d31398ccec97ec6aa0ea]
stable/5.15: [eb4334c7cebb4812126bc5dbb8e91c4d63b3d784]
stable/6.1: [14375f7daba0afb67c10d56e5f4af694ad18d928]
stable/6.12: [f52d13f04994b2cbeba4a1d27cf16d6aaa89e3ba]
stable/6.18: [61b405ef3e35b5890365090ab6a377855e9a9b71]
stable/6.6: [defac975e1fbd1cae022bf26657299f87105fd9e]
stable/7.3: [94a138ce5baed8233c0d541fd14ac6d58bf1da8c]

CVE-2026-138868: mm/hugetlb: charge folios to the target mm's memcg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138868

Introduced by commit 8cba957 ("hugetlb: memcg: account hugetlb-backed
memory in memory controller") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c2deb1356d82c9d54bd2fcf1241cc97eb66fd81f]
stable/6.12: [d0497a8491ebe5e8f8b53236e24adb3e9c9c5bd3]
stable/6.18: [0744fbc37eba382754056844253da10d3702babb]
stable/7.3: [ce8381ddd3877529d28b42b11b43ed214b0f5452]

CVE-2026-138869: md: don't hand out the array before md_alloc() has
added mddev->kobj

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138869

Introduced by commit ca39f75 ("md: fix mddev->kobj lifetime") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1472ca2ca5de8ecd2b358411eb14c031404ecf0]
stable/6.1: [c07902b838145371d5c6d49b1be8a49ace387c06]
stable/6.12: [8b4800ff31c956d4f4bd45b371e5b9e733a95401]
stable/6.18: [49f6bd347a7b7da90aabc213b58eec620c295d64]
stable/6.6: [87651ed2b269bf62879a61b461aae4286e1ae1ed]
stable/7.3: [147a2a108156ca807b6ffc823faf1804cd6a11c5]

CVE-2026-138870: riscv: cfi: Bounds check restore token before swap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138870

Introduced by commit 66c9c71 ("riscv/signal: save and restore the
shadow stack on a signal") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df333b72c0e14d6cffec72ce9a00503f12d1e28d]
stable/7.3: [34dbcdd0562461805f2fd276593517794b41e487]

CVE-2026-138871: nilfs2: validate directory position after llseek in readdir

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138871

Introduced by commit 2ba466d ("nilfs2: directory entry operations") in
v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [de7f49c12566cc5c7437a2f26c6c754b9d4d5648]
stable/5.10: [bdfc5b64f8f606df9c1dc18c2e00200884c8e6f5]
stable/5.15: [69cf95f47a68b6920c9192a5ea3fe8c1db0a1070]
stable/6.1: [07f671d13067e68dbc840e46027668293c1c3a80]
stable/6.12: [dc171da15e46871abac4c05b389730883c15f680]
stable/6.18: [7bcffd24502d637b348a2e460093a0cabad4554e]
stable/6.6: [a48632160cdb85adadb4b7c8429d90a9511e7e6b]
stable/7.3: [fbcbb54a4898984192b16764943af1be262bdb4d]

CVE-2026-138872: ext4: fix out-of-bounds read in ext4_get_group_info()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138872

Introduced by commit 5354b2a ("ext4: allow ext4_get_group_info() to
fail") in v6.4-rc2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/5.10 stable/5.15 stable/6.1

Fixed status
mainline: [b067d3c1f90b536e9aa9f48b19580475a0b34f0f]
stable/5.10: [840de582e3c98cbf01911472c8d363b9499932ca]
stable/5.15: [22ee086e5c96d9e0f47ed0450b5e3b2d39ae9a89]
stable/6.1: [b3151c0908b0ae63bb2bc5faae8d8d3cf421169c]
stable/6.12: [cd24b217717f152195de4abf8272ea1ef2a7c4be]
stable/6.18: [02eea74948bda0409d7e359969218a814238a42a]
stable/6.6: [de1e5704b3d71ef2c111ea424aa8e0e3ee8c6bf9]
stable/7.3: [425add03ad9a2fd539bcb02a62b892e19ff0600d]

CVE-2026-138873: ext4: fix ABBA deadlock in ext4_rmdir()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138873

Introduced by commit b886ee3 ("ext4: Support case-insensitive file
name lookups") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19e16597f9baf1b5719a3a6c710486446f6808fd]
stable/5.10: [5f972f5bd870b9d95df00321543a2ca1984d6226]
stable/5.15: [3c8d5447b439d1182bdaf37582fea1e474462fe9]
stable/6.1: [89f79fbeada9b3ac90da8f7ccb377dac10025227]
stable/6.12: [e1e121346bc897f00254b0d6fb9e75faa9af5484]
stable/6.18: [eb69dba4610f68465b95c1045716580f42f8c8ba]
stable/6.6: [441ad574bd2bcc906f33f53c014f1d7ad625542b]
stable/7.3: [6a6a991a34ec7dc58fa3d5ba1190978dbe9c45aa]

CVE-2026-138874: ext4: don't report delalloc data as a hole on
indirect-mapped inodes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138874

Introduced by commit facab4d ("ext4: return hole from
ext4_map_blocks()") in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aed43f47e1edeee1454eea86006a8c09480e5ed3]
stable/5.10: [0dab8a16b6ed2223752677708d6baeea28a345f5]
stable/5.15: [d5a06544c167f0340e27f01726529bcccae5dd13]
stable/6.1: [393750644067ac2f5c270b6f19211101e8e24401]
stable/6.12: [6b0df768ac5e3442b6f019bc239ddfac8e98f70a]
stable/6.18: [16c511466a87d53efab5fe100aa645e8633c7eda]
stable/6.6: [90e1d218d7d659d20d362811212213e78ffaef36]
stable/7.3: [aca0862b91dd5a8a25518b6f56b7547651307d50]

CVE-2026-138875: jbd2: don't advance j_fc_off before the buffer is recorded

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138875

Introduced by commit ff780b9 ("jbd2: add fast commit machinery") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f359c031885bb50add7d23c7a5a0e9755b134c9]
stable/5.10: [a24113bd984afc0b34a8fd2eb396791cfe511305]
stable/5.15: [8b960600223b27487ab9f134e53ab71ecb1a1476]
stable/6.1: [1ce33de62647f30bdef832e0fbe49de0c6b1bb12]
stable/6.12: [65185848035e2c6b8561c8afeb8ef0098fb18c21]
stable/6.18: [ab41325c105db07cebc9cd7ba2716a93b6946426]
stable/6.6: [b55a8a037bed09b574771bc3c177131e21914c71]
stable/7.3: [8c2401753d2ccad29807d249946f4b4482196f9b]

CVE-2026-138876: fanotify: report names longer than NAME_MAX

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138876

Introduced by commit 2d9374f ("fanotify: use macros to get the offset
to fanotify_info buffer") in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [ff05910cb1b77c2b229c5e6e260c6173a17b579b]
stable/5.10: [a561f301ffb248615070a200cd22136cd671b64a]
stable/5.15: [ed70c92b58ab28d4e448b9d5f191e989e1f420a3]
stable/6.1: [acdb65f153154e013d428a45627deb98fbbfef8f]
stable/6.12: [460792f7ecbcecc94e4d938063d76c555a73c2bb]
stable/6.18: [82c9bc868b49d87893ef3ce8c09ff21300dcb50e]
stable/6.6: [71a52b4cf6ca0316bad296a634598ad82baac6e3]
stable/7.3: [dba1adf68bc63649994e0e45e74fa6d97416013b]

CVE-2026-138877: ALSA: hda/hdmi: clamp sad_count in ELD proc write handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138877

Introduced by commit acb0599 ("ALSA: hda - ELD proc interface write
updates") in v2.6.29-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3e7ddd694f8429217ba509b55b910a0e4361dfb]
stable/5.10: [fd72f1b3b57d0591127e2e9a45018705fd4618ec]
stable/5.15: [c027b3048ffccc1d3b92afc9f5b45f52e6d16c00]
stable/6.1: [0dc2bca7fa4141b965f028f0d4b69b7eaa5577bd]
stable/6.12: [9abc067fc83711ac417359df3cf613cbe3b0ab77]
stable/6.18: [4bc8cef2303f0a3097ddbf30e037e9b93a2be4b3]
stable/6.6: [19fbb9e447e39bd877901425ab66cb5d43d2366d]
stable/7.3: [dcdfd7ae6ad12886fbdf8027304a8b38e0a32749]

CVE-2026-138878: ALSA: hda/hdmi: clamp num_cvts against cvt_nids[] in
hdmi_read_pin_conn

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138878

Introduced by commit bce0d2a ("ALSA: hda - Allow unlimited pins and
converters in patch_hdmi.c") in v3.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6cf3ab38b0d53d41f00fe594b2986849bdf994ae]
stable/5.10: [0b2a74faca57f3eee030d6bbe73de9b5307550e2]
stable/5.15: [3dade2925a2c827bc882fa786d6f18028d290503]
stable/6.1: [38438672a7568a889a326d8251af834653bc2aae]
stable/6.12: [c149718773b4291ca8968487a0cb7a3926a79432]
stable/6.18: [d37861288c5de3c3041ef1890e22a0fab70d0b8f]
stable/6.6: [d08e4c84102e314cfdc902749bb8c94a20fc583a]
stable/7.3: [d68390d9859cc5dc91eb26a1570ce3a86a5d88c0]

CVE-2026-138879: crypto: algif_skcipher - rewind rounded output bytes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138879

Introduced by commit e870456 ("crypto: algif_skcipher - overhaul
memory management") in v4.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f90facc7b94934653eb7ebfadcc25d503b89196]
stable/5.10: [2b3d265a3fc85067d31b5afb1d361fd3572ceccc]
stable/5.15: [9e2ad142742c81f1c2f47211994fe8d259d6c2c0]
stable/6.1: [aee0549e284b65763e8df946b85271eaf5884f70]
stable/6.12: [b4526c0966888aafecead8956910de7318969d48]
stable/6.18: [ca4d514d32a9c4c293d742f7091c49d4d016cd11]
stable/6.6: [53a4a201240155d486df7c62e0a26bac37d5e28b]
stable/7.3: [6bc3e7aa73fbdcf6cd48435d9a944d84594c53fc]

CVE-2026-138880: PCI/sysfs: Pass the device name length in UTF-16 code units

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138880

Introduced by commit 6058989 ("PCI: Export ACPI _DSM provided firmware
instance number and string name to sysfs") in v2.6.39-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af5ca2d75147bf283239e8ef0fbf6e5e0488ca91]
stable/5.10: [bb986cea6055849390980a380c27ac7d70cb782c]
stable/5.15: [2d14662a22b1c9d675e3a768f9933505f3377e1c]
stable/6.1: [e52428ea01924ff9b6dae8b19bf1f7b4f9dcbe8b]
stable/6.12: [2e3cab69425d17e8024d6c45f79c8abd56fd0fd8]
stable/6.18: [3d1e0085b5d24cb1053cf9ccb915376f15f6a4b2]
stable/6.6: [f8392b4ecd9fbefbc6be78cd4c4f876e30927c5a]
stable/7.3: [f014772e79ccf8e8f3fa7d6047c93aa0bb8b7271]

CVE-2026-138881: aoe: pull in the headers each received packet type reads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138881

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e1274a6bc40a4618f6fbaebbdc51cca865d51bed]
stable/5.10: [e48fa985058d78d2285b4af3b27d989fc6e6d32c]
stable/5.15: [62d96044c4e694b45beb546c1cd72c1cd280bd67]
stable/6.1: [7765a628d32728bd3b827e6d38ae4b33df118242]
stable/6.12: [b625937a77b0e1e3d430f13251adfa60ba7e8a7b]
stable/6.18: [deea0b755ccba3491ccb957aa7343888c73ecfce]
stable/6.6: [62d2dd207c7a51933655eab9a6e49ab050760a1d]
stable/7.3: [4b47d1c4af6bc4564943080332f69bce9ec3349f]

CVE-2026-138882: wifi: mt76: mt7996: fix PCI device reference leak in
mt7996_pci_init_hif2()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138882

Introduced by commit 98686cd ("wifi: mt76: mt7996: add driver for
MediaTek Wi-Fi 7 (802.11be) devices") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d92bac6b6af2602516ee82ae112709c71af27cf6]
stable/6.12: [88a93ec95c90de07c51d483e947567e010dde4c1]
stable/6.18: [b63fac9e76caf2586609d6728882254962cf7672]
stable/6.6: [1483a35ee8deecf8edabf0f86e7935d0a8df5aeb]
stable/7.3: [efd6cb0f3c91ddb28847b7f9ea6a7cf3503d3109]

CVE-2026-138883: wifi: mt76: mt7615: cancel reset work during unregister

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138883

Introduced by commit 61c4fa7 ("mt76: mt7615: implement hardware reset
support") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b779c63fb1e20e6729d3241b78be7502759296d]
stable/5.10: [fb57fb9da81dc689029d4669bf7fcbf7d1087147]
stable/5.15: [26452d37b2326ae43fe4dcbbf00d4f151490c4ca]
stable/6.1: [ea8aab64791ca5e8f7490444272886fb999596fb]
stable/6.12: [ad3650b9dae6ea86420122c76c5012a685e66c02]
stable/6.18: [de7a5fdb25861a51ffaa13647c539129318b51a8]
stable/6.6: [6b73c9f538ad0dd7c51a842920e8dceeb2c8a104]
stable/7.3: [c48e280d1000c4c2b1f7f4df4631031955c59b5b]

CVE-2026-138884: wifi: mt76: mt7925: cancel mlo_pm_work on the USB stop path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138884

Introduced by commit 276a568 ("wifi: mt76: mt7925: update the
power-saving flow") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f299215d1d835aeeee8b269dad09e1be06f856e]
stable/6.18: [ff57cd58c75d7d32b9b6fea5fdf04e78c321e29f]
stable/7.3: [f3bc13045e36d180e5558bf556df1a3abfdbd5d3]

CVE-2026-138885: wifi: mt76: take rcu_read_lock in the USB/SDIO tx
completion path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138885

Introduced by commit dc66a12 ("wifi: mt76: add a wrapper for wcid
access with validation") in v6.16-rc6.
Introduced by commit c22769d ("wifi: mt76: mt7925u: use connac3 tx
aggr check in tx complete") in v6.17-rc5.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a7871a7ae5a8625f0ba0a89454ac734c383dd538]
stable/6.12: [fa99f662158801704628e0e4efc825c9b5b77b64]
stable/6.18: [104acda59872786902ef4b40e50b0795bea45551]
stable/7.3: [e31af818bf5bc66b2d170a4ed9c28175890c8f7b]

CVE-2026-138886: wifi: mt76: fix memory leak in USB TX path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138886

Introduced by commit b40b15e ("mt76: add usb support to mt76 layer")
in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82856da2d3b6a30011f4db6ea5f34c13484e0ef8]
stable/6.1: [c86f258842b5c999b98257de6c4e83a88eb1d806]
stable/6.12: [5bbfc1573665571ea59a193d40543885cc28619c]
stable/6.18: [001c88ed4a17ea6705b7c00cf00cdd73d60078e7]
stable/6.6: [027f0e413bb348c99a0cd1029b2fce97f8ad0b09]
stable/7.3: [ad626a35bd7884de79d6a3c27e70089490787838]

CVE-2026-138887: wifi: mt76: mt792x: fix UAF in SDIO TX path when out of memory

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138887

Introduced by commit 808f276 ("wifi: mt76: mt792x: Fix memory leak in
SDIO TX path") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/5.15 stable/6.1 stable/6.12
stable/6.18 stable/6.6

Fixed status
mainline: [f5dd4833463ed45794027e33928539b3c532f82d]
stable/5.15: [c8b50dd730ff1a2d15382355108dbf3f6c61b1e9]
stable/6.1: [03f00293538ba014bda41de91700e689a996bdf7]
stable/6.12: [0d35a2922d2cb2a78038d3923a3e18cef97c01f7]
stable/6.18: [2fff1ca283f1e4a49a259befdcc23bbbac4b45f7]
stable/6.6: [194d71b4cdeba3fc9521888295659ed1e863ccb4]
stable/7.3: [ec6d03d8b21c3af9cfe94543e59a889caba171d0]

CVE-2026-138888: wifi: mt76: mt7615: do not tear down BSS/STA state
for monitor vifs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138888

Introduced by commit d9852ab ("mt76: mt7615: keep mcu_add_bss_info
enabled till interface removal") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7517b3d8b7f1008e07edcb8bb692c6ca53ef23b]
stable/5.15: [35d61b6e8619795f6df663ad3e8e162a1e9515f2]
stable/6.1: [5a8d67108f56fe55d7c29917f710f8005f563524]
stable/6.12: [a2c0f86b61f0c7a0fca9d2568744839e8f01d2b3]
stable/6.18: [9d67b9bf659ffb1eeb2b429a3b999b4a3c36b72d]
stable/6.6: [0024b13d98d216339ca697bd047e8e34d3c76969]
stable/7.3: [ec2f830e698bc00eca117dfe0965089929ae7b21]

CVE-2026-138889: ocfs2: restrict OCFS2_INVALID_SLOT suballoc slot to
system inodes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138889

Introduced by commit fe7a283 ("ocfs2: add suballoc slot check in
ocfs2_validate_inode_block()") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [25bf9e549360b656a6763232e0e9e58a00c3aff7]
stable/6.1: [cef7a01a416aede5f77a84ffc6a4c606368e3d5f]
stable/6.12: [af08d7bef319df99c71107e0034244168822aa42]
stable/6.18: [de648cd4c54e659d5d212bdbe158f135569161cb]
stable/6.6: [9cc83c00b9b4f0e0a5842864b1a320fa63ecfc5c]
stable/7.3: [c55809688e4abbc4474f28849deea6e5cee2684c]

CVE-2026-138890: ocfs2: free replay slots in ocfs2_recovery_exit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138890

Introduced by commit ce2fcf1 ("ocfs2: fix memory leak in
ocfs2_mount_volume()") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/5.10 stable/5.15 stable/6.1

Fixed status
mainline: [1ddadc6d41c1a29fd8fad1891bdcd2956e08b7f0]
stable/5.10: [153361baf48f9b9a15592cee490d4cad1519158c]
stable/5.15: [565b4f2f115e375ad94815284ed7904f030badef]
stable/6.1: [f621e88163ff80ef8bbf54949a08afa771f0edd4]
stable/6.12: [7edfee4c087cb1e10a52572ac2d402060661c174]
stable/6.18: [407e148354ac954f70a1b54077b4a6ea0f669dbe]
stable/6.6: [bd5ad94a4e0e80afc3d794c8a945ef7116656885]
stable/7.3: [13c2a268eac34b044847cc3da9c1f85204a3deda]

CVE-2026-138891: ocfs2: exit recovery thread on mount error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138891

Introduced by commit f1e75d1 ("ocfs2: rewrite error handling of
ocfs2_fill_super") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [6163a859649e9432e9c79c541f36dbf3bba9172f]
stable/5.10: [0d34cbc2fa9b38f569b4dd4ba843153128a52cc8]
stable/5.15: [ac1aa784ef3e40fa3a5b8afbe41656dcb87e57ea]
stable/6.1: [cee1ff11dee837a10545ec318a049b7b3f63bfeb]
stable/6.12: [70d85322ef7ea9151edac53b8d1c9b8d55ebaef4]
stable/6.18: [4db84320615453cf205febbc59a715ace31f9782]
stable/6.6: [302d6df5348ddc144c6316add71cbb00faecd8f4]
stable/7.3: [0cd83f04e3404be310a3b90b4a992de24c5df7f4]

CVE-2026-138892: USB: gadgetfs: do not WARN about excessively large
memory allocations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138892

Introduced by commit b3c466c ("page allocator: do not sanity check
order in the fast path") in v2.6.31-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a156148976eac47bee7210097afbb609cafe88b6]
stable/5.10: [7e1b42e973d50f22211ceb3fea29a57709f9ce55]
stable/5.15: [891f0110c4673802cf5b2923dfe252f53e60adeb]
stable/6.1: [abdcc0419e9d1f8d448095f685c82e49b6712fe6]
stable/6.12: [04b4bf0d8fe3431ac64629e35f6bfe294bb37160]
stable/6.18: [afc4b63805254c0c1ae515e69383567c8b57d6ac]
stable/6.6: [50e5ee542ce5af4887d9a02ea5a2725b2f56985a]
stable/7.3: [1e482527aeb0cb45c923248961b82513801b64d4]

CVE-2026-138893: fault-inject: fix dentry leak

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138893

Introduced by commit 6adc4a2 ("fault-inject: add ratelimit option") in
v3.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ceb43516a9aae0d969a4ec5ab40d45bd09e64229]
stable/5.10: [aaac7d8fdae26d0753b6ee53f241d29380d22585]
stable/5.15: [060ac88055da7a9e4047acb1f1b68e2e7a803605]
stable/6.1: [0b1a8554cde4f90e0399da4016d8907dc7b72e79]
stable/6.12: [e172a797d4cfeabed1068437720dc54174c7ac33]
stable/6.18: [de69081c154e85db8f80ff260344881636e969a8]
stable/6.6: [da4ad8207646ddc36e4e4f07cb672925c5675c1b]
stable/7.3: [0237ca9810cf9b999c9b787726e62d3bdf634f24]

CVE-2026-138894: resource: fix lost wakeup when waiting for a muxed region

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138894

Introduced by commit 8b6d043 ("resource: shared I/O region support")
in v2.6.35-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [405c00e43a9c72a0b9b318cc2d2e298386ffb58e]
stable/5.10: [eae5341c7aedf629e72463162f84d64b92bf913a]
stable/5.15: [6fa7a245a6b3df2134b61ed00f19e24b7b33fac5]
stable/6.1: [98d3eeea3ca04261283e206565868b1176bc4244]
stable/6.12: [415179d0ef2515a9541dd9f70536f89a1c454125]
stable/6.18: [a1b937d0e196b32a6a99022b764f2c986e961838]
stable/6.6: [85487b21e1164f484f312f05b8a8fb3b98b15d25]
stable/7.3: [60ea6ea084c60bb31c4980bf34b398e5ab35d3d9]

CVE-2026-138895: mm: hugetlb: drop refcount before freeing on memcg
charge failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138895

Introduced by commit 9911357 ("memcg/hugetlb: introduce
mem_cgroup_charge_hugetlb") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e95d29c5df84f19881cd30b491fc81aa98f44b45]
stable/6.18: [eeb9425606f386f726b47ee323687ee02c7b34f8]
stable/7.3: [3f87063217efc3b0198e49ec1a9b262ff81ac406]

CVE-2026-138896: mm: hugetlb: return -ENOSPC on memcg charge failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138896

Introduced by commit 9911357 ("memcg/hugetlb: introduce
mem_cgroup_charge_hugetlb") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [956aeff185e7e16b989202bde0bb29859adba99d]
stable/6.18: [fb4752249623c6ac966a1a94a3f25456c0dfeea0]
stable/7.3: [11afc840288ab10a95b41ce5e298ce415fef0204]

CVE-2026-138897: mm/damon/core: handle extreme memory state in
damon_get_node_mem_bp()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138897

Introduced by commit 0e1c773 ("mm/damon/core: introduce damos quota
goal metrics for memory node utilization") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [485a9149ad406e00949327a3231b9084d7073706]
stable/6.18: [34902f2cbcc8d218f64f0ff827c131f26ba01630]
stable/7.3: [dd5f656874190a4d4590cb741fec6f7b14cedf08]

CVE-2026-138898: mm/madvise: skip zone device folios in cold/pageout PMD range

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138898

Introduced by commit a30b48b ("mm/migrate_device: implement THP
migration of zone device pages") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ab7ace574f3da7f167fe1883116480a00c52150c]
stable/7.3: [c30bf2e8df833c5a8d235f31f90b695cbd6f3101]

CVE-2026-138899: mm/huge_memory: skip zone device folios in
madvise_free_huge_pmd()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138899

Introduced by commit a30b48b ("mm/migrate_device: implement THP
migration of zone device pages") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3a09df924fa2ba75ac80acb9bce4eed79be218fa]
stable/7.3: [79b8838922c0f2eb2a7e58b5b4185d9d92992fed]

CVE-2026-138900: mm/mempolicy: take a cpuset cookie for the interleave
node count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138900

Introduced by commit c00b6b9 ("mm/vmalloc: introduce
alloc_pages_bulk_array_mempolicy to accelerate memory allocation") in
v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bbeeb4a29dc4ca6ac18ab3bafa3728bc984a4cde]
stable/6.1: [07acce0a02ccc67e7702d9be610b729ef449874a]
stable/6.12: [ad7b8f3cfdf63a9a0d74850ff7c9b035d93968ba]
stable/6.18: [1140b3a60d9d8a4ad32381077a8e3d3fa8f4d0bf]
stable/6.6: [9c74c3161dd6217aae0941b83e7ac7a4b77a7901]
stable/7.3: [8645813dad5bb05e2ef57eda0f195f2a2072b831]

CVE-2026-138901: PCI/DOE: Fix double free of a duplicate feature's sysfs name

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138901

Introduced by commit 2311ab1 ("PCI/DOE: Expose DOE features via
sysfs") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [624ee129620a054466b6a29d98cd7a40ccc239cd]
stable/6.18: [5ed7a6aed407e83d7a5b4972bd553d764544b7ab]
stable/7.3: [5ad79778884bb2a69378e5a03c51a4d334d68350]

CVE-2026-138902: ASoC: codecs: rt5682s: disable jack detection work on shutdown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138902

Introduced by commit c07ac3e ("ASoC: rt5682s: Fix the wrong jack type
detected") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca552e3140e736ed6704fe5d47439d8f2d40b42e]
stable/6.12: [9e374b805d4baa843d4fddf7fb638da1149b9bbe]
stable/6.18: [097a336a2dcd0a93842b7a80bbe2fc0745b78941]
stable/7.3: [4771f7d61e0691861aba4ae85b9dc2b5c0f6f449]

CVE-2026-138903: spi: atmel-quadspi: balance runtime PM and pclk
across system sleep

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138903

Introduced by commit 5af4220 ("spi: atmel-quadspi: Add support for
sama7g5 QSPI") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [717e45f97246d1070cdf86ccd7a0fb872b45933a]
stable/6.18: [f4c1ad28c3c1be700de6ab5f46402ec8a612e965]
stable/7.3: [9241db627f3a5ba923f4626ce2995644a35300d5]

CVE-2026-138904: media: hantro: disable runtime PM before hardware teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138904

Introduced by commit ea71631 ("media: hantro: add support for reset
lines") in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8e26d4c20ed218db6c3123480a4a4e2545680566]
stable/6.1: [224798229bb0dc6155425fe9cfbbcf453768c4dc]
stable/6.12: [94689cf56fe676a1989adb0bdc8405cbd6b74f66]
stable/6.18: [6c01b58b23f95bd4ce98ff01e1a07b88ecd683f6]
stable/6.6: [17d82bf07b4fc8339c91771bc2e8551204c00e99]
stable/7.3: [670d40b2461230cece418a87b399d1a2c69f583c]

CVE-2026-138905: media: vicodec: fix NULL deref on oversized frame

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138905

Introduced by commit 3b15f68 ("media: vicodec: Add support for
resolution change event.") in v5.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c657eb609197e289b054bc2c4e86a0fc32dd7ebe]
stable/5.10: [ed06bca3414b045dd29a0a5ca65e64e83e0b5373]
stable/5.15: [7347bd55fdc61db467400439a038a38ff69bc041]
stable/6.1: [5dfb45a44264484dd6cdb82c8e9bdefd4d091842]
stable/6.12: [563dfdc969c1bf63e4ace17a53aaaedd59595a01]
stable/6.18: [855012e5e1bb64b7f7e50422c02b2ebdcd872657]
stable/6.6: [8a2486fbd2fb552a89adbfe7bd4e4437f9bdb1f7]
stable/7.3: [b6f62366bc014a3a20fa0a3c42e51cadd198fb41]

CVE-2026-138906: media: verisilicon: rockchip: Fix leaks in init

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138906

Introduced by commit 727a400 ("media: verisilicon: Add Rockchip AV1
decoder") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [96f6b5e2295996a9e2dd1e2382d3872f98cbb554]
stable/6.12: [a8a3184bc0e2aedb5b28683f11550f340f78d3d4]
stable/6.18: [1c1507214f15d0047d248e0e8207595546f676c6]
stable/6.6: [6f8edaf6529ef96999a6f8a44651ca42a8b62d9e]
stable/7.3: [4e7f4f372e0b214b567569bb9e6b1a6f6f54ba25]

CVE-2026-138907: media: mediatek: jpeg: Avoid context access after job finish

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138907

Introduced by commit 45f13a5 ("media: platform: Add jpeg enc feature")
in v5.10-rc1.
Introduced by commit 5827e4b ("media: platform: Improve power on and
power off flow") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c7f31405b76acd95a628c834ee8a2d6da439782]
stable/5.10: [7e551afe3a5e9ad4f2b0258bbcdb963b61237070]
stable/5.15: [c5453ee719cdb222fab8306f48324eacf34501b4]
stable/6.1: [7950f166957e1b4fedbe80bb717e69df94ba93bf]
stable/6.12: [5da36fa408bb96a3e65dd1b5cc3f10ded3fed126]
stable/6.18: [e0dd33d541a80fb88527d09d910b9f2e7e05c167]
stable/6.6: [38c433a0ec83a133daecbd4f380ec22a219f600a]
stable/7.3: [a2455ad533b121bf256392c6cd7cf205457a001e]

CVE-2026-138908: media: mediatek: vcodec: destroy core workqueue on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138908

Introduced by commit 365e4ba ("media: mtk-vcodec: Add work queue for
core hardware decode") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ceb6e96122e1013550f378c738e621a6e82d246b]
stable/6.1: [9f31316af2d883ca4026dae1377021107b3a56b0]
stable/6.12: [58bb8bcaed349674642d567f70c49ca71e46f32c]
stable/6.18: [2ebeb7f74276b0ef18cd8d096b645f80193a35fa]
stable/6.6: [5a9cc568df3cb186cc808243f2153875b028a41c]
stable/7.3: [5fcb8302045bca7c4ff851356ff54bb1a2897cf1]

CVE-2026-138909: media: rkvdec: do not destroy borrowed SRAM pool

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138909

Introduced by commit e5640db ("media: rkvdec: Add RCB and SRAM
support") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19449e913cf0cb866957fe7ddc9b357f7244d079]
stable/7.3: [54e5aa1854d2c22cb6a95d40e6d5af675e5008ff]

CVE-2026-138910: media: mtk-jpeg: Fix runtime PM leak in mtk_jpegdec_worker()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138910

Introduced by commit dedc215 ("media: mtk-jpegdec: add jpeg decode
worker interface") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [befd4506174addc5e85641b4ef304c9247b48c55]
stable/6.12: [82d35074100024399798c4d47d8cd78b6a92af37]
stable/6.18: [a210840ed70921f04e7c74074950a3da1bbc5e2f]
stable/6.6: [09ad627493769b80d5adbf0e8d6fcbb01f03f227]
stable/7.3: [be02c5649ce74d701cf8dacfe850700c0ee3b5b3]

CVE-2026-138911: media: mediatek: vpu: free IRQ before destroying
watchdog workqueue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138911

Introduced by commit 3003a18 ("[media] VPU: mediatek: support Mediatek
VPU") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2c50b58d4105f6dbaa36d6306087954b9100e9ae]
stable/5.10: [1a876c18f4831f66aa4a86b99e3adf6562d7dfdb]
stable/5.15: [3a587dfb8c61352041d2b32da02c6e45de32c458]
stable/6.1: [9853bb3210e781913d97691ee501324b8db5d399]
stable/6.12: [2590068009d684c3f7f3511b98a2d20ac688e730]
stable/6.18: [bf8913279f3ea5901ca6ca7e25d24adf7ce49de5]
stable/6.6: [2ac7e12a4f0d39c56e4f51dbf7838cd93dc16dc7]
stable/7.3: [df79221ab69e8a08ecc7efc9455c6df28347ef33]

CVE-2026-138912: media: amphion: prevent unbind while video instances are open

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138912

Introduced by commit 9f599f3 ("media: amphion: add vpu core driver")
in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [96ea6bc6835f1b18b75303d536a7f9a3829c9bc1]
stable/6.1: [2c746ec16770e4a51a7838d86568d7c4c70d1654]
stable/6.12: [2433cdd2ff18b143e26d4e4f3399dbad68544fd9]
stable/6.18: [eb0a592ae6629ced47a52b3bb8b03f17f7b66103]
stable/6.6: [8421b788a2a9e20730bb8a2972ca74a4a2fd783e]
stable/7.3: [70e8f46a3af1e5562ed1a9c2d6b5ff145d8caaa1]

CVE-2026-138913: media: amphion: drain message work before releasing core state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138913

Introduced by commit 9f599f3 ("media: amphion: add vpu core driver")
in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ec95ae226f240ed657834fe4114abb7067e1af2d]
stable/6.1: [dea947c5bcf69d528aad321ceb22c51451c3bd2b]
stable/6.12: [da18ffe1cd0a45fbb854be4bf9555f511747c8b3]
stable/6.18: [4fc56ebae1e1f58f2e49a736e67dc7b0944f796c]
stable/6.6: [81e0d433dc5ed69876310fb6511833354c9a951d]
stable/7.3: [8124688da2569df407b5ae460e34f7add4c0170f]

CVE-2026-138914: media: meson: vdec: size capture planes from the aligned canvas

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138914

Introduced by commit 3e7f51b ("media: meson: add v4l2 m2m video
decoder driver") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3a805dd5a83ba8c85e2085d3411eb9975e0aea4]
stable/5.10: [c587de78ffa123d17a93026d78da7e76823cc4e0]
stable/5.15: [cb46dc57d169509e69a3e218e970785c2b79f7f8]
stable/6.1: [6668d9052231ae3daf6c8bfc8f6d379f1f35ffd5]
stable/6.12: [10a7475bc6d1cef7d5c1e7f27c8de4a011ebbbed]
stable/6.18: [b186accb1d7d8f9aa7b5183d7eb9ff26ac568ce3]
stable/6.6: [0d6bc58d7f319c63f8525efb630de1ce55b7d780]
stable/7.3: [2f643182e4feef3a41bec2dd98c1294750392326]

CVE-2026-138915: media: chips-media: wave5: Balance runtime PM on
encoder close errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138915

Introduced by commit 2092b38 ("media: chips-media: wave5: Support
runtime suspend/resume") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4009daa5d9a72a67dd497bb4546632b2506a3650]
stable/6.18: [df569382cf48e3de2aae00d2d6a0c47a06695b51]
stable/7.3: [7c67c2c59d81f152f23df8b68989a68c2429b303]

CVE-2026-138916: media: chips-media: wave5: Handle polling IRQ thread failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138916

Introduced by commit e66ff2b ("media: chips-media: wave5: Fix Null
reference while testing fluster") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [1d563e3d718a1c7c16355843374fbdd4c798ac66]
stable/6.12: [5c3762f905d1d3488cbf856ec786680dc851b16e]
stable/6.18: [b683d0501f8b74f705d776c0b6551a7d8f24f381]
stable/7.3: [b981241852228f15e6f5c598ffa32074a7af1d21]

CVE-2026-138917: media: rockchip: rga: quiesce IRQ before releasing m2m state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138917

Introduced by commit f7e7b48 ("[media] rockchip/rga: v4l2 m2m
support") in v4.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a875c43dd95ee4f9c4e3e5ae1cb8362cc6d7817d]
stable/5.10: [24c746f6a40cd2eb226b8c685fb5ce84d36f949a]
stable/5.15: [2aefb26c4fea2b15f9256d31fa3c5b5401b9068b]
stable/6.1: [a2305c6d4035c9f55c12f013fb73555f8781f330]
stable/6.12: [a062de9e6ced791ad1c2ca562af1fb74f97d8fc9]
stable/6.18: [bb98267ad9223310bc5f1ca9cad7723f1f3648eb]
stable/6.6: [56fe8d942d7d5f177361666c51d93fc7c9ca3991]
stable/7.3: [9c8fb069ed9779a59b3966ff4c608c0fc183a7dd]

CVE-2026-138918: KVM: arm64: Pin the host vCPU before adjusting its PC
under pKVM

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138918

Introduced by commit efa1368 ("KVM: arm64: Commit exceptions from
KVM_SET_VCPU_EVENTS immediately") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2bb5f5c67a95ac97fcd6859dab51be421cf26fe]
stable/6.18: [4bdb56562a9775a2d4868e4b21d8a49707ca9e8a]
stable/7.3: [cc87321f8a139cde8aa72f9bbbbed20c4c6104fa]

CVE-2026-138919: KVM: arm64: Validate the host vCPU's VM before
reading it under pKVM

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138919

Introduced by commit ea7fc1b ("KVM: arm64: Introduce MTE VM feature")
in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cf533b4d3630b229d78ad55567c5db2f365052a2]
stable/6.12: [078018bdbdffbaf0c2f310942b0d584f0b6c8a24]
stable/6.18: [21b1af61dafd5e7c8583a38860babe768f5f5536]
stable/6.6: [15187ba9c3954d54a7b8a5445535ae0776e2dbb3]
stable/7.3: [71b0d6f368401cc1627b06ba2cb89c9a8d296e78]

CVE-2026-138920: hwrng: ba431 - fix reported byte count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138920

Introduced by commit 0289e9b ("hwrng: ba431 - add support for BA431
hwrng") in v5.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7e638679883ceff5b6e7b6dcad09c21a105e941f]
stable/5.10: [b6981891db86d6118376c7f0855b596abba0b058]
stable/5.15: [8bbbbd7792917549a6dab0c5a4aceed65cd33e3c]
stable/6.1: [9c8dd6965dd6b81ba38fee1b0faaa024a87fa48e]
stable/6.12: [a22f19c4abb96768963ae22ec4daad39c9d5f673]
stable/6.18: [99cfdc3715846ce5ba03441decfce1eb83dade17]
stable/6.6: [534b35df30aa0e0415a5e07a22d2bdfefada2374]
stable/7.3: [0b9f7ad25e722e20bcb27c208320453f3425ce21]

CVE-2026-138921: crypto: caam - fix double-free in caam_rsa_set_priv_key_form()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138921

Introduced by commit 52e26d7 ("crypto: caam - add support for RSA key
form 2") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a91d9346a70b68f77884cba9d9ec3b70f96bf9d2]
stable/5.10: [068e85ed81838a9d98c3018d532402dbd360fd1f]
stable/5.15: [35b3176839fa1842ae1a6e3b2bbbc37d34237614]
stable/6.1: [a5e1e36dace783c8d1688a299a3919f4d624217d]
stable/6.12: [e7a5cea8804f1210fe45c3a0281b11943c58553f]
stable/6.18: [f3e503a31d3cfdc8fae1baeb0ad5ba8471ceea9d]
stable/6.6: [ad78e2cd8b4dde0b8c52bb5227e09faf3f49b939]
stable/7.3: [523eb58df5c11531a99f2e75d08e10f20cc28565]

CVE-2026-138922: crypto: sa2ul - Fix HMAC key preparation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138922

Introduced by commit 3bf5337 ("crypto: sha256 - Use the partial block
API") in v6.16-rc1.
Introduced by commit d2c8ac1 ("crypto: sa2ul - Add AEAD algorithm
support") in v5.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [780cd10c8e78f97ed768be229acff0ffd5483477]
stable/6.18: [15797b618528bd2e7b94e8aac167f5ae23e24e1a]
stable/7.3: [09da3a7fe7951e7659ee924d79db38812064d666]

CVE-2026-138923: media: uvcvideo: Fix NULL deref on events for
uninitialized controls

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138923

Introduced by commit e5225c8 ("media: uvcvideo: Send a control event
when a Control Change interrupt arrives") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [daa379e2b74d6c10ba4e3b56eeca5aa8c8704fca]
stable/5.10: [0fb0cd06aeb77012055079fd918c51afa1e2f645]
stable/5.15: [e380bb5ea2c143d1618b16ba3475f4e9dfacf247]
stable/6.1: [211d6ac1ae13141b17a5fd0ec25daf87df9d4e78]
stable/6.12: [4bb37004309e7d372d371af110fa8cd993162bdd]
stable/6.18: [72af96b39afd6faa77d037080a15405336acd05c]
stable/6.6: [3f8d3d4c57f2e8f976e841f904efbf9aec7f63dd]
stable/7.3: [2de2a3831765bdbae600057f9ac0ea6ee795d4cc]

CVE-2026-138924: pps: generators: stop the generator on unregister

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138924

Introduced by commit 86b525b ("drivers pps: add PPS generators
support") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3e75af9f41c7509884d0955245dec2b791287e8c]
stable/6.18: [aaed8f7c2a65319745bd969e2e2dbbd13a2e45dc]
stable/7.3: [de19ed83caaa891a8e2ff8b658003650bcea7691]

CVE-2026-138925: dm-writecache: fix REQ_FUA processing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138925

Introduced by commit c100532 ("dm writecache: handle REQ_FUA") in v5.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [c0df022cb0fa2bbee74bd9b90c66790bcd4e3050]
stable/5.15: [1b4a9831a4003362032dab20699947fb6431b205]
stable/6.1: [bd280f2da9dc68c0256786fa987e4e0c3c2347f6]
stable/6.12: [d57833edee5838ab869241a6f6f404d88ef97dde]
stable/6.18: [bfef7c3b8be1f1838177df659643a82400d29b14]
stable/6.6: [6f615614b7679feffa633dd1612522dc556270f9]
stable/7.3: [73e821b4b5ee9b6000b25a5d375fe416cbb2fa88]

CVE-2026-138926: dm: fix a bug in dm_accept_partial_bio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138926

Introduced by commit 8b211aa ("dm: add two stage requeue mechanism")
in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a279804752e6c767b7f9ecbb32a15bdfd2b80aea]
stable/6.1: [423436c324664aa98dcfca2042832eba3a9c746d]
stable/6.12: [ae3cf25c6fbed9ad71d5cdb5409d0f5f9bdd9d51]
stable/6.18: [affc1ebd65f517897f1c092fb87f2c42f0fc41f5]
stable/6.6: [182b0763365ddf3a7254a6df7a125ebb361499a2]
stable/7.3: [16802c8e3d7f63833f8bb96d159450544c529e50]

CVE-2026-138927: media: rtl28xxu: fix SDR platform device leak

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138927

Introduced by commit a2f7f22 ("[media] rtl28xxu: switch SDR module to
platform driver") in v4.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [083a92996598a5080965f1baa84175082e14a45b]
stable/5.10: [81796d0b0649aa91d25673e7fafdfbf024dc5959]
stable/5.15: [0996f38a828777b8b855c68933340b206d09ec41]
stable/6.1: [e0c57a937c4cf57ee241d744cb787b113889bd8f]
stable/6.12: [65939ff0f95451078879bfafaff83266ed4c5095]
stable/6.18: [e4686b15bb97fe56231b12dcc309b68d1e586775]
stable/6.6: [ab2772b2d5771d45c6b84d4e3ef0c754dc57cca7]
stable/7.3: [dd3af412de04c5253ff863c295ff53cd7628d4dd]

CVE-2026-138928: media: tw686x: fix V4L2 device lifetime on probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138928

Introduced by commit 704a84c ("[media] media: Support
Intersil/Techwell TW686x-based video capture cards") in v4.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce6c6dd632b3b4a2c2bfc9efd8f656f4d2137dbd]
stable/5.10: [3cf093341c49293e3ca9d43a7053753fcb6532fa]
stable/5.15: [b407fbdb19ac4e79cd58fcaaa0f00d619db7e48d]
stable/6.1: [5f6c914516b4c0b1bd18d4122ee6d01b05339e3a]
stable/6.12: [75e716e458f3093ee5cf5d38383b08c43821f435]
stable/6.18: [c1b1e81ed8b2bae7299243c5722332451b0c3338]
stable/6.6: [bd24b2b9f49f4b00c8217d01f636d1f3c5913661]
stable/7.3: [546536807ad441e63c92ee902860318e245182c1]

CVE-2026-138929: media: mali-c55: Check the parameters buffer address
before copying

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138929

Introduced by commit d5f281f ("media: mali-c55: Add Mali-C55 ISP
driver") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [901d72d26b6dc135a41e3901b4690de124665d18]
stable/7.3: [d9be08094c526cedb05f8068889c6bbfc757fe2a]

CVE-2026-138930: media: mali-c55: Free the ISP control handler on unregister

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138930

Introduced by commit d5f281f ("media: mali-c55: Add Mali-C55 ISP
driver") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5f09aaf3fbc0d592df65c1aaa2ad113e56940070]
stable/7.3: [60ce0c7ad6661577e2f3c6bbd5c5061a492b6f44]

CVE-2026-138931: media: v4l2-isp: reject zero-sized parameter blocks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138931

Introduced by commit 3cb6de6 ("media: v4l2-core: Introduce
v4l2-isp.c") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [43ba38e1e02bbfbe99d3c4145df3c24797586c97]
stable/7.3: [db7fce6eb2a7699cb583ba07ad4e78dbd23d750a]

CVE-2026-138932: staging: rtl8723bs: fix RX buffer OOB write from
device-reported length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138932

Introduced by commit 554c0a3 ("staging: Add rtl8723bs sdio wifi
driver") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c52929073fccbc149267a2fd7458626a7e9abcfc]
stable/5.10: [9350d13427d0a4474eaccfb210e410579f8e5813]
stable/5.15: [47d002350caf3fcfb12e4555782fd78ccfcc5105]
stable/6.1: [61d254aebdd5971b32a94bbd08388112615f7e86]
stable/6.12: [5ce411b4b92ff923fbb956f63052665cf1b3d7ef]
stable/6.18: [07a1b080c5a514449406f4c5842e6dd0d7b8b0df]
stable/6.6: [a57be7f9545d68fba5f1958692a7a8356e7d67c3]
stable/7.3: [ced1565397ddc42cb324d4d616698f494049eafc]

CVE-2026-138933: drm/msm/dsi: Fix VM leak in dsi_tx_buf_alloc_6g()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138933

Introduced by commit 5e05be7 ("drm/msm/dsi: free TX buffer in unbind")
in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [ab91ba61871a896ca2ecc6e048d80a152136da44]
stable/6.1: [7c162b45a19c3cc1e633c8be7167acd65ed3b91d]
stable/6.12: [5758338c8c762410f0b8042bc03a4a485e4e8e55]
stable/6.18: [c4a692585615f76c8ac421015285cfd13a2f0969]
stable/6.6: [1da57667eb8421dfff4ad307cb2cc2436aaaf448]
stable/7.3: [419c7a3d1dcbfb9fee0c9c0ad5b9cff281e0b470]

CVE-2026-138934: drm/msm/hdmi_bridge: Correct poweroff/audio cleanup
order in post_disable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138934

Introduced by commit c0c0d9e ("drm/msm: hdmi audio support") in v3.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0499f0576e4442d67c164119f9d7f75d3cc945e7]
stable/5.10: [f1d2a9e891a57c6feef7c548158b0bb60b2b89bc]
stable/5.15: [04f32380f6326e8635e808579affb27923e0fa16]
stable/6.1: [509eac18948221cfa6915b412a8201db00495777]
stable/6.12: [75242ebb72ebbb2f99e82d11227f48e123431f33]
stable/6.18: [fd021c57e2c6a673ef9b66a54605a988d8925213]
stable/6.6: [ca5d90ae9ad38fd1ff23d2ca06a5ebdf60c31f5f]
stable/7.3: [86765e3827c5f4883fc5485e66fb730fbba8ddc6]

CVE-2026-138935: i3c: master: adi: free the IRQ before unregistering the master

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138935

Introduced by commit a79ac2c ("i3c: master: Add driver for Analog
Devices I3C Controller IP") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c1e2d90aa452764df66bb1dd774aa0d06d89cc8]
stable/6.18: [d4e9b82ddc6fded1bbcc0b7453fce6b06738ff0b]
stable/7.3: [1d9f1c71725d3e18ee4f2351bde68fff1d0c3f57]

CVE-2026-138936: nilfs2: ignore non-fatal signals during synchronous
log write wait

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138936

Introduced by commit 9ff0512 ("nilfs2: segment constructor") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7131aaa74bcc7c9da1f1d1c8724da75c775557a0]
stable/5.10: [7b2212493132a026910f68625ecfe0a7fc3278b2]
stable/5.15: [2bc40fd80bddd495e8bcdab552a47db4f6c0ba0a]
stable/6.1: [8192fccc93a66c63c55e20261d6338d9f89e9d6f]
stable/6.12: [178d0e7bcfdd34c7846f2f19bea182f9075682a8]
stable/6.18: [5906e880cdf55ab7ebc2bf6446c543c7cfef2a89]
stable/6.6: [06f43647ba1e3a053e7efb56b55597fe7df17baf]
stable/7.3: [ed5ef3f88c235d06c438678a641eb0ec5fdc8801]

CVE-2026-138937: nilfs2: clear dirty flag on bdev buffers on log write failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138937

Introduced by commit 68142cb ("nilfs2: do not call inode_attach_wb()
directly") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6faad04a002603d800134398fcd042b403b32d35]
stable/6.12: [a8377f82a969fe5e2230306b14dcbcc74086d9c2]
stable/6.18: [1a84e432d44262c36ae3dcc2aa6331a879ba1612]
stable/7.3: [4dfa8994b7082ee56deccbc33ba508089d420f6f]

CVE-2026-138938: pseries/plpks: clear SED key data after use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138938

Introduced by commit ec8cf23 ("powerpc/pseries: PLPKS SED Opal
keystore support") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [217ba01e5b9096091acc2c1a3776cb3eb88c00ff]
stable/6.12: [bed0159832b6ea0796b8e2ce6b74fd601cae9cdc]
stable/6.18: [19f0f175168ef8b670dabbb14092e82b6a3542bc]
stable/7.3: [d16d652ff50dd27686eeec7e903b20f363fc7e27]

CVE-2026-138939: pseries/plpks: clear sensitive buffers in wrapping operations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138939

Introduced by commit 133aa79 ("pseries/plpks: add HCALLs for PowerVM
Key Wrapping Module") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [203695c109e37d8fe3531844218f75b98eef8e1f]
stable/7.3: [d4d9c131624d4204b4e9faf5df01af18ace14a7d]

CVE-2026-138940: pseries/plpks: clear sensitive PLPKS buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138940

Introduced by commit 2454a7a ("powerpc/pseries: define driver for
Platform KeyStore") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fe18716ff314eb32299048fd64242d31b4e852cf]
stable/6.1: [b07af511bb251c2dd1b6bc58427ccc3b117f027f]
stable/6.12: [06d8eacaab40104958df1515b76875df5dd94ae0]
stable/6.18: [7a7140990a00482e5f58a86c7b2848f028614e5d]
stable/6.6: [b47dc46387d4f51a9abaa7a69a640b230f61b5d7]
stable/7.3: [995849e64c032d147880e4adf00fdf264214ce83]

CVE-2026-138941: powerpc/bpf: fix buffer overflow in JIT for large BPF programs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138941

Introduced by commit 0ffdbce ("powerpc/bpf: Handle large branch ranges
with BPF_EXIT") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [78ce55b7913a78e1687306668e078b86bc6508ee]
stable/6.1: [b17348a6187b348bc30b74dbc207b98c72dd7b26]
stable/6.12: [5d79818c18172beedb9e1121496ee15bd195ff93]
stable/6.18: [3b9710e1d312bf0c3b48e1e1f121255ff3346e25]
stable/6.6: [033a1e4f56c29b4244d4f504f4b7704dfefa7afd]
stable/7.3: [0e7ec5fe2fc914e611cd0f9cfeb76a17ffbf5d6f]

CVE-2026-138942: powerpc64/bpf: fix percpu private stack leak on JIT failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138942

Introduced by commit 156d985 ("powerpc64/bpf: Implement JIT support
for private stack") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [24affb84d98e6b37b276aa57e5dd25ad93458cea]
stable/7.3: [67511cced5a1b9e4f1787b0ea1e53ca076f42639]

CVE-2026-138943: media: iris: Fix iova allocation from restrict region

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138943

Introduced by commit d7378f8 ("media: iris: introduce iris core state
management with shared queues") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [200473c198b201c308dfb916fb3233074d9407fa]
stable/6.18: [d5836528b3adcd36fb7cd01c47fba49145341a65]
stable/7.3: [190082e89a42776d653df54a59937b02b6bce52b]

CVE-2026-138944: media: venus: Fix iova allocation from restrict region

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138944

Introduced by commit af2c383 ("[media] media: venus: adding core part
and helper functions") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [953439251b596cee039fbfeaffeb1d88a4b40f43]
stable/6.18: [5880a91e8119488d4e6f788eb4f1f7cec62ff3a5]
stable/7.3: [c2ffe9ae9db1382ac59274eaffbed2f493698d41]

CVE-2026-138945: media: qcom: camss: vfe: Fix VFE reset while another
line is streaming

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138945

Introduced by commit 7319cdf ("media: camss: Add support for VFE
hardware version Titan 170") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e5d4b0e69a4017fd39354499c9d7583f625f0524]
stable/5.15: [04c715be88729b63dfbe4e49b83d1a45aa390f10]
stable/6.1: [c5bd5b3fdd167d19ed14cb2e5997c14eb1aa32ca]
stable/6.12: [d5a82968ecc160bc48063912cf9e16f2c5ddd871]
stable/6.18: [f73b13bd811b876f9481697e9b197f28ad11e646]
stable/6.6: [3d05f99ba9488e0436869347f598fcc9a3773762]
stable/7.3: [bb1d103df3c398f7775f488f85f0aa94060a4b94]

CVE-2026-138946: cxl/acpi: Check ACPI companion before use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138946

Introduced by commit 7d4b5ca ("cxl/acpi: Add downstream port data to
cxl_port instances") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [371c2ad1624283b6c7a62a28199f5161d388a738]
stable/5.15: [de1140a7619e6d056378fc2dccc1a5bc54d3572e]
stable/6.1: [2e68745508945b9df5ad6715e89c3b9ecf3a6fa3]
stable/6.12: [ebbda0b1d5fdce1db828504afcff87badaeac284]
stable/6.18: [b0f54c804cc0f8ea47ffef685de9c01666233e43]
stable/6.6: [db31479fa303799673a0dfa4134a98ee953eef59]
stable/7.3: [f0dd015ed8ced512f64b1fa320600b24c5161712]

CVE-2026-138947: fs/ntfs3: fix integer overflow in find_log_rec()
causing OOB read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138947

Introduced by commit b46acd6 ("fs/ntfs3: Add NTFS journal") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e2fcb0040b0b4097b2e97f3fbe77d3b66df9e816]
stable/5.15: [03f222fbeb55b5b3b95dd70dd1cdcb02895a7d86]
stable/6.1: [fb9dd65b3bd11c3e26920e2e9ec1fd8fe63d3ba3]
stable/6.12: [89579415a00b776698334586e6ecf01efd00049c]
stable/6.18: [5352e7447219bf7777aa0cffe0752f655d9a0060]
stable/6.6: [1921d296d3e79e188bed46592e0c84df6461cb99]
stable/7.3: [3d5dbe7706a9d58b8356731aaafefb8053711b27]

CVE-2026-138948: iio: accel: sca3000: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138948

Introduced by commit d6ae9f2 ("iio: sca3000: simplify with
spi_get_device_match_data()") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bee629c18a9389cfbbe182df954cf49a9066b383]
stable/7.3: [250a6a02dd7636ed84d7077cc13a184d9badf367]

CVE-2026-138949: iio: accel: adxl380: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138949

Introduced by commit df36de1 ("iio: accel: add ADXL380 driver") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f6d174e9fa5b265e7a0a6caa0c5b579bf899702]
stable/6.12: [de16c360141a8d2b7e1fd28e0902954ccfdb6d05]
stable/6.18: [f5977b1359625cdc6dd9130243af2019ca630992]
stable/7.3: [e5f828765e23541a120450ed7ac757292029f444]

CVE-2026-138950: iio: accel: adxl372: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138950

Introduced by commit 23d7428 ("iio: accel: adxl372: introduce
chip_info structure") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c72144098fa9205e9b1d08545e7d9b54a2e0aaf3]
stable/7.3: [003b5a5bf03127f104ec643eb35fd8604bf3bd6a]

CVE-2026-138951: iio: accel: adxl313: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138951

Introduced by commit d6e3ee7 ("iio: accel: adxl313: simplify with
spi_get_device_match_data()") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [defd4c0b29f1cd17caa5feebac33fc5fdf4e1916]
stable/6.12: [880a85d01493cc5c4fa24c8a3a8a6bfa91e30f72]
stable/6.18: [5381f1c9be61b7da2844ba118978959e5fd1694b]
stable/7.3: [30dc79cebd92896dd9f0ea8525811d27e7a8b6e6]

CVE-2026-138952: iio: adc: ti-ads7950: validate SPI match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138952

Introduced by commit ff0843c ("iio: adc: ti-ads7950: remove
chip_info[]") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6bdeaf23ef8062f4c38c025c50e524f1e4d59647]
stable/7.3: [ca56df9fda43636854df6110ccb1aba1f6acb857]

CVE-2026-138953: iio: adc: ti-ads131m02: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138953

Introduced by commit 4aa9122 ("iio: adc: Add TI ADS131M0x ADC driver")
in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f0e96713033e5fe5a7a232e2c3aa994a8d2862f]
stable/7.3: [3a34bf7c1fa8bc344a37259cc4d1edf91e160b01]

CVE-2026-138954: iio: adc: ti-ads1018: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138954

Introduced by commit bf0bba4 ("iio: adc: Add ti-ads1018 driver") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [156898c0f91aa731821d54fff910242f60b12e17]
stable/7.3: [a98835b8d3660a669f97d6ad17e2a2e44d1254be]

CVE-2026-138955: iio: adc: ti-adc128s052: validate SPI match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138955

Introduced by commit d5f0da0 ("iio: adc: ti-adc128s052: Switch to use
spi_get_device_match_data()") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4ac257f2fd2a9cac00e748486fa003b4e1cc453e]
stable/6.12: [458957dcb87f931a84ed56679c07f21e508c7b6e]
stable/6.18: [8953416b6218474aaaf61f2ff38b50ad32a7d64e]
stable/6.6: [ea6a1bc959bdf75c2f01f9d32acfc024eec092ec]
stable/7.3: [5db6a2fda705dea0fa4ecac8bacfab5a53057ada]

CVE-2026-138956: iio: adc: mcp3911: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138956

Introduced by commit 732ad34 ("iio: adc: mcp3911: add support for the
whole MCP39xx family") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d3410a48d5eb9dd8238099cb0ee368d12005a385]
stable/6.12: [365cf2ef7a0b6b9698d1d23274c3107df96e887e]
stable/6.18: [e5290017ad1c046554705c0b22dec97796dad02e]
stable/7.3: [f3a10618b0b3795f8a056b7fd2fad35d85e99d5a]

CVE-2026-138957: iio: adc: max11205: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138957

Introduced by commit bf3c855 ("iio: adc: max11205: simplify with
spi_get_device_match_data()") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a07b5db685b2a3084240f9b4a9ee44f3b478c6e3]
stable/6.12: [fc83dadf1677ea6d85d6aec5f8dd19c285590e7a]
stable/6.18: [3c35aa8d9ead9906b8f4a04d15416e36f3302743]
stable/7.3: [fac39c779d144cfcf7977b115f6f67492232d877]

CVE-2026-138958: iio: adc: ad7768-1: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138958

Introduced by commit fa087f5 ("iio: adc: ad7768-1: introduce chip info
for future multidevice support") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e29630bd463eb40e2e86fe45a565fb1d636ac822]
stable/7.3: [38702d00195c5f2aedc474d06b5c5e4e2052198e]

CVE-2026-138959: iio: adc: ad7606: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138959

Introduced by commit bc69e9f ("iio: adc: ad7606: Add compatibility to
fw_nodes") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7830650d5293a0f412a869225262ca51b661e49f]
stable/6.18: [f4ca846273cfe403f2907215e85c4db21b00ffbd]
stable/7.3: [864f9a04801aa997ca170384f8ef9690128a665a]

CVE-2026-138960: iio: adc: ad7192: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138960

Introduced by commit c3708c8 ("iio: adc: ad7192: Convert from of
specific to fwnode property handling") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [7f7a119a370ecf6c8d4ab9e9ee0a8cdd77afedd3]
stable/6.12: [ae7f8d1c3db54cc6ac60ea0effdf0cf226b019b8]
stable/6.18: [077c2865c8382b21e43f76d6078371f80e3b08fa]
stable/6.6: [2129f6902e7ccdff086df5848328154bae1caf4b]
stable/7.3: [30e229f0e12b91188966b7ffd1a20b9a182fca65]

CVE-2026-138961: iio: pressure: bmp280: validate SPI match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138961

Introduced by commit faac4dd ("iio: pressure: bmp280: Use
spi_get_device_match_data()") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [206fc54554c28d76c5d8f66091b846ef1dd88f64]
stable/6.12: [71c63820b641d1af1a8286bc6b5aa7cfca634d50]
stable/6.18: [2d3d960463e0c0778faf242f64e49506eaa9952d]
stable/7.3: [b1720412284543b9573b76b9f06d1bbf2e527823]

CVE-2026-138962: iio: potentiometer: x9250: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138962

Introduced by commit 66bfc52 ("iio: potentiometer: Add support for the
Renesas X9250 potentiometers") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d13716e3defd5b8cec3ee2c27f4d9b7e01314067]
stable/6.12: [384d81172104ec346940c254e262f82795ea880e]
stable/6.18: [b46ccd625f991caf8d47929c1c2aebae4ada9754]
stable/6.6: [cd57aee351d06ab228d1c0ebec7917055f6f81b7]
stable/7.3: [83fd3f6d2899dc1c0aa18310001466473de235da]

CVE-2026-138963: iio: imu: adis16400: validate SPI match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138963

Introduced by commit 2ef920e ("iio: imu: adis16400: Use separate
structures rather than an array for chip info") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2c01a0a1c5550b4f502c7747c06d2e57a240cd87]
stable/6.18: [aafccd547ea2a330120ade63677a06dccd138282]
stable/7.3: [d0bca431e4884e3c46f7996f9847d4a2e6ae11bf]

CVE-2026-138964: iio: dac: mcp4821: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138964

Introduced by commit cdf3ecb ("iio: dac: driver for MCP4821") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6ac1faf4de61dcf27ffe8f2c25d96fe5f4b2886d]
stable/6.12: [a26a5c665b12d66534280b80f85aea3e27f7e196]
stable/6.18: [107c50c4f2a0eb3253cabd8793554f39a4b42550]
stable/7.3: [d694eabcc913d37ea370242e1de0ee0b226ba10f]

CVE-2026-138965: iio: dac: ad5755: validate SPI match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138965

Introduced by commit 62d3fb9 ("iio: dac: ad5755: make use of
of_device_id table") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [85e2c8ca7ac9e39a61e7fb18728918f6e966f439]
stable/6.12: [4fc25c41ff21b961b31fa1ffdd2add9996c08863]
stable/6.18: [1b8bf087120529f811d2691b21fa35fc15f08dca]
stable/7.3: [d1b39462450a4fbd976f7d960b342e1b91704cec]

CVE-2026-138966: iio: amplifiers: ad8366: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138966

Introduced by commit d5e02d0 ("iio: amplifiers: ad8366: add device
tree support") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a3f438368c596040efbc44aa8a65e4e5ef2f3847]
stable/7.3: [718f33eb441d36658ddc9346ee3f0704a664e68d]

CVE-2026-138967: ALSA: mpu401: shut down timer before freeing MPU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138967

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9332af5220d42341bb1446a62c545c0518e990ef]
stable/5.10: [79b4553a51b688f44acdb01eb0f29cbc32f27f8c]
stable/5.15: [8493740754194ad53d4f636bcb50336bcb1a8d8f]
stable/6.1: [61fe436a8c4f5a99a7b005f414fe7376e87c4e65]
stable/6.12: [c603b2366ce7682ccb21cbcb19fdfffb0f053d4c]
stable/6.18: [ef6d993762b2198a098f2a82a0da7c29418aad5b]
stable/6.6: [a86fb8659476d19743df6c62e4ec950930949d49]
stable/7.3: [80d81ab3f0195763831c6507affac77ea2835f16]

CVE-2026-138968: iommu/vt-d: Avoid out-of-range shift in
qi_desc_dev_iotlb_pasid()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138968

Introduced by commit f701c9f ("iommu/vt-d: Factor out invalidation
descriptor composition") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ddea230c9fc28d1f2090ceeab3d66ce2bea658e9]
stable/6.12: [46bfb435097bd730f1b687275a94ab0c13a65593]
stable/6.18: [e8168221d3c7d05b6533a36d9395aa27c578cba8]
stable/7.3: [675c26291463079931a076c06be111759574b3e0]

CVE-2026-138969: MIPS: mm: do not write a huge TLB entry when the probe misses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138969

Introduced by commit fd062c8 ("MIPS: TLB support for hugetlbfs.") in
v2.6.31-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0cb17268887e1df5c425ea052f5146b42d126323]
stable/5.10: [2783340d1f2403fe970eafee590b8ce13a36b8cb]
stable/5.15: [41e3406fb6bdacb76fe3de8e71c1ea0e56c76e8e]
stable/6.1: [926d99c2299b655f452b07ca946255ce6d5abaad]
stable/6.12: [bc977f434e9e7d0ce7f065ff18eba71e73e5f854]
stable/6.18: [6407390b5aa1303536508c37a054696bdd30598f]
stable/6.6: [dd799bae4c1898dd3ee810ade13c6ba4b0974aaa]
stable/7.3: [0a75547e19098e276f9fec563ceaee694b9610fe]

CVE-2026-138970: MIPS: mm: align hugetlb mappings in arch_get_unmapped_area()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138970

Introduced by commit 7bd3f1e ("mm: make hugetlb mappings go through
mm_get_unmapped_area_vmflags") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [975d4a6a6d4d23a39e2f49cafcc082d937960bc4]
stable/6.18: [b37f9d7dbb25d71f16bae7f38197db4abb7a4ba7]
stable/7.3: [93ed028d8fbd19c9c984dfbc01af2baf783ee4a9]

CVE-2026-138971: peci: npcm: Initialize state before requesting IRQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138971

Introduced by commit 3e16184 ("peci: Add peci-npcm controller driver")
in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [425125e6d408b5969afb99c3e95a391f1f1ad81d]
stable/6.12: [bc0aa354dc779c755150045e2b118565fe1d0767]
stable/6.18: [22ab7528546668f06a9c1b5ec1360ce197dc2da4]
stable/6.6: [f754d0e8b2e1c7d9f9b12c71af72c4932a7024b7]
stable/7.3: [4ae66b04206f25235fcfe472fa49a6e2c0090ef6]

CVE-2026-138972: peci: aspeed: Initialize state before requesting IRQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138972

Introduced by commit a85e4c5 ("peci: Add peci-aspeed controller
driver") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [61cf765b654b76a62510269521a65e4e4a488f4c]
stable/6.1: [f1eaab09160efd88494a179eb7d8ea704cf3a6f7]
stable/6.12: [d1a16db5c5fc37c8d645629497f6e2870a268cc0]
stable/6.18: [730424642a1719e3b5f080ffecb0aa2bdffbfce7]
stable/6.6: [cdf3eab75f3502468e72e5f9dd93e512d2dda3bd]
stable/7.3: [8b5d12700e23de8cc7496973c51805b6d6c4764f]

CVE-2026-138973: dcache: report a Tasks-RCU quiescent state in dentry_kill()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138973

Introduced by commit 9c5f1d3 ("dcache: move cond_resched() into the
end of __dentry_kill()") in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a647a53bc89a046bee4a12a0a5627f2dfaaef807]
stable/5.10: [d317dcc35da37259653d8082d48e9e1c49956668]
stable/5.15: [918b90d2cda7c81ae4c5e47ee1e2d24fce8914ce]
stable/6.1: [4914663dc5abfb3205ddf43586e7aeed08408be3]
stable/6.12: [a7c82e4ded7a8db5812275d33338c4b60837ae39]
stable/6.18: [07d54cfeba41db246bf72642fc8516aa5f265c0e]
stable/6.6: [c3a52ae8d5c2d64616e57baeb9cc92c619bb161b]
stable/7.3: [e8bcf91b79298ba1d30da616b70cb1c1fcc7b2e7]

CVE-2026-138974: mtd: maps: l440gx: Fix double put of the PM device in
init_l440gx()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138974

Introduced by commit dd8e9ed ("[MTD] Switch to pci_get_device and do
ref counting") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e6ca524ee5b2705be30ea19ce2e55122d9f9ed8f]
stable/5.10: [8e3b522c60ce2ed4d38ba79cbaf6606e30939517]
stable/5.15: [089b59200a5308d64912bcc1e7a988c152d17f75]
stable/6.1: [4f856772a34d86b5097d03d5109a02f53a1fadfc]
stable/6.12: [de587b7dd1269be9b83d418ffd3007203044dc2d]
stable/6.18: [9544576610d5d5aa20f41239040aaf7dc1cfb4c9]
stable/6.6: [5950e2d960b5dfde97fbc827fc465d8811fcbdbc]
stable/7.3: [2a22243c1247634ad8f0622759a1f0cf52d68285]

CVE-2026-138975: mtd: maps: l440gx: Fix double put of the ISA bridge
in init_l440gx()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138975

Introduced by commit dd8e9ed ("[MTD] Switch to pci_get_device and do
ref counting") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [521ad948e04934b2d70ae899bc016bbb38802e90]
stable/5.10: [f0b7aa007c8c3a587a06bc163e18bc20773844bc]
stable/5.15: [6c8b35a5cff11f789c840d6c4572241eeaba4023]
stable/6.1: [9e03771950b092aa33506cdc569939f24930183a]
stable/6.12: [a9f3748e2c7e2aea10ef72d6421192795e3b02a9]
stable/6.18: [433fe9882befbe12e8f560b5818799651654bcba]
stable/6.6: [995a2ae9676398a7e65e7f917a1e58143ec70fef]
stable/7.3: [c312ee756e7472bfdc6c17904a62bff01be20410]

CVE-2026-138976: fuse: don't drop destination page cache on a zero
byte copy reply

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138976

Introduced by commit 9b46418 ("fuse: copy_file_range should truncate
cache") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7585e1ce3418ec282485854b3d8d31c6a961e37]
stable/5.10: [d4dfc65120fe73189b2b42143ed6ee8b8e93283a]
stable/5.15: [49b519ebdb95850f1e932aeb02ebd56e37fcf81f]
stable/6.1: [0567d02ce0f555d2dd4834454e4fe81bd54a7764]
stable/6.12: [103a14a30f4e0c6da43016a52c2abc6e1f921e79]
stable/6.18: [81f311ccfd77de3596e841af149dd06183a832ec]
stable/6.6: [dbc16179d423856a091cc63b88ec8b6ba4cde829]
stable/7.3: [ac8661910ebee46daafa4be0b4da057fbe7d026b]

CVE-2026-138977: fuse: don't shorten the folio descriptor at LLONG_MAX

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138977

Introduced by commit 4ea9071 ("fuse: use iomap for readahead") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4c72635f913850512d5fa74bf3eb7db3670398cf]
stable/7.3: [5b3da0a784f8f515c75a534b5878b563a57a1eb0]

CVE-2026-138978: regulator: core: Fix coupled regulators reference
leak on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138978

Introduced by commit d3d6453 ("regulator: core: Resolve coupled
regulators") in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9205f0837ca91a0bbe6aa9002207656840c1406]
stable/5.10: [50e1360c7b7ea11daeb5637aa329e71120950600]
stable/5.15: [319c3908a749807caab811d55b99df3a8d94850d]
stable/6.1: [b67ecfe4922d008f2a60698bb2730a88800eb8c4]
stable/6.12: [b61fbcfca4cc057a2e5464ffe25ad5d7ec0dcdb6]
stable/6.18: [07909b53a81ea6ec1b6e1e212f33659acd8d1eb6]
stable/6.6: [df1c51bc42c93cb17a476400f3786c6e8a92168a]
stable/7.3: [53b3a80c7169203f9ec38669f8444232bd9dc008]

CVE-2026-138979: KVM: arm64: ptdump: Check the page tables aren't
freed when accessing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138979

Introduced by commit 7c4f735 ("KVM: arm64: Register ptdump with
debugfs on guest creation") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d7199bdf77a3a6ed74d0037133f435a7febe97c]
stable/6.12: [642588ea2f2cd471661f289b004c23a81449b30d]
stable/6.18: [c1d29c78ef52c29ab37f886ad643752734fdc932]
stable/7.3: [942fdac99284d08d6079a0979d00a76402cff08e]

CVE-2026-138980: clk: mvebu: ap-cpu-clk: Assign .num before accessing .hws

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138980

Introduced by commit f316cdf ("clk: Annotate struct
clk_hw_onecell_data with __counted_by") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4243850393f2f24e21b9f4b2c56233e60c904b4]
stable/6.12: [45b45ad6a42d8e8252f132977edc23b0d66679bc]
stable/6.18: [aba82b403719fca667b031d3154164cb5f694647]
stable/6.6: [e8c7d3adf65b440bb5afd6de986b612664bda073]
stable/7.3: [604f050c77c30893af5bf4113aca922d1fa1f891]

CVE-2026-138981: ASoC: rt712-sdca-dmic: fix drvdata type in the gain controls

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138981

Introduced by commit 63a5112 ("ASoC: rt712-sdca: Add RT712 SDCA driver
for Mic topology") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0bc42544a4a06e8d76eb412d2b1414db910a311d]
stable/6.12: [f97556197b7280e19d336dbff6b9d47b7e9eb99b]
stable/6.18: [e043acd7535f59ff58fe02caeba30930796478d3]
stable/6.6: [ccc4554bcc3fbd5c9ee67dcd2adced6271907140]
stable/7.3: [7aa3c1063c917b70214ea8d0e5aafb115fe2d4a1]

CVE-2026-138982: ASoC: Intel: atom: Fix platform device leak on probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138982

Introduced by commit caf94ed ("ASoC: Intel: bytcr_rt5640: fixup DAI
codec_name with HID") in v4.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dcc36d766dc82bc57cd730915d484119befcfca8]
stable/5.10: [a1092d36161a9bf627e1ca4e241d8754a9956a2f]
stable/5.15: [ed7f73525e8b22e31f01d5d58c31df4d8bceb03f]
stable/6.1: [8c0f7ddf56451280f124794bc8d51ef993b25b34]
stable/6.12: [4eaf7813cdf64754883958b02db088c269812f22]
stable/6.18: [9ce18befc89449b92b48a12bea2c26dd03ab8ad6]
stable/6.6: [081184538442984b75b0e1f14262eacf176b1cd1]
stable/7.3: [8642f08c3286c7962be101ed5e6bae11ff6e96c0]

CVE-2026-138983: nilfs2: fix deadlock between nilfs_evict_inode() and
find_inode()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138983

Introduced by commit 7ef3ff2 ("nilfs2: fix deadlock of segment
constructor over I_SYNC flag") in v3.19.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ff1227f70eead8704ecfec69259fb4c041f92cda]
stable/5.10: [831b4daf89279319de1f36fa9cf14e5de08a9b56]
stable/5.15: [96ceee0dcea599a6c4f1e82cc048ddbcbd6e0363]
stable/6.1: [d03eec2032df908aeeef06a0b442537edb1a4d30]
stable/6.12: [ac163d9cbbbcf9e87681e73fbe5adeffeb679a43]
stable/6.18: [582a0631a00df91e6fc3bbdfc21dfbc77c9bb825]
stable/6.6: [8ec5dd1b933d3e92de7ef6149ccae118bfd35907]
stable/7.3: [d0613a385afd4891383540edecf5a9072820ed78]

CVE-2026-138984: mfd: da903x: Cancel IRQ work during teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138984

Introduced by commit 26b8f5e ("mfd: add base support for Dialog
DA9030/DA9034 PMICs") in v2.6.28-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd2258999ecdc7164ef0cda2d4102e4558a5660f]
stable/5.10: [2d65b0972a6a9cff087f3ce7664b6486ac10eb81]
stable/5.15: [f5a4d21e00309ef03de0e4df812d84c942e2d083]
stable/6.1: [57d039d8fe21cd788cea339c625f45625cc89533]
stable/6.12: [0275de453cc4271fd1221ea992d673f923113300]
stable/6.18: [7990fad78c398883b22128ea104c561ba53603e9]
stable/6.6: [3b40c72a48d0385ee0584c7d8e9b651375bf5b71]
stable/7.3: [2f76c8c74f30091f3c142941ce64929c2346a28c]

CVE-2026-138985: ASoC: fsl_xcvr: free IRQ before canceling reset work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138985

Introduced by commit 1e5d0f1 ("ASoC: fsl_xcvr: reset RX dpath after
wrong preamble") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [83701fdb2d8d644c547773791da48d6ecb3a5e1d]
stable/6.18: [d0e4425481132ee2fc4f13c44755106513ee9299]
stable/7.3: [e6b68b789b165d1851b330ab11aa33e7031c69f2]

CVE-2026-138986: media: atmel-isi: release unregistered video device on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138986

Introduced by commit d12c908 ("[media] atmel-isi: remove dependency of
the soc-camera framework") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0a6d78dad3af1def80f04df82bfd70456ec406c]
stable/5.10: [f6a35240bbf18339287904b480610a5e4e401a9b]
stable/5.15: [f09cd87c5b3ddc4fbfda40cfe2be2ffeeb9049fd]
stable/6.1: [76b573fec0c06ce992f97d07a0dfc8ae50c831ca]
stable/6.12: [100efce4a6290b6515727c74cf76e6eda8187257]
stable/6.18: [4f5219843098889ac4013e8a47873e98270b7041]
stable/6.6: [6d7fbc975f636956bbdb0481ea800d8ad4d2d6ed]
stable/7.3: [fc317f0e7d6a148ed4ece0f24d64b0cb9cf2af48]

CVE-2026-138987: media: go7007: unregister the I2C adapter on USB probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138987

Introduced by commit 59aea92 ("[media] go7007: don't continue if
firmware can't be loaded") in v3.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14165cd16fa7c233aec6a407b56b304e7a283911]
stable/5.10: [57eb3e9c0a4c7c17748327ef5a332f5fd98a2dd6]
stable/5.15: [815a900beca0d5d8676e2547e683b03ef92b3033]
stable/6.1: [6748e6c0416452550a2ae457ed223b845ac6f20a]
stable/6.12: [cecd9e9cc10655762233ca2dce9f624c95bcba52]
stable/6.18: [50983f1424034fed18dde43b84f69f7d64f5729a]
stable/6.6: [ee55edd8b496d3c0151548eb28d6a34391bda4c6]
stable/7.3: [b00698d4ad648f78eab1e1912ca58a243575c707]

CVE-2026-138988: media: marvell: manage the MMP camera clock provider

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138988

Introduced by commit 81a409b ("media: marvell-ccic: provide a clock
for the sensor") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9887716132d6c3c58cc67841dfb441c5a4a0d209]
stable/5.10: [c8e8b1779dd1d37168eaa8531ffe7c1662715719]
stable/5.15: [29c85a5ffcb32b2c65ab42d7dba02f4d0ff2ab1b]
stable/6.1: [32dad0e3df7a9e6132fbd3f10bc72066597e8328]
stable/6.12: [105c30dcee65b11f447ae7da7086b5d85876cbe6]
stable/6.18: [d7a14af8ba0f538ba1e4d7fe42e75b7685036494]
stable/6.6: [c6378bef647eb4c62ec4eb559890562a60c03399]
stable/7.3: [660a415b17e2cd8ab51701627daf09ff5f1b03c1]

CVE-2026-138989: media: v4l2-ctrls: do nothing if controls[0] == NULL
in cluster functions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138989

Introduced by commit 71c689d ("media: v4l2-ctrls: split up into four
source files") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ff738f93084351ed6e818d4d58679a9e9083a8d]
stable/5.15: [8db2017feb141e46a456defe7b05ec935bae3aaf]
stable/6.1: [827b56d45e562a80d063eff9a7be4ffb4f3257a6]
stable/6.12: [802e61f3ba7ab0dd212866286ddbe062de157e65]
stable/6.18: [90379d750ee6146b8ccaf28d00e98f7708b074fd]
stable/6.6: [7aa2f6a9cc2d467166174194de8697be8b830a36]
stable/7.3: [e6f3ebe63ce84cb5a7bccc00f5e70b2f29133fc2]

CVE-2026-138990: crypto: qat - zero the VF migration state buffer on save

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138990

Introduced by commit f0bbfc3 ("crypto: qat - implement interface for
live migration") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d504e65516dde8c88117378292e9c78f3d2cf58]
stable/6.12: [fd72fec7761165164ada464c6785d4ee9feee001]
stable/6.18: [dd443f07c3fdfbdc1a02bda1648089a51d05e123]
stable/7.3: [ee68976efd5b9d242e7d41608fb65aa539138a1d]

CVE-2026-138991: md: validate bblog_size when loading v1.x badblocks metadata

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138991

Introduced by commit 2699b67 ("md: load/store badblock list from v1.x
metadata") in v3.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae5f89b23cb88667cfa1273b42d6a551db9c651e]
stable/5.10: [2a0088960aeec328c0afa34df324192594212bf8]
stable/5.15: [1b9c1af3039596f2374225a5f6c9962a2a117192]
stable/6.1: [ed3334dc84bdb5d5062955c4aece6b5bfb6a68c9]
stable/6.12: [6161721e0cc7cc45be5d4b2edfbec7d3f211bfeb]
stable/6.18: [750960f85f5467d7271b54ddc215e5800b0a08db]
stable/6.6: [e507b6589712e72bb1f5eeac17f4bbfce48eb9a7]
stable/7.3: [ed89d13541c89246fd410b2d95861096ad3d43c1]

CVE-2026-138992: nilfs2: fix checkpoint root lifetime on sysfs errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138992

Introduced by commit dd70edb ("nilfs2: integrate sysfs support into
driver") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2cb947450e0e5a88bb6bb5fca6dbfda1910e74b0]
stable/5.10: [71ff72d00ce86e0e37849bfd5ac8d0ad996094a9]
stable/5.15: [10c8dfa785367e99e95dfa7c0a9af91773d55b81]
stable/6.1: [8dc66d82745384ec4df596aa5a79eccda54b7d83]
stable/6.12: [b211997e8e76404cd1eeb224afb0e13867642b84]
stable/6.18: [435a2d476c0f1a78eb3eb18af8a86346c3c62ac4]
stable/6.6: [e9fdf32ad8e44bc40c1ce8cb019e4b9543a82437]
stable/7.3: [ae118e79c6a2b0a29ed6e26516aa2050b61c1492]

CVE-2026-138993: media: ir_toy: Validate the maximum tx carrier

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138993

Introduced by commit 8bff138 ("media: ir_toy: allow tx carrier to be
set") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [27303392aa87b61692faadec8b00e0ca66bf98dd]
stable/6.1: [4b8714a2274279206f382d5d2cce9784ce295472]
stable/6.12: [5cc1572ef96cb186608b9df8f9cad43095387549]
stable/6.18: [ea6f38bc01df0ca4f7a209c23b27424fe125fb2a]
stable/6.6: [2adb62ba7828adfa5eed9bab0e4b0240b1513fc4]
stable/7.3: [926abc5ff3306cb1e98d41163a1eb24f68cb5b30]

CVE-2026-138994: media: serial_ir: Fix race condition where timer can
be re-armed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138994

Introduced by commit 2940c7e ("[media] serial_ir: generate timeout")
in v4.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d74ac4016ba64cb3b20f395511d0b18025ca0ba9]
stable/5.15: [3e24cbff2a03c2d4cec923d4c3f049338cfa5a4a]
stable/6.1: [83c67b3288e1bb3858fb3cce771a043ca0206417]
stable/6.12: [2217b96cdfd63dc68058ad495792afba85264c6d]
stable/6.18: [2c10ecb1205c11da58c0b15251e9b56f3f2af73d]
stable/6.6: [10b08fbfb17c891ec262c38e9ccf1e2fcc6c7468]
stable/7.3: [0dff83de4fd689ed6040e249d7e0c34c3312b01d]

CVE-2026-138995: media: ene_ir: Ensure teardown is done in the correct order

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138995

Introduced by commit dccc0c3 ("media: rc: fix race between unregister
and urb/irq callbacks") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [ae6cfbad7ca346b78f4cdac38438bbfaed8c18a0]
stable/6.12: [c2c65c9e5691abb47ee47fd1a59e1c5e8fa72276]
stable/6.18: [dee5160991876c183962a21ba5d186980c3547dc]
stable/6.6: [4f15dc6d83b27aa9f854f9d8854c8487188eb9fc]
stable/7.3: [555f1af1e2a95bbc9cfa7877a5de836f289fb320]

CVE-2026-138996: seccomp: restore knotif->state when
SECCOMP_ADDFD_FLAG_SEND is interrupted

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138996

Introduced by commit 0ae71c7 ("seccomp: Support atomic "addfd + send
reply"") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [832b9b176be06a20747a267db6bc0010a24b74f4]
stable/5.15: [fdab56398223c6084ca5a8dd1d5e5ed3262ce44f]
stable/6.1: [386bab3924f755841d22a3004aa666015a28f9fc]
stable/6.12: [2849bbaafd4f485aee87109d4225eb222eee5418]
stable/6.18: [872bd917485f9332469a793a10c164a450813d6a]
stable/6.6: [86ad71967cca94b6972fc3ef099d494ebff6c290]
stable/7.3: [71a0eaa2ac84e20a9bf0fd40edd1eddd36181e6a]

CVE-2026-138997: signalfd: don't dequeue the forced fatal signals

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138997

According to the .vulnerable file, this bug was introduced by commit
307d522 in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d72e0fb3b00c6a1146bcfd7186ad9f6f609ba236]
stable/5.15: [8f29113814727823aaa659c591525a0f6874d600]
stable/6.1: [9e6d453f2ed87a8235d1f056c14df432f28c485d]
stable/6.12: [ffd5a804f79ef6f7e57f04ad226f356dbebd6986]
stable/6.18: [c94b8c634a50ba19b7e14c41da7bbe7b37187969]
stable/6.6: [b4dfd3bb91a34d2591138e4b2d818ec6356a9901]
stable/7.3: [bd3a2fe8da2365b1464e7a36fcf482d01407ce5b]

CVE-2026-138998: i3c: mipi-i3c-hci-pci: Set drvdata before creating
LTR sysfs attribute

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138998

Introduced by commit 884a331 ("i3c: mipi-i3c-hci-pci: Add LTR support
for Intel controllers") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2bc2b1b89f65b5b75ffae0cf3d67d2415611004c]
stable/7.3: [d68766d1592ec2eaf99f16879137bca1919c2bc5]

CVE-2026-138999: i3c: mipi-i3c-hci: Bounce short reads irrespective of the IOMMU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-138999

Introduced by commit 9e23897 ("i3c: mipi-i3c-hci: Use physical device
pointer with DMA API") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b1a25e8e143ef880450e6399fb0733b66a1c29f0]
stable/6.18: [8c5f9461559f55bcf93207028f206bea6da92c3b]
stable/7.3: [d8fedfe669a5877caf87b087fbc3ba263f081431]

CVE-2026-139000: i3c: master: Fix out-of-bounds read in DMA bounce buffer setup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139000

Introduced by commit f8d9e56 ("i3c: master: Add helpers for DMA
mapping and bounce buffer handling") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12

Fixed status
mainline: [35b028b25451e17d63b2cd36a11a86c5e18df1b9]
stable/6.18: [2f6a32c7a313e7d826642a57343cbba0ab202494]
stable/7.3: [3ce1ae37eeb6a2f9206d2a0d1b6c29cdfd8a4e14]

CVE-2026-139001: cpufreq: CPPC: Create the FIE worker before enabling
PCC callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139001

Introduced by commit 997c021 ("cpufreq: CPPC: Update FIE
arch_freq_scale in ticks for non-PCC regs") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [995e7d4680706e47154adb68f0b682485ea8d873]
stable/7.3: [9f76d748fcda1a07dc9db750d019f1f2082e7a6f]

CVE-2026-139002: ACPI: CPPC: Propagate errors from cross-CPU FFH calls

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139002

Introduced by commit 68c5deb ("arm64: implement CPPC FFH support using
AMUs") in v5.11-rc1.
Introduced by commit 30f3ffb ("ACPI: RISC-V: Add CPPC driver") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [36e96b469da24868f727b4cd168d7cf01cbd163d]
stable/5.15: [a47b936dc17f1e6ac709a86594ad000757e45728]
stable/6.1: [ceaeb62c7cfe3e21d863b9f2c9108716256d5369]
stable/6.12: [77935425eeeff15bf9a85fe40e82f5255d9d1cf9]
stable/6.18: [a4e4d7aaa482c633dd18169e134b63e0ce65f579]
stable/6.6: [2a3cc60b2967feb8fda625fc1d0843324a81653c]
stable/7.3: [011569ece30d46ab0715c0ae41b93eb224e141fe]

CVE-2026-139003: crypto: xilinx - clear AES key buffer before freeing it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139003

Introduced by commit c315cb0 ("crypto: xilinx - Change coherent DMA to
streaming DMA API") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e4d31c4eb86982319245d8973473a621a256842]
stable/7.3: [9ff83aa428050bfa4a6965ae78f1231b49217578]

CVE-2026-139004: spi: spi-qpic-snand: publish the ECC context to snandc->qspi

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139004

Introduced by commit 7304d19 ("spi: spi-qpic: add driver for QCOM SPI
NAND flash Interface") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f94c9b68bb5fdbef9f841da493d5305ff634ebb5]
stable/6.18: [fc00ea2413ee6b3743e341c588360c5b3a5ec6b8]
stable/7.3: [432fd21eec8b3199e3fc06332b8c081b8a8a6ba9]

CVE-2026-139005: md/raid5: validate payload size before calculating payload_len

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139005

Introduced by commit b0cc3ae ("md/raid5: validate payload size before
accessing journal metadata") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/5.10 stable/5.15 stable/6.1 stable/6.12
stable/6.18 stable/6.6

Fixed status
mainline: [38c795105992bbaa3418dd39cbff7348ad17537c]
stable/5.10: [022bee23973a10e19f1cd260825d4bbca63eb3a1]
stable/5.15: [ff790668336ec161eafa51856424df9c8532335c]
stable/6.1: [62fb156158caacd865a6933fbb602597c3053e6f]
stable/6.12: [5c9a7eea926fdaed105da882e3bf3c5d11ea26f8]
stable/6.18: [9e2913245294f1b8390b8b5ecee67485f18cb432]
stable/6.6: [f738b316264276c8456c5e7a706bd3f6ff157122]
stable/7.3: [708060d87b092e107504df4390aa83c4687c445f]

CVE-2026-139006: md/raid5: track disks array size to fix extra_page
leak on error paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139006

Introduced by commit d7bd398 ("md/r5cache: handle alloc_page failure")
in v4.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5028ceee173bfcf844469cfb0d1c151d3f6d0296]
stable/5.10: [e88c6ccee75ccb1334df0648843e2bc500ce90d0]
stable/5.15: [8e1fa4e1e542ea25cf14e1d7a18b438c51eac6d6]
stable/6.1: [006ff293b34060e15ddfa50cbb2778a2446116ab]
stable/6.12: [fa1f5f15514c52936e12c77c6f719af6ec51a152]
stable/6.18: [e4e9104f9ce463b6876144bae6d1e4484ceb3325]
stable/6.6: [6a5408c6be7c3867221e0c692fc0c4f065c14f38]
stable/7.3: [a0401d7e0aa3f36501a868ec8b1e6bcfaa7dcd35]

CVE-2026-139007: usb: fotg210: validate endpoint index in ep0 handlers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139007

Introduced by commit b84a8de ("usb: gadget: add Faraday fotg210_udc
driver") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bbddb219b00af0792242a0ad1dc7fb3344f38733]
stable/5.10: [ae4977c1a0fb9200ff4dd19e0a13d55f00720fda]
stable/5.15: [22eeb045f9394d5184df302190deea902104f394]
stable/6.1: [7df7ffc21c898148afc91df7d90b6316fbdc3b7c]
stable/6.12: [7b5980b6206dfbb4369bd0f94f3ed3957445072c]
stable/6.18: [0d9e9643b93d6f6f8c2b4bb07037815de7065411]
stable/6.6: [4bee213dd4ade93aa502cd83d0eb4b78055027c5]
stable/7.3: [90140d30ee7bbd5e7c2e9e0d685c72991598c58b]

CVE-2026-139008: crypto: atmel-tdes - sync output bounce buffer before DMA

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139008

Introduced by commit c8a9a64 ("crypto: atmel-tdes - fix DMA sync
direction") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/5.10
stable/5.15 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [a38fdcb9c944525ca71e6aaf35e708586d0ae87d]
stable/5.10: [25d5042c1eb0436256ae52bf0631fa1b6034517e]
stable/5.15: [722785790810f3fc1b8997ddff0fb17127265a47]
stable/6.1: [3c7f3dda4a436a4c921a91f02ee599654d96edf3]
stable/6.12: [f888c7db1681c136bb761c43964a2271c7a89c12]
stable/6.18: [800e6b3394f547085e79a7ae7f95d46425f10f40]
stable/6.6: [1fc9128cc12bafd5ff1e9afa46f8afeafcf18c92]
stable/7.3: [5047bb843a03ea4cf4eb85fc7278fcfb7426a7c4]

CVE-2026-139009: ntfs3: reject empty iomap before reading its LCN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139009

Introduced by commit ecbb433 ("fs/ntfs3: fold file size handling into
ntfs_set_size()") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [666af227b12fcc3f4ac9827d449ee0910f7bcf9f]
stable/7.3: [9868246e63233914504accd565ff7f5141cadf04]

CVE-2026-139010: platform/x86: hp-bioscfg: fix slab-out-of-bounds
write in hp_convert_hexstr_to_str()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139010

Introduced by commit a34fc32 ("platform/x86: hp-bioscfg: bioscfg") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a6f3051e705b5c8facb0bf5984d5b981509e0b7]
stable/6.12: [bce7b522aeb3a0494230f68b0f66e2873e4b6aa6]
stable/6.18: [a7e2d7c8aef36cfa6042c9152756c89ca2f853ff]
stable/6.6: [d857f6a24c7d29c564c625a896ee46fee0682746]
stable/7.3: [43562e40e0b2c70bffbd7cada5a176891a49da9d]

CVE-2026-139011: ata: libata: Do not leave ata_host_stop() registered
when activation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139011

Introduced by commit 1896b15 ("ahci_platform: perform platform exit in
host_stop() hook") in v3.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d2f977008cbbae195df678ee1e70e5802f9bd0b8]
stable/5.10: [6359fca8fdf9265e82cf740d4972ddd7dc775ee5]
stable/5.15: [1f1f2ce4ea2b81955e6be8a36b161838c68643ef]
stable/6.1: [9fd76c2410e86e8fe356a7c4a659cc8d09459587]
stable/6.12: [a53a677c1ddc38d8773587eb3897f44700dde03b]
stable/6.18: [1b2d819c09f0bea5cff5c53ff7dcb4df47da6efd]
stable/6.6: [62bc5f7c76b399b77ee2d94e6e20e044e76aef47]
stable/7.3: [1a27d5b8124ad852857d4080fa9271084f1d503e]

CVE-2026-139012: f2fs: compress: fix to handle race between truncate
and writeback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139012

Introduced by commit 3265d3d ("f2fs: support partial truncation on
compressed inode") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0337e331b065074ce20e4258a578e07dd7e4083]
stable/5.10: [3eae9d491339330d15c5a99e701d09646fb6e85c]
stable/5.15: [c25c023fb531baf5e8ca57f2211aff6292506210]
stable/6.1: [9c7b917ffdf4be38d7074ddc23a39b4fe23dc1f7]
stable/6.12: [305021c93f4457c56d899e858742860df7bf0b8b]
stable/6.18: [c0d77acef537dd3f0b1dcf94c9d0a265936d4ba6]
stable/6.6: [06e413468900775563b4c87169e28912c1855d30]
stable/7.3: [3e82f85a40e71c0023408994f600fe862b83688d]

CVE-2026-139013: f2fs: force out-place update for all writes on compressed file

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139013

Introduced by commit 4c8ff70 ("f2fs: support data compression") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a64a3fec11e77a3a0dc0009bdc58b925e45a1bb4]
stable/5.10: [43a79e633e5376d5dd98b3eb8f6f5afec8187794]
stable/5.15: [c716b708c3a085d409f5f4d06e7b27f0061de81c]
stable/6.1: [10b703b2815fc6026cab082578e8d14ad90099db]
stable/6.12: [49d7e920a2098fa6763b111924d99630d366af39]
stable/6.18: [241fcc1d7f9868992510a41fb0427c593440805c]
stable/6.6: [7000891d025ba0b632955febc74256fb03acf7fa]
stable/7.3: [1af1d75f3cf0aa8c7d4a3536e6053f1c4f49c31b]

CVE-2026-139014: f2fs: drop pending discard commands before reserving
device alias

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139014

Introduced by commit eae3faf ("f2fs: support dynamic reserve/release
for device aliasing") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d37f99e4d25eaf42efe2dda8b947585478168f6]
stable/7.3: [2702225f565ac1272e529545b12a15cd75ed2531]

CVE-2026-139015: dm vdo indexer: validate record page numbers better

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139015

According to the .vulnerable file, this bug was introduced by commit
4e7ff03 in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e3683a76a313a81f3f7bc7f65e4fc1e61232838b]
stable/6.12: [55aa09a95e15ebfb5d8413096ce465462a03372b]
stable/6.18: [9e6fc70c7ad4fa8dcc912e1b4fd4220bbca19c27]
stable/7.3: [c43b7bede95ed36173dd2caf68007369885857a5]

CVE-2026-139016: dm vdo indexer: prevent delta list overflow on load

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139016

According to the .vulnerable file, this bug was introduced by commit
024512e in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [936293c9f3f4f2a0d1b80df9332e96c552ac3b37]
stable/6.12: [d38fccf91d1cc00d9173b4df439ca77ab4d909ec]
stable/6.18: [1af45c0daaff688e1bcd276ad04752521a713d14]
stable/7.3: [519fb5f02e84f851743735444babee80e000fccf]

CVE-2026-139017: affs: validate blocks before freeing them

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139017

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [78ea2058abf3ee053c0bd9c1b9a77304cb4ae58b]
stable/5.10: [11f4d8d581f3d367b5f39b2d35958cb915900545]
stable/5.15: [40d51dc46f3ee4bf7548d0ebf4b472bd0ef68304]
stable/6.1: [edf6ef8abff1029329db93b950dadd4c04312afb]
stable/6.12: [de769c810575592bbe0926150bdf34517e7b84c4]
stable/6.18: [dc4724be77c93c2d067aad80525437979c662832]
stable/6.6: [1c433ec192931612f3dd776184f123d3174b6de8]
stable/7.3: [9a79e3a2753fa5988af94c641d5ab06d21c8f262]

CVE-2026-139018: PCI: endpoint: pci-epf-vntb: Manage virtual NTB and
PCI bus lifetime

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139018

Introduced by commit e35f56b ("PCI: endpoint: Support NTB transfer
between RC and EP") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [5cdbd6d3a3a147fa9975e35f2602cbec9a72a932]
stable/6.1: [5e34b51d678692ba4517d9fd1ec3ee17b2b2b0af]
stable/6.12: [980e10d35c44cccc5abff8fea7f96ce168af8f07]
stable/6.18: [ffa99759d4c01499d7eb78fce43db9db4d5da620]
stable/6.6: [cad1c7c2a8552444a9bec6032774ac667f08afb7]
stable/7.3: [df46b452097bfe046e6c522b0b0e035259cbf8dc]

CVE-2026-139019: PM: CPU: Restore synchronize_rcu() to
cpu_pm_unregister_notifier()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139019

Introduced by commit b2f6662 ("PM: cpu: Make notifier chain use a
raw_spinlock_t") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [61f7eee7d4664079fbce821576891c3ee5ccf597]
stable/5.10: [e8eeacaf930b0cce225a0cb1e506cbcf6ed99176]
stable/5.15: [5ce33cc21fa0d96abb4d3a8d836ae831cdc90f4f]
stable/6.1: [0d2c31dd508a0397c3f3a77a56992b2fad8ebb0b]
stable/6.12: [068f07643851341ce83d6ee112b963c3a5ccf29e]
stable/6.18: [58492634b0438c183df97b8a70bc66d2a74b6781]
stable/6.6: [e8207f83070d12b3a4ab6db39308b4cb44c232ca]
stable/7.3: [0a24ad2b5024d8dc9d6df8b936b006be1a8a809c]

CVE-2026-139020: gfs2: reject invalid inode sizes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139020

Introduced by commit 70376c7 ("gfs2: Always check inode size of inline
inodes") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt stable/5.10 stable/5.15 stable/6.1

Fixed status
mainline: [33ed0a0567e0abe66ea65e89dad2e35082890fbe]
stable/5.10: [8db6c08e0da0e8f13845128bc975f1f2656060a5]
stable/5.15: [8a76ac82ec1a5bd5f378d4174e0dfc8d35d89340]
stable/6.1: [435cf27c40b01315e33918c20d529f4ace0c5f57]
stable/6.12: [bb88934553eb89573145cb01a413860771aed97f]
stable/6.18: [bd2919d4491068974c6348961d7af6dc0e7b9108]
stable/6.6: [7a81c9cf915cc899db84e0fc02f5c6b545eaed4b]
stable/7.3: [3f749d1755c1b82f7c102bd9522ea3b5039d3171]

CVE-2026-139021: lib/842: require a complete history block for repeat templates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139021

Introduced by commit 2da572c ("lib: add software 842
compression/decompression") in v4.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [deb631649882bbf43f7c2fc79b5990139fd744ba]
stable/5.10: [c22e423581941ceadfde933a6bbc1db378ede4a6]
stable/5.15: [a890f7a4db9047ae1c04d52c18593300fbca8359]
stable/6.1: [76975566f468e7dcc99227fedace0e9f8fb3821b]
stable/6.12: [80e4e0d7b3905e0d71dfdfbe0eb6a7a3ef475492]
stable/6.18: [ec3bb0b9bb79787d47292544bec1b9f0ab814942]
stable/6.6: [d4a70bf64c097be00bd296b24f556d176ebb5abf]
stable/7.3: [4919ab024e02133b12c2d3a35d31cbd9ff4dc5ea]

CVE-2026-139022: lib/842: reject output overflows from index and short data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139022

Introduced by commit 2da572c ("lib: add software 842
compression/decompression") in v4.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [38ed7182f3491ec1449ff246551e11ad82adba45]
stable/5.10: [5f1cc5c7c2ac4f431519f06c9fe539846f0537e7]
stable/5.15: [19645460d0e23da2aad0bc78556cd2906d5e5338]
stable/6.1: [e353f26dd53453919c3796c29f18d51118785208]
stable/6.12: [bf2fa75552d5962db8538278d282b454bd88dfff]
stable/6.18: [a7c9d73df0489afb3b92a23ea326189237d5df67]
stable/6.6: [c269cdad3c9c8d7b23bcaccb85d45d8ed4d17928]
stable/7.3: [b9652248b8d7142293edad46799dc80b56d29c04]

CVE-2026-139023: crypto: atmel-tdes - zero-initialize device state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139023

Introduced by commit c659d07 ("crypto: atmel-tdes - Switch to managed
version of kzalloc") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dbe70508d507acd677e67eaf029040f5e3a3b2b3]
stable/5.10: [a19a0149fc4f6b7826892d90bdc8e2f7768f5b11]
stable/5.15: [88a6d473cd1342cc0571e7e58503fb60d38c787a]
stable/6.1: [2e1c04986b58ec50df680971320a1cf52438d280]
stable/6.12: [0cf18855b2c51ffabfdaeb6f3ee226a7cd67139b]
stable/6.18: [f3e35f116d69875a5d1e6615acb16bad47bf0061]
stable/6.6: [392771c6180bad7415da65bb1f8072903f7a832c]
stable/7.3: [150c8b52be2af864c39718c3b8e0cc4812024125]

CVE-2026-139024: media: vicodec: zero-initialize stateful decoder heap buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139024

Introduced by commit 256bf81 ("media: vicodec: add the virtual codec
driver") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [27953c044974baf7e24dee3e9342fe0103dea80c]
stable/5.10: [3d0582b9bd8ab1604f7e63668088ba7b6a7b74b0]
stable/5.15: [d9258215b998c0ef5e4e2544b0bae0ad096ea9ca]
stable/6.1: [de3c06c7c8d8615ba4cb58bd8a100b57794084d6]
stable/6.12: [85fc823a00341f63fea31a4efccf362c9a94a113]
stable/6.18: [f82d80f7b6f7c537f3047330940300117aebb8e1]
stable/6.6: [244d5f20aaf5532885902d417e3efd79b3b4acda]
stable/7.3: [f56fab89da7300a3f4556516c4ab1c4b0a2419cb]

CVE-2026-139025: media: vivid: cancel svid ctrl work on release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139025

Introduced by commit d7c969f ("media: vivid: Add 'Is Connected To'
menu controls") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1adaefca7111235ff0a2219dd4899ac24601d6e8]
stable/6.12: [285eb18ef6cfd494d9a41a98635779dd29c73f29]
stable/6.18: [f16b697c94756db9a3bddc41c30f00b3b2332977]
stable/7.3: [8ae62dd7e3b933862b34216c3f832a0c278f4be3]

CVE-2026-139026: media: cx231xx: preserve I2C transfer length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139026

Introduced by commit e0d3baf ("V4L/DVB (10954): Add cx231xx USB
driver") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a19c9502a69bbd42c18816b09cbefdeb4cb68066]
stable/5.10: [d923ec5bf89bc15d44f2f8e533a8d702dfe889e0]
stable/5.15: [013ecc2e23c0dddb0d45dfff15b467997899cfa2]
stable/6.1: [bb4d9bc83e524f33c9bfcb8a4aa6478b17f2c8ef]
stable/6.12: [af8382230b821b50fd01920043e54618b497d726]
stable/6.18: [876ba0c13671407f7bd48791b84d5013a21188b0]
stable/6.6: [66f938eb5246f62cacc46ef3418af78651b0eaf5]
stable/7.3: [af77a46d2303eeb6536701e76f5996ce53bd7972]

CVE-2026-139027: media: vivid: round the height down to the vertical
subsampling factor

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139027

Introduced by commit ddcaee9 ("[media] vivid: add support for single
buffer planar formats") in v4.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2ec28dd2a88d0721fc4a30242861e2be01d4023]
stable/5.10: [f8614b4e7dd89b69b63405e47aa84aeae5a656b4]
stable/5.15: [f3b8f2f68afb6b16ce254266b246bbb8a1aaf1f8]
stable/6.1: [6c55e02d9b3f4bdcd4e951c8d7cf3ae8131e3e43]
stable/6.12: [883ba9671d826fe7e6a5d2cd6789eb42f46f9ec5]
stable/6.18: [00dd4a5c2b8c7391367c047ad79158043116723c]
stable/6.6: [66ad567e88397a04429d8f768f49cb8e52fd1dd0]
stable/7.3: [e9115c139cad53919457a179d81964430dfdae32]

CVE-2026-139028: power: supply: bq27xxx: Ensure poll work is cancelled on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139028

Introduced by commit 740b755 ("bq27x00: Poll battery state") in v2.6.39-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db560f4b1c5253853f978385db066220e0c218dc]
stable/5.15: [f70fc2186da6eaf93e22c9eb6d8cb0b14c9bdace]
stable/6.1: [f0826debc931fad54f228ed7fc0b0a69a3ac84aa]
stable/6.12: [0187e06729fd3fd1e86ce52f51c512bbd0c39e6c]
stable/6.18: [63181ae0a49b52dfcb30f41bfef45aa004177e39]
stable/6.6: [a8a4d1d89dfc925b4437ba66fde9790ab1c4f285]
stable/7.3: [bc717d870fb6b6e15e386ea80ec9356a15d36792]

CVE-2026-139029: power: supply: bq27xxx: synchronize work cancellation
on suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139029

Introduced by commit dfcb264 ("power: supply: bq27xxx: Stop and start
delayed work in suspend and resume") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0ff5673aa07ded2bb383ac526c1faee4fe9ca07]
stable/6.12: [3a5b603cfda397359a3ab51f4df53c34b4e66af9]
stable/6.18: [4f2e159190dd54431de795adacfbbbf01c817b6f]
stable/7.3: [a5ed5aa7236f3dbdd65e255953000102805ff53e]

CVE-2026-139030: ACPI: pfr_update: zero-initialize capability query result

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139030

Introduced by commit 0db89fa ("ACPI: Introduce Platform Firmware
Runtime Update device driver") in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d776369a9eded071df83e4738e1572c4c5b912d7]
stable/6.1: [8fa4e674495de5233c9065b4ffcc9917c532b24a]
stable/6.12: [501ea019dcfc5af79f7ad0099af687557bef89f9]
stable/6.18: [2cb1b55431ae5eab6efe0135b489a2f03f396540]
stable/6.6: [faed35b5550452f26ec38b12bc6f7aa2d75e0fac]
stable/7.3: [76701b325e424f29558230a9340b23f0548550d3]

CVE-2026-139031: media: nuvoton: npcm-video: quiesce VCD IRQ before teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139031

Introduced by commit 46c15a4 ("media: nuvoton: Add driver for NPCM
video capture and encoding engine") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae8a4b51df30e39c07704efd5500361d8138c4d0]
stable/6.12: [8937d384205b6d385ce1c1bea6c16145de72d9b4]
stable/6.18: [79800ff17a5f487c8cb75481eb71f14ab949eaa4]
stable/7.3: [c39241f34edf70e5150e69c71597651e168f3946]

CVE-2026-139032: media: stv0900: bound DiSEqC reply length to msg[] size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139032

Introduced by commit 99277b3 ("V4L/DVB (10803): Add core code for ST
STV0900 dual demodulator.") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6d7e70111b9c80a9e4cb17fe6a6c4f5470847722]
stable/5.10: [f48c6fc2481c507d84278e781f279deacac0b91c]
stable/5.15: [2ff8c697358649f6795305ffdd3e763f4f24abc7]
stable/6.1: [afc9cc35ed214391e03c1cfa44d85574a95f80a3]
stable/6.12: [8d1cf1a3de3647565d2ce60daf1448defe6cc7ce]
stable/6.18: [8018d370be35e9f9ad9193a785b44179d4d55251]
stable/6.6: [cac52936e3564d081f1e3fdf2b20924f0495f6e7]
stable/7.3: [d8dbd8de9334c079c90cfdc2bac081e3b62c0d8d]

CVE-2026-139033: media: stv090x: bound DiSEqC reply length to msg[] size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139033

Introduced by commit e415c68 ("V4L/DVB (11579): Initial go at TT
S2-1600") in v2.6.31-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bad6ce6e0856f344910ba95b006e6c0ebee2d9c8]
stable/5.10: [ffd09e150a9e91f4069fb91a533c9bdc856d47c5]
stable/5.15: [47aa11de159f63d4a3bb171555e2e8bcdd7685fb]
stable/6.1: [d9d4748a53894e6bebc33c682b01ad8d4ae3378a]
stable/6.12: [96154ed498d5ca7a883c61ca5904d4243106f737]
stable/6.18: [de92aa70a36a4f01b6007f8792ca89c6d6993185]
stable/6.6: [df3e35afb28b3b04dd8c2bfdf1dc0b8119ff6b87]
stable/7.3: [02d9c31a3f6476333b590c4e30407e75309020f7]

CVE-2026-139034: media: adv7604: avoid negative array index in
log_status when cp_read fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139034

Introduced by commit 54450f5 ("[media] adv7604: driver for the Analog
Devices ADV7604 video decoder") in v3.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10d8dfda1c08f6788049aa100685e223d857f901]
stable/5.10: [4be68feef5ef0ae804ed2af371d1b6524a38fd00]
stable/5.15: [0fc425faff9b263e2b19bfd86d5ba1622e830a7d]
stable/6.1: [43e6fb49b52c705bbad191a58b4384c4fc31cff0]
stable/6.12: [6c131308cadc0dded0b7fca90482edef4fb66802]
stable/6.18: [486eccf2f4bed764904353ae30403619a7ac1c1c]
stable/6.6: [67f579503f559542ed373c12b94020b4b2c1997f]
stable/7.3: [8e8b1298193e7af06a8743e07068f466e627500f]

CVE-2026-139035: media: stm32: csi: unregister async notifier on cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139035

Introduced by commit dcb0f4c ("media: stm32: csi: addition of the
STM32 CSI driver") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4957d480a0c87cf3d024e6ff1f57d1222f9212cb]
stable/6.18: [ea3a418d73b0ccf15e6b60efee1606484acf91de]
stable/7.3: [979d7a2f16eb311f9fe809a024e004232d8ecd8c]

CVE-2026-139036: media: microchip-isc: fix PM runtime leak in AWB work handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139036

Introduced by commit 314c96e ("media: atmel: atmel-isc-base: use mutex
to lock awb workq from streaming") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [21ad8225822a892c4c273bf1368d477a83a19dbb]
stable/6.1: [4a27ae6ab80dfa8e0ab73a86b9a2bd97d4cb5179]
stable/6.12: [816bd2af170dcca59b4654964d252bc9d8f7ebc7]
stable/6.18: [da7a07ad6fe000e1869c835603f26cc53f44715c]
stable/6.6: [90da7dac973bf80bb8ecd7364acc5a124a7719ad]
stable/7.3: [bc2589c917ebf9df2406c360653b28c3dca374aa]

CVE-2026-139037: media: microchip-isc: do not touch WB registers when
not streaming

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139037

Introduced by commit 4e52889 ("media: atmel: atmel-isc-base: expose
white balance as v4l2 controls") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d8983c47d4d95eb1ed889dbb7516d3738fa854d8]
stable/5.10: [f29cdac8aaaee519b2583fbaee064a6d483b1839]
stable/5.15: [54ff46664a946c1dd5b6f1dcedcb0e0b92e3b6d4]
stable/6.1: [f6906dcdc5722b77243f4dc1ce07a0832738ef88]
stable/6.12: [cb323f0650b92b1cf606d3ab83d41c1673c94fea]
stable/6.18: [a517178cce67bb52562300d41cf648f4c5a23777]
stable/6.6: [0726aa97ce80bb6fd002b80904c6e9cc7fc6c55b]
stable/7.3: [3954e37821eb997694e55d8a6b2ae5211e193445]

CVE-2026-139038: media: microchip-isc: disable histogram and flush AWB
work on teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139038

Introduced by commit 93d4a26 ("[media] atmel-isc: add the isc pipeline
function") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00d87c379915a3689b2488bd37f490875d79e20f]
stable/6.12: [e57d9cea533d232ffa31fd77f6d79fa704af57fc]
stable/6.18: [6dc8e17c26a9042291f7b6e70042c1499a20929a]
stable/6.6: [04d698f5bdb23f5e013fcbe751eb7a0b7a007b36]
stable/7.3: [77496797f854d0a74621ed1b8fafc4d63a2b9666]

CVE-2026-139039: media: microchip-isc: synchronize the IRQ before
disabling clocks on stop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139039

Introduced by commit 1062674 ("[media] atmel-isc: add the Image Sensor
Controller code") in v4.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19fa5407da5ef3e605cacfcd90f70d8b2c121cd7]
stable/5.10: [23e340c0f48eccb32dbce3710ed7544af2bf7908]
stable/5.15: [f3b855a571a990392154f174f72027a20cb5c1fd]
stable/6.1: [d6839aaf64691fb778e6f9785253c901d7606102]
stable/6.12: [d5596198234d79e02648f8fbec8dd677a40e87d8]
stable/6.18: [d1d04f10ad77feb94f7b85be27b355727c5b0c45]
stable/6.6: [475abe363de5aa91a34d4e29f9f8e033984e3742]
stable/7.3: [040debc495399a102bf5b4c4386c56bcfccddfd8]

CVE-2026-139040: media: vidtv: fix frontend reference leak on unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139040

Introduced by commit 63101b7 ("media: vidtv: fix driver
unbind/remove") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f412f9fe6a1f3ce9694757f50353bbec221d832]
stable/5.10: [2b45bc494aa22e56e3d7292a9b02841439584fee]
stable/5.15: [2c755e120cefdf10cf2cb35e85e64e2bc8a03727]
stable/6.1: [7121f1fffce20419ffdb352650a49bb94aeef800]
stable/6.12: [22797db3f9ca19e253cb2816a66fcbc9251464cb]
stable/6.18: [b0f8a0f8058e2e5811ed975cc24757f64c2962ce]
stable/6.6: [d2e17624f28f1c4805795f7cbb2e6f92554b9a75]
stable/7.3: [f438de68eb13e77b616f8e6373695d17598fbc7c]

CVE-2026-139041: media: vicodec: make encoder CAPTURE dimensions read-only

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139041

Introduced by commit efec9c8 ("media: vicodec: pass on enc output
format to capture side") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2532e9d2f8ccb330a9c924b1ee34c5629240d352]
stable/5.10: [69ae6d7be0d67ecdedbea49a658d284cb6035495]
stable/5.15: [30fbc161c40c28f46f780f4222dbc8966d85af7c]
stable/6.1: [2373c6da34cd39ba58b3c1cf87cd32752bfa1612]
stable/6.12: [3ba760923c0846e3ea2ab811d19d2ca29bf5b118]
stable/6.18: [72b9c63beb0151c917bdc538daaefb636f442b17]
stable/6.6: [ae0ced91c40cbe86a5f5fc196f02df6d85aee77d]
stable/7.3: [f4bb5d4f446b6ae00a954003a0d9b7797a1b4197]

CVE-2026-139042: media: vicodec: fix out-of-bounds write on
under-rounded coded dimensions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139042

Introduced by commit 3b15f68 ("media: vicodec: Add support for
resolution change event.") in v5.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0183746ebca4c478027e2261b904f844f1443b19]
stable/5.10: [e7259565c1246c6d20fe55815bf8e4e3f1d05363]
stable/5.15: [673200195101b91f2acc2e2d8338bb6e47b897df]
stable/6.1: [6f2a9c71cd0a54b3d8dbfcf534506f165f5d5fd5]
stable/6.12: [1a5ec52bc663c10a975451eba090a6c51283c060]
stable/6.18: [1b317507238bbee272de232a11b6585d35166db1]
stable/6.6: [27ea3bc799033643aab1df06a3f0e9e16ad5a565]
stable/7.3: [805d4167f7cc419fac6687da3f0fcab96d1955d0]

CVE-2026-139043: media: vim2m: keep transaction buffer count stable
while streaming

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139043

Introduced by commit 96d8eab ("V4L/DVB: [v5,2/2] v4l: Add a mem-to-mem
videobuf framework test device") in v2.6.35-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50f5fed44d8e24081e8feed5154746fe193f11b8]
stable/5.10: [3c1c270cae58369a200205d2d720544dd7874340]
stable/5.15: [17bf26dd7c73e5375ab14e0eb61726cac0fdf71b]
stable/6.1: [a9bde6eeb51afffb3fea5e609e33307d5a4edd07]
stable/6.12: [9b113c0f905cac76c34d7a37132172939824a7e5]
stable/6.18: [b64ea8c8e00850c067bb6f20bcee5b9b45dd72b0]
stable/6.6: [f978da753d6164eca5f5c0fe40bc1b14efd68697]
stable/7.3: [e511ec0459c5b0381fe089db9514d1fcac0b2aa3]

CVE-2026-139044: media: go7007: bound EZ-USB I2C transfers to the usb_buf size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139044

Introduced by commit 7955f03 ("[media] go7007: move out of staging
into drivers/media/usb.") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [816c4628b23e8c3d925978433f4dd1a13620c01b]
stable/5.10: [40419e7be1dfcf6f00233a2c94144fb7fed4d848]
stable/5.15: [cbaec6495e132d077e85c3aacaaf7f13ee37741d]
stable/6.1: [352510af428a29b51c37b8bfe4f3610eb1685a42]
stable/6.12: [027740b8c75bc34710a624ffefbbcd3b18ab54a4]
stable/6.18: [d208c267148f61a041a1927fec5f48c793e5d975]
stable/6.6: [5396bd025884030a6d5db3993cbbb05b67d74773]
stable/7.3: [37630129efa1f356d5266476bbeadcb929790d3a]

CVE-2026-139045: media: au0828: Free URBs when starting DVB streaming fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139045

Introduced by commit 265a651 ("V4L/DVB (7621): Add support for
Hauppauge HVR950Q/HVR850/FusioHDTV7-USB") in v2.6.26-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8dd133d96a40012f4b67fd48d8ddd7306a3e024]
stable/5.10: [0931ab88f47c5d85ed3a6ffa70f159f950cee3b2]
stable/5.15: [9cebb7fb586338f331ac2fc390ffbb2fae09ce8f]
stable/6.1: [90a2f115b7a4e4b17dd4c0f0bd5338c1d269da71]
stable/6.12: [e73a96db220877bb846845a0e27e271609430bde]
stable/6.18: [5bb8c5b1727ca8593df5711c186e6a9263436c27]
stable/6.6: [4ac22e3c842a19099693e58acf2e84dffeedc25c]
stable/7.3: [c6225311418caf83c09f3f9424a82ddbbc8c6093]

CVE-2026-139046: media: cx231xx: Fix cleanup path on failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139046

Introduced by commit 4d2a7d3 ("[media] cx231xx: move analog init code
to a separate function") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6e30287eaf3e41b86dfb86df3b811526693d74b4]
stable/5.10: [97783d8945570d00b6ed239f89c21a8566b0e667]
stable/5.15: [e18438e09766a569388598ac81bc5d3177e0839f]
stable/6.1: [e945ff72c4308b9a746b97cb7227a83e2d4fbda5]
stable/6.12: [5afa77304fc3bd98eb950a2efa6272a08c4d58f8]
stable/6.18: [c7091528ab213890694dada122a3f75a63c735e3]
stable/6.6: [094d4821283e2a6fe6f0647de691f4664c48b72e]
stable/7.3: [617b0c1115217fed876c9fddea4a527a50d2ec5a]

CVE-2026-139047: media: cx231xx-audio: drain wq_trigger before audio fini

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139047

Introduced by commit 61b04cb ("[media] cx231xx-audio: fix some locking
issues") in v2.6.37-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a691c54986412e1fa87f036d2577d5a78a75e658]
stable/6.12: [3cd008aa8391ba1d788035d6e33f092d15f95dfa]
stable/6.18: [5c8ecd9ebc95523c950b3616703d4c19ee5e8b33]
stable/7.3: [450f37994eb36e006ebfd075e8fdc27b9465ca22]

CVE-2026-139048: media: pci: hws: only init channels the device actually has

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139048

Introduced by commit ba07fd2 ("media: pci: add AVMatrix HWS capture
driver") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad5390c35ccf98cec66ef1009351305f25b5a757]
stable/7.3: [079615bb524a3f118b1c82fdf49c2596eae6f340]

CVE-2026-139049: media: hws: Wait for IRQ handler before returning buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139049

Introduced by commit ba07fd2 ("media: pci: add AVMatrix HWS capture
driver") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ba17b5a54187e8bb251ff9636ed65c84719b013]
stable/7.3: [9be75b4b0b37f6720cf7255c5c3ad021ca08ee3b]

CVE-2026-139050: mtd: rawnand: ndfc: use devm_platform_ioremap_resource()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139050

Introduced by commit a808ad3 ("[MTD] [NAND] ndfc driver") in v2.6.29-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d66f9895f286d2fab396a71e6efeb95c4a7e5a6]
stable/5.10: [4fae8466a191eb557d1b9c2cf66baa99096ee233]
stable/5.15: [d72b01308055291841ff801b44526e60f26fe705]
stable/6.1: [633f36d825df59754fb85ce40e9f1e7386d03973]
stable/6.12: [09f9b88965435a2bb9cf47d7526390e58ae453c5]
stable/6.18: [e2084710f37683a16bb9fc07ef57ad1e14218014]
stable/6.6: [02def76d9efddae77e63299652f2f63ff8355450]
stable/7.3: [c72b7b9cf0736a1e135a9c7d5869d5ad39dfc5ca]

CVE-2026-139051: fs: make sure to call fsnotify_inoderemove() only
once when inode is dead

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139051

According to the .vulnerable file, this bug was introduced by commit
7a91bf7 in v2.6.13.4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [669bb5af15d41a21359d00a441490f87a88eb52a]
stable/6.12: [288194ff49e8e98b4369e73a40c1eb9aeb8fc2e1]
stable/6.18: [ced6f89824f84baeb80a1775e72776978e641808]
stable/7.3: [18ba0295bd43fc086408f3cf515bc57491dbbe3c]

CVE-2026-139052: mtd: spi-nor: sfdp: check the length of the SCCR map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139052

Introduced by commit 7ab8b81 ("mtd: spi-nor: sfdp: Add support for
SCCR map for multi-chip device") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1413f38f37194673502e61cd3749e091c031370b]
stable/6.12: [2d03759ef4ad9c7294bb6f0b49eff71d6958e833]
stable/6.18: [7317c31a54bb84decb5b25d1bc03b11e0f63af6a]
stable/6.6: [b833b44e8b8c2f8e999eef2158982344e3cfcf30]
stable/7.3: [db4a2da55ca42156acc2f53a5055f7282f2775d4]

CVE-2026-139053: mtd: spi-nor: sfdp: check the length of the xSPI
Profile 1.0 table

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139053

Introduced by commit fb27f19 ("mtd: spi-nor: sfdp: parse xSPI Profile
1.0 table") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9f34a95a81021fa1f3c9cb8cfd458e66824cad6]
stable/5.15: [7d720359eeddb899cd551a08c153212eac836585]
stable/6.1: [4ab99807528307874f5b8ff3d9ad421d970d2fa5]
stable/6.12: [8cc513aa794d25cd6cf4dfe054eba600d4f813a5]
stable/6.18: [8cbeaea4d325f0fc980736b44a06dd1a30e177ff]
stable/6.6: [c5525a1021c76856fb0c4f9d0dddfeef25d72b9c]
stable/7.3: [a5de200ac41bede9ef7f7f173e76f50fe6d5ca71]

CVE-2026-139054: PCI: rcar-gen4: Limit Max_Read_Request_Size to 256 Bytes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139054

Introduced by commit 0d0c551 ("PCI: rcar-gen4: Add R-Car Gen4 PCIe
controller support for host mode") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0a5c6bd797c2b9900034983a1118d27eb2f2f16]
stable/6.12: [e280a383490e7ef1539c32760bd3fcb507d1f540]
stable/6.18: [48ab9100bc0a29d367c2e2bd7c64dc2cf16c9ebc]
stable/7.3: [f44903fd54634e5b81bda4b90b6b583cd75d7157]

CVE-2026-139055: ARM: imx: Fix suspend/resume crash with Clang CFI

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139055

According to the .vulnerable file, this bug was introduced by commit
1a4fec4 in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [242757d109bd5c9b8fb7194fb4d44625be0b859a]
stable/6.18: [6922b35cb2bbbe0522031cd811796adc1693180c]
stable/7.3: [bc439f8c590e5b90473a48b39dcbc07259ce9327]

CVE-2026-139056: wifi: rtw89: cap firmware section_num before parsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139056

Introduced by commit e3ec701 ("rtw89: add Realtek 802.11ax driver") in
v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [273b0a8be083df6d0319ce62caa870e927f94a31]
stable/6.1: [af2cb38215c968e441e3f55ce4f61efe99c530bc]
stable/6.12: [cad4a546a721558aedb9811208f281face221c8e]
stable/6.18: [2bab8fa4826bda9e1960bf820bc31f1b1de15da0]
stable/6.6: [9f0de13b7dea30decdc9f3935b8bbe9410d427b7]
stable/7.3: [05900047061ff42110ee2052e9d37d8d7fa3eb76]

CVE-2026-139057: wifi: rtw88: fix out-of-bounds CAM write when key table is full

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139057

Introduced by commit e303748 ("rtw88: new Realtek 802.11ac driver") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10d58823cb44681466c022054030b8e68d94ce2f]
stable/5.10: [6f03581ef59d18f022186fabd9ffc3fb2aeced81]
stable/5.15: [16862a9bcd8d9f883b6fd801173eb86a8f4a7b12]
stable/6.1: [10030d93efee3ec9088523285109c6549010bbf5]
stable/6.12: [46ff3bfce058bc0d0ac54b1338582ea7985fdd4f]
stable/6.18: [aa26d4a75f2c85e062270bc5e68ce9d495fa12f9]
stable/6.6: [7aed0f9c91bcfb449216404a5df44dce825a76e2]
stable/7.3: [aa33d8dae0b47d87dc886642a709e1fd41266463]

CVE-2026-139058: memory: brcmstb_dpfe: Bounds check DCPU-supplied MSG_ARG_COUNT

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139058

Introduced by commit 5d06f53 ("memory: brcmstb: dpfe: Compute checksum
at __send_command() time") in v5.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6b07f8c06caca015a0db69e3f323b5186469bc66]
stable/5.10: [d8f75ebccf2e36445e206a4d957a2c54393ca38c]
stable/5.15: [49c8225c6a388cf79a824bc81d33ec0a79f5fac4]
stable/6.1: [5bcd0880ded0aae168c3c85d87f21ba7c24e1b2a]
stable/6.12: [374b7f2075a527123420d241323054cc50defc1d]
stable/6.18: [77b641503dddf57e0dcee9202edb60d3f1a985fd]
stable/6.6: [e0f68669c233a3e314080abe49f3db22d06a3249]
stable/7.3: [621858d077608515c043dedc1ee2847d35a20e14]

CVE-2026-139059: microblaze: preserve the MSR carry flags across signals

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139059

Introduced by commit 2148daa ("microblaze_v8: Signal support") in v2.6.30-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca35dd21a5f8343f47a23e4e5b3f0ffccf76a4ae]
stable/5.10: [99c46dfc82544c0adb2ea7d30c6b39e53880aa2b]
stable/5.15: [ea2ec2c505099d3a0f3ee8a1d282fe44e211f4c4]
stable/6.1: [91d2e032ad06f5606c281aada7ff2f1c104f3dff]
stable/6.12: [d73722aafce9ac78731f96e2d7865f126797b5eb]
stable/6.18: [1f8722a7053ffe11eff0ee402b7c5150dc808089]
stable/6.6: [54b66ea6322045d049d2f621dd1fd6ab98b1ae63]
stable/7.3: [560fb159ad7bb7765686da8d10d568f9f7270e88]

CVE-2026-139060: microblaze: don't clobber r3/r4 restored by rt_sigreturn

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139060

Introduced by commit 791d0a1 ("microblaze: Fix
sys_rt_sigreturn_wrapper") in v2.6.37-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da6829138a39fa3b9ec318ca54ff89af9d94d350]
stable/5.10: [518805174e7617238295d1f07985bb5ce69c575f]
stable/5.15: [2ab82d62aaf54e178f1829707ef6bd83a31d8304]
stable/6.1: [a3c8e0d870e9ac754732a07f9ef688589a6bb51a]
stable/6.12: [5545d027ffa2aa99fb6dfefb5c5ccef8e5cc0826]
stable/6.18: [87f78edf4b3deb58a8405d7eb401312aca7229c8]
stable/6.6: [4cb5736181bd5146c18e02d3498ec78f51cce770]
stable/7.3: [3f11e9ef8441e039c635b7acdbad992c1e27f644]

CVE-2026-139061: udf: validate the device specification EA before using it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139061

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9a2390959685ac35a58c80c8016120849a2babf6]
stable/5.10: [acc68946934990fc6c127cd494a4d024548a81af]
stable/5.15: [3ef4b50dc9678af3a212df9a0ce556d0d28aa189]
stable/6.1: [fa3433b55677f0de2c400c1ad6b0fc7c1c5d5ee8]
stable/6.12: [2a479b4380267f0352b2a603496e5dc31f771047]
stable/6.18: [66f61439a960dad287fb09d02dab5e53f3e09738]
stable/6.6: [d1458fb4b886686072388a7ce1ef6e15c6c37df9]
stable/7.3: [2959cb1fceb465db85cff47f8159375eb721570b]

CVE-2026-139062: soc: qcom: geni-se: Fix write to read-only firmware buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139062

Introduced by commit d4bf065 ("soc: qcom: geni-se: Add support to load
QUP SE Firmware via Linux subsystem") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [28b9c15f1829fff7b26db0dbbbde1c6b466cb156]
stable/6.18: [ed48f8b0ec58dd970acb5ab8cedb29f11dd8a576]
stable/7.3: [f2bc9dc41b5a4ce5fd535e50d8bc31cfd3130be7]

CVE-2026-139063: remoteproc: elf_loader: Bound the section header table

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139063

Introduced by commit 400e64d ("remoteproc: add framework for
controlling remote processors") in v3.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b32177ead5f8925aa66ceed2bd533a85196f4f0c]
stable/5.10: [1b77078cf84b567bf7319089a8875550222faba8]
stable/5.15: [987a8f1128d794cc9f3368b722ab02cc76a95ebf]
stable/6.1: [5f175efca59b00f6cca7a3e3907c47d8ec19ddcc]
stable/6.12: [a0ecbf24755257f11c961e7b64140d5e4f9a257c]
stable/6.18: [078cbede4db36844b9ac256fdc1f4b1c4c668546]
stable/6.6: [526ed2bd0e3cff628dd8e043032897ccd9ea3d0f]
stable/7.3: [fe4a7f89cbf2474d0fecc35a820757b04cfa0c1e]

CVE-2026-139064: ipc/mqueue: release notification resources during
inode eviction

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139064

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eb85469f0dd69ca145d63117450e14c31f67f698]
stable/5.10: [96fa3e879a6c0a39a7d208c796dd25d1a32e5a78]
stable/5.15: [ca7a2fdb589fb228c64feec9e9749214476296f0]
stable/6.1: [1e0d1f3f7e43bc47e421887da38f9a3e51f6449a]
stable/6.12: [7fbc41dd8a3aaf620829f5875c9693e0ee905306]
stable/6.18: [58291947b70a132144e1ed6fd6a4d9e043061a34]
stable/6.6: [d7155ac49c75e9b0ccf4788efc07763a8d99fe1e]
stable/7.3: [abdce0f17b8b6c2adff399fd79929bab584b436e]

CVE-2026-139065: udf: Make sure there's enough space for LVID
implementation use field

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139065

Introduced by commit 781d2a9 ("udf: Check LVID earlier") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [a61fb39759d719a4f4966742b4d28387e33d81c4]
stable/5.10: [9f14d3b3030cbc3537b490663be7e25f6ae27334]
stable/5.15: [b16c735ccb03904863ffeab4f6575c6fde5f609a]
stable/6.1: [49443a927e4baa5abd428590d2d6b0f1b1505ce5]
stable/6.12: [76d8f3338e12e85d7f0dc8a2e5e0761e69b401dd]
stable/6.18: [7b6d1a6763e6acbb99f12c16244b3016c865eb2e]
stable/6.6: [dd6cae2c9058467f03c148ea70154704a49922a1]
stable/7.3: [51f8743fc79597a16ff054481d4d9ae59abfd7f4]

CVE-2026-139066: media: imx-jpeg: finish the job on device_run() error paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139066

Introduced by commit 2db16c6 ("media: imx-jpeg: Add V4L2 driver for
i.MX8 JPEG Encoder/Decoder") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [30b35fd2b999e1b8c26f8191d974d20c8848d2d6]
stable/5.15: [b515e98120e2de86c68c347f3ee6543aa36a0620]
stable/6.1: [91d27b733a9354cadce56e6deab508bee8665d3d]
stable/6.12: [e86227c52828433eaff9c1315009a284e431796c]
stable/6.18: [52f216b8784f8ee32972d05b7d4827d3426b8413]
stable/6.6: [c7e97cfb16b884a59149c5fcfdeab06e05bd113b]
stable/7.3: [301b5e14f18e8d74aae2938b7fbe95f4d7894e2d]

CVE-2026-139067: media: ir-hix5hd2: Ensure rdev is setup before
interrupts are enabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139067

Introduced by commit a84fcda ("[media] rc: Introduce hix5hd2 IR
transmitter driver") in v3.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7509d2567cf92eeccc31c363a2e2ae43188930c]
stable/5.10: [923f1b35405c3ee9ec94436d8c6c84c99ca899dd]
stable/5.15: [7854a7e07c67e94fc90899b56a87be1179689072]
stable/6.1: [40b9dedb0f5d4240bb21a589021226ec6dfa8dfd]
stable/6.12: [98bb5a7b262feb93c857eda521de13ba8c4278c0]
stable/6.18: [eae391f3821000c84cb78163080c200d132b3466]
stable/6.6: [01e4ef4eab54e95c3e3c3d3368e54e0d27879365]
stable/7.3: [f47ae8023820385c749a5fe5c991fd31950f135c]

CVE-2026-139068: media: meson-ir-tx: Ensure rc_free_device() is called on unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139068

Introduced by commit dccc0c3 ("media: rc: fix race between unregister
and urb/irq callbacks") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [32999b8a9d5c4f497c9739e70ac4ee390cd650a7]
stable/6.12: [0ed13071f61f50efb91976fb1c080d5fb7eeceb9]
stable/6.18: [36c95ef77d4343cdd403f8b8ba8b8b8bab6b15a8]
stable/6.6: [e8844d82bc6f66341b51c43b9159815aca139059]
stable/7.3: [ff7c717383390db99ecb52c1017381ae92426124]

CVE-2026-139069: media: sunxi-cir: Ensure no more interrupts can occur
before free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139069

Introduced by commit dccc0c3 ("media: rc: fix race between unregister
and urb/irq callbacks") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [f9b33ec404200c03dd490ec133b8f9bf599c5444]
stable/6.12: [6ad44df3151539535a0715843caa34a6b9417fa6]
stable/6.18: [ddaf428a0f8a163ab60fb7101a5533fe5a63e9e4]
stable/6.6: [e45fc57f7b5153d46dd5a1482e99c0d1747ef88a]
stable/7.3: [9ef05df576544fa4d3d683f1c30e9073596d4930]

CVE-2026-139070: media: redrat3: Ensure we don't read beyond the end
of the packet

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139070

Introduced by commit 2154be6 ("[media] redrat3: new rc-core IR
transceiver device driver") in v3.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd49f62f4161c7340d9c9f53b67757575900c0bc]
stable/5.10: [491b0f8baa9542a16e7c55e0984948152a6c108c]
stable/5.15: [b42baeba3e17b3baeb03cbcf0ae9a90c2d37f9c8]
stable/6.1: [b3b1d853d1b87d8c400c613dc0db9ab9eb896f2b]
stable/6.12: [5aa0ed2ecf48ead5e11c4e67c7d3c2c35775f3fb]
stable/6.18: [4c443c088a37a346a1cd4894e8b0523a9bf5cef1]
stable/6.6: [2563e5f7c87a66c05f999ccc0d12494586e9e19d]
stable/7.3: [6c13445133b61f643f6db56f23db4bbd1bdb3bdd]

CVE-2026-139071: media: streamzap: Add missing rc_unregister_device()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139071

Introduced by commit 4284499 ("media: rc: streamzap: Error handling in
probe") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/5.10
stable/5.15 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [3982d2eeb1bdf7a9c14e4ff69015cb456f11da51]
stable/6.12: [b6c2603d097f114a17f23bd8de4c0068d6cb1f45]
stable/6.18: [5f475e1c007bd33bb54900a6eacd48abcf2317cf]
stable/6.6: [87a06a30b85334709900a75c268e03491aca708a]
stable/7.3: [44414b196a0c84bc50adb2a96f42027203e47dec]

CVE-2026-139072: drm/amdgpu: recompute the dw estimate after
allocating a new VM update job

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139072

According to the .vulnerable file, this bug was introduced by commit
f7d66fb in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [a74c7832b11827907de560169c7d4ac94505fd87]
stable/6.1: [94611b5aa3b8b94d5465e579c100a506faad5678]
stable/6.12: [1871143400c7f459c647867cf544ed937dd50736]
stable/6.18: [dc715d660d9255ed016b41a624e5dee69c0840a4]
stable/6.6: [d7e4ce4f399878bb46817d742387d6ed0a3114fa]
stable/7.3: [ec67981c87d574d584406ce341ab72067590069d]

CVE-2026-139073: drm/nouveau: don't dereference outp before checking
it in nouveau_dp_irq

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139073

Introduced by commit 773eb04 ("drm/nouveau/disp: expose conn event
class") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [843bc34db94bff0612c8294861b156489958897b]
stable/6.12: [2a457374b6d7669f888d8b6baff73e8b963a95ea]
stable/6.18: [ddae760f399709fdfbf295a06f8eea557302ad9a]
stable/6.6: [1a36ca42836cfd956c2c72f70188028bd39d40ca]
stable/7.3: [998378828857cc20856049b0d1fe6f5b32131659]

CVE-2026-139074: drm/nouveau: cancel the DP IRQ work before freeing
the connector

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139074

Introduced by commit 773eb04 ("drm/nouveau/disp: expose conn event
class") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f60849975a886d70883bcb6b3658c0fa83c6971f]
stable/6.12: [bda77393313c8cc9166a74c4e4331f91ce97c48c]
stable/6.18: [3ea6031d2625fd93ee17994f65140c321de46a83]
stable/6.6: [828381e536ba651078313e8187da00966edbf433]
stable/7.3: [16fd45596851eb1b14d5c9ea30aa044395ebe288]

CVE-2026-139075: drm/nouveau: disable the fence uevent work instead of
just cancelling it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139075

Introduced by commit 39126ab ("nouveau: offload fence uevents work to
workqueue") in v6.8-rc3.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [827eb9328eaed831d7cc426ac2705038a40835b6]
stable/6.12: [d45c83c41b2d7cf25dbd9ba44a35ee66aaa23c67]
stable/6.18: [f688ffe4a23ae12d2947e68b10225b208c36022c]
stable/6.6: [fba3e939ed5cb2f1cd255a6bc5b9c1fb921d8587]
stable/7.3: [bf09cf3e05011b77d00c7dd4abca760dd8fff4f4]

CVE-2026-139076: drm/nouveau/svm: drain fault handler before freeing svmm

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139076

Introduced by commit eeaf06a ("drm/nouveau/svm: initial support for
shared virtual memory") in v5.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b46ddaf0823405f81e681eb26ec98508f3eb9a07]
stable/5.10: [7403b7136f67554b1f92b5712ff7cb7b0162a75c]
stable/5.15: [bd6ff771664bc245732ef78f922d625b774b41df]
stable/6.1: [5b622e541ab68b7a681f9e58e6c3d5497ebd14b0]
stable/6.12: [796a4d6741b99c8a122582359621c43476eb24fe]
stable/6.18: [812500ab5bb8100003bbae1391c0ef16c9c3df7d]
stable/6.6: [2aad6cf9e6eecd335c423e31a5d8ffeee8eb0f29]
stable/7.3: [08d221ba875629f92018de668c3c06ca82769b16]

CVE-2026-139077: drm/nouveau: reject zero-size notifier object allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139077

Introduced by commit ebb945a ("drm/nouveau: port all engines to new
engine module format") in v3.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [38125d38d850bd2fdd5d7840c3bd52d9d208995b]
stable/5.10: [41bb34210b2a34c212a6a5b2b0ca7b7f7223bcce]
stable/5.15: [7876ae4041729b3e86a502ff56c8b64bbec38a1e]
stable/6.1: [b9be3f6da8c4d0811bb487cb30ded625b7413e0b]
stable/6.12: [8d125070102467286ebe3b97661161446fe69ca8]
stable/6.18: [c518337e597df7204244b5a174277286eb6e14fa]
stable/6.6: [37d015a5a2a569b30a21dcb080bb63b20173a6f9]
stable/7.3: [f1ef16495b494249ece0ae037121a6ed04015c8e]

CVE-2026-139078: media: rc: Add missing locking for keymap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139078

Introduced by commit dccc0c3 ("media: rc: fix race between unregister
and urb/irq callbacks") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [ab9567336171e46ce9e03ee126902b3fd7901baa]
stable/6.12: [1c4fc29cdc100535d9b697deaf5541d208f22491]
stable/6.18: [a2fe2e2f5ffa5180144d5be9f8504023a2a304f2]
stable/7.3: [77a3708e5ca3cf460fc25f2d07caf828eb440162]

CVE-2026-139079: media: saa7134: Specify rc type at rc_allocate_type()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139079

According to the .vulnerable file, this bug was introduced by commit
0f7499f in v4.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [33154da9f78041edd93f0895a7d697c67994d75b]
stable/7.3: [a79d563900e4fc4966e6666e663e2c5338c98d6f]

CVE-2026-139080: ocfs2: reject inconsistent local xattr entries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139080

According to the .vulnerable file, this bug was introduced by commit
199799a in v2.6.34-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [415ad9147484a9994ad7963c46aaf56e14dd3b49]
stable/7.3: [1d1bcc50465e24d999bfecc539753d0820ddfcc2]

CVE-2026-139081: mm/hugetlb: disable PMD sharing for UFFD missing mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139081

Introduced by commit 8a13897 ("mm: userfaultfd: support UFFDIO_POISON
for hugetlbfs") in v6.6-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [809cbe72ace890f75a9b126eb6a8b533081666d8]
stable/6.12: [981dd1db69270455ab197ca9d5e36782227cb291]
stable/6.18: [16c9d99a670bfcd77e158dda3e49d977c3615a5f]
stable/6.6: [d05e6e0f7f0472d6a67c6518aeea60962e1ce4be]
stable/7.3: [f9b393b166296deac27e48e02cf0125a81d2704c]

CVE-2026-139082: Bluetooth: L2CAP: hold conn->lock for
__l2cap_ecred_conn_rsp_defer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139082

Introduced by commit ab4eedb ("Bluetooth: L2CAP: Fix corrupted list in
hci_chan_del") in v6.14-rc3.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [32d86e048d8efedb7aa6cbbd3c36c3c435401c92]
stable/7.3: [878dd63b28288fb36acc187e27b7d4f86ffdaac7]

CVE-2026-139083: Bluetooth: 6lowpan: avoid concurrent peer_del() in
bt_6lowpan_disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139083

Introduced by commit 15f32ca ("Bluetooth: 6lowpan: add missing
l2cap_chan_lock()") in v6.18-rc6.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df5175dfcf4879f6bcdadee614ac089e5627b721]
stable/6.18: [0a76b130866b8d48fd239179ce9cf55c669cabaa]
stable/7.3: [64a6dc07805edd07e01916a2b6942488858e9f5f]

CVE-2026-139084: Bluetooth: 6lowpan: use l2cap_chan_close_unlocked()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139084

Introduced by commit 15f32ca ("Bluetooth: 6lowpan: add missing
l2cap_chan_lock()") in v6.18-rc6.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a69dd52612ea6c763f76553e355ee03b981b4ed4]
stable/7.3: [b47753eebca84904173dc4e6b6aa45c87d7a7cf3]

CVE-2026-139085: Bluetooth: L2CAP: fix race condition in l2cap_sock_shutdown()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139085

Introduced by commit ab4eedb ("Bluetooth: L2CAP: Fix corrupted list in
hci_chan_del") in v6.14-rc3.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [79ff49a72c06abdf76872dccc687e2a83c4f407f]
stable/7.3: [6dbe2ac00eb330be99898cd390be883221d6d156]

CVE-2026-139086: nvmet-auth: reject incomplete DHCHAP messages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139086

Introduced by commit c935940 ("nvmet-auth: reject undersized AUTH_SEND
payloads") in v7.4-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
stable/6.1 stable/6.12 stable/6.18 stable/6.6 stable/7.3

Fixed status
mainline: [29e027774324dbd5321a67bbd16840e8f7bcd189]
stable/6.1: [a4c65a7da4f5337d9baa2a873594c8a218c149b8]
stable/6.12: [97f424808bd3a64f5e7661ddbc205338387b2d67]
stable/6.18: [41dd730fbbf6b780b22d7ba73f138002a43f06cd]
stable/6.6: [8392df9e06f9d4f6206a06d02dec9aa266f477a3]
stable/7.3: [dc8fd2f836c0174e37e65796c9cc51a76575e084]

CVE-2026-139087: minix: reject rmdir of a directory with a corrupted link count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139087

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fc9577079df8a44ccbf39d2f06634017d286e4f0]
stable/6.12: [711fd82a6b6427d62d6db7bdcafae8d544a44f0f]
stable/6.18: [22bba6b4a5254179f6982c3d97e3a657a84bfc31]
stable/7.3: [c5e739d8ace3e3b923041844e07b68bacfe9192d]

CVE-2026-139088: fs_pin: do not trust the pin after a spurious wakeup
in pin_kill()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139088

Introduced by commit 59eda0e ("new fs_pin killing logics") in v4.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f3a6dae67c9ca3d913cbb42fe324c9b47c8d9e53]
stable/6.1: [97d4515e6bb8aa599dd025832c853724534178ca]
stable/6.12: [74aad35b4b02ac3b2e1301fd585bb458c08c54b4]
stable/6.18: [2b4feb63905895c4ba5753ae5dee490aa718612e]
stable/6.6: [2bafa437948a9a9cde2312102bde5984d1ae23f9]
stable/7.3: [d17eceb1c87db46952ee2fec202c36331916ca65]

CVE-2026-139089: ucount: read the parent ucounts before dropping the
rlimit count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139089

Introduced by commit 15bc01e ("ucounts: Fix signal ucount
refcounting") in v5.15-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [38bf603d1ea5d5a65a9cb277df75327ffec01ff1]
stable/5.15: [64b45e9ef33b037a66b3ffafeb8909c00272b4a1]
stable/6.1: [f43528c980b17aef3ee03368afe30e50ec47e2f6]
stable/6.12: [a81dc6acbdbe145b7e5776fd317002a7cfbd769f]
stable/6.18: [cb10fa39723fdfd1b7a7c1e6c33bec5ab98cf1d3]
stable/6.6: [41e644f89e556db08b535108e27dcc62859da443]
stable/7.3: [0aa5576a9836d68e4e6fa92d5bf6b95bad1fd697]

CVE-2026-139090: watch_queue: keep info_id separate from rcu_head

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139090

Introduced by commit c73be61 ("pipe: Add general notification queue
support") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [53d72818f9e2aeb03a6053544ee6efa4eb2a3988]
stable/5.10: [3b294cd9e1a0931591b9861c8372dfd32fb260f0]
stable/5.15: [5845b554a24fbf3236fd77f16b167c780514fc05]
stable/6.1: [b409f4398b9a9e6bd2cfd5938ea8f5c44e9a5246]
stable/6.12: [0cc1279cbc7a239e8cf70c3c7ef0a7eb6e16d794]
stable/6.18: [402234dde6679b144f6aed083918121ead07d474]
stable/6.6: [11dd5b46c99583ced2a6f06d9d7dc53fecf05b46]
stable/7.3: [0e08e0911511e882ac8e53b054e9952566d37a25]

CVE-2026-139091: tun: drop batched packets while the device is down

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139091

Introduced by commit 043d222 ("tuntap: accept an array of XDP buffs
through sendmsg()") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8f44631ba02afe9fff2f0a0fb66560ab19df87fd]
stable/6.1: [36d2c9209421609becf9a6fcf785ed16a577c990]
stable/6.12: [ca83186c778765e2a9b1677009329fe3dde4b18e]
stable/6.18: [32f53cb8042632c6324a96bc65bf1c14f8800e9b]
stable/6.6: [6e1cc21faa81afd0deefb6a7fd9a8b22d9e49c5f]
stable/7.3: [2b1979b2a864e7bc634e7706484f88a09a788f5f]

CVE-2026-139092: netlink: check sk_rcvbuf before charging the dump skb

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139092

Introduced by commit ae8f160 ("netlink: Fix wraparounds of
sk->sk_rmem_alloc.") in v6.16-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/5.10
stable/5.15 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [b45d37740cfb4bdfccef3fbd9fd970fd3224438f]
stable/5.10: [fa98c8e74c1e58f3ab20c4cbc74c4792d48176b2]
stable/5.15: [ba645fbee74d79f166e1e35f32cef2c6cdd006e9]
stable/6.1: [b17baf4738995a5489bc4bc2bc6d8f019ad674d4]
stable/6.12: [665144f559d860edc24449c163e2ae1d17b592f3]
stable/6.18: [68c445196b132f686c6b94a4b822b7f1aee77939]
stable/6.6: [92e09e0a575ae72e775aea9e896764c958593426]
stable/7.3: [b8848da3e0278723d02a6736949977464dc74ece]

CVE-2026-139093: openvswitch: use eth_type_trans_careful() in
internal_dev_recv()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139093

Introduced by commit b2d0f5d ("openvswitch: enable NSH support") in v4.15-rc1.
Introduced by commit f66b53f ("openvswitch: New MPLS actions for layer
2 tunnelling") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b55e5a0159c8f53edefcb7848d95eb93db37bce1]
stable/6.1: [41a3c84368412182894bd3ce13eb911a29657701]
stable/6.12: [4417563ee7025e3fc475da2574bc69097cc1f8fd]
stable/6.18: [85eaadb1a1b31e6dd869d1545bc75f4ff1330d0f]
stable/6.6: [5cedf00688a29ae8dd64381a34e6c37685506801]
stable/7.3: [4cfd4eb1004913255e5089099139399b5cd89d84]

CVE-2026-139094: net: use eth_type_trans_careful() in __dev_forward_skb2()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139094

Introduced by commit 3a0af8f ("bpf: BPF for lightweight tunnel
infrastructure") in v4.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [695e1408eb908ac7acf78069933201f92b95727c]
stable/6.1: [89be07d4c610be3c2dd01f19f00f8bb937c9451b]
stable/6.12: [3a7232df135362a042cf8728dcd80699ffa9a54f]
stable/6.18: [18a7e6f0b36b328f69db504ed6314917923ec5be]
stable/6.6: [824ff2475fc6f03cfb7a39835ad67af836ffe380]
stable/7.3: [33df534198c218d985702266a95d49432166f349]

CVE-2026-139095: loopback: use eth_type_trans_careful()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139095

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [093a28998374f4007ffe67cc661f8192c1b062a9]
stable/6.1: [b98a4edc2e16f794a265022c9e53b20853e3fbff]
stable/6.12: [f5ccefb3ec10f3876be5aa5ca372d05fb4125472]
stable/6.18: [46c82c252e46cf16c09b01da44fb766c702ddefa]
stable/6.6: [be5fff188ef3139dbfc6673b79ff4e284b7ceff2]
stable/7.3: [54972be11b8f639a506bbad1cfb75958e5c042a3]

CVE-2026-139096: tcp: initialize mapped children before route lookup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139096

Introduced by commit 1c17f43 ("ipv6: Move ipv6_fl_list from ipv6_pinfo
to inet_sock.") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [b7ff0e7a9ae3df2f123807a7e670bc348b1e1b9d]
stable/6.12: [3509cbe37788164055e2fac9fd8b0d6a0a65ce48]
stable/6.18: [5a26ce1b6be35d4d6f744279e76de639f2055412]
stable/7.3: [ca5dec39bbfec68d2356bcd1e3dd5c0379c357e1]

CVE-2026-139097: apparmor: fix check SCTP bind, and connect permission checks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139097

Introduced by commit 56974a6 ("apparmor: add base infastructure for
socket mediation") in v4.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a82f9a06459ff1c37b5e97b204430442cc076e3]
stable/6.12: [e436d24103c843b4d102940f1e7903165424cf36]
stable/6.18: [2573f4399c0e24f7f68d0d3893ddd89432254ff4]
stable/7.3: [01e02c690b6b85e807330d328592dafd04fc6c87]

CVE-2026-139098: tcp: avoid double destroy in tcp_abort() of an unaccepted child

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139098

Introduced by commit bac76cf ("tcp: fix forever orphan socket caused
by tcp_abort") in v6.11-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [dbd62ad55a4c898f5a4c9edb20c0c062afb799df]
stable/6.12: [35732ee7c3a78061dea9421d44d382c94f53ff6c]
stable/6.18: [ee9cfcb38b09569c50ce0ab3dabafa201c498ae1]
stable/6.6: [b6bdafd96b74ad0684f09599f9d56695c1854968]
stable/7.3: [92f78b000427f5705171497135fe4f0d202c0a88]

CVE-2026-139099: net: bgmac: fix TX DMA unmapping and slot cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139099

Introduced by commit 9cde945 ("bgmac: implement scatter/gather
support") in v4.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4f45e97b3aac2282f2b436d97338c9c2c484d093]
stable/5.10: [88979640f4155bf94ffdb71e202e6f2bbb77f5c6]
stable/5.15: [0e5a0f01e9b6cc1866305972eec902dd5f82a0ad]
stable/6.1: [6538279222f65f05698fd7edf39b440ad2b5de35]
stable/6.12: [74c41171e6dbfe33487f2314b717905a617fafef]
stable/6.18: [1d25a2c0f491c410efc25d082a47b5e20eae91d0]
stable/6.6: [e86b4724bb4d0e133cab811635d937cafc9ae5b8]
stable/7.3: [4489cb65d52e488e60b88022b25122e887e24b6f]

CVE-2026-139100: gro: do not GRO GSO packets with inconsistent payload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139100

Introduced by commit 5eddb24 ("gro: add support of (hw)gro packets to
gro stack") in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [de788d8a7032475f900c16e9cc0c1417f4f719eb]
stable/6.1: [0e8591ce1c86da0dadbadfd305de9dc5b7743017]
stable/6.12: [8cbc7f5da4e03cf527d61e0c96c866ebd0032c7a]
stable/6.18: [364e049a090fbea1cfdd4ac04ffe2d56e48ce01c]
stable/6.6: [a34902e04a381881e1e096dce3071a7801b52760]
stable/7.3: [b37485e08dcce6db7e78f5c90d99c512170e983f]

CVE-2026-139101: eth: bnxt: hand XDP frags over to the copybreak skb

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139101

Introduced by commit 1dc4c55 ("bnxt: adding bnxt_xdp_build_skb to
build skb from multibuffer xdp_buff") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [364b88b54fc260d22ee318bae862c2d7d8c31dc6]
stable/6.1: [637705bb477f0bf86c7c5c8b5785605b5f1560df]
stable/6.12: [3c018b9073a30bd24ee2e3263a5986f427e5dfa7]
stable/6.18: [db338bccf2d2ff676ae2c78714af3de5c3ce18d2]
stable/6.6: [7b2b3f09c51dc080db58d3bcae641d2629e05004]
stable/7.3: [972281a89a906c0637a7b967653cd900fea38189]

CVE-2026-139102: eth: bnxt: free XDP frags when xdp_do_redirect() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139102

Introduced by commit a7559bc ("bnxt: support transmit and free of
aggregation buffers") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c10f3420d59859df107838aa97b49357616d9b47]
stable/6.1: [dc0bad9279cb1a899120219895e086896545153d]
stable/6.12: [00017064ceb31e1a2fc4cb2161a80273b134a4df]
stable/6.18: [39b324489666914165ec99719c3167758eebeb3f]
stable/6.6: [a7483cb7fff5ab02596bd62c335bd2cd7a30cddb]
stable/7.3: [bd56d9c36a640d7540a2313d5728c210b029255d]

CVE-2026-139103: eth: bnxt: don't leak buffers when XDP agg buffer
allocation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139103

Introduced by commit 4c6c123 ("bnxt: adding bnxt_rx_agg_pages_xdp for
aggregated xdp") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1b2f02fb4ba92d01603c8261c94be8d348de65b0]
stable/6.12: [6ea0a69fb3a42a8f09f7b1f62d236818a4a20de5]
stable/6.18: [59ef0dc55089a6bfc711a5d2367c20912e1495d2]
stable/7.3: [e83550fdb3eccad6095d70d2b07571b31475d546]

CVE-2026-139104: eth: bnxt: recycle agg buffers when Rx head buffer
allocation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139104

Introduced by commit c0c050c ("bnxt_en: New Broadcom ethernet
driver.") in v4.4-rc1.
Introduced by commit 4c6c123 ("bnxt: adding bnxt_rx_agg_pages_xdp for
aggregated xdp") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db2c610df81e34d497f49b68a0a1681c3f203bdb]
stable/6.18: [df48a08a38f744a6a9dd31d5c67872c8d0e3d783]
stable/7.3: [a91d91e41021f9f3fcdea5b440eaf5a8327e638a]

CVE-2026-139105: netdev-genl: ignore NETDEV_UNREGISTER rebroadcasts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139105

Introduced by commit d3d854f ("netdev-genl: create a simple family for
netdev stuff") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd0909e963ed8f36967bd072ed484be7babe46de]
stable/6.12: [7af6433b10582713f762a3c04cb00355805033f7]
stable/6.18: [adf47f2babc5f6e6536640f5fd20c11c51058399]
stable/7.3: [85780eacecdbe095c1ba4f3659d2cdfcc69d5ca9]

CVE-2026-139106: apparmor: check connect permission for SCTP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139106

Introduced by commit 56974a6 ("apparmor: add base infastructure for
socket mediation") in v4.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f764c08bb191a8c8f4051926dba0d25d195f39b]
stable/6.12: [9e1b00b726b2187d4ad9bcaa41a9f3d443968e94]
stable/6.18: [051ea2743b32f83bf7d3673a3a134e7d232dbf39]
stable/7.3: [250e001cc4bf5f8ca3bdfa028454db16813cf3aa]

CVE-2026-139107: apparmor: convert duplicated dfa transitions to match_char()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139107

Introduced by commit 21f6066 ("apparmor: improve overlapping domain
attachment resolution") in v4.17-rc1.
Introduced by commit 031dcc8 ("apparmor: dfa add support for state
differential encoding") in v4.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e667fc72f7f4a54674962c324048ca2cc58bc703]
stable/6.12: [76ecd1412c4a038475c25b82c60b16a1a8f0b0d6]
stable/6.18: [edddb2e907ccbf70600a1dca3c0c0841630c4a53]
stable/6.6: [56ad6b6c08459b5b3ba4cb1ee2cfe0bbda799dbf]
stable/7.3: [920e782ca7c6026865200d7901e1459ee5915aa5]

CVE-2026-139108: apparmor: fix table_size() integer overflow on 32 bit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139108

Introduced by commit e06f75a ("AppArmor: dfa match engine") in v2.6.36-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [449195a4bb7d9c456c02b871eec6905edb449bd2]
stable/6.12: [9a934c8a856423dc55c3f7dd001dd48b455b27a1]
stable/6.18: [60b954df92a58869cbfc0dcc4947f8b5ab309a89]
stable/7.3: [3b2d73aa4c0228b232af7950f2d0cc32b9b8b81a]

CVE-2026-139109: apparmor: fix a leak on a rejected string table entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139109

Introduced by commit c140dcd ("apparmor: make str table more generic
and be able to have multiple entries") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7bd6285ffeb425793334f6d48ccb5035cab2fa7]
stable/7.3: [7a2962d20612a834e45d8a8bde5b36abb8e93aeb]

CVE-2026-139110: apparmor: mediate AF_UNSPEC socket disconnects

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139110

Introduced by commit 89ac6aa ("apparmor: push inet mediation into
profile callbacks, and improve auditing") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [049760746597cfd054c181fe850531be3c1e7358]
stable/7.3: [6bac94125c0b9471f46a18be21916d6d4a5bcd60]

CVE-2026-139111: blk-iocost: publish hweights as one atomic value

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139111

Introduced by commit 7caa471 ("blkcg: implement blk-iocost") in v5.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0150554a3f38e1850d5964102eb89a720c5fe789]
stable/6.12: [b837673eaaf820481843901b8505968c31157189]
stable/6.18: [eaa12d1932546a26816865df96afa2dcdc26d3bf]
stable/7.3: [da227c9773756e829388a1740f311d2f2d8b0ede]

CVE-2026-139112: rnbd-srv: publish the sess_dev at the end of OPEN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139112

Introduced by commit 2de6c8d ("block/rnbd: server: main
functionality") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [08ebf69c78a02afb39b7728f3358c09bc4cf067d]
stable/5.15: [09a61095f582500ccface75a664bae226522ad74]
stable/6.1: [273408c3a7a5c16442b0fe902a8e88044a112553]
stable/6.12: [ffddd6e86a926a201af6ae903af6847cbe1e8ebd]
stable/6.18: [53651d26368168f2b9971cf7136510c9af803777]
stable/6.6: [310b79760a901d6aff2f968b8de41de29e75d58c]
stable/7.3: [0fcec36fc1a28ebb29a524088e472605ca224840]

CVE-2026-139113: rnbd-srv: fix use-after-free on two CLOSE messages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139113

Introduced by commit 2de6c8d ("block/rnbd: server: main
functionality") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4912dab88baa5f7034dc9e38807804d470ae5438]
stable/6.1: [c47d198faf301278927ae62802626d19c32332d5]
stable/6.12: [0368a1ebc080e42f5c1c2708c621deae05fdb629]
stable/6.18: [c366173339de0cfcc3cbcaccfbe726459f9f96d4]
stable/6.6: [d8cb9e9ba95dce0c4731f3c6cf50632fd8540cad]
stable/7.3: [ccae722c4bc716df8a4cdde462071d034f92f32d]

CVE-2026-139114: block/rnbd-srv: drop the sess_dev kobject unlocked

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139114

Introduced by commit 8cee532 ("block/rnbd: server: sysfs interface
functions") in v5.8-rc1.
Introduced by commit d3a95cc ("block/rnbd: call kobject_put in the
failure path") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81941915d53ef3384ab4e4b68e92673e66cf66d7]
stable/5.15: [fedc9790a6244a78dddd7960624ad9d00cc1a483]
stable/6.1: [a110a2d2d319bd88678d376192dba618a27e6689]
stable/6.12: [b372510d792ab1ee6feaa51affc750ad19e5f5c3]
stable/6.18: [7ebd7b6652a45ced3ea6455c4516d1bff9667b77]
stable/6.6: [4062767ee2066685018987e24645741350acff9b]
stable/7.3: [fe6edac8f026c17b2ccf378de9ed77f2eebb86c6]

CVE-2026-139115: block/rnbd-srv: don't free the device on a sysfs error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139115

Introduced by commit 8cee532 ("block/rnbd: server: sysfs interface
functions") in v5.8-rc1.
Introduced by commit d3a95cc ("block/rnbd: call kobject_put in the
failure path") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d9667ade40f986c565769a900ced6ee95edd33c6]
stable/5.15: [49f610e56795fe59acbedb673288606a4d6219ba]
stable/6.1: [f65028b2fadec4919b77bc55130ab8401800fbe0]
stable/6.12: [c44b41827bc8aa8dbc7c6a21be30c27e3cb606a2]
stable/6.18: [6e1b4893c19d681a35c7889e566044bf7b3a4128]
stable/6.6: [93deb589f24224dfc43e5dc03c3f9c9ea2e893cd]
stable/7.3: [f000dff3584a5f79ab8006fd019618f01c4d4918]

CVE-2026-139116: drbd: take req_lock to skip the initial sync as peer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139116

Introduced by commit b411b36 ("The DRBD driver") in v2.6.33-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bf7fff620c890a7ee0b444f1c7e9f0d1263a30ac]
stable/5.10: [74b0c372f825198be92fd409c68fafbfef033c53]
stable/5.15: [ca866e68905ff7a436f48de95c02570f51127553]
stable/6.1: [e2b1704635d109ecd58f9647f8346715636477a8]
stable/6.12: [352f718cbebbe04e7fd5259c0bd34b690fec21ca]
stable/6.18: [bd6707e6fcbe7b90507bb81423aa0dacf280e236]
stable/6.6: [c49d12d90c06bc7479a15390b885d8c2ea669c7d]
stable/7.3: [7bffd0c804ff390cf8f7f4edc22511d55d4bf60f]

CVE-2026-139117: drbd: stop the start_resync timer of a dying device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139117

Introduced by commit 370a43e ("drbd: Work on the Ahead -> SyncSource
transition") in v2.6.39-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a439d3fe3ec2bfe0b4ccb77973ae97949bcf46ec]
stable/6.12: [87681f866a5a71cac3a194a1e7cb6aab48b3d6af]
stable/6.18: [59888bb58a9d888a24999f66cfeabea65bed8b38]
stable/6.6: [c6c0f71eb8b8d91c5b714318057d4bedabf30f2c]
stable/7.3: [041733a0e5892f2bc5adced60c212d1fdc3ff503]

CVE-2026-139118: blk-mq: free the bitmaps of tags in the SRCU callback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139118

Introduced by commit ad0d05d ("blk-mq: Defer freeing of tags page_list
to SRCU callback") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10b249e9b05eed0c4c65b9b89dfc2cf33d68d19a]
stable/6.18: [0c7429cb66aea8c37dd5200721910fd39327f26a]
stable/7.3: [ef9cac5ed4c982ac2f9983de6f1d25b391a8ae19]

CVE-2026-139119: block: partitions/mac: compute the sectors in 64 bits

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139119

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c55f94317249bc195e197f6a8730c843e72ea8c]
stable/5.10: [20e613fe1c125416cbdadaf85c78c0c5877093a2]
stable/5.15: [00cd90f87a1a98f37a78394f7861d61505802685]
stable/6.1: [f0da56564f073a747eddd2bce75b3fb44af7055c]
stable/6.12: [5312c2da586b1ae427eb7002617c5b79c337a3db]
stable/6.18: [97e914f44714a81c56809c9d8cd113774ad45b14]
stable/6.6: [e95b0cb0825c28580144f5aa5ed137d906ce61d7]
stable/7.3: [19ffd201c2622363a30be5e2535520b1c80647fa]

CVE-2026-139120: blk-mq: set up a queue under tag_list_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139120

Introduced by commit 868f2f0 ("blk-mq: dynamic h/w context count") in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4fcc499ea9bc31b02393904a1903e794d146f5f7]
stable/6.18: [e7e089b61901be0f4bac6b1d8c8f8e25cf178280]
stable/7.3: [515e211124113b4faecf3b0cb20087965286ee0c]

CVE-2026-139121: blk-mq: exit the hctxs of a queue under tag_list_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139121

Introduced by commit 630ef62 ("blk-mq: Swap two calls in
blk_mq_exit_queue()") in v5.13-rc2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [89a2381482d8ff8e4fe0b7d32797bb4f77503b89]
stable/6.12: [f179c59bea9959901d6b9f0a7e45c170d6fbb2e3]
stable/6.18: [2aa679bff2e9a90f8a39e769ccb0b03d945a5c52]
stable/6.6: [a6f435cba9508e6ee9f81c1b32ebce9e90031023]
stable/7.3: [b11079315bcbe2bd947e5e819e5f5c03451afc61]

CVE-2026-139122: blk-mq: quiesce a queue that joins a quiesced tag set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139122

Introduced by commit 414dd48 ("blk-mq: add tagset quiesce interface")
in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [71ec3c7d6db80737b781d2739d1325b7e39758e1]
stable/6.12: [6a845ca6db13dba90e1938b4abaac72d4f298782]
stable/6.18: [976624ef436222a0024c7e70596beb17f2ddee58]
stable/6.6: [713076f1466c7c3c6fb698e3188aec34cd5e3326]
stable/7.3: [d5b692b20b48c5197ae43f8090d75b4a6df08779]

CVE-2026-139123: blk-mq: don't forget a timer the driver has restarted

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139123

Introduced by commit 320ae51 ("blk-mq: new multi-queue block IO
queueing mechanism") in v3.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0db9f8968a8941d4fc9fddf220d4983d9b68deaf]
stable/6.1: [5c32acbaa71a87e7cfb610def7beae1ba4bf4816]
stable/6.12: [f889ad0560d113b836eff80a4c7454c8afb35c89]
stable/6.18: [4120a6490975ab830791ccac642f5651e8032d97]
stable/6.6: [05cef7a6e717067c01930fd065bf25d3c01a6d4d]
stable/7.3: [a69cc72c747a030516b44f2bdd0d4f3fa5706636]

CVE-2026-139124: blk-mq: don't bring back flags of a completed request

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139124

Introduced by commit e5c0ca1 ("blk-mq: release scheduler resource when
request completes") in v6.5-rc7.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [9531230ee1fcb8eca2c9cbb9bf02651cbf798842]
stable/6.1: [6c681181a9adf301550d5539b52b07d0e13292ad]
stable/6.12: [5d1abbe56e767959389a14f9f894c7817b64bdca]
stable/6.18: [01686e7fffa83df2b36707ef7df2484e984b8e3b]
stable/6.6: [a41beacd62449f29337419f40967e0e63ef06b0b]
stable/7.3: [47947572ad14c01872b60e91084954e0b0ebcadb]

CVE-2026-139125: blk-mq: keep sharing tags fairly after a queue update

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139125

Introduced by commit 868f2f0 ("blk-mq: dynamic h/w context count") in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [620cfc7a664278a55d068ed88fff1242fddc4ef2]
stable/5.10: [6dc3e947dae677696d23a25419461fee033dc439]
stable/5.15: [2635fea90464169f9877fef23e6724fa6f8cf51e]
stable/6.1: [43a4f0ea96fc892f7db0e617b763cac85addd620]
stable/6.12: [0754b9cddc086d646e5d89de0392f5e972ae6da3]
stable/6.18: [d9ddab0b8b7218a72c6985e07e0df823688b886e]
stable/6.6: [07c0002942664e0b0989c70694f76e0e7ab9508c]
stable/7.3: [e36706f3e33c516e599278e5572649097ffde50c]

CVE-2026-139126: blk-mq: don't trust the cookie in blk_mq_poll()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139126

Introduced by commit 3e08773 ("block: switch polling to be bio based")
in v5.16-rc1.
Introduced by commit dd291d7 ("block: Introduce zone write plugging")
in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [24974185999fd80b676fbe2a6c7a97bbd38aaf3a]
stable/6.12: [e40dc9c454ef3fc136e2de2e69f365cc570bd7a6]
stable/6.18: [7394fa1f5cba107a5b921e0b359af660a212bf7f]
stable/7.3: [f6d85fc206d58ac6d91e73e865329124ba57be60]

CVE-2026-139127: block: don't lose the status of a failed flush request

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139127

Introduced by commit 2e315dc ("blk-mq: grab rq->refcount before
calling ->fn in blk_mq_tagset_busy_iter") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [67c43ceaa29e9b904216651697adf20445b219fc]
stable/6.1: [98b2dabb092e2ce8591d977b45efc47d665bd5fe]
stable/6.12: [ea7cddd9f8cadb075b9fc9cb40f62f9dae8e7ccd]
stable/6.18: [60c6f63a062ccf84b27b997be11cf305c5a4ae33]
stable/6.6: [a1babfa5627cc95ae51d12aad8215d02ed3be444]
stable/7.3: [204a406cd53537cb89a75582c3264c471e842577]

CVE-2026-139128: block: fix use-after-free of the disk in sync_bdevs()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139128

Introduced by commit a869870 ("block: move bd_mutex to struct
gendisk") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cebb1c2331c2af1b7f1c822ac672a7f77b54bd90]
stable/5.15: [179c1c3c2adccf55743e00dc5bb073f9ed260ec7]
stable/6.1: [5c3dcf8103ed7c87c046e1be47892f7256238ca0]
stable/6.12: [c98a383aaa585e7535e4f2486474a907cf3958cd]
stable/6.18: [28ec6d30c573893a478829e0e7c4222c3d0642cd]
stable/6.6: [8f5c60c3a04e06c0512a4816d690c249f78237fe]
stable/7.3: [86a3554597ca63d77dd75713c409c815e2ef0eb2]

CVE-2026-139129: xattr: always invoke cap_convert_nscap() for
security.capability writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139129

Introduced by commit 8db6c34 ("Introduce v3 namespaced file
capabilities") in v4.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f4a9e682f7fa5becc3af7204606d9bf4780e425]
stable/6.12: [a0d86d8e7297fb51b924642fe256b4a8d70ff7c7]
stable/6.18: [136fbb8cba5236655a4e0be62b96a8f3bb4f3568]
stable/6.6: [95d264a93340840b52d54ccf321dc7e4875d88b4]
stable/7.3: [3a0260fc82412405c00491efe2287650bcbfb373]

CVE-2026-139130: ASoC: SOF: Intel: hda: Stop the controller before
freeing its DMA buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139130

Introduced by commit 9e6966f ("ASoC: SOF: Intel: hda: Keep non-alt
mlinks powered at probe on ACE2+") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [11ae63bd9030349a0136fb2edd1622a4a029edc8]
stable/7.3: [83b15cf6a6113d1f7336ad83f520ae36e52e4220]

CVE-2026-139131: fork: Let nobody keep a task that may not come to life

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139131

Introduced by commit 9066030 ("bpf: Add kfuncs for storing struct
task_struct * as a kptr") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5cf0881344cfa0a3b558107741884d8f43269d7b]
stable/6.12: [b9f310aedc5e02837d6ab977a5d3048e1417bebd]
stable/6.18: [0d0958d314f95d832cf0df23fbe2fa2619e4568a]
stable/6.6: [a1f993db18fa791794b08aaf95fbf35c25f47a78]
stable/7.3: [8d4f952d9b5f43447a6d3a9e9ec4a1bf17f6cf79]

CVE-2026-139132: octeontx2-pf: pass the skb to otx2_dma_unmap_skb_frags()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139132

Introduced by commit 195c3d4 ("octeontx2-pf: map skb data as device
writeable") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [92cb8653970e4efaa7d2c2e2819c6d050b25e462]
stable/6.18: [6f513294bbc34027fe6fe57e7a5e39c3aec4ed1d]
stable/7.3: [91de947d27493d391da5629165dd81cc5a2177ab]

CVE-2026-139133: octeontx2-pf: fix skb use-after-free on ipsec transmit drop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139133

Introduced by commit 6a77a15 ("cn10k-ipsec: Process outbound ipsec
crypto offload") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14d01ff1a4952198abae713a4ad428e07819b4aa]
stable/6.18: [0043132c0b21661fe5b887b30ebb5114955cf7bc]
stable/7.3: [dda90148483fb3ef8f6c1d3842b4970bdddc238d]

CVE-2026-139134: net: mctp: free reassembly head skb when key_add fails on SOM

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139134

Introduced by commit 4a992bb ("mctp: Implement message fragmentation &
reassembly") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d2bfe74a8fe219a86b86c1f126e1d722a5001790]
stable/6.12: [2f3bcca32ddf14dd61ea280089a3b1dd4c2493bb]
stable/6.18: [29087f7d8a36155b805d8b70cc8940c66ed691fb]
stable/6.6: [e9bb19cc98c66ad7fc695806e10b63a5c0dcec67]
stable/7.3: [dcc521f4255a390c6e4d14f6cca8622a91c59585]

CVE-2026-139135: writeback: don't kick a missing wb for dontcache writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139135

Introduced by commit e1bf796 ("mm: kick writeback flusher for
IOCB_DONTCACHE with targeted dirty tracking") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aa6439028dc39230e62917ba0a7dafdc103564cf]
stable/7.3: [7563d6969fe7fb497eeafc0e71d27f5364ab7b14]

CVE-2026-139136: net/mlx5: Only set num_doorbells on a fully initialized SF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139136

Introduced by commit 11bbcfb ("net/mlx5e: Use the 'num_doorbells'
devlink param") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa503935c2d6603856dafff0a0852631ab6e9503]
stable/6.18: [3338ecb532c27af28c7c41eaaab4b0b7795f6a0f]
stable/7.3: [2dbe2d06ec09a8cc06186cc052217f666f45e9d1]

CVE-2026-139137: ice: set in_use only after preparing Tx timestamp index

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139137

Introduced by commit ea9b847 ("ice: enable transmit timestamps for
E810 devices") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50870d62116038e6f1e17a6aedcf2a95cec37ec7]
stable/6.1: [b4a20a74e94034ae598ddee6652fbd8cc9250bf9]
stable/6.12: [b19ee0a8f588d010e22942bfb5f06b0377973370]
stable/6.18: [9690bb030143b6eb56b2e9abd28280fe229ae42f]
stable/6.6: [11d54e081223bc1035a47d0a306d7468f7a57d69]
stable/7.3: [bac741bac969635a57ed4a4ee5281adad0567240]

CVE-2026-139138: ice: use reference counting and SRCU for PTP port access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139138

Introduced by commit e800654 ("ice: Use ice_adapter for PTP shared
data instead of auxdev") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [d5d859a6efff473d799d35999a35aa764dcc185b]
stable/6.18: [85525fab62d8dbec58445de0c1ced59da4bd2d70]
stable/7.3: [91b962d7059d63a8566868be6f2871ed3c2cbe89]

CVE-2026-139139: ppp: linearize and segment bridged packets when required

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139139

Introduced by commit 4cf476c ("ppp: add PPPIOCBRIDGECHAN and
PPPIOCUNBRIDGECHAN ioctls") in v5.11-rc1.
Introduced by commit 55a5d8f ("net: pppoe: implement GRO/GSO support")
in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0de4e69cd021c99d0aa13e1f30aafd13ad74a2a5]
stable/6.12: [d00e49e4021fab9e605f3ce2a8f7aa3d1d659b23]
stable/6.18: [cb4159f1bac4fc324d809faaf31eef4fe4e7bb73]
stable/7.3: [5e5dcd56f86d2c65f4c5331ac5035dd8033a1d3b]

CVE-2026-139140: ipv6: Protect multiple routes insertion by table lock.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139140

Introduced by commit 169fd62 ("ipv6: Get rid of RTNL for SIOCADDRT and
RTM_NEWROUTE.") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4c6fbb1fbafa85029fa789b5b01f39ebcb459d1a]
stable/6.18: [88427a63afa99e11db98e12f9245bb5a626b9b1a]
stable/7.3: [3de1e2d28d1b51e01897b3e523d3a73d9ab3f785]

CVE-2026-139141: net: dcb: initialize PFC value before calling getpfccfg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139141

Introduced by commit b94b013 ("ice: Implement DCBNL support") in v5.5-rc1.
Introduced by commit 5effa78 ("i40e: Add netlink callbacks support for
software based DCB") in v5.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca87a2dffbb550fc934647d5e8d1c4ae85590132]
stable/5.10: [fe58c5ae957b30da483cb3abc1ae9888716c0b47]
stable/5.15: [dc05db00fff80eb47abc6f530202a5729cc1e574]
stable/6.1: [f8b5f7a291ebd83d1d4df7eb933e5077221c21c7]
stable/6.12: [eedcc28f16d6ed21fd5c8f5302d0611c00e475fa]
stable/6.18: [581328d3342577aade1f5673469387789d88a651]
stable/6.6: [e52a4c4030db8cebbbec23803ccf8acf21998159]
stable/7.3: [39042ffba46976f559efe8471c2d2264571f7d34]

CVE-2026-139142: net: bcmgenet: recover from a failed resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139142

Introduced by commit b6e978e ("net: bcmgenet: add suspend/resume
callbacks") in v3.17-rc1.
Introduced by commit 254f323 ("net: bcmgenet: revise suspend/resume")
  # for the WoL parts in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.12 stable/6.6

Fixed status
mainline: [1c1f51c3ee9ccf86462e36548291ed44fecd5355]
stable/6.12: [52b7ccc85407f65679a223d8e5ed1df78fabb8cc]
stable/6.18: [e8a57faa093037a2f253354ffe4ee1dbcb47dcd0]
stable/6.6: [c14988edf9ca6145284ab6b080f67ce3d29ebe00]
stable/7.3: [357902cbc81465b71de69db5616d06a2f2cba244]

CVE-2026-139143: block: don't enter reclaim under rq_qos_mutex

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139143

Introduced by commit 9730763 ("block: correct locking order for
protecting blk-wbt parameters") in v6.15-rc1.
Introduced by commit 5d726c4 ("blk-cgroup: fix possible deadlock while
configuring policy") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [045cbfc369f5929ed473f7c200dc2e8146569ce5]
stable/6.12: [af1420828dd88ea79c982f262821cfd30377a88b]
stable/6.18: [bf274719847ecdf1c19a0af3aed087b693033f25]
stable/7.3: [d8d1acc226f1f4b7efd32391f703b2d43521b3cd]

CVE-2026-139144: blk-iolatency: flush enable_work after going offline

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139144

Introduced by commit 8a177a3 ("blk-iolatency: Fix inflight count
imbalances and IO hangs on offline") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [020f61242d6ebeba5f8f2ef6e429aeffdd63f1c1]
stable/6.12: [68a4ccb37c1249e8c03c8b9152dcc46a0f6d8cb7]
stable/6.18: [e35f02c7e7e2b248fa2c8034240eb31a48a9403b]
stable/6.6: [291a540566035835f8da42c6e68a8bdb89b04d98]
stable/7.3: [9debb2a0b8af1f13f30ef059bda305d4e95a6db8]

CVE-2026-139145: blk-cgroup: don't free a blkg with its punt work queued

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139145

Introduced by commit d3f77df ("blkcg: implement REQ_CGROUP_PUNT") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4def096314cf29fb6940b74c087a0b923185580e]
stable/6.12: [e01205c30385f5f2c69df9fd05a34a486a725dd9]
stable/6.18: [7f95ed09d6412c085526a0a78d7c4301e96924e4]
stable/6.6: [e1a5a4500286a74cc8cb011eabe6a98b36de4df3]
stable/7.3: [3933c871982c626571671e4d4929d046c26da50b]

CVE-2026-139146: blk-throttle: don't truncate the cgroup v1 iops limits

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139146

Introduced by commit af133ce ("blkcg: move blkio_group_conf->iops and
->bps to blk-throttle") in v3.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d96874ba80ba7a2ab578ea9139c2af79c353b88]
stable/5.10: [c7cc03fbdba143c20cc0c8d7d80371d6f530a22f]
stable/5.15: [1a404954130d2cafba1563fbc77f2b7a87a443d2]
stable/6.1: [6eabc3a55b2847164d362b13af2a372dc2d42959]
stable/6.12: [e0fee443b3ee1efecf00722f98400159dadd7ed5]
stable/6.18: [24fe4082c03acd649c1284c25db3d31f34a90036]
stable/6.6: [bf11ef4b5710e9cfe0b94e67cfa38e6acd1063fb]
stable/7.3: [ee3dde4ea51752fd908f9a9510b6020365efedd1]

CVE-2026-139147: blk-iocost: free struct ioc after a grace period

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139147

Introduced by commit 56cc24f ("blk-cgroup: don't nest queue_lock under
rcu in blkcg_print_blkgs()") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [05ce1df3756773862c056ca8698f8ec4cdd7fe98]
stable/7.3: [c83c406922a2fb59e4abd5fce0624494b4f961d1]

CVE-2026-139148: blk-cgroup: keep the old blkg while reassociating a bio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139148

Introduced by commit 457d3c4 ("blk-cgroup: don't nest queue_lock under
rcu in bio_associate_blkg()") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0e1daaf9b20df2125452846f768a68d8ea280adf]
stable/7.3: [ea58c831fa3e8af216b8a35668f8f8bc9cbedb0a]

CVE-2026-139149: nvmet: don't clear sq->ctrl for a Connect with sqsize 0

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139149

Introduced by commit b71df12 ("nvmet: avoid duplicate qid in connect
cmd") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [89480d137bf0d943a82c64f86ae2407a15276b5e]
stable/5.15: [6c6d541fdc556659d6e8d6d608d38fe03bbd82cd]
stable/6.1: [b6c4b529ef42c6995a75c2384a19fbd4f3740bb0]
stable/6.12: [6c28bf6920b09baec6852d3ca58b52778e1464b9]
stable/6.18: [24b9e5fb0e160802950aa0caba19576edcc9094e]
stable/6.6: [24177b0909ed41af78e7b5f73e864bfc116fd806]
stable/7.3: [961ff9e3a453665574fa143ea5f496b97350333a]

CVE-2026-139150: nvmet-rdma: fix double puts after a failed RDMA WRITE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139150

Introduced by commit b09160c ("nvmet-rdma: add metadata/T10-PI
support") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f1dac2a2e75260d1466d9f03ccf0944d6d0449a4]
stable/5.10: [04284e1aaa2644d0545b4da5796032b9bbaf3bf7]
stable/5.15: [8ad99847a4404d6511e9dc96d3424145594dc878]
stable/6.1: [96ef50841a6b1dd9aca7e6161306574c16f9dab7]
stable/6.12: [5355474f0cef789cf22236351cf18d09ffa46984]
stable/6.18: [7adbb35416225a013739854fc5014417a835b4ad]
stable/6.6: [924393942038ea82073719ce999cc7272584f40e]
stable/7.3: [79c4b29b0520d52010caf94bc7b1b44c3e9de6f1]

CVE-2026-139151: nvmet-rdma: disable interrupts under rsp_wr_wait_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139151

Introduced by commit 8f000ca ("nvmet-rdma: add a NVMe over Fabrics
RDMA target driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14e4e09443ac2b5cd90c1e313ee3c0bdd4928e0d]
stable/5.10: [f1e56916c140dee03248a744e4990c9e5374e9b3]
stable/5.15: [1fecac24f5e89cb93ae9991476c2fef3812987d0]
stable/6.1: [4cdd627da94f90901c2208009b0e07d62010c4e8]
stable/6.12: [79328a8a24c604018562d246a55c6071eb99ca94]
stable/6.18: [ab007be71a398a27e5bcf7117253391a99c3b333]
stable/6.6: [a5f483eea879cbf62e371c9db65dcb487dc0ff5a]
stable/7.3: [b580abd990c0ed27ed1ee9ae9e7c3b99a1b3bd3b]

CVE-2026-139152: nvmet-tcp: don't read a removed port at Connect time

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139152

Introduced by commit 872d26a ("nvmet-tcp: add NVMe over TCP target
driver") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3f98ce65a87979e881343dcf082c9595ec90ddc7]
stable/5.10: [2fdee6626c636690c9803cd44f94daa7546f3a2d]
stable/5.15: [c00bba2bc0c7c9a182ab18541afab0bc7e83c191]
stable/6.1: [2e944e2bedf124b13d3eca1daf56491d8c1ffc28]
stable/6.12: [e4374587278f09fb3fdfc0137911ab36a08df3bd]
stable/6.18: [1f32cb887fa06de515ca7844195ccde137f1bc9a]
stable/6.6: [9a7ad8e2d260ddaa16d06bc7131e56b202b15809]
stable/7.3: [23e3b95e11332ae0a0f16c38be566d0f1300ad05]

CVE-2026-139153: nvmet-tcp: stop listening when a port is removed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139153

Introduced by commit 872d26a ("nvmet-tcp: add NVMe over TCP target
driver") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ece0f4e67f08792c8572080fb0fcc231554f08ca]
stable/5.10: [c9d4fb77cf994e416670789ba3776ff00ef8b8ad]
stable/5.15: [f1fc1b2f8aaf6cd0df892eaf6c24ac70ad247e3e]
stable/6.1: [077878974f50037f3ed77dc08a5bd1f4eb109e67]
stable/6.12: [8f808bfb097c718e274b8940ba1bd7c87f0797e2]
stable/6.18: [556dc6a588baf718b68f3693c1c80612b2cb2590]
stable/6.6: [3898c1e40a37d564ef2bdf0cb400bab6174e5666]
stable/7.3: [ef3dc45850555cf0b00e019372d0ceab29c9ed5d]

CVE-2026-139154: nvmet: fix NULL dereference of PCI endpoint targets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139154

Introduced by commit fa2e0f8 ("nvmet-tcp: support secure channel
concatenation") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4a5ace11b5a367270bc86097d31c35cb61890a95]
stable/6.18: [c081e3eb6bd80a66d00b15001a412e6ca9a2a763]
stable/7.3: [90a6757a81b7c55ee9c017bce2e58143af2f9adf]

CVE-2026-139155: nvmet-auth: take only AUTH_Negotiate for a negotiation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139155

Introduced by commit db1312d ("nvmet: implement basic In-Band
Authentication") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7dd1d31e2e3124f331056d68af9a48c501b37e02]
stable/6.1: [bf0f7e8d9bc4c4db15c92142d6ebbcf3e11bb893]
stable/6.12: [7c1d950a0b2644e8f9832ff9ac45be5d2ed57bb5]
stable/6.18: [e2466abd224f132da758aa6877fbfe08e0d3c51d]
stable/6.6: [a3bcb3d2df08c2378f2a2a39256f0fafb7d91fde]
stable/7.3: [4fa202329187f6cdce942ee66ead0411ab2dbb14]

CVE-2026-139156: nvme-rdma: fix NULL metadata_sgl dereference with T10-PI

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139156

Introduced by commit 2a85130 ("nvme-rdma: parallelize I/O queue
allocation and startup") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [557114b52c1d73f45c603337ac3465bba6667e34]
stable/7.3: [3783c349a3de6a1d994b50b7a01402e682be1d87]

CVE-2026-139157: nvmet: use the enabled transport when disabling a port

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139157

Introduced by commit 8f000ca ("nvmet-rdma: add a NVMe over Fabrics
RDMA target driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [60385038754ed9fb05dab127b35f88c702252505]
stable/5.10: [7ed6f416744f98e25c43c5a81daa5581637001b7]
stable/5.15: [7d1118f62d0c7bfb46300257a2fae9a61a8e090c]
stable/6.1: [ce42d3a48d5c280449476ea005e04854af3fa718]
stable/6.12: [0becb7856d419c9fafcae3ad0182b2398f924f29]
stable/6.18: [8c17a634a1485d2450cb998d18d9a54bf1021565]
stable/6.6: [929e8db88a87e4cd119809acee455816605e3e3e]
stable/7.3: [0c9d85e54196fd69810017a2624614fb6619cb8d]

CVE-2026-139158: nvmet: protect nvmet_ports_list with nvmet_config_sem

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139158

Introduced by commit b662a07 ("nvmet: enable Discovery Controller
AENs") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cead6beb89256ae7145b65fbe8e8a5fedba4a47c]
stable/5.15: [912aced00520607b058451ad05d2b42cd4041f7f]
stable/6.1: [51f1e80959f2764d667308a8a1e94279ec8de3d6]
stable/6.12: [e7334e114cf24c29d6299ed2b85357c4c70a9116]
stable/6.18: [520b63e700b75c9d0ed2e9569324128107c1bc03]
stable/6.6: [b0675c06088677af4e3205da52de562b15f39a1c]
stable/7.3: [50d500af2b01e23405e91d862ed667c373921b34]

CVE-2026-139159: nvmet: prevent double-free after metadata SGL
allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139159

Introduced by commit c6e3f13 ("nvmet: add metadata support for block
devices") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f61b9d1d54edf75a352c43eebe3804144b5d44e]
stable/5.10: [b22d6aa4c956240d6c9a27b743df8548ecd6c3dd]
stable/5.15: [2e8c8c6ff43ca4cf52c82470e72bd73ddd660b87]
stable/6.1: [bb5dd42918c62988c734b0017e41c11043c2946c]
stable/6.12: [d998fa25c4f8d81541f1ae52d39dde9dd343df9b]
stable/6.18: [caaf795ed9946074a8f9154e67053f4cc9cde7e0]
stable/6.6: [c07e6802f75e112e82cfacbe01a15fb047ef7284]
stable/7.3: [5f981beb9a8d050a7cabd7184cf4c96643eff9a7]

CVE-2026-139160: nfp: flower: fix use-after-free in neighbour update work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139160

Introduced by commit 0ad722b ("nfp: flower: fix for take a mutex lock
in soft irq context and rcu lock") in v6.7-rc5.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [083aaafd453c3fb14411519d6ada9a8917573fdb]
stable/6.12: [f72e19392e6a1a29bc385396ed24fdef08bff25e]
stable/6.18: [67a90084ce578da61a5516add95995bb8c5c6098]
stable/7.3: [e98aa58eba91af2d14c7f5f1780f8efe1070be4f]

CVE-2026-139161: tls: keep TX and RX hardware offload on the same device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139161

Introduced by commit 4799ac8 ("tls: Add rx inline crypto offload") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c8a70075235cd733095532a97f2405037c52a7b]
stable/6.12: [a2b9316a40f20a79e460bf31c4f036c17cc9c512]
stable/6.18: [afd3039627d97a959214d544c660390cf28d6527]
stable/7.3: [d1a31f1523543513da5b285d82598977303011c7]

CVE-2026-139162: fs/ntfs3: handle partial allocation in
attr_data_get_block_locked()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139162

Introduced by commit 099ef9a ("fs/ntfs3: implement iomap-based file
operations") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ec67e8d61eb40a4e69b16d8931da217352447367]
stable/7.3: [c16a49677579c5591e4355fae1a7240d32f269ec]

CVE-2026-139163: bpf: Keep stack arguments in arch_bpf_timed_may_goto()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139163

Introduced by commit 324c3ca ("bpf,x86: Implement JIT support for
stack arguments") in v7.2-rc1.
Introduced by commit 235b2fe ("bpf, arm64: Add JIT support for stack
arguments") in v7.2-rc1.
Introduced by commit ba75418 ("riscv, bpf: Add BPF stack arguments
support for RV64 JIT") in v7.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4d0f560f4926417f010ce38f8628c41bcad29c9f]
stable/7.3: [009c5c6acd08f93a9bbf55c0881ae06cc221247a]

CVE-2026-139164: net: dsa: mv88e6xxx: fix 88E6171 statistics type

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139164

Introduced by commit 5595e36 ("dsa: mv88e6xxx: Move available stats
into info structure") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df66431f39426b685f6693f0731cd5881c51679c]
stable/6.18: [7cca825a3b318dc2dec4d2a30e55a570d241c95a]
stable/7.3: [33ee2f54ccf57bdad9d748dfe6ba154d2bdfc14d]

CVE-2026-139165: ksmbd: avoid races between named-pipe operations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139165

According to the .vulnerable file, this bug was introduced by commit
e2f3448 in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a43e0718a4abed7f859a67bd7b154acf213589fa]
stable/7.3: [dbb4b1d59549a3000d4ba4aca0d0abd05066bd79]

CVE-2026-139166: devlink: region: fix snapshot id leak on kernel-allocated ids

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139166

Introduced by commit 043b3e2 ("devlink: let kernel allocate region
snapshot id") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ef8f0a1d888e0280452792f6d4edad237c934a51]
stable/6.12: [5c6be0c090fc6f5d88aef30447c2abdbbb9a8e2b]
stable/6.18: [33393bd60015355eba67f96ef084a7e1a0e03a5f]
stable/6.6: [242d67e369ec055480eabe893f61b5a94c316aed]
stable/7.3: [5ecaa25ea1fc4b5df73ac019915e7785c7df50c3]

CVE-2026-139167: net-sysfs: reject a one-entry RPS flow table

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139167

Introduced by commit f3483c8 ("net: rfs: hash function change") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [24927bdf0f62f63470a065c21d80fff7e4e9f207]
stable/6.18: [8ddc9a086da47489e7ca60a479782d1873b96f9e]
stable/7.3: [cc4002090acfe2d3662b919c89b01bac3764b05a]

CVE-2026-139168: net: microchip: fdma: fix DCB corruption under sustained load

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139168

Introduced by commit 30e48a7 ("net: microchip: add FDMA library") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [573a6d4c7a21e34d7a2174b8d3c7ca67a5e850b6]
stable/6.12: [43f350aca63e086103207ba9408f2219964eedcf]
stable/6.18: [ef8496ecea24784418ecadc10834eab6043d4817]
stable/7.3: [e2c24a4c8929a013df288d871b583331f4f6851f]

CVE-2026-139169: net: lan966x: release the in-flight slot of a stale TX skb

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139169

Introduced by commit 77eecf2 ("net: lan966x: Update
extraction/injection for timestamping") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [074caa30a62726c0ee959e8b8ccb64cda0b26ae5]
stable/6.1: [093bb12fbb42737a60ff19b218eac43b547db211]
stable/6.12: [6bd78d62d17ec243f8a98da798596f18c0c7ee23]
stable/6.18: [33575065401d5b306df8aad6ac485c6e73789ffd]
stable/6.6: [766750d37800e286d40e25bbea9198bb7e132f82]
stable/7.3: [fe5e30618d7c609eaf5298f3d5560dd1170b05d2]

CVE-2026-139170: net: lan966x: fix the DB dataptr of frames from ndo_xdp_xmit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139170

Introduced by commit 29cc3a6 ("net: lan966x: use FDMA library for
adding DCB's in the tx path") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce3192e0dafa829e76edefecc16a32589b53c875]
stable/6.12: [9d869f0432c3571756b6694b4dd33eaec3f457b6]
stable/6.18: [dd75b001792e2f67538b6bdc7ee66f4d352fbca9]
stable/7.3: [92b35a3669db7cfb2fff5a58a09c2a3d3640bf89]

CVE-2026-139171: sched_ext: Reject scx_bpf_sub_grant/revoke() in
tracing programs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139171

Introduced by commit 5f2a9a4 ("sched_ext: Add coalescing
sub_caps_updated() notifier for sub-schedulers") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af4ed5682e62556beb399b76f2f1274ae1aad9e2]
stable/7.3: [008b4e9bb29769c903c727e55230ad9908116d14]

CVE-2026-139172: sched_ext: Fix a lone IMMED task waiting behind a kept prev

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139172

Introduced by commit 98d709c ("sched_ext: Implement SCX_ENQ_IMMED") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5173b2965834ad71d8c9035048354dce7c391125]
stable/7.3: [e8c369a46f591bcfb82395adecca9db9accae5d1]

CVE-2026-139173: sched_ext: Fix queued bypassed tasks stalling when
the host loses SCX_CAP_BASE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139173

Introduced by commit 147d188 ("sched_ext: Add the SCX_CAP_ENQ_IMMED
cap") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5c23d1710606d3c14a0feafd8940df9f20bca7be]
stable/7.3: [eb239e0c6d93c25577927e9b66e6a86e35098574]

CVE-2026-139174: sched_ext: Fix the bypass load balancer stranding
tasks on cpus where the host lacks SCX_CAP_BASE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139174

Introduced by commit 147d188 ("sched_ext: Add the SCX_CAP_ENQ_IMMED
cap") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [53cc8dd06944979fd6a4754958aa8d6fa159f2da]
stable/7.3: [9a61a62bc2d0ddf27fc94e73a1975b16ab38bc8c]

CVE-2026-139175: sched_ext: Fix bypassed tasks looping on a host
without SCX_CAP_ENQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139175

Introduced by commit 701b7bc ("sched_ext: Add the SCX_CAP_ENQ cap") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a676ada0d6544928c0ceb032fb991a9abe0977db]
stable/7.3: [1321de51d5cb66cb2c35c6e9c9657686351c6494]

CVE-2026-139176: bpf: Fix bpf_timer callback running on a freed map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139176

Introduced by commit 1bfbc26 ("bpf: Enable bpf_timer and bpf_wq in any
context") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [815a0a2a40d6c5985a153041231731651bc4024b]
stable/7.3: [59d581d8e9cc019ebedc8145ec8ba56ca04e2383]

CVE-2026-139177: sched_ext: Reject rq-lock-taking kfuncs in tracing programs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139177

Introduced by commit a11d678 ("sched_ext: Fix missing rq lock in
scx_bpf_cpuperf_set()") in v6.15-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b07a7450f6ef98c79ebd450a92fc4bb6b8f1e02e]
stable/6.18: [2bf613d098ffdeef30298d9306f6ff60461d7a3f]
stable/7.3: [e62ca4fcc71482cf0e8d5ba3185498ce01864cc0]

CVE-2026-139178: net: lan966x: do not inject uninitialised bytes past skb->len

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139178

Introduced by commit d28d6d2 ("net: lan966x: add port module support")
in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4a7180558eb3cd8affa1e240b22171425bdfcb4]
stable/6.1: [33041f173345986e7139d1687b703eb373c1a598]
stable/6.12: [99d87e161915fc55423f9b6367f4f911605efbc7]
stable/6.18: [b191152faaa57cd5b5b72f20c4a2d2b8dc96f899]
stable/6.6: [e32fbfc5ad788b85fc8ed692981b643db8cf8053]
stable/7.3: [a287ac76e7b5735bce619c060237095824eb0ae5]

CVE-2026-139179: net: xps: bound the cleanup loop by the old map's num_tc

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139179

Introduced by commit 255c04a ("net: embed num_tc in the xps maps") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6d5a2cb0b7d6caf170d37ae7ac74738d592d2a05]
stable/5.15: [83c934f19095aefe5fe194c3061a2c5209052da8]
stable/6.1: [709cd45ffaccd908b8fe55e187d27385dee18cbb]
stable/6.12: [a41ea4632f8e471880a938506e2532e648c72cb2]
stable/6.18: [67efd20563fcf0284cee7d4b3cd16bee90f59c7d]
stable/6.6: [8278c52cceeaf5a2aee1c136f52f4f952e07477e]
stable/7.3: [540c49f4cf0c62bbd4c56ceed0873b8ed7251400]

CVE-2026-139180: pppoe: wait for RCU readers before reusing a socket

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139180

Introduced by commit 72cdc67 ("pppoe: remove rwlock usage") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e7b01bc0202a57f1b7dcdf19b2ffab6b781d47f8]
stable/6.18: [d965589317516d8a2fe2cb1f8c21df8a98f4f206]
stable/7.3: [65cb39815f8ab6e65f86c58f4e1d58da017c716a]

CVE-2026-139181: ksmbd: fix SMB2 CREATE response buffer overflow in
compound requests

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139181

Introduced by commit 8f1b796 ("ksmbd: add AAPL kAAPL_SERVER_QUERY
create context support") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1557d8324c8f757229619f96f8227f7674bdd9e]
stable/7.3: [7ec13d37f494bebee33ee55a8db98db93c8523af]

CVE-2026-139182: net: tun: hold napi_mutex when deleting NAPI in
tun_detach_all()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139182

Introduced by commit 90e33d4 ("tun: enable napi_gro_frags() for
TUN/TAP driver") in v4.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c799b4998c87bb44574bb090b8728bb3b3dbc47]
stable/5.10: [55a9754198e1171c5797b31fe60517d58219294c]
stable/5.15: [50ee89b116c96f7d285633a082bc0a703bda9c7e]
stable/6.1: [52d9eeb9e183b8d9094afd540f360e70cea8142d]
stable/6.12: [b4ba1f5d3e954b62c295529436e2a6883d875027]
stable/6.18: [ea600cb5ebe44e48ddc2b0af206e0d1d32ada839]
stable/6.6: [e3c95c73023c2ffd43b8495df9299fe03f03148f]
stable/7.3: [f5fbedfb039cc124bfeded1afd8e58ac76b2d55d]

CVE-2026-139183: net: usb: cdc_mbim: don't enable BHs in tx_fixup under netpoll

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139183

Introduced by commit 9bf211a ("net: cdc_mbim: adding MBIM driver") in v3.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bfd7ced012c7857b5ab5edf7e416c2789b652702]
stable/5.10: [017e7dca96207f525663fcf9fdb570ed47582ddc]
stable/5.15: [9db57c22dc55609ffc0b663b864d3363c48fa231]
stable/6.1: [6c1542ce330b082b5a91272bef18964d9fd7917e]
stable/6.12: [b6cce43b78f494fc2028e1e5a1e3fcb57cf57153]
stable/6.18: [6f4920c6c21fc5e760e6374be9492b9dac1b4480]
stable/6.6: [03d1f23cf7b9de6af1b4dcf2e53cff76cc825acf]
stable/7.3: [344166dd22d2232cff2dcf48b5a84d3728874a46]

CVE-2026-139184: net: usb: cdc_ncm: don't enable BHs in tx_fixup under netpoll

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139184

Introduced by commit c84ff1d ("cdc_ncm: reduce driver latency in the
data path") in v3.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [108ca34cf4b453f6375a70079e32b11866b02601]
stable/5.10: [269d8021d1ff82003cd95d32b522ac4b62ee8270]
stable/5.15: [859cb228907cc427eda438fae8ac4bf7015bc656]
stable/6.1: [8212dbfa78ba0ee21d829fc23c93f39f4084a39c]
stable/6.12: [38b69434c200dd232df60f546071475854741b9f]
stable/6.18: [73a249adb77fa2fd02bb44c275f2890048d3b5ce]
stable/6.6: [2b85b062519efc0c51fd6cc9915ac3a2521ccae2]
stable/7.3: [8b70445ba6d55b46d2e2159d8c7381458be1b987]

CVE-2026-139185: net: atlantic: Unregister before clearing RXNFC rules

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139185

Introduced by commit 8d0bcb0 ("net: aquantia: add infrastructure for
ntuple rules") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [13b364c765e69db1f8446399d8db0b331c23b50c]
stable/5.10: [83cbc002b791a2cca732124de4f88a9ab9c9bfe9]
stable/5.15: [9ed684fae0d8d31cc4759d6efd7fb27469277363]
stable/6.1: [b4dc5e99b8b04671ce8ccfa5cc44cbd85404f45d]
stable/6.12: [1baa01b6d4dbbfce9bf19f22c197cf80511dc602]
stable/6.18: [21d6837289c149f3af110c97ab54b9e2efc67aca]
stable/6.6: [a2ba0bf93500c0c489a6908b004ce8e3227d0e7c]
stable/7.3: [f3c9889dede78991b1cc6339035cdc0bb0e155fc]

CVE-2026-139186: gtp: hold RCU in gtp_genl_send_echo_req()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139186

Introduced by commit d33bd75 ("gtp: Implement GTP echo request") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a204e9c001dfafe83cac01b16508b1cf5c953355]
stable/6.12: [3801c65ceb3769e53d38b9cde52cdc7106bfdf42]
stable/6.18: [f7a089beb0e5d533d280ed6811d0273406817d58]
stable/6.6: [770d7adc1afbf186d26351e2dbed4ade23bbb456]
stable/7.3: [d1ee3d3fc55fdef6f56570dd2a889a2470041880]

CVE-2026-139187: tipc: fix refcount panic in tipc_rcv() when receiving
shared skb

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139187

Introduced by commit b97bf3f ("[TIPC] Initial merge") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5308a2049b764aa55513c90c68933abf596c51d2]
stable/5.10: [faf0a41c809dd2625774c879b968b5d5cc74675e]
stable/5.15: [5307745159b2aff9517f495924a567ce01a523b1]
stable/6.1: [18f7c182a2abdcfc3b7ff7bc00035896dbfd28f0]
stable/6.12: [227d864b37f2e069a13181e1cad0790a39b9d730]
stable/6.18: [410e0e7b60294372718cb2175de4a95a744156e2]
stable/6.6: [0b45ca14891a438a7e0694fc72ca76dcb5d9e511]
stable/7.3: [c83e717d431ebb55ffa200c384f26512a38e07f3]

CVE-2026-139188: net: harden qdisc_pkt_len_segs_init() against
malicious GSO packets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139188

Introduced by commit 15e5a03 ("net_sched: better precise estimation on
packet length for untrusted packets") in v3.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6648c9f3b51c5a8a3df470c1542b2aa378d88f9]
stable/7.3: [3befe3ce154f542f608736d5b1d7b4ee725afeab]

CVE-2026-139189: net/sched: taprio: unwind the netdevice notifier if
register_qdisc() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139189

Introduced by commit 7b9eba7 ("net/sched: taprio: fix picos_per_byte
miscalculation") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c5234f89d7cb311880ef218cb7a969794a106678]
stable/5.10: [b3b15f7042b638438fe08890bc118f672eea4251]
stable/5.15: [bab054f387740c00fbad378336995b8df59e08ad]
stable/6.1: [84f588dc5abcd129dd05463559de442b6a83b76f]
stable/6.12: [66d981547d32382c8fba1a72c0858ae52b2a300a]
stable/6.18: [14fa884713fa2abf57999242c79a4a4b21634652]
stable/6.6: [728e8a8b545fd84d695ce26470370fd1dd464990]
stable/7.3: [ae0c55799795196a1ea157ca47868d7acc80a5c7]

CVE-2026-139190: net: usb: lan78xx: avoid NULL PHY dereference in WoL setup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139190

Introduced by commit e110bc8 ("net: usb: lan78xx: Convert to PHYLINK
for improved PHY and MAC management") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dacb77e32e2bba78f90a8637fd27e13e2c9775dd]
stable/6.18: [0c25305c29f1d1d50775b939be7b0527c95bf40a]
stable/7.3: [08280c4a2a03b3423d3639a5beb165f17d963cc5]

CVE-2026-139191: ASoC: codecs: wsa883x: disable runtime PM on unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139191

Introduced by commit 43b8c7d ("ASoC: codecs: add wsa883x amplifier
support") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ea63182d71956dc33c6f08dc4171f1052f8409a9]
stable/6.1: [bbfe74dd8c290bf04a2fed182116edeb18a5208c]
stable/6.12: [07729d07556644ac1e2da38e388835ed797e045a]
stable/6.18: [8e6d33c0339978d685b98506a232853015197398]
stable/6.6: [fea2de22695b7998da577930324eff56cd201234]
stable/7.3: [c13289e91312a21228a4dbe28262f8fdcda562fc]

CVE-2026-139192: cgroup/cpuset: Fix incorrect effective_cpus bug in
update_cpumasks_hier()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139192

Introduced by commit e2ffe50 ("cgroup/cpuset: Add
cpuset.cpus.exclusive for v2") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d3873b45bea4cc99d135922cdc89841164f33855]
stable/7.3: [641635cbb850efb69e7b22f77efbc28adc317bfd]

CVE-2026-139193: cgroup/cpuset: Properly compute effective xcpus in
update_parent_effective_cpumask()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139193

Introduced by commit e2ffe50 ("cgroup/cpuset: Add
cpuset.cpus.exclusive for v2") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [69a75e4f377629928bd173747b864694c2af4e1c]
stable/6.18: [77d8acae37065b8c7a00543e0caea834de9cc837]
stable/7.3: [220c4130d3b49bbc669f96c03993d3874ab907d4]

CVE-2026-139194: cgroup/cpuset: Don't allow a child root partition
under an isolated parent

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139194

According to the .vulnerable file, this bug was introduced by commit
103b087 in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [c0189e75d3b8355ed29fea33c184c3eb00dc273d]
stable/7.3: [8c6412fecad0c43a3852a23e82d8def28456974f]

CVE-2026-139195: libceph: reject bad connect_seq in msgr1 READY reply

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139195

Introduced commit is not determined.Fixed in v7.4-rc1.


Fixed status
mainline: [6dfc1b1a99da4909aee07a906352be5c3fc9baba]
stable/5.15: [109def3c5188168e51b3d147538a2ca3acdf8265]
stable/6.1: [66b40c91f074755a0cf23a9f0f2a0e958efab03e]
stable/6.12: [f6affc183e9e9160bec8283c3d9d98c645529e1e]
stable/6.18: [3fa10e372af2ad1dad403f57052b2b3e864c629d]
stable/6.6: [cefb535515d3ffffedeec3c10049a2ed37efa89e]
stable/7.3: [bb57a8a8df761c4d758393395a9bf353cdb81c45]

CVE-2026-139196: ceph: don't keep a mon_addr string that failed to parse

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139196

Introduced by commit 7b19b4d ("ceph: new device mount syntax") in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c82bff8561f4c20dc0113f81cb2f6e6e2b4cf70]
stable/6.1: [b3a3d7396a6da9ba394197447d3ac7a6d59f80f1]
stable/6.12: [599ce8dc0267ec997e4935dc2c56edafcf0f0ec4]
stable/6.18: [94d45bfc325a75e6727db833f712252bf759f411]
stable/6.6: [38095a75a5d5c5145c15be0428bdb58bccb80c2d]
stable/7.3: [09e91a5ef35d5fceea6732a71be39dccd0c9e3bb]

CVE-2026-139197: ceph: fix writeback_count leak when a bounce page
allocation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139197

Introduced by commit d552077 ("ceph: add encryption support to
writepage and writepages") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7807710d88ad03e7ca9b5f79f518f040db2a4e09]
stable/6.12: [ba7bf5c68a7876f9ee6b1eabf3e55a37cf37109b]
stable/6.18: [69d3db3408740bdab99419b2cf65251d861ea7b5]
stable/7.3: [11fdd8b32d25d3f79b611c35638a8a385ce30501]

CVE-2026-139198: ceph: wait for pending fscache write in write_folio_nounlock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139198

Introduced by commit 1702e79 ("ceph: add fscache writeback support")
in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3f7655f0d9186656c6f1cbc012a39c866d4aaabf]
stable/6.12: [50144d879dd560f8159bd2693c27117682831cea]
stable/6.18: [ae64bc161e68feb6b83a331db45af372e02f3470]
stable/7.3: [c335168835626e75adb726a35b82d0c50abe16d1]

CVE-2026-139199: ceph: fix error handling when the OSD client is
stopping in ceph_submit_write()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139199

Introduced by commit 1551ec6 ("ceph: introduce ceph_submit_write()
method") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [ad67b498de17b709f050d7ebf84749b1fc6a242d]
stable/6.12: [378d756c3596f3773fb993b3672ac15619401bba]
stable/6.18: [1dc76baaf781f6ece49383611788028e73b23fea]
stable/7.3: [323d7bbd07594edcc4095c5fd5c00a7f81bb4ac1]

CVE-2026-139200: ceph: fix page vector leak on encrypted netfs read EIO path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139200

Introduced by commit 1464de9 ("ceph: wait for OSD requests' callbacks
to finish when unmounting") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00a0d7f377f6af59bc559b2e07dffff63eaa5544]
stable/6.12: [707a63394024326b0fdd4e6cba37aa9d4e2e3561]
stable/6.18: [9d4da3fb1cbe48b3dd0c91e24dce2e549954ad32]
stable/6.6: [9caf730f8e5ddd64c753041cb98328c0c349c8e9]
stable/7.3: [5fe1b1ccdcd2d5d51531fe556feaa697ad238b1f]

CVE-2026-139201: netlink: fix out-of-bounds bitmap access clearing
stale mc groups

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139201

Introduced by commit 84659eb ("[NETLIKN]: Allow removing multicast
groups.") in v2.6.23-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6430fb7f1cc4e329e386521b7b208df443de92f2]
stable/5.10: [fa376aae81ca0065b777fb21d126257a01342f85]
stable/5.15: [10a55f1605d187e2e96119abe76975386a718c31]
stable/6.1: [72fc87e7c49d420520ad9a622a4adaab96b5c552]
stable/6.12: [6151d23e9e7a005b940f4bc9c5151e7203432a6b]
stable/6.18: [5cf9abb65799264d1a11c732ed9494902d227104]
stable/6.6: [fa2d6733d8d4f91c563e62d229ab3044856e4a0e]
stable/7.3: [d9818e325217d347a5df8b18a6c315e81b9a9ff8]

CVE-2026-139202: bpf: Validate stack arg reads against caller state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139202

Introduced by commit 0f6bd5e ("bpf: Support stack arguments for bpf
functions") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90aedf8854c05713c02b381c41c59081b5cedbcc]
stable/7.3: [2baf358407edb426fc3c6d90e1df9ee9f88f8e07]

CVE-2026-139203: ALSA: ump: Drain sequencer callbacks before freeing
their client

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139203

Introduced by commit 4a16a3a ("ALSA: seq: ump: Handle FB info update")
in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b30046de03acb3b3f2135d45af6be7ee0b565b6]
stable/6.12: [257c999b0a11912f08daeee86078b2139cdeb79f]
stable/6.18: [becb29ee5eacd3251783d891f6c0d39140e37ec1]
stable/7.3: [c88dbfbd092315cabf71deccd8685541186f8533]

CVE-2026-139204: bpf: Track borrowed iterator results by default

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139204

Introduced by commit 4ac4546 ("bpf: Introduce task_vma open-coded
iterator kfuncs") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d09c2aa3109f5cb1d0be7d382231ab5d58583cad]
stable/7.3: [7162658a12e0cb2723ad886035be6b32b0afdd7c]

CVE-2026-139205: bpf: Propagate btf_add_type() errors in btf_check_all_metas()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139205

Introduced by commit 69b693f ("bpf: btf: Introduce BPF Type Format
(BTF)") in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb2b27d214c3b88d926a303267dd83cfdb428b13]
stable/5.10: [aeeb7926e7ee1f1166dfcb2579273f7853e5c827]
stable/5.15: [d2e15eaac0b5ca659d2b96b9c318280aa5687f4e]
stable/6.1: [97de075a17067937958d2fe90b2ab0835d67065c]
stable/6.12: [04665d07fa1bd6043a32388e0dc58ca0592647db]
stable/6.18: [808354dd05f7f40d1d4ff1f070c8ce2e7acf9eb8]
stable/6.6: [e54eece54464c30aef9fd13f7260cecee680888b]
stable/7.3: [a704a0e7b2749f665b5bc16ef4e49e27f750adda]

CVE-2026-139206: net/sched: etf: initialise the sock_exterr_skb before
filling it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139206

Introduced by commit 4b15c70 ("net/sched: Make etf report drops on
error_queue") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7076f684d5132e6a6145e1da2fa74771ecd052e5]
stable/5.10: [cf171f9d765027e189264eff3fde09f9e6089370]
stable/5.15: [fd01ed96c286cadf51137e7b7ffc15b4cea16547]
stable/6.1: [577a60149f05b84bf908abb5009ddf7223368cf3]
stable/6.12: [f49e631213f5dbc56b7f3c6b6822a82bd3c42fc7]
stable/6.18: [021567d09653ecb3dea330a5f8659199038e65d4]
stable/6.6: [5ca63981668e3e944a26a3dfb916d45179e985e2]
stable/7.3: [18f6c145a2fdaf002524935333f5787456dadf7a]

CVE-2026-139207: net/mlx5e: IPsec, Fix out-of-bounds comparison of
neighbour keys

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139207

Introduced by commit 4c24272 ("net/mlx5e: Listen to ARP events to
update IPsec L2 headers in tunnel mode") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [520631554a689d2cd52452578f3140f045730ee0]
stable/6.12: [86d331636b6bf543ad9cdf4953f49101d5b73f8b]
stable/6.18: [8048922f22665406ed9279dd5cc38ead9c30e48b]
stable/7.3: [aeb02b5806d30a66d081271b41176c4f0d654540]

CVE-2026-139208: net: sparx5: fix tx DCB index drift in fdma xmit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139208

Introduced by commit f4aa7e3 ("net: sparx5: use FDMA library for
adding DCB's in the tx path") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1df26063ab9ba64f5fb11049fa4be686b7fc309e]
stable/6.12: [ee64bc5d5c224b32d6c27a539cd70dc954ed0274]
stable/6.18: [3dda94929d30ac206172c4e830b304091260061f]
stable/7.3: [b92e3f70dcae641828e68c339b7b8507dad53d03]

CVE-2026-139209: net: sparx5/lan969x: do not read past skb->len when
injecting a frame

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139209

Introduced by commit f3cad26 ("net: sparx5: add hostmode with phylink
support") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9642ce6cb51ebd596d0a02074ba9b2a387e974b0]
stable/5.15: [8f935b1e2858800e633b5fe64c6b53abb2360ad1]
stable/6.1: [2cfbaa421c28c6a0327fab611bd54698a3275c0e]
stable/6.12: [98325fade62296c0edf47cad68b72f6daa097221]
stable/6.18: [108a86eaaaf03fe26df62c4234bccc1d3881e34c]
stable/6.6: [047105875066bf43fec035c072d39f6e6269a811]
stable/7.3: [1d5328be401baa9f1c98178ec1120bbb46b765fa]

CVE-2026-139210: tcp: reject devmem tx with fastopen and repair

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139210

Introduced by commit 1257557 ("tcp: reject non zerocopy devmem tx") in v7.3-rc3.
Introduced by commit bd61848 ("net: devmem: Implement TX path") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [89b9db72918bc209029fad8cccc42191b498d511]
stable/6.18: [3c7bf219b8a366277f3aece661a2c09dcb85ae15]
stable/7.3: [c64d34f285267e5eabadd677cc2c89447d51d5d1]

CVE-2026-139211: sctp: reject forged cookie peer_addr with unknown
address family

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139211

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9802123ceca818aa69284c615114ca55b9cc94a1]
stable/6.1: [abe7fd5461f148541b8c1c0dab29ad8dedc3bceb]
stable/6.12: [7048e58181bbf4f0e2cc0d051a9fae43ffd3cf3b]
stable/6.18: [898e7e2da83e8e09cf87c7841f70d924cf6ec323]
stable/7.3: [6f5c3ae194f95e76570b1ddaab0730a5ddf5c5bd]

CVE-2026-139212: regulator: irq: freeze deferred hardware access during suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139212

Introduced by commit 7111c6d ("regulator: IRQ based event/error
notification helpers") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a6d73e316f95e398a1de1d1f58314b6d3e7f641]
stable/5.15: [fc1784114dc880f6fed8241831fa13a26b9aa5e4]
stable/6.1: [7666a756c59b1bc178c447b55786cd7cd491a691]
stable/6.12: [a1a2a3377e8772b3d8f607bc0c9861b19cb51e33]
stable/6.18: [f8656ab3e46c6be0e62d129dc1022af991c4d24a]
stable/6.6: [7d3c75c19a22b96d779bb1e6088ee4d67c6d0870]
stable/7.3: [cacf8667b3663be6fcf6535f6cd9fa8342114ad1]

CVE-2026-139213: ASoC: amd: raven: Fix memory leak in acp3x_dma_close()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139213

Introduced by commit 9f7041b ("ASoC: amd: closing specific instance.")
in v5.8-rc3.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e0b17f84f6e3fa1201b8e2857094023c42ce5636]
stable/5.10: [b9695a2c2c309262d8550ff6dd337148184167aa]
stable/5.15: [bdf7bb7b2ed4f289fdbacfd5a072a4a9595dd71d]
stable/6.1: [09ae409229d02876e099404448d4178aaf369b0c]
stable/6.12: [39b8f36d0976a787ce89dd532d5c21621e475071]
stable/6.18: [cbaa6b9f6e2b2bab624d816a173bcfde2df79e6d]
stable/6.6: [19bf9d622688b8498b217ce8077d2601bc768453]
stable/7.3: [46e1b3df75ecb0070188ce54915d85f693f8ef59]

CVE-2026-139214: perf: Fix UAF in attach_task_ctx_data()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139214

Introduced by commit 506e64e ("perf: attach/detach PMU specific data")
in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [64ea0e8226ed98d14e0231af1beae10c3d5c043a]
stable/6.18: [5d1869d012b475e9165c201a5cc71ad1ac92115a]
stable/7.3: [b455bcb13502696e588c7a0e60a196851fb87474]

CVE-2026-139215: nsproxy: Fix cred leak in the error path of prepare_nsset()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139215

Introduced by commit 303cc57 ("nsproxy: attach to namespaces via
pidfds") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e08601d3a7b2236f4915497dca353dcf117bab5c]
stable/5.10: [85ecdfd12f4a6a2b91479ffe9dd7bd51f21a6f4f]
stable/5.15: [43cbb8cdb829ef735824eff286a3ecd8e5c820e4]
stable/6.1: [6097ae45077b4066e478f898653430c719ec8102]
stable/6.12: [39b61af703ab5beb810edd5ac1f854e6fe3411ba]
stable/6.18: [3ba6455f58f9bd307dc093e177fa302c19ba7da5]
stable/6.6: [4de99588da937b13ed8fbb92369d19eee969700a]
stable/7.3: [09a5a04a2d36c33881e323ddf7d84cf252bf6682]

CVE-2026-139216: ntfs: fix u16 truncation of the update sequence array
count check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139216

Introduced by commit 1e9ea7e ("Revert "fs: Remove NTFS classic"") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b713b69cf79ef52b1737a1a6c09df2522ff875af]
stable/7.3: [0e833b45127032953e2ea6b3659e827dc67e064a]

CVE-2026-139217: ntfs: reject index blocks with a too small entries offset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139217

Introduced by commit 0a8ac0c ("ntfs: update directory operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [20e14268ef410cbabff54a79405813a8b9ce8e89]
stable/7.3: [bae87fc0e80c50f065f1feca232e38e3292be425]

CVE-2026-139218: tipc: fix use-after-free of broadcast reception link
at node release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139218

Introduced by commit d25a012 ("tipc: fix crash during node removal")
in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [473167593f42551ce6b00c05cee8cd20309d45ac]
stable/5.10: [970c0081de51a3025db135d966fab5f588113afa]
stable/5.15: [951c5b16f65143b6aaa40aeb3189ffb97e444d90]
stable/6.1: [f3ddb30b531230ef757f1fa642498677f4474e50]
stable/6.12: [4da2e019ad2f3b07523717731eb3f7b793b3db2f]
stable/6.18: [a8cf5f0799fc014c49f016651293a93f9b433898]
stable/6.6: [2a4c7cdbaf1623f09c71ab20434cc637c2bbc994]
stable/7.3: [11c64df89050b7e1b84b2605b62c1a83641b13fe]

CVE-2026-139219: net: shrink the payload-only part of skb dataref to one bit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139219

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4957ea03bf2696f5da12c09144f48d040696ecc2]
stable/6.1: [4a1cbfa8fc3e2f33e4def55b6007b04c502a563a]
stable/6.12: [b1516e9a12af67539599711d20e664fbc9cb30fc]
stable/6.18: [2cc19452f4245a78ac6ab0ecc0176e907130d0ba]
stable/6.6: [81a535f1b4c2d95039375c1e40d6559b5768f880]
stable/7.3: [1dc2a6858c7f8522ac22249cd44d58b5b7aa655a]

CVE-2026-139220: net: hibmcge: set netdev_ops before hbg_init() to fix
NULL pointer dereference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139220

Introduced by commit ff4edac ("net: hibmcge: Implement some .ndo
functions") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b8ae9aaa1b8e2b6c1cbf5613d3a37923cf53bc5]
stable/6.18: [1dd0c65d3452ffe663c3e9d8812a41849b2edb9e]
stable/7.3: [522c7494e7369edd9fbd0a9504b63229b440ed8c]

CVE-2026-139221: ionic: free port_info when probe fails after the port is set up

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139221

Introduced by commit 0de38d9 ("ionic: extract common bits from
ionic_probe") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e15e0a941ce901d51b5f203713fa90feee9c4d3]
stable/6.12: [bdeced2c6513fcc8aaab0f9e1ebe4d4c5fb297e1]
stable/6.18: [a886f04e84e0f96f362f14d8a6cf4cd882e00479]
stable/6.6: [4e9ec23592e793458e8cb34ccb90f9ad23b29425]
stable/7.3: [9150b7787824c9e1d3435fc9be7ed5ca6a270e2f]

CVE-2026-139222: ionic: fix port_info use-after-free on firmware recovery

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139222

Introduced by commit ddc5911 ("ionic: call ionic_port_init after
fw-upgrade") in v5.7-rc6.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d90d1a768b3b022c52beafb3a4701ee2ee3d2b5e]
stable/5.10: [3aecc8090f6af7e6445c19db9abaa50f66b609a0]
stable/5.15: [d84b9db696f80aa3ce83159856cfec6842c7c410]
stable/6.1: [321edbee9d7b64398bb11fccf46fa9cb0b637e41]
stable/6.12: [44ff46df5d0f2c41ac44bb8e658ea71ea7a6cd04]
stable/6.18: [4c1870b25621ce76ed2c45dfd820ada1df703881]
stable/6.6: [248f5c923663039f5fdebabf818f80bf20ad4d42]
stable/7.3: [fff691dbd53867aeb0b3da2da35592f1dbc6b306]

CVE-2026-139223: nvme-fabrics: clear the poll map if no poll queues are mapped

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139223

Introduced by commit 1a9460c ("nvme-tcp: support simple polling") in v5.4-rc1.
Introduced by commit 5651cd3 ("nvme-rdma: fix queue mapping when queue
count is limited") in v5.2-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [36ede1aa85d5d74c39ed375a906f6eadb15cee5b]
stable/6.1: [81e65ef4eb6db24a2d46aa36d36129ad25631111]
stable/6.12: [725776b35028c8d68c9c0da803deb422a4312aca]
stable/6.18: [d1d655889a125a1d12e1fa37fdaab304006b6d8b]
stable/6.6: [cdd0837de3afb0c86d88f9ce06c878f96496f7b6]
stable/7.3: [1fb8f424e4f039495a88a4ded10ced729bd3cb1f]

CVE-2026-139224: nvme-fabrics: reset io_queues before computing the
queue mapping

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139224

Introduced by commit 6486199 ("nvme-tcp: fix queue mapping when queue
count is limited") in v5.2-rc4.
Introduced by commit 5651cd3 ("nvme-rdma: fix queue mapping when queue
count is limited") in v5.2-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9588769af5fc8ac12290d48ce1014a78916681fc]
stable/6.1: [94498c0363440da72de04cd8a3bff6465f4f4886]
stable/6.12: [7cd360c2fb439e60c777c00f2d49e6bbecbe83b0]
stable/6.18: [2cde8f0ce90d3b78e74c6aed54c22374505552d2]
stable/6.6: [8bf33026231edefd87bbedbf21f4cf57924732ee]
stable/7.3: [0402ae823759c4dc695596f00a039dfd078b2e37]

CVE-2026-139225: net/mlx5: HWS, fix modify header pool match for copy actions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139225

Introduced by commit b36315c ("net/mlx5: fs, add HWS modify header API
function") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d425ec9bb9371d52d492ac4d09f0da6e26561684]
stable/6.18: [f8c15a036e714997bb1e77ef7735e47600ee1612]
stable/7.3: [7debb50be9e5c242121b05ec84ba117722b1ffcc]

CVE-2026-139226: Drivers: hv: Run VMBus kexec cleanup from syscore shutdown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139226

Introduced by commit 9bbb888 ("arm64: hyperv: Initialize hypervisor on
boot") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [228e21764b389a71a05af6a356efa1bad0751b5e]
stable/6.18: [765b3bb9643d497fe55d5dca0a62a4bd5b6b303a]
stable/7.3: [6e43f5959c4f6967eeb61369d44efcaa8d10e249]

CVE-2026-139227: Drivers: hv: vmbus: Check ACPI companion before use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139227

Introduced by commit 9c84342 ("Drivers: hv: vmbus: Convert acpi_device
to more generic platform_device") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dd57772e36f72f8d9a53d7fa4d90c974d8ebbcff]
stable/6.12: [65b18873f403dfaa9971350cb69d55a0c4941308]
stable/6.18: [3db7733ba7b661a9b8753a14a967c50f95ea2131]
stable/6.6: [b5337113fde6596b6ce3bb78235914a3397da36f]
stable/7.3: [7c361effa870b995e58f569006592350332d2cdd]

CVE-2026-139228: ocfs2: initialize status waiters before publishing them

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139228

Introduced by commit 9821148 ("[PATCH] OCFS2: The Second Oracle
Cluster Filesystem") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f6bfa6c458288d72948af95391b205f3eb775721]
stable/5.10: [461030dcd0e1222a80ee4085d60d9d80b4aeb0a9]
stable/5.15: [9720ce784f037e2cccc03997570af7f62b7f7299]
stable/6.1: [5d0820f27eefc7369848e074a1790c24a729e135]
stable/6.12: [ab84d267b49b0179d088972d72081dd9da557996]
stable/6.18: [f983e104a31bbe7db4619f81535d82f11461651f]
stable/6.6: [5ba99da09a5b3eb9e58bc56a5062991ed1c99c56]
stable/7.3: [4a4d57f94d5112b3bf1e373caee8cf1042c4c118]

CVE-2026-139229: ksmbd: reject foreign RPC pipe handles on IPC$ read and write

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139229

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da25995071e5e0f3aa9a41160b00b2f833127b3e]
stable/6.1: [5daddaa135150540d6dabffb1274078fa9f6125b]
stable/6.12: [4133bff4b11663c40be661f577a8d74d65339f12]
stable/6.18: [8f09e8606f20ba66aa0c451794d11b010706f3b6]
stable/6.6: [c3234ac719af97ca44fbe6f6dd70bf8aec8c6afc]
stable/7.3: [7087474b2e2869ce75a2758c349f83fa3d039624]

CVE-2026-139230: ksmbd: fix fd_limit accounting across durable reconnects

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139230

Introduced by commit c8efcc7 ("ksmbd: add support for durable handles
v1/v2") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [df5c868f6b80ca16c171cfac5e4e6c9be83ba4c2]
stable/6.12: [883670dc0b57bc1ca3b71fe00f40dfce1ab8cb7b]
stable/6.18: [fcaa65fd23d3cbc69eeca395d6673413577698d8]
stable/7.3: [7ec499897018d15f4f845491aee227adca9d0452]

CVE-2026-139231: smb: smbdirect: don't WARN on an unexpected receive opcode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139231

Introduced by commit ea41512 ("smb: smbdirect: introduce
smbdirect_connection_recv_io_done()") in v7.1-rc1.
Introduced by commit eb3ed1e ("smb: smbdirect: introduce
smbdirect_accept_connect_request()") in v7.1-rc1.
Introduced by commit d1f1876 ("smb: smbdirect: introduce
smbdirect_connect[_sync]()") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e8592dec2e935befe842f90f4044d210f59c4d30]
stable/7.3: [1f53d5fc06bd34f1debc5bc31337a267e76c8a5e]

CVE-2026-139232: ksmbd: fix link speed query in fsctl_query_iface_info_ioctl()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139232

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2bc1d25fc8597fa6cbf6b1ff92653881939a6436]
stable/5.15: [e3f56d093f9bf009c5e9ae182a02c79942e277f8]
stable/6.1: [6c20b1d858002def541993b07a9eeec500ead66f]
stable/6.12: [a25c18e9a86980646b1b3a24d6fec881d37d8b7a]
stable/6.18: [b8011a3fcdd8b8714b4c5a39c4e275b14d180a77]
stable/6.6: [c31d0b03aeb18569f54d795d6ed4105f3dcbb01d]
stable/7.3: [9acc5061317753d5b7700f2806ad5913963b6733]

CVE-2026-139233: ksmbd: fix iface_list use-after-free during server reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139233

Introduced by commit b2d9937 ("ksmbd: browse interfaces list on
FSCTL_QUERY_INTERFACE_INFO IOCTL") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [d34d38ab0c62fe4eb9e746420c554e6d0e6f54db]
stable/6.12: [77b1955bee3f18fdcbd9cca7c66d8078ccc03cf8]
stable/6.18: [63372a93b7b28665ebf7dc21ea0f7a41b25eea7c]
stable/7.3: [590fb6597864980fdaf27436d0bf94dae18a69bb]

CVE-2026-139234: exfat: fix used_clusters accounting during cluster allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139234

Introduced by commit d5c514b ("exfat: fix the newly allocated clusters
are not freed in error handling") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cb9dbf8a4e34b4fdf311598835ab4d76ed7e07c1]
stable/6.12: [b0825472aeb9deb458296071c81d6396b0d20677]
stable/6.18: [8dd879d08328fdf47a29700b89015a8dca53aefd]
stable/7.3: [fabe14fd8555ae8bc5933df390e548d77e7336fd]

CVE-2026-139235: ibmveth: check headers in the RX large send and
checksum helpers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139235

Introduced by commit 9c7e8bc ("ibmveth: Add support for Large Receive
Offload") in v4.2-rc1.
Introduced by commit 7b59673 ("ibmveth: set correct gso_size and
gso_type") in v4.9.
Introduced by commit 66aa067 ("ibmveth: Support to enable LSO/CSO for
Trunk VEA.") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9486c89a8e157cedecfb561c3d86053e654d32ab]
stable/6.18: [0009668f182ee13143f340da89beca10b64068b3]
stable/7.3: [dcf7fee13e50633a9cc99ef55c91d35fe0a5734f]

CVE-2026-139236: ibmveth: wait for in-flight transmits in ibmveth_close()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139236

Introduced by commit d6832ca ("ibmveth: Copy tx skbs into a premapped
buffer") in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c807573ea58e615339a9c72675c45c157ffe245c]
stable/6.1: [d7999e006c272428ca8c6d0db22a3888b484d2a7]
stable/6.12: [1bb9efcc92ee9496516d107cc59c22223af1d21e]
stable/6.18: [3b1db871cf3b107a6847750a15b33df95d3c3440]
stable/6.6: [982237f281052b39c69e3ae18d77e74f8c58173e]
stable/7.3: [112246361e6a7cdc8a4cc4e5c71d1e2f50e86e60]

CVE-2026-139237: ibmveth: release the pool kobjects when probe fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139237

Introduced by commit 860f242 ("[PATCH] ibmveth change buffer pools
dynamically") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd052c6823b31eb45f824660567ab3f2da2d5195]
stable/6.18: [83513a8be4d0f77a73d1022840b58238798b5f55]
stable/7.3: [495edc8d67e858b9e3691db76df1528a457bc630]

CVE-2026-139238: ibmveth: disable the reset work before unregister in remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139238

Introduced by commit 2c91e23 ("net: ibmveth: Reset the adapter when
unexpected states are detected") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1412235447869922eb0ee041a31fab6176e60ab0]
stable/6.18: [b2fea45f55b158d6189baf33ab0728e3387180e5]
stable/7.3: [03825bb38fbb9a09c6d9aab3f1c0e5f5fc2ba1e4]

CVE-2026-139239: ibmveth: do not close twice after a failed reopen

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139239

Introduced by commit 860f242 ("[PATCH] ibmveth change buffer pools
dynamically") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [95811c873d1b97c424a7e6e731730cbf6656ab7e]
stable/6.18: [461f7703ca52e6136db32a23a8a3f29c5324a37f]
stable/7.3: [151397505c97bbd096779904ba143dcdd5c0a467]

CVE-2026-139240: ibmveth: fix netpoll races with RX replenish

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139240

Introduced by commit 6b42237 ("[PATCH] ibmveth: Add netpoll function")
in v2.6.20.16.
Introduced by commit bea3348 ("[NET]: Make NAPI polling independent of
struct net_device objects.") in v2.6.24-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8d9ecac6b96e61d0e6d126c60644829fd9f66952]
stable/5.10: [15f670a0dc7e24a6edc3c122c1be6fa994767b1e]
stable/5.15: [03bb08bc75a93cf0a19ec76e126a0d55bead61e0]
stable/6.1: [36c892d98c47a996434fbde0e76b1ad109cd1408]
stable/6.12: [0e6dcd2550e5637fa01af1194516209549f031c0]
stable/6.18: [c5a87f1a13273b6ca62498c4338773ae4d44ba39]
stable/6.6: [fc96f9a04f8cff363b50622ec2cd3a337e90eecd]
stable/7.3: [7049291d38a6e8787c9fc934d026f023b6db488d]

CVE-2026-139241: team: reject CAN, IEEE 802.15.4 and 6LoWPAN devices
in team_port_add

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139241

Introduced by commit 1d76efe ("team: add support for non-ethernet
devices") in v3.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9043be310c6a4c5e57f7bba4b9870554eac7aa96]
stable/5.10: [68cb03ac9693cd96d251d2045f322b62bf42b9c2]
stable/5.15: [0ebca45fd0030be7d321a58bda77d73c5fea66eb]
stable/6.1: [9a8e0c889d3528490dcb59ccbd84f410145185f9]
stable/6.12: [1a9392765e49107942593a0e3d18b49f29486fe0]
stable/6.18: [1b7a8876e13b70f752a43a4274a9c20eaaaac2d7]
stable/6.6: [a4ec6def54630d6408eba2bc00bd9cea64837431]
stable/7.3: [88c8240649e86de29cbc2ef0a240f9201fa94726]

CVE-2026-139242: ipv6: Hold RCU when emitting route hardware flags notification

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139242

Introduced by commit 907eea4 ("net: ipv6: Emit notification when fib
hardware flags are changed") in v5.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c9cb1edaf8fd8e1af25e39741e603500986ef66]
stable/5.15: [811c17c74cd298f1adcadb1b0ce5b30c1365d102]
stable/6.1: [6cc6b31b35c06216a9af23d67618f96b491fbd7b]
stable/6.12: [ef3d991eacc764e0d07ae1cfad119f5903ac8662]
stable/6.18: [ec0d1152b732e148f1ad17ff22eb18bb4cc9cc16]
stable/6.6: [9aaebc798b138b0505d4498e6eb005473e759c52]
stable/7.3: [2c7d4e38337de373e159a3c0adfe0d4810c30c9f]

CVE-2026-139243: net: axienet: release every RX buffer in
axienet_dma_bd_release()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139243

Introduced by commit f26667a ("net: axienet: Fix DMA descriptor
cleanup path") in v5.7-rc1.
Introduced by commit 7a7d340 ("net: axienet: fix RX ring refill
allocation failure handling") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [b59787892d04a5647a7e662fbb02cd0abdb1a993]
stable/5.10: [c60fa2228d1951c2a5ae407a68b55c7980d18f48]
stable/5.15: [1a1f8db7fe01bf83d5688c9ce80e5f7b1858ee23]
stable/6.1: [33459fda6e8ea5579d19c74214f25f48c5e2a10d]
stable/6.12: [8996b69e2b2e19545d9d03308dae03f964529066]
stable/6.18: [55e797f2afd48b7a01c62bbf635e7b5c868a2238]
stable/6.6: [333dc11fdaebd25be3fed536f7ac71640fde5802]
stable/7.3: [ea3570709ff0f6a3d466743df6cada074a75cfcd]

CVE-2026-139244: bridge: mcast: Delete empty MDB entry when port group
creation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139244

Introduced by commit b57e8d8 ("net: bridge: Maintain number of MDB
entries in net_bridge_mcast_port") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1d0590f96fa4133578b7370ea9ce1d871f6bfc21]
stable/6.12: [0523403f29e5c012dc7e1cec73261e4249cce579]
stable/6.18: [24d9d699edf2f64dba23bdf41105cdfbde142787]
stable/6.6: [ba98118f6d71c60f0cae6b3262f1fcbd229c5ded]
stable/7.3: [3842c22aaf34d66f272141d85a53ae50782d97ae]

CVE-2026-139245: net: bcmasp: unmap previous DMA mappings on TX map failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139245

Introduced by commit 490cb41 ("net: bcmasp: Add support for ASP2.0
Ethernet controller") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a3cf9877558ab2c51182af558815dde64fc17cb9]
stable/6.12: [ba15b30076e00f4c9d38d25501f84cf37ae9fbbc]
stable/6.18: [e204655043a1af000b72389a4a3e38b461b5ec2b]
stable/6.6: [e44e5f427318c1c28e79a8b0c9489be7f55cd65d]
stable/7.3: [f2c1a1b53c323d776e2678a6867d5816046a2204]

CVE-2026-139246: net: hix5hd2: serialize timeout recovery with
interface teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139246

Introduced by commit 57c5bc9 ("net: hisilicon: add hix5hd2 mac
driver") in v3.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [87cce46329a811ea3fe108ac721e0a2400d0a3bb]
stable/5.10: [1e3669c0b8cf6f0128ca987785efa3718feb2a88]
stable/5.15: [423a53b78b0b765b5889b39111725b058b6faaf1]
stable/6.1: [d0b44156849f275f9de13423935b2bb598ee24fc]
stable/6.12: [16b3c603817a782e756f249f4a9c4449ac1ed35d]
stable/6.18: [41e61bcb20b071d3e521ee3e85ef3044cd12f857]
stable/6.6: [3d53e78465916db13a3bc1a976b72d7a2478098f]
stable/7.3: [ac813b0c73b7f884fbbad9dd40c1487d7a5935dd]

CVE-2026-139247: net: qede: initialize extack in qede_flow_spec_to_rule()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139247

Introduced by commit eb705d7 ("net: qede: use faked extack in
qede_flow_spec_to_rule()") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [106e562966a02f61917c2e0b83909aa2b088447f]
stable/6.12: [c641f965cbff97d7398c04f8f5ad1034309701cb]
stable/6.18: [5d45b74d669279e77fbd040f9dde1fc48e572e25]
stable/7.3: [30801459568eeab9e1a82e74742ef4ce25a7d88e]

CVE-2026-139248: octeontx2: Fix use-after-free of qos node in delete path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139248

Introduced by commit 5e6808b ("octeontx2-pf: Add support for HTB
offload") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dcaa6219648955f7a8160313f1685321dbd1bf28]
stable/6.12: [6d773e3a8e4a29b6991ba3cc9f84e5551813d4f6]
stable/6.18: [a90c1fe77463c549b2da5718ca212a663e06618e]
stable/6.6: [f8f7ec1ccc2e2f0fe9801706aa9655b1428b7394]
stable/7.3: [69b78aa3fef0f9c56077578159b94d6b6834f21f]

CVE-2026-139249: tls: device: protect async RX resync state during device-down

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139249

Introduced by commit ed9b764 ("net/tls: Add asynchronous resync") in v5.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f89a228125238f8d4c7e2b8161e2a85fe35307b6]
stable/5.10: [13472de079a1ea57cb333c730bca271cc9ee2b4f]
stable/5.15: [580b9f64349f6b9b4219d867cc568dbf5ad30c0a]
stable/6.1: [02d8cc622bb6e4525abe5dab2439617b448e8bfd]
stable/6.12: [793cc50510cf57a9932f5afabc0b96c597b82e32]
stable/6.18: [9c81d3e2b0b21b3d995bc75e4394896238f1bd79]
stable/6.6: [09bb42ce72497a3af5ed529e42b440eb78c09704]
stable/7.3: [5c8b1902b865c1039237669c0344ca10ff1b39e9]

CVE-2026-139250: tcp: tcp_metrics: use the socket netns, not the dst
device netns

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139250

Introduced by commit 51c5d0c ("tcp: Maintain dynamic metrics in local
cache.") in v3.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [504bdcb8c1566a6f887f9accebe1aa99b502ae97]
stable/5.15: [92735a5a10a69a4d695d3466500b9f69ff88c81e]
stable/6.1: [1bff258a5b6d2f0ef1c249166c73b689c263fc91]
stable/6.12: [b841bbfd532c35fd0165c8422783eb4b67e99ece]
stable/6.18: [34319db5bf8f678969225a79051151de8a983747]
stable/6.6: [bd2e8296521cc9b05795973f5de1776602c35c26]
stable/7.3: [61076edd5def44417d16ce405c636a02c933555e]

CVE-2026-139251: sched_ext: Use irq_work for deferred actions with
proxy execution

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139251

Introduced by commit a8ad873 ("sched_ext: defer
queue_balance_callback() until after ops.dispatch") in v6.18-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b5ce4345bf4d01dbf9ae5f6f6b1fb9cfdfc7b48]
stable/7.3: [743cf225425fe9041ceca379c128825b11ecf2d8]

CVE-2026-139252: vhost: vringh: use get_user()/put_user() for IOTLB
16-bit accesses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139252

Introduced by commit 42823a8 ("vringh: support VA with iotlb") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [95a214f31a3b1ef40034f1e1cb3b9d758a374f01]
stable/6.12: [8f6d3def34b1acb44d929fadc49f476e04ee39ee]
stable/6.18: [34b8059176e87ec8d07236e8f321ea8302eb2f57]
stable/6.6: [d51b9229bc5b99e68ddd8ab947ae9e427a9a0105]
stable/7.3: [ec8543658d33cbe854f75a6396265d0b41cf94a7]

CVE-2026-139253: net/mlx5e: Fix NULL deref in PTP TX timestamp recovery warn

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139253

Introduced by commit 391dad2 ("net/mlx5e: Recover SQ on excessive PTP
TX timestamp delta") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0df412012a26389582b120844d098e1e961f10a6]
stable/7.3: [2af973e5e1eb5d7445f5aeae5661c70df2882ad2]

CVE-2026-139254: net/mlx5: HWS, fix modify header pool creation race

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139254

Introduced by commit b36315c ("net/mlx5: fs, add HWS modify header API
function") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4ab8ab27ab1c9f0cd1589bee471d93319e20c95]
stable/6.18: [479939aca455d0d14d618fb31668b49503e3dfeb]
stable/7.3: [d0df668d184893e596c9ce9ec55fff339949c803]

CVE-2026-139255: xsk: freeze deferred pool teardown without blocking unregister

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139255

Introduced by commit 1c1efc2 ("xsk: Create and free buffer pool
independently from umem") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fece8420e76fe53ee84f0439f18d026b4c7641da]
stable/6.12: [b63d4baaa5b5450f07e85ae36311fbe770e0f43e]
stable/6.18: [d20aa0909529597e07b83771a980e070d767c945]
stable/7.3: [e20e5f49c083eeba97f5cb14e02f637473c799e2]

CVE-2026-139256: RDMA/irdma: Bound in-flight CQP ops across deferred completions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139256

Introduced by commit c7db0ab ("RDMA/irdma: Add GEN3 CQP support with
deferred completions") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c3e8e9451e6f1b69f685b75e0fbf14f3d0fb2539]
stable/6.18: [a57d4afc2768bd8bbc179e94d5bd97fa86ab86e9]
stable/7.3: [5eb28b4f552e334b6d788c5d83165769dc45d450]

CVE-2026-139257: ntfs: fix NULL dereference on index allocation open failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139257

Introduced by commit 0a8ac0c ("ntfs: update directory operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9365c4a1357e2a5d7f1aff140429028ad292161f]
stable/7.3: [34441ba500df3d1ada339651f1cdbbee1562a4cd]

CVE-2026-139258: ntfs: widen the sub-block offsets in ntfs_decompress()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139258

Introduced by commit 1e9ea7e ("Revert "fs: Remove NTFS classic"") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d45f99f816c9e40cf89b93b90396b1503eda1e47]
stable/7.3: [389ab01cff8a352c46cb137ef382d5eab4c0bbf9]

CVE-2026-139259: ntfs: clear stale pagecache on initialized-size extension

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139259

Introduced by commit af0db57 ("ntfs: update inode operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [58442927b729acbe2b7c7f7ad888d040c44faa3e]
stable/7.3: [1820e5d78ca7393866e4615a9b1f17fd3050dc25]

CVE-2026-139260: ntfs: drain in-flight DIO before buffered write fallback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139260

Introduced by commit 9c87959 ("ntfs: update file operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c10e0c37697c4dd47006709af49b98cd3af45ddd]
stable/7.3: [73f263f5332ae8f924def3c41a6b50288ac32597]

CVE-2026-139261: ntfs: do not give a contiguous cluster allocation a second run

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139261

Introduced by commit 11ccc91 ("ntfs: update runlist handling and
cluster allocator") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b05a67615b982cfaa903df8a6fb055d18ebafe11]
stable/7.3: [faf1e98e624a45a091de2a8cc636f6a2c7b8d2bc]

CVE-2026-139262: ntfs: restart the zone search when the allocation hint fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139262

Introduced by commit 11ccc91 ("ntfs: update runlist handling and
cluster allocator") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18d4d2a3ce756af690a620a5199616ce2611c2c9]
stable/7.3: [52df8c5fb224ce77c01a6045ed6038e0605296a2]

CVE-2026-139263: ntfs: avoid misclassifying directory reparse points

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139263

Introduced by commit 0a8ac0c ("ntfs: update directory operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22002cb8b6594830dc0b2d26faf1aa5fa3de94c1]
stable/7.3: [04dff7b21f27e8625ced2ae73579652739505dad]

CVE-2026-139264: ntfs: wait for the bitmap scan before MFT bitmap extension

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139264

Introduced by commit 11ccc91 ("ntfs: update runlist handling and
cluster allocator") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0c3f2944e9060c31a221f32906267b827659b0c7]
stable/7.3: [13b5f9ba12e983518c0aca0deb7056f81005f388]

CVE-2026-139265: ntfs: fix runlist marker allocation and count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139265

Introduced by commit 11ccc91 ("ntfs: update runlist handling and
cluster allocator") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1bd2f1c22c2fa8c5f0f51f82afad23f2dd1bcf1]
stable/7.3: [8d20b7a996ff57c998c7093a0d5b203a477fd0a4]

CVE-2026-139266: ntfs: fix FITRIM bitmap indexing for large pages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139266

Introduced by commit 11ccc91 ("ntfs: update runlist handling and
cluster allocator") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [055a8d19788f16d27f07e6ac40155460e3d227b3]
stable/7.3: [8deccf95dfd9b197eb60190e7095bb7d281b5b5a]

CVE-2026-139267: RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139267

Introduced by commit 0c6ab0c ("RDMA/mlx5: Expose steering anchor to
userspace") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bb75e5580b15cd23ededf15683a5ad67d7b61aab]
stable/6.12: [357fb1ceda23d7c2edcfeed65f27f3047c29c970]
stable/6.18: [c0c910987bef7c332cc7ee2004605e390122b802]
stable/7.3: [1659d8362cd29c6ae962628f7438a8eb3def2302]

CVE-2026-139268: net/sched: act_api: reject duplicate actions in a batch

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139268

Introduced by commit 16af606 ("net: sched: implement reference counted
action release") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f67b3ed1308d7a282e2d6202d61af052ab0da39e]
stable/5.10: [d4229acd7c22f6af52db2a32f8e3f47b4376f68c]
stable/5.15: [ecdf29d27ba4748dcae391c4db4f78cde4c8e341]
stable/6.1: [2e60fc3160988f22a91284d0c06c2a98034d50bf]
stable/6.12: [4ba345f48749f1994a66a4e74a5f6e27a261c928]
stable/6.18: [729549dcf46800fd8a1810fb0021bdc46e3e7554]
stable/6.6: [713558512bd62c262c8bfb410e9f7232b2e7efc3]
stable/7.3: [d6c2174294977869c8e8534a21d5667befd59cd8]

CVE-2026-139269: bpf: Fix arena race between page free and alloc
leading to incoherency

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139269

Introduced by commit b846729 ("bpf: arena: make arena kfuncs any
context safe") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7244a2e58d2167292972f9380abb3a4d17a343e3]
stable/7.3: [a9406fd55912882f56e603542cf10295d62dde3d]

CVE-2026-139270: cgroup/cpuset: Properly disabling partition when
partition state switching fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139270

Introduced by commit 4a74e41 ("cgroup/cpuset: Check partition conflict
with housekeeping setup") in v6.7-rc1.
Introduced by commit 103b087 ("cgroup/cpuset: Fail if isolated and
nohz_full don't leave any housekeeping") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [db27a748a399e24af715c54c12a7e928e32d15b0]
stable/6.18: [52e75bbfc1942e275b71eb7402acdfbb65ece5c1]
stable/7.3: [5ba729165a9ec590b0a3fde98c24cd063711b89a]

CVE-2026-139271: block, bfq: initialize active lists for all actuators

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139271

Introduced by commit 2d31c68 ("block, bfq: inject I/O to underutilized
actuators") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00c2c34ead7e84d6594e20fa37a3c503823f5756]
stable/6.12: [70c8ad02be5f647ed181bebac601f47b4d6f0708]
stable/6.18: [75028711fc7976a5b615be76cc9c1641942bbaa4]
stable/6.6: [5ba4bb6e3f3b21976a16c7b9e65b320a5d77dcba]
stable/7.3: [285cdffc6f76d3fa20b2a54f39712b9afc865c62]

CVE-2026-139272: ALSA: aloop: Keep the timer source alive until card release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139272

Introduced by commit b072e65 ("ALSA: aloop: Allocate resources with
device-managed APIs") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [762ef425cf0ac9c4b9e9e61e0da0950e16e6fbea]
stable/5.15: [8f57c5ab66c0f49e59d6f16faec8de0a26593703]
stable/6.1: [bd0ab355e4392b2e3b4a06d8fde9134a0d564ea0]
stable/6.12: [d73a508a2b63d354c85b1dd6db9c24671486908d]
stable/6.18: [197566fbd8aac63a8df8aa6d7b213471de05f57f]
stable/6.6: [50e96965800a02b8cc4c2e258d0fa567f8af9d9e]
stable/7.3: [1cd36f545a9195280662feb245b50f2f2bda9b76]

CVE-2026-139273: ALSA: aloop: Keep shared timer callbacks alive through close

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139273

Introduced by commit 26c5337 ("ALSA: aloop: Support selection of
snd_timer instead of jiffies") in v5.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a7d4d780f34b9e43eefab6a7e6c9f4101f2c144e]
stable/6.12: [b382c8b66c49070b8740e0b14923a1f8339c4555]
stable/6.18: [e38d004eae40bb2b0a18b2dc50a35a05cfdc17a8]
stable/7.3: [8a9c4702b52557f5ce1b98587df18bb0978bc36b]

CVE-2026-139274: nfs/localio: pin UUIDs during global invalidation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139274

Introduced by commit 0858041 ("nfs_common: track all open nfsd_files
per LOCALIO nfs_client") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62e14699c4dfc98c514a44bf780678cf8622fc08]
stable/6.18: [30c3fc2bb5019783c88ffc21666b8e54f862ea9e]
stable/7.3: [c50f364a2a534d00f72b997c58aa153c9ae70a60]

CVE-2026-139275: pNFS/flexfiles: make pg_init retry loops killable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139275

Introduced by commit f06bedf ("pNFS/flexfiles: don't attempt pnfs on
fatal DS errors") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/5.10
stable/5.15 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [fde27289503beabe7e0856dac164a5ced4be0342]
stable/6.12: [bc851b5a8a0e12da67b38fda62440421d932d5c4]
stable/6.18: [e047a2a363a8f384ff5ed928e9eaedbce25e224c]
stable/6.6: [3b39db0b5368d29a06002fdfea9cbfbc328750b3]
stable/7.3: [c43eaf4df3bee6229bef3b7fcd1933ec16d18976]

CVE-2026-139276: f2fs: refresh pinned allocation boundary after resize

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139276

Introduced by commit c966d29 ("f2fs: support resizable tail section
and unify pinned allocation") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4df12e37300d4e181ae76746ae0fd7f7b92aa36]
stable/7.3: [86485225ddfcec0f904e20383f33625ac2d5088e]

CVE-2026-139277: ALSA: pcm: Remove channel-map controls before freeing
substreams

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139277

Introduced by commit 2d3391e ("ALSA: PCM: channel mapping API
implementation") in v3.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d5dd05c1f72a95d8ab06828d7272a185ad2b9185]
stable/5.10: [736881539d313a92fd5b67cc80ed0e0906d1f9d3]
stable/5.15: [df6fe78536c7ffd33381a789563495f757cd521c]
stable/6.1: [d7245e5c7b6c4419f811494298215b07657e30e2]
stable/6.12: [7c445a41b80be76d4474baef3e65ae5c815fae8f]
stable/6.18: [476a4e4dbd11635a4e00f0c2a9ef2e5a370f3d26]
stable/6.6: [d80f03e41802c0605be48e6759659e10cf3117bd]
stable/7.3: [da3978f32236816cdaed20079c9c7d9d088eeed8]

CVE-2026-139278: ALSA: pcmtest: Pin the module while pattern files are open

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139278

Introduced by commit 315a3d5 ("ALSA: Implement the new Virtual PCM
Test Driver") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [069003afab42b5a9394faa6985a3d76bd4700e72]
stable/6.12: [f19e1e41f1b9c24ae9600cc9a33e116c1ba7c331]
stable/6.18: [891cbc7058b3d459b5d02002f6c8618c820b2306]
stable/6.6: [add182e88ecabe2c86f262182c9f7642311df097]
stable/7.3: [ee65450f168eca7367672885825bb9bff6670c17]

CVE-2026-139279: netfilter: xt_dccp: handle reserved options as single-byte

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139279

Introduced by commit 1d3de41 ("[NETFILTER]: New iptables DCCP protocol
header match") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2edda78aa4eb04cd8f112a81897510ee0cdd7099]
stable/5.10: [99f6050201468cf3f98c2d1cc22889a231eb2c10]
stable/5.15: [e3666d0f3ad0eac36846219612dc6aefc952d03a]
stable/6.1: [3a6c0f2aee0be6a2b1023351cb99e496fd66d506]
stable/6.12: [6933b0ae39d81c93ef703b88d71126fc88f2522f]
stable/6.18: [6fb4db31176b3aaf50f15e7c5eae7cfed4b8000d]
stable/6.6: [079813024cf2e9262ea416f378de2bc9587d16fd]
stable/7.3: [283f5b9c6b7ef942af22eb991aecd4c3844eba9d]

CVE-2026-139280: netfilter: nft_set_rbtree: narrow down range
completion to anonymous sets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139280

Introduced by commit 2aa3419 ("netfilter: nft_set_rbtree: use binary
search array in get command") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [86d47d4c84a1b8470ba3fc16df13ea2a220b74ff]
stable/6.18: [60c1c825bdc40a0413d6ca4705b0403ee9489a49]
stable/7.3: [9e650c0a9f9b9c876826c036b2ab609f159d6f79]

CVE-2026-139281: netfilter: nf_conntrack: avoid truncating IPv6 nexthdr offset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139281

Introduced by commit 9fb9cbb ("[NETFILTER]: Add nf_conntrack
subsystem.") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [48d522b65fb0ce2bd54f8f5838d77b48afcf1f3e]
stable/5.10: [c540c1de02e9bc08a9880cee39a4757ef23365c9]
stable/5.15: [150100520016209a46a0419edc41d1c94ebc7f66]
stable/6.1: [6448b59ff3c83d9f4edc73c082eab7989ebe8e57]
stable/6.12: [55cd1d227de0caa8ab5e0440c2701d3b438d3fb6]
stable/6.18: [c6168a32eb25ec8f35e894c3851b87a013fd5b42]
stable/6.6: [3468d5cb0cbfdc4b1bfa3d5e7ed8ed50c7ac9f5a]
stable/7.3: [2004d38294264f89495e09337cba1b1f5bd1db43]

CVE-2026-139282: octeontx2-af: Fix CQ enable state tracking after AQ writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139282

Introduced by commit 557dd48 ("octeontx2-af: Support for disabling NIX
RQ/SQ/CQ contexts") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [07bd391eb9572e74f073c49acef327611234f9bb]
stable/5.10: [542dc6b4bd03049ece217a58da4a4082464ff8b1]
stable/5.15: [6661a65257b7d8d2bdf124f841cca8eb361d5182]
stable/6.1: [b6d589854aa7e12bb69c9e78bdeca2cf1fe5bcbc]
stable/6.12: [f9b761882df20f40031bf27edc2379cd2a2d955f]
stable/6.18: [a94a357de030fed10f9c762039f0a79d411b620e]
stable/6.6: [1f43860809a78b9675f23e731cee4d4e8ae0a549]
stable/7.3: [0d33fcf062216b151577c8c3e177bb1ef5c1d65a]

CVE-2026-139283: ALSA: oss: Keep emulation modules loaded until object teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139283

Introduced by commit 2471b6c ("ALSA: info: Register proc entries
recursively, too") in v4.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0780cfa6acf72576464dc3b40431db389f46ee8]
stable/5.10: [5db63b577bcab14095a49ce3b11d4475efae785d]
stable/5.15: [956df0d9a1febeef7f7f6b3cae021a299313a245]
stable/6.1: [5d69fbf3d38522b5e4ded8c8c0d889de28c8e74e]
stable/6.12: [35ff4b2e9cc375befb27dbde81845c3a81d44463]
stable/6.18: [ad4c1ae7aeca54fee1e16c824f364768dd222440]
stable/6.6: [ee00f1fa2ecfee719f67f6242f9abc3facd4dbb3]
stable/7.3: [59800843436438df4b422d6b4d1999490ca327a6]

CVE-2026-139284: ALSA: pcm: Protect the unregister notifier traversal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139284

Introduced by commit c461482 ("[ALSA] Unregister device files at
disconnection") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [680be9f82d4977d3410c513d3bfe912d100f64fc]
stable/5.15: [318fc5607b5292b4f992a918a738024af036b8aa]
stable/6.1: [004b92595e5cd2ff4b7d338807faaead22684ce8]
stable/6.12: [1e6431d4d9bc8b85636673dfe3a118ef0142b9d5]
stable/6.18: [707420fcb2cc6b759bc425c1da62a1cfdc5345f3]
stable/6.6: [3f93e4a7e66077b95bd26902d636feadf0feaa05]
stable/7.3: [c4149fef114f2f88d31a903b67525cf9c07c5e22]

CVE-2026-139285: gpiolib: fix memory leak in
gpiod_set_array_value_complex() EPERM error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139285

Introduced by commit 92ac7de ("gpiolib: don't allow setting values on
input lines") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [138d7365c20efe47b4caa92c46f086ec39b81f78]
stable/6.18: [d617afb485c111a15eccb687a724e7fb51898425]
stable/7.3: [d271dafede0f3ed47827c663feacd47da8234224]

CVE-2026-139286: bpf: Zero-extend the index in inlined bpf_get_func_arg()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139286

Introduced by commit f92c1e1 ("bpf: Add get_func_[arg|ret|arg_cnt]
helpers") in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c1dda9ba9f3af9cd511a197dcc86de2465d8fe5]
stable/6.12: [c463072e5da49b210a7e0ead600feea6a432a7fc]
stable/6.18: [7e3a5e1e3d57034d11e7aba5146daf3e8d460864]
stable/7.3: [85f8579916b99cdd31788b9dfd241d0e9752f5dc]

CVE-2026-139287: RDMA/usnic: Bound buffer size to sizeof(buf) in flowinfo_read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139287

Introduced by commit 9f637f7 ("IB/usnic: Expose flows via debugfs") in
v3.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9dd8b9a337af844291edcd9139c927d0f7958dbe]
stable/5.10: [875b349f707857929fb5b18b828086ee41e3d5ec]
stable/5.15: [a9ac13fad8164df78ab4c0ce1dcd52ca4447557c]
stable/6.1: [04be621c532394fe2f9cf3a89ac9c89262501c4d]
stable/6.12: [b3fa5795365f81d615c29fb917557385ed0339fc]
stable/6.18: [2af04e769ef6a2f23b4212a2857cf981fd6dcdd2]
stable/6.6: [66c674942ab419720dafef936aeb96550cc54e00]
stable/7.3: [7bc12ba4b3523faa9f1621a5e3a921604886930b]

CVE-2026-139288: RDMA/rxe: Clear pkt->qp before the early drop exits
in rxe_rcv()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139288

Introduced by commit 8700e3e ("Soft RoCE driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d7214b39b14c9763c14445b139f63369063b65e]
stable/5.10: [01b8c1cb0504b1f03850bf7b6a30c532508a4177]
stable/5.15: [545ae9f2702c5ea6999c92558f5b0733f38fc83c]
stable/6.1: [fc4959ae561c625f0960e526d9f5fcb11125249c]
stable/6.12: [9d370d6492653df247fe3df41d08a07792ae4cae]
stable/6.18: [c8b2b063f7bf0f9e5cc272b61db79a9525f9f97d]
stable/6.6: [6b3dc360387a343fac825ae74da67de01a662cd8]
stable/7.3: [2c2e0650b71be23998d7370fc439f7a5ec0eab80]

CVE-2026-139289: RDMA/core: Free unpublished port statistics after
initial-read failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139289

Introduced by commit 467f432 ("RDMA/core: Split port and device
counter sysfs attributes") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d74bdcfa89fa45d3a506cddc37b3bf1b76cea0ce]
stable/6.1: [07eff5bf2bac97a10a86c65883480a702ebaa45d]
stable/6.12: [62270d3d021e8c25db815c021a92be441106cae7]
stable/6.18: [93c011b4ef65d80677d223ea7a01991e5f8edbdc]
stable/6.6: [3c81be1d8bce3a6204b7b9766cd6f0e2b8683519]
stable/7.3: [61e027779481a5e47077e0ed678439430b9400d6]

CVE-2026-139290: bpf: Follow the head if an skb is written from a slice

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139290

Introduced by commit 2012c86 ("bpf: verifier: Accept dynptr mem as mem
in helpers") in v6.5-rc1.
Introduced by commit f38499f ("bpf: Unclone skb head on
bpf_dynptr_write to skb metadata") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [1c19f2b3b2f3b55c8017092257634cb8229b7d97]
stable/6.12: [7daa965cd38e853c97b54f32c65e1f1b1b52bf98]
stable/6.18: [cedda0bbb0635f936bc557d0d3dde2183d84a06a]
stable/7.3: [6672e5657c306a7880723d0e4cfb88ec340cf570]

CVE-2026-139291: bpf: Don't take a dynptr argument for a local dynptr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139291

Introduced by commit a64bfe6 ("bpf: add support for passing dynptr
pointer to global subprog") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b7f97db88948aa511bcd989978f181e1367e0e8b]
stable/6.12: [0fec302c14ef061fdcc8857cb96152d617873229]
stable/6.18: [e09c38abd0f8e1e1738544f2a572558cf6d511e1]
stable/7.3: [179e794854f0a72051e5d30c97e7ab85c6370ecc]

CVE-2026-139292: bpf: Let bpf_dynptr_write() mark a global function

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139292

Introduced by commit 51081a3 ("bpf: track changes_pkt_data property
for global functions") in v6.13-rc3.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [589998616e0f9190ba6f6644a19532c5b2ba66d0]
stable/6.12: [8310beed4f3a8eaa9df17bac8897866a925d37cd]
stable/6.18: [30c3198b5751f53a867ee34e25beb1522e78f142]
stable/7.3: [61726cccceda5b8e36ae912eb1d2109ea122b49c]

CVE-2026-139293: bpf, cpumap: Hold the device of frames in the queue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139293

Introduced by commit 1c601d8 ("bpf: cpumap xdp_buff to skb conversion
and allocation") in v4.15-rc1.
Introduced by commit 11941f8 ("bpf: cpumap: Implement generic cpumap")
in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f99351272933ba2e1221484a5e53b7a5d2c035f0]
stable/6.12: [ca49e768168cb2f7da4a59b3f2005c02855a064e]
stable/6.18: [1bcbe066d9cb6176092a60e284568bc1124ae58c]
stable/7.3: [0bb45ba23b0e03a68964fafb65b03b8e964a6069]

CVE-2026-139294: bpf: Use the socket of a sk_lookup test run under RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139294

Introduced by commit 7c32e8f ("bpf: Add PROG_TEST_RUN support for
sk_lookup programs") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [6aff0129f327b159c86a54e6bea64a027630ff6b]
stable/6.1: [e1d83cf6d3fcc70189a82be21e68b8164660670c]
stable/6.12: [ccf05077a60dbadd2947084b2d97289a1fb18a65]
stable/6.18: [8b460e65da1f63423a8e96ae5831dca448c13d89]
stable/6.6: [4588284c6c25732e2411e0630c42cbbedfbb866b]
stable/7.3: [8b71f8bf8e26e244e3a83d0822b3901f8e083353]

CVE-2026-139295: bpf: Keep the symbols of a program until it has ended

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139295

Introduced by commit 3dec541 ("bpf: Add support for BTF pointers to
x86 JIT") in v5.5-rc1.
Introduced by commit d7c431c ("bpf: Add dump_stack() analogue to print
to BPF stderr") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4eaf4d71b91a983489227336adcab33d8eae58a5]
stable/6.12: [bb21e91536ab2637409653a27d7472844632aa2f]
stable/6.18: [bdcf213ad29d2ad47c0cdefc17dbcc5aaf1c8c13]
stable/7.3: [b1c708a5d3811a67fc1b7a855b9237bb091e7193]

CVE-2026-139296: bpf: Keep values of a dead owner for sleepable programs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139296

Introduced by commit dcf456c ("bpf: Fix usage of trace RCU in local
storage.") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f693030a187b56a3946b36521bb90d785f906669]
stable/7.3: [9f3447b521a77c876b95b7d2edc6073a81d4c1f6]

CVE-2026-139297: bpf: Don't let an extension reach further into the
context than its target

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139297

Introduced by commit be8704f ("bpf: Introduce dynamic program
extensions") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fcbfa99aa657627528b75e7dc1023bcb0b84e558]
stable/6.12: [9419737483f5ad5f66f70e285d6d36ec23fc793e]
stable/6.18: [782fa09837c27fa337fd2ce9dc0702bb6f15af6a]
stable/7.3: [b02d4b00ebba5739d5c35b82206b53de18ebe464]

CVE-2026-139298: bpf: Don't take a program with a target program for an iterator

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139298

Introduced by commit 15d83c4 ("bpf: Allow loading of a bpf_iter
program") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b83bacf2161d0f8583e3f1e9c90402638992ad82]
stable/5.10: [c07e347d8b9793c109f4df57779a0cb0f2bee5ab]
stable/5.15: [26937283d73f3193304055f437a0e30e4c08142d]
stable/6.1: [11d5e3298f77b7529481d39cd8b7a18cc0c90c5c]
stable/6.12: [fcb96f9b82e4a79911d7992e6ba8cf540a2b1d8e]
stable/6.18: [d84e9f00117e327cb4e4af5b9f20c7361eb08cc3]
stable/6.6: [fe0a053e40c03ce6bfc82a6543edfb93baa3e383]
stable/7.3: [85ffb0a65f29c90f77187b7173b32dc40c27a14e]

CVE-2026-139299: bpf: Free what map_free() unlinks for sleepable readers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139299

Introduced by commit dcf456c ("bpf: Fix usage of trace RCU in local
storage.") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5bdd61e98da5468140aff5b5abc0e8544deaf2ee]
stable/6.18: [e4bee26f640d6d150f2f9dc2da6f952b897e57de]
stable/7.3: [9cf351ee561e63f1e5181a724dfd696c522d900e]

CVE-2026-139300: bpf: Don't take an extension for a writable raw
tracepoint program

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139300

Introduced by commit be8704f ("bpf: Introduce dynamic program
extensions") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7fe348f18b37b3f4c8beb981ef3f84564047380a]
stable/6.12: [0c8326070fdab676f598637d30951aa8c0aaa932]
stable/6.18: [853a52778354426bafbcb2f02de77a381b47dd05]
stable/6.6: [d8fc1e57bbc1643f11f879d5949f6656b77f5822]
stable/7.3: [189e329c62250c9cf7e16eaa5e9630d4a6440a9f]

CVE-2026-139301: bpf: Assume no bounds for a writable tp with tail calls

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139301

Introduced by commit 9df1c28 ("bpf: add writable context for raw
tracepoints") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd0490e671d70326d70c7d36e82388939fd9b071]
stable/6.12: [d4aa50725e53d5bb924adede6081d641a0203cc0]
stable/6.18: [f1863768d15944d3856d539c0c4044c94555150f]
stable/7.3: [6c6b5ec860b71e17d38304a6def192ce49f2d159]

CVE-2026-139302: bpf: Don't take an extension for an iterator program

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139302

Introduced by commit 15d83c4 ("bpf: Allow loading of a bpf_iter
program") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7cc639dc45c5d3b69acb2a2fc834e9eec51e0214]
stable/5.10: [46a8a2acca26616f8445af133f32d7740332fdc0]
stable/5.15: [afd54a08a29406fb3d8ea8e828bdb5d1e4862088]
stable/6.1: [e8b7f9151e465c4ab5e712f84041b0cf3b90425b]
stable/6.12: [061c4649fa49ed80e3f3ac872665230cb6fa898c]
stable/6.18: [1b79f322cbfb59d920b102a18efdd14f17e3d5ad]
stable/6.6: [d7a76b9b807349c3057beccd574fcd0aec2c773b]
stable/7.3: [b741414a94a7196454456ea46e5e08798e98d252]

CVE-2026-139303: bpf: Assume no bounds for buffers behind a tail call

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139303

Introduced by commit d6c4503 ("bpf: Implement bpf iterator for hash
maps") in v5.9-rc1.
Introduced by commit 5ce6e77 ("bpf: Implement bpf iterator for sock
local storage map") in v5.9-rc1.
Introduced by commit 0365351 ("net: Allow iterating sockmap and
sockhash") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7fa323d77688e8b62b2f0bf6c3208a2c96d4a5e7]
stable/6.12: [eab5fefb00bdbbcf37eb53d5483c49f7079b11cd]
stable/6.18: [d27a5bdee454ebab3eda81ac1670d828d9bb5857]
stable/7.3: [4a3b402d90231b4e0fe092cf7cc61268469c9357]

CVE-2026-139304: bpf: Check the maps that sleepable callbacks use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139304

Introduced by commit 638e4b8 ("bpf: Allows per-cpu maps and map-in-map
in sleepable programs") in v5.12-rc1.
Introduced by commit 8e83da9 ("bpf: add bpf_wq_start") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3e6d7522af2cd1b8bf135ee7df6ca962986f44d6]
stable/7.3: [9f13a653c21d5efb99c44b7adc3fa9005b20c442]

CVE-2026-139305: bpf: Count sleepable callbacks as sleepable map users

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139305

Introduced by commit 8e83da9 ("bpf: add bpf_wq_start") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [927c9c985f3ef4d30c086884b7e0ecb933f742ef]
stable/6.12: [dcbbe0e979d766ed4eddf25308eb54cd13c10b62]
stable/6.18: [29c908a15d033256d9434cce335db4f8f6719d7f]
stable/7.3: [dfe90eecac8eb29071dc66418f15f550d6ddff0e]

CVE-2026-139306: bpf: Keep a program until its bpf_wq callback has ended

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139306

Introduced by commit 8e83da9 ("bpf: add bpf_wq_start") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e28a5e52d32b7d3f4c9fb24898774f941166d2b]
stable/6.12: [a273301da9a0d8fed2a89b11cbc488b5675e391e]
stable/6.18: [20a0245bc0b28cdf471be673015bd7192eb41244]
stable/7.3: [4717886c2169bb4af1b29f2dbdb80a9aa66ace97]

CVE-2026-139307: bpf: Don't bind a program to a netdev that goes away

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139307

Introduced by commit 2b3486b ("bpf: Introduce device-bound XDP
programs") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af929bc938e0d0ecd839e6fed9a2ce5eb5185e5c]
stable/6.12: [fb32cc5f1cb10c94a9cc0952a770d64700f733a3]
stable/6.18: [ad08e9c9ba00935ad2f57a15a84ecdee240d4993]
stable/6.6: [b57c15624cb92827a372674085dcaea35c1d1a11]
stable/7.3: [5566537a4070e8ead0bdae34455f1993d8b0ba3d]

CVE-2026-139308: bpf: Fix stale offload->prog pointer after realloc

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139308

Introduced by commit ab3f006 ("bpf: offload: add infrastructure for
loading programs for a specific netdev") in v4.15-rc1.
Introduced by commit 2b3486b ("bpf: Introduce device-bound XDP
programs") in v6.3-rc1.
Introduced by commit a1aa9ef ("bpf: Fix stale offload->prog pointer
after constant blinding") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [8e83d53596445fcf5b0385e5fbe8bcd971e06d06]
stable/6.12: [4afa9934aa8da40d8b03d7f18ddbee7113bc8f9b]
stable/6.18: [87c3268b4acac6942d1dbf600edbf6374be0c91b]
stable/6.6: [2190de7333369052fff76ccb686567ea648350b6]
stable/7.3: [80d3aaf751b9a2a1d204f3ee4e2ef3bb1207cbc9]

CVE-2026-139309: bpf: Bound the nesting that the BTF show code follows

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139309

Introduced by commit b00b8da ("bpf: btf: Add pretty print capability
for data with BTF type info") in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [13ac7c05bc45d3445b580da186548dd3487fae4e]
stable/5.10: [3a59b5615c75bd737e1e5c93653c18522e773bfd]
stable/5.15: [be380aa90cabe89a93f8308017d8d9329e7bee74]
stable/6.1: [223bd268d8a86711dd98610899486eb6e0889c67]
stable/6.12: [1e1df9e7ae908e576cd32227b554fbfedfb51653]
stable/6.18: [696b05fe5397637dee8c69deec988030b59e688d]
stable/6.6: [4b6487fc895e70889f58db1291618e7cd390458b]
stable/7.3: [72ea9edd9eae351ba1b32ab98be5cedc0fe6cb75]

CVE-2026-139310: bpf: Hold the socket in the sk_storage map iterator

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139310

Introduced by commit c69d2dd ("bpf: Using rcu_read_lock for
bpf_sk_storage_map iterator") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [070a96b2a98f66087797d8a31d53126de7a5208f]
stable/7.3: [32370eec7c35c3d03df48e42b2bd35834d1af604]

CVE-2026-139311: bpf: Link the first element after its storage is published

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139311

Introduced by commit c69d2dd ("bpf: Using rcu_read_lock for
bpf_sk_storage_map iterator") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bd897919e4dc18bbfdfc58b696fb948b8bc2c79a]
stable/7.3: [d85ea0db86bc00d392be347799d7027090cc5929]

CVE-2026-139312: bpf: Fix NULL deref in the sk_storage map iterator

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139312

Introduced by commit 0be0838 ("bpf: Switch to bpf_selem_unlink_nofail
in bpf_local_storage_{map_free, destroy}") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6186c9711ac6fb984f6c2093c52bf4e827cc50b1]
stable/7.3: [cf71608b8ac11bca93da9f961d88c27c5f07d918]

CVE-2026-139313: bpf: Clear sk_refcnt of a clone before its storage is linked

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139313

Introduced by commit a50a85e ("bpf: Expose bpf_sk_storage_* to
iterator programs") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22f100bd013458836c3d0eaf8050b854d7534a66]
stable/5.15: [fc6d7288e0521de69b6e130278563138551e5c7e]
stable/6.1: [856649a34a66e1e485ecfee12d0f9e7f02896d52]
stable/6.12: [a5b2375d755a6f7841ef25301bc824e089060454]
stable/6.18: [28051395df6e8829f7f168c6eef4a4e411cbbc37]
stable/6.6: [1e49688900d8bddc0cf626ba5cc780c34b58ef58]
stable/7.3: [e43a39cdd14639bba5c7b66d1e99ea4948cec04c]

CVE-2026-139314: bpf: Update the SRH state if End.B6 fails late

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139314

Introduced by commit 486cdf2 ("bpf: add End.DT6 action to
bpf_lwt_seg6_action helper") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [427e751a231aa781441d51c42e716905ee348099]
stable/5.10: [c31cecf010f7f3cc6e0d055d0360c9b30153fc25]
stable/5.15: [9256c9798f719fa8f479934a187e70958cf969ca]
stable/6.1: [ca05c6062c9fcb7164c923d5d0d3a71c9ede9aff]
stable/6.12: [d524da1abe096d028ca8d005e93d61566d5caa63]
stable/6.18: [f59018897a06ed0fd155b9a64572f58bc9357748]
stable/6.6: [926cf2d4e276db10f03f22b40261c3f2b1b37e43]
stable/7.3: [a802d0e97c0be45665d5cdf5f1e611d617fd5ae2]

CVE-2026-139315: bpf: Pull the inner header for End.DT6 in End.BPF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139315

Introduced by commit 486cdf2 ("bpf: add End.DT6 action to
bpf_lwt_seg6_action helper") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [434324c611a98bc76dc850d45d67756dae5622cf]
stable/5.15: [a0b726af093206af59928852d835d4372f04f7b7]
stable/6.1: [03650a3f8e684cea776cd06987d3cd12ce601358]
stable/6.12: [486f97dfcb31fb8ebc3e590c5063b85a7784a451]
stable/6.18: [f10499d76b49ec8e489c82379a89ec1277320660]
stable/6.6: [8befa1caf9e362f7b76db99d393176cbce8e6afe]
stable/7.3: [3a9550b27e6bf4f07902e4fcea9c76f0eecf098c]

CVE-2026-139316: bpf: Validate the SRH which End.DT6 uncovers in End.BPF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139316

Introduced by commit 486cdf2 ("bpf: add End.DT6 action to
bpf_lwt_seg6_action helper") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e8b084646b946cc6f7976365588035947a296184]
stable/5.15: [6c5f5395462c331efaca060ff07940f2454a8c11]
stable/6.1: [cff400e72e9dc9b996e82aa03e5e3d9d2f58a498]
stable/6.12: [3ae19aa8e05ce43e25f9d0ac18e004a19789a15d]
stable/6.18: [07f91c34a284d6649363be1ced1376cf9b471755]
stable/6.6: [01e927630f66ae19a85afe7bfdf64e9a46d14569]
stable/7.3: [b9138e8800eef3e131d62e811399182fc86b1653]

CVE-2026-139317: bpf: Don't saturate owner_refcnt on the last unpin

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139317

Introduced by commit 5d800f8 ("bpf: Support lockless unlink when
freeing map or local storage") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [30a140c9d479974021f5c3eecb64415c96419c3f]
stable/7.3: [f2c55a9b936da22525988d9040f528d6feb78359]

CVE-2026-139318: bpf: Read the probe of a perf event under event_mutex

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139318

Introduced by commit 41bdc4b ("bpf: introduce bpf subcommand
BPF_TASK_FD_QUERY") in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3ccd700543f16a2b2ab656f35dcaeb6bd7c45e22]
stable/6.12: [f5d96a5f4aea1fcd9b4093f274715c052bf7715c]
stable/6.18: [fd3e7631fb502f6b51dc25e4724acc836683145d]
stable/6.6: [e1b668adaa02c6f45f0d68b466aacb854e6b473c]
stable/7.3: [be367c0bf210854265cf6b6dcaf74c5ad632978c]

CVE-2026-139319: bpf: Don't let bpf_skb_adjust_room() use up the MSS

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139319

Introduced by commit 2be7e21 ("bpf: add bpf_skb_adjust_room helper")
in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [12d07c38e1b0f79e48a37abd7103194212f2da8c]
stable/6.1: [2df20e0bce68d7f478bb4d937b61b6008efe1e30]
stable/6.12: [55b124b77ae8ae5520164cd1dd4df9faf44f4a84]
stable/6.18: [b97bee37e8f90ed346efa3445e8d3d5842feb4bf]
stable/6.6: [919fe7f3c8ef3ae55a44dc1743e11f74278a9a63]
stable/7.3: [2745c446f1b5d6effae5da90b12f18b60ee54f35]

CVE-2026-139320: bpf: Look at all 64 bits of a BPF_JSET mask on 32-bit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139320

Introduced by commit 960ea05 ("bpf: verifier: teach the verifier to
reason about the BPF_JSET instruction") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee4f44e0e3c8125eebe9ac967b6984bc9253d489]
stable/6.12: [5a9a6eb7bad37d72867734dc69f1b99a423cd50a]
stable/6.18: [5cea952976eb9b0b2dcc630dc87e207359b1292f]
stable/7.3: [a2c98b2a86b0f7011c9debf249208074bfb9c7f8]

CVE-2026-139321: bpf: Forbid sleeping in bpf_find_vma() callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139321

Introduced by commit 7c7e3d3 ("bpf: Introduce helper bpf_find_vma") in
v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6dc0a288d4e787c578d7ab0464b9c943ad88ecc]
stable/7.3: [4bdfbb76fd2f0412d47333a0b1148110d0a8017a]

CVE-2026-139322: bpf: Reject sleepable programs for task_vma iterator

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139322

Introduced by commit b77fb25 ("bpf: Add support for bpf iterator
programs to use sleepable helpers") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dfcd1765911223df60845e288ad392d5237f47a3]
stable/6.12: [e85ae2a3a50f5f358490ba347fec6a3dc2cc63b0]
stable/6.18: [40b788f482d3d9c959210548848228b8bd571aa4]
stable/7.3: [a6bf637ff9d78d20aa4955cfd58c72369dc8f9bd]

CVE-2026-139323: bpf: Don't hand out a linked element as extra element

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139323

Introduced by commit 8c290e6 ("bpf: fix hashmap extra_elems logic") in
v4.11-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ccb88db8dac8fabde58656d5d4a33711e89c480a]
stable/6.12: [45dfd3617c74ffff6633d136815f193597a817cd]
stable/6.18: [00ea598142f5bdf6c4f3da2f8e66cbbd2ec2c60d]
stable/7.3: [103d8a81021b1d7dbec91c339d5b5b7a4184aa89]

CVE-2026-139324: bpf: Don't leak the inode when token creation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139324

Introduced by commit 981bec8 ("bpf: convert bpf_token_create() to
FD_PREPARE()") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f52b699c88634d0161c97247e0f791a840eb868d]
stable/7.3: [bcd2e35432a433b98d5ef9817b51657dd8ef1963]

CVE-2026-139325: bpf: Forbid sleeping in hash map for_each callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139325

Introduced by commit 314ee05 ("bpf: Add hashtab support for
bpf_for_each_map_elem() helper") in v5.13-rc1.
Introduced by commit 818e008 ("bpf: Implement iteration ops for
resizable hashtab") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9bdd5e7f5d8313fa1f3a210621b4007bb5ad0ec6]
stable/7.3: [b13b93f264ec9a700e22f91ada8313acc44ada2a]

CVE-2026-139326: bpf: Use the frame mem type in devmap egress XDP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139326

Introduced by commit ca9984c ("bpf: devmap: provide rxq after
redirect") in v6.12-rc4.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/5.15 stable/6.1 stable/6.6

Fixed status
mainline: [b3ca872947ef322c475ceaa7a76a9ebb3356152e]
stable/6.12: [55a5ecf8531f57f714925b28c1a1bb4601b224c6]
stable/6.18: [42a02f01ec4fb8716ce747c3934d925638ff5c44]
stable/7.3: [f014c65f9de79122e818a977af7261127ee0e98c]

CVE-2026-139327: bpf: Fix verifier WARN on narrow read of bpf_tcp_sock
u64 fields

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139327

Introduced by commit 655a51e ("bpf: Add struct bpf_tcp_sock and
BPF_FUNC_tcp_sock") in v5.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af873495cbcb066ab029f7f63b94410d4db47628]
stable/5.10: [e06ca4a5c552a78a79b22e0b764e2d727c2f7108]
stable/5.15: [efc6bc93f215e14c75fb88f47cf54ef504111186]
stable/6.1: [baf1abdf03f52b9193bfba40336036de314212df]
stable/6.12: [4f8f77e0da33ef2a2cb3dbd8c87ff7567b0e0c82]
stable/6.18: [7c5276e3868312214ad780ca6c58a18e1fa11962]
stable/6.6: [141c45e045cd36b4230ab9e694f343e049d38323]
stable/7.3: [e6171dcef8a8fbba1a671e64aed57a8807a42b30]

CVE-2026-139328: sched_ext: Fix a bypassed task stalling on a cpu its
scheduler has no caps on

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139328

Introduced by commit 75a8c82 ("sched_ext: Add reject DSQ for
cap-rejected dispatches") in v7.3-rc1.
Introduced by commit 46a85ae ("sched_ext: Tie cpu occupancy to
SCX_CAP_BASE through the task slice") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5809f749fbdbaf9c6b34ecbe6d2b413e56eec6e3]
stable/7.3: [3f19f5603b1b8d597dc8f7899009588f4a73c4d9]

CVE-2026-139329: ALSA: jack: Protect the index scan against control removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139329

Introduced by commit 38ea4c3 ("ALSA: control: Optimize locking for
look-up") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba8c3d5fc27ac3f86962641dd3b6600906234bab]
stable/6.12: [7d329eff434a7f55cb34fbda52d0295123783e78]
stable/6.18: [400874c97fbf537f6a58b5bb72ef3f78e2e2db52]
stable/7.3: [8c0f05570df41f7fe7cb8b9485647eaee8274343]

CVE-2026-139330: dpll: zl3073x: do not offer 0 Hz as a supported pin frequency

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139330

Introduced by commit 85a9aaa ("dpll: zl3073x: Include current
frequency in supported frequencies list") in v7.0-rc1.
Introduced by commit a99a9f0 ("dpll: zl3073x: Read DPLL types and pin
properties from system firmware") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [23171065fb436195981ca32f9e49dcf852dbd018]
stable/6.18: [260099dd200c212c2d14c32e97784019578389a8]
stable/7.3: [9a247ad49dd20822f73052793e1b5b37c74870a5]

CVE-2026-139331: bpf, x86: Pass a trampoline's stack arguments by the
calling convention

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139331

Introduced by commit 324c3ca ("bpf,x86: Implement JIT support for
stack arguments") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f9c30435ca92cddb37e67cda46ec02e26dd0a07]
stable/7.3: [189c4356a409de684686266924e841ec2f93992c]

CVE-2026-139332: bpf: Claim the per-CPU send_signal irq_work before filling it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139332

Introduced by commit 1bc7896 ("bpf: Fix deadlock with rq_lock in
bpf_send_signal()") in v5.6.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2d1f101ee619435873ed8a23fcb3bd09204a5024]
stable/6.12: [411e337da595b592a50889c3f993589cafc657e9]
stable/6.18: [e9bb3295cf2119f0625c4fcba78e8779565e3e58]
stable/7.3: [2c34c23342d3a8d4ea034d914bc3b528fa00fbf4]

CVE-2026-139333: btrfs: update the inode item when removing a free space inode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139333

Introduced by commit 455757c ("Btrfs: delay iput when deleting a block
group") in v3.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e89aff9ad6fcbec555c38169807c4023f93450f]
stable/6.12: [36bc2d3b07f8e0818ad5be80bfcb869b5d34e112]
stable/6.18: [53e6ca355cbce4fedb0f2cdd70efb7944e844562]
stable/7.3: [b70c83b83cb651413f2215822c3e5def884d6b05]

CVE-2026-139334: btrfs: drop the extent maps of the written part of a
failed ordered extent

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139334

Introduced by commit 77cef2e ("Btrfs: allow partial ordered extent
completion") in v3.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bca2cf55a7331e6b0ff95ad47fc2a7e8ecc7dc74]
stable/6.12: [08c2be9ee68948d270d09d13bb213643cff71ab4]
stable/6.18: [0bc898a1266f636aba1dff812cdc6173e7fb0967]
stable/7.3: [a7dbe28d630cc912bc3a4029d03568010b9a0b58]

CVE-2026-139335: platform: cznic: turris-omnia-mcu: stop button
emulation producers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139335

Introduced by commit dfa556e ("platform: cznic: turris-omnia-mcu: Add
support for MCU connected GPIOs") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0045cd6b8ab2319e9d8de46e5e329cdc35ce6d05]
stable/6.12: [367282d72195d3fa376c3a6d3ab01eb0b03ca828]
stable/6.18: [08bfbfbec0b90c027b557610c0fad1a73646cdf1]
stable/7.3: [9a75b98d49a82e3e49ca58bb70fc0d4747770ab8]

CVE-2026-139336: usbnet: fix smp_processor_id() use in preemptible context

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139336

Introduced by commit ed194d1 ("usb: core: remove local_irq_save()
around ->complete() handler") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [95a5c641fc7becab441bf244baa73b0b0f8b7dea]
stable/5.10: [67b0c6f098c56e16e19dde053cd260d95074bbd3]
stable/5.15: [482046984d01ca3accd69512950939635d574123]
stable/6.1: [689e513591d1f59676be1fcb2e34c7e4d37aa52d]
stable/6.12: [12868c6617ecdb8efa9987a0ff192ec6e4814813]
stable/6.18: [e892f7cabe1931f30e4edd53c5149ddf40b261ce]
stable/6.6: [ff881a3b779034822c317ce30765adba729cc051]
stable/7.3: [3da6b10b71c840e22ef08e60a897b839b564cf4a]

CVE-2026-139337: ima: reject a kexec buffer whose declared size
exceeds the buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139337

Introduced by commit 94c3aac ("ima: on soft reboot, restore the
measurement list") in v4.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ceb24c7052cc4649e3b52a51a7cca7dfe4896cec]
stable/5.10: [86d5ca8cd79fec82865b9b32a06f0c28e19062cf]
stable/5.15: [3d1660732042d4c2ae7795255141185372bce6e2]
stable/6.1: [afacba62cd4a6d5fbf1a2b44a8e201e6bc69401e]
stable/6.12: [9f867274b208d0830232f01ac26ef5a92f4ec0e4]
stable/6.18: [6d76d153afa3ac90701a23f5715bdb3648be2f7b]
stable/6.6: [3343fc0c5d3e6df67f7d09b5bb59982db03a5c1d]
stable/7.3: [0f33ef07be4121c87df3d5b2fa05609d743a4570]

CVE-2026-139338: blk-iocost: account zone append completions in latency stats

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139338

Introduced by commit 0512a75 ("block: Introduce REQ_OP_ZONE_APPEND")
in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c38975c427cc3d3f6eb66a36143893be5cdf4ebd]
stable/5.10: [42a51771fe1526d4ae10f7c14e4244781368dc9c]
stable/5.15: [9c04cfb21c1d390e90d7b5ab28957a7bf02fa437]
stable/6.1: [077757948ff1b343ad26c11f1a343ca32cbbebfb]
stable/6.12: [e0961e77a15b7ca31f0c903495562ca0d605bf16]
stable/6.18: [cacccf9f34eb6af8d6f3628017d4ff32d3f07a36]
stable/6.6: [10260fc23c5664cebedecbc4eef8f2ffa6538abf]
stable/7.3: [7c756d3518d1cb4d310f28df0705af59bf43bece]

CVE-2026-139339: drm/panthor: Fully disable the AS even if it's going
to be re-assigned

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139339

Introduced by commit 32e593d ("drm/panthor: Make sure caches are
flushed/invalidated when an AS is recycled") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a431d4ec5d938893060f69a018a2c47651c282d9]
stable/7.3: [5594fb17b332b570ad8a845bf451274621f45539]

CVE-2026-139340: fuse: fix NULL pointer dereference in fuse_request_find

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139340

Introduced by commit 48649c0 ("fuse: alloc pqueue before installing
fch in fuse_dev") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f8cef5c74d8b5a982f49cc40d13cd5c3ea2eacf6]
stable/7.3: [2b46c7eb15c5e8e8627e449bb88158f808ec37f4]

CVE-2026-139341: HID: magicmouse: fix null pointer dereference in
magicmouse_event()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139341

Introduced by commit b8d56ef ("HID: magicmouse: Apple Magic Mouse 2
USB-C support") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b66b65cfd6f697b1addb6159cbece53d20db2fc]
stable/6.18: [678220ea65f8e55227eeb89bcdfb8e7adec0eb88]
stable/7.3: [c1eb5d7b0dc648f85219c1b9bb667a870289eb9b]

CVE-2026-139342: net: use the full socket in sk_mc_loop()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139342

Introduced by commit ca6fb06 ("tcp: attach SYNACK messages to request
sockets instead of listener") in v4.4-rc1.
Introduced by commit 7963603 ("ipv4: tcp: give socket pointer to
control skbs") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [31b564f70d8819a1c11d0fd504fe582fc0e0f0cf]
stable/6.12: [b8acee3bbe2da8af15b31b147bb1bd114dac8267]
stable/6.18: [20627c3993c0452beeba5b1f3dda9804638d9662]
stable/6.6: [e1fbaccdf945b80665cb1694ba0aacd52ba46860]
stable/7.3: [946a4fb99e14ac6c6ac9372ae29d48b4895340fc]

CVE-2026-139343: ipv4: use RCU protection in inet_netconf_get_devconf()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139343

Introduced by commit bbcf910 ("inet: do not use RTNL in
inet_netconf_get_devconf()") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b2039a6dd36b5c89142bfb95bc0205be8abcc600]
stable/6.12: [65ab9fea1f3607f5ffea13d30eaab8c897fa6fc5]
stable/6.18: [f069745ffcea66a6bde5ade49e5145e7bd9d74ce]
stable/7.3: [188ec7dfa015e9fa6ad809447589c950185762e9]

CVE-2026-139344: macsec: prevent AES-GCM nonce reuse after packet number wrap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139344

Introduced by commit c09440f ("macsec: introduce IEEE 802.1AE driver")
in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94d51c59f0a872c57cb8daa1964ec033d77a79fb]
stable/5.10: [83edde471129ab3f0bbff4b2470d3066e2c7e111]
stable/5.15: [39f656dcdb08dc5463e90b67ee30d2f7b41a933b]
stable/6.1: [a371e502e5a07cb049499be1e43b865ed3ba4eb1]
stable/6.12: [cf3da25ead14590771ea151dde9b7c4ae112bb48]
stable/6.18: [8366ca908e5f2aa2e283fae5f0512a788cf1b4c8]
stable/6.6: [54ac400341e33bd8c79840595e0185eb17a422bc]
stable/7.3: [504eaccdb56f267d7e087b653b1fb0e075f9b4c9]

CVE-2026-139345: bpf: Prevent task work context reuse while irq_work is busy

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139345

Introduced by commit 38aa700 ("bpf: task work scheduling kfuncs") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a36d9afe8d923ca00dd2001409f420202ee672da]
stable/6.18: [120ccbbc27889969eabba94c069784d5597d3dfb]
stable/7.3: [a00b81c2b3b81d1dd67a4c20b40af322cacf99e2]

CVE-2026-139346: bpf: Fix NULL task dereference in task work cancellation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139346

Introduced by commit 38aa700 ("bpf: task work scheduling kfuncs") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c961f7b41a108313a4705baac7b27d2174cc8035]
stable/6.18: [fd91c41b1d4ab85ce806d61c8e5b7add292046dc]
stable/7.3: [2fd1c3f2128a59d118e6656dcbd065a588a5aac7]

CVE-2026-139347: ublk: use global index for reported zones

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139347

Introduced by commit 29802d7 ("ublk: enable zoned storage support") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [80897c7e5ae5c56f37a2eb004328edcb4da7cdd1]
stable/6.12: [615482db7b96b03e2742597cf903a10649ebbf2b]
stable/6.18: [fbda665bae71c7498514ef9c31d43c0f2a9b023f]
stable/7.3: [829563900c2f734fe7853f7c8a357213227487bc]

CVE-2026-139348: net/smc: hold a reference on net_device returned by
pnet_find_base_ndev()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139348

Introduced by commit 0afff91 ("net/smc: add pnetid support") in v4.19-rc1.
Introduced by commit 1619f77 ("net/smc: add pnetid support for SMC-D
and ISM") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e6435b2cc5fdf008cdb67ad9a811a266e8ac9c1e]
stable/6.1: [e3f992158d96d47aae01aa76c5e35af941d726c2]
stable/6.12: [bd8ea7ddb909807b2200e4d72b38a0bc7d746298]
stable/6.18: [ea3bf68cfa530b4c1e5a4fe15fca5409a32b8c98]
stable/6.6: [6176fa6b14c1ab439936b6d8ceda9a38dfb149dd]
stable/7.3: [521c06e5d15386013de2196aa6917039ecf192ce]

CVE-2026-139349: f2fs: quota: fix quota flush failure during filesystem freeze

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139349

Introduced by commit eb85c24 ("f2fs: quota: fix to avoid warning in
dquot_writeback_dquots()") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [f6f8f34480c78eade6542faea6386c47c9b4c6b3]
stable/6.12: [f9470260ea0baef0a2307ff721ab37b7d3a66651]
stable/6.18: [261f8d4d69f66f7760a61bdd45c198505621dd45]
stable/7.3: [a5164d94b838e464d0b02a6b73af7da41f7109c1]

CVE-2026-139350: IB/rdmavt: Fix error unwind path for qp_priv_init()
in rvt_create_qp()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139350

Introduced by commit 5190f05 ("IB/hfi1: Allow the driver to initialize
QP priv struct") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dd36137b218ad6f18ed15e6279412d7fc160980c]
stable/5.15: [5827c73a234d5a85f654abc77fd64a6dcf013a35]
stable/6.1: [57b0e12815d05b9a0e14db601988010f2ba1d909]
stable/6.12: [95250350cbed7aff63b3bf0eaed0fedd6a9cd9e7]
stable/6.18: [e217a699b7480ff87708240968a317ecb4074d04]
stable/6.6: [90d0bb03edf63dfb681fa53e2eca134e6ec13666]
stable/7.3: [acbd2099dca018d891315fe9fe9ddebc1d2acc66]

CVE-2026-139351: ALSA: core: Serialize snd_refcount put and sync

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139351

Introduced by commit dcca9b6 ("ALSA: Add simple refcount helper
functions") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [6904743ab77e0684dff319f3806ef982e5eea6cf]
stable/5.15: [182e3635d217678be47d9b6ca8fe4269a9b12e74]
stable/6.1: [e2c1efb23d124d5479813b57ed20934d281993f9]
stable/6.12: [fb9232201be10e96c50cc8162acf10d77ec20d1a]
stable/6.18: [6939ffcfdf93d2a46bbfceced1166bd59906632e]
stable/6.6: [d27b48f61f9c7e55b4d9dcdddf5c396121b658ff]
stable/7.3: [e457ae1fcecd197deb25c7840b7e926a91f20f60]

CVE-2026-139352: IB/mlx4: Avoid requeueing executing CM timeout work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139352

Introduced by commit fa09adf ("IB/mlx4: Fix stale CM id_map entries
when RTU is never received") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9bcf45bfcaf83aed81b5fb12f0edf4c16e73e02e]
stable/7.3: [a66b4a19f3437fcba9a1fa21c052ff8183fb17b0]

CVE-2026-139353: ASoC: rt5645: Shut down the button timer on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139353

Introduced by commit 7ff6319 ("ASoC: rt5645: use polling to support HS
button") in v4.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0ecc305442f20a6df2575943e9897825d80cc5d]
stable/6.12: [58c4138e1bf55d6bfec862c8d6b625adb1c36be4]
stable/6.18: [5e665d0573310bd0ac97f27513f19b06bc5713fb]
stable/7.3: [73c282c249edc67a19b01100539a56f76669805f]

CVE-2026-139354: RDMA/rxe: bound the WQE opcode before indexing
rxe_wr_opcode_info[]

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139354

Introduced by commit 8700e3e ("Soft RoCE driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c887e53e1c852b88bd5442d1bf4717ee3e7aadda]
stable/5.10: [678d7b3ef6b0e857b1d6291c67433ebbdacbdb37]
stable/5.15: [628515523e9aa9c9e8d2c08c2bddb09e399906b4]
stable/6.1: [8e2679b21986915ee7a53a65e83c4aebb670e8bd]
stable/6.12: [d770b8769c38de78a0bda77aab84b38235d45719]
stable/6.18: [fe6cd7c3d9698ae0a29fd831f26bbfa7f67bf959]
stable/6.6: [d62748818061f2c8bc91d529a36bd7ddfbb8587f]
stable/7.3: [4ff8efdd007cec66a46b1c05eff80148b26813d6]

CVE-2026-139355: RDMA/rxe: Hold netdev reference for transmit skbs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139355

According to the .vulnerable file, this bug was introduced by commit
43c9fc5 in v4.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19881618ffa454c63e6b6bf34acd7cac28c695dc]
stable/6.12: [acf8eb1a285c4ee840fdd4c77d573c791e96402b]
stable/6.18: [3e582711768f88c296b06624a319b18dc26f450b]
stable/6.6: [e04100461ab819f13350de4c51c324f1c2223f0c]
stable/7.3: [357bb10d3fdd35c7c8023796e5d96197b19b2cbf]

CVE-2026-139356: RDMA/rxe: validate inline sge_offset in
finish_packet() before indexing inline_data[]

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139356

Introduced by commit 8700e3e ("Soft RoCE driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [47a9c0338f2e0d4178d77b0d2f529fe1fde84642]
stable/5.15: [d7bc85182be87f8a4a5418f12e3378d790cae630]
stable/6.1: [5c231af4a0d14c125d7120f500ab71cd251cab36]
stable/6.12: [a99c5a54227ba60c4c8e26a570d6d724c39f6ae1]
stable/6.18: [01e79cab51d9a75815a57f5dfb7c8cefe8e88ea7]
stable/6.6: [1706290f1a8de07a29c1b1e6bb61048699c578e2]
stable/7.3: [1d77fd886b4757388246bb8ab2fb805b72ddaed0]

CVE-2026-139357: RDMA/rxe: bound the ODP page index against the umem
in rxe_check_pagefault()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139357

Introduced by commit 2fae67a ("RDMA/rxe: Add support for
Send/Recv/Write/Read with ODP") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7797bbb0e86f0062fe58480a0116c86e4ec0d0d1]
stable/6.18: [93e6c552dc3cf144d4061ee774f3c4461948c169]
stable/7.3: [4780b472cc01e1e3eaaa1e39be20a8100b4d7464]

CVE-2026-139358: RDMA/rxe: reject IB_WR_REG_MR from user QPs in
rxe_reg_fast_mr()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139358

Introduced by commit 8700e3e ("Soft RoCE driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [33afe9909f213d8bb8e80f0b93382dde0f56e2c7]
stable/5.15: [a11ebd6481098dd62ddc18efaed25bf20668c65c]
stable/6.1: [2c39f5ae8ab7b99b160d1da29b7a9a4c17805981]
stable/6.12: [8e7532fab9a8082606fc22f02f825bb51a864221]
stable/6.18: [82db6c71c0a83a745f806ae84a76197087f5ed08]
stable/6.6: [92ef85e25134bfbcaecf124b7ff614440921efc0]
stable/7.3: [8ea50bd26a8b7629e2f946330317d7c2a8ca5b60]

CVE-2026-139359: RDMA/rxe: refuse to destroy a QP with type 2 MWs still bound

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139359

Introduced by commit 8700e3e ("Soft RoCE driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9e61a2ac6590e9c42d2eeef687749781334b300f]
stable/6.1: [695ec92952acc5dbe711f82e13ac24c2f1d808db]
stable/6.12: [bc9f872d3285c240a4dc18d214d896418356812c]
stable/6.18: [3990e21523c0f203bc6d5d9fcf1ad1f3d11857da]
stable/6.6: [267e168ef9b4f9d7e4f172432567b1b754b477e2]
stable/7.3: [d6b13ad770812c1fe553a0c4f7b002cee87ba5ba]

CVE-2026-139360: spi: omap2-mcspi: handle DMA setup failures

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139360

Introduced by commit 53741ed ("spi: omap2-mcspi: add DMA engine
support") in v3.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c126e07bde21c518f1356937ac240500d1bc81c0]
stable/6.12: [968589dd84df706f7671d94ecc719821c8f61729]
stable/6.18: [2edf2a5f293fb927f3a0b997d7f652770ca12ca7]
stable/6.6: [945a413d47ac6565747b802ab35efb8ce668e099]
stable/7.3: [121e6311647d331f48e0baee5824293a7d1f53ba]

CVE-2026-139361: ALSA: pcm: Add refcount for races between drain and unlink

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139361

Introduced by commit 9b1dbd6 ("ALSA: pcm: fix use-after-free on linked
stream runtime in snd_pcm_drain()") in v7.0-rc4.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/5.10
stable/5.15 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [91d0048a97e0fdc0a071caa0ba59e659bc6f84df]
stable/5.15: [220edbb1806a43a45e9f51a6cc68c54d58c583ee]
stable/6.1: [7131b6e1cab439eae7bf4ed37857183e84268b5b]
stable/6.12: [68273cb3c8e115b1886ddb4bdf30dd91af1a9e62]
stable/6.18: [7d8afac865e73648bae36075b829d5bc4dd32f4e]
stable/6.6: [bf052a1fb6507ccb6aea53b12db98f0976f8872d]
stable/7.3: [bac6a5a3c96237c025086b885d31a3485a3204d9]

CVE-2026-139362: irqchip/mips-gic: Fix recursive acquisition of
gic_lock in gic_set_affinity()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139362

Introduced by commit 322a906 ("irqchip/mips-gic: Multi-cluster
support") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1bae25dcc6beb8b874f23601d2efa142ac4f9f36]
stable/6.18: [e29e24e7b462a4edb9cd8d16ee47db14d333210c]
stable/7.3: [980c2ec09368ca226feda42edf0b41376098c844]

CVE-2026-139363: irqchip/gic-v3: Don't register a redistributor that
was never counted

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139363

Introduced by commit fa2dabe ("irqchip/gic-v3: Don't return errors
from gic_acpi_match_gicc()") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a21693b97ee5cb0a21d04bfd051a05dde5aa783]
stable/6.12: [13dfc086edf7018e6a26e63204c4b14412d2ef6b]
stable/6.18: [f3441cd4f44304dca3339658f9cefcd0b66b338f]
stable/7.3: [c86107e281a885bb1314fc09dde8bc0cb8f3931d]

CVE-2026-139364: irqchip/mst-intc: Validate the DT interrupt range

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139364

Introduced by commit ad4c938 ("irqchip/irq-mst: Add MStar interrupt
controller support") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [16f25d326e5d3b9fd51bc5e3916ecbffbca63e7b]
stable/6.12: [c8904839009027f27835804b3801dd04232dde5d]
stable/6.18: [e0746acaf920d6d49f8a9cee5d16bbe38a749591]
stable/7.3: [c36df37e25853397ecaf9778ccbf040027608f29]

CVE-2026-139365: irqchip/gic-v3-its: Clear vpt_page after freeing the
pending table

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139365

Introduced by commit 325ff3e ("irqchip/gic-v3-its: Prevent leak in
its_vpe_irq_domain_alloc()") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/5.10 stable/5.15 stable/6.1 stable/6.12
stable/6.18 stable/6.6

Fixed status
mainline: [0d604b1e4617d18dbb5573290ba447d7369251d1]
stable/5.10: [cfdcbdc2637198fcab87f2a3c91c202798cf3be2]
stable/5.15: [b89782036d1ce5f3877b5b8df499908d27008683]
stable/6.1: [ca265f1b0d42b2325981925f96f1b09b3d0c90df]
stable/6.12: [c68256a8b97e603dabf9c5956fd524fccfefbe95]
stable/6.18: [e507fa5f89bd34dc02cbbebd2129aff93fc7aaa1]
stable/6.6: [a913540354e2fb6376adf2850bfcb47547866014]
stable/7.3: [cd5b8312ab2d3daac14957d6b167cd6242da8745]

CVE-2026-139366: IB/IPoIB: Cancel normal flush work on device stop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139366

Introduced by commit a77a57a ("IPoIB: Fix deadlock on RTNL in
ipoib_stop()") in v2.6.27-rc5.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [66196a559be5963b1ced18418c876caf9bfb76e6]
stable/5.10: [52ae69fb603c0d17fffcab469c72b0466af68627]
stable/5.15: [101b0d0fcccaefbe3bb327a34907d06b6b5e67a0]
stable/6.1: [fdff1a02b24e84153568784021745fa52c0c7b4b]
stable/6.12: [49d6aff0caf6d6bb33d95b34e117ef2a9b4ef592]
stable/6.18: [12051a732553b1cfffbdf8598bb1a2ad23ffa25c]
stable/6.6: [4d1be774ce780aa334f42eb85e7996eb7d18cf0d]
stable/7.3: [8ec0959e9332b90b66af715ed43c1a7bf9f9046c]

CVE-2026-139367: net: axienet: free outstanding TX buffers in
axienet_dma_bd_release()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139367

Introduced by commit 8a3b7a2 ("drivers/net/ethernet/xilinx: added
Xilinx AXI Ethernet driver") in v3.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0c20cb4cfb40cf270d6c4c2c2ff5e5d72322644a]
stable/5.10: [c7e0d65d86c2107a3a70d86efcb4b4029512ee8a]
stable/5.15: [fae70acea22713c02737a0268af291127cc210f1]
stable/6.1: [77853b6f475f9929ddc1f57a91c3e0a0588e7502]
stable/6.12: [23c4150891bb486cd5a0374e4a1af809a19e545a]
stable/6.18: [7153cf2240d33fb125dd7e9b56ad7f35c6ffbff0]
stable/6.6: [5a85f9f696f755d1c576e32f9855db9d8b4c5028]
stable/7.3: [c0266be66c208b9eb451793c41f24ebe00691faf]

CVE-2026-139368: scsi: libsas: Fix out-of-bounds memcpy() in
sas_ssp_task_response()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139368

Introduced by commit 366ca51 ("[SCSI] libsas: abstract STP task status
into a function") in v2.6.25-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4d7f9c3fdce773f6c69d17c1d4a05bd5e17f4b99]
stable/5.10: [d16d1258e5abecef9f352d8e5bfd9548a2dafa26]
stable/5.15: [2215058e08955a60fc845d9ad12519087ad15947]
stable/6.1: [f8ab1d7024838701e0ebc196e07292971e3e5199]
stable/6.12: [2dcba34400509eaf9a0a78f9cb76bfd1628c471f]
stable/6.18: [ed71b1f4cc382cae22f3b7455c9098cf6be52a1d]
stable/6.6: [c3876462996fb910d3cb89a175ebe66b5ff72c05]
stable/7.3: [b4ca06b7610047d8f12419c75a5a6c50391dfb2f]

CVE-2026-139369: net/mlx5e: use skb_share_check() in the loopback selftest hook

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139369

Introduced by commit 95b9606 ("net/mlx5: Extend Ethtool loopback
selftest to support non-linear SKB") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/5.10 stable/5.15 stable/6.1 stable/6.12
stable/6.6

Fixed status
mainline: [16fb7aa6955a0af9f67ca42a61d9be58dfc9382a]
stable/5.10: [79e9d6a8952c69647bbe11fff2948ac7ee91523b]
stable/5.15: [722ed62da1947e230bbca87c4c24b1c9ba6d6bae]
stable/6.1: [3b9203dba56598eaad72b4a3df6a65cf4520aee4]
stable/6.12: [6a38ed709082711452b73729612bf318c770675b]
stable/6.18: [16e304db1a27d32cdb81ba9048c200ae06e90039]
stable/6.6: [01f516b535e89e253b8991cfdeaf01ebb36737b3]
stable/7.3: [4d9174cbbf9e4adba869fea851b8ba8be3919ef6]

CVE-2026-139370: net: selftests: use skb_share_check() in the loopback
receive hook

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139370

Introduced by commit 3e1e58d ("net: add generic selftest support") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fbd3a301b1378423a5cfc23a42e3c0b04e26192c]
stable/5.15: [d32a499229434ce14333ccf11ad9c1a80bffa5d7]
stable/6.1: [ace655a45c76ff8504dce00f8eb58dfe61b47cfa]
stable/6.12: [fb7957f1362bd9efab34fa62869e35b0f4612d81]
stable/6.18: [6b8ca3fd18761f1ff45f254d86ade74c68ff3684]
stable/6.6: [78c9756deeec5aa0b4fd8e454d4a6126cd231ada]
stable/7.3: [fdc6ff38fa01006d99083eef94ef0aaf8225473c]

CVE-2026-139371: Bluetooth: MSFT: Serialize handle map cleanup with
event processing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139371

Introduced by commit 145373c ("Bluetooth: Add framework for Microsoft
vendor extension") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [56e20c3d8ad340bbfc90221c4aae1c870485fb57]
stable/6.1: [bee2d9eb860427f3c8ae50eb42336676746213ae]
stable/6.12: [b501aa58db1315bb94532a728275e12d0191e615]
stable/6.18: [b3cef7846feab2bea70fb89955f4aa9faed4cd61]
stable/6.6: [db3a20d94b2c02d142a348a689d190e914aba858]
stable/7.3: [ecb8d7b6011a409750217e6045803c1413ee6822]

CVE-2026-139372: Bluetooth: btintel: Zero version data before parsing TLVs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139372

Introduced by commit 57375be ("Bluetooth: btintel: Add infrastructure
to read controller information") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cf87709d7ff83b4de5d42b61e4a9806fe374cb9d]
stable/5.15: [af596b7c02c03d3d2e6df20aba2d600380bc19bd]
stable/6.1: [1284813db9e1837e3de68e176c1eb0b1fdbf3030]
stable/6.12: [7ee0bec9626e4caf12440ed81fda113ff5557d0d]
stable/6.18: [6afefe79ca1e2e2a1aeeea11c8efe365fbfc0046]
stable/6.6: [d7d871eb50b86ccee1344c27ca0a29ac8e6cdfe8]
stable/7.3: [afe9605ff46ba5f5508199a93832b17cc816b94d]

CVE-2026-139373: Bluetooth: hci_sync: Protect IRK identity reads with RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139373

Introduced by commit adae20c ("Bluetooth: Convert IRK list to RCU") in
v3.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4b76fa362110cf1b74a0263c14406b71de99894c]
stable/6.1: [18a7c878f887a5d868f2c83237c4c3d041473137]
stable/6.12: [3fe43efe02798af06b133fcf5e55edf526e9d70e]
stable/6.18: [4c013e768fc8f402cb2bb07e0915de742c5ce564]
stable/6.6: [354f5439fb5fb1875e7005b64888edc316b5518e]
stable/7.3: [40441bea279abed2dca12f4876528ae4f0bd1196]

CVE-2026-139374: Bluetooth: btmtk: fix skb double free on ISO padding failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139374

Introduced by commit ceac1cb ("Bluetooth: btusb: mediatek: add ISO
data transmission functions") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [491d2212ea0f0f6a3abbd67729df0c6a3ec9c58a]
stable/6.12: [fb3362324362432d0feec9c8e5129427ded8fc86]
stable/6.18: [fa8d9844e40712fbc18d7d37c4d0faa4e2ade81c]
stable/7.3: [5ec2ca44bf4925b48604aafa90ad153faf0ce45f]

CVE-2026-139375: Bluetooth: 6lowpan: Drain RCU readers on registration failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139375

Introduced by commit 5857d1d ("Bluetooth: 6lowpan: Fix possible race")
in v4.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ebba800d140b580540ad55f670d943e4a7edaffd]
stable/5.10: [49cfbd23f20a29a53ac407410b0959eb8673c757]
stable/5.15: [e790719381d50db342dc1378310918500031a549]
stable/6.1: [e5871d9c90120dd6966665a10ebfaf7171143afd]
stable/6.12: [f2b313789153a30f69af6aac21e887b033b05532]
stable/6.18: [ebbddce5db33966fb07af8b4dd15c06aeb6990ef]
stable/6.6: [7b6680b21010caddd7733c789ecb0b1bc57e3f72]
stable/7.3: [6c6341939a19a6834989ac0679b978f1cecd07e8]

CVE-2026-139376: Bluetooth: msft: Lock failed probe cleanup against
feature readers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139376

Introduced by commit 5031ffc ("Bluetooth: Keep MSFT ext info
throughout a hci_dev's life cycle") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [21895f20fedc4504474bcb1022850b532ea4358e]
stable/6.1: [6773d9471b23d81fa896edd5e0bcb801330ca72c]
stable/6.12: [46a6d2207a02869314420d46ac3060b5d5a6238d]
stable/6.18: [9b5539d669d338177a2410af65f8f74a47b4cefa]
stable/6.6: [6ff38c6cc6945d9fa5fe3c6b5938caddba69e5ea]
stable/7.3: [bd28655ef601711fb541513b6ad809aa7d8ff2a6]

CVE-2026-139377: Bluetooth: ISO: Hold the listener during disconnect
notification

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139377

Introduced by commit f764a6c ("Bluetooth: ISO: Add broadcast support")
in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4a00dedc5cc6f6f98c07ec1b54d24a817d9fc88]
stable/6.1: [ea864b3343d140f58fe1a85192d592cac8e5eb15]
stable/6.12: [e0259a01cea107040ab35e358029e7896858ed73]
stable/6.18: [d7a90e3122b46feb751bf0c60305a20829827d53]
stable/6.6: [d56da3d8c5be6e8476e6a6f3f2f9b4822f201305]
stable/7.3: [2aac3d8f993b35c83f694ba2091db43081c11dcb]

CVE-2026-139378: Bluetooth: hci_sync: Serialize devcoredump reset
during device open

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139378

Introduced by commit 9695ef8 ("Bluetooth: Add support for hci
devcoredump") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [6d91353f6dbcc5c4fbb47bbd0c7f885453cfc939]
stable/6.1: [265f3540b37a9452dce4fba99406c763fb7730c0]
stable/6.12: [03dce75459e06842832ea1670a3b3c46e5b65de4]
stable/6.18: [b782fe3f409eaaa22fcb6c87b2f86f2b417e94b1]
stable/6.6: [a5fabcd656b2ae6f625f512b1207b979488886fc]
stable/7.3: [3973e025ed583096894a0c98c3d4cf28018b7cc2]

CVE-2026-139379: Bluetooth: hci_core: Keep RCU protection through LTK filtering

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139379

Introduced by commit 600a874 ("Bluetooth: Implementation of
MGMT_OP_SET_BLOCKED_KEYS.") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [817cbcab91fe870e5b69c835cbd708242c9f8c8e]
stable/5.10: [c012398a21b54a7c06b4ed388b7abb95c3c90c1b]
stable/5.15: [1ddd195e76a110c7e5a15dc353430a94537a370b]
stable/6.1: [d68a59469c5aca486c0c4588c3da02e5a89a655c]
stable/6.12: [6f83c171cfbd182a1e898adbd5cd8cb632d11f15]
stable/6.18: [5d136e6db3c671a205594945981a916ca7062ae9]
stable/6.6: [06901a982fa1160b05ca38b5c12c25c5531fb84c]
stable/7.3: [221fa7cb8df8a8352d342879986d43f9fb51feba]

CVE-2026-139380: Bluetooth: 6LoWPAN: Use RCU-safe device list removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139380

Introduced by commit 9030582 ("Bluetooth: 6lowpan: Converting rwlocks
to use RCU") in v3.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c27d7d06e21ba9455ddae4e14f364c57f095cba]
stable/5.10: [93fd93c28f30fdd2a61a95d2739c2c51d4b6d9cd]
stable/5.15: [a901025d38ceca77f8bfe15ae9223c0d082992a0]
stable/6.1: [09b70addc63b6a12523031e8778f59188ff0e9c0]
stable/6.12: [ee65c667a8d138fa75fc998b6df1a5af60b9032b]
stable/6.18: [79fce23a5d49929f091a23a23cbac8a818c14c8e]
stable/6.6: [74f6eebd5d505be362852b003d4da78dd6ea41a8]
stable/7.3: [7da83a04109b6115f7ac1fe5c9bf0deeb6956319]

CVE-2026-139381: Bluetooth: L2CAP: hold l2cap_conn::lock in l2cap_connect_cfm()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139381

Introduced by commit ab4eedb ("Bluetooth: L2CAP: Fix corrupted list in
hci_chan_del") in v6.14-rc3.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [115e6a21c88a5f708b2b025f7567ab78a782a74f]
stable/6.12: [e59764f39a41e9a60cf905377ed8ec8f6fab77fc]
stable/6.18: [66277d19c2f84446ce99806754911d6f41579597]
stable/6.6: [72b32e2dc8a14368f64f4eb08a95aaeda0073783]
stable/7.3: [060e9a01535da64f0e60faa42a9fb62e1def2413]

CVE-2026-139382: rpmsg: virtio: fix error handling in TX buffer wait

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139382

Introduced by commit bcabbcc ("rpmsg: add virtio-based remote
processor messaging bus") in v3.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7dd4cffdf4c2a496ccf783303a03d687a2127baf]
stable/5.15: [470bea7b52c17e0a94a691a748544bd5ed264b05]
stable/6.1: [4b9a2f644a0979adfd58f7f28354115ae2364f87]
stable/6.12: [743a3ff31b88853a097ff76c8f4e0bfb4f7bf8bf]
stable/6.18: [0151502df7e31146594898b82b6a5d4a5956624c]
stable/6.6: [f175dabbac2e9b29c1d4ecd9d2abc9074ea07b6e]
stable/7.3: [35ecb54916792d5f639353f8d24b9b7fda7812b1]

CVE-2026-139383: platform/x86: hp-bioscfg: validate SPM state returned
by firmware

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139383

Introduced by commit b2715aa ("platform/x86: hp-bioscfg:
spmobj-attributes") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [35fb43f1576e1352077afc33a535007e0568480c]
stable/6.12: [29d83bd615b6a6a214d356d411f13107b7f7dcd1]
stable/6.18: [6233e92e97b8e0673837dc73f4b91410686be691]
stable/6.6: [23246a5c27ca42ed466f4388ebea58313508ca50]
stable/7.3: [3aa66f4d7401e3fcb6ac9e27848ef4b4ac6d7bc7]

CVE-2026-139384: ALSA: pcm: Unlink substreams before releasing them

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139384

Introduced by commit 1576274 ("[ALSA] Fix Oops of PCM OSS emulation")
in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1e57f8fb7a6b6d32a4aaa31fd6fc4c77339608f]
stable/5.10: [bf3ef3f1610b59e13c3df322879f7cc16f545376]
stable/5.15: [f6b2626d142bb17df3469c7406ebd8e1c04ec309]
stable/6.1: [130569846c6b01d805543639efc3317b983d6df0]
stable/6.12: [b801d565cf60ce9d439db12b2ccd0b098c8cfd4d]
stable/6.18: [43c1f6f436068f4513c2a82939470954e466aeca]
stable/6.6: [00f5db92d9e949cf28db557bc769e3d6245f1b27]
stable/7.3: [ac38ef8274d07329afe427aa5a9cdaa65a136293]

CVE-2026-139385: ipvs: fix buffer overflow when sending sync messages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139385

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3e3fe49e8678c1a3d535ed02f32a9a6e80674263]
stable/5.10: [b8bf3f5d57deb99fd37a0f48e19c0a971c7d4558]
stable/5.15: [4fe760dc1423a055c47fdbbdd2b55c0c39d8be33]
stable/6.1: [fd252d7fb19881c845b1b99905ae2bbb6d51b7ef]
stable/6.12: [87fcafc86e46c644297e59b709d3f712f4c02c03]
stable/6.18: [e95811f53987778f24428591d9cea8381e192d91]
stable/6.6: [4f7c8b9de7e322a0c7802d3d7667794a318acdf3]
stable/7.3: [bb53343912435e7fa0bc9bbe4f7087690624420a]

CVE-2026-139386: ALSA: usb-audio: Use fixed control index for us16x08
mixer elements

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139386

Introduced by commit d2bb390 ("ALSA: usb-audio: Tascam US-16x08 DSP
mixer quirk") in v4.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a68a688ce220f1b359bec53fa38d1504314dc70f]
stable/5.10: [ecd088a263ff049fbccde42b837d6014693a8886]
stable/5.15: [08dd290eedd072a7f893246805d9aed1b12d4385]
stable/6.1: [ed556eda978e31f565f7f1cf051dad916b7372b6]
stable/6.12: [057e41623d361799ae8059151cd3bf9198665c20]
stable/6.18: [dd8f1fba35fc7d6cd5e9a205e8365511b2446e92]
stable/6.6: [cdd662f8002f6f0293818c7f9cc342e01f269b50]
stable/7.3: [0ff4e0d78710ee752851fab6d792aaa59aa6a435]

CVE-2026-139387: ALSA: line6: Use kzalloc() for PCM buffer allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139387

Introduced by commit 705ecec ("Staging: add line6 usb driver") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ec633573c1d162bfc82cae52d14c220c875612f]
stable/5.10: [0aae9c7e500fa5dabedafe4e4276bd16c872e4b2]
stable/5.15: [9ed37dc5d76bcd3ed5289f7487b6d048831fed5b]
stable/6.1: [c348674744248ffb81878bdcf0b8cdc2fff9fc51]
stable/6.12: [4e3fc8b130404b2ad864856c1e872a3e0d42fa3f]
stable/6.18: [94ad38325af95e5b291133cc2da51e32a4baabcb]
stable/6.6: [5fffa55484b097b108ae6246701c85f786be8b21]
stable/7.3: [c78330413b12eee63de9ecb4db14f563fc0877ef]

CVE-2026-139388: ALSA: jack: Fix kctl free at error in snd_jack_kctl_new()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139388

Introduced by commit 9058cbe ("ALSA: jack: implement kctl creating for
jack devices") in v4.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f421be924fec67f74bb0b6988ea8f0a3480df2a7]
stable/5.10: [7532fde634304fec4acbeac32829375770ffa1ec]
stable/5.15: [b17aba4e10dcf29d86d1160b13c74b2af171fa11]
stable/6.1: [30d0c9186e0b303507b9303dace90d414fde9d8a]
stable/6.12: [bf2a15a3d94937649a7bbd28b3a337c274969275]
stable/6.18: [44bd38164511ffe3ad53a2191c64934b11beb4d8]
stable/6.6: [de8f94a5cf0d3883e04ed2f8ec1d756fc454b6fd]
stable/7.3: [66ca1ee24a7ea1e666f91a4379f1b374cc4158c6]

CVE-2026-139389: ocfs2: validate chunk and block counts of the local quota file

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139389

Introduced by commit 9e33d69 ("ocfs2: Implementation of local and
global quota file handling") in v2.6.29-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b10ef5d2c2083ea4c40e963c10a73a154793c5d4]
stable/5.10: [e1ea7a8462b9c3495bd51d2953b4c6f767864ba6]
stable/5.15: [cff711aeeaebe97c890811570432c1a9b38b0507]
stable/6.1: [3a1b4b31fb8b2495e80cfc441eeeff7efc66aca1]
stable/6.12: [a57473aba28a1720fdd3ab7f1d9a229d638a6e56]
stable/6.18: [784bafa48e475fe824556edc6f77133869d178e0]
stable/6.6: [0a6b9398588bc689e1bd7753b61cf2f7880ec3a2]
stable/7.3: [285d5188187af8f91e7d866f3e524527cde7b181]

CVE-2026-139390: ocfs2: fix possible deadlock between nfs_sync_rwlock
and fs_reclaim

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139390

Introduced by commit 6ca497a ("ocfs2: fix rare stale inode errors when
exporting via nfs") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [169bc4d16a8efa7852b101fdaa4c028505cd6750]
stable/5.10: [7b40fe4a02b4375f86fc468f3a9bef414ff578ed]
stable/5.15: [054916b3dc1f27b24d1c5af6cc02f46d877e4da0]
stable/6.1: [503227c6de8e577f3276189257b44aafe09c25a2]
stable/6.12: [551d89f8240c18ab1ae14334f2216393023b1209]
stable/6.18: [bb38748e1c1c75b6c21f0a1378310f932fccee72]
stable/6.6: [69dd04f8b738455c2b5ac482004459fffb805af4]
stable/7.3: [cc044ce077f43a77fcb0d3bb8333c4e200aa50b8]

CVE-2026-139391: ocfs2: retain all security xattrs during inode creation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139391

Introduced by commit de3004c ("ocfs2: Switch to
security_inode_init_security()") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/5.10 stable/5.15 stable/6.1

Fixed status
mainline: [d637475617d8468c2740a3436428681bcc8d3572]
stable/5.10: [ce055a1378e5b4e8fcaf1c8dc4df82c326bf9306]
stable/5.15: [1b9930ebec9dc92b3cce3231dcb9ed8ebd5da7dd]
stable/6.1: [ae8ee59668124a4a544996727067cc5ae20af6dd]
stable/6.12: [5c815fd8de4a7e935b287ebf980121876f229b76]
stable/6.18: [5bc277c89570e096c574188dcfdd538e3c139bd1]
stable/6.6: [3a6df319db221e1bc4eb0ce22218c904512b1f60]
stable/7.3: [314f6183f13fda459261a4723a453df67e15008b]

CVE-2026-139392: lib: validate in-memory LZ4 chunk length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139392

Introduced by commit e76e1fd ("lib: add support for LZ4-compressed
kernel") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [138a84817df01eda67bb23032ab49c23fe2ffc16]
stable/5.10: [5403bbc282a39f9d5a72a166269f66a161acf76c]
stable/5.15: [bf5f9969b5d8b1bcfd617601a07fe387a6fe37bc]
stable/6.1: [53a935854b07f047f6940bff4f23aee4e986db29]
stable/6.12: [4c2a385f76dae12584fb9676a13cc9d8e112649a]
stable/6.18: [a850a995549c5de30a98e018120358389180f658]
stable/6.6: [84018d80b72c9c4c65879999dcb48db03e3f0b1d]
stable/7.3: [52ff0793f4e73fe7b197d8e5ccbabcf23e9bca34]

CVE-2026-139393: scsi: scsi_debug: Fix a locking bug in resp_write_same()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139393

Introduced by commit 84f3a3c ("scsi: scsi_debug: Atomic write
support") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f50ca3d46b4d5916874ba19612498c0a9c1f5f9]
stable/6.12: [9fa387c4bea66d6f586fdadca438940268f079ce]
stable/6.18: [85224decd4e075ca5263c8d6d84eb74483a7a644]
stable/7.3: [662f4d7e7da5abea384c96d3de86e336014fa5b5]

CVE-2026-139394: spi: meson-spicc: fix invalid DMA unmap on mapping failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139394

Introduced by commit 18197e9 ("spi: meson-spicc: add DMA support") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9d71f9fe5b5de916bded51343138b09b1eb103ed]
stable/6.18: [6a8a2e45db5f556fa4d7a1613902ef6e7b69ec79]
stable/7.3: [4978cf22bbce163a6209b60dc3c0955fb0c8db3b]

CVE-2026-139395: accel/qaic: Protect perf stats BO state with bo->lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139395

Introduced by commit 4ddf4dd ("accel/qaic: Ensure entry belongs to DBC
in qaic_perf_stats_bo_ioctl()") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c50c57717c013ca63363eecb4154049cc727767]
stable/7.3: [75531dfb2806a0f11d5088fbd538595e67171494]

CVE-2026-139396: spi: axi-spi-engine: fix stale SYNC IRQ pending in
trigger_enable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139396

Introduced by commit 8fc13b8 ("spi: axi-spi-engine: don't repeat mode
config for offload") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18febc10a3538b9baa2f6e4481b434f20fdbd93c]
stable/6.18: [82b9d578beb1b02ef5ca2adc74e1b0d6eb3dba69]
stable/7.3: [82171f5034c4cda4ec4edc1e11f0aea03142a120]

CVE-2026-139397: spi: axi-spi-engine: fix stale SYNC IRQ pending

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139397

Introduced by commit 1d0ee0c ("spi: axi-spi-engine: wait for
completion in setup") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ea29c686f96adcb505071ef228ba8047dc951fac]
stable/6.18: [b68cb3650ceb87032ae28f571fe4336527b9a879]
stable/7.3: [4aa253c9606afcd4eb4380436925b3d3d3c7cc13]

CVE-2026-139398: ASoC: amd: vangogh: Fix acp5x_dma_close() being
skipped on rollback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139398

Introduced by commit cab396d ("ASoC: amd: add ACP5x pcm dma driver
ops") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [38559fcd1c518a33055ef0a2cf7c04b57bfa9215]
stable/5.15: [b21f005e4716a64199f0dfa7b7dc5c5e447f59b1]
stable/6.1: [24c4a3cb8689d61bce43fb54b245545eb4212d16]
stable/6.12: [4036b43403a6f00912ad92dde82b950dbf1e1513]
stable/6.18: [6c44e04ec975ddea99f5d96262bb5a1209cb5b35]
stable/6.6: [dd5c95e9ae0904d34a9b71293eb701aaab3d95de]
stable/7.3: [6075e51ae39ebfeab83c366f3b44e640fcc8c570]

CVE-2026-139399: ASoC: amd: ps: Fix acp63_sdw_dma_close() being
skipped on rollback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139399

Introduced by commit f722917 ("ASoC: amd: ps: add SoundWire dma driver
dma ops") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45dd2b22ea8934ed69dd05e6ecbf3c66ac3baebf]
stable/6.12: [779141094e1d6cd8d1add4a8bfe73495c96ce0d1]
stable/6.18: [b83968d79368b7078ca4793576f26a307bc4a1eb]
stable/6.6: [7e2e831279e43ccb132e0274fc6561af5552c667]
stable/7.3: [b764a36f2347dd78e57767edc3c2bcfd86af6abc]

CVE-2026-139400: nvme: pass partition flags to passthrough checks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139400

Introduced by commit 313c08c ("nvme: don't allow unprivileged
passthrough on partitions") in v6.2-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6908a702955929b0876baac9fdc57070780a76f0]
stable/6.12: [be556c7761d5f9cbaae5baba821940d5b0523e89]
stable/6.18: [c2b4c37bd98626ba9436823672cdc54d35ce143d]
stable/6.6: [75849948cf4401c7bf01e0ac7a070c48c4e733a8]
stable/7.3: [2ee5a26ec6d3b3e2b3d6ed981b46d9bd59a1fd4d]

CVE-2026-139401: nvmet-auth: reject undersized AUTH_SEND payloads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139401

Introduced by commit db1312d ("nvmet: implement basic In-Band
Authentication") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c9359401036e8294c007a10e8c8d8da7030fcc76]
stable/6.1: [72424f283c6285d1c8d027ac6b9f745e4a24c668]
stable/6.12: [53b1a27a94a363593810922ee66111ba618cb53d]
stable/6.18: [78d983a6a2dbeb24c71ab0b657cd7295162fb97b]
stable/6.6: [e980903adec43914634885e3b54ee60f49709add]
stable/7.3: [1dd05c2f5c44cd73ec742443848b7c4f9a86acb3]

CVE-2026-139402: hisi_acc_vfio_pci: reject live migration on 64KB page
with QM_HW_V3 hardware

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139402

Introduced by commit b0eed08 ("hisi_acc_vfio_pci: Add support for VFIO
live migration") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a80597900b8a0f1a9e87360164695f6a0a10556c]
stable/7.3: [d17567491fdf0d16eb92677ee4bb186f7c6b7741]

CVE-2026-139403: hisi_acc_vfio_pci: fix NULL dereference in
reset_prepare on PF passthrough

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139403

Introduced by commit b0eed08 ("hisi_acc_vfio_pci: Add support for VFIO
live migration") in v5.18-rc1.
Introduced by commit a22099e ("hisi_acc_vfio_pci: fix VF reset timeout
issue") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [e1d2d60b1f50296828d3f7ff26c45d1a90f142ef]
stable/6.18: [8f09ff41154f97258efeab05e965a7991d5ab51b]
stable/7.3: [8197c76ab20bc6040b1e136e823f164703482ac2]

CVE-2026-139404: RDMA/bnxt_re: Unpublish QP table before freeing it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139404

Introduced by commit 82f1f57 ("RDMA/bnxt_re: Fix allocation of QP
table") in v6.14.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [978361dd2ccff357d4fe6aac6ce057d1bfae8312]
stable/6.18: [7cbb88f601c26aa5391ee4989c6595961f731559]
stable/7.3: [c1ed6580a96291e8ae72759ca7c01cb4f3c2d9cc]

CVE-2026-139405: thermal/drivers/ti-soc-thermal: Cancel pending alert
work on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139405

Introduced by commit 445eaf8 ("staging: omap-thermal: common code to
expose driver to thermal framework") in v3.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aaa6c8dec49339710f9fd2a2af5646cf4111dbd4]
stable/5.10: [c6bf7c8c3ff447a23c9ca70496e23bbee8021ff5]
stable/5.15: [178e078eee6f99a771683321607afc1e8452e724]
stable/6.1: [da057b9533721fdeaae30772fdf6a8d8b01d6870]
stable/6.12: [992585e3729ac54b882dcecc38b34b1060a5b386]
stable/6.18: [0888e4e235f281bedb7c1c7c5a27a0bf0064b6f7]
stable/6.6: [4183df28a3564878457f7bc9f35b5fc9fa4fe28a]
stable/7.3: [9d8d1431ca2bf32658a7494770f6bfb2e478ee98]

CVE-2026-139406: comedi: pcmuio: validate the IRQs supplied by userspace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139406

Introduced by commit 6baef15 ("Staging: comedi: add pcmmio and pcmuio
drivers") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9c325b21bba99e597771137fc11b9427c86618d8]
stable/5.10: [afb4595fee62bcbe379ce0f0f665fcc7fb5c0c07]
stable/5.15: [df654fe0296d16dadcfa47a1a27e0b030ce1a307]
stable/6.1: [86f983a4e084ed3375174fc6cc041cbda0c215e6]
stable/6.12: [7360e37cd04b545e57230a3c8c2a252689c71161]
stable/6.18: [45b3c79f58c0c211192eedd69b4006636aa5a21a]
stable/6.6: [f73fd5263b3b9c3f1b0281f174666e57e122e976]
stable/7.3: [565a33552d3b2b2b203d0c4d2b01200dcf07854d]

CVE-2026-139407: comedi: pcmmio: validate the IRQ supplied by userspace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139407

Introduced by commit 6baef15 ("Staging: comedi: add pcmmio and pcmuio
drivers") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [23c6fc62e754f8bc412ceb5c0d9aaa14f2c9ff31]
stable/5.10: [9bab98443c905ab6d07c5ad7ce84be18abc5b65f]
stable/5.15: [829bf55127052c599973112f90bbf27716fd74d9]
stable/6.1: [8edacd5675d06de0aaa197ebe4efa1eabe43f46e]
stable/6.12: [81558579a158aa87de4a359e47305a180ccd56bb]
stable/6.18: [d5b7d90566b9de60ffb4f434d535ae0d05de9417]
stable/6.6: [3aae32f60ab783c2d64c7492180af30cdf4130fb]
stable/7.3: [308443d693d19cde3fa39f51a2cccd2b9975509b]

CVE-2026-139408: comedi: dmm32at: validate the IRQ supplied by userspace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139408

Introduced by commit 3c50188 ("Staging: comedi: add dmm32at driver")
in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [797d56d7f90864e67424f8e82639a9b3aedf37e0]
stable/5.10: [ab98aa0e4bee85d9edfe3c2260f585aa3fea3f6b]
stable/5.15: [450591540e1172fdbe6c22e5ee531c378864e8a1]
stable/6.1: [153e17b0a74e1a25320f98075616003be4e2c83f]
stable/6.12: [2723a32d0c31f3f06b05cc6de902a63edd2b88c1]
stable/6.18: [42a5d34f9c99b5727e3406d43c7eb3cef9b8f920]
stable/6.6: [a8a44344cd7c0ddd64c91c810a89e94a2cd73b3d]
stable/7.3: [4a2f698fdc630fabb9ba970804b1c0353d1bb8d3]

CVE-2026-139409: comedi: dt2814: validate the IRQ supplied by userspace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139409

Introduced by commit a211ea9 ("Staging: comedi: add dt2814 driver") in
v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81026c2b3f9096cdfdfa02918f94865629fb7f90]
stable/5.10: [a5054e7c42e7a9d95842c442d577fea1c32df899]
stable/5.15: [b5515a05595915d06a13238fcf6336402e690fbb]
stable/6.1: [21e01e5000c557c74ead4b8a20b235a53a7f1eda]
stable/6.12: [25c93efa84a27301a3e7b71114eeea6a603a6e00]
stable/6.18: [78d5a00032324b48eb2b38b037a2085e2d0c2e3b]
stable/6.6: [f0d80649f670d27eb33dc8341cdb26c2b90f29d0]
stable/7.3: [875a674b7a12271dcb66eeb63d5c01714f2c0320]

CVE-2026-139410: comedi: ni_atmio16d: validate the IRQ supplied by userspace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139410

Introduced by commit 2323b27 ("Staging: comedi: add ni_at_atmio16d
driver") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [71424db0ebb5f484fa3f386910f8ce9da95b8b2e]
stable/5.10: [cc62dd07644871b6b614025be0e80bc3fa588064]
stable/5.15: [41ddda793f72d24bad4fa523405dfd57f84afbb2]
stable/6.1: [9108d867a884b0c2e0dd51cbc4242d6408418dc7]
stable/6.12: [6547603b5590955bc607abdfaedfba324da4d720]
stable/6.18: [b8f58c5ee4f983c5693fb43b9e9c9e10b6b1009e]
stable/6.6: [200a88e25f86d675f51cddb885e4dfe95aa7ea0d]
stable/7.3: [5f672f6dd52081b23d3d5355eb3b1045ad0a64bb]

CVE-2026-139411: comedi: comedi_parport: validate the IRQ supplied by userspace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139411

Introduced by commit 241ab6a ("Staging: comedi: add comedi_parport
driver") in v2.6.29-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [790ea6844593bcd03b0379986fc821d8c511746e]
stable/5.10: [086807d9af427f1e671557082ba0091411d4b33b]
stable/5.15: [66bed8b759b8750603a9de56a2c312742189a186]
stable/6.1: [76f7c3c99ccad1a841c8222a100298e5dfa1c83b]
stable/6.12: [c5205460cef865a325493daf3bb06f11d100ad0b]
stable/6.18: [eecf84a024bde8794ac0f540f7b9bd2059930b10]
stable/6.6: [ea42b58d5cb24f219989d91256143c1ed17bd346]
stable/7.3: [6052d2536dfdf628d0e4e4fca607cc16420c9eca]

CVE-2026-139412: net: alacritech: fix dma_free_coherent() in error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139412

Introduced by commit 60c140d ("net: ethernet: slicoss: add slicoss
gigabit ethernet driver") in v4.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [05b5019b01fb9443b09ae4ed34af1135a80a84c8]
stable/5.10: [e06d57a4ec6b4400c674b927c201866f94727f7d]
stable/5.15: [2c640d15a6bf2948afaf2cf6d6afc2c924c74d21]
stable/6.1: [65a1fce39ee5f9108fc1207afb3589c8e706251f]
stable/6.12: [8653a8ab2c66b143e67f5d1f9f1aa6a585477f99]
stable/6.18: [a05ca3ecf125d08e384be58538fd9d7ae492abcc]
stable/6.6: [d4f1a8c57374a35e265d422d342d67f102a251c7]
stable/7.3: [6edf7316de02659d5689b0d8e3e882f955484874]

CVE-2026-139413: fs/ntfs3: fix ntfs_fnd leak when compare function is missing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139413

Introduced by commit 3a2141b ("fs/ntfs3: resolve compare function in
public index APIs") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86ba91170c03e02eee767d82a9a7f2048e51a5e4]
stable/7.3: [f8a6e94fe95c6037c6fcd9ccf93358c81eb81cf3]

CVE-2026-139414: RDMA/efa: Fix race between admin command timeout and completion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139414

Introduced by commit 0420e54 ("RDMA/efa: Implement functions that
submit and complete admin commands") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [466612f8a8020c6b3af6377c730775a4c630f12c]
stable/6.12: [ca7275755f266ef555e8cf919b2661892ccdc0f6]
stable/6.18: [1d91c20117db97b723e3364458d7cb35c1e372b2]
stable/6.6: [ad6eea849473c99bff4cf2efabb99de23227aacc]
stable/7.3: [de7e6e39e305c30e37bd5969ffa35682309017e9]

CVE-2026-139415: RDMA/siw: Enforce IB_ACCESS_REMOTE_READ for read responses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139415

Introduced by commit b9be6f1 ("rdma/siw: transmit path") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f74eac4fc6c56274fb96c2c44ffad8f01c325f17]
stable/5.10: [d883545e1013e5e51950953da8263bdfeffe3655]
stable/5.15: [2eade141d282377a900f6a006656846cf27825a5]
stable/6.1: [5c501a5dab51d44166c22947a552eb5418fef904]
stable/6.12: [c3e1df0c0861fe752b46cc402953604c68d3517d]
stable/6.18: [c7c14408aa2eb50d8bde6d95bc7244b10098cb5e]
stable/6.6: [9df68097f91bf212af73897da54ef9cea96b0014]
stable/7.3: [176a278074403f7e1594f4d25809f9d5fa7bca67]

CVE-2026-139416: ALSA: rawmidi: Drain input work before freeing the runtime

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139416

Introduced by commit b3c705a ("ALSA: rawmidi - Use workq for event
handling") in v3.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c3529f0a8faaac7d73333486f69da1617ecc579]
stable/5.10: [d2ee58c9cc55dc5f8a4b6e076d0dd29e55528ef9]
stable/5.15: [31fe24f97c1046ac0219b625eb5008ef31923e7b]
stable/6.12: [16ef7ce9f01ea9950b2186c48b14538dcb87da61]
stable/6.18: [48f7120813e8509dce98b4dd27c39ca80149d150]
stable/6.6: [b4449d6b58b8a84ae1706775863f472765463bce]
stable/7.3: [b8824d0fb9e515d9b0d5be78b4acc99f02981151]

CVE-2026-139417: platform/x86/amd/pmc: clear devm-managed pointers on
remove to prevent stale reuse

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139417

Introduced by commit 156ec47 ("platform/x86: amd-pmc: Add AMD platform
support for S2Idle") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c9ba86f5411730ebd333d94b9e1aa8f652dc743f]
stable/6.12: [5c165afce641c5f5621ea61f46d5f72b8a81cdd0]
stable/6.18: [3933c18b616acfb790e4dd3157c6aee6fe4d83ec]
stable/7.3: [d7d78fc750c15b23864848c0f06b038e825c5584]

CVE-2026-139418: platform/olpc: Reserve space for a string terminator

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139418

Introduced by commit 6cca83d ("Platform: OLPC: move debugfs support
from x86 EC driver") in v3.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1fe88b1741ff655bb59e4fd78178fe2c557b9185]
stable/5.10: [5a7956346f6965e7f0a21cca1aa36d72ac9cd42b]
stable/5.15: [e1fd1cb406657e7b85e98f5954b279b2b07729da]
stable/6.1: [17c1dde0cf2bf3a16ed91c12007b6a1a625b6893]
stable/6.12: [d8bc540c486768870953fd9b39ae22d80178d17d]
stable/6.18: [379403b11c73e779f7b831a4e58dd93ce1fc9d5a]
stable/6.6: [fbd0970689ff743afe907d823c47b7c3c7e91560]
stable/7.3: [323ef933d931c6ef4d7e3be6763da1779f6d3cb1]

CVE-2026-139419: platform/x86/intel: power-domains: Handle failed init
in tpmi_get_linux_die_id()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139419

Introduced by commit e37be5d ("platform/x86/intel: power-domains: Add
interface to get Linux die ID") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e7aa0a21a38afd3063fd9b4bf31025a882537d95]
stable/6.18: [bd7b3773071ff56a38e9a94c34e23f413c07f61b]
stable/7.3: [dac5e1ae5ea88dae3f0bfca9bd5a24a02bcb25d0]

CVE-2026-139420: ALSA: hda: intel: Don't free card in the probe work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139420

Introduced by commit 3917330 ("ALSA: hda: Free card instance properly
at probe errors") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [fbaccb1b19c79e79220e3bcc5bb18ca54ffb017b]
stable/6.12: [1b1917e7f0db2aa31d480a6a5206364f96aa8fe4]
stable/6.18: [b22a1c0736b669b074a1052fa317f77f59cd2e14]
stable/7.3: [57eae0ebf5d5510a25a0e20c7ad9425783b9012c]

CVE-2026-139421: ALSA: jack: Remove debugfs before freeing unregistered jacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139421

Introduced by commit 495000a ("ALSA: core: Remove debugfs at
disconnection") in v6.10-rc2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [d3b59d50e1ff206aa519ed5c13bf6907f97dd6a6]
stable/6.1: [e1eecdbdae105a365809e0fbb401e41eefa7a64c]
stable/6.12: [014db5b29cd5646bbeff04ddad29b5dcb07908b1]
stable/6.18: [5aeea1f3fadf40d6585be3463f0d35a206267a73]
stable/6.6: [7531379fcdb4c25dac75b5702028dac4e5836055]
stable/7.3: [ee9e1364fc84f9f967eaae147a385eb1b857f9b0]

CVE-2026-139422: wifi: ath12k: avoid IDR mutation during vif mgmt TX cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139422

Introduced by commit d889913 ("wifi: ath12k: driver for Qualcomm Wi-Fi
7 devices") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4aa45334eb23d40bf31c43405daea9b73469f2a6]
stable/6.12: [87f5c36448622c333b05602e0e5f5b225b194c65]
stable/6.18: [7d7b7879806eeee83eaea9252835da9a4802a0cc]
stable/6.6: [8187ac6443b0de38f1a32c658285d6665d130de0]
stable/7.3: [afeeced83707b8067508135f0280043a1b0aee14]

CVE-2026-139423: wifi: ath12k: avoid IDR mutation during pending mgmt TX cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139423

Introduced by commit d889913 ("wifi: ath12k: driver for Qualcomm Wi-Fi
7 devices") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94c7b50351fd30e1dfe1b4051197a1445d8547e1]
stable/6.12: [a1e98107e100954972fe134d689c90b776fd24c0]
stable/6.18: [52b450b7c700bd03799f25808f816584e5e45f27]
stable/7.3: [2d6acb04562ddddab7c89b431df128dd351ed2fd]

CVE-2026-139424: wifi: ath11k: avoid IDR mutation during vif mgmt TX cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139424

Introduced by commit d5c6515 ("ath11k: driver for Qualcomm IEEE
802.11ax devices") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dc29226dada34a6d19af77b4b51e90f8a3a8de34]
stable/5.10: [839701bcee0e576dedf40dc8bcaffc2b62fe4190]
stable/5.15: [f9cfc29d207f7bf10c44347011ddf8edfe04bd4a]
stable/6.1: [c0ac5d7846c489cddc40522929f1404c57e51b68]
stable/6.12: [0acd051360838ad84c24a1187bf92616e1c7cb21]
stable/6.18: [625d9331e29c13f0a6a7093d583c120ec045ac2b]
stable/6.6: [21ab62392c5ca5a05180bc0c6e8b608d13b2db20]
stable/7.3: [8596585e1be0b49ad275dae51a381a603b4ab2d5]

CVE-2026-139425: wifi: ath11k: avoid IDR mutation during pending mgmt TX cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139425

Introduced by commit d5c6515 ("ath11k: driver for Qualcomm IEEE
802.11ax devices") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3e7f5d362b2b3a21b3adb4b860aad14b69a896ad]
stable/5.10: [bfa318608f6692c1f23de60fe47a7f3d05a7244a]
stable/5.15: [99f4a5b4e5464f7d82cdf4e35c6b5231a1185d01]
stable/6.1: [3d1e17d14c68b002ef99ee582a0180c7268f0def]
stable/6.12: [2f92f233443bd7d9191f73bf4abafb44da1f87b9]
stable/6.18: [ed5b7f9c590e44a8b295291064800e1ae008852a]
stable/6.6: [621823bb69b1986ca2e4d72b6b505ef7e1243b63]
stable/7.3: [13dff047af364b9646ef92fb2137564cee39c363]

CVE-2026-139426: wifi: ath10k: avoid IDR mutation during TX cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139426

Introduced by commit 89d6d83 ("ath10k: use idr api for msdu_ids") in v4.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c1a208e65a08191901cfded3bbccc4a54e4a75c]
stable/5.10: [ef579208786256eef1af756c1b3d932b562d60fe]
stable/5.15: [6635364a57b71c505dc422619ab77cb0ab6bf3d0]
stable/6.1: [ad519ebbff3f04e10ca22175f3679e198ab25533]
stable/6.12: [33d479e4328721439fb5a27258cc7ea6d37ee77f]
stable/6.18: [3cedb304ed2ed76c018e31b4f888e928e1d57ddf]
stable/6.6: [463712c7a2ce5ecbe99846cfdb60da2beda3411f]
stable/7.3: [782ca6965e8459bc6a00b11bc210df39231dfedf]

CVE-2026-139427: wifi: ath12k: Fix NAPI resource leaks in AHB external IRQ paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139427

Introduced by commit 6cee30f ("wifi: ath12k: add AHB driver support
for IPQ5332") in v6.16-rc1.
Introduced by commit 614c23e ("wifi: ath12k: Support arch-specific DP
device allocation") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ebc938ba1d5ff33652013b99c7b9a74f05690336]
stable/6.18: [b3101cb2147ae94fb09465fd2861d970facdfc35]
stable/7.3: [066c952c0d126f5e4798bda50a58f2f7c578a12b]

CVE-2026-139428: accel/rocket: Don't tear down the scheduler when
drm_sched_init() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139428

Introduced by commit 0810d5a ("accel/rocket: Add job submission
IOCTL") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a6709a58a01c8fc357e316bee31f369c2ea56235]
stable/6.18: [d2e536d08fd0f0ff9b1354e8cccbb487f39f08d4]
stable/7.3: [67d59fad73e580d0f427cbca217077562bc19fcf]

CVE-2026-139429: mtd: rawnand: pl353: fix clk reference leak in
pl35x_nfc_setup_interface()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139429

Introduced by commit 08d8c62 ("mtd: rawnand: pl353: Add support for
the ARM PL353 SMC NAND controller") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ce45f0e74d60e8279ed380c97047e6c351aee1b]
stable/5.15: [799a12d2e99e88e664430e984ef691bb0e3eb2a1]
stable/6.1: [079f2b45d28499cf6e880f2b0dc98be0ae50c117]
stable/6.12: [a96cd52d6d5e1972bb734ed46aa728098aaadea0]
stable/6.18: [02e687e87fcb85e735b636c2bc1e6146eb909e18]
stable/6.6: [870f9c05978261fbcc081c48963c3e5cd7ca08d0]
stable/7.3: [72cffa12e5a85cf7022659e526a03a35474fe9c8]

CVE-2026-139430: btrfs: fix lost error return value in
btrfs_alloc_logged_file_extent()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139430

Introduced by commit cecbb53 ("btrfs: record simple quota deltas in
delayed refs") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [784cd5a83476c6c720521f21350fb823928555ff]
stable/6.12: [07fdd2be199d565d9551b675f06849e3f063a900]
stable/6.18: [8a38209f9ebe9ec229b25c5db58a89c188554426]
stable/7.3: [2efc6bf370d9eea053528af1c51d898964d3bc84]

CVE-2026-139431: btrfs: zoned: fix double list add in
btrfs_load_block_group_zone_info

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139431

Introduced by commit 265f723 ("btrfs: zoned: allow DUP on meta-data
block groups") in v5.18-rc1.
Introduced by commit 568220f ("btrfs: zoned: support RAID0/1/10 on top
of raid stripe tree") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9bdef63e2b5d4a88810329a1cab3642d6378a895]
stable/6.1: [d96b1fe8307cb5f0bf795f09e47711cfd36019ca]
stable/6.12: [871e387d116aa92025bd4563009d296df26885fd]
stable/6.18: [7991bce9412a46068fa23693a2845a2bec6fc64d]
stable/6.6: [99954ef3d34112a7132305d9c350462b55c82aec]
stable/7.3: [3e362e65193310629b972719dc7f35c61663ce3a]

CVE-2026-139432: btrfs: refactor read_key_bytes() to remove the
dest_folio parameter

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139432

Introduced by commit 1460540 ("btrfs: initial fsverity support") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fdf56b9d03d475881d73b75afbdbe4058db04ffc]
stable/6.1: [d8372ed5b688435ade4c5628d1125e6086feb1cc]
stable/6.12: [e7e14a217844385a2954a7b008e021c177c735a5]
stable/6.18: [8de0d7c6bb7fb7867a5b2f2d4bb94826e9e98e24]
stable/6.6: [4bd53a335becc3b0738eb879e550d8a15e0e2d47]
stable/7.3: [474361b0ee085e206e3fccaca2b6463571c43891]

CVE-2026-139433: btrfs: roll back sprout setup after device add failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139433

Introduced by commit 2b82032 ("Btrfs: Seed device support") in v2.6.29-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f5166f53b60b4d1ee9957c0baccd3b09735001d4]
stable/6.12: [cad71cd6e45ca7268109d945c302cee9fb7c1de7]
stable/6.18: [3a660bffa0ea6151f01b76f8a4f55c842a7b3a9a]
stable/7.3: [98b03534b8f98ecac03dda2f366b70f8a845844a]

CVE-2026-139434: accel/amdxdna: Reject device heap BO when
dev_mem_size is not set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139434

Introduced by commit d76856b ("accel/amdxdna: Refactor GEM BO handling
and add helper APIs for address retrieval") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [3e32932d3626d0279f9b3531bd648f8c0a16cb08]
stable/7.3: [a837ade9bec1861a0491346fd2d463385e18df65]

CVE-2026-139435: block: unpin all pages of a bvec in bio_iov_iter_align_down()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139435

Introduced by commit 20a0e62 ("block: align the bio after building
it") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b91a661514f3a3ce5add42fc1f2eb17b61eacaca]
stable/7.3: [2bfdba4243ac5483619d871fee9a2b821f5c7231]

CVE-2026-139436: block: take i_rwsem for the splice read path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139436

Introduced by commit 3c20917 ("block/bdev: enable large folio support
for large logical block sizes") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5574b81c642e83d962732e86399020517f5f15af]
stable/6.18: [a47033754165f994cb60c5a328e11c1c92d13bb7]
stable/7.3: [c597b73f53b303c716ca54c71bd810ffc7aec163]

CVE-2026-139437: block: take i_rwsem for the direct I/O write fallback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139437

Introduced by commit 3c20917 ("block/bdev: enable large folio support
for large logical block sizes") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2fec4fd97cc3ce32283aac03b6882d3d36cbd4bb]
stable/6.18: [c67b378879e04c6f9dbd2a122300c525586c2f62]
stable/7.3: [ba3c9856f9851931388c38d3b57c6b95feefa062]

CVE-2026-139438: block: use iomap_dirty_folio for block devices

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139438

Introduced by commit 925c86a ("fs: add CONFIG_BUFFER_HEAD") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [be1e33eda3e6699e57ed3fe6e34078f115b4a1ec]
stable/6.12: [ee52ddbd70de6538262c29466a49a1f1b875aac5]
stable/6.18: [f2ee24d9e70b21d078273eac11a7b84aef7c3b78]
stable/6.6: [6d6239c59c38a1743abd835f97ba032dc1db943f]
stable/7.3: [2c163c18e8e2adf2f9ed865275ddcf50773e388a]

CVE-2026-139439: drm/rockchip: dw_hdmi_qp: Cancel pending HPD work on suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139439

Introduced by commit 128a9bf ("drm/rockchip: Add basic RK3588 HDMI
output support") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d0aa771a5308f6a6c83eeaa89351a472ae580c3]
stable/6.18: [d3cc8ebc0470d8348ebd45afd99e065b1552e2a7]
stable/7.3: [f9465dd05f70871300d1f1eba3d9dda0c7ab6e5c]

CVE-2026-139440: drm/rockchip: dw_hdmi_qp: Fix invalid drvdata access in PM ops

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139440

Introduced by commit 128a9bf ("drm/rockchip: Add basic RK3588 HDMI
output support") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b6e19848c9db535d81d6db85c7cc1324e6611791]
stable/6.18: [0259bf47f8f78297777c12f10e11c869fef51616]
stable/7.3: [3557e9c2b0047ef18841c19d4ea2cbc7699af834]

CVE-2026-139441: ACPI: PCI: pci_link: clear driver_data before free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139441

Introduced by commit db89b4f ("ACPI: catch calls of acpi_driver_data
on pointer of wrong type") in v2.6.28-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [691c33289b4d7a50b6fe1e03918bfbc21d4641c5]
stable/5.10: [9bd4c77662130b9d06fcd8141b4c793b71cbc31f]
stable/5.15: [d90cf89fe52b32b477e8fbb9f55828acdadc8436]
stable/6.1: [037798dd474ded72d0970cb2505f2c373ba9599a]
stable/6.12: [7a17f7012c79fffd5d9aee656e2284027608f743]
stable/6.18: [d541e42c50ea585e1fe6a9410f9c2ff22880a0ad]
stable/6.6: [0bbf2ded5d31eb2ce0d021da3ce556e38fa1d037]
stable/7.3: [7ac76e1c546fa933cd42761c084c382c9ae4fd2d]

CVE-2026-139442: ALSA: control_led: Fix deadlock between sysfs writes
and card disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139442

Introduced by commit a135dfb ("ALSA: led control - add sysfs kcontrol
LED marking layer") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [682d6bb5f783adea7fa2a5b05166bff01b338081]
stable/6.12: [3e1da5d7bef835477fc3d15d89893cebcc5c0eef]
stable/6.18: [c29206e976952edd82e266f6e49c2b0553f36d46]
stable/7.3: [be872c62298583595baa91506100af4a03013f8d]

CVE-2026-139443: net: devmem: check uid and netns in net_devmem_get_binding()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139443

Introduced by commit bd61848 ("net: devmem: Implement TX path") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3a82195416fd71fdd6cb4ff80f611ec28073be16]
stable/6.18: [2593dedca98f2fa981dabfb0f63c319f391f3f20]
stable/7.3: [7e3406ebfebe91956b94f113712287157323ee35]

CVE-2026-139444: bpf: Reject BTF ids with the same address in tracing_multi link

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139444

Introduced by commit aef4dfa ("bpf: Add
bpf_trampoline_multi_attach/detach functions")a in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [87bfa22937000db29a9a09ec826ab7227eaf9e8c]
stable/7.3: [6573d2f1de8a72bc2311ecf3a679d4c15e94748b]

CVE-2026-139445: RDMA/mlx5: Cancel software CQ notifications before teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139445

Introduced by commit 25361e0 ("IB/mlx5: Generate completions in
software") in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a0ab2bb269e7fd8523f87950b91a42a36c7f8f2a]
stable/5.15: [2eb0aae68b410b1f2178362e8ab216d95d7fd62f]
stable/6.1: [f8605fc56f0c45a91f7d1cbd273ca7b32e4c36d8]
stable/6.12: [6a3ee4072e9ca2ff956bfe64c19234f9140cb528]
stable/6.18: [0832b7d3e7ebd4b9bc0bfcbe32337d1cfbc6d623]
stable/6.6: [5b50136c93a4a04db1602f89d7533bb8c04ec5ed]
stable/7.3: [15be41287b4658b653a6f9e9695e9f3822556283]

CVE-2026-139446: RDMA/mlx5: Cancel deferred page-fault EQ work before teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139446

Introduced by commit d5d284b ("{net,IB}/mlx5: Move Page fault EQ and
ODP logic to RDMA") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aea64024ac37d29e99b82b315a56a9145dc0bc23]
stable/5.10: [ebf0b19e14baedd09269bed81de1ea44b3edb39d]
stable/5.15: [5645dcf482e67c8a158c8ad8c9374f73d4f0b73d]
stable/6.1: [837a26ec2ad6b582fbfe9d7194441708e8c71baf]
stable/6.12: [de584fb889f0e2ab71bae36406f75eca59801e5b]
stable/6.18: [dbe04feb969137abd97dda416bdd6b712824eaac]
stable/6.6: [a4a0df67a9363c9732c46fe1096026ac8531f5d2]
stable/7.3: [3069c6ebb7b0abe8cb91ecc262ceccb1bd526b09]

CVE-2026-139447: xhci: dbc: lock the minor IDR on registration failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139447

Introduced by commit e1ec140 ("xhci: dbgtty: use IDR to support
several dbc instances.") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [47f4e983b5de7616fb11d5f537fc9a605387d136]
stable/5.15: [22d26e097fedff1b0fd50e8a31a240c864c00e42]
stable/6.1: [5416385033e80146fb8448943ac6e69c5b4b0ddc]
stable/6.12: [fb342305bb990b9de7abd17c809a9cbda7340eef]
stable/6.18: [a438bbc58ff6f8cc7327d7ba2fe58c89dc3992b3]
stable/6.6: [f5bb1677f78ce41094e0d69d962d482efc6ce2d1]
stable/7.3: [575b718df8d6475bb0cb94cf7f5f1599c23c2235]

CVE-2026-139448: RDMA/core: Clear driver_udata before destroying
objects in rdma_core

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139448

Introduced by commit 6e0954b ("RDMA/uverbs: Allow drivers to create a
new HW object during rereg_mr") in v5.11-rc1.
Introduced by commit 0ac8903 ("RDMA/core: Allow the ioctl layer to
abort a fully created uobject") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d37e98844afea39a9614cac0de837701263c90f7]
stable/6.12: [9db91db448c23dea4764471ce305299f41f73f08]
stable/6.18: [9f3ec4b8c4fece57789f518a8fd299640cb24504]
stable/7.3: [a6f4d3fc198f8ba5fbffb3421b98c889968db7bc]

CVE-2026-139449: RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_rq

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139449

Introduced by commit 6a98d71 ("RDMA/rtrs: client: main functionality")
in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3255d6b83491574b115806ec958d8f6ca090fa9c]
stable/6.12: [e28debf4e95b49a1a8f965c5cadcc394d5ded464]
stable/6.18: [0f42d81c94332b4973f1f77ec3902eb08b9712f3]
stable/7.3: [d74fa007d9aa8d0aeb8063230d370364f3bd5f5e]

CVE-2026-139450: erofs: fix xattrs handling when metadata compression is used

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139450

Introduced by commit 4140913 ("erofs: implement metadata compression")
in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6b722cefbf83558af07586ca94cdb4b370d5a82d]
stable/6.18: [b2edc050fc202119dca082b987b257cb7277e1c1]
stable/7.3: [92bc0e5851fb7d575765b5100b0bab6b57357c75]

CVE-2026-139451: bpf, arm64: Fix racy plt target update in bpf_arch_text_poke()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139451

Introduced by commit 1dad391 ("bpf, arm64: use bpf_prog_pack for
memory management") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6335e6719fd323c345427b7cf2d5d17c28fdbc41]
stable/6.12: [fcb7a912873327eb621be0fc12dc147cd2c28d58]
stable/6.18: [f2e7723a7dcd14cbfdf3066c286943dcb2b82709]
stable/7.3: [cac68ace7b7c6bd695f31d614c2cd980d9287a2f]

CVE-2026-139452: ALSA: hda: Disable unsol event handling at error and
shutdown paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139452

Introduced by commit c3ec8ac ("ASoC: hdac_hda: fix memleak on module
unload") in v5.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a78c18bffc6e09016720681d791b799feb61783]
stable/6.18: [573fb0067e62c6d218d3f632555dc0313ffc0113]
stable/7.3: [f0c4e3f2a25b4a856f688b366b5964bc19d87ece]

CVE-2026-139453: ALSA: hda: Stop unsol events and jack polling before
codec unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139453

According to the .vulnerable file, this bug was introduced by commit
d8a766a in v4.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f3607b6952ca9a5638eeef4f301daa7933ce24b1]
stable/6.18: [d4e76b7b6f533462280cdfa9a3e5e2213ea42c42]
stable/7.3: [e651c7dea72ba4b2c90769022eaf9694d784739d]

CVE-2026-139454: cxl/port: Attach endpoints to a dport under the lock
that pins it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139454

Introduced by commit de516b4 ("cxl/port: Record dport in endpoint
references") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcda00c78d075340fe30cb6c980507fac711e7d1]
stable/6.18: [35939aa04c41e2674ce1728c26390a48cc80eb4e]
stable/7.3: [75a9f9da262c73a2d22bccbe13671aa6d2affa0c]

CVE-2026-139455: cxl/core: Hold the dport host lock across dport lookup and use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139455

Introduced by commit 733b57f ("cxl/pci: Early setup RCH dport
component registers from RCRB") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b72a03ebd9586d59992ecaa6ceed11ea96835734]
stable/7.3: [5224ef91eaf0f84cc323e7701d24a1e7748d106c]

CVE-2026-139456: bpf: Fix arg_track_xfer() for atomic stack spills and fills

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139456

Introduced by commit bf0c571 ("bpf: introduce forward arg-tracking
dataflow analysis") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [13cffb88318085117c988106d4f5e439646f3ba6]
stable/7.3: [8a13ded782dd40f15fea22b74c3fc5a4cc200503]

CVE-2026-139457: vfio/pci: Drain eventfd RCU callbacks on module exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139457

Introduced by commit 98693e0 ("vfio/pci: Use RCU for error/request
triggers to avoid circular locking") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [3b2e9b05011ee74543b6d17401bb02f1df3b93ff]
stable/6.12: [63b71ca01f3505202dd93f8e0fc9311d7bb9baae]
stable/6.18: [9f58f4ab6b77c6ad6d19e175074ab61fa113293b]
stable/7.3: [e3fe5c4a1becfb7b285a91a86cd690958a695111]

CVE-2026-139458: PCI/P2PDMA: Safely terminate ACS redirect lists

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139458

Introduced by commit 5291698 ("PCI/P2PDMA: Support peer-to-peer
memory") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa291d6429ebc1efb7fab011f643b842ae5f23f1]
stable/5.15: [41c7cf68cd710aa4b4a5822f7d1309b50acc3fbd]
stable/6.1: [652f617b7e9221b71f040fd4ca3e8232cc7f7d49]
stable/6.12: [7a3ae5d1b29126964f90ab85992ec928150c3caf]
stable/6.18: [d37de0056036e37172cc2a0c1e69ca5cef7a305c]
stable/6.6: [578dbf5e064597413741a840ce1b959bd4b44c9a]
stable/7.3: [885b16494808190ae725530e7f5cb8822c142736]

CVE-2026-139459: PCI/P2PDMA: Wait for RCU readers before freeing state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139459

Introduced by commit 372d6d1 ("PCI/P2PDMA: Refactor to separate core
P2P functionality from memory allocation") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1b82c6657e957f598b6e19e045e0bbd5cb370083]
stable/7.3: [210b39b5963cab9b6d78f1311f999a8de508df60]

CVE-2026-139460: PCI/P2PDMA: Do not tear down the allocate attribute
on registration failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139460

Introduced by commit 7e9c7ef ("PCI/P2PDMA: Allow userspace VMA
allocations through sysfs") in v6.2-rc1.
Introduced by commit f58ef9d ("PCI/P2PDMA: Separate the mmap() support
from the core logic") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [7c4d6505a1f8a1ebe8019b7f988ed494b696653b]
stable/6.12: [ea24957f8be21b0724fcb968b73860257b718b63]
stable/6.18: [4fea96c997265874cfa1788494f9ce2d413b6d92]
stable/7.3: [29a3a087228b372b9e7ebaf363550e4a1c95ba61]

CVE-2026-139461: dma-direct: Restore arch_dma_alloc() for the
DMA_ATTR_NO_KERNEL_MAPPING case

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139461

Introduced by commit 849face ("dma-direct: simplify the
DMA_ATTR_NO_KERNEL_MAPPING handling") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e3bc6b44c8853bcc7782eac122c5baf2d02f399]
stable/6.12: [ac033c450bf8e6efc9acf2c54b6cbfb0266cd34b]
stable/6.18: [34644966b0b48e476aa1fc629361e73eff6aeceb]
stable/7.3: [8cd4e521b74cad199c668e1fae0ef459b316c7c4]

CVE-2026-139462: wifi: cfg80211: reg: protect regdb pointer with RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139462

Introduced by commit 19d3577 ("cfg80211: Add API to allow querying
regdb for wmm_rule") in v4.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [298618f28bd3d1da677828354b504c12e2f375e4]
stable/6.1: [13fe8b1e3d91c446a23d14c3a04c293fc5f85ecc]
stable/6.12: [5812885153faab55aa30608c514c675aa2cf215e]
stable/6.18: [de1d695975b03e5cfaa70c17fb9bb9df0a94b258]
stable/6.6: [49504114816f49c0592380deb2ba5d3dcc5de1e7]
stable/7.3: [9863f60feffbcc450e6d239ce590deb7ef8c9c15]

CVE-2026-139463: wifi: mac80211: fix mbssid/rnr allocation in beacon data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139463

Introduced by commit 2b3171c ("mac80211: MBSSID beacon handling in AP
mode") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [baf0d4feed2f0fed8e045f948534a4bd43ae464e]
stable/6.12: [1960ae13d8bb7ecf1654fc4bb1365c14086bf96a]
stable/6.18: [c6531269fff2cc7106a04e0ee83555a0a111dfcb]
stable/6.6: [7e3eb73868d8080adc581a69acb2baa4b5fd5371]
stable/7.3: [0ceb4ca9378a153f11f45399fcfcd51b4bb52345]

CVE-2026-139464: wifi: mac80211: limit injected HT/VHT MCSes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139464

Introduced by commit dfdfc2b ("mac80211: Parse legacy and HT rate in
injected frames") in v4.6-rc1.
Introduced by commit 646e76b ("mac80211: parse VHT info in injected
frames") in v4.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22d8e38161c722fe6e7ffb2a4c7fadab0f111271]
stable/6.12: [845219abc2e3da6a378c5e19c861cfc59f11a21c]
stable/6.18: [2174704bdb0709c090ebae843b39069b604ee3d2]
stable/7.3: [4755b3876cba5ed62899daeec0320e2d787518eb]

CVE-2026-139465: wifi: mac80211: kill wake_txqs_tasklet on unregistration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139465

Introduced by commit 21a5d4c ("mac80211: add stop/start logic for
software TXQs") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ea4f50c3426aaaf3f4c118ee2c2876326ca5db5]
stable/5.10: [0d8ec0e30926fc1970e26a9a2030ffe4d4f1c8b6]
stable/5.15: [b333f6390d6d029d0fcaba188ede49c1087d63b9]
stable/6.1: [7314c41267aa6fbfd158dc03303f78ca341a8fa6]
stable/6.12: [242f5aa2164ab11fdf92f08e7c3f135d45d5e5e0]
stable/6.18: [a92ff513c16e7530a2153ee1d99b56e596bb9e1e]
stable/6.6: [1b6a45aa4eb9c6baf3e4b403d5691bba508bb1d9]
stable/7.3: [2116636b256c3b4b7c28fc32c21609a1bfc12ce6]

CVE-2026-139466: wifi: mac80211: mesh: use hlist_add_head_rcu()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139466

Introduced by commit b4c3fbe ("mac80211: Use linked list instead of
rhashtable walk for mesh tables") in v5.0-rc8.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [2ce8b78102e91c9d6536630cdef96491121c84d3]
stable/5.10: [9df7e88c20f6ad992a4c34c7d2ba96f67607c355]
stable/5.15: [a8aec3d669ccf54d0f91e5befa2936a47cec237c]
stable/6.1: [87277ce2d54abb3b9ea7a551fbb76108c27ef412]
stable/6.12: [1a71c645b82287378314d81805336c9baeb7a17a]
stable/6.18: [fb4533979c11ac252009db1a737afc0f30290f67]
stable/6.6: [e088596b0c07c21ba45a23b445feec9defad9d11]
stable/7.3: [b143cc08a3a3d63ff32fcd56141f776ae421abda]

CVE-2026-139467: wifi: ath6kl: don't take RTNL in del_virtual_intf

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139467

Introduced by commit bc52aab ("ath6kl: Protect
ath6kl_cfg80211_vif_cleanup using rtnl_locks") in v3.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [97aab70a03df478ffefcf890ed4be258c0240bcb]
stable/5.10: [eae94e0b73dc3696b1aa28a488578e466b6dd17f]
stable/5.15: [b7590cf030c0e0978a2a5d418145486dce28cbb7]
stable/6.1: [0c0c33e9da1251043d1be9cc1ec103660e6adc0c]
stable/6.12: [e1aebf8c5d2d3c0b35fc0c9c16885418c9664803]
stable/6.18: [a32ac355e91178ad405fb09f7c578f4bb402e41e]
stable/6.6: [1eea26e1d42174264e14d80f14c24fd957615e89]
stable/7.3: [c641c34d407d175969a7746831d57a2c74d4ab35]

CVE-2026-139468: ASoC: fsl_asrc_m2m: Fix bogus compress task pointer assignments

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139468

Introduced by commit 24a0171 ("ASoC: fsl_asrc_m2m: Add memory to
memory function") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [360e688f6d24ccd3e9485f57ad451ec1cecfb94c]
stable/6.18: [36e8f5d1d6c0b158f5586b463ba2b5780f85d2e8]
stable/7.3: [d45f342a6ab3fea173718e48d9ce00aef821b81d]

CVE-2026-139469: ALSA: line6: Fix potential OOB write in line6_capture_copy()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139469

Introduced by commit 1027f47 ("staging: line6: sync with upstream") in
v2.6.37-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d69798357b5d562bcda1af488cda3ead4d039f8f]
stable/5.10: [6f1216d93b10752ad20c063fb58edb985ec76582]
stable/5.15: [348da9d220aef28c29c9020ca83ebd1681057d38]
stable/6.1: [1e32d4def75332119648dcbcafc643549a8bf382]
stable/6.12: [e0945cffff241ac40187b4bbafeff3181f20a4e9]
stable/6.18: [42f7d4c17af33474d932edb02c8ef9f24c4fbde6]
stable/6.6: [2656b43dd1528834cd994d8f8fac63f027ff824d]
stable/7.3: [bfd741d059e156da3334467402662f42db01aef0]

CVE-2026-139470: ALSA: line6: Reject too small max packet sizes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139470

Introduced by commit 3450121 ("ALSA: line6: Fix write on zero-sized
buffer") in v5.2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [e2ef553dfe923959632e580bcad8583d922868ac]
stable/5.10: [44469fc0662f6124889be26f6a4a847365679b4e]
stable/5.15: [fb49fc6eabf827aac4667bd0602d745c5a11728b]
stable/6.1: [9fd1f9499691e5a2484147ccabbdd1dc1474956f]
stable/6.12: [3c22d5cb9f12598bb6c079a0dd0257d58703abb9]
stable/6.18: [fe3d2b198eab983e705cc6ffe367cd30673851bb]
stable/6.6: [579252a6f5448a89f1d1bd50dcecce819e7735a9]
stable/7.3: [4b343362d2a88ef23df9ab55d31375d88bcf43f0]

CVE-2026-139471: ALSA: caiaq: Fix races at MIDI URB and trigger accesses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139471

Introduced by commit f3f80a9 ("ALSA: caiaq - Fix Oops with MIDI") in
v2.6.29-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [52b1213e2a086f2828500ab9c8bac45b213429bb]
stable/6.1: [50e5f0dfcbb5f0baaedf36ea14916a914c974e70]
stable/6.12: [c340c1f4a8ba20e8071b0b78e66a1c50da050ae9]
stable/6.18: [f14ae30f09978fabfb79773fed24e1360e986d2b]
stable/6.6: [939dee7c52c9d28fffc96c23d37f8b31302b2df2]
stable/7.3: [cfb03afbb711b9a0e68c7c483120e043870da664]

CVE-2026-139472: bng_en: pad short frames before sampling nr_frags

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139472

Introduced by commit bd5ad9c ("bng_en: Add TX support") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [056d046bf530d44bff5ce13a0addbc50c14ac95f]
stable/7.3: [b06498e826889f109dfbe681122e8b993ff4a6c2]

CVE-2026-139473: nilfs2: reject non-regular inodes in dsync recovery

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139473

Introduced by commit 0f3e1c7 ("nilfs2: recovery functions") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ef2ccb1554df254eb4066171ce93e6d5fb1af2e3]
stable/5.10: [b3a8ac3702513eec801e05a5c38b0a2c010f2dea]
stable/5.15: [5dc45e0b97f929dff0775168b6d922fca5bdaa6c]
stable/6.1: [116cbc35936dd8cbcc41e31727495e1d478e8078]
stable/6.12: [6865d962e88aaaecd95c8657cbdb0a0b04f193ad]
stable/6.18: [2675fef9b313902fd9b9793aa4527c5ab7300237]
stable/6.6: [e6ace321042683d89ab3c9a74441c0e4d33839f5]
stable/7.3: [1c68f5db93328fb956ae77df5bc9deb219f0186d]

CVE-2026-139474: ASoC: mediatek: Don't keep a freed topology name in
the static card

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139474

Introduced by commit ec4489c ("ASoC: soc-card: add
snd_soc_card_set_topology_name()") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50c5d7f3a9b4d2a2baca40657e46a3508cdac2d1]
stable/7.3: [bf389db13cf825a50767cc1110034d15e55ec061]

CVE-2026-139475: crypto: caam/qi,qi2 - set plain_keylen for skcipher descriptors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139475

Introduced by commit 66b9a09 ("crypto: caam - Add support of paes
algorithm") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b566ebd52eeb661337ef5f52a000528af59479df]
stable/7.3: [e8752a2eb736342313b49d4e759a2bdc00fc3a6c]

CVE-2026-139476: ALSA: hda: Don't free card at probe error in
vga_switcheroo handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139476

Introduced by commit 3917330 ("ALSA: hda: Free card instance properly
at probe errors") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [7e1ad3c55baa80399f1727dfd2303fa4d1558d9a]
stable/6.12: [78ad572331d84e9cba816e1feda1b177bc3cbfa4]
stable/6.18: [4acca8f8fb5bd836081c1dcc710daaaf3caab0f5]
stable/7.3: [9634a8b99b2651b9708f3137820d1c7beb3edba1]

CVE-2026-139477: ALSA: info: Fix memory leak at card removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139477

Introduced by commit c7a6065 ("ALSA: info: Fix potential deadlock at
disconnection") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/5.10 stable/5.15
stable/6.1 stable/6.6

Fixed status
mainline: [a3e8eec7692eac706ba0934fa18453e46acd1a08]
stable/6.1: [8e2a01649b529b4baa90c38af621f2ecf381860c]
stable/6.12: [d4b27352e4e1f764535ecce3bed36fa0f3b4e446]
stable/6.18: [cc045f5e432e7c647737f2fa1c95b296ed070b4e]
stable/6.6: [4b5567888516594bf2595ddd927a7bf664eb2cc1]
stable/7.3: [94b93c64b5ef07af6aca8efac7ada1a94cfcad5c]

CVE-2026-139478: ALSA: core: Add missing barriers for power_ref vs
card->shutdown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139478

Introduced by commit e94fdbd ("ALSA: control: Track in-flight control
read/write/tlv accesses") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a6913835735469751f56473f5212eb291a4805e7]
stable/6.1: [e5e75bdff6b152b5c9c5f749ab0c9d54d1c2eb53]
stable/6.12: [4d94838df883a4719b977ad77ff975b1279ebb91]
stable/6.18: [01e055fb891fc8520763fa87d8d07e04efedabb8]
stable/6.6: [cc27f8fcf2189471008f427df50a2023e874326f]
stable/7.3: [08f87d507bbc59e099ac3620c4c73109b9e2b0dc]

CVE-2026-139479: ALSA: hda: Fix potential UAF for gating jack

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139479

Introduced by commit 0619ba8 ("ALSA: hda - Allow jack state to depend
on another jack") in v3.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [27cee4141c8de82cf051104ca830c3a209816033]
stable/5.10: [2005252e42823e4a8406536a1d56684d3ad01ce4]
stable/5.15: [8bd1b427cdd50ddf20347dd5cd8bd4c17851af05]
stable/6.1: [efcf3ea7648f2b2ffc2bdd1fabcc3ef7d5992d38]
stable/6.12: [b4455b69ed192d17bf7b2c2fd18f92831760d80a]
stable/6.18: [fd8b909039d7646ff63b455deaa35051fb4418ae]
stable/6.6: [1ccbd9f6eda1884746d205f19477d351fecc8f0f]
stable/7.3: [ef68bd82e1aa9820ade5a897bd78b569483cbfd5]

CVE-2026-139480: wifi: mm81x: validate YAPS receive framing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139480

Introduced by commit b1906ce ("wifi: mm81x: add mm81x Wi-Fi HaLow
driver") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7e6689cbbf9e6040e4ce38656a126459aa994f68]
stable/7.3: [40bd161aa1544c6273fa46dc00271caf237e6141]

CVE-2026-139481: net: stmmac: fix TX coalesce race and div-by-zero in
XDP/legacy path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139481

Introduced by commit db2f284 ("net: stmmac: add per-queue TX & RX
coalesce ethtool support") in v5.13-rc1.
Introduced by commit be8b38a ("net: stmmac: Add support for XDP_TX
action") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [237782c3d416b392a12642f32959e9d3c94e0c26]
stable/6.12: [99ac3094408f0ce02b795b81d32ece443e204611]
stable/6.18: [adb6aba011b9ae7eda1fb4da55a51e82f9116382]
stable/7.3: [c41e18d2d7576294985f526b366fab6dad7f4660]

CVE-2026-139482: fs/ntfs3: check return values in indx_delete_entry()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139482

Introduced by commit 82cae26 ("fs/ntfs3: Add initialization of super
block") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [131f7d7abf0f10edc6ea6b032f8a3908bdb13ce8]
stable/6.12: [49d8d1dae9673515e8430aa2567e4460045e9362]
stable/6.18: [481b2bacf375df8a7104670adcb40bdbd7d013d0]
stable/7.3: [349bca68c6070e17dc16bdff59e2318a5d37509a]

CVE-2026-139483: wifi: mt76: keep beacons from queueing the scan work
during an abort

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139483

Introduced by commit 360552c ("wifi: mt76: support upgrading passive
scans to active") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [49701802948aadc573d84840853e04c9f1cf6777]
stable/7.3: [096e2e2964b519420b0c93f67c7e603f8635f8cc]

CVE-2026-139484: wifi: mt76: mt7996: refuse scan and ROC until the
hardware restart is done

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139484

Introduced by commit c56d6ed ("wifi: mt76: mt7996: use emulated
hardware scan support") in v6.14-rc1.
Introduced by commit 69d54ce ("wifi: mt76: mt7996: switch to single
multi-radio wiphy") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3807d0bfeef650d2b3b567e36d218b4cb3e31d4b]
stable/6.18: [f282bc8d938ba12b9c93f99662761de2fdb19828]
stable/7.3: [4968d64f25b00ae85ff5037088dfa8c8a1c38664]

CVE-2026-139485: wifi: mt76: mt7996: disable the RX NAPIs before the DMA cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139485

Introduced by commit 98686cd ("wifi: mt76: mt7996: add driver for
MediaTek Wi-Fi 7 (802.11be) devices") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a5a3843178c61d99d939b231318692d08fff79b]
stable/6.12: [5a1f0b14b5848fdb98f5247e136b856949a19ca9]
stable/6.18: [2444e9827eeda37d9adbe169478fcbf131ab12b9]
stable/7.3: [f70275b7e45de9cf21e4de87e8405057ed6bcca9]

CVE-2026-139486: wifi: mt76: mt7996: add the station BMC entry as new
once per BSSID

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139486

Introduced by commit 0881370 ("wifi: mt76: mt7996: Destroy vif active
links in mt7996_remove_interface()") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [854c8d4358272ad1204e9436996dec264fe334b1]
stable/7.3: [76216f2a4299b177f497a0f7265abf926fc64787]

CVE-2026-139487: wifi: mt76: mt7996: keep a returning link when adding
station links fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139487

Introduced by commit e8c819d ("wifi: mt76: mt7996: Destroy active sta
links in mt7996_mac_sta_remove()") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6541956cadc484eeed719e7a8e9e7d27e5900289]
stable/7.3: [1001d260e2773ce7ce4d148d8aac34070fe4ef7c]

CVE-2026-139488: wifi: mt76: mt7996: do not reuse the deflink of a
removed station link

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139488

Introduced by commit e8c819d ("wifi: mt76: mt7996: Destroy active sta
links in mt7996_mac_sta_remove()") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [51773d5196a0b85884ad245aa788370c4c8ac58d]
stable/7.3: [c60af436ffb7b77226cfaa7cdb38282c2895ea03]

CVE-2026-139489: wifi: mt76: mt7996: clear all link wcid entries in
sta_pre_rcu_remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139489

Introduced by commit dd82a9e ("wifi: mt76: mt7996: Rely on
mt7996_sta_link in sta_add/sta_remove callbacks") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a53699a3d482a980efb016469b99ffac172280af]
stable/6.18: [16356aa0cfbd2d8e2b126242bbc5b23a18769ba8]
stable/7.3: [891d1ee5a602fc6cf819842a21ef01db34f2fc06]

CVE-2026-139490: wifi: mt76: mt7996: upload only the keys of the link
being set up

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139490

Introduced by commit eddc728 ("wifi: mt76: mt7996: fix key add/remove
imbalance") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2ec14ab42dfd195976bd834fecbcea00ae7da600]
stable/6.18: [2c92a8598c76afaec4aeb50de7144e28b714b431]
stable/7.3: [a27f261f035480f99b9dc39659b8892498d07a21]

CVE-2026-139491: wifi: mt76: mt7996: guard station-only MLO TX handling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139491

Introduced by commit 7ef0c7a ("wifi: mt76: mt7996: Implement MLD
address translation for EAPOL") in v6.18-rc1.
Introduced by commit 85cd553 ("wifi: mt76: mt7996: use correct link_id
when filling TXD and TXP") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [fb03c4204498f300ffa3324f2e90df5742a2984d]
stable/6.18: [b47fe122a44e279e6e83694619d0d44c68a5b5de]
stable/7.3: [abdeec45c282d9173555dccd953b60a82c9f6a49]

CVE-2026-139492: wifi: mt76: mt7615: validate MCU response lengths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139492

Introduced by commit 0e6a29e ("mt76: mt7615: add support to read
temperature from mcu") in v5.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [356735fc612ea54062eb741ea15fa4ff7df4fc36]
stable/6.1: [35ad908f95cd3d28ab13274a7ebdeff30a91933e]
stable/6.12: [6c6ed1b3f103520819dcf2bf60f67ad7c3bb9e91]
stable/6.18: [460f4038b774b41fd731341d7399f012c4ca313b]
stable/6.6: [99da6147dcb3dedda3e66856b5cfc0f653f3310f]
stable/7.3: [548ada8134683d8331dbb61c708a101830e1b1a5]

CVE-2026-139493: wifi: mt76: fix wcid->pktid corruption in mt76_wcid_cleanup()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139493

Introduced by commit bd1e3e7 ("mt76: introduce packet_id idr") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [158c1145fe7ddd82914011a00de7cc3262616b16]
stable/6.12: [4fb0a25ac84d15d20588d110faf9511e78626da8]
stable/6.18: [4e5917e0ee83756868b9c0747c91e5ad0ee2177e]
stable/6.6: [881063c29779c737b0249748a9ea9453d233a353]
stable/7.3: [f2bdff69bd8dc8b85a5d79f41f37fc9b95b66943]

CVE-2026-139494: wifi: mt76: mt7915: fix thermal zone use-after-free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139494

Introduced by commit 313f1a2 ("wifi: mt76: mt7915: add thermal zone
device registration") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9be6ee96184c3f1219f2ab023345d22268e06833]
stable/7.3: [7166085c464022720d04bb4bd769de5fdb2faa44]

CVE-2026-139495: wifi: mt76: usb: fix source overread in mt76u_copy

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139495

Introduced by commit 9446248 ("mt76: speed up usb bulk copy") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d435130cdd064b901d8ce5ada0322298e6a86a49]
stable/5.10: [0751f54118d27ef82f308bde608b6975af921bac]
stable/5.15: [a4d79139d6908a844162790a55a4faa34edfa057]
stable/6.1: [7bdbf6e143291f76e8495ef852a873aabe5e7e95]
stable/6.12: [5d4f0120300f99da643dbf93d06485ec94436ea4]
stable/6.18: [eacaa36f00d82734ac7ce901a619b30cc4288496]
stable/6.6: [f9fe8710c2d1f051f1901cfc299880b4e031720e]
stable/7.3: [bab0f5345030aec04b5410488dec49d139af1b85]

CVE-2026-139496: wifi: mt76: mt792x: defer the MCU shutdown past
unregister on USB

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139496

Introduced by commit 7910bd5 ("wifi: mt76: mt792x: quiesce USB paths
on disconnect") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3c334603f0ecd0ce3db05c068ba775e6e37b7c72]
stable/7.3: [360c78349e76f84c704478279a4535415df9e4d7]

CVE-2026-139497: wifi: mt76: fix wcid teardown ordering in mt76_reset_device()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139497

Introduced by commit 065c79d ("wifi: mt76: mt7915: fix list corruption
after hardware restart") in v6.17-rc5.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [5cebbd7a87df834efe002c8e54211e6adc99703a]
stable/6.12: [ccc0d9b2594551c8b4db3c4a862820146327db0d]
stable/6.18: [043b145a5a18d47080334d2ed7fca8a1da2535a8]
stable/6.6: [caa6cabdc6058db7e0153b74bc9184f26797634a]
stable/7.3: [31302510436cf903fe32e28bb833b3ce1774e4bd]

CVE-2026-139498: wifi: mt76: mt7925: fix lock inversion between
dev->mutex and iflist_mtx

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139498

Introduced by commit c948b5d ("wifi: mt76: mt7925: add Mediatek Wi-Fi7
driver for mt7925 chips") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3208623121309a42f878364aff3c770f597d6a70]
stable/6.12: [c27782e4335cdd75c08cff73fa3d91c3a53ca219]
stable/6.18: [4321102c03b5b8e1a5eced787dee527a845b31b2]
stable/7.3: [b81aee259e5397393500e48dcf593216414b8271]

CVE-2026-139499: wifi: mt76: mt7996: bound RRO session id before
indexing addr_elem[]

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139499

Introduced by commit a09d2f9 ("wifi: mt76: Convert mt76_wed_rro_ind to
LE") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ec0889c74734131c6526493bd3134eea7de25bf8]
stable/6.18: [9e26849be10561666e5756b30adadd44d03c8a8f]
stable/7.3: [65373f0c62d4e7442f0e9177c5347653edf0db40]

CVE-2026-139500: wifi: mt76: mt7996: validate firmware event lengths
before parsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139500

Introduced by commit adde3ee ("wifi: mt76: mt7996: Add mcu commands
for getting sta tx statistic") in v6.7-rc1.
Introduced by commit 98686cd ("wifi: mt76: mt7996: add driver for
MediaTek Wi-Fi 7 (802.11be) devices") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [c88f880c6430948492a4eee00d90e48fa800febf]
stable/6.12: [fe876e130d628c64638b21330d606b15abc5dee8]
stable/6.18: [e42b85ccd95ab689a5a76052e2d7348cc8889663]
stable/6.6: [e94ef03f2adfe85cda4ef919652f1b8e5260eb53]
stable/7.3: [f75a46ed29a4b63bba5a3457fcdebd1ba0a46fd2]

CVE-2026-139501: wifi: mt76: mt7915: check default EEPROM firmware
size before copying

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139501

Introduced by commit beed8be ("mt76: mt7915: add mt7916 calibrated
data support") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bce4aef211b3941af9ca297162406fc84f22ed5d]
stable/6.1: [55d046324a6405b456dc3624d9516f2c6d71136b]
stable/6.12: [826adf3d03219eaf8f319fa4d03914ba1b5ed890]
stable/6.18: [b000b3ef7d326ee94f32c42931bbac2184d8e962]
stable/6.6: [d0a65c54d4f42563620c99f024471f410471c106]
stable/7.3: [96070483173399c9d7e7f2244d399576157d5bfd]

CVE-2026-139502: wifi: mt76: check the owner of a remain-on-channel request

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139502

Introduced by commit a8f424c ("wifi: mt76: add multi-radio
remain_on_channel functions") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d6173b8b36e5cefc7cce34c31a0cc63fb3bd77f4]
stable/6.18: [991a458d9848d33f814abbe0f6e85ac925c4c895]
stable/7.3: [29035e4450d7d2f6bfec428d0e548baaef40b6a5]

CVE-2026-139503: PCI/AER: Fix struct pci_dev reference leak in
aer_process_err_devices()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139503

Introduced by commit 60271ab ("PCI/AER: Take reference on error
devices") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [e86ac10110d00e6c3801f38bde1863951315222b]
stable/5.10: [0f3e35695ac37ca2bee7f5667e7e25d0162c52cc]
stable/5.15: [c760b60115731964ed4194230c48b28494b28d46]
stable/6.1: [9f17ba6c5cac3435796f484d9b469d77c32e69c3]
stable/6.12: [d4ab82ee6c7cc9dac2015b0ed3860c42b0293e87]
stable/6.18: [34c314689c5e4b9f5b4f0f954098143d5785b085]
stable/6.6: [98e8a9f2963cfb490d9168196d4df1d32018ea82]
stable/7.3: [f46caad2cbb5c168e474764a27244facf148251c]

CVE-2026-139504: wifi: mm81x: check bytes_remaining before reading delimiter

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139504

Introduced by commit b1906ce ("wifi: mm81x: add mm81x Wi-Fi HaLow
driver") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [54a54c06868d0c2beb9ec3e2ffda0f6cb33d5c8e]
stable/7.3: [0f3c6b1b62f3ba755b7b4f5b03335eb91d144f29]

CVE-2026-139505: wifi: mm81x: validate n_channels in disabled channels response

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139505

Introduced by commit b1906ce ("wifi: mm81x: add mm81x Wi-Fi HaLow
driver") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad130fe516914076f3fb11940b1bf9181de04425]
stable/7.3: [956574857864824a571e682c25706748e1a8ee4f]

CVE-2026-139506: ocfs2: reject inconsistent xattr bucket during defrag

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139506

Introduced by commit 0122559 ("ocfs2: Enable xattr set in index
btree") in v2.6.28-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bd40b997f04542869afeabe94f2cf1a016fc9bfa]
stable/5.10: [63081155c69087310192c722b67c2cb16d0fe078]
stable/5.15: [e4f3d9d11e5492a610192199644de4874b816dbd]
stable/6.1: [bfe9f0d1221d5b60e1eee15cf37195b4d6f01d4c]
stable/6.12: [ee8f1d6ae1e52f55302ab94ba4fa447fdfb3b966]
stable/6.18: [f171a81a29c510d617585be3eed04f05c71a141d]
stable/6.6: [abb6d65435990a9ba68f19ca9f66fc84d6f96c18]
stable/7.3: [2e6afa1a19213848be34c61ed8d88342c831c406]

CVE-2026-139507: ocfs2: allow xattr bucket entries to span multiple blocks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139507

Introduced by commit 2cf82b4 ("ocfs2: validate external xattr entries
when reading metadata") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [78cce2082d22d3c56bd3a6146ef0dcf7cd661a33]
stable/6.12: [a0ab8943a115e5806d64fc81af0b939dbf2575e6]
stable/6.6: [13745a6cc1f82f88365fb06a5590eba35e79cfab]
stable/7.3: [4b0adafbb676900ffa674306c4325ee7f4837f2f]

CVE-2026-139508: ocfs2: defer suballocator block group reclaim to workqueue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139508

Introduced by commit 4a54331 ("ocfs2: give ocfs2 the ability to
reclaim suballocator free bg") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4cc0016f8ead77c823f2d55f4e0a0e61dd924b3]
stable/7.3: [18098fed5b27427568087dc17a88d3295492bfb7]

CVE-2026-139509: sched_ext: Clear a sub-scheduler's caps before ops.sub_detach()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139509

Introduced by commit 86094b9 ("sched_ext: Add per-shard cap delegation
for sub-schedulers") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a546831dff38b624240a90a6ff6d2b43d9226d51]
stable/7.3: [1cf9cc90a5b86b3e9df9832015e7d514480cf78a]

CVE-2026-139510: nilfs2: fix link count underflow when removing
corrupted directory

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139510

Introduced by commit d250065 ("nilfs2: pathname operations") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [814f5a53b4724798795b15690ff3d1c1d9ac1eb6]
stable/5.10: [719e0bfa146c6dded44f10a9c1c53890b658cfe2]
stable/5.15: [6f7a95bd8c5a702737740feb8f1b50d1c4ea1062]
stable/6.1: [6665347d26bf851df6793f4f3f9a7cc72a636917]
stable/6.12: [1224daa73cc19b6b9bc9f241af30bc9998063a3e]
stable/6.18: [e6f6d475f5d8750bea7e8ab4e945654bc92283bd]
stable/6.6: [5f391ea18c845d2989e6c63de7a9585271f23566]
stable/7.3: [1cd9c49962aa6b977b0f8e90b626a47534e8ec0d]

CVE-2026-139511: efi/libstub: Fix error unwind freeing fdt in
allocate_new_fdt_and_exit_boot()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139511

Introduced by commit 4fc8e73 ("efi: libstub: remove DT dependency from
generic stub") in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d83fe67339f2032d8facf0fe8a047a4c5d15394f]
stable/6.1: [3b908dc1b8e6070a43bb55b7c4529f0ed2b0ebb2]
stable/6.12: [3546c80c4b6fcd424044b2d61809dab300e10725]
stable/6.18: [8abcdae30b22c961e8217b487fb32964b1a070be]
stable/6.6: [0bb9a789c1736586e156b4eeefa20c3564cf4fdd]
stable/7.3: [d003acbf52efa21803321d65be9996877cac6d99]

CVE-2026-139512: net: psp: require an established connection for
association setup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139512

Introduced by commit 6b46ca2 ("net: psp: add socket security
association code") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86a19284425fb0c420e1702f8d0de891279df6b7]
stable/6.18: [1d5073d45d846dad26b6b8035d8a2e997d8e1d59]
stable/7.3: [f84e20af7d01a7f29586cf3ddff92d275615e637]

CVE-2026-139513: ipv4: reserve one IP ID per segment for UDP GSO packets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139513

Introduced by commit bec1f6f ("udp: generate gso with UDP_SEGMENT") in
v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [852c08d6a99149dc71c51cea125b5083f555237e]
stable/6.12: [f5af710028e52b9b2b85b2fd3baebaa861ae9af3]
stable/6.18: [cbb761da1cf92677872536a13fbe206e18f909c7]
stable/6.6: [ead315a34b00c336119972a4a656563479ad8c92]
stable/7.3: [d5852b716d1bd55ecd523c24f972bc2c3b1d95b9]

CVE-2026-139514: dmaengine: ste_dma40: Fix memcpy channel parsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139514

Introduced by commit a7dacb6 ("dmaengine: ste_dma40: Allow memcpy
channels to be configured from DT") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f2baf04a695de4f952513cb00ccf0338c6db2e00]
stable/6.12: [43ad2d1a301caf187aa3cdf443f05f57fc719a65]
stable/6.18: [c5cd415a0bb86587c2e34bbe203d2cc33150a0ad]
stable/6.6: [d23c160c9d42e7a0665519fadf75dc4a6e54abe6]
stable/7.3: [8a68c0d3112b551dafe822fe384b0ac1881ee35a]

CVE-2026-139515: dmaengine: ste_dma40: Init hardware before registration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139515

Introduced by commit 8d318a5 ("DMAENGINE: Support for ST-Ericssons
DMA40 block v3") in v2.6.35-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ffd583a734dc4bdafb9e18d9aa48b6efafd1a628]
stable/6.12: [014d760d97b783fef611687967d426aed1195181]
stable/6.18: [cfb611e6689216cbb2f0bc0eb3574d043936dd81]
stable/7.3: [1d740ca0378406ded93898b39138f36d51647d3c]

CVE-2026-139516: wifi: ath12k: Reserve space for a string terminator

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139516

Introduced by commit 8c7a503 ("wifi: ath12k: Fix buffer overflow in
debugfs") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [13b15eabe2c541b80406166964cdc8ccb5e9c32a]
stable/6.12: [823ebb7e6f808af32121babc447b6996b9982e0d]
stable/6.18: [c73014148f3e30c03ba1c6012fe8bca55b41bdfa]
stable/7.3: [962306ab3a2c21a60d3c72641f9deaf9222619a7]

CVE-2026-139517: floppy: unregister platform device on add_disk failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139517

Introduced by commit 895a9b3 ("Revert "floppy: fix reference leak on
platform_device_register() failure"") in v7.1-rc1.
Introduced by commit 47d34aa ("floppy: add error handling support for
add_disk()") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f1e72d80ad4ac5ff3573796d07bd1a1e74909f94]
stable/6.1: [047f4071139458b7f8640762308b2512bcfe2939]
stable/6.12: [bb4e404e8fb75c159a2689573c307ca273986ab4]
stable/6.18: [e4767be464f2e48bdbe8e6b851e1f6553d4eafe5]
stable/6.6: [79b4b5b71dc695b6ada8be2260b768f9e64e83a6]
stable/7.3: [5033a6b4d3e2432e073579ddf799621e170a8460]

CVE-2026-139518: floppy: avoid NULL deref in reset_interrupt when cont
is cleared

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139518

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c82781039c03a3e47b70d3259f336adbb9d2692]
stable/5.10: [62a9afb7d24e9e435d755d69499d8c5a0c1be622]
stable/5.15: [2fa35434a093d4c17768da07d90d3f8421ced7ba]
stable/6.1: [e79a2bb6c4a80eed38572d67e46e60bbb22cd3cd]
stable/6.12: [57d79fea8480f6ab37907d109048b909a93e6b8a]
stable/6.18: [16478bcb833ad0b71c4036c17ef0b1dfab3b4787]
stable/6.6: [bb991f72fe83c0be2d6a86c0299d4e8af3b61290]
stable/7.3: [25eb801eae91bc772d34fdc9386659c5ffd23a98]

CVE-2026-139519: dlm: validate node weights before building member array

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139519

Introduced by commit e7fd417 ("[DLM] The core of the DLM for
GFS2/CLVM") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7f662eb1807ed732ac7d5e119753c8185f241bb8]
stable/6.12: [073b3af9b8f5a98054d1607d25fcb5a29bbe61c1]
stable/6.18: [fa7894deb868a21530f19094b31cfb45d684b49f]
stable/7.3: [cd601163736041f8aa5160463796ace841509c3e]

CVE-2026-139520: wifi: nxpwifi: validate variable IE lengths in beacon parser

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139520

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [52c9568fa2eda80d02842961e7ba01e07eb01883]
stable/7.3: [8531d24a6f886b78e2dcf93d3060c6436c04cc62]

CVE-2026-139521: NFS: filelayout: calculate dense stripe width in 64 bits

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139521

Introduced by commit cfe7f41 ("NFSv4.1: filelayout i/o helpers") in v2.6.39-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ba13ef0e3ad033d3ddbaeb740b12d135a88363d]
stable/5.10: [2023ecd92fc3c594a6677fd72be8c1a843b67781]
stable/5.15: [23f2d1abde4d905edfaecc85fa03a117d5c74719]
stable/6.1: [6c00e4a99060a04132e3dd26a8aaf52b332b6cdf]
stable/6.12: [3823b7bf79a9955a9e1c66b856e455e46df2c83f]
stable/6.18: [f816bfe5cf8ffbc4953b2050207053ea8a3125a6]
stable/6.6: [f73e551d4023f1018669a879ab365153b497a375]
stable/7.3: [4e33aa616a4d15372302dc71069383aa81d92ba8]

CVE-2026-139522: dmaengine: plx_dma: fix NULL pointer deref in plx_dma_isr()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139522

Introduced by commit c2dbcaa ("dmaengine: plx-dma: Implement hardware
initialization and cleanup") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f3017892457d8bb664ea4b912910dc254e2dd825]
stable/5.10: [8f5d192b5502f5170fa438c277f9b3dda30bf008]
stable/5.15: [a0cdbfbadb190f44d38a5b24b2c6a63e625cda7a]
stable/6.1: [3e69e53abe0487933f9705eae68a0be7f06f8bac]
stable/6.12: [12f8d67b82b015e5f63eb53fcfb99c54febd55c6]
stable/6.18: [7f1099ff0b6ffbdcd4294bc958cdf03ce4d277ca]
stable/6.6: [5ce0e7125e909b108b317691a3b6b35caf30e51d]
stable/7.3: [95f4c5ab319a41528ee9c57036d811f0dffb94df]

CVE-2026-139523: dmaengine: ioat: disable relaxed ordering before
registering the device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139523

Introduced by commit 511deae ("dmaengine: ioatdma: disable relaxed
ordering for ioatdma") in v4.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10d34fbca6e09a6a18d64fa3ebaa3db9f27fc1a6]
stable/5.10: [8ff75cb311d89abc59260bec3613461daf4ebafc]
stable/5.15: [ccb9c820f4207f5a4f90a4d04ef5e611df140feb]
stable/6.1: [d80ecd990536a6f81aac47c9a0178747a8431831]
stable/6.12: [24cb61494c6ca785b9cad421893033618a63e34d]
stable/6.18: [e0931234bfa6bd1a468850649edf94453b397f3a]
stable/6.6: [60c88a0a5b1be8769933f78b08767cbba3609ece]
stable/7.3: [cef75a63b5dc55bf914bae96ea9590c56a5a7dcb]

CVE-2026-139524: dmaengine: switchtec-dma: fix channel leak on
registration failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139524

Introduced by commit 30eba9d ("dmaengine: switchtec-dma: Implement
hardware initialization and cleanup") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd39726ab7096840cc9c9dea6dfba23834fc81f0]
stable/7.3: [01b4ef445a756b265f47768ddaf1f33db3990f88]

CVE-2026-139525: dmaengine: switchtec-dma: fix resource leak in
alloc_chan_resources

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139525

Introduced by commit 30eba9d ("dmaengine: switchtec-dma: Implement
hardware initialization and cleanup") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1188942d6160b9f799af297bdb5d7812cd7fde6d]
stable/7.3: [40c59812a3193d01fc52be22f86eb485f37a27de]

CVE-2026-139526: dmaengine: switchtec-dma: fix double-free in
switchtec_dma_free_desc()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139526

Introduced by commit 30eba9d ("dmaengine: switchtec-dma: Implement
hardware initialization and cleanup") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bdfd76514bd11301f4e67d150485ab696c26d83d]
stable/7.3: [8cba9a0fb162748b6d5c73628d1713a2f895c972]

CVE-2026-139527: drm/msm/a5xx: don't read the GPMU registers on GPUs
without a GPMU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139527

Introduced by commit e20c928 ("drm/msm/adreno: Add support for Adreno
510 GPU") in v5.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [77e3ffcf69065c4ce92c725540e0b4db14f43ad7]
stable/6.12: [dd1252b51086e917421ddb4f7d1a6def8d256e40]
stable/6.18: [922c1cb1af60c27049f3c064d857f285e25c0f5f]
stable/7.3: [20f4f677801cc8f16093442a183881b8385d1bb9]

CVE-2026-139528: wifi: carl9170: NUL terminate string in debugfs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139528

Introduced by commit 00c4da2 ("carl9170: firmware parser and debugfs
code") in v2.6.37-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ece30e1daf6a9c95d6f9d0518534a0b9c8c7fd42]
stable/5.10: [337906117a0dc5af469d94f9c8a0ee7ac4dcfd86]
stable/5.15: [2e7dd4aa94db6043e309acbd4587dbe2ee11d21c]
stable/6.1: [c52d27ed82d8b897cd9d98f855642a9e6308c273]
stable/6.12: [341993ab55f031aba1a404561b725bffc0882116]
stable/6.18: [3bf2b59d4f82ec4d0d6ce2012062be8d1fb1c000]
stable/6.6: [289894a1eb2ee38de04df42fdcf4a8cb97ad3b8d]
stable/7.3: [178998a6cf135fb527e6962f00b0bdc28e51e299]

CVE-2026-139529: wifi: b43legacy: debugfs: NUL terminate string in debugfs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139529

Introduced by commit 75388ac ("[B43LEGACY]: add mac80211-based driver
for legacy BCM43xx devices") in v2.6.24-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f94595252b318a9ae3c01d78b3bcd33b01b1c082]
stable/5.10: [0d2ecaf812728aca3089d7336784b78c7b4671b3]
stable/5.15: [9c26bedd970cf3d294800ae6424b1c7939af5bef]
stable/6.1: [30b91bf35e778ca67eb48896c5bbff49f5049156]
stable/6.12: [0379e46c596e53b001f9b46e2e80e414bea6e5b4]
stable/6.18: [b172ff1d4645acb3d9f8a12b1c3a87a7634a1fcd]
stable/6.6: [23ab124f0b643c379e36554c3fabb15f1e8b123a]
stable/7.3: [020f8fd259e24a0d4a67cf185132ce4619819091]

CVE-2026-139530: wifi: b43: don't pass unterminated string to sscanf()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139530

Introduced by commit 75388ac ("[B43LEGACY]: add mac80211-based driver
for legacy BCM43xx devices") in v2.6.24-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b6cb072f9249e2cdb7c32be2b8069774c7e01e6]
stable/5.10: [121dea9a571365a450821c8da2c483f3d4b37e37]
stable/5.15: [d3376b0734720a40070cc6a94d666ccb56c057fc]
stable/6.1: [bda7840ca647a20f1ecec9195e2eb1d95ef688a6]
stable/6.12: [55a0aaef979be4f9ea9d7d290e5ce600547a8926]
stable/6.18: [c8b4e863db282d576001e2b509f6562bd04c2ca1]
stable/6.6: [494ac73985380fa82a34bdcbf4b3e5f84f7a26e7]
stable/7.3: [1186781e4d00dae4836cdeb2251cf3b422bc503d]

CVE-2026-139531: ASoC: rt722-sdca: always cancel jack work on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139531

Introduced by commit 7f5d603 ("ASoC: rt722-sdca: Add RT722 SDCA
driver") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9d29132d81a7f269177be676c3b81cc575899975]
stable/6.12: [b0aaf096f6dbbe535e9c6faa12dc21c1a1e7aba3]
stable/6.18: [8315b9927a13ae28fcf37dd7325f713353307f3d]
stable/6.6: [c9159ba36c2bf5fd07809571331e894c36f90996]
stable/7.3: [7af02bbc67521cdb8c60389840272c2847bc92e2]

CVE-2026-139532: ASoC: rt721-sdca: always cancel jack work on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139532

Introduced by commit 86ce355 ("ASoC: rt721-sdca: Add RT721 SDCA
driver") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [958d025d62352b81dbbd7e975442dd211176f4e1]
stable/6.18: [b6c7408e6c09a7189a5ab8f09e99df5176dab240]
stable/7.3: [21373d033068972d4c1b56acc39f6e4839704d17]

CVE-2026-139533: ASoC: rt712-sdca: always cancel jack work on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139533

Introduced by commit 6c39710 ("ASoC: rt712-sdca: Add RT712 SDCA driver
for Jack and Amp topology") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c7d07df95ee7ce7859e6c873a76d19ea9c64b6fd]
stable/6.12: [05a2165e99a8db9c478c8d5dc4479fb8a4f45e0f]
stable/6.18: [c3ed9709619ae5b8344270fbd91c5dbd1564c85b]
stable/6.6: [2938c1946dbaee49db69fc0cc25989bcfadc772d]
stable/7.3: [c56c8fc5e78ecbb6a6127a58afd86f891fdeef1c]

CVE-2026-139534: ASoC: rt711-sdca: always cancel jack work on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139534

Introduced by commit ac63716 ("ASoC: Realtek/Maxim SoundWire codecs:
disable pm_runtime on remove") in v5.19-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [ecc2fca6decefe27d8cf40a4c9815798eec24d30]
stable/5.15: [08f24f8dc3160f6e2a9ca42ddb582e1f56028c17]
stable/6.1: [178b7c1d5ec6f0da5d529bbe1eabdf7ce0a404b0]
stable/6.12: [8621c1ceb4de8329b5fdae5bef48606d20dab986]
stable/6.18: [7af55cd44d0769bb4ef33489aa43bc6be00da824]
stable/6.6: [7fe543ff31296c03fafa78e0ff611607feffe41f]
stable/7.3: [6ef6055339b8c0f340ae076238481ab058f7d39a]

CVE-2026-139535: ASoC: rt711-sdw: always cancel jack work on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139535

Introduced by commit ac63716 ("ASoC: Realtek/Maxim SoundWire codecs:
disable pm_runtime on remove") in v5.19-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [4bf78e3d9e324f9f2e39feecedd4f70b05baeb16]
stable/5.15: [01cf2c92569a5e6a93feccb4baff779312e1185b]
stable/6.1: [a947604aa5156cc8fe18b2993b22eaf7540570b3]
stable/6.12: [09c78671347bd6e1b84fca622baec7bad9cfa04d]
stable/6.18: [3df83e48591318c238b502006829d6ca29b880f7]
stable/6.6: [fa28e29f2f28741718130343a122b16864e67e14]
stable/7.3: [3bdcb3d2ea58679e1ea75d05dee6620fe7406f6c]

CVE-2026-139536: ASoC: rt5682-sdw: always cancel jack work on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139536

Introduced by commit ac63716 ("ASoC: Realtek/Maxim SoundWire codecs:
disable pm_runtime on remove") in v5.19-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [9a98f7e955d35e0831fb179e88e98cf9bc0e001e]
stable/5.15: [1287f2283453c87f7ef9ee8412e1e605207a3d8e]
stable/6.1: [e265227b67804c4369a14482b8bd9d8d39c4017c]
stable/6.12: [142c8fb3071e680eb65e588558c80cabbace1bef]
stable/6.18: [173498a15712114b586f57c74e89fbb07a849389]
stable/6.6: [c075668d8b8ffc4e993ff248253824cf5a0f4bf2]
stable/7.3: [3c0312610320ffd452532673cef0fa20f03ea6fc]

CVE-2026-139537: power: supply: ab8500_fg: Finalize current measurements

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139537

Introduced by commit edc400e ("power: supply: ab8500_fg: Break loop
for measurement") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9a0461fb5e7cc64ed303bee3661452879ee139a1]
stable/6.1: [d733a53d8beab2e021ceb82861d49911ea5190df]
stable/6.12: [fba18fc2d47f45f7029223aa25bbbbf0b0d04c6c]
stable/6.18: [276d67fdd749d2ce51f292e39efa467e77d79f91]
stable/6.6: [ec134549d4bd55cdaaa4748b25b34c074abc68bb]
stable/7.3: [ec6db97e0ad95d2805b1761f75fb7fd91cc52450]

CVE-2026-139538: iommu/arm-smmu-v3: Don't rb_erase() a never-inserted
stream node

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139538

Introduced by commit b00d249 ("iommu/arm-smmu-v3: Fix
iommu_device_probe bug due to duplicated stream ids") in v6.15-rc5.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/5.15 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [2888520bdcbe0599cfc77b2fad8dc6c95505a3cb]
stable/6.12: [535bcf5895519650b4fee9d01ed42fda81f3dd0f]
stable/6.18: [7bd2c17d756a97c8fd590460382eac97bd74ccc9]
stable/7.3: [57729bca305c529a2a8dd08e1733002bb6daab9b]

CVE-2026-139539: md: Fix the null-ptr-deref of 'mddev->private' while
submitting IO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139539

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4c90b76e0198deb89376988daa8d96b48bea7fcf]
stable/6.12: [06fabe491efbb533d2023f38556ae414bb7bf828]
stable/6.18: [292435bd67e2e91483d1ba2427a21edf528c9e3c]
stable/7.3: [9768d577d9a417b9437b9cee504b771f219d3552]

CVE-2026-139540: md/raid5: protect big_stripe_tree lookup with RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139540

Introduced by commit ad86067 ("md/raid5: remove rcu protection to
access rdev from conf") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [73b0df929494522acf9ccc8dafea4f721166965b]
stable/6.12: [14a9ade8b82738d4ce1294866ba82e3a50d0193f]
stable/6.18: [f34d9ff04eaaac91ef740ce2fe23344439babf11]
stable/7.3: [0205b18e26afb24452d5b31f9624dd2dc59de3f8]

CVE-2026-139541: md/raid5: drain released_stripes before destroying the cache

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139541

Introduced by commit 773ca82 ("raid5: make release_stripe lockless")
in v3.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af560e357a81964544be40c549e241b032ef7565]
stable/5.10: [9c102f60fb29e4dc7229046b180a9f88e386ced0]
stable/5.15: [445240fc4bfbf5092733caad5b52e636c5851905]
stable/6.1: [312e8347b8e238a2f756aebc1d0ab85348519e78]
stable/6.12: [2611b10283ca5f39d59283b2f6c4f52197066e8b]
stable/6.18: [b092be41103754c871c98c9712a8b357e3175819]
stable/6.6: [557a619e9f9e49ff19dd0d0b84a8b239dbd64e2f]
stable/7.3: [c1f1904ee84e95cd2d28475d0f30b0dfdf5620ac]

CVE-2026-139542: md: take reconfig_mutex when enabling PPL on an inactive array

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139542

Introduced by commit 664aed0 ("md: add sysfs entries for PPL") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [900bf42e0ff8009f66ffd4a679c56264957019dd]
stable/5.10: [0d7551660320b9605f36140e1b5657fd4b8812ed]
stable/5.15: [adfa3e105211e0099e1161afe487a1ca0622cdd1]
stable/6.1: [0406e097bb3128290e8b757898864dba93a7a1be]
stable/6.12: [f4d615026172f5c8ce49b14794c63b8b6223ec9a]
stable/6.18: [54c543e9162c02a4c6fbbff260ac4d238c612865]
stable/6.6: [3b3b14a11548b7b4183609900d9aa53020140f0f]
stable/7.3: [28024177d04a3a76e193fbfb1abf064ad7b49d0a]

CVE-2026-139543: scsi: scsi_debug: Avoid 32-bit overflow in WRITE
SCATTERED offsets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139543

Introduced by commit 481b5e5 ("scsi: scsi_debug: add resp_write_scat
function") in v4.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [92feb036a2d33c7b78b8daa2384f5c70d6679a91]
stable/6.12: [ebe873e9fd07e6299a6e449e4f0f51b4eac991e5]
stable/6.18: [3711a657760500691f3e44844a33aa8ba6451fc4]
stable/7.3: [2ac0242057476865feebf1f864ad96af79b57f29]

CVE-2026-139544: phy: rockchip: usbdp: Only enable USB3 when not in
high-speed mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139544

Introduced by commit 2f70bbd ("phy: rockchip: add usbdp combo phy
driver") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fbbf6c85b08008bf68ef49931175edeaa36ba82f]
stable/6.12: [0982f534e600127e150e96d24886b93236208b34]
stable/6.18: [9469063f896873c0044fed347dba5e0eadb6b429]
stable/7.3: [fd7fef87517f757d90e3d3d667584f621c94fc32]

CVE-2026-139545: phy: rockchip: usbdp: Avoid xHCI SErrors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139545

Introduced by commit 2f70bbd ("phy: rockchip: add usbdp combo phy
driver") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cf3aa34e6f0798544c26ad93a6c3c2231ab09738]
stable/6.12: [4eb37296ea6455442fe4f3d31f37cffe52976ff1]
stable/6.18: [2a6efc3640a0ef7815e89ba0d1eb1190e8a0271f]
stable/7.3: [93a4209b472a359d860e2d20964b7701ef2d623a]

CVE-2026-139546: iommu/arm-smmu-v3: Ensure L2 tables are visible before L1 ptrs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139546

Introduced by commit 48ec83b ("iommu/arm-smmu: Add initial driver
support for ARM SMMUv3 devices") in v4.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [84366fb547ed987c4857311da0e5127d95bf97e6]
stable/6.12: [3cab9abc1c072e76e82ced8079cca7913b3ea345]
stable/6.18: [a4213e29f6ed711a40656d67b6c929ba89e61574]
stable/7.3: [965951c14cee52e6b615a5c1cd8ee5cf02826740]

CVE-2026-139547: bpf: arena: Allocate the fault-in page outside the lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139547

According to the .vulnerable file, this bug was introduced by commit
c9eb810 in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c7cd8be3d72f9b03454424fff31542b8a0122437]
stable/7.3: [321b0dc5e8ad65ed5a2400000702071b86cbfc2c]

CVE-2026-139548: platform/chrome: cros_ec_typec: Validate SVID and
mode counts in discovery data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139548

Introduced by commit de0f494 ("platform/chrome: cros_ec_typec:
Register partner altmodes") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [317e7abcaf60b79765dcf35c014edac8b9d37a6e]
stable/6.1: [e561f3b727e14ec087bb15d6d3c9b6c66468c048]
stable/6.12: [ac2f3341c459468f25865180b626ba9447173366]
stable/6.18: [833e3837354ac3d553d14a19eefffc323ee291c0]
stable/6.6: [22050deecab9a0a65676aaeafc277e923c8e8c5c]
stable/7.3: [834847b5a34047e84bc5be2909ab3588876314e0]

CVE-2026-139549: nvdimm/pmem: Release gendisk on probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139549

Introduced by commit 3dd60fb ("nvdimm/pmem: stop using q_usage_count
as external pgmap refcount") in v5.15.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [855a46681e0ba601952c346e5b62d867e51ecb23]
stable/5.15: [9713540fd6aab75eca911ae33e59a67d9b9df245]
stable/6.1: [acfdb9495320f17cf67a15c863ee152d53d02081]
stable/6.12: [5372a7979cc68eec28cb074ee386df681928c03a]
stable/6.18: [e3581fa72dc6ca5340945228f60efed34afaa515]
stable/6.6: [02f73f2baa2374326636feda7767b2c97a241864]
stable/7.3: [f666e1db6026e2f492ad5f4a45782443798fb920]

CVE-2026-139550: fbnic: Rework the BMC state pulled from the
capabilities message

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139550

Introduced by commit 20d2e88 ("eth: fbnic: Add initial messaging to
notify FW of our presence") in v6.11-rc1.
Introduced by commit 04a230b ("fbnic: Add logic to repopulate RPC TCAM
if BMC enables channel") in v6.18-rc1.
Introduced by commit cee8d21 ("fbnic: Push local unicast MAC addresses
to FW to populate TCAMs") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d261a371e3b74c82c417b1171264dd35f6ddc615]
stable/6.18: [dfbf9c7f4f3085271d8b11d30c8a7304455d1b7f]
stable/7.3: [8649098e5709ff31af1ae6b4ecdd5501574cd8c3]

CVE-2026-139551: drm/tegra: Drop reference on postfence

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139551

Introduced by commit 13abe0b ("drm/tegra: Implement job submission
part of new UAPI") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ba3dfe724448f308ad7b28ef8d4f41bca4896ae]
stable/5.15: [1bb21dd9ab0e95a8b2c22178822089ae0f1b6ef1]
stable/6.1: [f7278716e1486ce05578b8f01c72b282389e7d4f]
stable/6.12: [b66fd02db27312de9ab74b25107683685025841d]
stable/6.18: [289de5bb4206b671ce4092e734a7b42b63ae4a10]
stable/6.6: [9484194532a97e50b9a2fae5d1711993283bc9aa]
stable/7.3: [c484428878be96789e634adb1615808307a26f40]

CVE-2026-139552: drm/tegra: Don't pass an ERR_PTR to drm_syncobj_replace_fence()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139552

Introduced by commit 13abe0b ("drm/tegra: Implement job submission
part of new UAPI") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7fce3d34eddfff6361cb4de2c5b8789b88a552b6]
stable/5.15: [7fa170cebf2075084bde0092525038acedfac290]
stable/6.1: [440f0cb1c18ea0647b848366736c7f3b0b4feb64]
stable/6.12: [8df4d441406f54706bbacb2cc3c40e5b7994a4ef]
stable/6.18: [83d4a59582339549aacb597251ba51ad1a6486fc]
stable/6.6: [9ae83f464666d4491f4e13eb4dc5ca2aad86ef69]
stable/7.3: [24290a0c5400e9e5478fe91e2e52c2e6508ce1b9]

CVE-2026-139553: mm/memory_hotplug: fix missing rollback in __add_pages()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139553

Introduced by commit ba72b4c ("mm/sparsemem: support sub-section
hotplug") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c31bb839fb829958101250ee5acfa4f94fdb7ecd]
stable/6.12: [23c6b72ae412271a937d3b9706ee13ba9c84bc92]
stable/6.18: [5853ffdd61233bc7c0061d80ec6dc4c4cd969851]
stable/7.3: [2062695c28db539725e4882ad9ffac969ee29db3]

CVE-2026-139554: drm/amdgpu/userq: fix reading the WPTR at a non-zero BO offset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139554

Introduced by commit a292fde ("drm/amdgpu: Implement userqueue
signal/wait IOCTL") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c7ae3b2043282da8de92bd925c8f6bb614633181]
stable/6.18: [cef7ee11e45c54ac06710f0d990ecd7d4cac5ed2]
stable/7.3: [bbe972532966269d52f689d0595b6ac30201cda3]

CVE-2026-139555: soundwire: debugfs: replace writable string helper

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139555

According to the .vulnerable file, this bug was introduced by commit
fe46d2a in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [98421ba5925fd95db714727f7ae82e87e571979b]
stable/6.18: [b81a30e52b648cc8cc4038eb03664054159a7a38]
stable/7.3: [11a90a27a13ffdf2115e970be56b2010c73cf2fb]

CVE-2026-139556: mei: vsc-tp: initialize IRQ state before requesting interrupt

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139556

Introduced by commit 566f5ca ("mei: Add transport driver for IVSC
device") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7754a2924604ea442ef03ed8fc12ccc9221a2e98]
stable/6.12: [cbdfdd8d72785e988d7a4db5dd1f87d350c463f3]
stable/6.18: [993595399d2701ca2f21d2219967191048086c34]
stable/7.3: [1f662558b336bfdff989f2953e1f1b46b75c4114]

CVE-2026-139557: misc: enclosure: fix UAF on device_register() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139557

Introduced by commit d569d5b ("[SCSI] enclosure: add support for
enclosure services") in v2.6.25-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f3b12bab74e13a2b8686a49c5b83099da61e032]
stable/5.10: [13db96be1ee73c99acb0e40a6adeb6c89adb6320]
stable/5.15: [f9c667d654657c75d5f3a322877d411772bd284c]
stable/6.1: [59e32463d83c1ed9a6940af1a6ea62b4a62adbd3]
stable/6.12: [88ba765d2f4614e8efaf37be086c23f84a05dae4]
stable/6.18: [686bdcc0aaee08f519c8ae9625a0637b5804b4b7]
stable/6.6: [f32bcc15dd0dd8478e4b43bd2919f288aab84c61]
stable/7.3: [7b138cd144ef18f8cd9ff99cc00f11c465cc3d56]

CVE-2026-139558: sched: Set TIF_NEED_RESCHED before calling
__trace_set_need_resched()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139558

Introduced by commit adcc3bf ("sched: Adapt sched tracepoints for RV
task model") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [53bc5c556b82a3ca32b62ba349c4511f91526b9f]
stable/6.18: [cce90cef0abc44caab7c2c5a6e775424537ffa84]
stable/7.3: [d9079e8eb14188f57d6553a7433ced6875c83711]

CVE-2026-139559: seg6: fix HMAC validation when an extension header
precedes the SRH

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139559

Introduced by commit 5829d70 ("ipv6: sr: fix get_srh() to comply with
IPv6 standard "RFC 8200"") in v4.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f9cb4d296d81adb0923546ca5d54fae57a81af52]
stable/6.12: [7a854e18c2748ab4b2abb8edb35020d9292165c0]
stable/6.18: [771d35303f7ab9fc7b422ce254269a2868c58809]
stable/6.6: [bbc1987204ea8eff0b3ea325a2239ec1c956371b]
stable/7.3: [3c82e978a0b0a45f521b8c200c037d50d66080e8]

CVE-2026-139560: media: em28xx: hold the vb2 queue lock when releasing
the queue on close

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139560

Introduced by commit de62607 ("media: em28xx: drop 'users' field") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [37f4b2004b9a22e70a289be77451f9f2b278142a]
stable/7.3: [748b6ef3cb9785b8774f406a8bc33e7cee297373]

CVE-2026-139561: pinctrl: pinctrl-generic-mux: Fix provider resource
leak on re-parse

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139561

Introduced by commit 34acc5a ("pinctrl: add generic board-level
pinctrl driver using mux framework") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [707855c21198c6a0b73efa053ac4fe733cbe1985]
stable/7.3: [8f8c5606c125cba00e491dad0da071e9b59feba5]

CVE-2026-139562: staging: sm750fb: free cmap on framebuffer release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139562

Introduced by commit 81dee67 ("staging: sm750fb: add sm750 to
staging") in v4.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b7c885194b81a0376d1fdb457eac40d21d6fb65f]
stable/5.10: [68f8ba2d49674d0fd8b2b9a79e29f99cc305d79c]
stable/5.15: [e8f5e9ef48ea30dd59536be37e7c26d60446a9f9]
stable/6.1: [a80865b621d85bc308f8e09956e506fa659f350d]
stable/6.12: [0e33220ae40dd57e1ee0026019c3b7839f6412a1]
stable/6.18: [4e7000dac78a9232d516c844ad79580186765d77]
stable/6.6: [58549a03c72ac2abfc685758402dcd0ecd4b6376]
stable/7.3: [392d7349cfce28505b29032383e6674f50bdb0b4]

CVE-2026-139563: drm/msm/dp: Initialize the debugfs connector pointer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139563

Introduced by commit ab84204 ("drm/msm/dp: cleanup debugfs handling")
in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c2f772ec52898a3f6967d17035da7b739465f81c]
stable/6.12: [a6fa6d85108b49db44ed2ee69f8027e722193e12]
stable/6.18: [a852387a7dfefea19f9d0bb9edb0f5c8127d5ba5]
stable/7.3: [978af32fbd1c40579afda9e0555f948dce87815a]

CVE-2026-139564: s390/ism: Zerorize dmb at allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139564

Introduced by commit 8378138 ("s390/ism: Properly fix receive message
buffer allocation") in v6.9-rc5.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [a0227fa24e8a2a0397cc4eb669731ff8d9161bbd]
stable/6.12: [16836fe17059c66c18c784cc2bc3ee2365dbd2ee]
stable/6.18: [366cc3951cde5d4c94ca996c84f3c5e84c49860e]
stable/7.3: [bad6f3692c39f1a655d7c61dc4e28d4607b11182]

CVE-2026-139565: ice: size ring stats arrays from the final queue count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139565

Introduced by commit 288ecf4 ("ice: Accumulate ring statistics over
reset") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f1c3b87896e656c1940a1dc3e2f286e000c62da8]
stable/7.3: [3e010b031f15c6fd56eeea6d0800f02038e29fbd]

CVE-2026-139566: ice: rebuild ring stats arrays instead of
reallocating them in place

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139566

According to the .vulnerable file, this bug was introduced by commit
288ecf4 in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [66444f06a9fe96ac49f5c168d06aaebbfa109c9e]
stable/7.3: [2f7b37855ac4e12bab04224b67645282bce55550]

CVE-2026-139567: ice: skip stats handling for channel VSIs on rebuild

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139567

Introduced by commit 5995ef8 ("ice: realloc VSI stats arrays") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [3fca849c965333f387aa02dca02326ce3abd1305]
stable/6.12: [a15180cc0bcfd20d4f0d8ad6656164b7ade2211d]
stable/6.18: [4a72e88813b7cef1122a49ceefef952a46d6eccc]
stable/6.6: [74d28237a78e0fee379a3031146ad740378a6f85]
stable/7.3: [6d7ca893c85c50c1adbcb44c2765ed0ec72d3e1b]

CVE-2026-139568: ARM: mvebu: fix Cortex-A9 errata selection for Armada 38x

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139568

Introduced by commit 9aa30f1 ("ARM: mvebu: add initial support for the
Armada 380/385 SOCs") in v3.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [76e67df8bc1cb72157368c3669119e64cdb0a6a6]
stable/5.10: [20c369ac20999a3c513e7e1b64b8c8c7478c833a]
stable/5.15: [89960736782d353fd3da4518a50857b4e407d9c6]
stable/6.1: [90e8d20403160e36d548cbf991020cd4ae8b3724]
stable/6.12: [9897804cb90a8441b7a6f122d3acbb07d23b0616]
stable/6.18: [fbc7a85dc3329f64b90ef23c9eaa03cd21c0e47b]
stable/6.6: [d1314a548b90b00e0385b7ee63efe3c79ee96d60]
stable/7.3: [12b5f9b52e04a5d828344dd2e57b6880cb443522]

CVE-2026-139569: f2fs: reject device aliasing without a multi-device
configuration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139569

Introduced by commit eae3faf ("f2fs: support dynamic reserve/release
for device aliasing") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7566fec606d233f803e61f5ce37c54fbcdb00010]
stable/7.3: [a68530a985f7aff0b63d7bfcca44ac12e9916a65]

CVE-2026-139570: RDMA/hfi1: quiesce SDMA asynchronous cleanup on exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139570

Introduced by commit 7724105 ("IB/hfi1: add driver files") in v4.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e95d076bc1fca7cc36fc8f2f0e9687f79fd314bd]
stable/5.10: [282f78dd148cfde38af525c82faf32a18fa565e3]
stable/5.15: [ceb008814681931093fb2a52e60dc646974ae903]
stable/6.1: [4ee2792525f6f1a7e09921b1c460c0a2a7162842]
stable/6.12: [be76293ecef8e59d0530af2dadcc621771d44ba9]
stable/6.18: [cd9a53f5b6c253382d14e2aca38e2d445a7d98c0]
stable/6.6: [2d00d87638a2ecfbe43b05604e49a8be9eae8f68]
stable/7.3: [a0eab0771433f9bb79cfbfaefeb129a4892d16c4]

CVE-2026-139571: RDMA/hfi1: shut down the trap timer before unregistering

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139571

Introduced by commit bf90aad ("IB/hfi1: Send MAD traps until
repressed") in v4.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a1c9d476c2316685f85fffb6450ad88d01836357]
stable/5.15: [d83d6f25969836afa30f414546c1c8e7c2314d8f]
stable/6.1: [540623f72df3afe2cb52f44ce834b728097ee9b5]
stable/6.12: [844375388ea49dc810123a4dd5360c23508f0fca]
stable/6.18: [c8c241c6c29da6120165c9e113dd46f1a5be7dd6]
stable/6.6: [2d02d52df90b201f36712b4fb721634633123871]
stable/7.3: [a9d9b1678dc0e268d575948922280739c11d9e96]

CVE-2026-139572: RDMA/siw: Fix length of first chunk in siw_try_1seg()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139572

Introduced by commit b9be6f1 ("rdma/siw: transmit path") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aac27aa8c5cfe3c3c6029b9c0f1113e0a53329de]
stable/5.10: [b72d332d2800192c8e6c7dc0ac8d77c73869c50c]
stable/5.15: [e7bb1949e7eb10f482334eacbdc24df477c4d55e]
stable/6.1: [bd724bf29977bf3f066bf966a72a798090076f57]
stable/6.12: [8f0a5dddc8e5c6798b71a84a221fd49680095292]
stable/6.18: [8752ce858b3b789948986791e72ccb8e4aa8f9ae]
stable/6.6: [e6bd039515dbf9a0ec243af95aa49ab6b0ea38d8]
stable/7.3: [60b08fdff6a878423bb27ca3dba3ee629df13715]

CVE-2026-139573: RDMA/rtrs-clt: Validate peer-supplied IO completion msg_id

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139573

Introduced by commit 6a98d71 ("RDMA/rtrs: client: main functionality")
in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1fcde82f7b68181553af7efb4410df04109a9a8]
stable/5.15: [03247d0d153e73f72db950713fd5eec3bf5bd65d]
stable/6.1: [06255d342755e8a3e6eb477801e94529501b684b]
stable/6.12: [df35ed1850fa12645c284ee1c56cb50bb837f25f]
stable/6.18: [67b7ff86dfaff80eef1f98e78e5905a113730fd8]
stable/6.6: [71e667a909f19c8598068ac3e70cb336b501c09d]
stable/7.3: [95d5f15191d4c11d17a3252d8b70cf161509ee87]

CVE-2026-139574: RDMA/rtrs-clt: Don't WARN on unexpected info-response opcode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139574

Introduced by commit 6a98d71 ("RDMA/rtrs: client: main functionality")
in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49c5691ad76f000e66c4f2635d5f196db5d038f9]
stable/5.15: [ccf7067072e77da46f0761da170a3f14e16e70b2]
stable/6.1: [eadeba756b4c7596939e389e93be828733b5d5b8]
stable/6.12: [f42a2ca5d8ff881f28ac868c5d78d625e1e0fdec]
stable/6.18: [35544a0a53d69d95611e8d0a6bf4aade8c498503]
stable/6.6: [52f8a6c787c64584c75f6d7e292afe831887bfb8]
stable/7.3: [59af3e37eda7a1ac6491039a82b056f906a2cf78]

CVE-2026-139575: RDMA/cxgb4: Do not allow userspace to write the status page

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139575

Introduced by commit 05eb238 ("cxgb4/iw_cxgb4: Doorbell Drop Avoidance
Bug Fixes") in v3.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c5335a6902639596a795705349da7f76027e103]
stable/6.12: [d323b6ad4c6971ee927229f94043af3900dfe621]
stable/6.18: [8e6f5df89225d914faca3273696fcacc94862576]
stable/6.6: [806eb9ea6cd6f69908b97bdda32ff56927e5592b]
stable/7.3: [349902957e61e73c5955568cf61a055ee5a72edb]

CVE-2026-139576: RDMA/mlx4: Do not allow the user to write to the clock page

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139576

Introduced by commit 52033cf ("IB/mlx4: Add mmap call to map the
hardware clock") in v4.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [33db1d9683b8fb00bc233d0bea093e694ed9afc5]
stable/6.12: [f137ea5a1dd3fc317aea617917371ee3de3571f2]
stable/6.18: [d029a1701e4ed94b28f9a3549b0bc464374353e6]
stable/6.6: [b5427ca525b857877ffda1d56f1a42b0e8fa2a6c]
stable/7.3: [890d601dae33f2610b134c86210a1b8ba55adaaf]

CVE-2026-139577: RDMA/ionic: Fix double removal of CMB mmap entries in
create QP error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139577

Introduced by commit e852182 ("RDMA/ionic: Register device ops for
control path") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [485effd117d0310a7f589defb4f442fa3bb52ae2]
stable/6.18: [63ba45c2faba58058b85d8c3d9167ec342be3872]
stable/7.3: [552bffa4096709382b816bebfe3557a29360ac62]

CVE-2026-139578: RDMA/ionic: Fix XArray initialization to use XArray flags

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139578

Introduced by commit e852182 ("RDMA/ionic: Register device ops for
control path") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2eca9c14e66a1f71c089fe5c3afb2d339da3023a]
stable/6.18: [af56f866f152afe843239818ed127994bb564eb2]
stable/7.3: [cf11ce423eb12ce5fb774101e7e49ec397ed732a]

CVE-2026-139579: RDMA/rxe: Reject prefetch of a non-ODP MR

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139579

Introduced by commit 3576b0d ("RDMA/rxe: Implement synchronous
prefetch for ODP MRs") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [66f18a749a3eeeb19f0b7812ecbe8b1ac18d73ec]
stable/6.18: [b9e0328e9d96e17b5beae1d09b607a9330c9396d]
stable/7.3: [fbc7c5692161b8807d35307e27401a6ba2475260]

CVE-2026-139580: RDMA/rxe: unpublish the per-net tunnel socket before

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139580

Introduced by commit f1327ab ("RDMA/rxe: Support RDMA link creation
and destruction per net namespace") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4af07308d8227affa1710b392ba79af7e878073e]
stable/7.3: [3708e0d1e7ae01f5a7981c8b64713ef0fe5b5955]

CVE-2026-139581: RDMA/rtrs-clt: Reject invalid queue_depth from the peer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139581

Introduced by commit 6a98d71 ("RDMA/rtrs: client: main functionality")
in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [724cd362162ca7ca5a250bec65efd74f7dad9f5c]
stable/5.10: [62b5d84632be917e09f383a394115c3ea2f57442]
stable/5.15: [5d43816a78d00704e43fb21f62dc79bb9c691fa3]
stable/6.1: [39f2baaa1dd61bda880d6c42f1c63b79417d2cae]
stable/6.12: [52996ef13df32d798975935c39ca0e2be57204ca]
stable/6.18: [34f8f8fbe0e71691dfd339fdc7845345af4f7ea8]
stable/6.6: [d6a09d4aa3a01cf7fe5ed7c03ea7f92776696ce0]
stable/7.3: [69a88fc912a789d0ce6c8b1c546a7c8ccc1e51c2]

CVE-2026-139582: RDMA/nldev: Fix NULL deref in dumps of objects
abandoned by DRIVER_FAILURE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139582

Introduced by commit c3d0278 ("RDMA/nldev: Provide parent IDs for PD,
MR and QP objects") in v5.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f4c322be27bf617cad2f4a15f6c6024a69e220c]
stable/5.10: [9715d98286d4660e0ebdeae13da4f78d57b246c0]
stable/5.15: [f1681bc5ee4c9234c5f841b40a454abfc657bdc3]
stable/6.1: [8f3709434f0ed0f349e86e1a5bce752151745987]
stable/6.12: [da6bda5d4a15ddfe4489c81469f377437ca2c00b]
stable/6.18: [98db004ba2271e9709e39c069df8912b7ae85dfa]
stable/6.6: [abfde1965a611f6854be3d5110cf74ee6b5ade7a]
stable/7.3: [8897a629706ff34f261fdb87e093c8ae174436d0]

CVE-2026-139583: clk: ti: adpll: unregister OF clock provider on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139583

Introduced by commit 2133049 ("clk: ti: Add support for dm814x ADPLL")
in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4c943ddfc24340f1b899762b1ff35c38306b7a35]
stable/5.10: [d54e61110cb1de77eb46c841010ad38400ba8049]
stable/5.15: [cf022956e9dc79ba393df6f2a2e7db9c5983c514]
stable/6.1: [e932839cab9fe9689a3ea8796ab3aec35389b82f]
stable/6.12: [32793f428aad8ee9f5f4228621431236268cdc18]
stable/6.18: [21b7a461c03c60c307220c93a9938e91ba1e8247]
stable/6.6: [2cbce67e1ce979e7d5ee12562f84266dbe843f1f]
stable/7.3: [38a56ba5b95b775690746255f85c75d2705b9ba4]

CVE-2026-139584: IB/mad: fix UAF and double-free in RMPP receive reassembly

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139584

Introduced by commit fa619a7 ("[PATCH] IB: Add RMPP implementation")
in v2.6.13.4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90e9b6357bec75f627cde1a85b5887215c80aad8]
stable/5.10: [e936a56c1ab8ba5d07938812b934b8b1d8b56dc7]
stable/5.15: [d8ef8b4626d9df682bdb27be8c039f9532f07740]
stable/6.1: [bebbe1555677dbfa3542d2d2caa58a9adf4ec859]
stable/6.12: [2eab6afb62da0b29b731ee76f07658bda0b1dd19]
stable/6.18: [1391b9d5db622cc883e945cc0b66666f2995bfca]
stable/6.6: [ae817ef1690cadb9bb176a814f6d1d386d0a544e]
stable/7.3: [9edaa226ea03da865204e67f745ee974806136e3]

CVE-2026-139585: media: iris: reference count video instances

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139585

Introduced by commit 38fc8be ("media: iris: implement reqbuf ioctl
with vb2_queue_setup") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af5f7df6c8b33bed714ec0aea15a0a2f48900c0a]
stable/6.18: [3ce4c550872276fa0b2a34fb26a35162fb058345]
stable/7.3: [da146dab51d1470262a148a0b31762bf8f32f76f]

CVE-2026-139586: media: iris: take core lock when scanning the instance list

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139586

Introduced by commit bdbe1ca ("media: iris: add check whether the
video session is supported or not") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [428e6f95e685a06a73868aee95dd94dca7b3a027]
stable/6.18: [c45a2271619a3e6e56a5040dfc924b868b68cb04]
stable/7.3: [46c2a699e74cdb2ecc675a5c865e67cd9971c6c3]

CVE-2026-139587: media: iris: cancel sys error work on driver removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139587

Introduced by commit fb583a2 ("media: iris: introduce host firmware
interface with necessary hooks") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4524809316482b64ff092afb7e7b0525ce137c75]
stable/6.18: [1a40567f28aea372c292787dd2aa50e4dbe857d0]
stable/7.3: [f01d9fd3baab47b9d0d38d7deacd3db4b01d2d21]

CVE-2026-139588: media: venus: Drop session events without an instance

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139588

Introduced by commit 09c2845 ("[media] media: venus: hfi: add Host
Firmware Interface (HFI)") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8921f6da06fd869b6f1aa8d02e40a4e2e2a45fe4]
stable/5.10: [53584089b5468f47a0bb4939542aaca264c64aa2]
stable/5.15: [3763010285cc45c1ab88e776b19a948282e3ff93]
stable/6.1: [c85402016ea0b52150b458cf64e559c5651f0384]
stable/6.12: [b0055a9716c2af0f702c6ee4e755d4e78977e5f1]
stable/6.18: [565e997910409e163b0c18088180d478a3c8a8ca]
stable/6.6: [be62be7a40e64e16541ef168bfdac6be39de336f]
stable/7.3: [a0f9052ab62e25bc9592ad14ae6b11c01b55d3be]

CVE-2026-139589: RDMA/bnxt_re: Fix the PD and DPI table size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139589

Introduced by commit 1ac5a40 ("RDMA/bnxt_re: Add bnxt_re RoCE driver")
in v4.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aa6c2ef821a6ba7f3fd58cfcc031b2d16f3811c6]
stable/5.10: [7fc3d76a85e375ad4b8a973b62f1375e843c2d7e]
stable/5.15: [9e8815ce3cd311483ea77b234e37ccae13afec18]
stable/6.1: [5ac21522aeecb95dd6552d17fbdbc005557c801a]
stable/6.12: [83fafba5f73431bf34ef19b23d024854b07c95a1]
stable/6.18: [2660aff8fcabfeeadb31b09ab1cafa82edff7da5]
stable/6.6: [d93cb72b3cb39780494e2bf8df1c295e2f334fc6]
stable/7.3: [d186095b3e9e19e348e9001279cf0b82e13e7c7e]

CVE-2026-139590: IB/isert: Don't share drop_cmd_list across concurrent
connection teardowns

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139590

Introduced by commit 3e03c4b ("iser-target: Put the reference on
commands waiting for unsol data") in v4.3-rc3.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d30e9b1bc47bd9be4b2fc97b0e4074bc02c4203a]
stable/5.10: [510db8214f41f700a9f50a7c5028df3c9d8db0b7]
stable/5.15: [3516b05772ada4e3125e58e8554ab33d3087ccad]
stable/6.1: [2f9bd2695a96311bb7bdcb2c0310ed7fbc424e57]
stable/6.12: [f84891f0ae03c796990d689213b6460d226b5d37]
stable/6.18: [205937ec74a6c83cf3d049844c39e6737374cd03]
stable/6.6: [5a5a9c05d72e768fbbc95b5952d8792f8b2e15a9]
stable/7.3: [a666d72d7f9c121fea2ba16b0a59bb06fc6ce5ed]

CVE-2026-139591: RDMA/mlx5: Restore mr->pi_mr after temporary
stack-local assignment

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139591

Introduced by commit 2563e2f ("RDMA/mlx5: Use PA mapping for PI
handover") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9728effe43d8fc4d58e12b697d0d6127355abdd5]
stable/5.10: [0fabd08ceacbc1368a1e6459a438a49884145320]
stable/5.15: [0f2dc4ec62d86316d01bf509788463c5c35f0160]
stable/6.1: [54f3563103e3bb988a6d57d655568ad0aed9576b]
stable/6.12: [76d6f0e04e567db3ebe28e695bbdb3cc4e007d82]
stable/6.18: [91264cb942b762b6b86fc2cb10c38bfdc31c36fb]
stable/6.6: [5130c610180ad57c7a8ce35868b5b49f24de4a84]
stable/7.3: [46f20f6e193f20892d2a5e2af7c4143d2a27562c]

CVE-2026-139592: RDMA/mlx5: Initialize QP/RQ/SQ resource refcount
before publishing it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139592

Introduced by commit e126ba9 ("mlx5: Add driver for Mellanox
Connect-IB adapters") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [829a0e65deff3f826a7870a52404aeaf1a3fec3f]
stable/5.10: [d3d3ad4d0aa3aa3a204651ae47efa65afa45daae]
stable/5.15: [a2fe324cdb430cd23d41948488b65a8529fb9ee1]
stable/6.1: [69bcd39f042aab1b8b794c50f3affd038cee5056]
stable/6.12: [3dfebc28751fde6f3be0ddc1c1bcb22b96a72360]
stable/6.18: [bca1076b86026bc6445fd97a1c5c1b86210c510e]
stable/6.6: [e147bdda7834ed4188c84c5ead9f417faf8fa698]
stable/7.3: [674005307775811354545959b2d614b9095deb59]

CVE-2026-139593: RDMA/mlx5: Set QP event handler before firmware QPC insertion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139593

Introduced by commit e126ba9 ("mlx5: Add driver for Mellanox
Connect-IB adapters") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [05a078c97eb0bb7158526dae414b853737692485]
stable/6.12: [52f40c02f9b91a14d34cdf7ebff833716aa60acf]
stable/6.18: [b5ff026b41d2ff4c7708e8ce9750388ea09e6e96]
stable/7.3: [2570ac441eda1a76aaf7aa4dd56bbe297e527ec8]

CVE-2026-139594: RDMA/mlx5: Set RQ event handler for raw-packet QP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139594

Introduced by commit 0fb2ed6 ("IB/mlx5: Add create and destroy
functionality for Raw Packet QP") in v4.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a4fa6497002c80b55ebe597242a1bba2ff268886]
stable/5.10: [b02590ea64ca5877a646a93ff93dc236b369f882]
stable/5.15: [daf0514d92ede70cbb6857dfb841331e932e917a]
stable/6.1: [b8ee952722919bd02e3163731242444d05110828]
stable/6.12: [e60a96a181b5acee141fe71d44d28a3e6f2173ae]
stable/6.18: [89290e0520733a9884e3c8407e380fd3d562e394]
stable/6.6: [8ab9d62245133e66c9fc49463d3f353f75306ccd]
stable/7.3: [d0b50c8987c558e855c08dc6eff4e30b493ac1cb]

CVE-2026-139595: RDMA/mlx5: Set SRQ event handler before xarray insertion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139595

Introduced by commit e126ba9 ("mlx5: Add driver for Mellanox
Connect-IB adapters") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d2aa15620e98dc4c6516944397ebea03b7a62b90]
stable/5.10: [65961e2aaef955dd8135157f60463a3d32f82440]
stable/5.15: [b6f2fa4bc2cce8d10525b605bd711e7c57172e3f]
stable/6.1: [104087905ccd54d579e404f19241e55f6e36090a]
stable/6.12: [25aee20622af494b0aee3fc79e33a79c2bae00f9]
stable/6.18: [f0ab247701cc7b2e2a031013fe42ce6891597969]
stable/6.6: [b8a8d8877181cbaac357b36d4fd46d66a73bf503]
stable/7.3: [f82a20355f2ce149566d0599d7c40b3b37c35550]

CVE-2026-139596: RDMA/mlx5: Set WQ event handler before firmware RQ insertion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139596

Introduced by commit 350d0e4 ("IB/mlx5: Track asynchronous events on a
receive work queue") in v4.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [28c559d1e25de46bb6dd39e6fa1e93ea6abdf1f6]
stable/5.10: [f90c9f79c4363a1b6ca40bc8903e655d033bdd40]
stable/5.15: [b8612992507418f0a4fed6b3049006c1eb53c9eb]
stable/6.1: [3422e2d07396b19b22b1682dcde8b2df9dc4e470]
stable/6.12: [f5f6f17a726f29ba7fb4471e7fdc079b83a79d33]
stable/6.18: [d9209a51b0befd74b41b22ff126d21a38f89a8f9]
stable/6.6: [9d4cbcabe94b326f700557b63f246f43759fec11]
stable/7.3: [6d92321cc794f388080d63862448454387be6c07]

CVE-2026-139597: RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to
match device DMA write access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139597

Introduced by commit 29c8d9e ("IB: Add vmw_pvrdma driver") in v4.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [89abac4b60b708037595255ea2614b6967c86ee5]
stable/6.12: [369ad245eefb949a23b82f7010648d7e1f2a768a]
stable/6.18: [153910941c06e0ece5adc82742d195193d74d78c]
stable/7.3: [8b0abb85ef0662323f4f35ad859120658a6538f5]

CVE-2026-139598: RDMA/hns: Pin CQ buffer writable to match device DMA
write access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139598

Introduced by commit 744b7bd ("RDMA/hns: Support 0 hop addressing for
CQE buffer") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce29f6e741844a78ad1977f2a550ede27ecf95f8]
stable/5.10: [f3c538a464e8c9c77844dbaa6aa62ba81f23b3d5]
stable/5.15: [149ed0680f70ca2fcddb1917de1c3781c4f8860a]
stable/6.1: [d1dde136b712ff5c0220f5a33175e01bd6b9e9bf]
stable/6.12: [39c0b6196a3c157e3ce08165cfeddbbb54f67004]
stable/6.18: [3757b8d50dc93ffd9aede64eeda136c1b8169b03]
stable/6.6: [15b14c77c1cd7289ec365fabf40fd867b478950e]
stable/7.3: [5afa562683a0fec2b427941cbe39e0a14ea79ada]

CVE-2026-139599: RDMA/irdma: Free IRQ when CEQ vector mapping fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139599

Introduced by commit b800e82 ("RDMA/irdma: Add GEN3 support for AEQ
and CEQ") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [952f18e04fa9790e347e09263c25318afe723d86]
stable/6.18: [4501d98e13cb7dcfceb55ff89af4ac927fe40c2b]
stable/7.3: [852f70bae0da0b95a53abcf1e9ef4e5c87d56306]

CVE-2026-139600: wifi: mac80211: Fix a race when expiring a mesh path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139600

Introduced by commit 60854fd ("mac80211: mesh: convert path table to
rhashtable") in v4.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6571b6a24cc37c650a1815b1c320e30db5de466f]
stable/5.10: [0976c10c75e37689eb775e4543d400bee77edb74]
stable/5.15: [1eeba134ef1b04b338211e940b1717db0f39272a]
stable/6.1: [f3f40dccd545ddf220dc7b38056224fc104a2d94]
stable/6.12: [aebf730851d951b1e8d128ceef4d965406088915]
stable/6.18: [8f96f1ba445d1e81519e025cc4e2d3b1a9f992e6]
stable/6.6: [1a0d8644ce2d6ca90f3501c5c61835577e54eb20]
stable/7.3: [97d85f1e43648cc8a259bd4babf58ca903a7c2cf]

CVE-2026-139601: iommu/vt-d: Fix iopf refcount leak in nested attach

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139601

Introduced by commit 17fce9d ("iommu/vt-d: Put iopf enablement in
domain attach path") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [83871c3ae10e3dce95408175df94ecfa0280e15f]
stable/6.18: [c7acb5118876777641c49a6bace68a1d72d7562a]
stable/7.3: [689d18e8e251007c16dfd7aec28167a4998d5edd]

CVE-2026-139602: iommu/vt-d: Handle DID reservation errors when
copying context tables

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139602

Introduced by commit f93b4ac ("iommu/vt-d: Use ida to manage domain
id") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [12a2ea2d91bea9b1f8f0a6608433210d0abd1291]
stable/6.18: [cf890391fc13a71d116d3c59cb6f6018cb3c008c]
stable/7.3: [84a99c4bf8cda02227af620a47ab415d795c2de2]

CVE-2026-139603: bpf: Skip zero-length stream writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139603

Introduced by commit 5ab154f ("bpf: Introduce BPF standard streams")
in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f17bedcd29517739a6491c1c51cc6a593f6a0332]
stable/6.18: [4993f4e99dd231a2e0cdfe3e2cd8733a99bd1737]
stable/7.3: [b234b2562450ea07132d744e1786d36183a52689]

CVE-2026-139604: bpf: Clear the insn array used flag with release semantics

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139604

Introduced by commit b4ce592 ("bpf, x86: add new map type:
instructions array") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a83512036e0809497ee3259ba7458de287949b94]
stable/7.3: [ee864bab6d8ae655fb016e48cf07ab4ced5dea7f]

CVE-2026-139605: bpf: Don't remove indirect jump targets in the nop removal pass

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139605

Introduced by commit 493d9e0 ("bpf, x86: add support for indirect
jumps") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c48a91c049fd98fcde54880a24c51b9a05f7e185]
stable/7.3: [4d7421b7cb5297a21be62e9fa5689e6eb531ec78]

CVE-2026-139606: bpf: Leave out the hidden exit edge of a subprogram
without an exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139606

Introduced by commit e40f5a6 ("bpf: correct stack liveness for tail
calls") in v6.19-rc1.
Introduced by commit ee86148 ("bpf: Fix ld_{abs,ind} failure path
analysis in subprogs") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [939bb6270ee32cfef0631b30ff07a9e0b8806e64]
stable/7.3: [046cdb35953063b5d38fa7de541c0bb86011feb2]

CVE-2026-139607: bpf: Rebase the exception callback subprog when dead
subprogs are removed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139607

Introduced by commit b9ae0c9 ("bpf: Add support for custom exception
callbacks") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8608ec8e981974b18834e2d67ed39638a9ec2e63]
stable/6.12: [2aea71e5eaafa8a07cd72458a5fe9d8b3d917484]
stable/6.18: [8c22349f05366cd5ab04c16ed8132e570f0fe2e6]
stable/7.3: [1969470a530e376e87e9497a00ff25e32da922e1]

CVE-2026-139608: bpf: Bound the number of indirect jump edges in a program

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139608

Introduced by commit 493d9e0 ("bpf, x86: add support for indirect
jumps") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [57f6eca2f63b46dc9526e040cb419321a5013564]
stable/7.3: [10c336564fff4fba166280230b7b874154021879]

CVE-2026-139609: bpf: Avoid quadratic successor rescan in bpf_compute_scc

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139609

Introduced by commit 493d9e0 ("bpf, x86: add support for indirect
jumps") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3852e19cb9547ffdf9e3fbf3c8decd2c78c85217]
stable/7.3: [52d22cb53e0ec27c898e5921f6bab93df69d65ee]

CVE-2026-139610: hfs/hfsplus: serialize B-tree close against folio release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139610

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dce0e0248205bb3dc5b4c6793cd2ecb453152259]
stable/5.10: [bc2955a1f757a53206d4df7fdfcebc9c9d3c831f]
stable/5.15: [06663fea795aad27ab24f480dacd3e8213d40925]
stable/6.1: [41daf8439db9087a4a57dedfceefc49eb45437e5]
stable/6.12: [586fff868a2f9efa47fef09227b38d1fe4b6123d]
stable/6.18: [170fada4a1781effac912d7e3e368b91745a841a]
stable/6.6: [25cc86f0dfaf7d5366fe2dc5aa4302f5d0b87a05]
stable/7.3: [b57bb1f1df39aa175cbfc68b86a4d00249ac1390]

CVE-2026-139611: wifi: ath12k: fix skb leak on monitor PPDU ID wraparound

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139611

Introduced by commit 72bfbf1 ("wifi: ath12k: add support to reap and
process mon dest ring") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [97b144b82e2388efef1f78269626d61de0480feb]
stable/6.18: [a453c6fa39d5f47d283c60e03e2eb7044dbc286c]
stable/7.3: [023df2c07566b1e6d0d4e63fb09233b4bef260ea]

CVE-2026-139612: wifi: ath12k: fix stale tail_msdu pointer returned
from mpdu_pop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139612

Introduced by commit 72bfbf1 ("wifi: ath12k: add support to reap and
process mon dest ring") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1a10a558555072dba8510ded23a9174b2a00d079]
stable/6.18: [3b310cba823d61cbd18deb45c5e6819c477fa0e6]
stable/7.3: [a5354898b32b2c368dcf09c7500410348ba70cee]

CVE-2026-139613: wifi: ath12k: free pending MSDUs on duplicate mon
link descriptor

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139613

Introduced by commit 72bfbf1 ("wifi: ath12k: add support to reap and
process mon dest ring") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d8e8eac3fcffc114a79f7d07d7cb73cc16645381]
stable/6.18: [7e1740e12245e6c648fc378ddcd69f435e66a493]
stable/7.3: [447f3d8ac0dbd565435535cc67ec3584d28a70f6]

CVE-2026-139614: mtd: block: prevent reclaim I/O during request processing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139614

Introduced by commit d5ba1c8 ("mtd: don't use PF_MEMALLOC") in v2.6.33-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d498b2ddda99eed28cde177b1620dbcea246a1c4]
stable/5.10: [7bf9b7abd92cfd237003c1587dd24aef7d15ee8f]
stable/5.15: [940c60048d8b0c93ca798418cdc996d076c42b5b]
stable/6.1: [dc188de1ba3e10f8c234b5bc3c64e2d0159cbf7a]
stable/6.12: [2ff609c66f9d6cd9f2462186331343d97e18a6aa]
stable/6.18: [b9474d60eba5e8b73ec51a791c34cb0adb0a1649]
stable/6.6: [f791e81b0811cc9d233da667e48923aa96823a08]
stable/7.3: [f1ce933dffb4e051a41e66bc77eb022d9d0fce5b]

CVE-2026-139615: vfio: Reject a second cdev open before mutating
shared device state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139615

Introduced by commit 839e692 ("vfio: Make vfio_df_open() single open
for device cdev path") in v6.6-rc1.
Introduced by commit 5fcc269 ("vfio: Add VFIO_DEVICE_BIND_IOMMUFD") in v6.6-rc1.
Introduced by commit 86624ba ("vfio/pci: Do vf_token checks for
VFIO_DEVICE_BIND_IOMMUFD") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [258ba46543abdd36844f04bba8b4022a5731d873]
stable/6.18: [e5026289a555bc89647dd6476b8ab86556cf7adc]
stable/7.3: [52478ef75b37c264991119612ca06cb5217e4189]

CVE-2026-139616: platform/x86/intel/pmt: complete pcidev to device update

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139616

Introduced by commit 353042d ("platform/x86/intel/vsec: Switch
exported helpers from pci_dev to device") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [b86e5062cb881f6e5c1ddb8913c1357a9508f6db]
stable/6.18: [6cf5184cef19de8dab99abda819a99df3c24b7ca]
stable/7.3: [b1532bb3f5715ddf9a87a53bb468f0cd52355e69]

CVE-2026-139617: fuse: zero the correct range on a short read reply

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139617

Introduced by commit a4c9ab1 ("fuse: use iomap for buffered writes")
in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d0a079b5b94bf5e10f1c00bd092eda0333782037]
stable/6.18: [9797c6738718dadcf3d0fe8b303182add22a9ccc]
stable/7.3: [9d9ccc96361973dd63a45069cb2b880b6c22132c]

CVE-2026-139618: bpf: Fix uninit read for helper mem args on partially
spilled slots

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139618

Introduced by commit 354e8f1 ("bpf: Support <8-byte scalar spill and
refill") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [b3861495d2b2f7459cddf49e63fa0758ba430583]
stable/6.12: [169884f932924796d6947fc6adcabd5fc2d92575]
stable/6.18: [e81530cbce0b751936d962cabe43a8436aaae109]
stable/7.3: [f3bd942493c912fd84a5c3fe57b7ea31083988b6]

CVE-2026-139619: powerpc/ftrace: Don't restore r13 during ftrace_regs_caller

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139619

Introduced by commit 1530866 ("powerpc/ftrace: Add support for
-mprofile-kernel ftrace ABI") in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af5f0870883ae4aea7f668d06cbb7ad0e12824c8]
stable/6.12: [6ea49e208b40bececc246dbe3f9e804b07a5eb78]
stable/6.18: [d4c2840ee6b10543a03a3e5c7259df6cbdd4509c]
stable/6.6: [366922b28c204239e152c2f93ddcc78ef6427c33]
stable/7.3: [7880dfae923cdf3176e3b5e071c5ca5b1a5f3693]

CVE-2026-139620: bpf: Fix uninit read for non-fetch atomics on
partially spilled slots

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139620

Introduced by commit 354e8f1 ("bpf: Support <8-byte scalar spill and
refill") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [5a84b4424db8ae07f0ac682ab031c37a91dce50b]
stable/6.12: [38a9243936ffec136ea1f2fc7747b7ebce190fa7]
stable/6.18: [a2021a80256fe24a2146718033600b3a19fb1f24]
stable/7.3: [d0abc2bedda3d901985d5be62cab8c16f796c35e]

CVE-2026-139621: bpf: Don't converge a loop on an iterator that was created anew

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139621

Introduced by commit 06accc8 ("bpf: add support for open-coded
iterator loops") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f3ee3516305da3043f1787e3890381a54151730]
stable/6.12: [f5d3e5382dbca1a639fe124a38acd526155a5103]
stable/6.18: [fe416645a7c67cd7d1127ea707e7027145ddf2c5]
stable/7.3: [cc3ad4a2f4812f1efeb6fff6eba6260f8fc6faa6]

CVE-2026-139622: bpf: Fix overflow of jump offset in may_goto expansion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139622

Introduced by commit 011832b ("bpf: Introduce may_goto instruction")
in v6.9-rc1.
Introduced by commit e723608 ("bpf: Add verifier support for timed
may_goto") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a12a00f6c5dba70a6d908fe27a3c980d42b9515]
stable/6.12: [90bf9ec4c063f478a0a822f664b819eb0a7b4a00]
stable/6.18: [cd6f4f06637dff4df789ff733585c93ddbec8fb8]
stable/7.3: [65014bb72d9ad73118ca2fe1936e1847b4556762]

CVE-2026-139623: bpf: Adjust pc-relative insn copied into its own patch

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139623

Introduced by commit 011832b ("bpf: Introduce may_goto instruction")
in v6.9-rc1.
Introduced by commit d6f1c85 ("bpf: Fall back to nospec for Spectre
v1") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [67a3b916a7ae7c1a6bed08555417d444de6f5838]
stable/6.12: [e254b23685ce3638605c0a80a72fcd8e9a9515d4]
stable/6.18: [e76fc81e1f1494ee117be80ce843737aa7957371]
stable/7.3: [c4a3a9f737e728fee10a1b9353bbfc89f04040d6]

CVE-2026-139624: bpf, x86: Fix timed may_goto with private stack

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139624

Introduced by commit 2fb7618 ("bpf, x86: Add x86 JIT support for timed
may_goto") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bb83425b3cdcb7bb3c629598a4d5efad9cc80733]
stable/6.18: [1545deb8c5266812cfb4f355fbdb8436bbae83bb]
stable/7.3: [f430d4a1c8c631a5f264f5d9df41bfe859155679]

CVE-2026-139625: spi: rockchip-sfc: skip DMA cleanup in PIO mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139625

Introduced by commit ee795e8 ("spi: rockchip-sfc: Fix DMA-API usage")
in v6.18-rc3.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [926f9c44a76fe9e722180d0804c607c6cf1ebbb4]
stable/6.18: [697cb8e7095cef461965dc143b0b6f77164b1634]
stable/7.3: [66d30f7c9062e5e5bbd2c6999c371fed0cac5cf6]

CVE-2026-139626: ASoC: fsl_asrc_m2m: fix pm_runtime usage counter leak on error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139626

Introduced by commit 24a0171 ("ASoC: fsl_asrc_m2m: Add memory to
memory function") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5626653a4bdf32812d66b970860677cd9d7a2190]
stable/6.18: [15f50c070517fd48b86cadd13d22cc76e2fa2e0d]
stable/7.3: [e4d1875102188d9192af0c112c563f4484314437]

CVE-2026-139627: ASoC: fsl_asrc: check the second front-end DMA channel

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139627

Introduced by commit 3117bb3 ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI
and platform drivers") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4136c0d69ead737197af741e20edd1c3574f6b4]
stable/5.10: [d4cae41e3b573068a7aeacb8e65b1af66d78a50b]
stable/5.15: [da03ee3e809ac41deea54a431a6201e502aab692]
stable/6.1: [74f8075dced2668fee6b77e81d9f7160c7d5e7cd]
stable/6.12: [4210dff394f4cfe8a7c7cd1775568c8a2043440e]
stable/6.18: [2b7c5287aa8d254f951c156ed4b5ced1fa485d8e]
stable/6.6: [badf11a87b4f92af309d169e6681d93b419fa282]
stable/7.3: [30e41eb238bf0851a94467b20490fe16b2a7cc52]

CVE-2026-139628: bpf: Adjust bpf_func to account for CFI offset in
bpf_jit_free on riscv

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139628

Introduced by commit e63985e ("bpf, riscv64/cfi: Support kCFI + BPF on
riscv64") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [93df8ae3267f19bf0c1135d26a0e21145dd0ea1c]
stable/6.12: [bc6c4dc3d16d64bd51fa9e8629e0db199bf857be]
stable/6.18: [6d256cd19d8c9fe49ece8a398ff78e55719626ee]
stable/7.3: [b31fef1d42ddcce4670e172eb9a381fcddbd051c]

CVE-2026-139629: bpf: Check fastcall stack contract once for all stack accesses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139629

Introduced by commit 5b5f51b ("bpf: no_caller_saved_registers
attribute for helper calls") in v6.12-rc1.
Introduced by commit 5da4a9f ("bpf: Preserve stack initialization for
generic output buffers") in v7.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ec3a69e7c021cd826be8886ba6af4ee3147788fb]
stable/6.12: [6acd70ced460317eb8d0dd8b5907b65292c59a42]
stable/6.18: [31594d4872dfdbad767e67fcc74bcd0a31f02150]
stable/7.3: [f19a6264a62b910332a61523177b3cccf4bab46d]

CVE-2026-139630: accel/amdxdna: Preallocate hardware context schedulers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139630

Introduced by commit aac2430 ("accel/amdxdna: Add command execution")
in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7afecd54296cf7ad6fa36f692d2a7427e32f25d]
stable/6.18: [e76d6740254afede99334d965ea9b22c4b34a30b]
stable/7.3: [d7957565e05797d1eb3ba7d3c585af17303d4717]

CVE-2026-139631: mfd: intel_quark_i2c_gpio: Manage the fixed-rate clock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139631

Introduced by commit 60ae5b9 ("mfd: intel_quark_i2c_gpio: Add Intel
Quark X1000 I2C-GPIO MFD Driver") in v4.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14a7cf1a3730c7c2393ef5a226e90baf61aa8a9f]
stable/5.10: [44be878e528403a5071cad3b48fbec8bc4118fe8]
stable/5.15: [41891a4b9e0df9b5472232433d40fe0e3bd52713]
stable/6.1: [3461a265d320785cef1fb52f2d89a5ab61be55ae]
stable/6.12: [27a68321f7b12c06190ecbbe5a5c55e931715151]
stable/6.18: [d11987d62a80fd041fb911c742e467fc58dd6c45]
stable/6.6: [c6481666349b23cd1793d353bc37e34815f45bb5]
stable/7.3: [72ced17fa98c6e8dd68503d060a22dbe1dcffb8d]

CVE-2026-139632: mfd: cs42l43: Move cancel_work_sync() into remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139632

Introduced by commit 0f35dc4 ("mfd: cs42l43: Use devres for remove as
well") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86bcfdc6f1e1f8943fbe12256b3c89a66ebbad03]
stable/6.18: [9e546376544a2af3dcdc5656877f1124db47f6cc]
stable/7.3: [f0f44dd03f6e5e6145f5ee448e09d631257e2b54]

CVE-2026-139633: ext2: drain in-flight DIO before buffered write fallback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139633

Introduced by commit fb5de43 ("ext2: Move direct-io to use iomap") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e2ef9f221e142ed19d874a71b2cae7fabbaf138]
stable/6.12: [1f192a4c57a70533f4fd5fbc80f87a11f39a88ef]
stable/6.18: [2762e8512892509a0b70b3230f3724c817899d42]
stable/6.6: [5f804358ab8820a4c299c85b0e7400cbdc5dbc5c]
stable/7.3: [57ee70b22dc750290dd504d814b952737a0f870b]

CVE-2026-139634: leds: class: Always protect brightness_show() with led_access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139634

Introduced by commit b819dc7 ("leds: core: Report ENODATA for
brightness of hardware controlled LED") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6887f40dadb5a263de1d9e4b5517400c08089d35]
stable/7.3: [da9a0890591e37e648a4ca9447d7ac3a5c3aab99]

CVE-2026-139635: bpf: Keep target extended until its last freplace link detaches

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139635

Introduced by commit d6083f0 ("bpf: Prevent tailcall infinite loop
caused by freplace") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [c43c348a84460b003fa757dd43d8c89848ae220d]
stable/6.12: [49e6b0de165005abfbd167ba5e62076a4898b85e]
stable/6.18: [0743d6510161be50143e52cb91fccd4868f7f048]
stable/7.3: [6403c2d2503edda61c24b75b178b62b558232a59]

CVE-2026-139636: HID: Intel-thc-hid: Intel-quicki2c: Use hid_safe_input_report()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139636

Introduced by commit 0a3fe97 ("HID: core: Mitigate potential OOB by
removing bogus memset()") in v7.0-rc5.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [48c72318ef1e9017b6c34cf73eed453d0dc9c2d4]
stable/6.18: [8836f2dbac0f8f9ad352ad2312a36eab47493021]
stable/7.3: [f011c23a7ed77777ee614c4355703d47e29dd05d]

CVE-2026-139637: serial: sh-sci: Unregister UART on sysfs setup failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139637

Introduced by commit 5d23188 ("serial: sh-sci: make RX FIFO parameters
tunable via sysfs") in v4.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c5b33c86d86da3ccff8c05e2a28719e3ec933f70]
stable/6.12: [ea3964844d40b97d8947d39d52c83acaca8e6967]
stable/6.18: [d45fdbc01e0541f4fb28c9644522b98a732e7c4f]
stable/7.3: [084c328f680811fe65d013d1b09d7f329e256fa4]

CVE-2026-139638: serial: 8250_mxpcie: take the line settings from the
new termios

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139638

Introduced by commit 55edf85 ("serial: 8250_mxpcie: enable automatic
RTS/CTS flow control") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dda3502cf1838f806b90405a127ec2e66c885c9d]
stable/7.3: [54768ab86bb7ff7c315567bd5be8803fe2d69ae4]

CVE-2026-139639: serial: 8250_mxpcie: only unregister the ports that
were registered

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139639

Introduced by commit 0481a04 ("serial: 8250: split Moxa PCIe serial
board support out of 8250_pci") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [39eaa90b6bd1dbe147c90c345796bc042080d80e]
stable/7.3: [634489424217836868b6c7c379c8b1470f6f9c61]

CVE-2026-139640: serial: 8250_mxpcie: set the driver data before
registering ports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139640

Introduced by commit d21a150 ("serial: 8250_mxpcie: support serial
interface mode switching") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [27ca9a81485f179aac83d25fcc3234bc927fa17a]
stable/7.3: [0f040e2f8a186e008517c7f952de71422b78b607]

CVE-2026-139641: media: staging/ipu7: release ISYS firmware resources on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139641

Introduced by commit a516d36 ("media: staging/ipu7: add IPU7 input
system device driver") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [628a575c99e767d6fac81215fca1190b61867148]
stable/6.18: [c96e672a5fc6158e5f5a4b1ba09d6049114a8f94]
stable/7.3: [07941e3d31c2c61b8368a5e97f05ffe525fa24e8]

CVE-2026-139642: swim: Fix buffer overflow

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139642

Introduced by commit 8852ecd ("m68k: mac - Add SWIM floppy support")
in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a54870a4ae4962acf341eb6ca010cae02af1a6ea]
stable/5.10: [f7c4e7e402fc2b4b74679119a8ad42ea28b3cdff]
stable/5.15: [ec567485ac9f46d2cfaa0c444a3ddd03be8836e5]
stable/6.1: [382147d4bf4fc371ae1c9beb892dfd6aacabc6b4]
stable/6.12: [29381bf1af7faf118cbb90b2a00e7fef7992417d]
stable/6.18: [b2f91fb5087c49828ea61da2f95263a1ff14872c]
stable/6.6: [504285224519be0f39e01da9fbabfc8d69b60871]
stable/7.3: [759e236477c30e75653dc050f18ab3d1c5127c9c]

CVE-2026-139643: RDMA/mlx5: Guard steering anchor resource destruction
on create error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139643

Introduced by commit e1f4a52 ("RDMA/mlx5: Create an indirect flow
table for steering anchor") in v6.4-rc7.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [193aaf5b57f05d9f0403cfdaff3eda3b8d11ec13]
stable/6.1: [afbc6bff250f559dc9819d3f31dbe937b2aca484]
stable/6.12: [d15ce29a39c451ed8bcd5ef372e49c34243c4491]
stable/6.18: [a6fb382415a32629042aacbd85fcb0cdadd248e9]
stable/6.6: [39d752171624b537daf283d5a41f5300e6888632]
stable/7.3: [eb5d045307b4e1cb1a3235c7c8edbdd45ff45523]

CVE-2026-139644: crypto: ccp - kill v5 IRQ tasklet during teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139644

Introduced by commit 6263b51 ("crypto: ccp - Change ISR handler method
for a v5 CCP") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [67aefeccc4101a93627f36abbd049f191b54f903]
stable/5.10: [3f0126fc07b9c1e249583456e3179a73559b0dba]
stable/5.15: [93d0265ad565d1dfd7469d2b764d569155d179f7]
stable/6.1: [e05c23a082b9b11d5a57ae22ed91682c48e943d3]
stable/6.12: [911fc65d09a9a04a5daf1bb255f325e4f9eb1303]
stable/6.18: [6ee8cf2b388c082e089f3c4a30f47333e69a3c07]
stable/6.6: [8b011913fe67cde572ce674ae12321203d60b820]
stable/7.3: [209f93071f9a0629f48177c9e2674ece3d86249c]

CVE-2026-139645: crypto: ccp - kill v3 IRQ tasklet during teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139645

Introduced by commit 7b537b2 ("crypto: ccp - Change ISR handler method
for a v3 CCP") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b72a639bdee6e07d8091718ac3e451d9c5cba1b5]
stable/5.10: [d0acd7081488cabc30032ec255b68065c33392db]
stable/5.15: [102f5a8dad7718572e70c195c849a42bb84b099b]
stable/6.1: [92f135498477dfc5965a94fc78b5b727b3771586]
stable/6.12: [690bae9fb05ce246447c9dc8e7bff649363264a1]
stable/6.18: [f923a7f104bf2db1d178e8ea474a31614df21c0f]
stable/6.6: [f57da76e4548b1494798b27fa799360c2f176bf8]
stable/7.3: [f1adaa09e9c15c000a860f2961fb6ce0d5b719af]

CVE-2026-139646: crypto: ccp - fix SFS ioctl race against device teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139646

Introduced by commit 648dbcc ("crypto: ccp - Add AMD Seamless Firmware
Servicing (SFS) driver") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [de4929b47683ed22d8c05f68d2d0f0cfd95b90a1]
stable/6.18: [54a7e3828df45fdb85ea5a1e79a94d4e95b78823]
stable/7.3: [6beb23aa2ec4c64f477d1c8e419c7e7da7046f26]

CVE-2026-139647: crypto: qat - hold cfg->lock when accessing config sections

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139647

Introduced by commit d8cba25 ("crypto: qat - Intel(R) QAT driver
framework") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cb3a1364fed9ea7b063e3ae026177a145abb5940]
stable/6.12: [1686fb8e8abbd3994952a7b3762683f86cc1d579]
stable/6.18: [7eb8b19a140ac4feeb0acb2b3e7077fc8c5fbef6]
stable/7.3: [0b3ae981c8f95f22f412d2f5933e453529a44ca8]

CVE-2026-139648: crypto: asymmetric_keys/pkcs7 - Check all signers
before waiving authattrs rejection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139648

Introduced by commit 91db696 ("pkcs7: Allow authenticatedAttributes
for ML-DSA") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [553c623a12f4928a2889cf1bba0bd8885f0bdd4f]
stable/7.3: [58f4a4d9a6663df4a1c8f2ceb7f046dd21471cda]

CVE-2026-139649: crypto: asymmetric_keys/x509 - copy X.509 TBS for
data signature algorithms

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139649

Introduced by commit f3eccec ("pkcs7: Allow the signing algo to do
whatever digestion it wants itself") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2618f76b277cef3df8ebdff403b05705f5f8a36d]
stable/7.3: [2ce5faae61b98545210e6a6b77f3df0f81656fcf]

CVE-2026-139650: RDMA/mlx5: Fix RQ resource reference leak in mlx5_ib_wq_event()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139650

Introduced by commit 312b8f7 ("RDMA/mlx: Calling qp event handler in
workqueue context") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/5.15 stable/6.1

Fixed status
mainline: [65f3eab431944415bbe5e3af1bbb2736d4bb1523]
stable/5.15: [4e7c68d46b916158df81e1ec0d75e32c529719f8]
stable/6.1: [c22d1cd776903de9c1a78d528414498f9ba48248]
stable/6.12: [7264009349858a76eecd0e637a770094ee28440f]
stable/6.18: [b63c7cbaaedc008d4a18fa6ccb0368287d440962]
stable/6.6: [3fc8a963210fce6e25d4f5cfb72b263304f1089d]
stable/7.3: [df010caab99585afa663e5b87dae9fd04c7e155d]

CVE-2026-139651: RDMA/cxgb4: Fix skb reference leak in rx_pkt()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139651

Introduced by commit 1cab775 ("RDMA/cxgb4: Fix LE hash collision bug
for passive open connection") in v3.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5eb6ecb612841927b5ede554a0e9d88240934282]
stable/5.10: [13363920a0207d2b90060049efe44e3d00fa52d7]
stable/5.15: [fc2128d89c1f9233e77bb12f9cac59b3a49a29fd]
stable/6.1: [55cc013765386f8300a47f479bada68f29b816a4]
stable/6.12: [76cbf3e63bd8effaa86754f572afa3a5f61602a9]
stable/6.18: [46f4a6d8936a683a122f2b1e1441d6e2991fdea8]
stable/6.6: [864f0d260c186cb81ca3eaf93dce24dad943c1d3]
stable/7.3: [abc28da3536a2b78d8ffe84363e361aa2b1b8f0f]

CVE-2026-139652: RDMA/irdma: check vport device allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139652

Introduced by commit 2ad49ae ("RDMA/irdma: Introduce GEN3 vPort driver
support") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a770e6a64d66fc3a7317669ecca9773d8339ead]
stable/6.18: [c14dcea70fcf50a6a35124e0ec42133a189dd8f6]
stable/7.3: [5167b08e1b62c6eae9695b78e72c549aa75fff9c]

CVE-2026-139653: wifi: rtl8xxxu: unwind incomplete receive startup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139653

Introduced by commit 26f1fad ("New driver: rtl8xxxu (mac80211)") in v4.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4c58fb8944a2cfbe5506534de0cf58646408d31a]
stable/6.12: [6b453e5e9af4edb5d329adba00b15dd0b3efb5ec]
stable/6.18: [29c3da645c759b12147f9509b6aa638edebb7750]
stable/7.3: [d00fde10a30d6501e4756f8481da95fa30f421bd]

CVE-2026-139654: wifi: rtl8xxxu: free RX skb when URB submission fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139654

Introduced by commit 26f1fad ("New driver: rtl8xxxu (mac80211)") in v4.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f7edf4e8584c87e3c478c6dd87c08d51b5157c2]
stable/5.10: [0d6b73c669d1369fe2912edd044b458a3bdcb5dd]
stable/5.15: [b0885d221d89d5f3d580d048f61ba35683ec3c25]
stable/6.1: [a9eae58bff7be0b9c77d85cc796920a0d2964616]
stable/6.12: [2f27788dbb64ea0203fab966c84d8863c613c442]
stable/6.18: [1d88864ddccac9153b9584d0e132c8e4efff3120]
stable/6.6: [a43bf4fac3bc22483c4f0069d5f017ee641f5bf3]
stable/7.3: [d3aee1acbf10dad42246c194cc192ede6b562bf7]

CVE-2026-139655: leds: st1202: Do not set brightness from atomic context

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139655

Introduced by commit 2592303 ("leds: Add LED1202 I2C driver") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ec35fa181981b4b9581b3dae967bac7ed82c89c]
stable/6.18: [e864466082a7fa35628d978846c22f2fa186e867]
stable/7.3: [b6a6e9be5a2bbecc64781f4aed2d410b7164a560]

CVE-2026-139656: leds: st1202: Take a reference on the LED firmware node

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139656

Introduced by commit 2592303 ("leds: Add LED1202 I2C driver") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5882de94edf7a53812a76a882a95e1e86d7105d9]
stable/6.18: [484f13fc8c23dfb460836b31c73145cbf7f31f61]
stable/7.3: [9f76fdb33f1ce78d8ef41a0f912f42113c7dd253]

CVE-2026-139657: mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_locked()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139657

Introduced by commit 3faa52c ("mm/gup: track FOLL_PIN pages") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da01399b90a73cd00b502f7903fa5acbfac4a103]
stable/6.12: [d557cd126601a73a8756b0b18e1aadfb702df67b]
stable/6.18: [47f5b21856845382e6e0f4b74e6f93165e1f49bc]
stable/7.3: [4dc46f3c9a44bd1a6ab41d7626abb0992283afb4]

CVE-2026-139658: pstore: reject persistent RAM zones too small for the
buffer header

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139658

Introduced by commit 404a604 ("staging: android: persistent_ram:
handle reserving and mapping memory") in v3.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1b30df8662ac85a6759be4332f3bec7e3cb28efc]
stable/5.10: [184af306c66bc32f95222fc20b9801425913da7a]
stable/5.15: [981d4e280d946bb9bb44d83a9dcfc349e94c7b00]
stable/6.1: [b26d807702eadb46be730f5e96bfe7df0e656259]
stable/6.12: [1edcca0c7aed5dea45d625f1ef66e94d824b27db]
stable/6.18: [ae15c01c2f7211eb475e2d376c5a8434937133c1]
stable/6.6: [b1e677c18ba6c194fa247ac0f095417cf492a0eb]
stable/7.3: [34fd79e5551c756443a13a6dcd1b9eb5de012d1f]

CVE-2026-139659: i3c: mipi-i3c-hci: Stop rings gracefully when suspending

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139659

Introduced by commit 8169587 ("i3c: mipi-i3c-hci: Add DMA suspend and
resume support") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9796ccba1254f6bd3b7e6b650ad28ffc56daf6e9]
stable/7.3: [daa154dea176fa5f95bcc5a989b9b09a06dd8341]

CVE-2026-139660: ASoC: SDCA: Improve scanning the SWFT during FDL

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139660

Introduced by commit 71f7990 ("ASoC: SDCA: Add FDL library for XU
entities") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4454102d6565afedfcde64b222595f067a5b7e93]
stable/7.3: [fe25c45c720bd7d8213d0af601748ca948622603]

CVE-2026-139661: bpf, lsm: Reject writes into the BPF LSM program context

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139661

Introduced by commit fc611f4 ("bpf: Introduce BPF_PROG_TYPE_LSM") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c42da1d3ba9d5067cf3f0676b98bcb3f5f9e3ce1]
stable/5.15: [6b810a303806b3a48c0d8cec99468956d15b8069]
stable/6.1: [23fd50ed3ae8ff501e90db8b253ee05992a0b563]
stable/6.12: [d37ac6eda751255a96a46737abbb526ada2a1017]
stable/6.18: [ab9f32e30ac4087a72070d8cc33809c02797e8ef]
stable/6.6: [ad74f678b76e9460193afc1683ba50ae5d2f6400]
stable/7.3: [63fa671681dc8f10d1f21032bc6da1c3398c782b]

CVE-2026-139662: ACPI: HMAT: preserve hmat_adist_nb notifier block

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139662

Introduced by commit 3718c02 ("acpi, hmat: calculate abstract distance
with HMAT") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [b1c75a77d494298b8dedf46062f2072239bbc33b]
stable/6.12: [eb61c67e39c4199d90b4f73177c828d39da335b9]
stable/6.18: [53cd5ea45858be023247ef0fc3063ddb5488b2f4]
stable/6.6: [6ad380d7d414230538cf49851dc29a93bdee16da]
stable/7.3: [3e56968aa1ce5de3ab1071db85cecba6eb4da98a]

CVE-2026-139663: ACPI: CPPC: Validate the _CPC package header

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139663

Introduced by commit 337aadf ("ACPI: Introduce CPU performance
controls using CPPC") in v4.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb345025f161d17fe7c8a6048c7e80e467fa8ddf]
stable/5.10: [f78e04b483fa4c56d47cf6dace5ae18b87f12189]
stable/5.15: [4fe19876bd7f6ac8fa435f45c071e1d5b9caf220]
stable/6.1: [edbdbc382784dd77d298f39bb1e362a67a8821ef]
stable/6.12: [c28e0f63fedff119d46da8d5a4f14341f6a42a1a]
stable/6.18: [eb15fb397152593affafe40ce0eccbcd104fe504]
stable/6.6: [d1ad6ce71c6d0f69314ec97274996c9250b4d597]
stable/7.3: [6e8a2a81e426bb9d98ef84fbad66510193bf7981]

CVE-2026-139664: RDMA/uverbs: Drop restrack ref on ib_init_ucontext()
failure in GET_CONTEXT

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139664

Introduced by commit a112341 ("RDMA/uverbs: Add ioctl command to get a
device context") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9dcacdc41083cccff74292851bf9fde999e0731a]
stable/5.10: [e845dc5fa35d90c28861c6a21063f7c73360af75]
stable/5.15: [7f0bac5c52cb3a31a674ca61c25cd0be2151a05d]
stable/6.1: [c50f84dd10f2b6a0d8fa203b08a48d4bb333a07f]
stable/6.12: [d1946ab6dbc31ac4fd87123c337fbabe4da539ef]
stable/6.18: [e47ea092ab3cc9f0074f141f749165c86de42171]
stable/6.6: [7b0cbff7c7e12586dbd55a8ac6a1133da0b7979d]
stable/7.3: [02e31eea7c929384b5efe2e80fa22fb42601724a]

CVE-2026-139665: RDMA/core: Fix swapped list_add_tail() arguments in
ib_add_sub_device()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139665

Introduced by commit bca5119 ("RDMA/core: Support IB sub device with
type "SMI"") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fad7b0dcb0821c0f201df3d85065145857a6f55b]
stable/6.12: [be81b0a758cd4ceb2ed75a944c32581f41d8efa1]
stable/6.18: [6aca113cd5e31ca5fdbdae3fec5369711c9a8126]
stable/7.3: [6061bdc4f5c7d910de24c033764d36ed64514ef2]

CVE-2026-139666: interconnect: exynos: Remove the PM QoS request on unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139666

Introduced by commit 2f95b9d ("interconnect: Add generic interconnect
driver for Exynos SoCs") in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [601a54f00723b0b653d76caf26a2a78482d95f00]
stable/6.1: [cf9a39f9fbaba8d6c81c5c8ecf40c7c72942bfb1]
stable/6.12: [e60fe0774515dc0e84f63c2f929927621ad2d251]
stable/6.18: [29380340e9428ee109290364bb4329030b7cbdc6]
stable/6.6: [cdbdd1a56892aa2a786157c9475e1794160c0df1]
stable/7.3: [59f3e115de01c561e926125dc14fde3d0ab4eba0]

CVE-2026-139667: crypto: atmel-sha - reject initialization without a device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139667

Introduced by commit ebc82ef ("crypto: atmel - add Atmel SHA1/SHA256
driver") in v3.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a9a2152d292fd0bc73814eb4a127278ee7dd3f6a]
stable/5.10: [9a65fd4a8824dba0a7885aa63782c3b4b00238ec]
stable/5.15: [c1e8b97c4b570dfb44ed2652ad657dc318a3975f]
stable/6.1: [3c90749d36a03316ec7c9a75286310341dedbc96]
stable/6.12: [df1ebd25bc065e437630dad97a1332a606c1bb2f]
stable/6.18: [7293191de9566966adcabd6435723c7d4c9876d6]
stable/6.6: [a74e2ed6867c51b412ce64ca7f7c5951459ae407]
stable/7.3: [3511253917b63b4504170d97abad970fd4b04599]

CVE-2026-139668: crypto: qat - fix active_devs leak on crypto alg
registration failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139668

Introduced by commit 9b2f33a ("crypto: qat - fix unregistration of
crypto algorithms") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [178829f1b5b259938188a10f4103fdb901b6435e]
stable/6.12: [3a880ae5b2af51b356ade94058e19a1311269f10]
stable/6.18: [2d542d1332979f959e1746b93b838c9ed276a750]
stable/6.6: [76309cbe017eb1d92c91b2d65f8c1004800b542c]
stable/7.3: [f4d507971c074cd608cf5385c7d77ddf98c04455]

CVE-2026-139669: cxl/region: Unregister the pmem region when the
bridge is unbound

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139669

Introduced by commit f17b558 ("cxl/pmem: Refactor nvdimm device
registration, delete the workqueue") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bb26797c08d408ea7e8d3625045f0fe28714a425]
stable/6.12: [6c112bc45f5b87229eeb569097b14b937552a55f]
stable/6.18: [e46c57c6503eeee46d925b2e09f963a5faa813f4]
stable/7.3: [08b4602dbac862678d7dafbba7a32de6a97cc863]

CVE-2026-139670: cxl/port: Fix uninitialized coordinates reported for RCDs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139670

Introduced by commit 5d211c7 ("cxl: Fix
cxl_endpoint_get_perf_coordinate() support for RCH") in v6.9-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [58b2b1ef28024093063de536c05aaea792226e24]
stable/6.12: [b268619830663c95e30e07f88c94682027228927]
stable/6.18: [093417edfa79208081fdd159f5f81d543dc66022]
stable/7.3: [3d0d0334dea6c6fe05176ebf80047f55f308cac8]

CVE-2026-139671: accel/amdxdna: do not warn when a sync request is rejected

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139671

Introduced by commit dbc8fd7 ("accel/amdxdna: Add expandable device
heap support") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [f2751f8754ae7ca0bba1a9536e153c8cc3aa4aae]
stable/7.3: [d20afbf0ca28fe92f7665857e10cf89ad36e5f5c]

CVE-2026-139672: media: ivsc: Fix csi_dev use-after-free in
mei_ace_setup_dev_link()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139672

Introduced by commit 765abb7 ("media: ivsc: Release csi_dev reference
early in mei_ace_setup_dev_link()") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f9be93338c2fbaffdbda4f89045e879932e827ca]
stable/7.3: [b0af3a1c14ac93c51a3061eabd7f69b3723bdd56]

CVE-2026-139673: drm/amdgpu/atom: bound the VBIOS date, part number,
version and build getters

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139673

Introduced by commit 29b4c58 ("drm/amdgpu: Add vbios info ioctl
interface") in v5.14-rc1.
Introduced by commit d6fa802 ("drm/amdgpu: Add vbios build number
interface") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.12

Fixed status
mainline: [aee05c455ad3e72df9a0591baf0b60da518800f3]
stable/6.12: [541e6dacf2a43d98451914a31fd6b9a62d47f062]
stable/6.18: [7c806bd9403535e8f7e8d266728fa82073e5f741]
stable/7.3: [7c6490b7c26bea152b3945280c09065117e80356]

CVE-2026-139674: drm/amd/pm: bound SCLK FCW range entries to the table size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139674

Introduced by commit a23eefa ("drm/amd/powerplay: enable dpm for
baffin.") in v4.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f35aa5c77f5fca20fc269d6221df19c7b96704a5]
stable/5.10: [4fc26611a8c65039f569dd7b15a1bcfac234d2be]
stable/5.15: [126909d75548ffca71edbacf108c1b6b0c5b5bdb]
stable/6.1: [65d9be4bd9587c3d6bcfda749c61dbfd792f793c]
stable/6.12: [737b47703046e440be4aad75c8ab256bbe8f9500]
stable/6.18: [5ad40ed9d6888cc4828808cf49bdf58ec5f48290]
stable/6.6: [a73e358809d769cf3c9711931d78859c9c748872]
stable/7.3: [21bf975597a11788cd324982181122945de44656]

CVE-2026-139675: drm/amdgpu: reserve eviction-fence slot at WPTR caller

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139675

Introduced by commit 7264bc1 (drm/amdgpu: dont pin wptr bo instead use
eviction fence) in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e6b21bce9d939b564e1f1c88a429cfa1fe66d3a]
stable/7.3: [6caf097214b892ef6e033c4a2795297a9633c338]

CVE-2026-139676: ASoC: SOF: amd: fix amd_sof_acp_remove() teardown ordering

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139676

Introduced by commit d948218 ("ASoC: SOF: amd: add code for invoking
soundwire manager helper functions") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db2167f2e3f72db64d01356cc9f2924d32fd5a51]
stable/6.12: [57a96fad19543c0670040fede6774a3d86107478]
stable/6.18: [939a0f3a4f9a05e51a1cdb44b914f00e1de8c6f2]
stable/7.3: [b885a3d6fa97519af7dd7cb102efb4a33e7e106e]

CVE-2026-139677: kernfs: don't hold kernfs_rwsem across dir_emit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139677

Introduced by commit 9aab10a ("kernfs: Don't re-lock
kernfs_root::kernfs_rwsem in kernfs_fop_readdir().") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [341c65579de5b632eb7913bb68b3e375eeeb3ddf]
stable/6.18: [a8c18ee33f5892e753e74001dcfb802a2f280831]
stable/7.3: [18972293f131ef82eaf45f44c5599c3998292dfd]

CVE-2026-139678: kernfs: don't hold kernfs_rwsem across notification delivery

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139678

Introduced by commit 400188a ("kernfs: Acquire kernfs_rwsem in
kernfs_notify_workfn().") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [23985e2b1f31623468244a2149b2388cda4925eb]
stable/6.18: [58d538ea9c854973999314a33a548c87743d1c18]
stable/7.3: [576c326a41e235b0c7fa916201ff8e4637b96e57]

CVE-2026-139679: md/raid5: reject a per-device size smaller than one chunk

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139679

Introduced by commit eea136d ("md: fix buglet in RAID5 -> RAID0
conversion.") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [370ca0760b18c64592a258bcb057ff0a2531aabf]
stable/6.12: [ffee6e3374c17a75cb4574a3fd289272dc64a090]
stable/6.18: [58a851e4fa0921f0293568a7031ff6f9193ad167]
stable/7.3: [45df58239521644da57fa99c264ed2f14e8f3f21]

CVE-2026-139680: md/raid5: setup_conf: Fix null-ptr-def in error handling path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139680

Introduced by commit 3418d03 ("raid5-ppl: Partial Parity Log write
logging implementation") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eba5f518701b1c7f2d883504f89c41611bd2de46]
stable/5.10: [241748f206c38042dc289944bfa5527a2a714f6d]
stable/5.15: [6786c076ef4ff85b0ec9e9a9558153599b8316cd]
stable/6.1: [c9fcd1bd5dc42f1cb2af5c08ea42261f383fd8ff]
stable/6.12: [0588354036c98f8d293f15462bbf0631b60bb9bb]
stable/6.18: [1acc56bd8896fe2bb1974fdc61398a4a40037a3e]
stable/6.6: [a11f75a0b24b761d50cf5d422e6b0776a3ce9006]
stable/7.3: [e12457f33c3a5bd1270db85b05bf97a75c273680]

CVE-2026-139681: md/raid5: reject raid4/5 arrays with too few disks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139681

Introduced by commit f63f173 ("md/raid5: use the atomic queue limit
update APIs") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d9bbbb6fafa22659ccd4d7ab94329a43c2632d0]
stable/6.12: [68b2d45568062fcdd94349f5a68cc1534d170354]
stable/6.18: [d59da066617f6193130b4597fbaf24a38c86784e]
stable/7.3: [14ddbcd6827b0ef354e989d85b36e3e1bb400ec0]

CVE-2026-139682: md/raid5: don't BUG() on an inconsistent reshape
state from the superblock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139682

Introduced by commit 91adb56 ("md/raid5: refactor raid5 "run"") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0669c7dbd1d375f279e607a24addc2f1dae2d4f3]
stable/5.10: [996c0df409b1cf2d4e9bb0dce0cb4ba0c1f50ed7]
stable/5.15: [c093f0dd9119bee681facb5af2efbe476945666c]
stable/6.1: [ef2a78ba818d0cd046c2f1614aebd200a26e01d6]
stable/6.12: [136a221544d919896a0f1bff8802eb51d0dff496]
stable/6.18: [57926a227a2d610f586b99de2638a02b72e99762]
stable/6.6: [50485f1be262c2085443662b4a8be084fa958b9d]
stable/7.3: [fa4122799a5bff6902848eafa00dc8e245ba261f]

CVE-2026-139683: md: reject v0.90 arrays with too many devices

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139683

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1a33a379e67853d6d778e6e80b214bdf1208f6f8]
stable/5.10: [47a8e61493c1caa56278b91ad1a3e30770adc70d]
stable/5.15: [4d740f67a253526bf57b9f19d01fb5fc489590c4]
stable/6.1: [d0ef3b2a0f47681739fbf0eedce561ad12cc249d]
stable/6.12: [5e95d1c63f7fa433599e45f9be7d62718bb55b9b]
stable/6.18: [85769c30a466da1394d072d3c5fb64745a780a18]
stable/6.6: [bd722d5849f7cdb8b9555efaaa8dd05bcd69891d]
stable/7.3: [b8d33418991fa5090962bf73bda68e776bd77e40]

CVE-2026-139684: md/raid10: fix missing wakeup in wait_barrier_nolock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139684

Introduced by commit b9b083f ("md/raid10: convert resync_lock to use
seqlock") in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f00eb0ff45793383d5a62db2d2aea63ada0ccdbd]
stable/6.1: [27aaca576330fe684c68138573f90a833c9cc330]
stable/6.12: [e762d39c0e7752b3c22169f9207f165c2ced26d1]
stable/6.18: [65b2f76974c766e47d21efa0581c2f05cbe486c7]
stable/6.6: [5c38283db79243df70afbc3ed553f4802616db14]
stable/7.3: [83d0ea5c10242f34a238ee1858161a2634541ce1]

CVE-2026-139685: staging: iio: adc: ad7816: Fix DMA safety issues in
SPI transfers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139685

Introduced by commit 7924425 ("staging: iio: adc: new driver for
AD7816 devices") in v2.6.38-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [69fa76f0af3414cc189c3b0b807cb59e327ecc00]
stable/5.10: [bc33db8baeebfa061cc1c998391629f016fc63fa]
stable/5.15: [ab1a3a906040d21ecc8552e20c21da53ebdf0d9a]
stable/6.1: [f86fcec514be94cbbb49cfc67b10809b8f739e69]
stable/6.12: [8a8145d566d71da3e4fe750df91a239f40e808ec]
stable/6.18: [6b1a74ae9038a9ace83e1091f29e77d3a657175c]
stable/6.6: [0d7a0fed2e93e45194c3da5e2d5b8edb5ac87f33]
stable/7.3: [96f269ae4b18dd0819d70fab7ddaabf6e28c7de6]

CVE-2026-139686: ASoC: SOF: imx: Prevent stack OOB read in DSP panic dump

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139686

Introduced by commit 58bb508 ("ASoC: SOF: Xtensa: dump ar registers to
restore call stack") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [48ed992bfbe53537ad1cbc8ad68f7031e7ac0af3]
stable/6.12: [e35950cde995226afa21ab8fddc4ec19a0cc5304]
stable/6.18: [bccd7689ee74497519b09d42fb3b288f4a367cce]
stable/7.3: [7e79f0a2da50e167b4ddb6b800a9a83a4b0a1585]

CVE-2026-139687: cxl/hdm: Reject switch decoder interleave ways that
overflow targets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139687

Introduced by commit d17d054 ("cxl/core/hdm: Add CXL standard decoder
enumeration to the core") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3696326ca14cf018788d64232a068fdf26b1ff31]
stable/6.12: [2bd35f247569de9f5158d89a8ef755ac48d91b00]
stable/6.18: [d78f2bbb536a6c813bcc61b03ebb634afa061e71]
stable/6.6: [b877b56f723509f6ee427f16f468e71ffd0ae8b7]
stable/7.3: [32833685fe18f9de96bf3ae674a5123c750245f8]

CVE-2026-139688: wifi: rtw88: sdio: zero the padding added to a TX transfer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139688

Introduced by commit 65371a3 ("wifi: rtw88: sdio: Add HCI
implementation for SDIO based chipsets") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b81ead28aeb1fd9bc3b0de4e20342b6b538ac658]
stable/6.12: [fba1a6719db6452493578728a07bb42b1f64b44e]
stable/6.18: [12564b689ddec554135833e2627691571d326007]
stable/6.6: [8146f118b6d3f573d946dca012a2d666e8b3ddae]
stable/7.3: [3c4b0c3f8cb95dff1366a215172670623e2e60e4]

CVE-2026-139689: platform/x86: Add ACPI_COMPANION() NULL check in
topstar_acpi_probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139689

Introduced by commit 3471415 ("platform/x86: topstar-laptop: Convert
ACPI driver to a platform one") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [17d0f874b1f8774c61ad495a4ad20ed8c829dfae]
stable/7.3: [112ca76f4b121af9733c915acc526efa5462294a]

CVE-2026-139690: RDMA/uverbs: Make CQ handle mandatory for WQ creation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139690

Introduced by commit ef3bc08 ("IB/uverbs: Introduce create/destroy WQ
commands over ioctl") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7d28791433d373ecdab7b00f60ddb504e858e0a]
stable/5.10: [9868640051c658177940cfc84b03fe240b923faa]
stable/5.15: [bc05ef79e49b3769166cf7c5b060a13f0ac131fd]
stable/6.1: [07ae50277ceeba69a2b455f6ae49794c20bdcb79]
stable/6.12: [70196f924d426c6e629df6060324a7cc278142c5]
stable/6.18: [502a0c757980a46ad14bb6c4c0f8f1acf3ed3510]
stable/6.6: [c7a4a6dd570945e4bb5df31c9daf80a7d7996c06]
stable/7.3: [8ea9ed46b383781c8a4a8c4f7a94006a037556ce]

CVE-2026-139691: RDMA/rxe: Use validated num_sge in local buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139691

Introduced by commit 22b8fbd ("RDMA/rxe: Fix TOCTOU heap overflow in
get_srq_wqe") in v7.2-rc1.
Introduced by commit d6ab440 ("RDMA/rxe: Copy WQE to local buffer in
non-SRQ receive path") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [a4368022a3ac5324356ae8d88e3a42d115956fd6]
stable/6.1: [bbadac94c3d51400182f6604e8cb721490713490]
stable/6.12: [d5f9a0ad940f1d7eb55e1397e668f8efb5c66f2a]
stable/6.18: [718fe137c0057c7a56204e3a677de4f9dbacdd1d]
stable/6.6: [036a24afc6bd194cfbbe506ac6f4b6d11810192f]
stable/7.3: [d53a8bf76833bdd93f643b0a715eb5b2b4ff06d6]

CVE-2026-139692: memblock: reject non-page-aligned reserve_mem regions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139692

Introduced by commit 8375b76 ("kho: replace kho_preserve_phys() with
kho_preserve_pages()") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5728d3523f12826a2b180c1c5738f74e33197e14]
stable/6.18: [b6f33bd539e604a43be8a73f6da6bc9f8f40d45b]
stable/7.3: [3e0667a0a342d61bdf36355b8723a1c57095dd37]

CVE-2026-139693: f2fs: fix to record both APPEND and UPDATE ino entries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139693

Introduced by commit 314c9e4 ("f2fs: call __add_ino_entry out of the
eviction path") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06768d77ed956b4bf0b588fcff2fae8cfcb67269]
stable/7.3: [a5055b4865f510b02e97dbac31408244785739d4]

CVE-2026-139694: f2fs: quota: fix stale lock holder on remount failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139694

Introduced by commit eb85c24 ("f2fs: quota: fix to avoid warning in
dquot_writeback_dquots()") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [3f140a60c92a5e2e9885adac70cd3686ba4ee19a]
stable/6.12: [36495467cf1f1ccf541a3d57a811b366faa7c273]
stable/6.18: [c602d781630a5c55ddc4d414108aa7ff24e4de53]
stable/7.3: [f69b6cbb7f9bdc681d5b11bcd8c5ba133f8ab3d6]

CVE-2026-139695: wifi: wfx: fix use-after-free of the cooling work on
device removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139695

Introduced by commit 1d52d29 ("staging: wfx: add support for 'device
too hot' indication") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [17402a869778f6c17b88fd360d7a96378779f97c]
stable/6.1: [e7ed604396e274f0e88576cf570bb9428b25e002]
stable/6.12: [7f707686e6c33085727efa3d06b1d032ced70c16]
stable/6.18: [2685883657ae157ceb6ef961da6075e8e21e9f8f]
stable/6.6: [d7b2899be9b8d0205f32d4982dcc862bf1a25c43]
stable/7.3: [5435c507d45de6930e9754ce7b66a51b242741e7]

CVE-2026-139696: ACPI: video: Fix backlight unregistration ordering

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139696

Introduced by commit 67b662e ("ACPI / video: seperate backlight
control and event interface") in v3.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46577d36611953d1b99e86493289cfc824116ad2]
stable/5.10: [a1a309d193c2be1d7e6efeffce1305f804c1efac]
stable/5.15: [5ec766c29cc5c6cce9a10e0a595c6570a645a947]
stable/6.1: [0d3b5c265e8b6d5f6c0a5f6b20841bc03bb89ab8]
stable/6.12: [f50da94435c403e9980604652ecccca7396d1587]
stable/6.18: [9938f80b7d7f31c13514f9a62f296da2c2a02bdb]
stable/6.6: [55831666a36df72e9b4e415e52a241b8abb327bc]
stable/7.3: [f0de36889ed8c6535c0cbf58746cf7534c78dfa1]

CVE-2026-139697: ACPI: fan: Fix memory leak due to leftover
devm_kcalloc() argument

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139697

Introduced by commit d91a1d1 ("ACPI: fan: Use platform device for
devres-related actions") in v6.18-rc4.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [2cf65d00347005eccf9a24801783377d7f920021]
stable/6.12: [8160811079129f96290caa354eda0e7649305414]
stable/6.18: [615db7a9c7130aefd9f09eaa63f27cd78a33f9ad]
stable/7.3: [755c4d87215134d00d66355ab1f36c4c53c629e4]

CVE-2026-139698: virtio_pci_modern: move avq cleanup from reset to del_vqs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139698

Introduced by commit 4c3b54a ("virtio_pci_modern: use completion
instead of busy loop to wait on admin cmd result") in v6.11-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a12d96dd863cb23eadf07d8845e961580b5fcdf]
stable/6.12: [62a12571c144cc551ada72847c2b3c4c78fc14d1]
stable/6.18: [70e410a3a64bd8c5643763a9613a3c87e4c8b3b1]
stable/7.3: [91a626e5479464fb4fa6c5bd649568458c5c588f]

CVE-2026-139699: virtio: synchronize callbacks after device reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139699

Introduced by commit c46eccd ("virtio: document virtio_reset_device")
in v5.17-rc8.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dd75508e6fe77116589c49658d0d18897688dc0b]
stable/6.1: [14d2501b5d0dadf826772cdbadf3edc752706b5f]
stable/6.12: [dde3bc90920fc6a91236b5e5650fe060d0ba4dac]
stable/6.18: [b14d8009ec7cded10a619fc728fd44317e2cb271]
stable/6.6: [77e38b314700799aa65a0dbb61eb7bcd506cfc1b]
stable/7.3: [098ef0ee55ebfef467d2a20fdc835e90c36d6e5c]

CVE-2026-139700: bpf: Fix program BTF use-after-free in sleepable programs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139700

Introduced by commit 958cf2e ("bpf: Introduce bpf_obj_new") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [88c9c6d0a766dd146545990053e8a04422ccb367]
stable/6.12: [cf3240d37c0de66f6beb15961f25e876a20fe358]
stable/6.18: [29c6c52b196c496fc69f8eff0990f8ba38d2af2b]
stable/6.6: [717b6cb4a424507f62715d79ff31883a6feb56bd]
stable/7.3: [d18f1ea4c71eb9a714c258249b14177be1856c35]

CVE-2026-139701: accel/amdxdna: Fix potential deadlock in BO open and
close callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139701

Introduced by commit 1f513a3 ("accel/amdxdna: Add per-process BO
memory usage query support") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1bc13a9d9366d68ebf7aa12137b362d539b4f0d0]
stable/7.3: [d2d4408e6d980ceddd2c801d85ca60dbac4e6835]

CVE-2026-139702: accel/amdxdna: Disable BO import via flink

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139702

Introduced by commit 3cc5d7a ("accel/amdxdna: Add carveout memory
support for non-IOMMU systems") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d0c0ffdba93a589f78a67c264f8a4b4998e103c3]
stable/7.3: [7a9f8974c4c6f1f4f4277e49f8c232e6e88bbe7b]

CVE-2026-139703: block: cap atomic write size by PI buffer size constraints

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139703

Introduced by commit ec7f31b ("block: make bio auto-integrity deadlock
safe") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1418b5633ca973723fd20db5c394e5b031f2bd85]
stable/7.3: [be85af995be54ed3a8584ca9fd2a98b43ec90d99]

CVE-2026-139704: gfs2: Fix journaled truncate range end offset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139704

Introduced by commit 4e56a64 ("gfs2: Implement
fallocate(FALLOC_FL_PUNCH_HOLE)") in v4.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a52652efd8f985397e87669f505af83f06e335cf]
stable/5.10: [1bf88a382dc8a06ca3bc7b7849d7045e618e41c1]
stable/5.15: [e6ea1eacb3988d2c4b90412badddeacfeee0c318]
stable/6.1: [282c82534c0e9e113e5f7c41bda47c1ede721e4a]
stable/6.12: [8e76c9b7d07ba843fc4b5f129f173696efb2d07d]
stable/6.18: [cea217b9001415115dff5c54a882796b3d4486c6]
stable/6.6: [f71ffad8d4e3468bb09f3039d38b53f8018decaa]
stable/7.3: [e33759a1f4f50a2acd609acff81c0e855df111ba]

CVE-2026-139705: crypto: mxs-dcp - handle zero-length skcipher requests

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139705

Introduced by commit fadd7a6 ("crypto: mxs-dcp - Fix AES issues") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [ac1d6a65a1e1f069f119df42c6b57dbdff5f6be8]
stable/6.12: [a36c69235d1c3e801cbe03de583b5542054cebdb]
stable/6.18: [d76146f7693ae0b9b969c3d2025bf289b3480756]
stable/7.3: [7e7ec8c8b16138e592e2a441ec3afa2f17607e56]

CVE-2026-139706: crypto: rsassa-pkcs1 - reject undersized keys when signing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139706

Introduced by commit 3d5b1ec ("crypto: rsa - RSA padding algorithm")
in v4.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4cf50332b5384ea13f6f896d5cf84e05b5b6484a]
stable/6.18: [6b3a96beef8097450fefe645cfb2c6163ad52041]
stable/7.3: [ec2a9b7252fce1d140445d24ac4557ba34bea244]

CVE-2026-139707: crypto: qat - release instance on DH fallback
allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139707

Introduced by commit 5d5bd24 ("crypto: qat - implement dh fallback for
primes > 4K") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [307e27d3e07f58b6d42a8c64d31304aa614ab7d2]
stable/6.12: [83efba6ecf76215cf6bccd5d0470b6d11b73f75c]
stable/6.18: [5e2e4b4f3ab5ea70acf5924e5a092f779f846501]
stable/7.3: [873b44f8121cf83aee1782959fa371d74bb0928e]

CVE-2026-139708: crypto: inside-secure - Zeroize temporary arrays on
stack with sensitive data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139708

Introduced by commit 38f21b4 ("crypto: inside-secure - Added support
for the AES XCBC ahash") in v5.5-rc1.
Introduced by commit 7a627db ("crypto: inside-secure - Added support
for the AES-CMAC ahash") in v5.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5c87bcb2f98dbfe08efa016af037b0f9701ba381]
stable/6.12: [6c90de9f081770455715ad4db339f193e7bf6fe5]
stable/6.18: [186eda2a5e7cef8980137bd8d01c4cf3afc095a4]
stable/7.3: [542299e66294748425179ddf7338b6e01a8eac77]

CVE-2026-139709: sit: charge ip_tunnel_prl_entry allocations to memcg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139709

Introduced by commit 1b51d82 ("memcg: ipv6/sit: account and don't WARN
on ip_tunnel_prl structs allocation") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [40a2b90f5190fcc7b083809fa93f2799abefeeb1]
stable/6.12: [adce976c0c1cab403454225f2fde3d175804a62e]
stable/6.18: [b01aaeb24d0eafcc1b43b60c17065ecabfbc8a02]
stable/7.3: [b1653742c1ad7313959aa0f4e8508192360b7059]

CVE-2026-139710: sit: fix UAF in ipip6_tunnel_del_prl()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139710

Introduced by commit ef9a9d1 ("ipv6 sit: RCU conversion phase I") in
v2.6.33-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5145bb6a2c2683d541828f86d5321e0565f2e30c]
stable/5.10: [6fef1c3882a4f2df646a47e2e11a115c1a150d42]
stable/5.15: [d947a809518058bce240bb6f03cf9e411068d85d]
stable/6.1: [cfbe43216ac8d9688b1e5aee62836443f5ac6eb8]
stable/6.12: [1d811edbd33c8a89b76a1f03453079acda1edf71]
stable/6.18: [7603bbff6186e17893fbb1fb80ce7fde67f43714]
stable/6.6: [b0c39808158b4a45ee88056cd68a76da9c7f4679]
stable/7.3: [4c543d838bde3faec52bd762d8469b9d1ad2ed2d]

CVE-2026-139711: PCI: endpoint: pci-epf-vntb: Serialize virtual PCI bus scan

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139711

Introduced by commit e35f56b ("PCI: endpoint: Support NTB transfer
between RC and EP") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [84c3520c9e8c14b09a5cf645cc4fa7c6d9d61127]
stable/5.15: [dd8ab259f9665ecdbff815a106234250a4934e3a]
stable/6.1: [db1b3078aa425381d5215b858834da50287ba9d2]
stable/6.12: [c70cd8bc2ba0724a4bf3a119302f9222f4aa5b36]
stable/6.18: [ce407cd9ae5279b75eeca403198c30a91dae0bdd]
stable/6.6: [16c29bfaf3dc3e28cd83a2765232f613e1e2c0d7]
stable/7.3: [5e2809a2887d44f5a18b76fc826ebf55c868b71e]

CVE-2026-139712: dmaengine: dw-axi-dmac: Fix LLI dump out-of-bounds access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139712

Introduced by commit ef6fb2d ("dmaengine: dw-axi-dmac: simplify
descriptor management") in v5.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e6b49f8016ee8b642e8e495d1704342ee0b35d72]
stable/5.15: [2fa3a88065432632c08c9701f0370d2d86beb608]
stable/6.1: [8e04ba92b222fbca79c9477d75f1e1fc54b8fc66]
stable/6.12: [2b5025a757a301dd09ed1f429c08eccd0ebe417b]
stable/6.18: [34cb07e72eee19e2d035115af1058609145664a7]
stable/6.6: [88d77de359f7de21592306f744d4bdfdef102c23]
stable/7.3: [d2b7be468af9304ac39bcbaf3fe343dbe2380b34]

CVE-2026-139713: usb: gadget: f_mass_storage: ignore class requests
while inactive

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139713

Introduced by commit 8876f5e ("USB: gadget: f_mass_storage: added
eject callback") in v2.6.36-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e84caed6e7f58d96ea2e4aaa0b947ab05faa451b]
stable/5.10: [b329c38b42433ee0b3558523ab50fcd3c990dd2d]
stable/5.15: [4fc2a00fea6fec51c8a0e330d5b5f75d7a29705f]
stable/6.1: [98ec0ab400cf1db34cf0a9084e24874288765b82]
stable/6.12: [fe38ceb4b581549068db488f1c99fd13022ff15d]
stable/6.18: [59093ab344fd3e52d579c44c0c12a3708fd80793]
stable/6.6: [1433ba7e8873e03354458c9635c5e7b79b67e7cd]
stable/7.3: [80f82ad5c4d12fda0570b9e5e791df15269ee74b]

CVE-2026-139714: usb: gadget: composite: avoid warning on aborted delayed status

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139714

Introduced by commit 2bac51a ("usb: gadget: composite: reset
delayed_status on reset_config") in v3.13-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [048884b782b137229399b9f727b6437d9b4f1071]
stable/5.10: [a40d5eb7a890dbfdf50305deaee0d0da46b95f80]
stable/5.15: [6d13e5ff9085b6604a91dbb4fa5219d68b2c477e]
stable/6.1: [5f57e943410611fd29d29858fc057d31f7d82a08]
stable/6.12: [fb834becbbbc40e731585c00d60f07503295bdca]
stable/6.18: [431f2b56e35abf121662ead492eb13ec4d642209]
stable/6.6: [c46e25c4e67a2b21b4be40280cdebd101100074d]
stable/7.3: [6704b98a1d381a675825cbf1a8eca982dd8dab8c]

CVE-2026-139715: firmware: arm_scmi: Protect xfer->async_done with xfer->lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139715

Introduced by commit 58ecdf0 ("firmware: arm_scmi: Add support for
asynchronous commands and delayed response") in v5.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49fc5bc04eec2b7687d49ccceb7adf6ace640a3b]
stable/6.12: [2b86bb6c25eb38592b3aea6c7e86b1989d64f0c8]
stable/6.18: [8b20e1481bcb241b93c308be032d0d2972c0de90]
stable/6.6: [71d011d9bf51b3dc2940efbf88dab94f4ab5fa95]
stable/7.3: [93099612462eb34cf811233f6a9262ae0428751a]

CVE-2026-139716: usb-storage: alauda: fix out-of-bounds zone index

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139716

Introduced by commit e80b0fa ("[PATCH] USB Storage: add alauda
support") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4542993c071fcafe7335698bf52650dee7e3555]
stable/5.10: [b30a65bf59c74d5ec23982a440d3c385e0d5f371]
stable/5.15: [660e03c03073508938aad2fe45836d1eb50f556f]
stable/6.1: [a7c01cbf98a4bd52d0019373a042e25206633886]
stable/6.12: [45edfe489e8dd1c12f6692fde60006a6cabb8349]
stable/6.18: [9a5e3f50a597e7cccac8b156dfcae894d001d8ea]
stable/6.6: [2ae4b79ee580246adb0b154dcf1eb6dab06bf832]
stable/7.3: [f83f896d3d78d4adf85a932c9dffae88da8a4f26]

CVE-2026-139717: usb-storage: alauda: check the return value of
alauda_read_map()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139717

Introduced by commit e80b0fa ("[PATCH] USB Storage: add alauda
support") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eb882419790c6710646904c6b25132189152cf33]
stable/5.10: [a643ef9014acc597b843f3011936eba2c187386a]
stable/5.15: [c585734f503e4598b4431fe8839299ceb2161abf]
stable/6.1: [19df4993a515f6482b5b917ad2612f5a901ac756]
stable/6.12: [964e4009031e3bea6498122543fe3c007c1ff758]
stable/6.18: [65c6ed7ecedfe97cf38f30e66b82c29e0f1efc58]
stable/6.6: [da375f848ee8f40f3f0b9648e126139eaabebd2c]
stable/7.3: [777cb1f8d2876ff6ee5baff19afc119699563b57]

CVE-2026-139718: usb: image: microtek: stop SG processing after transfer errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139718

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d937ca39cc44a01ce64865dd25b1e205a05ae3a0]
stable/5.10: [97608e12256d959885432518a1e9581667a49cb6]
stable/5.15: [4952be98cfc2ed3d2260132e0d3abb611443317e]
stable/6.1: [82b91bea4facea0a86218d3f4330215eb43b8b91]
stable/6.12: [04fe7fe8fd714e6992cf708b85d40795ee2e8121]
stable/6.18: [3d74e92e6041542a943f935cc10bdce4bbe26d74]
stable/6.6: [45a74baf980c8f54612c453efec5d6e42c20a1b8]
stable/7.3: [d2b4dc64fac9eabe55cb77c7f765b232ff1d11ae]

CVE-2026-139719: scsi: mpi3mr: Fix NULL pointer dereference on PCI
error recovery

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139719

Introduced by commit 30bafe1 ("scsi: mpi3mr: Support PCI Error
Recovery callback handlers") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2ba1d12b2629827fdb1116eb3c9f8566911f2034]
stable/6.12: [f6f60ed8ad05bf352c3046f78ef0cab0f5499d71]
stable/6.18: [e10d30c317782a55a33b8b346c0efbcd8f69de77]
stable/7.3: [503a28f2d80229dcda54abda53df976a19b9b658]

CVE-2026-139720: scsi: mpi3mr: Fix use-after-free of the firmware
event workqueue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139720

Introduced by commit 13ef29e ("scsi: mpi3mr: Add support for device
add/remove event handling") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c94c746e6c80439a4a9a0e1e20f2dae62a4d57ef]
stable/5.15: [776f05fca39bb355105d52f2a30f337c57fc82c3]
stable/6.1: [b0ab03f7f53ad4d132f4699c35419eea0af02966]
stable/6.12: [37adaa93a57fedd6d14895e75733dbdbce45bba5]
stable/6.18: [ec106dc1770ea0aa3ad9ef265f4ddf7d0e9744c0]
stable/6.6: [72c5c15bdd8c6e6604d5cd25f164ba6e017ef47e]
stable/7.3: [ea349c98f52037d2f73a27893096d41a0a8428b0]

CVE-2026-139721: scsi: mpi3mr: zero out diagnostic buffer status memory

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139721

Introduced by commit 78b5069 ("scsi: mpi3mr: Add ioctl support for
HDB") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [052aea807cfbcefaf5b6ed8202f65da1fc65f4a0]
stable/6.12: [f8646c03074dcfc24e8c6780c70e76e47cf6e70d]
stable/6.18: [c05c3c4c3aa0f5ae8720c4259aac82d40813fe77]
stable/7.3: [bd2f9ad2294ed5852a9a9ac78987e55395569eff]

CVE-2026-139722: scsi: mpi3mr: Fix out-of-bounds read in PCIe topology
change events

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139722

Introduced by commit 8e65345 ("scsi: mpi3mr: Add support for PCIe
device event handling") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d572b4dc4ed0494e67097d4b7368666655f5c99]
stable/5.15: [eb42885b390721b139085b5bbe579806530e82bd]
stable/6.1: [da54fbc33b49616379edd27bb6e28429034ae62c]
stable/6.12: [7916730d9f179f3caf9f32135c46efa0e55c711b]
stable/6.18: [f6116eca632f66a01f07dae838736d291a950346]
stable/6.6: [0b12f9f74c1b497e8a025cb1942f7510e3e26bdb]
stable/7.3: [635ae43d78c56441fcb118f1d6ef3266bbf29ab2]

CVE-2026-139723: scsi: mpi3mr: Fix buffer overflow in the BSG target device map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139723

Introduced by commit fb428a2 ("scsi: mpi3mr: Fix issues in
mpi3mr_get_all_tgt_info()") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [203b3072e7aa10d98b3f2b766693ea925cfc571d]
stable/6.1: [18f8301c66da25bbd4efed6ee39d57f31c66b88f]
stable/6.12: [89930d3c26c282526f904118ddbe0d5b5755cb0b]
stable/6.18: [3d858ac76ace4dee07d8d556ff72d7cd3aa3ccd8]
stable/6.6: [60b25364d7e430c202fb3f1aa24247914d7b1d53]
stable/7.3: [fe81812af36bad609d233f11ba989dedcde41ca3]

CVE-2026-139724: scsi: mpi3mr: Fix out-of-bounds phy array access on link change

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139724

Introduced by commit 42fc9fe ("scsi: mpi3mr: Add helper functions to
manage device's port") in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f67caaa2521a3c8f931d1e679d831ba5ca654794]
stable/6.1: [43abe12c566c3297edcabfb23a1f74ea6d111c0e]
stable/6.12: [b47b45c6d56fd5c15dedb93d03ec65e79b21f83d]
stable/6.18: [fad43bd324832d86862989ddd97a6c7b88d01e0c]
stable/6.6: [9abe823d7583dd168d73271f51dc6400a77ea27b]
stable/7.3: [8547adf828026d313f336bfdaa13c42f4cd39d0d]

CVE-2026-139725: scsi: mpi3mr: Fix out-of-bounds read of event data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139725

Introduced by commit 13ef29e ("scsi: mpi3mr: Add support for device
add/remove event handling") in v5.14-rc1.
Introduced by commit d0d1925 ("scsi: mpi3mr: Rename log data save
helper to reflect threaded/BH context") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [77554f01187d91c20f04d2a8e28270943ed64cca]
stable/6.1: [c30a26613e8f9f7adc2d2299823be5375c63c215]
stable/6.12: [3fc74c14bd8569156ce2855d1c90711d639afbff]
stable/6.18: [6a7a4af377e1a07a6b32fc457c7c08690bac1223]
stable/6.6: [ba1f0fbee3e5e21bfde09ccbbfd4c81597649198]
stable/7.3: [08224d19be876d5ce30c52f2f7ef0b8eb1bef5a2]

CVE-2026-139726: scsi: mpi3mr: Fix out-of-bounds read in SAS topology
change events

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139726

Introduced by commit 13ef29e ("scsi: mpi3mr: Add support for device
add/remove event handling") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9e220ce4bd0468e47cc9eea07e40799ebae6eda8]
stable/5.15: [40edab8fbf28252abb84f655a185ceda7777dfe9]
stable/6.1: [62922e1af094b063f577c4bb08fb5db8ca95e6d0]
stable/6.12: [ca5879115fbc9dc3c5f278abde65f5493d309740]
stable/6.18: [0f51f1e721e51a2af6f0ed6a160d651ad4902a53]
stable/6.6: [973c244db4a168860e2aeddcd59c80d874859104]
stable/7.3: [fd4493d51b5907014e315268b102481be9482c5f]

CVE-2026-139727: scsi: mpi3mr: Fix target device reference leak in
device removal handshake

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139727

Introduced by commit 13ef29e ("scsi: mpi3mr: Add support for device
add/remove event handling") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a04b0f3a17e32aa449fd896163a7b40efc29c4f5]
stable/6.1: [86542a74c0dfcf4d3261484cd7623b7f577ef6df]
stable/6.12: [a52a5c94aba7af7faf8484c9b31ba85fda760680]
stable/6.18: [723208317e99979bfe2f1c06c2443c7fa807a4a1]
stable/6.6: [58ddfc3339038e16fa870f8352fb483043e54cd6]
stable/7.3: [eb5da5496d4e637ae40d6d7707cc12f92f3555af]

CVE-2026-139728: scsi: mpi3mr: Fix out-of-bounds bitmap access during
device removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139728

Introduced by commit 13ef29e ("scsi: mpi3mr: Add support for device
add/remove event handling") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5dade59551d344d0308256edfef6bc3fb4202eb3]
stable/6.1: [b93dd2d3bc1153b7d922fbdeeccd18f7faf97dc5]
stable/6.12: [33a628a2676dd47b67d7790db731e8be30c5a03e]
stable/6.18: [de519bc7931a52441ae9f9503b7c924f65ae7742]
stable/6.6: [c7f00fe701877e202efa0763c92180031d54eb47]
stable/7.3: [24ac1ae4a045add3d624f918413340064af7a975]

CVE-2026-139729: scsi: mpi3mr: Fix out-of-bounds sense buffer access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139729

Introduced by commit 824a156 ("scsi: mpi3mr: Base driver code") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7fea128f6b829ad834f21834d2605d28a45b903d]
stable/5.15: [befb5b5345ff486f5bf76f8b16bec48c18571072]
stable/6.1: [a041532d7b26398f367c84754553f4cde4eca14b]
stable/6.12: [30cb9503dc7d59ed84e7d5b6d82ca067d1f382fa]
stable/6.18: [20d97fa4b9c31273bf6d6b6943cdaf4a25690eb7]
stable/6.6: [5b0fab6a892c9288431353bb68ae9449066fcff7]
stable/7.3: [5cf2a4a4c7864971942bfd37ba965215f06f36cb]

CVE-2026-139730: scsi: mpi3mr: Fix out-of-bounds reply frame access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139730

Introduced by commit 824a156 ("scsi: mpi3mr: Base driver code") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcf0a5bed59acd5ae19d80e1f617c1a5b355af0b]
stable/5.15: [3fb5d29e703b3ece24253ddff34a627bb027faad]
stable/6.1: [494c54ff6590eb6d137d035ae44f295e0c50ae9c]
stable/6.12: [42086bcf5316207c8736a79a483c07f85a0b7d2e]
stable/6.18: [86681d429db43bc136976df358c2ab650af318ea]
stable/6.6: [b61161cb548853832425f0b07c9c2feba0b0b2a9]
stable/7.3: [d5a68ed207f5342fede0aef96f797edda945ecb2]

CVE-2026-139731: scsi: mpi3mr: Fix buffer overflow when caching log data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139731

Introduced by commit 43ca110 ("scsi: mpi3mr: Add support for PEL
commands") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ff1af19c488efad66f2b803eefa0abd5fdac8f4]
stable/6.1: [ae6868f44e1977cbc6ef4fccbf289cc100c0f42a]
stable/6.12: [2841b026431455e55015506fde993279a06a2b5b]
stable/6.18: [7a4044f890fc3091610ea6bfe62de24d7a81d0a4]
stable/6.6: [415e38d80d19e1b754edec8b2b3819aab033b149]
stable/7.3: [27b51ecdd2258bc261f5330eda0694bdc2685fd1]

CVE-2026-139732: scsi: mpi3mr: Fix target device reference leak in BSG
task management

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139732

Introduced by commit 506bc1a ("scsi: mpi3mr: Add support for MPT
commands") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0ec04bdf6156ed2ae7d86a8819dafdd9383b705]
stable/6.1: [47877abe0be96d32df1c6f70adeffa839c61c0bf]
stable/6.12: [f6003211dcc5a0a8f71b553fffc1dfd8fe9916be]
stable/6.18: [de4e575e7e5863b38519214f3c1af4445068b483]
stable/6.6: [2148e6f9336d068d695672b16345ed06c4ff0ea0]
stable/7.3: [a4ec0cf39f966ba650f4fead24600bdfb01eeda4]

CVE-2026-139733: scsi: mpi3mr: Fix I/O block counter leak on admin
request post failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139733

Introduced by commit 506bc1a ("scsi: mpi3mr: Add support for MPT
commands") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [37e7d274272bc5e545e2d5f9261afa7f33f1cf49]
stable/6.1: [cfd88914bf4568002b1534afa2060d5dcc3a9263]
stable/6.12: [35e9b4d0a4716ceafdfeeb8abfe14f9957ec701f]
stable/6.18: [e762e345b17052d0924d4fb2fca7450e93f0928e]
stable/6.6: [63d89da5c06164bdd93e27a3abb6b12238bdd811]
stable/7.3: [dd725cdf11653eae2908cc00c1336fddf75191e5]

CVE-2026-139734: scsi: mpi3mr: Fix out-of-bounds read when copying BSG
MPI requests

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139734

Introduced by commit 506bc1a ("scsi: mpi3mr: Add support for MPT
commands") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9fac4cbd66d852958e8a8d0952eb57f8554ce83b]
stable/6.1: [09303aee4a7f5716ed1b2e099928eda0d623603a]
stable/6.12: [f0d2b6d2f7b61a5bab8daad0ce3e118a596745bf]
stable/6.18: [c29c1bbb3bfd016db2bad003e483579f48d50aab]
stable/6.6: [f3a91cbe8f1991726469b6fc7cda9d03dba2e63c]
stable/7.3: [993acf0d2b3553012da3c8d8375b3996c55614a8]

CVE-2026-139735: scsi: mpi3mr: Fix buffer overflow in BSG passthrough
request copy

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139735

Introduced by commit 506bc1a ("scsi: mpi3mr: Add support for MPT
commands") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [896abdd4d81f40575b05d593f7fe004935a6cf97]
stable/6.1: [869776cbca2578a7a51fcf74abda48dbdbd185c8]
stable/6.12: [2c118e14ead952ccfbae9d694a8b7dacaca56cd8]
stable/6.18: [a3b7e1ced622a4a36f48a0d8c7bd440e8e57c1f4]
stable/6.6: [f9fa6757a55a519d9595340b216d1d580d2bc1ea]
stable/7.3: [fb62bd53bd7aac2b0714ce5617ef64860dae91c9]

CVE-2026-139736: wifi: ath12k: Free allocated external IRQs on
request_irq() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139736

Introduced by commit d889913 ("wifi: ath12k: driver for Qualcomm Wi-Fi
7 devices") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9a78703ec4a895bd2e99bf43bd18d76683126c19]
stable/6.12: [c40d59648538ed710969b91e0511007f16f3481d]
stable/6.18: [5378e39c4abe7525c7fbea6339c862744a98b9d7]
stable/6.6: [9e4cfbde2134ff46e71a98025ae41a87d651bb52]
stable/7.3: [d779364e7672126274d8b8c1725e9b8af160e0e2]

CVE-2026-139737: wifi: ath12k: Free allocated CE IRQs on request_irq() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139737

Introduced by commit d889913 ("wifi: ath12k: driver for Qualcomm Wi-Fi
7 devices") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [12ca935af2e68447e9218a615ebbb5ff7faf1554]
stable/6.12: [bf9d367898c18ca14450507e6a612aaffdf83e56]
stable/6.18: [b135c6a865df2ba72744ddc4d58370df35cb45e5]
stable/6.6: [5a29db004bc2874506f160d67fdffeff31e59ef1]
stable/7.3: [26d07f536fd8620cddf3e2b12acac99d31afdc29]

CVE-2026-139738: wifi: ath12k: fix DMA unwind for ext MSDU descriptor retry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139738

Introduced by commit 37a068f ("wifi: ath12k: Handle error cases during
extended skb allocation") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [4de5a8a0edddc453f1a4c93b6d9f09013a23b72e]
stable/7.3: [b065c82703ac354b44bcab7ee9de9697b576172e]

CVE-2026-139739: wifi: ath11k: fix locking problem in
ath11k_dp_rx_tid_del_func()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139739

Introduced by commit d5c6515 ("ath11k: driver for Qualcomm IEEE
802.11ax devices") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c7555d47b1d051e0406474349deccf74b491ae01]
stable/5.10: [6e591e1616616e7b43c3e1046b2d232230c090b0]
stable/5.15: [90b129dac22e4338b057ccaff238d83995c9d3b4]
stable/6.1: [855d231c1136aea0b66d9146bc65746dc5774f21]
stable/6.12: [0384f8f26a0bd26c0d887bd21b32cf569a563ff1]
stable/6.18: [387194e76fd007985fdf1c164e983e6f56f3818a]
stable/6.6: [aed00688ecb677a89555122aa5584fd5c6ec55c8]
stable/7.3: [9dc08436954cd1f2cf0120405d3f2e9a12077235]

CVE-2026-139740: dmaengine: xilinx_dma: Move descriptors to done list
based on completion bit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139740

Introduced by commit 6ccd692 ("dmaengine: xilinx_dma: Add Xilinx AXI
MCDMA Engine driver support") in v5.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b585cc8778185ae7a7c9903f8cd70d562b91282]
stable/5.10: [66590fdaebdd5fe18e8fae60de1b5f24fe112d00]
stable/5.15: [2a17053016c7441a741bb6f05049134bdd9f7090]
stable/6.1: [0ea00f9346bff74c980feff2158d6e6929681310]
stable/6.12: [484671b5d0074c0745f55717451e5e741b3fc94b]
stable/6.18: [a46a5393c1eab0bb111783be686626247270b6f2]
stable/6.6: [763c58e14dadac95a0e4faddac7281a8bb5101a4]
stable/7.3: [a4c863dab7f9a0bdfd814d8594a2543f799b2f7d]

CVE-2026-139741: dmaengine: at_hdmac: Fix use-after-free by proper
tasklet cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139741

Introduced by commit ac803b5 ("dmaengine: at_hdmac: Convert driver to
use virt-dma") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [13f2d32a09609d083ace2d589fbdc68e970ae34c]
stable/6.12: [284e48d2166d78442b75884bed9ee6aac2ec90a2]
stable/6.18: [f0908a5cb329cd43ece59b4ad9a32259701d52d7]
stable/6.6: [388543f737b64a44fdc72678308df56dbcc094d4]
stable/7.3: [48156abf1f13519242ab96e89d6871cff6fbeedb]

CVE-2026-139742: dmaengine: sun6i-dma: Fix use-after-free in error
handling paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139742

Introduced by commit 5558593 ("dmaengine: sun6i: Add driver for the
Allwinner A31 DMA controller") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f472919f4c0650d7fb22bb230eacaada0c6ee951]
stable/5.10: [33df8996d07f9cce03267b9a82b5fc6be639be24]
stable/5.15: [8f7cc77013a4081fa23f1f28cbfa5499d1f412c9]
stable/6.1: [8bd642fa60620eb9cfadb1325d97114cf0740ba9]
stable/6.12: [a521cd3421e69c3c3fe69d24f393bd791c04b21d]
stable/6.18: [8018040c732dbf5fa2af4b63d809b5a269b4d23c]
stable/6.6: [23225f80c21290a5c74ce668208d0e99074f70e4]
stable/7.3: [67045b9cd61abc008223580e652f87d46239918f]

CVE-2026-139743: ASoC: codecs: sma1307: validate setting firmware layout

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139743

Introduced by commit 576c57e ("ASoC: sma1307: Add driver for Iron
Device SMA1307") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [af0f4f7a042e39bf70fa7406351b26efead18dff]
stable/6.18: [a87b6c419e3d68c4171e40de29997f8d44eee9f2]
stable/7.3: [f63c7d479ca893dd0744105e62c560a159830d51]

CVE-2026-139744: cgroup: Make the offline drain interruptible

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139744

Introduced by commit 1dffd95 ("cgroup: Defer kill_css_finish() in
cgroup_apply_control_disable()") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c367ce5b31ffd4d958f3f6c5fe1c9e820dc9f526]
stable/7.3: [67757cbc8a5371e804a8229c41bf0f5bf767ff4a]

CVE-2026-139745: virtio_ccw: always take irq_lock in the classic
interrupt handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139745

Introduced by commit 8bd2fa0 ("virtio: break and reset virtio devices
on device_shutdown()") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [48a355cf5b382570975e60857450ff3d42f268e9]
stable/6.1: [bd80d729462294bf214eb84b6affb764f4a83765]
stable/6.12: [e5dc0bd9dd8148b4e602a73a503e55fd52442460]
stable/6.18: [1d33270042ddab5f65baff81dfb3201095085535]
stable/6.6: [a38711f3dbfffa0eb0d39a8335c591b62205702e]
stable/7.3: [707cb4908186ca50836b0201692ecf3d0eb94bde]

CVE-2026-139746: drm/xe: Guard page-fault worker with runtime PM check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139746

Introduced by commit f289f78 ("drm/xe: Add xe_guc_pagefault layer") in
v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fcc2431d2213dc4d04250c4f1ae87d9c3ae0d455]
stable/7.3: [86c8109f58812e583308aedc748f2686d5cad554]

CVE-2026-139747: remoteproc: imx_rproc: Allow mappings ending at region boundary

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139747

Introduced by commit a0ff4aa ("remoteproc: imx_rproc: add a
NXP/Freescale imx_rproc driver") in v4.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [749eed0c7178c8d53ce4c9acdda4a545721c494b]
stable/6.12: [2cf5d80f71038ba32e0e882516994a69dc516a7c]
stable/6.18: [1e2c87fc41cb3ccf3e6aebf8e9092cd9c717c33b]
stable/6.6: [51971df532ffe12c25e9244db51aef0da1bf1cb2]
stable/7.3: [070e864a0bd349664307b88f6b4416689070e4ea]

CVE-2026-139748: ACPI: APEI: GHES: Bound AER info copy and sanitize
software metadata

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139748

Introduced by commit 7e077e6 ("PCI/ERR: Handle TLP Log in Flit mode")
in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9c3ad3bfff20d2d7a0c9614db2a58e78123bf0ce]
stable/6.18: [f2c89bd56419f3b9972c751033f901c5625dde33]
stable/7.3: [293037dcbe3926184729ab59126d7a7c1fcb768b]

CVE-2026-139749: ACPI: APEI: GHES: Validate memory error section
length before payload access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139749

Introduced by commit ca104ed ("ACPI, APEI, GHES: Cleanup ghes memory
error handling") in v3.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10338c9085b4939a428a8dc78d2bbf62c161278b]
stable/6.12: [16e85de32ae229cf8a3caa185b2197f86d56827d]
stable/6.18: [6347fdc6af83f80a526eb1ffaba7e98d55dfdb96]
stable/7.3: [874ccda81e6d117368dd5d1c2d5f784b2081482d]

CVE-2026-139750: ACPI: APEI: GHES: Validate CXL protocol error section
length before RAS cap copy

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139750

Introduced by commit 315c2f0 ("acpi/ghes, cper: Recognize and cache
CXL Protocol errors") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8bf58815315aeb60125d26404d6fa7d576d5d518]
stable/6.18: [edbb0bd832d5ee0622e8b9d0e83230a946926f8a]
stable/7.3: [e5875694b1cd493b77da0c5cfe804a92281a6195]

CVE-2026-139751: ACPI: APEI: GHES: Bound CXL event record copy to the
firmware section length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139751

Introduced by commit 5e4a264 ("acpi/ghes: Process CXL Component
Events") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b7a4915a2b43d47f0bbb0b2a4c30e722fa0d3191]
stable/6.12: [08548973ab67aab81403899710b57731aec15ec0]
stable/6.18: [9df5e1b437d5cec945fc180e821228a85f11773b]
stable/7.3: [10e4b0b26cc2951b16eba75bf87e415118538450]

CVE-2026-139752: ACPI: extlog: Avoid populating software AER metadata
from raw hardware buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139752

Introduced by commit e778ffe ("ACPI: extlog: Trace CPER PCI Express
Error Section") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [31333d134afb13e3942867d48efbcf8d6b88c849]
stable/6.18: [849bdd8fe55ed5ed3feee1eaa9b257d0f8b1be12]
stable/7.3: [44aee78542454dbe03e1c4c5a71b8e997a684292]

CVE-2026-139753: ACPI: extlog: Validate elog record length before
walking sections

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139753

Introduced by commit f6ec01d ("ACPI: extlog: Handle multiple records")
in v6.1-rc2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt stable/5.10 stable/5.15

Fixed status
mainline: [e1fd582a8134150aa10c1f0286dbce00cf63b086]
stable/5.10: [9bb7b972a0c277ababeee129524114f84fa2f5ed]
stable/5.15: [d127f3f82b64b5140697044790e887dd2e98b5ec]
stable/6.1: [cae80757dd7b2de42f053481b5236ca194113dd0]
stable/6.12: [30e92480482004d40235bd6a89ee9469e3f6dbae]
stable/6.18: [32be865907449b1acdeb5c680d6cff9e9d8889b9]
stable/6.6: [248e7b033f5374cecddc78c74c5163ed7b6121d7]
stable/7.3: [1dc57e62aeb8e770810fd00f3a29a6a9791c3fa5]

CVE-2026-139754: efi/cper: Reject an error status block length that wraps a u32

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139754

Introduced by commit 06d65de ("ACPI, APEI, UEFI Common Platform Error
Record (CPER) header") in v2.6.35-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [41e25ef5e417c62eb7bf39b187242b283b3ef9f1]
stable/5.10: [6a2468507c24437c08296fd1b167b59a0ec27c0b]
stable/5.15: [98c09a53284d0e9b1d6cba4c3cb8936b9daf1483]
stable/6.1: [4006f75a8fa0551de1ae8005d36c28826d3eb0e1]
stable/6.12: [a1dcfc580fd98c416240aa60b2a6eb924063069a]
stable/6.18: [17b3fd50e49fd131d85fda217746b9d8824769a0]
stable/6.6: [d82e697c19b159c401dccbadc0621f128ad6abfb]
stable/7.3: [029b9fd14ef034a1d36e0208b272f0886ded8526]

CVE-2026-139755: efi/cper: Reject CPER records with an out-of-range
error_data_length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139755

Introduced by commit 45b14a4 ("efi: cper: Fix possible out-of-bounds
access") in v5.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [a5a612cd3eecbadf135df1e9b2b40bc9f4c28f1c]
stable/5.10: [a91a6ae45386e56624d933ac69ce036a767bbe94]
stable/5.15: [1d62d7c5e38602ceda4c0830d1e4931b0544a1a0]
stable/6.1: [09dd5f66a5783f6e4d0e9fa1d44320fd240b1e66]
stable/6.12: [8b5b2978b16cc8346da68393bbf9a6a60e616da2]
stable/6.18: [a013702fc1d40f98f606bca1f6f81ec8c9f4b124]
stable/6.6: [2962cc94d4465705561e86ba284b387c08022d98]
stable/7.3: [92ce77092a2c310295be90a8e53cc654d73ad872]

CVE-2026-139756: spi: amlogic: spisg: Fix transfer size limit and
timeout handling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139756

Introduced by commit cef9991 ("spi: Add Amlogic SPISG driver") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [754d2bbd92f5ecef0eb4f5b1ac7b1417320a56ca]
stable/6.18: [c060b90ee665c8efeddfed07c4333c9537631369]
stable/7.3: [fac2c0c331901317fcd3bed30ef2c91bfd2c7ffc]

CVE-2026-139757: crypto: asymmetric_keys - fix OOB read in pefile_parse_binary

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139757

Introduced by commit 26d1164 ("pefile: Parse a PE binary to find a key
and a signature contained therein") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [37d550172c2d3cdb3a5ace3e6cb0625967d86349]
stable/5.10: [7bece4f231578ea5214c27026f383681bee57d4c]
stable/5.15: [c77c0001457161d8ff4f9b457bbfe841ebb38cc2]
stable/6.1: [8d2dd81b8591953e6defb28f5bd914feeaf2761b]
stable/6.12: [a6ecef48786cd4e21854ff431cb2a1432240c0c3]
stable/6.18: [c1dedf447161ab4942c25b1e099e1986fe49791a]
stable/6.6: [27adcebae626ba3c0a7cc9b6491ff78346517acb]
stable/7.3: [3937b14049f4117c152a4b0e86fb39a3737489bf]

CVE-2026-139758: wifi: mac80211: drop encap offload frames with a tainted key

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139758

Introduced by commit 50ff477 ("mac80211: add 802.11 encapsulation
offloading support") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c8ddbe1e8c43f6d008591c50f8be8de39cdce267]
stable/6.12: [54c801459e559f7321e7bd7af3a8a2c73329d7a5]
stable/6.18: [15a68685662651a38dc42b3f89dc42168a5dc1c8]
stable/6.6: [715f5326841ab91f02238d01691bd58232f50ec3]
stable/7.3: [c99b67a271d67a9ae3d4b0531f798ce385288164]

CVE-2026-139759: wifi: mac80211: don't send encap offload frames unencrypted

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139759

Introduced by commit 50ff477 ("mac80211: add 802.11 encapsulation
offloading support") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a48daf145fed445d41ef422573411500785415c8]
stable/6.12: [38105e4536598ff636e4d518db2140e3378f75b9]
stable/6.18: [f184e505d21d04d4d46470b99059dd67cc3f1407]
stable/6.6: [9d0637c3cf46a7ac517adf26533ba5937e266e03]
stable/7.3: [ccbd54d3a687d65f8067491aa0542f471d70de32]

CVE-2026-139760: wifi: mac80211: fix unauthorised port check for encap offload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139760

Introduced by commit 50ff477 ("mac80211: add 802.11 encapsulation
offloading support") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d59b9bf7df49367e01b06e82dd0f6e7ad3be493c]
stable/6.1: [0a9967bcf36b152326cfe1689508052f62a893ef]
stable/6.12: [84f14832c6c640d7e76029b09a10ef38912af656]
stable/6.18: [9bbf1f30feaee7690e073bbe1d4c946bc30846e7]
stable/6.6: [2bcf9b1a107ff03566b74178cd5bf93311c66a6f]
stable/7.3: [481e7aefc2eb7c79c0732c74f4b814eb186d4ab9]

CVE-2026-139761: wifi: ath11k: unregister PM notifier on QMI init failure path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139761

Introduced by commit 32d93b5 ("wifi: ath11k: choose default PM policy
for hibernation") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1d8e73163ef933624341075f576e2f36ef9133f7]
stable/6.18: [e5db4a056855d09df9e73d4d1b5818e1e0d43828]
stable/7.3: [ff47a322f7fd34c2c2f2fa9b9b2843215c648e5a]

CVE-2026-139762: wifi: ath11k: fix NULL dereference in ahb remove when
QMI init incomplete

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139762

Introduced by commit 00402f4 ("ath11k: Add support for WCN6750
device") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1a7bcf5324c8e2de6512eca5b028b6b283181d3f]
stable/6.12: [6bd846cdd06f1e7b8a4d6925c2559e5e449e66a3]
stable/6.18: [64419caf3fa5127a9f369adeee20238029bb3070]
stable/7.3: [586807b340e4463bdd5bcfe5f91cff2c3c275711]

CVE-2026-139763: wifi: ath11k: disable interrupts during firmware crash recovery

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139763

Introduced by commit d455e80 ("wifi: ath11k: rearrange IRQ
enable/disable in reset path") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7a74e131d3f0de04335dbe278bfb82bdafcdb3e]
stable/6.12: [5892ad415aae5b5d233cd16402f85cada4b8bf3d]
stable/6.18: [bb4852464b67f4e3e1db7df4c17b145cc8f46c84]
stable/7.3: [42f6ed71606f9ff1302b4b036417cb7d5ff306f4]

CVE-2026-139764: f2fs: wait for inode record work before clearing ino bitmaps

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139764

Introduced by commit 9a9ee74 ("f2fs: reduce memory footprint of ino
management") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [56bcda97b38a54b18df380ca928120a05d2a269a]
stable/7.3: [bdfa382b99b41d4bbcd2601cfe3805319f475cb7]

CVE-2026-139765: RDMA/hns: Fix missing CQE when UD QP use different SL

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139765

Introduced by commit 66d86e5 ("RDMA/hns: Add UD support for HIP09") in
v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3547f46c31993d41748f0f7936f9d4dc5b5d4b12]
stable/6.12: [48412ba6e0da6e6bc546d278f79132ed405e7504]
stable/6.18: [476c2c77ce88dcaf9e8c649afff1c3fc79215e51]
stable/7.3: [27d0f654e7937201a89b4991e50a07e38b2a99ba]

CVE-2026-139766: PCI: endpoint: pci-epf-vntb: Pass PF/VF number when
BAR programming

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139766

Introduced by commit e35f56b ("PCI: endpoint: Support NTB transfer
between RC and EP") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/5.15

Fixed status
mainline: [afe2aa9dc93d904730bab63f5ccb514a318e6464]
stable/5.15: [a3260653f7d521475c15e3a4415d57fbd63df732]
stable/6.1: [f61dd09ed2caf5a69a4c7a88ed67f0f52c7302dc]
stable/6.12: [de1e611db63762006f345fc8634b0f13c3805ec7]
stable/6.18: [9a74787f681ba38e7fac71c3e038892c85c2f308]
stable/6.6: [f417262f78ed47a61c4ec35a1894e0ee81b05d63]
stable/7.3: [200ceb1683465eacc8f3bb3f7218f4a15215ad41]

CVE-2026-139767: remoteproc: imx_dsp: Acquire runtime PM before adding carveouts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139767

Introduced by commit ec0e554 ("remoteproc: imx_dsp_rproc: Add
remoteproc driver for DSP on i.MX") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [13df1fa4f1a30571442eda64c73d6cac7b9b5c95]
stable/6.1: [77c91f36506b3b9a1c8b925c11bf9e2428b0a6a6]
stable/6.12: [da9a56640060f04efa6fb4c786f659000521bd1d]
stable/6.18: [157cf06b8b0841e1332ba51a0efee05aba919a86]
stable/6.6: [414a27a0f36fb2f8db56535a145a295de12b544f]
stable/7.3: [ba1763f958334520207c1e189cabd86b163f33ef]

CVE-2026-139768: dlm: fix buffer overflow from negative len in
dlm_search_rsb_tree

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139768

According to the .vulnerable file, this bug was introduced by commit
63e711b in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d785f7d92f197b72d496bbcf54a160cd54f00263]
stable/6.12: [08cb20cf07a8c5324b49442421da1556fd2d7cff]
stable/6.18: [35d6a8cf1b8865f4f1646f98683925e3cd070a1c]
stable/7.3: [69beb43cd143f63078e569d9d90c6c401c866695]

CVE-2026-139769: dlm: fix NULL pointer dereference in dlm_dump_rsb_name()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139769

Introduced by commit 2d90354 ("dlm: merge toss and keep hash table
lists into one list") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19982c99a302ab544c69f95d37ca3070c89762d3]
stable/6.12: [d2a69ff47bce79bdd7d8eb5457270ffabe13165a]
stable/6.18: [11c4327896711406c3756952d86773a4d8cddf0a]
stable/7.3: [7f076bf4adcf05fccff650122dfbe9fdff79ec2b]

CVE-2026-139770: dlm: validate lock modes in recovery messages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139770

Introduced by commit e7fd417 ("[DLM] The core of the DLM for
GFS2/CLVM") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7bf1aca6d626944091a5cb218b4e487547edff0a]
stable/5.15: [80edda84148e11a1df4bdf3c963bebb9f1ba5d40]
stable/6.1: [ead3d0eec0a7110adfccb46870e25a01cfe106e8]
stable/6.12: [c0808860594e7a85c53a84be3bd3d60e79eb0064]
stable/6.18: [9ae32cfbcb62a23be5e78bd73bea0d7517fa8adf]
stable/6.6: [dddfdd527a4f015c0205578e7d397f313bdcd4b1]
stable/7.3: [754b20172f449755816c4def9437b4c938a7c6fe]

CVE-2026-139771: wifi: mm81x: free the firmware scratch buffer on parse failures

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139771

Introduced by commit b1906ce ("wifi: mm81x: add mm81x Wi-Fi HaLow
driver") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [87230a514d2ca128c3fcd96126bb18162459640f]
stable/7.3: [3d80571f71eb996677d179e1347e973725cd97ad]

CVE-2026-139772: sched/core: Don't proxy-exec unmatched cookie lock owners

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139772

Introduced by commit 7de9d4f ("sched: Start blocked_on chain
processing in find_proxy_task()") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [09351db90a28ee6a82dc873609edfde02da5415d]
stable/7.3: [4d993ab757a372fb8db57c68448697c425a53429]

CVE-2026-139773: sched/core: Don't steal a proxy-exec donor

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139773

Introduced by commit 7de9d4f ("sched: Start blocked_on chain
processing in find_proxy_task()") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3dd95f077371f5def65a91c4bb13bd574a62bc3a]
stable/6.18: [50d009b11386d7637ccd9e2d304fca365277698b]
stable/7.3: [6ba6f1a7927034d50262f507d8d0076b7712e014]

CVE-2026-139774: accel/amdxdna: Fix possible use-after-free when
freeing device BO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139774

Introduced by commit dbc8fd7 ("accel/amdxdna: Add expandable device
heap support") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [6a1f6cb7593aebcdb4f9022410622128fb23b1a1]
stable/7.3: [c5b28fa97ba089db6a892e2af4bc6200ce451723]

CVE-2026-139775: microblaze: prevent ptrace writes to MSR and pt_mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139775

Introduced by commit 2b43845 ("microblaze_v8: ptrace support") in v2.6.30-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8518fd17ccef4a7d77877ccb0403b722106ad1a4]
stable/5.10: [709a5c11b298f80c9c6ef389dd28b6664c553a01]
stable/5.15: [015b67c5eb14aa9efc07df84573583b2d867568d]
stable/6.1: [b452438f3a3974dd12ad44ab05dd3489610f3022]
stable/6.12: [7373a9b732c0efb6b6e1f2385baa2acd6be20c58]
stable/6.18: [d370cedaaad61c397ecf89f055df5a5a02da5ebc]
stable/6.6: [27cbad56ff9967c5e1976719ded8e74e008691e9]
stable/7.3: [b65017801ed2cae46af8af16d91b6bb9eccbcd55]

CVE-2026-139776: soc: qcom: apr: clean up failed service registrations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139776

Introduced by commit 6adba21 ("soc: qcom: Add APR bus driver") in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7dc14f37ca4ee35040c67c4b0180dd7b32079caf]
stable/6.1: [fc8b553d61cc5ff47875344dc9aec5b1c5234e70]
stable/6.12: [0995f9123d9c17019108e95d110c58f26c3b1dad]
stable/6.18: [7c00f8a39f29994c2fb495c74811f465fac3d031]
stable/6.6: [36e7f2598831be71421e4d73cb317b696ec215f4]
stable/7.3: [5254160d7b6a72607297b66627a85e445c0c4e7a]

CVE-2026-139777: remoteproc: xlnx: Initialize mailbox work before
requesting channels

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139777

Introduced by commit 5dfb28c ("remoteproc: xilinx: Add mailbox
channels for rpmsg") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ca7dea7cb2e47f42c15ac7206c5e0cba23d292d]
stable/6.12: [68e1f11ee053146baf62bfa8891ad4fe17717ff4]
stable/6.18: [878a95a023735eb9555e71379b27c11c34e06ecf]
stable/6.6: [af43b5d8e66bc465a980edc298a375acada14213]
stable/7.3: [206fabdec2299f3f5d5109fec7cc9584c14673d5]

CVE-2026-139778: regulator: fixed: reject incompatible platform devices

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139778

Introduced by commit 4b74ff6 ("regulator: add support for fixed
regulators.") in v2.6.27-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7396c2dbbc1bed6c2c554d1ddf80d16e4780a7d]
stable/5.10: [e454eedb10f2af3ba842f8814dd599e6d0ea3594]
stable/5.15: [266559c59b59e189c29e065ac00d1c88bc8e7372]
stable/6.1: [d50f97567955178ad6da06742461668c08bcf0b4]
stable/6.12: [267da60b7157192439344a5c2ea45444f39f229b]
stable/6.18: [e9261524561614c4ad5fd1e9f007f9593ea1a45c]
stable/6.6: [1d349aa916bd6a9697d34dba821f988322943276]
stable/7.3: [8eb49d677eeedc90470514fcf0f3d03db87480ce]

CVE-2026-139779: drm/ras: Cancel and free message on get counter failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139779

Introduced by commit c36218d ("drm/ras: Introduce the DRM RAS
infrastructure over generic netlink") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9cc19bb8f2f6886392b9185b96bbef91b2f1a50f]
stable/7.3: [88b7cfa2a0d07bf129eb4c5a7d0518052fbfbf0f]

CVE-2026-139780: bpf: Reject oversized stream read buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139780

Introduced by commit 5ab154f ("bpf: Introduce BPF standard streams")
in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ea0b60fae724aa1147d4a07eda5131d3a9a9977e]
stable/6.18: [7880e414421f6317533c14e0ec686f16e71a6888]
stable/7.3: [589278b9f5b5a9d16357f9dc703d5911165e43a9]

CVE-2026-139781: drm/verisilicon: Switch to drm_fb_dma_get_addr() for
framebuffer addresses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139781

Introduced by commit 8c4ae21 ("drm: verisilicon: add support for
cursor planes") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [063019ac51afffda4ab3d658701b086caa0c8e9e]
stable/7.3: [e48e131830e370ffc0682bcea6af99e6f5c51a54]

CVE-2026-139782: comedi: addi_apci_3xxx: fix subdevice count underallocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139782

According to the .vulnerable file, this bug was introduced by commit
656e39f in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3de5aa458dede472a253266d02902bd95af8e849]
stable/5.10: [02a58681b48caf417edfdc100d1e7e28c0e66b97]
stable/5.15: [2aea3d551ef6b7f1354aab0ccba5d6a189e87e10]
stable/6.1: [40c86b6d61895bbbd83c774e362e0d2b6b584728]
stable/6.12: [e4ce30e393f264def20791662865d092cd616776]
stable/6.18: [6b5f7c695dbbba72b9a5991c084f09454b63bcb8]
stable/6.6: [e4a9298361c79fe7c809d61c9a546ddd0cdba566]
stable/7.3: [0d903b068e85848347f8641c0e51c45636ee4f60]

CVE-2026-139783: ovl: inherit FMODE_NONOTIFY when reading directory layers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139783

According to the .vulnerable file, this bug was introduced by commit
e9be9d5 in v3.18-rc2.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ff338af0e002fe217cfa16b1289b76f6b21fc72]
stable/5.10: [d0f1e713010e7706bd50552a0fb58dc7537fa2b4]
stable/5.15: [3b35ae5f771b93c2b1a49fa72f70f6a522b685d1]
stable/6.1: [268bf1aa5b52de142347de75098700f616490341]
stable/6.12: [80317133e06a3ca4f5a3343e9f0e0df1a4b7a023]
stable/6.18: [8a88208eed4173a572f195c0adc9e5b7545f7e81]
stable/6.6: [e9d1ef4cade7b6eacea46e875862b00252b8edb0]
stable/7.3: [0f2826c8db7e40a423bb0afc06e748341eef70e7]

CVE-2026-139784: ASoC: qcom: q6apm: clear g_apm on driver removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139784

Introduced by commit 5477518 ("ASoC: qdsp6: audioreach: add q6apm
support") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [be2172758f2b7c801ae80b9c8d1510b31eeffdaa]
stable/6.1: [d8b1b4641ab94f11c242d607ce0eb50c690ae35f]
stable/6.12: [7287dcff7fc65900bee9725d393bfc72f65c26ce]
stable/6.18: [fdf83caaf9661d9e88c75cad2cbc41af3286108f]
stable/6.6: [2b81ec95d370c1c29cad60d3bc0a6df0783177cb]
stable/7.3: [1b289b08de93766bfc3dac37ecfad5ddc0fc97eb]

CVE-2026-139785: mm/vma: avoid losing atomic VMA flags when setting
sticky VMA flags

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139785

Introduced by commit 2ab7f1b ("mm/madvise: allow guard page
install/remove under VMA lock") in v6.19-rc1.
Introduced by commit 49e14da ("mm: set the VM_MAYBE_GUARD flag on
guard region install") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c386d799f423685952138cab8d89f0331825bdee]
stable/6.18: [671d6e9b404f06c864e08e78123a4d4f84837ac0]
stable/7.3: [54b29a37539f6f6649a135ba55565360dd0ea569]

CVE-2026-139786: mm/vma: avoid spurious write locks when
mm->mm_lock_seq overflows

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139786

Introduced by commit 5e31275 ("mm: add per-VMA lock and helper
functions to control it") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7135a05838e85845e1bbf6caa6596a7e3b791a40]
stable/6.12: [068a80b062757b208fa8af13554bd07608848203]
stable/6.18: [59381aea52a464e882eb85a61728dc147c1b8b50]
stable/6.6: [23f50b2fbf48f18fd1a6f2195a33c354619dedab]
stable/7.3: [1a0b5660087189a322dd3b8f548701b887809d72]

CVE-2026-139787: nvme-tcp: fix use-after-free in nvme_tcp_free_ctrl()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139787

Introduced by commit 2eeeaa9 ("nvme-tcp: Validate the queue state
under the queue lock in the address attribute") in v7.4-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
stable/6.12 stable/6.18 stable/7.3

Fixed status
mainline: [b1d1f6b1ee03285690f12c2ebf23616416e6d881]
stable/6.12: [cd66e54912fe1d97824fcd4a0d378e7afa77109d]
stable/6.18: [b5e40f896d571e549b731a1bfe0eaddc63a9d2d3]
stable/7.3: [5f702934c09c36b03bc3ca94540e34cc1285942e]

CVE-2026-139788: cipso: stop modifying live ip_options_rcu

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139788

Introduced by commit f6d8bd0 ("inet: add RCU protection to inet->opt")
in v3.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1f2c5183fc0902892648f0453e38c0951cef3fec]
stable/6.12: [29e21acda251848a29bb1e8a629d74c0968c8fcb]
stable/6.18: [8f3ef6bcbe133c5efe28a8ee7e7430565ff63f0f]
stable/7.3: [d888b40c859fd71cc0c571d84cff6285ca69073d]

CVE-2026-139789: hugetlbfs: enforce F_SEAL_EXEC in setattr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139789

Introduced by commit 6fd7353 ("mm/memfd: add F_SEAL_EXEC") in v6.3-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b7f570e7cea761ec7eb4a3a9557a3a082d14e88c]
stable/6.12: [03ad7616aa417782697899a162cd67a5288c25d8]
stable/6.18: [d7992c7aac0a7a0251693618c3c75cba95e7cb58]
stable/6.6: [20e999e56828852726f2a15089eb96eef40c5c47]
stable/7.3: [119d89c16ac257a1e1272392635a86e0d52357ab]

CVE-2026-139790: drm/amdgpu: cancel idle work in hw_init failure paths
for vcn/uvd/vce/jpeg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139790

Introduced by commit 416e1fa ("drm/amdgpu: drop redundant
cancel_delayed_work_sync call") in v5.15-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a56c2536c399d57a9bb1c02fd411e0c25859af3b]
stable/5.15: [7672a1b890f9dba1da73e45ca1a285e5113d239f]
stable/6.1: [112e4af9de689f442e93191b01b69cf83edebb8f]
stable/6.12: [29a8665880b18e3e3c3c95ff6c7050bf2de2411f]
stable/6.18: [eee555f605aed2f0ea0e8caf30b477a489bc383e]
stable/6.6: [631a5bff7f3bd8703763cf890316811da1e74f99]
stable/7.3: [1276491ff0b796b70d119b3151728410ec6abdd8]

CVE-2026-139791: net: Use a dedicated flag to track disabled napi instances

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139791

Introduced by commit 689883d ("net: stop napi kthreads when THREADED
napi is disabled") in v6.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8dc87fc5d6a0eb337744737008177342a708bf36]
stable/6.18: [e559223fc6757b86fdc88c5d4d31268dfd4d10f8]
stable/7.3: [019739e177c18fb940a1247e2a0520f632abe1c3]

CVE-2026-139792: ALSA: pcm: Prevent O_APPEND open on OSS streams

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139792

Introduced by commit 0df63e4 ("[ALSA] Add O_APPEND flag support to
PCM") in v2.6.20.16.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9017bc3d13da0ea4e63be618c87143a7b69185e6]
stable/5.10: [906fbf130ae2706df3e05a1211d6bc11591c44db]
stable/5.15: [d53ca35ac1074e3c5b6c72b6dd30363507f5f09c]
stable/6.1: [b38ad5599d60172c549c85a91b49e13c588844fe]
stable/6.12: [401f58037219b7c5bfe9829d322ff367e51a64ac]
stable/6.18: [e0dbd2608acabeb4a76647423b32f13755875889]
stable/6.6: [0322b67d7718964a524ed76efd7b7488545f4650]
stable/7.3: [b15cb2a3c074f6b240fd71d3f27850c4ca9af475]

CVE-2026-139793: inet: frags: bound the wmem charge of the socket
completing a reassembly

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139793

Introduced by commit 1868545 ("inet: inet_defrag: prevent sk release
while still in use") in v6.9-rc2.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/5.10 stable/5.15
stable/6.1 stable/6.6

Fixed status
mainline: [b71c101bbb9814d163c00234d43c41f0a17907d4]
stable/6.12: [6ee928d489fae99aa2108dff346b5afa142b9d3d]
stable/6.18: [dad6663a5dbf5f23c5921f0e2d0709560d388fa6]
stable/6.6: [2970a56311e4b26e12acdc9c53887243283e8b02]
stable/7.3: [38f0414192e7ed0a7f250a64d5dfacd6d6139098]

CVE-2026-139794: f2fs: fix to fetch ino via ino_of_node() under cache lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139794

Introduced by commit 2049d4f ("f2fs: avoid multiple node page writes
due to inline_data") in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd6d8b1891395b681f2060916a4b83880b765698]
stable/5.10: [afa14d79fc253f7720ea4e9643d445239d2254ed]
stable/5.15: [4c54fd8022208091095c5b6b44ba8d802728e538]
stable/6.1: [46adb259a4109967566d42fc3dac7dc50c0d71e4]
stable/6.12: [0f172944534539a6691e3ecec741fe35f3ca4cb3]
stable/6.18: [5a14e294c216ab0b74f4b62a8731c0d722221f54]
stable/6.6: [d524abf8d9e798e985dcd0c4bf08b04c03fcce6b]
stable/7.3: [23799d77a244aaa9c3c5f7d505d5cf76325729c6]

CVE-2026-139795: net: mana: Add support to process throttled EQEs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139795

Introduced by commit ca9c54d ("net: mana: Add a driver for Microsoft
Azure Network Adapter (MANA)") in v5.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [684603842b78f75835d21fdf5c19ae717ed8eb1a]
stable/7.3: [d2594e1a49c1cb45561cb7543d139627beb47f43]

CVE-2026-139796: ocfs2/heartbeat: serialize concurrent writes to a
region's dev attribute

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139796

Introduced by commit a7f6a5f ("[PATCH] OCFS2: The Second Oracle
Cluster Filesystem") in v2.6.20.16.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0a8f258c0f012314c36b9e4818cdc0178c68f891]
stable/5.10: [f46a0fa16ba2d27f8ef4af817006803b86fc948d]
stable/5.15: [9b153aeca9b4cdc0d220db0871ea2f6d3b82ea81]
stable/6.1: [7e21341daa3f032901a026adfb5195c6e93d6db3]
stable/6.12: [34d005f236ec2fe6e3aea80c7070f28261b63fd3]
stable/6.18: [2f90a8c3433854ab065d82326aa6e186a70b5b0d]
stable/6.6: [6479a6201fab97c5a4414f68d8a60deba747101f]
stable/7.3: [0edd3a7cd5185cbb616316731c3c5dd0e0442b4e]

CVE-2026-139797: ocfs2/cluster: hold a reference on the heartbeat thread

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139797

Introduced by commit 688bc88 ("ocfs2/cluster: keep heartbeat local
node stable") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [aa2e38aabaae87236290e486a2b77cfa3adfbebe]
stable/6.12: [4d1f1994f2aba4a4851c8fbea7f2c12a7c27164d]
stable/6.18: [db6ad77a25a168756be394806bd65d8a9d267fc4]
stable/6.6: [d8db249281cc185ad7d25051c85b3dcc3a697bee]
stable/7.3: [209d372db6827617329f7129253044d0fcd854bb]

CVE-2026-139798: mm: do not unintentionally overwrite atomic VMA flags

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139798

Introduced by commit 2ab7f1b ("mm/madvise: allow guard page
install/remove under VMA lock") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [13fc99f46399c9d38d1b54ecf0a3f387ba04d05d]
stable/7.3: [a336cd46459c1a7608cc805ec04a59890e993baa]

CVE-2026-139799: mm/shmem: hold off eviction in shmem_writeout()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139799

Introduced by commit 6344a6d ("mm/shmem: writeout free swap if
swap_writeout() reactivates") in v6.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8f59173b5ca358bf4d1017b44da3cbe6faa80daf]
stable/6.18: [d64fd1229fb1437d7c62c49eba82691bfd65d541]
stable/7.3: [f53ee5a65460010cabd75895d83258d90923ca7a]

CVE-2026-139800: 9p/xen: drain response work after unbinding IRQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139800

Introduced by commit ea4f100 ("9p/xen : Fix use after free bug in
xen_9pfs_front_remove due to race condition") in v6.3-rc7.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt stable/5.10 stable/5.15 stable/6.1

Fixed status
mainline: [7b6f2e3c29fb4d76f1e4973280792eabbd526602]
stable/5.10: [ca5484c01b8f243033f2f47cc66543e2709364ae]
stable/5.15: [94698ee77d4306d06edb34a1f3a24428e9153489]
stable/6.1: [d0ae83217f0f756bfbd185f3abbf0dd0f91c116a]
stable/6.12: [f7cdeb1569ec7c722500454afaaf81b65e98c9ef]
stable/6.18: [9196431a31b4cd121c71ecc2686ac319874cfbef]
stable/6.6: [93ae5935761c46c4545d47985e5b749131e213a9]
stable/7.3: [80461b4cf0dde46f592cf57451a8cb9cad4f9bd0]

CVE-2026-139801: KVM: nSVM: Check validity of vmcs01 save area copied
from SMRAM on RSM

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139801

Introduced by commit 37be407 ("KVM: nSVM: Fix L1 state corruption upon
return from SMM") in v5.14-rc2.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [053621535f014085c935879582dd3b65964a0dce]
stable/5.15: [2809b85d6e3c719c1328c4d8c9687bcbdb66ae81]
stable/6.1: [21f51c4589e248a59401e1718bebfd5dd1451538]
stable/6.12: [96f53e92062f43e451cd2a2f30979f2ec78728bf]
stable/6.18: [61ac218e9f816f82e46f7bee671557b52de21efd]
stable/6.6: [0e46b23d4258cfef79af4876622b2928e5ad0e12]
stable/7.3: [98c9b4348b33c7e575dff7d4dbac6df8e2f638e8]

CVE-2026-99812: fs/ntfs3: fix slab-out-of-bounds write in attr_insert_range()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99812

Introduced by commit 9256ec3 ("fs/ntfs3: Refactoring attr_insert_range
to restore after errors") in v6.0-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bf9a6578e03b065335836e025356b4b9170b9449]
stable/6.1: [e054aeaf756808656dc90023aad8ca4e906cbe1e]
stable/6.12: [8bb706de22b741ede9c86244a5cca55b9b79ecc1]
stable/6.18: [a0663cf4bfaa8afb0f7318e9d024425dc8beed05]
stable/6.6: [e784ee49dffa83a53837884ffbb123575c8dd179]
stable/7.3: [ea6e4b5031cfd6ebb84e26c3766e8591979e8125]

CVE-2026-99813: fs/ntfs3: check INDEX_ROOT resident size before use in
ntfs_read_mft()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99813

Introduced by commit 82cae26 ("fs/ntfs3: Add initialization of super
block") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d0ac69ce3af4dbae01d4f064b7482f0c5440dbde]
stable/5.15: [a25ff2c3469e2f5774ccf03785b8f98b57fda74f]
stable/6.1: [92dfb05d7e947110e8baa0f5ca2125f6faea2122]
stable/6.12: [bc6ba85987b809855f6997b9a8d2bef91fd5c54c]
stable/6.18: [47d638327828256774494a707f8da390ce218043]
stable/6.6: [aa9e9261daec2e46c100b6df2be4892de5aee4c9]
stable/7.3: [1366a00d35950a7f73d9e6a6d9a3c01c0d391f84]

CVE-2026-99814: fs/ntfs3: validate $SDH entry size in ntfs_insert_security

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99814

Introduced by commit 82cae26 ("fs/ntfs3: Add initialization of super
block") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b76487f94dacc2884135ce9a7bda61ce7ffa209]
stable/5.15: [490a45af61b15d7332a65da8ba9f083be8e9a026]
stable/6.1: [b2e32ac588a0b8a4587220272ef23fcb02525d70]
stable/6.12: [6ae7bbe6fa26979ebb9cdfe0045aa386ed0c7c9c]
stable/6.18: [f846664707c9e9d6845a2c3b0d106e6b4808cd2e]
stable/6.6: [f737853873c851ad05b872aa5fb72073bb13abba]
stable/7.3: [4dcebebc651bb2e6af064d464e0b357c77a8800f]

CVE-2026-99815: fs/ntfs3: validate EA entry layout against ef->size in
ntfs_read_ea

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99815

Introduced by commit be71b5c ("fs/ntfs3: Add attrib operations") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [01e56820ef52d14a5560fb7c0c6f2f75ef6f9393]
stable/5.15: [9d878b65f8de50bcd350577274ee2269ec966e06]
stable/6.1: [53d58a880c6054761d753c7556c298c8898dddf8]
stable/6.12: [a43bdd6efbe733c9d5072d045294247a4b1e4d6e]
stable/6.18: [bdd318f6aa4150b252c86dd378fa43d9a51107ff]
stable/6.6: [bfb7f7493c172742ab16fe54b3b042160ee5501a]
stable/7.3: [5a2cdad7cf53fcae9bb9641b578ec10d3c0dae16]

CVE-2026-99816: fs/ntfs3: take run_lock when freeing offs_folio in
ni_decompress_file

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99816

Introduced by commit 4342306 ("fs/ntfs3: Add file operations and
implementation") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad39d8d90fa0fd99b2714d4c84c6f4e1c399f1f4]
stable/6.1: [54c86540227047f1da386d95e495c39325b39ca5]
stable/6.12: [1870c0cdc16b24dc781ab64ac7394e06231c2010]
stable/6.18: [815ab354f4b53709959af1a0f8dd49177ec85f85]
stable/6.6: [7c9a86ea4ca7dad5e07b01c82f8b02ec1e248a27]
stable/7.3: [b7d33425b951b7a14bb8bb4b3ef52f942bffc4f7]

CVE-2026-99817: fs/ntfs3: zero frame pages on read error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99817

Introduced by commit 4342306 ("fs/ntfs3: Add file operations and
implementation") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a32e893a077a4b0d3b04c86cb7f69e354a187995]
stable/5.15: [fe4d97ff5ce396a482b2af2ca2b2544736dc89e7]
stable/6.1: [cd237d7a5f54b1c883790cc182fd6cb650e85ead]
stable/6.12: [eef961d6365eca8b3151aa733faa6450ae1f0397]
stable/6.18: [737edf5ce4af0d0cdee4cd2e9911c871150293e0]
stable/6.6: [7c090b6dc70d7b854c5ff8005acd5f6e4337e896]
stable/7.3: [4d9c54cff28386ce761b5d54e210acef74d3e39d]

CVE-2026-99818: fs/ntfs3: do not mark frame pages uptodate on read error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99818

Introduced by commit 4342306 ("fs/ntfs3: Add file operations and
implementation") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [80218408836fa6fc91a9c26a9c014f81abf9e41f]
stable/6.12: [393af40d5987507cd0b27d219160ecaf9b214291]
stable/6.18: [7b05d9d752cc065d51a79b8503dfb45995488177]
stable/7.3: [69c86ec04303d4b9b128d6149073ac959a667853]

CVE-2026-99819: ntfs3: fix out-of-bounds read in ntfs_read_mft()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99819

Introduced by commit 82cae26 ("fs/ntfs3: Add initialization of super
block") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a374d9be8267834dc534e55f01e5e01765cab4c]
stable/5.15: [feeddef5523d56e9a0d101181d5645d6881d3830]
stable/6.1: [a0340f7bc98d5eef1654201f881b6893b457f9dc]
stable/6.12: [39ee57c2f55a5720c5a6de2b16de358fb53e0089]
stable/6.18: [f47f4fb45607062c46dd15b4b37b6b527d556f14]
stable/6.6: [c0c73f63c47ee44fc7e07708217e8b7aaf816ab4]
stable/7.3: [5193cdc5e113df0198d1074fd268fc3c8e912284]

CVE-2026-99820: ocfs2: fix array out of bound access in __ocfs2_find_path()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99820

Introduced by commit dcd0538 ("ocfs2: sparse b-tree support") in v2.6.22-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6193ce7896afb52a321a0063c8b6a45e477a84e2]
stable/5.10: [825e31b1dd0711d3e611b0e53c43d905471b15b5]
stable/5.15: [3f777a202b58927d2b9b79c500ae1c8b89b8d436]
stable/6.1: [3d608a953dc4bdd39516a79b6ffb8924736bb000]
stable/6.12: [7c07e14de49ec2e0080e2d6bfc5709502f88ed34]
stable/6.18: [f254281e111578ec90f4434f34a7264521173359]
stable/6.6: [cf8e485c3e76c8caad3bb91539b08bc11252676a]
stable/7.3: [bf8a21fb049f55804d9a5ad7cf864e71697df0cc]

CVE-2026-99821: ceph: fix off-by-one NUL termination in
decode_encrypted_symlink()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99821

Introduced by commit 79f2f6a ("ceph: create symlinks with encrypted
and base64-encoded targets") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4da259ea8bf4bd6a91a63f33630a26592d2353f8]
stable/6.12: [b3c32a18d13eca0a7dedb71992e043a2070ced72]
stable/6.18: [9275d246bb6f0796dc7e83f587f3b9bd63f4c31a]
stable/6.6: [a6b751f04e3383273f3f788136320485636ae48e]
stable/7.3: [a59568451161ece882e7847591edf9dce7fae287]

CVE-2026-99822: sctp: hold transport reference across connect wait

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99822

Introduced by commit 668c9be ("sctp: implement assign_number for
sctp_stream_interleave") in v4.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5bef8649bb9ac4b2a014bcc227202ebd2df824be]
stable/5.10: [dddfe44a72d00a13e02f8aabbb0120cba6999d4f]
stable/5.15: [09f35bc63904a5cbe5d9a3131597ece0b90c213b]
stable/6.1: [b875b9ac6c2c162da19c867f85676e34d0fd350d]
stable/6.12: [166ae81eddb346ed7864e4c3265cd047ff66f5f5]
stable/6.18: [a3203fbd9bf6e9201cae0f846df3e8badbceb814]
stable/6.6: [089f24da5e5b58f77e5e893c90fa1c1bd477b59c]
stable/7.3: [98cafb9310ee0e8ad2c72f34f2484dbcb6f5e423]

CVE-2026-99823: x86/bugs: Mitigate TSA on AMD Zen5

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99823

According to the .vulnerable file, this bug was introduced by commit
d8010d4 in v6.16-rc6.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [cf27412f19c9cc5909b9107cd1b3f4ab7608e362]
stable/6.12: [2a3f486bed45e031abea575783fdf326fa2f658b]
stable/6.18: [de5b233cfc33e0e8355599a487a69dbbeba2150c]
stable/6.6: [73f789b2c6b78c014e86a5f9594a207f5ea78aea]
stable/7.3: [5de6a41199e2e5c3e9e44aec8dcdeb325b666ea0]

CVE-2026-99824: fs: let backing files inherit FMODE_NONOTIFY from the user file

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99824

Introduced by commit ebe5596 ("fs: get rid of __FMODE_NONOTIFY
kludge") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c3d355f427cea70fbe31b49e21f1915dbf37f2e6]
stable/6.18: [0da582bda88a6b0621aa9c6305354a14244bd922]
stable/7.3: [cee09adbabd1a15e6f22b421f836a55782ab0707]

CVE-2026-99825: splice: avoid stale f_pos writeback on error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99825

Introduced by commit 7995bd2 ("splice: don't pass the address of
->f_pos to methods") in v3.10-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [79b496ebe382866e3a05090b7dc9ae95e85e65b2]
stable/5.10: [b4a95e689fd42a988a36f454dbe113db677e4374]
stable/5.15: [3c90f154220720b409e243e2cc94534c42e912f2]
stable/6.1: [ab0aa486a687e5467910f601a7afc6a4bd4a831d]
stable/6.12: [3a2d1aa0e395b5f190fc1a89bbe41f857b20ce60]
stable/6.18: [8bceb60345446206ddaa648020e5bbff65409af8]
stable/6.6: [bf8d84f78fb8ed4a00e259184bd73830108dd1d0]
stable/7.3: [9802608232a65e6054bad9def7d3df03c567bf58]

CVE-2026-99826: backing-file: always end a queued write

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99826

Introduced by commit 2406a30 ("ovl: implement async IO routines") in v5.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [627cdcbc2a2eceb0452078a0c14370f9f1f17a91]
stable/5.10: [f3a432558686e2a5338e228acb2a464fff5995d8]
stable/5.15: [4fbdca296d8b54d680784282bf007945454820fc]
stable/6.1: [9fef91f9e63b66743d8ada7436c44adf3f85859d]
stable/6.12: [3bf132de175803dcea0d6598b47d467cb6a2a1b5]
stable/6.18: [c3fd39ceaaeb43b45a6ffddea62b9f09eeb3aeb7]
stable/6.6: [7219ab069818c456a46e2303948f286e9f199947]
stable/7.3: [501ed625cdd25d5a264e1a553439963f9a810b63]

CVE-2026-99827: iov_iter: fix NULL deref in iov_iter_alignment()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99827

Introduced by commit 111a12b ("io_uring/rsrc: reject zero-length fixed
buffer import") in v7.0-rc7.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [a290a9e5cf5fbba05d6c59b94b36d00f4fc15ef2]
stable/6.18: [325b62c95822975a65fe5d0c70e106a68f1ee700]
stable/7.3: [5c38de5f536e286264be35a71c2290f5bf947bab]

CVE-2026-99828: backing-file: enforce append-only and immutable backing inodes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99828

Introduced by commit 4a90451 ("fuse: implement open in passthrough
mode") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19b18e01d0361ce495be153ecce80b581086ab3f]
stable/6.12: [23b0b7d7c79227009c3a11e12fe11b8a406b0fbe]
stable/6.18: [4a70894450cb4d0d5308a9b831e30a8fe0a5a156]
stable/7.3: [6e68116a8559a7d181c836043d357e9c9b20b6a5]

CVE-2026-99829: aio: fix NULL deref when a fault races ring truncation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99829

Introduced by commit 36bc08c ("fs/aio: Add support to aio ring pages
migration") in v3.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d53b5aa5cfae27e4d236fc0ab9581085d27f7d33]
stable/5.10: [b031d0c04290243518e039722c71a6f79c6da58f]
stable/5.15: [e9fa4e8be87ad956284983343d2ef467249192ad]
stable/6.1: [bce87cf80ac252d2ce397eb572893e48e5ef68e3]
stable/6.12: [423c58fad30cc18742f8a1891e37b07120b508db]
stable/6.18: [7d0e4a0f1aedaa81250538b9c115a4ba53d69f1f]
stable/6.6: [243f73973d28653feaab5eb571defe54f4292a39]
stable/7.3: [e1f58c0f5b89863e300e290187a2bb000719f5bf]

CVE-2026-99830: arm64/gcs: release GCS on failed fork

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99830

Introduced by commit 506496b ("arm64/gcs: Ensure that new threads have
a GCS") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [078e122f3bf000dd45965997b66deac10ee580fa]
stable/6.18: [82be0c93794d77a70c6e8799a2fce46e84b089a8]
stable/7.3: [9af2f7e0994af496755bf5142607d36f258df214]

CVE-2026-99831: apparmor: fix profile leak when a policy load fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99831

Introduced by commit 637f688 ("apparmor: switch from profiles to using
labels on contexts") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce94927fa4173fcc1eca27bdc65a140064c8f1e6]
stable/6.12: [086a46c82e33270815c8bbbdae5238136d44cb19]
stable/6.18: [fd17fdf972e16cbbcc7e930a8e03fdb694319aa9]
stable/7.3: [2390625ee60eb12b6ffd9834511df250c1634bb3]

CVE-2026-99832: apparmor: remove fs entries created by a failed policy load

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99832

Introduced by commit 5d5182c ("apparmor: move to per loaddata files,
instead of replicating in profiles") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6ec46f8f1977d218bf2494ce276152b2d01424af]
stable/5.10: [3a7ea2442232e8c0412c2f7991f21446212523ed]
stable/5.15: [655f3ab3bd40582e5bc108f76424ba5522e47a43]
stable/6.1: [4a8d7dafcb5cb34d8ff5a1849687d679e0f84f30]
stable/6.12: [619e86e1cbba6fd72afa8c338b52f23356f3e8a1]
stable/6.18: [a08cef6d1aead92a85dea5a8b7a826b4355d0303]
stable/6.6: [1d0514f58613edcd1c143cf371010769a7aacd87]
stable/7.3: [1ef534f49b193036fff65a8270b7afd990cb57c3]

CVE-2026-99833: apparmor: fix query_data() output overlapping the lookup key

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99833

Introduced by commit 317d9a0 ("apparmor: update query interface to
support label queries") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d30844001360a403a511cf24fc75ecaa6a7a7544]
stable/5.10: [decf312cdffb13c2c3b5d5217ae7d85e45150f88]
stable/5.15: [e4c6ebf03802ee9e6de2be36d231462d30d49fb0]
stable/6.1: [cddbf0c270b7bb2b21deb7dbcffd9802be23da4f]
stable/6.12: [f2143b4ecaf6afb81a785b6bf976274e16e58997]
stable/6.18: [ff9f9a86b5b3e0942a96b6a1f91ed074090203c7]
stable/6.6: [54f911b9c19582927c932b809e693db840b97e3e]
stable/7.3: [64d601ac18874892cb96bf81dab1fedfe77f41df]

CVE-2026-99834: tcp: fix reordering addition overflow in MTU probing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99834

Introduced by commit efb8763 ("net: ipv4: bound TCP reordering sysctl
writes and MTU probe sizes") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/5.10 stable/5.15 stable/6.1 stable/6.12
stable/6.18 stable/6.6

Fixed status
mainline: [c1df9c0c0536393de43310f84ca4f8b217271a00]
stable/5.10: [07ab5f9fed289aa46419fe00831f14b96114dcf7]
stable/5.15: [d4fb5dd7fd9d6ed8e78892ae75dc5a6689ff8dd4]
stable/6.1: [3dbd562d2821eb38c98c097e1f728b39a5e81291]
stable/6.12: [064d2878185f9f4e86c59baa98f14281a78ea1fd]
stable/6.18: [464df36ba29d68bfab38d19c18127fdcebeb5a3f]
stable/6.6: [a5613e956e032f8babfecd736740c8ad38ba1c06]
stable/7.3: [7653d28a1b7d93d886906c6c088de5d77a788031]

CVE-2026-99835: net/packet: check TX_RING fragments before memory accounting

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99835

Introduced by commit 69e3c75 ("net: TX_RING and packet mmap") in v2.6.31-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dc4dd12f80e499dc034710cd8195489abcf0b059]
stable/5.10: [7e6e5dbf857af7d3a1cb85338e2969911bfcaf64]
stable/5.15: [720b14bb971d0216c135f43d146b8bc3c231e296]
stable/6.1: [293fd9536355b97ae5f72e714adea05f6b3be14c]
stable/6.12: [3e3fb4bc8db7e59bf06b31df26dfbca56fdfa8d2]
stable/6.18: [7d6eccadf776e56f13873b1b8de4e7583b51fc02]
stable/6.6: [fe11c2ef56767e5cd748030fe38e8d17101b6d13]
stable/7.3: [a7b2e3bac0e1bcde13810f6b9b20408a89117deb]

CVE-2026-99836: apparmor: check accept index + 1 is in bounds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99836

Introduced by commit 6f442d4 ("apparmor: fix profile verification and
enable it") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [afe5d5a747393cb3d00795db31d7fce5108a766a]
stable/6.12: [1ef71b9b07010096a410dbab7953a0104d5c450b]
stable/6.18: [e5b1fefc2dcd8951874be43f409c8a61f574f6d9]
stable/6.6: [b816ebeb649ce7fc36921fab226dd58bb12b520d]
stable/7.3: [92ab39831d6931bdd1a669c513baafdb9cf1c22d]

CVE-2026-99837: apparmor: avoid potential double free when remapping DFA tables

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99837

Introduced by commit 9208c05 ("apparmor: add support for 2^24 states
to the dfa state machine.") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.12 stable/6.6

Fixed status
mainline: [7ccd884a5e5386f4c7d98625113f4924f70286b4]
stable/6.12: [76688f427045ed2332bcd9fea6dac6e5b6117efa]
stable/6.18: [4971c6f821ff06a01c0779d0b1f9d0fd6452e3fe]
stable/6.6: [7710dc49ae10d3493a18e5d53d7ef05913025e2d]
stable/7.3: [8d41718618ed58bab0cce12811c6a62491988f45]

CVE-2026-99838: apparmor: fix refcount leak in aa_get_newest_profile()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99838

Introduced by commit 637f688 ("apparmor: switch from profiles to using
labels on contexts") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [33ed50716251d5b2875706c40d0c8082d46be0b1]
stable/5.10: [d8a4aac994f8497b20ace6c3ca33425c80ab7492]
stable/5.15: [c70aba4b08a081cae49aaa7f94e76758b221b01b]
stable/6.1: [52e2c4b19e5a097e7c3fa99a39ad66b9d307c33a]
stable/6.12: [e89a7966686b80e9a0e4b49c6040b6a18c6c98aa]
stable/6.18: [8c054c71d47d19472d2aa2efbae89d2c85e0b7cf]
stable/6.6: [d8bc7adff286996fd3e5e984e25eb2359eb5cd94]
stable/7.3: [dabd6ac70acaa838e011df72286734faa318f99b]

CVE-2026-99839: pidfs: don't let PIDFD_GET_INFO miss a reaped task

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99839

Introduced by commit 7477d7d ("pidfs: allow to retrieve exit
information") in v6.15-rc1.
Introduced by commit cdda1f2 ("pidfd: add ioctl to retrieve pid info")
in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [172658cf600904ff6121e240f69a0ccb36e65d6b]
stable/6.18: [53d02e55c115dbe5ee455292009132713fbbd6f2]
stable/7.3: [830ff89b391e561b16e195bb2d92fded2d8c0456]

CVE-2026-99840: tcp: check congestion control restriction first

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99840

Introduced by commit 8d43259 ("net: Only allow init netns to set
default tcp cong to a restricted algo") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt stable/5.10

Fixed status
mainline: [dda51b73721684637ab8e9bd97c78228b99c4bd2]
stable/5.10: [7cd2c6ae977e93dc42bcdc36ef5899aff244da83]
stable/5.15: [373354e058cde834155480d0e2840f4f280108f2]
stable/6.1: [dc4c138ad6019371a6ef4ce95037f567c06fae93]
stable/6.12: [b559449e3fda9fa5b5e7c6c8eccc8df0dec88c7f]
stable/6.18: [f021ba9c6f5e60560a040a54d22df166106941fb]
stable/6.6: [08c28d356eb1009e10b27e000a9e80d56f6241cc]
stable/7.3: [2dea9ba94bc286f7b4f754642eabd71b8b92e7ac]

CVE-2026-99841: proc: don't let an entry below /proc/<pid>/net be a mountpoint

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99841

Introduced by commit 1fde6f2 ("proc: fix /proc/net/* after setns(2)")
in v5.0-rc5.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [eeecea75ece2ba894bee4d3c53ed2e40abda8f0e]
stable/5.10: [a596be2ec595c51c8aaf04eea9bd9ccb1959284c]
stable/5.15: [141294337bea78c9adacc0555273e6aca2f8eb74]
stable/6.1: [624835b96e86f39708c680ba99dfe5d4bf1c819f]
stable/6.12: [e83abe6bb7fea184518973773eff55301bd460f9]
stable/6.18: [594a389f90686159f4a2198f370b43fcec01fdec]
stable/6.6: [ab4efbf1f0d64763f2ba48a429c90306fecf6dcd]
stable/7.3: [aece5f74f1e4a112f52adcc2af9b888ab2072562]

CVE-2026-99842: blk-iocost: abort weight transfer on invalid donation weights

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99842

Introduced by commit e08d02a ("blk-iocost: implement Andy's method for
donation weight updates") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c810ee88cdab27f443c32270dc7c0eaad2cca3f8]
stable/5.10: [735bacfe7238f465e602c73cc3c0acf08bb65b1b]
stable/5.15: [a3db8d7c21e432764c5fd6fd0d52c688258f1b90]
stable/6.1: [5eaf8d58dfc08274e0bf62b04e25c418ce624113]
stable/6.12: [eaf8b5f9cd5222f9ae02b43fd968e331aa8195cb]
stable/6.18: [bf04f8bdd6f0065afe6997a4a2affeece2090d57]
stable/6.6: [4cb4db33ccea29a9fc5fffff7d2cc9497266c72c]
stable/7.3: [4c24ed7a2653db137297fe8120daab7a84854290]

CVE-2026-99843: userns: don't drop the exec securebits

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99843

Introduced by commit a0623b2 ("security: Add EXEC_RESTRICT_FILE and
EXEC_DENY_INTERACTIVE securebits") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bf5ba73c9bdd5e872eb35e801e429a3b526f8f04]
stable/6.18: [24705093eeb28c70f56ea509d9110e802435b1b8]
stable/7.3: [a0da1ee51f1dfa7c3ddac48bdb04858264b56539]

CVE-2026-99844: mount: refuse setns() with a shared fs_struct again

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99844

Introduced by commit 303cc57 ("nsproxy: attach to namespaces via
pidfds") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [948e604aca8af30490accf7d46d44814ffa26f80]
stable/5.10: [3e6b5d49e7dcd666b24ac69ebf2f7b259a80bbf5]
stable/5.15: [d2568eff8b4b743f4ba69517139874193fa67053]
stable/6.1: [431f2f11e6b0931808e3646554630075c7a32b83]
stable/6.12: [b41c74168f4b1ffe0823992e40caf69f8d68f16a]
stable/6.18: [0aba8e759cfcdc6242348dc82b97c96405f90762]
stable/6.6: [f49d140326bc3019eaabd10d17c6b90448c7eb88]
stable/7.3: [06ec699318fe3a1747bd49ccd8af577db2fd8419]

CVE-2026-99845: iomap: keep large chunks from defeating the bio cap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99845

Introduced by commit 0b10a37 ("iomap: support T10 protection
information") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eb8ab8c23e71c6ae77dedc45de2a57a61558e5d5]
stable/7.3: [3ace65e1001ea5fa82a178a1d3178fef1f6da3a2]

CVE-2026-99846: iomap: don't mark unwritten parts of a folio uptodate

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99846

Introduced by commit 9dc55f1 ("iomap: add support for sub-pagesize
buffered I/O without buffer heads") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a4193b4af359db84b2cdf3a040752861984c636b]
stable/5.10: [4057744d3eb110c563c6e26dea3c1672c4a782b7]
stable/5.15: [b27c7d2fbf3cc91236b02f2252f19a2996fb77f4]
stable/6.1: [c9370de5301e30f14839b7f955e6f45c30bc9dc3]
stable/6.12: [21b81cabfc4d626d2b3d5ea949d4e6246fa53ef0]
stable/6.18: [5fbfe1b40716d17bb1315a19f4dcd466737f87f4]
stable/6.6: [dff8ce6ff2b8ae5dbe67c32b68f95567e2283cbd]
stable/7.3: [526d31b2b579b5c93efc2863caf92fae0638cbcb]

CVE-2026-99847: apparmor: don't revalidate inherited files under
files->file_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99847

Introduced by commit b1aea2c ("apparmor: fix race in unix socket
mediation when peer_path is used") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [a913281f600157aa036b7c02afbb18a0ac115187]
stable/6.18: [a20f98ffe158ea5eeb9932a3badbce267cd04917]
stable/7.3: [43aba2eeaa34e045bdd73abfe66c8bd3fed97852]

CVE-2026-99848: apparmor: fix NULL ctx->peer derefs in unix socket ctx updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99848

Introduced by commit 88fec35 ("apparmor: make sure unix socket
labeling is correctly updated.") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4de32fd05ce9e63b492899215ea929e7d306cdab]
stable/6.18: [084a9234681ed6e2f8828341984d8770fb10ab66]
stable/7.3: [0968d98e72356652aaf0ac029a16a36e5f4d46b2]

CVE-2026-99849: fsverity: Tell LSMs about signature only after verity is enabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99849

Introduced by commit 7c373e4 ("fsverity: expose verified fsverity
built-in signatures to LSMs") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [28d74059fddbd8ae83c7715056b303c402071f6f]
stable/6.12: [17f3e9cf7fa8365eb244417958c5b12c367c8922]
stable/6.18: [f1b790d81caadfc71276885fd02b93ab56c04e05]
stable/7.3: [5f0436428b871b2cc800228837ea49a44d5169ec]

CVE-2026-99850: fsverity: Explicitly require FMODE_READ to retrieve hashes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99850

Introduced by commit 4dd893d ("fs-verity: implement
FS_IOC_MEASURE_VERITY ioctl") in v5.4-rc1.
Introduced by commit e17fe65 ("fs-verity: add
FS_IOC_READ_VERITY_METADATA ioctl") in v5.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1acb4fd2d011c4bd6cc961095ae17361c71ff61a]
stable/5.10: [bcb5330153a89af3170a18fb887f3b37305c2cbd]
stable/5.15: [666a39fcb5c9bcb600877480b121a91f59f3744e]
stable/6.1: [f1f23cb28ae75284453d3947fb97d66b7fb85d6b]
stable/6.12: [9fe2f9b04681b2a1e3b516395ec3631967c77114]
stable/6.18: [02c8f665755b1f43a82b333f04e7f7c52cce9865]
stable/6.6: [054901c3a5c0c5be4ac4f5889a1f31133701fb2e]
stable/7.3: [c4b9b5e0cac400c13d02ea71b44525d68170e7bc]

CVE-2026-99851: nvmet: Free the old negotiation state when restarting
authentication

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99851

Introduced by commit db1312d ("nvmet: implement basic In-Band
Authentication") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5c279fcabb0ea7ba61881c13027b15d8054b8abd]
stable/6.1: [337c724fb61e438c64b00d71839692db6383a693]
stable/6.12: [8a264652e015a8ed96e666ab8d8cf21a0c71b3f5]
stable/6.18: [1890437496271781a9d4ab1ba2ba9bbe4cc7c073]
stable/6.6: [bfac75f0339b74c43b4a5d3811450b3a40a42dc1]
stable/7.3: [21a812abcc98ea8f68e22768577dd76ee63d4354]

CVE-2026-99852: nvmet: Finish the blk plug when integrity allocation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99852

Introduced by commit c6e3f13 ("nvmet: add metadata support for block
devices") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18fc5f6f1ca945630dae5404265de55d65194e22]
stable/5.10: [1a49e0627949143b63c083d451a60724a15c0070]
stable/5.15: [15b675954a96e4ec29f989bd45a3d25c3ad7e6f2]
stable/6.1: [a84876e6a26c00e9629bf511907a93cc85fee221]
stable/6.12: [ec6dadd81a16e41cf08c3d376517b46c587373a4]
stable/6.18: [13ebf8ef96ac6988f56167a2e50ae290d59fc6f6]
stable/6.6: [d761553e52e2a2c48ddd280266a29a8f671e1992]
stable/7.3: [c0b4e770ec74f7d3cb3c9961a08ddd4c12997f79]

CVE-2026-99853: nvme-tcp: fix io_work priority inversion when send_mutex is held

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99853

Introduced by commit f42d479 ("nvme-tcp: fix I/O stalls on congested
sockets") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [5db358f3a7f9c33717622c1597d15c4c91997b19]
stable/6.12: [bbca60a0ac5dca1d2f4e547f0fa0402001d12299]
stable/6.18: [32bfe3eddb18691b482893c730fd71b0996e4aca]
stable/7.3: [6aba58adb5ff9d4b62b820518f409f1ee615021a]

CVE-2026-99854: nvmet-fc: Tear down the association when the admin
queue allocation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99854

Introduced by commit 0cab440 ("nvme-fc: fix a missing queue put in
nvmet_fc_ls_create_association") in v6.2-rc7.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt stable/5.10 stable/5.15 stable/6.1

Fixed status
mainline: [11db8ab55e1a7533e9cfe57687ab142ba67d3c84]
stable/5.15: [468925371a236d82a483e8fb04e1a17a81ec5036]
stable/6.1: [6c7de9561ef6e229456e7a9ba0b6964588372197]
stable/6.12: [1754fc977a3d4674a6bb875cfcfb4d0ff9009b54]
stable/6.18: [5e4325c515dc5719d2dab3520327d1f04c661596]
stable/6.6: [f5e4a58a9ff7a37b0324ff0f9136b88949adc6cd]
stable/7.3: [142aff2ead903d437650b938d9eb0c8c1a19e175]

CVE-2026-99855: nvmet: pci-epf: require SGLs to match the command data length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99855

Introduced by commit 0faa0fe ("nvmet: New NVMe PCI endpoint function
target driver") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9fb4adbc39751697b9fcf71e45bd5d5119c3f07c]
stable/6.18: [868a29f30f15e6a75371ccbc64a9d0bdc2be4795]
stable/7.3: [ca67ea4f835648d931c59cd6f80379468ccc5c07]

CVE-2026-99856: nvmet: pci-epf: report transport errors in command completions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99856

Introduced by commit 0faa0fe ("nvmet: New NVMe PCI endpoint function
target driver") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46ed7310a60029826eedb01081a4556643ed5f3b]
stable/6.18: [5dc1fa00e67e8ab728a1284b8c889675e6eb8605]
stable/7.3: [9274d3aa39ddf3cad4836b9ba3ca9759660c31b9]

CVE-2026-99857: nvmet-fc: only send read data for successful commands

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99857

Introduced by commit c534320 ("nvme-fabrics: Add target support for FC
transport") in v4.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94f93c61b1a5dd08d011be58172ce4392b849008]
stable/5.10: [275ed9e20d551762ebd945decc87128ac9e63d9d]
stable/5.15: [0d5c5a234c7ab987d6b610dc4ec50b3234b3e479]
stable/6.1: [9425c1c7a5a24a68096a8c19f4159d52402866f7]
stable/6.12: [e39568fd4d9cd33cfd55deca89272f9a6506a26d]
stable/6.18: [224aa110632eaccdafa62e106fbeb81420c0d84e]
stable/6.6: [d4b53489bcb74ceec8285aa831aced8dc777d3db]
stable/7.3: [c32b169fb13c22a8723db2467a54b6c0079fd84b]

CVE-2026-99858: nvmet-rdma: fix out-of-bounds write in
nvmet_rdma_map_sgl_inline()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99858

Introduced by commit 0d5ee2b ("nvmet-rdma: support max(16KB,
PAGE_SIZE) inline data") in v4.19-rc1.
Introduced by commit 48c0162 ("nvmet-rdma: handle inline data with a
nonzero offset") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/5.10
stable/5.15 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [d1512773a0d539669440bd9f6d050b8e12923b5f]
stable/5.10: [23352a849f3de89fa72da56e0bdd894d9110c099]
stable/5.15: [61f65766d779a9d048280fd589df3f36a7df0878]
stable/6.1: [2282aac58d857bc2197d5b50f13d7e577a4eedfe]
stable/6.12: [e9e33234547ac2a2ff583813862bc39caac782d8]
stable/6.18: [cfccc5133007373ce8f2a1b856ad7f6d4969858b]
stable/6.6: [e2ab52b61e79841c6b1ddf9a9014792c71f32713]
stable/7.3: [6ce60c9226ca583b2b94be63728f3612204f9952]

CVE-2026-99859: ppp: fix stale pointer access after pskb_may_pull in
ppp_ccp_peek

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99859

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e860f42f41c6fbf3304f6a52be38245b9394982]
stable/5.10: [4a0400ec02724893cd7d0bd3189c26fe7180df22]
stable/5.15: [cd94df54bfe2ea59e3e39347472ef3c6bd5b64b3]
stable/6.1: [6ca48139d11afb37c15fc79bd6faab4c394cee23]
stable/6.12: [e698cc94716650faafaccb51b2b42c853beb1686]
stable/6.18: [63c2733ed1fc1d40a6c42577a3e82e0e1323e945]
stable/6.6: [3ca238522d9d7a5cdfe690a53ff84e1f0e4c4d0e]
stable/7.3: [87d9db801d7ab49534458d59b5ed4a2802f582d6]

CVE-2026-99860: inet: frags: prevent acceptance of partially
authenticated reassembly

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99860

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6fb4e32f2ce3234ae0c416872e911706a3484430]
stable/6.18: [5db5cb62999f343d8625e790e36ace3a87e7b81c]
stable/7.3: [191db8421453dbe75b0efd3f37d3046e0016343b]

CVE-2026-99861: ntfs3: fix mapping pairs bounds check for alignment

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99861

Introduced by commit b46acd6 ("fs/ntfs3: Add NTFS journal") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f517cae6333121783043d9ba5142b50f5d1cf75b]
stable/5.15: [35369a36f205b1d8e464779a8f3fa9713b75af65]
stable/6.1: [38355518dfe45b0bcd52daffc8a7c878cdabf12e]
stable/6.12: [94cb218a43b1a60c2e51ee3e26d10ab64f3f6ae3]
stable/6.18: [241fed9fa149e538546116e22d88420bac606291]
stable/6.6: [7112dbc55d46a569df87708cfe0a4295114ec101]
stable/7.3: [77edec56cd5c9e8bcb105a43a953e3fca091f119]

CVE-2026-99862: fs/ntfs3: bound DeleteAttribute asize against
rec->used in do_action

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99862

Introduced by commit b46acd6 ("fs/ntfs3: Add NTFS journal") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [408216b66afd9ddadaba2dce56fd4af6793e95a2]
stable/5.15: [c9544b9a24a60d5eb3fedd7765ac741f1f0bf191]
stable/6.1: [7e1d4096436edfb365c536ca92d5db8e507add9c]
stable/6.12: [e558ee689f40b4d4e8d46d7a76c1c4e439f11200]
stable/6.18: [61329755f28185322ab4f7640112b1e5c2f505ee]
stable/6.6: [986ec1c317d15cb8040d82471190e5fb209a564e]
stable/7.3: [81e354bc1e5568fd56ebe1caf1a828df67294d93]

CVE-2026-99863: fs/ntfs3: bound CreateAttribute asize against
record_size in do_action

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99863

Introduced by commit b46acd6 ("fs/ntfs3: Add NTFS journal") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb0f0ef7b5a6bc761b372ce00764d4b6e0b91a47]
stable/5.15: [eb2c69866e1883e00f553127f40df01e9891164e]
stable/6.1: [f2cdd82f1dc242e6f831e9cf580eeb5db4af0b5f]
stable/6.12: [0ea0755124dba3c9682a87adcee8b4b3ab57902f]
stable/6.18: [2ebe4f0736129014d6fc475215fc5bf0a0549737]
stable/6.6: [becddb2e2b856210ce34654261e27d233dfa904b]
stable/7.3: [119ab8d9dd61c24a604be6175dc658cebb3a3bbd]

CVE-2026-99864: net: hisilicon: hisi_femac: Stop the receiver before
releasing the RX ring

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99864

Introduced by commit 542ae60 ("net: hisilicon: Add Fast Ethernet MAC
driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d54b21d824302af52d06574870817fbe14774dab]
stable/5.10: [2ddf9e52261fd844aae362459210ddf3b8caea8b]
stable/5.15: [44f3ae55a2f7e781051c233781345fd30f94ee32]
stable/6.1: [ac4105f0602f036d02cd42c95359c52b4b416742]
stable/6.12: [650e0bbf510ad4a445d85780e7daf49954191905]
stable/6.18: [5e3cdfc8554dfc43b90ca13231e694bd145390d5]
stable/6.6: [b157822864a39ac7615e5fcdad4e0b401641267d]
stable/7.3: [a89cd92f8a52bb3b60161d672dd55265db8fa742]

CVE-2026-99865: macvlan: fix passthru promiscuity accounting while down

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99865

Introduced by commit df8ef8f ("macvlan: add FDB bridge ops and macvlan
flags") in v3.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b6743653d134c9ef8436e2db1be1ad4c1e0d0091]
stable/5.10: [ea2b56a212dae75a890d69dd315f9d64b043eadf]
stable/5.15: [753bed28be81f684453a8cbe56e8570d9c8f0f01]
stable/6.1: [19224e3a593fe44c7b6cf63a380f30b70febc6ec]
stable/6.12: [9660398c59dea26abdb6eba6b93fd3466a9a7172]
stable/6.18: [33e747a4822b77117a17805e0c7df9e0bb03413b]
stable/6.6: [a8ba54055731ad77379c857decbdf039876efed8]
stable/7.3: [62f5a53cc64386a00a63b9d4ec22bfce2ed1a35e]

CVE-2026-99866: drm/amdgpu: drop the gang leader reference when
freeing gang jobs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99866

Introduced by commit 68ce8b2 ("drm/amdgpu: add gang submit backend
v2") in v6.1-rc1.
Introduced by commit f7d66fb ("drm/amdgpu: cleanup scheduler job
initialization v2") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [c1584e10a7deb655438f21867b2b7a356a9aaf9f]
stable/6.1: [94f67beb15993066c97bd31d9c176b9fe00a9df9]
stable/6.12: [022471384f88d86c68f08de7bfeb9fbd6cc3c75c]
stable/6.18: [b83464af4ddd549c2998d52f04fda6910de521ed]
stable/6.6: [5027839fd02b107d50a8fcbdb75b37c885f68a32]
stable/7.3: [c82c35882df4424f28dbcff1605d7211e41de767]

CVE-2026-99867: drm/amdkfd: send SMI process and VM fault events only
to allowed clients

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99867

Introduced by commit 1142738 ("drm/amdkfd: Fix SMI event PID reporting
for containers") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2e0f334f5c7140b67f16eff9d93c2ca426848664]
stable/7.3: [b1be57298de6f000b4b6fdfb807278ac12a299e6]

CVE-2026-99868: drm/amdkfd: split vram_pages of SVM ranges prefetched
without a GPU mapping

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99868

Introduced by commit 006ad51 ("drm/amdkfd: Use partial hmm page walk
during buffer validation in SVM") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [52957e813f2f025c86e4aa6e86cb4963ef94fd00]
stable/6.12: [179bf8516d1276eda573245bbca6dc95f370aacb]
stable/6.18: [08a3f27f91a91fe105012ce8d910540d6a54b37d]
stable/7.3: [72360c3c34ef95f4ca0b27574c765d67504516c2]

CVE-2026-99869: drm/amdgpu: reject CS chunks too large for kvmalloc()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99869

Introduced by commit 2098105 ("drm: drop drm_[cm]alloc* helpers") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba4c3c202919405f461a393e823e4b72c8518494]
stable/5.10: [0da6a43a12c9487d0846d958660f0d00f723b5b6]
stable/5.15: [6b565ea4496abb73f28e5aba003a2f3bc388e66e]
stable/6.1: [defd8429b67a250369d9da44ebc3d88ea0a49eaa]
stable/6.12: [0df2c70403e97d1daf242d23ee928105be140dd7]
stable/6.18: [cfa7fd53ed06c8cce47390a86781316bbb9d1e78]
stable/6.6: [033d351aef32df786b7c0fee25c13c4fa672bd57]
stable/7.3: [d2de9c385d5e6de5f27391357359a77c79f22b68]

CVE-2026-99870: drm/amd/display: take a runtime PM reference only when
a CRTC turns on

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99870

Introduced by commit 9702803 ("drm/amdgpu: Grab/put runtime PM
references in atomic_commit_tail()") in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b456f591f925fbd6b33770d0eec1b51c2f9d41c1]
stable/5.10: [ee8e4eae1eabc7717f11a9c511d248019a682f9a]
stable/5.15: [feb795e02f471cd85e880582c92e7f89fef41160]
stable/6.1: [fc0da79020463bbea6658766127b8efa191ec881]
stable/6.12: [4be3d15d3b2f6e596c11ee3c0b287477dc2a8b41]
stable/6.18: [ec01397e6c4082f78e1a40e0baff7c8979653dda]
stable/6.6: [436c89a46b451f5da9259ab31b2524fe694b6a2a]
stable/7.3: [bdea56cbdfd91d7c2743a69455a9fd9ba5da506d]

CVE-2026-99871: drm/amdgpu: guard VCE/UVD sched entity teardown on failed probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99871

Introduced by commit 2df5efb ("drm/sched: Remove redundant entity->rq
initialization and checks") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c3fed6272bb4771a849c33c781af99afa90e90ad]
stable/7.3: [4a7b3618f6b9b1718da0aed7d237eca13823dcec]

CVE-2026-99872: drm/amdkfd: stop restore retries on device unplug

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99872

According to the .vulnerable file, this bug was introduced by commit
5ae0283 in v4.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3254ed0b15f2fe656c9cb36ccb59b92422440bf8]
stable/5.10: [4a726bd416ab72095cba8d5fe62d00a61bb7ca51]
stable/5.15: [157f4742d4f4d82bc52d70fdd4178bab89c42ff3]
stable/6.1: [00f523c1c24e4fcfcfb737d7f403b5abc7b0b668]
stable/6.12: [af074bdcbb54807612a07b497d99008d2e4745fb]
stable/6.18: [03bb7b94d6e408bb52c5c25d4fd7bca2c794be3c]
stable/6.6: [556a0138d66d8fba7e9f3fcec46efd73867bac92]
stable/7.3: [3ffe956b39231b3ee079bef4c9984edf9c536ffb]

CVE-2026-99873: drm/amdkfd: tear down KFD processes before early
fini_sw on disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99873

According to the .vulnerable file, this bug was introduced by commit
28695ca in v6.19-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [1233dd17f99c75787a31035656ecfeff80522421]
stable/7.3: [6a0eed6acab0b93df4055548aeae1355dcaf234b]

CVE-2026-99874: drm/amdkfd: Validate the control stack of a restored queue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99874

Introduced by commit 626f7b3 ("drm/amdkfd: CRIU add queues support")
in v5.18-rc1.
Introduced by commit 42c6c48 ("drm/amdkfd: CRIU checkpoint and restore
queue mqds") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90d91a192751cd9a7d9d2286299bc72ec1c28179]
stable/6.12: [a3e9af053b5e881025eb9358946a51ab4c61d22a]
stable/6.18: [250e92ce55aa3c37ab0a7a6b8aad688e7bb8b25e]
stable/7.3: [9cfce679d88f6f83d15e99fdba0d5769120f0faf]

CVE-2026-99875: arm64/mm: restrict transparent contpte mappings to valid PTEs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99875

Introduced by commit 4602e57 ("arm64/mm: wire up PTE_CONT for user
mappings") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [486d396b19e93f6e56e0a0ba96c14a9ccc1a5977]
stable/6.12: [4dedc1a5554ab3163cb97a9446bddf8e357c98a1]
stable/6.18: [1e70a9c88381bb29fc64acc427afc1e09d0a8b9d]
stable/7.3: [2465a3c31b39f9129539b0f88d28dceb44928fa9]

CVE-2026-99876: cpufreq: stats: Fix potential out-of-bounds access in
deferred reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99876

Introduced by commit 40c3bd4 ("cpufreq: stats: Defer stats update to
cpufreq_stats_record_transition()") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a702989677216489e471a6f27599da53f753567]
stable/5.10: [d1c6da8a2206e8939d27ba0946569389308e7808]
stable/5.15: [d991a62546bb98e9e87fb97ea5d62d4cb00433e1]
stable/6.1: [fa2e26c8531a11071bec15bbded56e759a8025e4]
stable/6.12: [778a4553b1c6ef05dd356503a2a227c4fb449072]
stable/6.18: [f5841241474fa4465d24f88860ace7683fdc6fc7]
stable/6.6: [5d4b0896f954d348cda6c1ba766332ecad3898a5]
stable/7.3: [c93782c737864bcc89b98a4ba778689b62fbbcb2]

CVE-2026-99877: LoongArch: Only send SIGTRAP signal if necessary in do_watch()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99877

Introduced by commit 424421a ("LoongArch: ptrace: Add hardware single
step support") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f087903018e35d38b8932e18b010ee2e8699d1a1]
stable/6.12: [7e56651033584f16c019ff2a223c0f9417230f39]
stable/6.18: [815c31e67f3feb82926b823469c953af8d3b84f7]
stable/6.6: [44346dd182cfac7e32575295ba0c2aa01d27566e]
stable/7.3: [ab0fb9ea282f5e2a8a15cefd6ad7b6652da7e95a]

CVE-2026-99878: LoongArch: Remove arch-specific
__smp_mb__{before,after}_atomic()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99878

Introduced by commit affef66 ("LoongArch: Relax memory ordering for
atomic operations") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [85cebdfee765e92e748e71b9b91889eef5988282]
stable/6.12: [7a83149ed9c25fe4f2f0f59de61ea11ea24f542b]
stable/6.18: [a307ab34e323be8e18cfca948d6fee6a00457ca4]
stable/7.3: [0b131557b0e31706bc6e43cf0c986cf0a35a5871]

CVE-2026-99879: ixgbe: reserve TX timestamp after skb preparation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99879

Introduced by commit 891dc08 ("ixgbe: Add ptp work item to poll for
the Tx timestamp") in v3.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f75062536e2d45ee182828f0e47e0124be2fdc8d]
stable/5.10: [8ffcb32172eee4b46558ddef93fcbd9baa5bf6bf]
stable/5.15: [4bb946156e5566931f9bb8ddbce383517c51a44b]
stable/6.1: [699bd96f15a94d046c5fab44e311890c1116c7cf]
stable/6.12: [c45688be8415a9a5dff050a81a3edea35cf7718f]
stable/6.18: [4d816922640628e1df36d740b38478d03d09d81a]
stable/6.6: [c9f6ca20d2cf73e2df1f618e79d2c14f89b2079b]
stable/7.3: [185c817447feb8314500da338be66b025c397032]

CVE-2026-99880: ALSA: hda: Reject codec reset on ASoC (ext_ops) buses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99880

Introduced by commit 6bae5ea ("ASoC: hdac_hda: add asoc extension for
legacy HDA codec drivers") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a4311e9447bbb219044db38897f95be112f46a8a]
stable/5.10: [bdf82e1e3f592ddb311736801a546d9489be6489]
stable/5.15: [7e7174e076265f1b9c47465b80dc2ffe5bcb8753]
stable/6.1: [9e48f7fa5dffb4f05fc8fdb4851a946fcf45a7d9]
stable/6.12: [151957c54443a1b7d4e9e03e7fd65c852ea43b9c]
stable/6.18: [db13dbefa22eef5d20173766d7e1e71a1f9dc7dc]
stable/6.6: [ecf162478713c8688ee7377b599bedd580764ef0]
stable/7.3: [be351c87b1208ff469163c2627957de1ce655d1a]

CVE-2026-99881: ALSA: ua101: Bound packet copies by the PCM buffer size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99881

Introduced by commit 63978ab ("sound: add Edirol UA-101 support") in
v2.6.34-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [493a77a9f20fca07ca5654f61c1b03bef035df25]
stable/6.12: [526d39cd04fb14506ee486b60177189b3eafb997]
stable/6.18: [4dad0c670b8b521429166f33835c6def728f0f59]
stable/7.3: [2a66353afb99f52451fd6e4ad86292695b33e221]

CVE-2026-99882: ALSA: usb-audio: Bound packet copies by the PCM buffer size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99882

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06be918062adc1a5a76dc346803b136b20bdb5ae]
stable/5.10: [668186369809b69a724c8982d256a3a88f7d952b]
stable/5.15: [84c6759990a10e71be2afd5ca0a53561579566ce]
stable/6.1: [304f5966eec2af8f82e883cbed7694ffd1eac9ff]
stable/6.12: [3112ea41836be0f97f5c42e0ef19261811f6de65]
stable/6.18: [834ca8b916c768411693b62aaeb33f7ce39fe10e]
stable/6.6: [9b6f91aa3846ea1460f03e34e49249c104077668]
stable/7.3: [22247f5024684b29d071230b00bc19ae9869bc76]

CVE-2026-99883: loop: check for read-write open mode on
LOOP_SET_STATUS in lo_compat_ioctl()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99883

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [87409eedc543d288cdd49c2174f7d61eca7b8db5]
stable/5.10: [552b50b04967952fd4464d414fb97d6c384be36e]
stable/5.15: [a92d760c0eb19b8a826ff2a31ff900788e482208]
stable/6.1: [7d7c6d799e3ae3c12aaddb3b1ec4b54b717ed4ea]
stable/6.12: [0a49ac3e05864a0a2758b621d97ff44e94cf45dc]
stable/6.18: [9e48dbf6841e67c311a4099b768b4e331eae15c4]
stable/6.6: [2e9d353801f64f792d769ce4ec67398b139dafeb]
stable/7.3: [6fe40c314fa078f06152f0f1f02c73f2e414de7a]

CVE-2026-99884: ipmr, ip6mr: validate packets injected into the
register vif on xmit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99884

Introduced by commit 14fb64e ("[IPV6] MROUTE: Support PIM-SM (SSM).")
in v2.6.26-rc1.
Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aa1799e93f5ebb973252aec649d84d12d9c7fd1c]
stable/5.10: [c8b142f5afec61c9fb17ef537412857bc53011bf]
stable/5.15: [965aba80db97695fa94ccb07cb5a61e306500f51]
stable/6.1: [adb9bdafceed755bbbb067e2152b7dc25d58fe87]
stable/6.12: [450e2e7a1460723a13f69010dae9854614685d73]
stable/6.18: [0e8f3398de5717277f96a0237f9ed9fe88dfcbd2]
stable/6.6: [277602482dfdd9574b845cc8b0e54ef87ac2f17c]
stable/7.3: [1f6cb0614d1783adb0187cf40a3c4f60499731e8]

CVE-2026-99885: ipmr: fully initialize the synthetic IP header in
ipmr_get_route()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99885

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [134351edc28e083c61012b6c69e8e54dd7fa5bcc]
stable/5.10: [800a54a5c21f35df73abed676d9d1c712b9c360c]
stable/5.15: [5a521c0ccfc3e27bcebf69db15f7bc498394ff44]
stable/6.1: [15fc9cec15eef525e6247deab4955d3c27d1edea]
stable/6.12: [5b2fc8e445c37c1b391413b90192aab25e391cda]
stable/6.18: [0cc5459983d1e158dce54e539f7d5c94777c0ac9]
stable/6.6: [fc4eb478ad937163b659e4a5ae17a5f86c8e820a]
stable/7.3: [17463fef04b15bad67789573df58d1a9d7b96f90]

CVE-2026-99886: net: usb: pegasus: check rx pkt_len against the received length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99886

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [efee699f6de06611234ef9b0abd52db1340e5452]
stable/5.10: [76ff3ffdc8d3a83e0d12143e17053747200cf9f8]
stable/5.15: [735008c0ed2d1e85900ef7473d50eda63ee47598]
stable/6.1: [da9b52e9b2fe357adf94440c11278f2b40344a30]
stable/6.12: [8c0f5e2babfa63b13c2bf0b9624ce519fd1d2207]
stable/6.18: [1179a864db9dff2258d72deee2348d967cfd6f29]
stable/6.6: [eb13f958159f481ea45640a3c9d2fc2cbc0cf1a1]
stable/7.3: [c160b4490d5ed9e4d8fa3c602583858f89cfc80a]

CVE-2026-99887: ASoC: qcom: audioreach: fix module cfg blob size handling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99887

Introduced by commit c7ed4c2 ("ASoC: qcom: audioreach: add support for
static calibration") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e21fb64a8c4aecae31ec63f994423ac944705c3e]
stable/6.18: [541de7f62728b146468a2aaf7d5b89a2808e9e31]
stable/7.3: [1465af8fcc7c8d6efdd29624b6c2cf6f2e3e8be2]

CVE-2026-99888: ceph: fix uninitialized err in ceph_netfs_issue_read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99888

Introduced by commit ee4cdf7 ("netfs: Speed up buffered reading") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [823d21c78453fcdf58dbd8ecefbb41f4f3eb6540]
stable/6.12: [87f72492245bcc04a9145315dd44f0493988b9a9]
stable/6.18: [c94e08ae4ad38ef847e273d9d989b106a083dd2e]
stable/7.3: [d2f96029c08ac0f5298270c227963c4e3ffab3dc]

CVE-2026-99889: ceph: validate encoded xattr name lengths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99889

Introduced by commit 355da1e ("ceph: inode operations") in v2.6.34-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [166375898d29fea050a9abec855da6075050d5c9]
stable/5.10: [8ece97b24aa11f56c01a3652b54b8cf3724b094d]
stable/5.15: [cd81c4e2a491c0652226369ce8109e6af348ff04]
stable/6.1: [e2079f1bcad6f19fe690a46a90a1e4246884f767]
stable/6.12: [082e1416aab544c25fbb8e2aee95e332f6e00c43]
stable/6.18: [6f8082c1fb88f478826d355ec3cefc6ff09da6e1]
stable/6.6: [b69c4acf01c46155bf5225a06e6e0a8bcdaeb8c4]
stable/7.3: [4348550560ec3af12b234e447210d71b51738b92]

CVE-2026-99890: ceph: validate MDS reply fragtree split array length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99890

Introduced by commit 2f2dc05 ("ceph: MDS client") in v2.6.34-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8cab7e7461f81ea1e0fd45082b50bb3c04c0bb10]
stable/5.10: [312b34dc7b0d3aa94c10d2d80df3f008c5bcd1d3]
stable/5.15: [ea8ab5bb284da797049de973e7a1e02b5bcca634]
stable/6.1: [f7341225b35b0b8475013d78576de9a86e4b13b4]
stable/6.12: [8a64b6406171f2fa65f0d89c59300916ec698ee8]
stable/6.18: [fa6e5325278c620391ee6b75abc731532d66e57f]
stable/6.6: [9f9055c2358308abeea20677aceebf644f2f73b2]
stable/7.3: [1ae16bb199d5e2b3f6e7160d4d5ac34980984ef8]

CVE-2026-99891: ceph: bound name skips in ceph_mdsmap_decode() by the
message end

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99891

Introduced by commit 2f2dc05 ("ceph: MDS client") in v2.6.34-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7f702e1703c9648fcb02a217d66c880d00417150]
stable/5.10: [635d69abc3efdf6bd92eefe3824842b5626a6242]
stable/5.15: [85105987f7eea0f68e6573d7b3048ee38de6c455]
stable/6.1: [b7abd15f5041ab821b823764f3b9bb8a75a3ecf7]
stable/6.12: [59779874bf7618798e083b5adcc8b96082a9c294]
stable/6.18: [ff6e8ae28b522586507f7de81230b471a4d9c633]
stable/6.6: [44abd92f5f8792b3e21a2bdc8197162c42b2857f]
stable/7.3: [bd04d73a0d6e6c52186f3836ad1689080be7f7ed]

CVE-2026-99892: ceph: validate fscrypt auth blob length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99892

Introduced by commit 2d332d5 ("ceph: fscrypt_auth handling for ceph")
in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bc418e234e5be14b97dec90e84a680e615b4134e]
stable/6.12: [301185fe9caaf6623122759608025815c7ce8630]
stable/6.18: [512b5cf725d576aba222d976f9cb9a197d3316ab]
stable/6.6: [cff53880d9513168db812a0773796b0ad0ddce6d]
stable/7.3: [87cba8ebbaa7d2b85f6a4912c1697c0f2642b39a]

CVE-2026-99893: ceph: clamp MDS reply result code to the errno range

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99893

Introduced by commit 2f2dc05 ("ceph: MDS client") in v2.6.34-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ec8d583469ed64b4973192a21b5a41c33219721f]
stable/5.10: [efefac988d721fb2d5999e0c7a134acbb96ea584]
stable/5.15: [819afa8919e26e4af00cf88eb802a4f57090c05d]
stable/6.1: [dab55228e6c1efaa14f10ff58813617994715854]
stable/6.12: [1456fa7445322e5f1924e02aeb61ebc6ea08d696]
stable/6.18: [5f4eda68e31881d82d017a1bd51d774fd342f23b]
stable/6.6: [1249c83d8c2613717f7bc54a67edb1cabfa985f6]
stable/7.3: [6eaba9183c3504790b545dfe87f7d551d2da999f]

CVE-2026-99894: libceph: initialize CRUSH choose argument weights

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99894

Introduced by commit 5cf9c4a ("libceph, crush: per-pool
crush_choose_arg_map for crush_do_rule()") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c3a995ff0782587789333c621e1f6bd5e574371e]
stable/5.10: [a1af8ec987813d5157c100460528a4c4a30dc6ff]
stable/5.15: [66cdf9dd254bc1b8be9a78fccabe578927cc512c]
stable/6.1: [b911040ef2f3e2cba55514c7cc228b24e58d2dbd]
stable/6.12: [26205ea74ec133b4f3669823f921e54330309e55]
stable/6.18: [0f7e90374f3649b31efb1847736fb25ca6faa5ff]
stable/6.6: [3de15855d5d86e42ebfb2fb5756253d4d83a9b61]
stable/7.3: [458e9e2930168757bb387b68cc44206b72bddbf3]

CVE-2026-99895: libceph: fix out-of-bounds reads from repeated CRUSH
bucket entries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99895

Introduced by commit c7ed1a4 ("crush: assume weight_set != null imples
weight_set_size > 0") in v4.13-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [569a9bb1e5615c2b88b8d76f03a4ab82e65a673e]
stable/5.10: [b0aaa76def75180f640a734759ea896259750ded]
stable/5.15: [4fde92e1589dfb637e242f6ad70f905975ce7504]
stable/6.1: [5ed5fa697e0e5b4731f5307157ecd0b01de4fd56]
stable/6.12: [367803db119e3f1aadb59869c43dbb2002d206c6]
stable/6.18: [e1cf4b41bfbe86f06f272e4c9e87e383d62014fa]
stable/6.6: [6e1de78661794fc9f546766696faeee99285a079]
stable/7.3: [3ac5e7f512efbadfffd2d13888dc23c43754a5dd]

CVE-2026-99896: ceph: fix 32-bit overflow in readdir reply count check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99896

Introduced by commit 5400839 ("ceph: preallocate buffer for readdir
reply") in v3.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [52913831ba56efceaafd80b501d68fa00f79bde6]
stable/5.10: [f344a1d12dc3b37603e25091c77fe06b0ba92c84]
stable/5.15: [dc8d89acc5642304a86bf5bdf78d08ee4064c4ae]
stable/6.1: [020e6529e0ef945b22b08ca7cbfad1d676ac1e6f]
stable/6.12: [238c0053d5ba919e414fc26bdd91b2079e819d86]
stable/6.18: [813221c8bbc9ce0c22b8a190478f6718d9c69a31]
stable/6.6: [254214600efb0be9815720661e16513861b752ef]
stable/7.3: [b898407535b1c5a9caa6b22aa35650e0a99d742e]

CVE-2026-99897: ceph: Fix mds session leak in __open_export_target_session()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99897

Introduced by commit b682c6d ("ceph: switch to WARN_ON_ONCE in
encode_supported_features()") in v5.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c80207392fdb86107d7acbdbf4c86cac38da1af]
stable/5.10: [31f12e38f2bfa78796d56d6bad88de73503681dc]
stable/5.15: [b7753d36d5c9ac41c7be6f11641510a32fd0846d]
stable/6.1: [d97c24d91d7dea4d5eaa241bf5fb1c3d692591d0]
stable/6.12: [e104c02ad1c898fee1c39b8538689f17e0276a29]
stable/6.18: [410855d5e5b63e6a9b5225f0680b68336de90ab2]
stable/6.6: [619eddf8a5e4e9809668210738be378381fdfd2d]
stable/7.3: [68db0112f3663f53f6848b0ff75b12c9fc089a04]

CVE-2026-99898: ceph: Fix xattr buffer leak in __send_cap()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99898

Introduced by commit 16d6890 ("ceph: break up send_cap_msg") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e51cf76e7275d1bb5ad2d529bb00feade632dadc]
stable/5.10: [66e7c02930b6d3e473ca87965dc4749b3f20ce3b]
stable/5.15: [e1145588ceaed15486ff938e2cb53a50ea791d77]
stable/6.1: [1cd2b04669ee1eb8826d5e51bde682fb930cc022]
stable/6.12: [0ef457d642a492d1e8ec62ed168de1f9e2534b05]
stable/6.18: [112f3dba7af4da07c95151e6236213ba7c6b00c9]
stable/6.6: [d2a4bb38201694294052d1ffe3ce4630d3693a99]
stable/7.3: [dabe2280fa8dd8d84ebaaf5fb5c45b6d778fc6c1]

CVE-2026-99899: libceph: reject an initial monmap with no monitors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99899

Introduced by commit 7b19b4d ("ceph: new device mount syntax") in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94dbce2ae4fdb57bdb53ffa3456da777a5cfb981]
stable/6.1: [3f8f95ba07b57deebd7d5f881210ed166c3d9e94]
stable/6.12: [b585bb63aaa24a302dc7095263d6853ca1953f21]
stable/6.18: [de314d21f7adb39bd2de38c2f7145375201ca180]
stable/6.6: [8edc65bd79aeb027acf77306bd971c28570201ce]
stable/7.3: [0c0dfc2b238cb6eb24f68406c8655a6a71e877ad]

CVE-2026-99900: libceph: reject mismatched CRUSH weight-set sizes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99900

Introduced by commit 5cf9c4a ("libceph, crush: per-pool
crush_choose_arg_map for crush_do_rule()") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d8fc89b5bfe4cb3aebe4c8a818247d11291b841c]
stable/5.10: [0245389e84fba8153b0e72a0614b68c4947cfa76]
stable/5.15: [b171d39221e8bd34dc5cd2ff75ed4e7a5048eb28]
stable/6.1: [a905ddc897be89d8d77831123e8f47a9b1b13a0c]
stable/6.12: [d14b7eb4a3b07289ca614050921c5c27521cb5cd]
stable/6.18: [23e0bbd385b17c30ad5aa03f6b7663c6341f019d]
stable/6.6: [88ceddba900a928193fccfc86e9fda48d24161ec]
stable/7.3: [cab954c676687e2913b7042bc0cf294ce2e81336]

CVE-2026-99901: libceph: Fix multiple unsafe decodes in ceph_oloc_decode()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99901

Introduced by commit 205ee11 ("libceph: follow redirect replies from
osds") in v3.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10655007b9b679e46a9e383202c7bb791e5d1d13]
stable/5.10: [1714768ef0018faa4b3f42035567f31ba39f1834]
stable/5.15: [b21a77b22548ec8b2ab6a25cc42efe81edeaa439]
stable/6.1: [a3113042e7f13eb5620d39471ea2894d415c5452]
stable/6.12: [60e0f0fa93f5ebd68b3cd9f061ddeb6eab9bc498]
stable/6.18: [ab62a3677aadb0bd46f37330cbf44202cff3a59b]
stable/6.6: [6cc35e1c15d17704d05f0bdfbeb883ef7e57b333]
stable/7.3: [dd7efad37e5eacbf9082a8bf12ba56292a1725f7]

CVE-2026-99902: libceph: Fix unsafe decode in ceph_redirect_decode()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99902

Introduced by commit 205ee11 ("libceph: follow redirect replies from
osds") in v3.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0405670e50f213594366ab7eddc07002bd7f84c0]
stable/5.10: [98378484378bf617031d237af3ff9afaea19815f]
stable/5.15: [d8127a2822275c75ad1791536032924f08259282]
stable/6.1: [87623b0571ebd12e19780924031501075f264ca1]
stable/6.12: [0e6985d7662f782dbceef0c24a28cbed902e78e2]
stable/6.18: [7f4f3e6fe58c25ac5b6977b089634bd5c48a66a4]
stable/6.6: [e2ee7eb32de39433b5603b13abafcdb8774a2d36]
stable/7.3: [762860805a1414060f232fd74060fc09ec429fbf]

CVE-2026-99903: ceph: fix out-of-bounds read in ceph_netfs_issue_op_inline()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99903

Introduced by commit 5b19f1e ("ceph: make ceph_netfs_issue_op() handle
inlined data") in v5.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cdbb60f00f87297a9db2652847dfc0eaaf3c45aa]
stable/6.1: [64110c4443d667658fad9ebb567003636e9c27b4]
stable/6.12: [a7582512fad8b6bfc89c653906067a92169ffcd0]
stable/6.18: [acaec29310a634f15007cb25c4ee5c87552c6204]
stable/6.6: [dd60dde0feaa58b51a936b80291e84df0a714fbe]
stable/7.3: [0e1bc95bdda8dc382496de11455a627f5a35957c]

CVE-2026-99904: ceph: fix longname buffer overflow in ceph_fname_to_usr()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99904

Introduced by commit dd66df0 ("ceph: add support for encrypted
snapshot names") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [71975d6e0db17646102488cf54480fda9de0f7a7]
stable/6.12: [fc4fb91ec42f1bb371f17784ac5a928c73f4f739]
stable/6.18: [8b03dcc96978da9480c908b5a2fd92e697531e33]
stable/6.6: [437541c22e9679d2cddb2028e03122d1d0851039]
stable/7.3: [0c162c18a774ab36c090088d2b27ed9ddb095fa4]

CVE-2026-99905: ceph: avoid pending truncate during nonblocking cap acquire

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99905

Introduced by commit 4987005 ("ceph: convert ceph_readpages to
ceph_readahead") in v5.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [979b7ed4457a04c5a41c36f86052ecc6b76c67d9]
stable/5.15: [1741dffeacd9f232ddfa15425e269d96f1076138]
stable/6.1: [018ecdd982783c7727dc931d00e20ba6383098ab]
stable/6.12: [eafaf78e96f044434df92d27db088a860610c0e3]
stable/6.18: [5c4d3a1f50545607a841be707e144f49ede855a1]
stable/6.6: [cf6933757f7ae45004aed4fcb759a995d0eac463]
stable/7.3: [740fdcbc94f8bfd48121dac42a07c0b87a3fb261]

CVE-2026-99906: KVM: arm64: Sanitise ID_AA64MMFR3_EL1.S1P[IO]E

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99906

Introduced by commit 70ed723 ("KVM: arm64: Sanitise ID_AA64MMFR3_EL1")
in v6.12-rc1.
Introduced by commit d4a89e5 ("KVM: arm64: Expose S1PIE to guests") in
v6.12-rc5.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [68c11eed4f8097ef1b71c30679e96eb654df29e0]
stable/6.18: [9779762c434ecfd1d6aa941c554fce1e976c4b3d]
stable/7.3: [e69875c7ec22ca636970249458c18da2c35ca094]

CVE-2026-99907: KVM: arm64: Set HCR_EL2.BSU to Inner Shareable for guests

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99907

Introduced by commit d0f3925 ("arm64: sysreg: Add layout for HCR_EL2")
in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00e73757518020273ccf6308a51f214e58c21ad5]
stable/6.18: [2da8a5e6c0abb3388f8f1a959d4a986b039b6c45]
stable/7.3: [9dde819b182c88817a5cc899e5a4e3215176d6e6]

CVE-2026-99908: tick/nohz: Reevaluate the tick for kicks flushed outside hardirq

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99908

Introduced by commit 4b44a21 ("irq_work, smp: Allow irq_work on
call_single_queue") in v5.8-rc1.
Introduced by commit a518386 ("tick/nohz: Conditionally restart tick
on idle exit") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e389ae428847a2e6a3b698b5967df68ccf90361c]
stable/6.12: [34571f84e0f9444593601165a530e546e55c4122]
stable/6.18: [377d4dcd15b6c6a3fad54c09ac29226a54baf633]
stable/7.3: [6da98212658b7cb5f31126923b016ec8efff40d8]

CVE-2026-99909: fscrypt: Fix missing barrier in fscrypt_find_mode_key()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99909

Introduced by commit dd015b5 ("fscrypt: Fix key setup in edge case
with multiple data unit sizes") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [cf66375465b9ca531f5c294f468db1df293c178c]
stable/6.12: [bed2155d85a86568b4b867546f8fa60175c154af]
stable/6.18: [e87cd6f7507f682f0f32ef83917b6729738bce7c]
stable/7.3: [e9520ef59b30c85b9e27503853202c3674eb3e04]

CVE-2026-99910: mm: multi-gen LRU: fix NULL lruvec->pgdat deref with
memcg disabled on cmdline

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99910

Introduced by commit e4dde56 ("mm: multi-gen LRU: per-node
lru_gen_folio lists") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [183895979c441e52dbd651b388553b09eaa35cfa]
stable/6.12: [13bd3aff7abfb3434dbd1592ebab6716acb02a35]
stable/6.18: [482a6e8ab6ae8f719a204966688daecdbcd6ff70]
stable/6.6: [355ddf1882b6d170d1ec6d7fb069f280cc6f112c]
stable/7.3: [27afd2719525a4bf9cd36e874e229506736d0262]

CVE-2026-99911: mm/vma: avoid broken uffd merge on mremap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99911

Introduced by commit 3cfd22b ("userfaultfd: clear flag if remap event
not enabled") in v5.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [68cb098eadda190783f8f8bdf9fe764df59f7d32]
stable/6.1: [2aa62a97a2fd39e7351fa55f44b0f76f5d9232d6]
stable/6.12: [15c932d5295cfbc06ca1982a82d205d50b571dff]
stable/6.18: [4805046a03e6f2f74f231e8f01a2581946169584]
stable/6.6: [2f2860b537c9a5863250c21909f3987765a60523]
stable/7.3: [682104ab8ef8432b9a4b06cb5834498ce7f7ebca]

CVE-2026-99912: riscv: mm: exclude invalid THP PMDs from page table check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99912

Introduced by commit 3fee229 ("riscv/mm: enable
ARCH_SUPPORTS_PAGE_TABLE_CHECK") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bdda2887cbf3937c2d0f56589c2124c4167324e1]
stable/6.1: [c41f2ec5ff3c840e38922ac19d47808842b972b4]
stable/6.12: [24df68281795de4b8ee11b71ccc5b9ba746127bd]
stable/6.18: [cb24274f7d304d992e940be51234a3d9cfc179b5]
stable/6.6: [fd4d112f27c0ed7ea03d3868618d93fff29b9201]
stable/7.3: [d1078b473e559875f1d2aeec1ef9792b89e35209]

CVE-2026-99913: mm/mremap: correctly uncharge accountable VMAs in error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99913

Introduced by commit fdbef61 ("mm/mremap: don't account pages in
vma_to_resize()") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [65e722a74df992719676ead85a9e93fb2b5a0983]
stable/6.1: [ee5a280ddecd4284a372280e4935ba3ac56b4fb7]
stable/6.12: [813d75b25c3d893eafde79914026ddf85369396d]
stable/6.18: [e251079d676c481cc905d1ac226851b1ef49a4b8]
stable/6.6: [58ba5e82d41e8445e563e1604e9adb68e567a266]
stable/7.3: [22464b99348bde3a3804a26e0a30878358c3dd94]

CVE-2026-99914: mm/mremap: populate calculated fields in vrm state correctly

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99914

Introduced by commit d5c8aec ("mm/mremap: initial refactor of
move_vma()") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [34e753f8d927069785f6b675f5769da5da4ef78e]
stable/6.18: [38efa986446b83eaefde90558bc0ee7dbe903782]
stable/7.3: [b6d9bee0f6b9d3bf46329ca6fb49be364d1adb9a]

CVE-2026-99915: mm/page_vma_mapped: continue past nonmatching huge PMDs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99915

Introduced by commit ace71a1 ("mm: introduce page_vma_mapped_walk()")
in v4.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1a2993227e8a27fc4cdea305bbdae82d290bc885]
stable/5.10: [208c01e3b948911a03f3c00ebfb02d4669f5ff23]
stable/5.15: [fc1028780177b972fc55ade3fb480792c64e8b29]
stable/6.1: [f028a65cd51ff84d8d6afcd816a97e74411cadf3]
stable/6.12: [59daa39e6fe891b9eecc56aaf0383487ef5eb046]
stable/6.18: [f2714035b51a34bce50309af4d96ec26ef371fe3]
stable/6.6: [110caa7cbaf675b4be0916bfad2bb0026523ee8b]
stable/7.3: [d067e7b3728c0fb28e5b45a48922a00075c5ca1c]

CVE-2026-99916: mm/truncate: fix the zeroing end of pagecache_isize_extended()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99916

Introduced by commit 52aecae ("mm: zero range of eof folio exposed by
inode size extension") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8f9039840588dd618c72a726c192126bb7b98228]
stable/6.18: [5b040ba4b592f9ccbc7d072767e1be8c545c9f24]
stable/7.3: [f899e3c62666840d2dfe142b812651c60ed7942d]

CVE-2026-99917: mm/swap: fix swap_cache_get_folio() returning a folio
that left the swap cache

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99917

Introduced by commit 8578e0c ("mm, swap: use the swap table for the
swap cache and switch API") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [60f34fedf3a4c91ed631ed2f80713ab993cde5ee]
stable/6.18: [98e52d6946a95a28cc59605d97de364bdcd7691f]
stable/7.3: [5368a82b7c4d0c9ea9486ae7706917589909dd0c]

CVE-2026-99918: mm/madvise: atomically clear the young bit on THP MADV_COLD

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99918

Introduced by commit 9c276cc ("mm: introduce MADV_COLD") in v5.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [246c8cc33438a71c28f9b86baa492d9a0a130316]
stable/5.10: [9eeed293486a5389bc07232613ed57e875c5bdd8]
stable/5.15: [17ee2edd085250973eb00cbd98c8b2e0f1a64eda]
stable/6.1: [fe34430e1f0c5788160508da2265d904c6afab83]
stable/6.12: [866940b1ccbf8061528986484eac73e44f8a1c52]
stable/6.18: [be6be6707c2953dc4ee979e7e4605fe436d87429]
stable/6.6: [be48a2b1253655b4f4fdde4c950ff5c87f2ec51a]
stable/7.3: [5a4d557c02049f75c260dd5492c6e1961e49e77e]

CVE-2026-99919: userfaultfd: fix UFFDIO_MOVE livelock on large folio
with extra references

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99919

Introduced by commit adef440 ("userfaultfd: UFFDIO_MOVE uABI") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [454143aeb4c6c85ca7d50df36d1a66a64d88283e]
stable/6.12: [f6ebda09bdc3b88ca370e37e2df2163de1bf7530]
stable/6.18: [87f6bb4b82ac4334ff4b5ff0becff9690fe39911]
stable/7.3: [285b62e0b489ffb54f9d501da48ccb3020a99351]

CVE-2026-99920: mm/mlock: use a long for the page count in mlock_fixup()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99920

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3ae91e3079b1504ef162b2884454d5f1421f4eb9]
stable/5.10: [29a776866a79df875295ac30bb3551ed1a67d1cd]
stable/5.15: [b14b9f590543d50f4ece4024a3240449f2970e51]
stable/6.1: [91ac9d062a278ff5def4e3cd44209e00d7d14488]
stable/6.12: [a65767efb08a8ea6cc721258526c9aea752896ca]
stable/6.18: [fe6e1017449126be6ae477483945c31ea1b0a03e]
stable/6.6: [7c2e3a553fd473a4dd78483bf12d8168151d3e0a]
stable/7.3: [b0f3684537dde69781dcb1887443fe4256052bbb]

CVE-2026-99921: mm: page_alloc: make defrag_mode retries follow the
promoted order

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99921

Introduced by commit 7e8756d ("mm: page_alloc: fix non-movable reclaim
storm in defrag_mode") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [4cd78a2dcfbb13f049f841b98763896a3d1d7750]
stable/6.18: [09da7c4f34e1832eec526f22b39b815f655db6cf]
stable/7.3: [8ef19c9bdc29bba6cf337f27542db16e70f3d027]

CVE-2026-99922: mm/madvise: add cond_resched() in THP branch of
madvise_cold_or_pageout_pte_range()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99922

According to the .vulnerable file, this bug was introduced by commit
d616d51 in v5.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f5cfc8e3b20ad71949a1e5623ff45882c063a71b]
stable/5.10: [bd3ecd4aed37333d6d615ec7549c094dab5d7f4e]
stable/5.15: [9de0bd4816d1a609d6d7d982c9047f55466ddb86]
stable/6.1: [d9303cf6e7f4892f45445d0c96d288b0a410e6ee]
stable/6.12: [3ab27ef1675e42a03b68c83bb251872811a44845]
stable/6.18: [6dddcb5b8bf84da259ab32cc372d0465537097d0]
stable/6.6: [2c7352110fd434729d5d7da163e99c6022c51a58]
stable/7.3: [6a63aa1580ce7ed7c4e68f210ca6bb70aaff8b97]

CVE-2026-99923: mm/memfd: fix hugetlb reservation accounting in error paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99923

Introduced by commit 717cf93 ("mm/memfd: reserve hugetlb folios before
allocation") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50ee565c1e900e247e439e4139839b060c968343]
stable/6.18: [ef619ce17a4a0f5f85649ced1ce96fe53737e4f3]
stable/7.3: [90f2f099e69bfb341c714751369c36cf3a420f6c]

CVE-2026-99924: mm: disallow ioremap'ing ordinary RAM in generic_access_phys()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99924

Introduced by commit 28b2ee2 ("access_process_vm device memory
infrastructure") in v2.6.27-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4590752e20aa393cc0d4fe538c0747d14a98c97a]
stable/5.10: [745135bdd05d32717770cd110883f5e548dc53d5]
stable/5.15: [dc175f325ad7af6b0b080dbe42759a1ed216ee3c]
stable/6.1: [6afeab823170cb6fe74c0a6d1671a6a0bb7bc89a]
stable/6.12: [5ef17106397287d92ab1ad395140c8f74d0c26ed]
stable/6.18: [e9d4d0f7d9ca54980fa989280ea75cbed3190c99]
stable/6.6: [1c78ad240e7465eb926cb6150db78c22452e0e62]
stable/7.3: [2e88c42d7d3e96dc23b3ac9eead173f3dff8f816]

CVE-2026-99925: mm/mremap: fix calling fixup_hugetlb_reservations() on
the wrong VMA

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99925

Introduced by commit b714ccb ("mm/mremap: complete refactor of
move_vma()") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cc078ca0b5b79b4a9e514b7f1b489f2afc83b195]
stable/6.18: [fb307eadea56944075197c1d34905b458cf561f1]
stable/7.3: [f240a59a02f75c537568423da72a581dd9886ffa]

CVE-2026-99926: mm/hugetlb: tolerate uffd bits set without uffd for
PROT_NONE PTEs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99926

Introduced by commit 2d427bb ("mm/userfaultfd: add RWP fault delivery
and expose UFFDIO_REGISTER_MODE_RWP") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [811777d82038d4fd3f5d3bf986f682df463b6f21]
stable/7.3: [49e58b223494d7d1895073e63c8273ecb93b0f0c]

CVE-2026-99927: mm/hugetlb: fix endless write fault on a leftover uffd bit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99927

Introduced by commit 60d5b47 ("mm/hugetlb: fix uffd wr-protection for
CoW optimization path") in v6.3-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [f61e1cf15fb44f9cf89d43d8ef01f926322bb1c4]
stable/6.1: [9e911a97bec4d63d05ddd2dd6fd78ee0cdc94b7c]
stable/6.12: [27191064e69d978c95c2bf480bcefc640d4b69b8]
stable/6.18: [241a9fd422891de8987de284369f97587dbff301]
stable/6.6: [c6cda7406ae80e724e943456bdfffa2508126bd1]
stable/7.3: [746a3094ec2a2fc70cf73447b20c355b57b893fd]

CVE-2026-99928: mm/hugetlb: don't clear the resv_map of a VMA whose lock is held

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99928

Introduced by commit bf49169 ("hugetlbfs: extend hugetlb_vma_lock to
private VMAs") in v6.6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [d42032c0fe3ca007986c1229128775af0340fbec]
stable/6.12: [923d00980cfca21a021183a8f9a6773add75e097]
stable/6.18: [1b6f6cf3a78dffe7588155884edd9f3ea06ac8ea]
stable/7.3: [090e028cd37ac0fe8510867f3b5c28996fcd318b]

CVE-2026-99929: mm/hugetlb: unmap the page where the other VMA maps it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99929

Introduced by commit 04f2cbe ("hugetlb: guarantee that COW faults for
a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed") in
v2.6.27-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae99c503eb362b42cd5d24d80bc6cba669acc4c2]
stable/5.10: [003911fb0e32293290280700c4670ef7316a06df]
stable/5.15: [69c910bbaa40579febd0f8d4e1bad52a28475f58]
stable/6.1: [c9c84d16f97d354dd2203d10106b0e15b6d9fb79]
stable/6.12: [54b8a9e371856be9543ef660b5dbe43925b72482]
stable/6.18: [6fb78a3b08dc909f0da92bc683e22337ea04dc38]
stable/6.6: [c5f76b0d06d8a6a088b6556322b3b8a3de2b33ad]
stable/7.3: [681592e5d7de934f2f411ad1395139b226d3f4e1]

CVE-2026-99930: mm/vma: don't leak the commit charge on mmap failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99930

Introduced by commit 4f87153 ("mm: change failure of MAP_FIXED to
restoring the gap on failure") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aa09311c40f6d3aa6037065e17d257ffa48b9402]
stable/6.12: [b0544dac0e82593cff823cb2d7cb58839c7b5fab]
stable/6.18: [ff92993699041b9ecb846c6994f16267e9f32487]
stable/7.3: [ff9df387ea19c1707cd1a60c9245f35e5405229d]

CVE-2026-99931: ocfs2/cluster: remove zero-address nodes from IP tree
on teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99931

Introduced by commit 0c83ed8 ("[PATCH] OCFS2: The Second Oracle
Cluster Filesystem") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5dd57e77eff4ba3e85b3df126a55417c88245708]
stable/5.10: [4c533e1e5956566a6180d02be288f51239aebbb8]
stable/5.15: [dbf03ebeb7ba83c7cf57508bafed9a8b19b9b877]
stable/6.1: [55f101e2bdee564b65db95b40261d690a3b3c617]
stable/6.12: [5cbc38393b3c7f3c33cac18ed24d5a2213902db7]
stable/6.18: [fa5ee143d0e6fa86c7173d4e6389f2b4bbd075a5]
stable/6.6: [50460b405a57ef6e095df3ab1b1ab49e18af1533]
stable/7.3: [b0aa8efbcaa80293de872ce90b0dcd8d2fbfb5c6]

CVE-2026-99932: scsi: ufs: core: Remove completed-without-interrupt
path in ufshcd_abort()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99932

Introduced by commit 169f5eb ("scsi: ufs: Optimize SCSI command
processing") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7cfdfdd6557906fd09cf0a9a564a07012e7fb0c1]
stable/6.12: [7ac52a09bf8902b2a18998c652454227c3d3a9b9]
stable/6.18: [5e208e3883fd79e841bd98d99ae9f3cfef5ad191]
stable/7.3: [2edb62384a06a9efcafc2c47135d4cdb948b2085]

CVE-2026-99933: scsi: ufs: core: Fix double completion in ufshcd_clear_lu_cmds()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99933

Introduced by commit f18fac1 ("scsi: ufs: core: Rework
ufshcd_eh_device_reset_handler()") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6b9c1f49971e4dfe8b8916f0527d30e97c15f234]
stable/7.3: [e320bbd2a26fc495e54cde7c4711fe0a8dad9a5d]

CVE-2026-99934: scsi: sd: Mark the disk dead if runtime resume fails
in sd_remove()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99934

Introduced by commit 6f8191f ("block: simplify disk shutdown") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [085bb18a0b91007f04ddca13af30277c78040157]
stable/7.3: [5276c3501f8762151a8aa87a1ada24ecfd4b5109]

CVE-2026-99935: scsi: libiscsi_tcp: Prevent R2T range check overflow

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99935

Introduced by commit a081c13 ("[SCSI] iscsi_tcp: split module into lib
and lld") in v2.6.29-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eb7aa7fd673fdc1582223cd133bcc5f54e7af19f]
stable/5.10: [fb7e3c649b7d6721e5b0e31b35b87a37db4f0246]
stable/5.15: [01697cebec719c2db8c3bc8d265ad003efdd16c1]
stable/6.1: [7a1bda4004e964793b23c1365cf0104c8603533c]
stable/6.12: [ca70c19c0b25e56f7c2566d979189d2cdccb95dc]
stable/6.18: [e89d8e7c00ec52c207950a4f80c77e82565de9fe]
stable/6.6: [6f3a770275640d3313a7089d49fdc31eb0fff95b]
stable/7.3: [9a6aa08dccb428d9f0ea40d9fce8debdac317c89]

CVE-2026-99936: scsi: ufs: core: Fix a deadlock between clock scaling
and device commands

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99936

Introduced by commit 08b12cd ("scsi: ufs: core: Switch to
scsi_get_internal_cmd()") in v6.19-rc1.
Introduced by commit dc5dcac ("scsi: ufs: core: Add helpers to pause
and resume command processing") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2327df6d2a290af62a6da21b2ad301848bb86002]
stable/7.3: [c378d4fdb6c7244c3458af886e2bab61f8f56d13]

CVE-2026-99937: scsi: ufs: bsg: Validate request_len before accessing request

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99937

Introduced by commit 64d4864 ("scsi: ufs: bsg: Remove unnecessary
length checkup") in v6.3-rc1.
Introduced by commit 6ff265f ("scsi: ufs: core: bsg: Add advanced RPMB
support in ufs_bsg") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [42aa443718104d10dbdb6f258810b425eb2451f8]
stable/6.12: [9af02dac8048ad6de598ddc18df7f1963403e269]
stable/6.18: [b745e2838c79aa3c452d6fcbc6d7093e069895dd]
stable/6.6: [c38969789590a422af644093c61935a05df045e0]
stable/7.3: [0fcf2c7ace5fdab641a81aa2455e2dc56d4a6a20]

CVE-2026-99938: scsi: ufs: bsg: Clear the reply buffer before use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99938

Introduced by commit 95e34bf ("scsi: ufs-bsg: Add support for raw upiu
in ufs_bsg_request()") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2e63ac76cc08ea376ba61fef52f7b7849e35024d]
stable/5.10: [62aafe2a31d5b40eaa85856b8b5a947912077f90]
stable/5.15: [9965e689045a21ee31833791e254ef044c5b9673]
stable/6.1: [3d59b8c275abc021f8613892d1721485d3b0b295]
stable/6.12: [061264243d07092cbaccd067ffe78c9d76ac8c1b]
stable/6.18: [a3e6b9d63f4545f2e2c6522eb7b180a607420ef7]
stable/6.6: [a7b428766a3e5205735a983618d718f07b66fc2e]
stable/7.3: [230b5c5c36216cbc6876e702c96bbe601249a1a5]

CVE-2026-99939: scsi: ufs: bsg: Complete the job on error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99939

Introduced by commit b13a353 ("scsi: ufs-bsg: complete ufs-bsg job
only if no error") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cc0ce3fe8fac073ecded4f32c8ee5b89da1397e8]
stable/6.12: [faba6b1b3c26e45873aa73a98b17b0f23dc25ba9]
stable/6.18: [6252388f4ee900826173c2a71d9071b7a2b699f9]
stable/6.6: [c161498d36e5f0d83f8776ea4df05c83051a95be]
stable/7.3: [b75af28847a4cd6eb1275beb49cfb9da322926e6]

CVE-2026-99940: gve: fix out-of-bounds read in gve_get_flow_rule_entry()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99940

Introduced by commit 6f3bc48 ("gve: Add flow steering ethtool
support") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45e0a63f9c86a558afc70d79b6df38f8ec7f502a]
stable/6.12: [4f869e480eda62fcdbafd841a49c2e5b04bb2cd3]
stable/6.18: [ca59f6aa7c29c5248ea996d4a5e2fa7964ae74e8]
stable/7.3: [3b90249fcec9fd3727f2c6ac973410a13bf273d8]

CVE-2026-99941: timekeeping: Require permission to set auxiliary clocks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99941

Introduced by commit 60ecc26 ("timekeeping: Provide time setter for
auxiliary clocks") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [524d95c8a2000cba6cb80a173d76cb746c561244]
stable/6.18: [bc54faffd03605e7d008e18d1d899b7f8869abab]
stable/7.3: [427810d79c66a006c78417cb272072df9a13dd8a]

CVE-2026-99942: posix-cpu-timers: Fix pid refcount leak in
do_cpu_nanosleep() signal path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99942

Introduced by commit e26d70d ("posix-timers: Cleanup reaped target
handling") in v3.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ccd731b63a0183ca2b0e18f3ca15864b3f37eda]
stable/5.10: [89277a7472fca2ca55579bb390e067d790b280d6]
stable/5.15: [1042aa5909f05c0e4dfe824776461ef8811c5a3a]
stable/6.1: [f6dc4b140864e564f7f339909a0bc6ecacd8ad63]
stable/6.12: [221d4fc53dc6403ace5487e6d18b757766131108]
stable/6.18: [a1028ed2d71d28395c58af1ab73abd0e42cc9909]
stable/6.6: [5ca4fd63b7adb8c4fd148480274578f031cf66cb]
stable/7.3: [5f80c43b1eee4635493a308c0805fb2a1a24ad51]

CVE-2026-99943: ipmr: only copy pktinfo to cache reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99943

Introduced by commit bb74036 ("ipmr: support IP_PKTINFO on cache
report IGMP msg") in v6.8-rc1.
Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [94a6736bb5abe6b2ef38490d0cab19c1c6a7c71f]
stable/6.1: [2a9df39afb332035eceb5d793d18193386e79dc9]
stable/6.12: [1fc0b66a123f25f0a5965a9cbe8312a37d5afeec]
stable/6.18: [9b003d5c6e84ffe4593f13ef30605519cf55d54a]
stable/6.6: [91b7d6abf96793b79f4ac5fd0163a1f15aa9b307]
stable/7.3: [936d3aa096a9308603aec9a03a8d2e90bdf1509b]

CVE-2026-99944: ASoC: tlv320aic32x4: Prevent division by zero in
divider callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99944

Introduced by commit a51b500 ("ASoC: tlv320aic32x4: Model DAC/ADC
dividers in CCF") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8cf9607d2d855629260fc78e6b54ea7a98525708]
stable/5.10: [03ad686ff8963bd3db9b66cd26909cc07e618d22]
stable/5.15: [57ee418189f2ac4283e9f94c7d1c2f82d2e0cc1d]
stable/6.1: [ab0ab09f18dbd3f4b62ae557bd6723ff936e71f1]
stable/6.12: [eb2ce3e13f344b6916ab0e26100012453bc5f2d3]
stable/6.18: [0a71f66c8f3ee1f1592268d75766489e96c37525]
stable/6.6: [ea0fbd5d0d0f532de2fad1bd342b02671bbdb580]
stable/7.3: [bef087dd545340aaa4e8db619b48573e268fee94]

CVE-2026-99945: gpiolib: don't report -ENOMEM for a requested line
without a label

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99945

Introduced by commit 35b5453 ("gpio: remove gpio_lock") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dae739137441667d67fbfcc4d303a0ecc6618662]
stable/6.12: [32eb5deaba546813b1aa59484e5150e7b44b0775]
stable/6.18: [930132f707c7ea67bc9cb8099ef784195cb6ca8c]
stable/7.3: [ed99cc40d65a23c2294fb022b020efd57c2c8b07]

CVE-2026-99946: tpm: tpm_nsc: stop using the cleanup callback as dev.release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99946

Introduced by commit 570302a ("[PATCH] tpm: move nsc driver off
pci_dev") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df0ef271087623439a1e900f323ed2a57204706d]
stable/5.10: [6ae5aa53dec1ec37733174257ee5dd7af38cdd19]
stable/5.15: [2ae4858a549dbde68b776259f03aed44eb943f50]
stable/6.1: [a716a4f7f7929b0da4be532fdf7d96d58a2ce496]
stable/6.12: [9729fafb8354dea035b8a412800885e754294dba]
stable/6.18: [160acc23dea8d3b5acae35e1effb32788a9aebd1]
stable/6.6: [023113932477a4ad1bcd2f014246d90471966fdf]
stable/7.3: [d94fa66c1b9f0885abe3557f323ee7e2aa6695c8]

CVE-2026-99947: i2c: acpi: Fix adapter reference leak in
i2c_acpi_new_device_by_fwnode()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99947

Introduced by commit 605f8fc ("i2c: core: Add new i2c_acpi_new_device
helper function") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a65917d0a22f9b10694853b725f9cd399fc3ef4d]
stable/5.10: [cee2d6bbd15b72bae33a4ef0c6849889eecb6ad3]
stable/5.15: [43a4c86faae0f977e734e57ba40fddc5f1d62738]
stable/6.1: [c42361efcf0698865921e58fe2dcb89435b7d95a]
stable/6.12: [ef2fbc34566643f3846f9ca77a408e867f9055e3]
stable/6.18: [2fec4e4547ee28e5ebe54c34d67b4afcaf3fc0a7]
stable/6.6: [390e4fb6353ad7995ca5b07ff34580b71fb72fc0]
stable/7.3: [14f3be0ba056e696dbd3c21bbd10a144aca15c62]

CVE-2026-99948: PM: EM: allocate the cpumask for every perf domain

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99948

Introduced by commit d8eef04 ("PM: EM: Implement
em_nl_get_pds_doit()") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c7a7007c5b7566fba4fbee1d40011fb8f833dc3]
stable/7.3: [0588052542ab6cd29e1b05dd483a9bdab69c9332]

CVE-2026-99949: cpufreq: intel_pstate: cancel HWP notify work in driver cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99949

Introduced by commit d845cd9 ("cpufreq: intel_pstate: Support highest
performance change interrupt") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0ffc7534a210105ba973167a5b86d5ab39d4031f]
stable/6.12: [63fccaaff5ab770a57274a5bea254a7399565ace]
stable/6.18: [55441fd25257971833e914ccd7337b2f2118534f]
stable/7.3: [bab8c554ad4350c26708fc10afabf214ff6b5ae8]

CVE-2026-99950: ucount: take the rlimit reference before checking the limit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99950

Introduced by commit 15bc01e ("ucounts: Fix signal ucount
refcounting") in v5.15-rc7.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b14fcabd34e02c40f72d3cd1e9bd4fd18df40ff1]
stable/5.15: [7c9610bdd63f8f5dce3f18d83e63a2fd9e2f1b0f]
stable/6.1: [c8124930acec2dda2b157982aa245ca2d2f5474b]
stable/6.12: [b505e2bf49547930fa89f7ffeaed7ccb6737a93b]
stable/6.18: [4429d405124e6199092f029afd5630c84019d6f9]
stable/6.6: [20fef6cd188b1f584e98a607a78166b3ff745a69]
stable/7.3: [98813eecf7555d35031ad8103c6a4eb14836e61c]

CVE-2026-99951: fs: don't lose inodes that another LRU walker is isolating

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99951

Introduced by commit 2a06298 ("vfs: Don't evict inode under the inode
lru traversing context") in v6.11-rc4.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/5.10 stable/5.15
stable/6.1 stable/6.6

Fixed status
mainline: [8dc4116041e2b377e5e1b62ba98b37636f9f3968]
stable/5.10: [9cd62043153bb009ab94c5bb6a397ddc9baf3ad5]
stable/5.15: [ee9bf356f2da02bf15b3dcb3a7cd7a2f419903cd]
stable/6.1: [b84f67a325756cf872c4399b643aa50bf1d0f393]
stable/6.12: [a08d654798b9a3504b6690bf0ba3cd20e4d1f5a4]
stable/6.18: [dd6dafb38185d4563cd237c08da2649a191a3162]
stable/6.6: [4b6a980bf6999070a46de08c0587fc631e04e5cb]
stable/7.3: [cd0e590ad13a0f2e2d1b7c47ca1c4ce2bb6deb60]

CVE-2026-99952: statmount: don't copy the reserved empty string past the buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99952

Introduced by commit e52e97f ("statmount: let unset strings be empty")
in v6.14-rc2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [11eef75006819f4e71d04ca2b9a1fb1580854a55]
stable/6.12: [adbd15a2d4a92eeff7eacee40c378460d0ea0c6f]
stable/6.18: [0be8ba845e49ae45cdaf60e3f38be8514efe5f00]
stable/7.3: [a522c991eb26a8b011793fa41659596e6f444f67]

CVE-2026-99953: exportfs: Release the get_name() directory file synchronously

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99953

Introduced by commit 4a9d4b0 ("switch fput to task_work_add") in v3.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49184daab01674ca400cbef58ee101dba6dbbb9d]
stable/6.12: [580d7a5542f94b5c88b71c06bda99da3cad5d5bf]
stable/6.18: [d14b8b4bad5c44b90fbcb78d21ceb9d18b528eef]
stable/6.6: [48e427501a655b1cbe59e954f2a54ef770c129dc]
stable/7.3: [0242cf173e417d2aa89ade31f107b5d620c4db0d]

CVE-2026-99954: fs: rotate inodes whose page cache could not be dropped

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99954

Introduced by commit 2a06298 ("vfs: Don't evict inode under the inode
lru traversing context") in v6.11-rc4.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/5.10 stable/5.15
stable/6.1 stable/6.6

Fixed status
mainline: [8ee09f597763acfd31c62a578ba88b792fc41b24]
stable/5.10: [73cc9975db55ff9567f3f9840627fad73e9eb9d7]
stable/5.15: [93f2dacedffaa04682412306d6824fc238ab5fa2]
stable/6.1: [a27420a4e7df63570f1630757fba9715fba1ed75]
stable/6.12: [6d72e70fe8835de95fa277f016979f297ffa6823]
stable/6.18: [c61b2125a21e1c5035961fb06718f0af68ffd64c]
stable/6.6: [b3144f1e814353470106a0e4a2b41381c4279d55]
stable/7.3: [4005fb67dee0cd88b5a1e3f6ef66859bc0517c06]

CVE-2026-99955: tipc: fix broadcast sender hang on last acker departure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99955

Introduced by commit 2f48771 ("tipc: guarantee that group broadcast
doesn't bypass group unicast") in v4.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f4377bf85887f57b59abb5479f7660a81ffe4449]
stable/5.10: [cefacbf3f4e88dd043b91cff678b69383cc81437]
stable/5.15: [ebbd461bd461d341d0b4869ee5d3aea7f1c83050]
stable/6.1: [089d6e28f0a9b11abf9d141129b2667908a68261]
stable/6.12: [cb524d331c23234679c957de3fdee638b909b9f4]
stable/6.18: [3402ea1ee81cb2cfa61184d6eaffd1e9743c754c]
stable/6.6: [8daaf9b4352393f7178f5168e51ea09431ac16ef]
stable/7.3: [3fd5792b3ddc0fe440c2eac1646b86c1eb4b38df]

CVE-2026-99956: ata: libata-sff: fix race between IRQ deferral and
ata_sff_flush_pio_task()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99956

Introduced by commit 4a2e540 ("ata: libata-sff: don't busy-wait for
PIO data-in command completion") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [69be770908ae57354a41d7e1cc99ab46278d2e86]
stable/7.3: [6ff5288c7a5da4cd792383144f91e584d291ca2f]

CVE-2026-99957: net: wwan: iosm: validate msg_head before indexing msg_ring

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99957

Introduced by commit 64516f6 ("net: iosm: protocol operations") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46cbf85155e5451b6682ea0c17bc62ec564aec36]
stable/5.15: [849c7dd9265b4b9c368e55b22a914a5d9d1dd9ee]
stable/6.1: [6375485ab416c504bc4ed0c29ec09a2427bebe39]
stable/6.12: [e2730951db372af27810e7506121b3715459910f]
stable/6.18: [7511c1c4baa944dd73f724566bf78abf15944502]
stable/6.6: [c8391d2e89b809d07c980680a385efed54d90f9a]
stable/7.3: [3f57fc88f13d89e1e7a24af5a46c0e6ab680ce56]

CVE-2026-99958: pppoe: delete session hash entries by pointer match

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99958

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b5b8c81836e2bec7b444dfa2b14fd14e912e9d63]
stable/5.10: [2485f44ee0a2229cca2c503f1f4327500edc4ed0]
stable/5.15: [1a170c0166ad01ffa37df3b3daacc1a3c57ef23c]
stable/6.1: [9376e6cb0632f72ac8e4b71ac6d9cc1064f89875]
stable/6.12: [b15cdee03544769dfb58f62f558fe2603f2e1fa8]
stable/6.18: [f0b879f1830212cda3284ec91475769a93635756]
stable/6.6: [cd320aa1731f55485c43fd4c915e7ba65e17956e]
stable/7.3: [a49133d06bd2d1425c6d497f1699e2ce8cd56695]

CVE-2026-99959: mshv_vtl: reject poll files with multiple waitqueues

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99959

Introduced by commit 7bfe3b8 ("Drivers: hv: Introduce mshv_vtl
driver") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [70cd4623f3e5068a72c72791b96f2dcb4c991131]
stable/7.3: [ff6db2332643e5d4332b3acba5e2e98c13496848]

CVE-2026-99960: nvmet: take subsys->lock while force-reconnecting in
nvmet_subsys_attr_qid_max_store()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99960

Introduced by commit 3e980f5 ("nvmet: expose max queues to configfs")
in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f426f14051181e251590783e68ce589a63e2b1c]
stable/6.1: [54f824ec04acab4d54291998ee709d1766ff9e88]
stable/6.12: [123b86359529bc983d81fdd31a1de6f6d3f1bd63]
stable/6.18: [62518ed062b5a93e091b43cdfa05b9d9796ac184]
stable/6.6: [224b6699bd131de274acfb4a294bf99d1def653e]
stable/7.3: [7aa18e5dbc2929d5792a037af73eeb99545c2156]

CVE-2026-99961: PCI/pwrctrl: generic: Fix leaking array from
of_regulator_bulk_get_all()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99961

Introduced by commit 75996c9 ("PCI/pwrctrl: Add pwrctrl driver for PCI
slots") in v6.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee450e3a2d334c7e6383d8a55ad2d53b3822bacc]
stable/6.18: [cd5b5710c736afd1539f5fc54a6a840836812c1d]
stable/7.3: [a888975330ad83322283823bea78306c0c195aaf]

CVE-2026-99962: writeback: clear old wb dirty state after inode switches

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99962

Introduced by commit f3b6a6d ("writeback, cgroup: keep list of inodes
attached to bdi_writeback") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a396fe9f74ea367ae3fab2dcb70b24e83db9f0cb]
stable/5.15: [67324910000e8e45ccb605647b14402b8ffd940b]
stable/6.1: [354ae3b6eea3a56f270640d2548b08cca6e93758]
stable/6.12: [bda6505703a3c197d19415de93ddc2efe0a493e6]
stable/6.18: [0a4c515925cc1130821e14de528b8c2792ada94f]
stable/6.6: [ec53f2a4561fdfd97c5ad99314c75b6d9f47b25e]
stable/7.3: [7d9c3b7098ed6d7564ccbeae7fa98f759d6ef24c]

CVE-2026-99963: ocfs2/cluster: initialize heartbeat regions before
publishing them

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99963

Introduced by commit 536f074 ("ocfs2/cluster: Track number of global
heartbeat regions") in v2.6.37-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c5b7a30a5172317e1e3cba61d8c9f9c588c497bb]
stable/5.10: [76f06243c0cb370c6d995c372807d93e12fe157c]
stable/5.15: [1f42d1272c0b124b895348de00e2e9e647b83255]
stable/6.1: [632f99629a1b5f55b0baa100668fd95a73881356]
stable/6.12: [e9e88ecb1a17a6632de8b9d0237fa3102155fa59]
stable/6.18: [ff7cf939ebe93be3c42873f62dcbd34255d992de]
stable/6.6: [12b7f67a5e588e63c02cf9481d60ca95e3d9e444]
stable/7.3: [6ac797d3f55b9ebd56638169623e39d7a0d2a6a4]

CVE-2026-99964: ocfs2: use the stored hash when checking xattr bucket collision

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99964

Introduced by commit 3bc753c ("kbuild: treat char as always unsigned")
in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e39baff18b85cf8956aee138d7944b6581e8ba36]
stable/5.10: [1b7b2e41cd929d35e438034dc111ed2ba7041794]
stable/5.15: [e4e0b5bea905c443461e34e29467052423e3b021]
stable/6.1: [f7f7655b3feca19e29540227dabed2c251856186]
stable/6.12: [374d7cfabd620935b39786120dda6a88ff1a808d]
stable/6.18: [bd188a034bb18892ac97bff077f5e156f6096240]
stable/6.6: [686dda74d279f060767433f92f56d2aab124fa04]
stable/7.3: [0b245e3609a7247e291df057ecb0bb4a46c914af]

CVE-2026-99965: ocfs2: reserve value tree metadata when moving an
xattr into the inode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99965

Introduced by commit 78f30c3 ("ocfs2/xattr: Reserve meta/data at the
beginning of ocfs2_xattr_set.") in v2.6.29-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f5aee8ae5f85f8dfa78160e5c4963494319cdd64]
stable/5.10: [3a2119720cb9a2b784b1efca7df7546703a80dbe]
stable/5.15: [f6953aed116d546aeeb5119faeb5f40bcfc867f9]
stable/6.1: [2906b7db27d31c9f69bf94442a0c463a402455e5]
stable/6.12: [fa93db51c6b9de54770ed6715a0cb5d20934ffca]
stable/6.18: [aea3d821519b58c0ea4074734cb5cd1000a8cf65]
stable/6.6: [1e23c37bfc56ba3d89a944ec7ce2ce0c4f4054e3]
stable/7.3: [38c3894b287317b39decc4ff97288e0a1145464e]

CVE-2026-99966: ocfs2: reserve metadata for a new xattr block and its value tree

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99966

Introduced by commit 3ed2be7 ("ocfs2: allow for more than one data
extent when creating xattr") in v3.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ad5fa0c11246d260d7b12c9672e604b1f431b2e]
stable/5.10: [90ddf54d556b274d336356144947e1cd8f61db00]
stable/5.15: [bbb1e1d86906734ed94af449ec811775991dab63]
stable/6.1: [328e653052589b62a86f495e70d68934ebd0e188]
stable/6.12: [cdba7a2e76c4a5742b831601d7cfa511ac418426]
stable/6.18: [16452d2c14525e6da15960afb8feea69a9060f19]
stable/6.6: [c877e33cc65777f13d78a0132d425bfa5b498d5a]
stable/7.3: [a12657044a3181fa5801ac1f7a55d053594cd0a7]

CVE-2026-99967: exfat: free clusters beyond EOF when a write fails or is short

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99967

Introduced by commit 82a81a7 ("exfat: add iomap buffered I/O support")
in v7.2-rc1.
Introduced by commit 867b9c9 ("exfat: add iomap direct I/O support")
in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4c282c0d82e8715ea9ed0b35813a3f365e3f952]
stable/7.3: [ea6fbcebee22a96387314341f4b9386873d91e39]

CVE-2026-99968: exfat: mark straddling folio RO and zero the post-EOF range

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99968

Introduced by commit 82a81a7 ("exfat: add iomap buffered I/O support")
in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1043264c3cfa43b0668f7472a749868c1e21749b]
stable/7.3: [c071f2bb3887d69ac3416ab9eea2719be990c33e]

CVE-2026-99969: exfat: zero invalid tail on partial overwrites

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99969

Introduced by commit 82a81a7 ("exfat: add iomap buffered I/O support")
in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [748ad4ba13cd14163ed7262c6ac304c380804167]
stable/7.3: [bdada3fb46d61ec503ea993feb98629a4320c069]

CVE-2026-99970: exfat: drain in-flight DIO before buffered writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99970

Introduced by commit 867b9c9 ("exfat: add iomap direct I/O support")
in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [acea17f0f4c7742118375e96d3f876be34e449a5]
stable/7.3: [5ef4adf964ad0da0b45e876f8b2ea4b4177bd774]

CVE-2026-99971: exfat: dirty all new pages when extending valid_size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99971

Introduced by commit 1135704 ("exfat: fix valid_size extension over a
shared writable mapping") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [03ac97285b699954fa7bc24f8b6cdc1830c94d28]
stable/7.3: [8f37990a1a23381fab5e101a322b9ee9377858fa]

CVE-2026-99972: exfat: advance valid_size to EOF for append writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99972

Introduced by commit 11a347f ("exfat: change to get file size from
DataLength") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b70ab407503706289163dd59f1ac3e942bacc37d]
stable/6.12: [b639601d0f26653f7686e2326efe969b60900961]
stable/6.18: [71a855eb0d8ace4236c6462f47d9b205b92b222e]
stable/7.3: [8aecb67c8a89f68bb49dc8407b5d932ee36a565b]

CVE-2026-99973: PCI: qcom-ep: Deinitialize endpoint on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99973

Introduced by commit f55fee5 ("PCI: qcom-ep: Add Qualcomm PCIe
Endpoint controller driver") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ed1d71e41c7b2e755e0ef8e9af9cab9b6b185c4b]
stable/6.12: [3465674aa848041cc9240e236e2fdf589eea386d]
stable/6.18: [fbeb004b09658d9ae54af6951f0220a2ecf5dd7c]
stable/7.3: [a41b466056626b2fb24186d8c6ec1fbff2132ddd]

CVE-2026-99974: fbcon: Rebuild rotated font buffer on font change

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99974

Introduced by commit 6cc50e1 ("[PATCH] fbcon: Console Rotation - Add
support to rotate font bitmap") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4b6b865d45d8dafb6c6f28c8a993a5b4431d25a]
stable/5.10: [e9a180120e17b0a4e1df0fc2eee993cb4366e9f7]
stable/5.15: [5c009eb82016cf1bd0994de4cede312ba947aea1]
stable/6.1: [b3a266d262a34df1954fb8b96ae372da2a4f6245]
stable/6.12: [2877dfcc6e7aea7e9a503931931b6791c6a74b95]
stable/6.18: [18b00e211a0aab7219f024927789b515bfc3ea00]
stable/6.6: [adec7583abe290f8b513863cf44b9d3569962ef1]
stable/7.3: [e1f7e1f9e7399c2d3d6fe8ba57608e0c157dbe69]

CVE-2026-99975: fbcon: Include font geometry in the rotated font cache

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99975

Introduced by commit 6cc50e1 ("[PATCH] fbcon: Console Rotation - Add
support to rotate font bitmap") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [10463bcd43495fb88ff667b2c5348200860f6bdc]
stable/7.3: [e19f246141af0c3f4d6f0b267793f39723413199]

CVE-2026-99976: ipv6: do not restart DAD for a dead ifaddr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99976

Introduced by commit 5f40ef7 ("ipv6: do retries on stable privacy
addresses") in v4.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ffb668669ce4144347973d8b2fad449e9be0563d]
stable/5.10: [3303e67c292dc0696fb8c7625d98bbad5b50919d]
stable/5.15: [ab2f283720a1d05cbb189c96997114aba055c525]
stable/6.1: [7e7ed62eafd20b566779f23e239743193632ca6f]
stable/6.12: [c53a94f7d103f996b7d8f25ed525cb19a9ec7d09]
stable/6.18: [9e93f41a3483974fc7df24def7f7999909cfd5ec]
stable/6.6: [c73dfcd44b48bc9e6154e831f905ce833b6d3f8b]
stable/7.3: [6c90b7568b4178250ee3c4a853ffb4f0831ddc04]

CVE-2026-99977: ipv6: initialize temporary ifaddr before publication

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99977

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ed7f278812e540db507f683e5bf9b6d0a1f5bc1e]
stable/5.10: [3330760aae0b5ea31d8ff928071a8654f7012a4b]
stable/5.15: [c9efc37e36148d56e000c9cd3bd682b29179e50d]
stable/6.1: [2b374053c8c9c922536fecadf595c9d19d1ae937]
stable/6.12: [4bd95b046e1ce34f14c8cc915d4497dd480e5e45]
stable/6.18: [1ca1ed1e5752c2fcb61a25ec31e612b1d88e2b4e]
stable/6.6: [53adaeb51c3ff473bb6aeea35901ef89dafc5c92]
stable/7.3: [d4e3ab19ddd232850ad6a28fa95a6501be2373a1]

CVE-2026-99978: ipv6: serialize address publication with device teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99978

Introduced by commit 8814c4b ("[IPV6] ADDRCONF: Convert addrconf_lock
to RCU.") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06227034e2d93942119b922cf05f2de9da0ad848]
stable/6.1: [fd94f147cf9c898896f9686d1083aa5a3a2d5a09]
stable/6.12: [72e3cb0eef4b10404a440dcbd063d3e8b3936f63]
stable/6.18: [ff386540eef6fabdb330bee9ef927c9fafe71496]
stable/6.6: [6b38d86161a2e155d9a66718c9c39168962fd1b8]
stable/7.3: [65dc6b153b65f094697123befb78554ecd33b54c]

CVE-2026-99979: ipv6: remove ifaddr from hash during ifdown list cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99979

Introduced by commit 73a8bd7 ("ipv6: Revert 'administrative down'
address handling changes.") in v2.6.38-rc3.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6ace56ed7b13a9c6d4cb7ef0d82d3a3d53324a63]
stable/6.1: [1bf8fa9aa30be0dece05a53f4a4830920520487d]
stable/6.12: [c21e4316f584691e234fe121aec5479ae27d1cdd]
stable/6.18: [ac01bab1bff8f08d57fdaedb624e36fb65d147c6]
stable/6.6: [cbcc4e9a51b55b67e43b3b5e910e3e798d25a37b]
stable/7.3: [310a2a825a9166b58578dd2ae4e63392b068b0f3]

CVE-2026-99980: netdev: Hide the netdev_priv() origin from GCC in
netdev_from_priv()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99980

Introduced by commit 9027497 ("team: use netdev_from_priv()") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [56f8d919739b588e2ad8cb9fb9eff704f32afaab]
stable/7.3: [964b693376ff329071575dadd9dd531d989d12e5]

CVE-2026-99981: drm/amdgpu: wait for pending page table updates before
switching a VM to CPU updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99981

Introduced by commit 926c79a ("drm/amdgpu: promote the implicit sync
to the dependent read fences") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [53d9ef2f518add783bb48a69d77bbc8aea99e911]
stable/6.18: [2368f9aed09cbabb5a8980c2fbc78bde98e170e9]
stable/7.3: [eb8cfa911806bd379949271335ef8246f89d330f]

CVE-2026-99982: drm/amdkfd: wait for a GPU reset before freeing a BO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99982

Introduced by commit 9c33e5f ("drm/amdgpu: fix locking scope when
flushing tlb") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [47d799a718439764432d8ef3a0952af45f025f76]
stable/6.12: [f917af6f91c12f5e3943e110cb9a2b5ca42909d1]
stable/6.18: [2cbdce3fdf929ec5c13007611a37672720bcfb8e]
stable/7.3: [96da420b053ba050e4e43c3e54d469043c35f73d]

CVE-2026-99983: drm/amdgpu/gmc9: add extra type-2 TLB flush for gfx942/gfx950

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99983

According to the .vulnerable file, this bug was introduced by commit
ab1a157 in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [232213c9bd7f703836164f23160b76657094a7db]
stable/6.12: [2bbb041ea2203f18f4e4708c02f63f1c9b86f3bf]
stable/6.18: [b260effe83a6566fd1d4038fa5ca9bc8a43c7208]
stable/7.3: [fedc363a2b6796cc27efc4e2a06a719ef0e8fe4a]

CVE-2026-99984: drm/amdkfd: fix NULL deref in SDMA HQD debugfs dump on GC 12.1

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99984

Introduced by commit 7bd5d76 ("drm/amdkfd: Add gfx_v12_1_kfd2kgd
interface for GFX12_1") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0fe236afa2b9b28540fa1f8c789ef5d499c5d0ee]
stable/7.3: [b01c68b7f1ec75af84d9d62ea61cf1202cd8952e]

CVE-2026-99985: drm/amdkfd: don't drop an SVM CWSR reference that was
never taken

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99985

Introduced by commit b049504 ("drm/amdkfd: Validate user queue svm
memory residency") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [030d47cc6720e0f07b502876cdbd266e309f9461]
stable/6.12: [25ee77d64ae14e1f4c3035fd867364537a0f3690]
stable/6.18: [1436e441ad19a475ce3fdaacee7efe670405cae9]
stable/7.3: [861337bf1a6a0fb64daffdfbc5bb165c1d6ce3aa]

CVE-2026-99986: drm/amdkfd: fix doorbell allocation race creating
duplicate allocations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99986

Introduced by commit 16f0013 ("drm/amdkfd: Allocate doorbells only
when needed") in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bebad45050945a3d668d6701fb77ae2571c5d44b]
stable/6.1: [99dfb16dd7cbe0e0c298b65e099e8d5b93ad8ac5]
stable/6.12: [8b1cb368bce3a3a670e36b82372aa0033ffe3d85]
stable/6.18: [2081dc291247066cf174f9ad4b20eaffc5663dc0]
stable/6.6: [f56f23b99d67b523c7b92ee0385851de079bbafe]
stable/7.3: [84d62591d343e1aa2c045cf4c5f079eee4500da7]

CVE-2026-99987: blk-mq: clear stale inactive flag on hctx reuse

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99987

Introduced by commit bf0beec ("blk-mq: drain I/O when all CPUs in a
hctx are offline") in v5.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [afc1de47a7ab607ae6403c4bfda36b0bf3cd342f]
stable/5.10: [31bd426a7d2b6f6a13ccef994fcc3db4c3ea460b]
stable/5.15: [05a9d64dc21d09725324d82a40b72fac6cb62c27]
stable/6.1: [8470ae73b0156fbe724dc1c0c4400cba4091c485]
stable/6.12: [e129272c096f2dedfa47c6ba242882da01579eac]
stable/6.18: [1c2c129c4e7fc2b70c81554415a1d8826563a247]
stable/6.6: [7cb113fcd05527538697bcd08accf83ccfcc35e3]
stable/7.3: [70e33cc6ae56d93818464e0c01767d7683c8ae8e]

CVE-2026-99988: ALSA: line6: Handle period elapsed calls outside the locks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99988

Introduced by commit f56742c ("ALSA: line6: Add
LINE6_CAP_IN_NEEDS_OUT, a void playback stream during capture") in
v4.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [443ed4edc2678cc51c5a01e7dffc4c890be40051]
stable/5.10: [01319525b39b1340c0b81026f941462e9c8db8b1]
stable/5.15: [a273f911e9b041f1048c9c033e3ea11f10fb329d]
stable/6.1: [6a9f5c73bdf988a77d30c5c19d1b091ddc6488da]
stable/6.12: [263886b0eb6c682935b0887c702dd98b170a7f58]
stable/6.18: [0f3f389215cb80d97540f87cef3d07a72776ac38]
stable/6.6: [b96112151dcedd151a3665bb359fa72ee2240a52]
stable/7.3: [43baee8a998b405470055013eded21a67b916e47]

CVE-2026-99989: gpiolib: Free chip resources when allocating the label fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99989

Introduced by commit 1f2bcb8 ("gpio: protect the descriptor label with
SRCU") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8381e1f15e27087fcb6f07046a526ac8b9b9b2b9]
stable/6.12: [3f81b2472c606695780b47b04525fecdd9ebe50a]
stable/6.18: [0fad7fba30c8ba80968a9867a765987b3ffa6cb2]
stable/7.3: [63f3307bc2901fc5a149027de718c0a78a92554f]

CVE-2026-99990: ALSA: emux: Stop voices before freeing zones in all cases

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99990

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a5d87c2ba30e8de31cfbe888fd4d95f43c63db9]
stable/5.10: [c8d77ef2adc1c95a3afe318011b9714922f0d484]
stable/5.15: [d41e43dbcc289a02c1c49fc5f7b7611fb1aa5cc1]
stable/6.1: [2b8a2a687c004d44f480206cd9c8e717ea80a4bb]
stable/6.12: [52a5c2159c57340395743af58ffd79d9d9decbeb]
stable/6.18: [7dff4e2578fee54e8244df7c93bf627ce160632d]
stable/6.6: [459f107441052ee763f6d022f895a55c3b8dc778]
stable/7.3: [16a74918f183297579e35d5de66ce5f426023bb6]

CVE-2026-99991: ntfs: roll back the ACL xattr commit when the WSL mode
update fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99991

Introduced by commit fc053f0 ("ntfs: add reparse and ea operations")
in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [89467388e8afc6b55ea7cd38bc1f469df7747db0]
stable/7.3: [bcc90f9fe12a2fb777262cfaa581fd73dee33592]

CVE-2026-99992: ntfs: fix kmap_local leak in ntfs_check_logfile()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99992

Introduced by commit 5218cd1 ("ntfs: update misc operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a5ec71084996aec76d07e0e530a345cdd202dc1a]
stable/7.3: [f45b6993d70d5eda419f1a95534d5a6b2c86954f]

CVE-2026-99993: ntfs: fix kunmap_local() of advanced pointers in
check_mft_mirror()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99993

Introduced by commit 6251f0b ("ntfs: update super block operations")
in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [16fcb1c446f17c11c104bd4e631b841946d180aa]
stable/7.3: [a441c72351cc38b98ee7a099793a225d16924f4a]

CVE-2026-99994: ntfs: balance the $MFT runlist lock in data extension
error paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99994

Introduced by commit 115380f ("ntfs: update mft operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [69ba74e8a5dfc6fd7ba3588e81d53e965566f3a4]
stable/7.3: [68879bf28ba6e48d9c07edac49ad62e1f820b5a6]

CVE-2026-99995: ntfs: add a runlist merge that leaves the source
runlist to the caller

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99995

According to the .vulnerable file, this bug was introduced by commit
11ccc91 in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6ee0986b80715c44d547e9cbdc1a72ad855071c]
stable/7.3: [0b81032b9273a895d8c093cbb08fef8024ac3128]

CVE-2026-99996: ntfs: hold the runlist lock while expanding a
non-resident attribute

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99996

Introduced by commit 495e90f ("ntfs: update attrib operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [768c6f5fab58cefa65509dd34b946fdd1071746e]
stable/7.3: [bebc7db05867fd84349843df5c650054f580044c]

CVE-2026-99997: ntfs: do not map a vcn as a hole when its runlist lookup failed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99997

Introduced by commit 495e90f ("ntfs: update attrib operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e727ea7fc4e36b3d14b7bb304e82918aa6e2024a]
stable/7.3: [ce91fe5137a448d6ed0debb7493ff5a32d3bd5eb]


* Updated CVEs

CVE-2026-100072: ACPI: platform: Use acpi_bus_get_primary_device()

stable/6.18 was fixed.

Fixed status
stable/6.18: [73e34e371e6b05ffd9453c2062b2aa9e8fa770c0]

CVE-2026-45903: bpf: Fix memory access flags in helper prototypes

stable/6.12 was fixed.

Fixed status
stable/6.12: [5e3c6882981615a71d59ccb9b397b4d336f4a89d]

CVE-2026-52906: 9p: fix access mode flags being ORed instead of replaced

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [31a19f4592933a511ba8434835e25040926b9e70]
stable/6.18: [eeadf0fd1997ccad959c84f7bacdd62352ba8497]

CVE-2026-53024: greybus: raw: fix use-after-free if write is called
after disconnect

stable/6.18 was fixed.

Fixed status
stable/6.18: [9d80a13a9af05ebf38fe95c41c3963ff45955048]

CVE-2026-74260: netfilter: nf_dup_netdev: add nf_dev_xmit_recursion*()
helpers and use them

stable/6.12 was fixed.

Fixed status
stable/6.12: [3ce49ea35a1b391c745da1d3bc67381b320f3a0f]

CVE-2026-80579: fbdev: clear fb_info->mode before deleting a videomode

stable/6.18 was fixed.

Fixed status
stable/6.18: [383c62676ddedb45075dfca9cf00effa953668f6]

CVE-2026-80580: fbdev: bound mode sysfs output to the sysfs buffer

stable/6.18 was fixed.

Fixed status
stable/6.18: [0991aaea7fe5443da8b279a49507dc86c7255ba5]

CVE-2026-80785: fbdev: serialize mode sysfs access with lock_fb_info()

stable/6.18 was fixed.

Fixed status
stable/6.18: [1e907f2cfa8716109a9f71814a435f32b6e1ed9c]

CVE-2026-90237: netfilter: nft_ct: move custom expectation support to helper

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [74d9fa9e0d2747d998ef3e63594ce828e71c81ef]
stable/6.18: [4fc4b1df31463c4388691a54565f1597ef2abe3c]

CVE-2026-98268: perf: Fix null pointer access in is_include_guest_event()

stable/6.18 was fixed.

Fixed status
stable/6.18: [f3eee3e11aa8c60ea8bd271de165adb7fbaeb0fa]

CVE-2026-98285: net: bridge: vlan: fix bugs caused by switchdev deletion errors

stable/6.18 was fixed.

Fixed status
stable/6.18: [eed532b874790f5555e56a461477f33dac4c514f]

CVE-2026-98364: xfrm: hold net_device reference under RCU in bundle creation

stable/6.18 was fixed.

Fixed status
stable/6.18: [90c4ab670895ac69a36af3554f7f9d5e45ce8600]

CVE-2026-98570: net: ipv6: keep room for the mac header in dst_dev_overhead()

stable/6.18 was fixed.

Fixed status
stable/6.18: [494d9ebed3edf8842776ab98e96969155c280f2b]

CVE-2026-98802: seg6: ensure packet data is writable before modifying
SRH and IPv6 DA

stable/6.18 was fixed.

Fixed status
stable/6.18: [894579fb0eacf0cf088466ca2a86f919dad5da13]

CVE-2026-98834: mtd: core: avoid double-free of OTP NVMEM device

stable/6.18 was fixed.

Fixed status
stable/6.18: [4b87d9a89934402b4d29aac77d4e41fb7aaf237a]

CVE-2026-98954: net: always dissect GSO packets in __virtio_net_hdr_to_skb()

stable/6.18 was fixed.

Fixed status
stable/6.18: [9f3a5ef3359878a5514edffab43bab71a8f084ec]

CVE-2026-99294: netfilter: nft_fwd_netdev: use recursion counter in
neigh egress path

stable/6.12 was fixed.

Fixed status
stable/6.12: [b444aafa80361cb931a6ccbaf4a3891d6c0487bb]

CVE-2026-99337: KVM: TDX: Enable Bus Lock VM exit

stable/6.18 was fixed.

Fixed status
stable/6.18: [824ba7071b8a96aaa2bdcbff213349cbe24c277b]

CVE-2026-99349: rxrpc: Fix lack of short-send handling in
rxrpc_kernel_send_data()

stable/6.12 was fixed.

Fixed status
stable/6.12: [a43466fdc314c4b2973369770cb6936899aee046]

CVE-2026-99369: NFSD: Destroy a recalled delegation the client does not hold

stable/6.18 was fixed.

Fixed status
stable/6.18: [66a20853f304d7ead726eb1cf1d95bd8463bd612]

CVE-2026-99383: smb: client: reclaim credits for decrypted reads with
no matching mid

stable/6.12 was fixed.

Fixed status
stable/6.12: [9a44c39530b3b5f1aed9e7150e0c58f5dccf3700]

CVE-2026-99493: s390/zcrypt: Guard domain index uses against speculative bypass

stable/6.18 was fixed.

Fixed status
stable/6.18: [0f2ca04812f4797d009ccd62910d4a4ecd4c0a80]

CVE-2026-99495: s390/zcrypt: Fix and improve zcrypt reply message
verification checks

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [12b6c930173d42994cb1b35003f2b9222ea8c196]
stable/6.18: [74ba8a8a61f5f800cba6997b0eaa5c923ba242ac]

CVE-2026-99571: nvme-tcp: Validate the queue state under the queue
lock in the address attribute

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [e3155f53e79ede67688eeaa19bdcb152b84648a8]
stable/6.18: [f8a4276c7021d14ebc4dba7244b2514ae1d1d72c]

CVE-2026-99665: mm/khugepaged: preserve dirty bits when collapsing
PTE-mapped THPs

stable/6.12 was fixed.

Fixed status
stable/6.12: [3e5e2c190539f360f48a98301f5ba3a0946ca093]

CVE-2026-99679: xfs: refuse a pNFS LAYOUTCOMMIT of a range without blocks

stable/6.12 was fixed.

Fixed status
stable/6.12: [d34294ee7977b8c62ba12c2993174ba77ba99a45]

CVE-2026-99701: mm/ksm: fix userfaultfd protection during merge and unmerge

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [c511c0af3653e753e1b7f00a1fb0c7c7a204a20a]
stable/6.18: [4712cc65a41d0e69117fbf5b977a4f3e3e7bed05]


Regards,
-- 
Masami Ichikawa
Cybertrust Japan Co., Ltd.

Email :masami.ichikawa@cybertrust.co.jp
          :masami.ichikawa@miraclelinux.com
