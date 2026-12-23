Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2029.1798066194428767331
 for <cip-dev@lists.cip-project.org>;
 Wed, 23 Dec 2026 14:49:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@miraclelinux-com.20260707.gappssmtp.com header.s=20260707 header.b=gTa3O6ct;
 spf=pass (domain: miraclelinux.com, ip: 209.85.128.170, mailfrom: masami.ichikawa@miraclelinux.com)
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b91030a189so20786277b3.3
        for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 14:49:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798066193; cv=none;
        d=google.com; s=arc-20260327;
        b=DKhm91u5pWwejA0QJ8Igwigz3f4JFwyN81qy877VFtby4v03Mt5dybaXHl61+mi01i
         PjySBgHIdnJvcfffvEzpEXg4ZKGzO71PFufx0uk/c4P754hJOQffSLCU/IuTrtV1ZvQs
         5ztGLFYkNWcB5VvLesHqLBuIFYatT6ZRblgOuV8tEHRgC40QM6nRzoFoQTlAWHSYnjBr
         uLHeZlDa3cuz1Hxq1oLL//QKPZ4KbgOdEyHGTTdOe1ak+q/x8bXJNr77db4tbD/cGRpU
         kUDWy03FNq9wbx+L57LauXSVQ2tqMiZEyA71/gU6WZ1wBbmRWcX+1DnvHmGglQbSZCao
         Vfgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jf8NqVRpg+b56jhLxF657nL5EKFtyH+8Gq+W0NSw5XQ=;
        fh=pMdhRv1kyG5MNR0BUSVIPLHum9zPZW2mYB9oYwYp5mc=;
        b=VQdDjUSwnUJ0hiQr5qt0GB4+HR9mXXIyVqLzCxC+61Vu/6D+C3kA2XgtOYkpVdRHv7
         4NPAinp/Kn2nxnuirNf/Y+HxO1+TLnjcXYq2vEWzHuoctCew2xpJOA93D+JisRMnC3pG
         Xd0lfSK0sYyf4g0B5Ye4a9kg15rlVUa24jVkCxHX2CgYY9s8p0Ms0cFV8neOgM2Juv8n
         BcN+famwwYZbP+r2UYwzXbI64KPIstz2SsFt6eLf4Gx1Ek48wMNBqM3VTNSePbFwvq39
         C5e2TbREHqjytnni/l4tL1w3w83/47BuCd7g8aEFw1g7uoT+J+qq+7OBkTenBYdF8xY2
         y2Aw==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=miraclelinux-com.20260707.gappssmtp.com; s=20260707; t=1798066193; x=1798670993; darn=lists.cip-project.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jf8NqVRpg+b56jhLxF657nL5EKFtyH+8Gq+W0NSw5XQ=;
        b=gTa3O6ctiW6HcCSEae9h45X2zgAZ3Ifi2+oYNE3vQzweAC8Ooa57PHjMShBsddCyYu
         dowzEy9GWRAA8LqEbsVzaH+K02Paz5LJrWbMVrANHEuOvWiRMPe+SzvUe/uLZnSgoriH
         /zIilpfFg4ODuq5EA8vVa0FO+Rrk8NTjW0AF9fiGxKnklu/WESIeL5KkqlEKVktIf5Oq
         NlXBo0DxDNzXg+5wEQPAzhWs5NGqF3Rlja4YKxq79IoZwKWK417jSgSxlKuz2uM+wNbM
         J5LZ2KSVRMl6oSrpMk1BErMhcRBWdNmEnaCUT4ZNMc6Ht+bWlkorNN0/oZH5Jamx5s4d
         V6Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066193; x=1798670993;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jf8NqVRpg+b56jhLxF657nL5EKFtyH+8Gq+W0NSw5XQ=;
        b=rHqgSOyMGWY1JVhScd88b8A5zfsacs0Mcob14E+GqQdcxbKkMPwJm/c5GArbEFk7w0
         nFl3h4fX6LM/XGGDziKMPMn+t8RCleQY850xi5UE48lYddKkw35/xIsp9F6lMNCXR7NU
         +N5OJ6gTuxBKRvUQjgzgnHzHclD0QI0NhpJ+j2j+pQqMb1OHvs/gzWemK7lpM1EZACDW
         beMqKVXAQHcQazew/a/AgfON+j+aaCuWw3C+xe4NTNOooOr13iK69eAcY04NiTQIiL23
         eZFxt6p5YjXnvZY48YH27FtT3WjH6boga2ch+ScCWF1A/VjD7Ttu8TggaSSJS67jlmAx
         NAgg==
X-Gm-Message-State: AB4q+uH5d2UdCjFvOpgzxeOT+BZ+gNDxbYYsnGQ5otqjlKrJhk+hC5Bt
	zmEvl0wSSrPwTPV1SjjVKHyY7UArMMIFozbMaKHhoOkqoR8i+OwL7muklK6MsMvcFqrtgFDiDX+
	ciIZHw+LM6vJYSnj5KbSu7zH/V1HJVqfAXE+cm+o6Mmp6UEpws/S0aUGgag==
X-Gm-Gg: AZFdTZewfMXKF58ayqtFEddNwzhcMBpxBaGsS16Cu8sg6akMfTKv27pWSvyFUoRh1tJ
	YbvN2GB2ScdcCVVUWfnrs8D9w8nUiU5uF0Ny2qtIMnEQOwmQrY7k6jzqO9Y9TRD0HHRNmQVNEs4
	uD/uHZ+DCR3Of23boOYt+FuK9eFpuEKCcT3wSdQ2b+BbXQhaG8ibWdKqSN1ge3NHDfQy66Id5ky
	6dnZmehHUnG2F84MINsGOXB82gjsKwSnFAdUYg+tS0izjWkoUzO9lg4AdFjNnkFlmqJf+KVk5e0
	zTv9MsBrW8RbsxXJBN+up8OJQlJAzCYkgNQ4ZdYGBaxxjdc9NeskqnUhCrG0vUZQ5KbjJ5PBLcE
	TtvbB270iwBWgbcnQ9vOJvIGoVl7vLhLBEWFuhDE/5O755dzGljdSqPaFewM+Db1RTVqhundnpb
	p7SdIyPsxAx1239EiypzSGkhqkmbC55w==
X-Received: by 2002:a05:690c:585:b0:8b8:f2c1:96c4 with SMTP id
 00721157ae682-8b919220867mr20194547b3.12.1798066190070; Wed, 23 Dec 2026
 14:49:50 -0800 (PST)
MIME-Version: 1.0
From: Masami Ichikawa <masami.ichikawa@miraclelinux.com>
Date: Thu, 24 Dec 2026 07:49:14 +0900
X-Gm-Features: Aa3M54rq-Ip4BgPQkMrMgW65yE96zOsLwutqoAQHmllAj4SuNNrJF6PQQrzVmPI
Message-ID: <CAODzB9rY9kbYO7DoR582766q53R4JGULjr0xXN0T7jrucH13hw@mail.gmail.com>
Subject: [kernel-cve-report] New CVE entries this week
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 22:49:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25492

Hi!

It's this week's CVE report.

This week reported 554 new CVEs and 146 updated CVEs.

* New CVEs
CVE-2026-146241: HID: logitech-hidpp: Check bounds when deleting
force-feedback effects

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146241

According to the .vulnerable file, this bug was introduced by commit
ff21a63 in v4.6-rc1.
Fixed in v7.1-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e606d8329be1e19b7eb3e0c6c72a73cbbb25ae3d]
stable/6.1: [b80ffb9e3e51b833d9df8b9e74a4a66fda6a05ea]
stable/6.12: [92dc8a6208190300eea93dc5804a602f27d4fd8d]
stable/6.18: [fbf0e336a906944a9bd90373c932a4d8ba6342af]
stable/6.6: [6f3f5f3c9bdc0c32369428d19c6e1bc0abbb1d4b]

CVE-2026-99998: HID: magicmouse: Prevent out-of-bounds (OOB) read
during DOUBLE_REPORT_ID

Announce: https://www.cve.org/CVERecord?id=CVE-2026-99998

According to the .vulnerable file, this bug was introduced by commit
a462230 in v2.6.37-rc1.
Fixed in v7.1-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
cip/4.19-st: [6661a3c968abeb018499de95a562d7b7e328548e]
cip/4.4-st: [3d71ee07b91ef369b7bc093ea3591cf8d1067abc]
mainline: [d93ba918a185aca2594da63e92fdc5495b559c0f]
stable/6.1: [da86a2bf716ff2bb1bced0a1bebd48d0765ff355]
stable/6.12: [ba6af07e700bebf85724905e7e0e76a309e2147c]
stable/6.18: [ace7fc4d38799c6dbc2b79d7e7587196bd61964c]
stable/6.6: [9b3469d162e3ab2594ae3f2dc4e65229f915bd17]

CVE-2026-146242: can: bcm: do not remove the procfs entry in bcm_notify()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146242

Introduced by commit 76fe372 ("can: bcm: Remove proc entry when dev is
unregistered.") in v6.11-rc7.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [2caf66eca1bcbe77e47cd52e183bc65c25fa93b7]
stable/6.18: [453794651318ada5acf3ec841c8004df6af325e2]
stable/7.3: [dd3b3c71bbcf1cc4b5331befb585e855f8f4711f]

CVE-2026-146243: lsm: don't call d_path() when current->fs is NULL

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146243

Introduced by commit 4a9d4b0 ("switch fput to task_work_add") in v3.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd045136b894113ca6e2a828738ba7c9a018723e]
stable/6.18: [70eb759775a315d1d80debd2b43b36cf421e3d5c]
stable/7.3: [09efa50d5cb257cf02ce5383cf422613627fba80]

CVE-2026-146244: kprobes: Cool optprobe when dequeuing from optimizing_list

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146244

Introduced by commit a30b85d ("kprobes: Use synchronize_rcu_tasks()
for optprobe with CONFIG_PREEMPT=y") in v4.15-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49bb2f84fec026377a55b3df19b992082ab541a8]
stable/6.18: [5dbb82979b7545ffbefc5d4e38564a74fe40de65]
stable/7.3: [dd30fa247032dfe4f7ae7f7b6449282c99ea6c09]

CVE-2026-146245: fuse: refuse kernel-internal files as passthrough backing files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146245

Introduced by commit 4435025 ("fuse: implement ioctls to manage
backing files") in v6.9-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22767ac8b0a55a17e2fa50ea463c2b14e78872d1]
stable/6.18: [87bbea2732d55f231fd1c0a244d129b20febf9aa]
stable/7.3: [b46398c02d5aee240ee0adc398a108710e18ed02]

CVE-2026-146246: erofs: validate fsoffset alignment and fix metadata reads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146246

Introduced by commit c36ec00 ("erofs: add 'fsoffset' mount option to
specify filesystem offset") in v6.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c9f1f6a547f699016bbe3425ea34828b042139c7]
stable/6.18: [825eea8ba9695070f8d064baa3d3f54a578cb8e7]
stable/7.3: [8309aaa905e1e3bf18eabdd3cfbdafb4328805af]

CVE-2026-146247: thermal: sysfs: take the zone lock in the tzp
attribute handlers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146247

Introduced by commit f5cbb18 ("thermal: power_allocator: don't require
tzp to be present for the thermal zone") in v4.3-rc3.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [52424a7805a05286743a5e9cb2dfe6548480b4af]
stable/6.18: [c167574b26eac4fa28a6e115d6b2c98efb34c428]
stable/7.3: [70add5060db06e7f136c555c8df4a0d64674906e]

CVE-2026-146248: drm/i915/gem: Count mapped pages in a folio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146248

Introduced by commit 029ae06 ("drm/i915: Fix potential overflow of
shmem scatterlist length") in v7.0-rc4.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [30a4416d49b0e0f37e92e05dad150d3b5d079f32]
stable/6.18: [fc1808a9e0273d4356011e0348ebbb31bf6b119e]
stable/7.3: [99522306c7a626d3179bf460daacc66cb0a3c90c]

CVE-2026-146249: drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146249

According to the .vulnerable file, this bug was introduced by commit
5255e14 in v5.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [512bf5c2e57d4b4a139fdc3ab055e069630ac897]
stable/7.3: [c59b0a0e858292043a357e66c238e8a8d15afdfa]

CVE-2026-146250: gpio: arizona: Fix firmware node reference count underflow

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146250

Introduced by commit 6dbe6c0 ("gpio: Propagate firmware node from a
parent device") in v5.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8edce2e7f1d290d35a51655346ac688586626085]
stable/6.18: [d959f22faca38b8eb2f699e1e0206837df6fa91a]
stable/7.3: [2ecacdb643f1e326bb3aea12d3e191c2a429f0b7]

CVE-2026-146251: gpio: tps65910: Fix firmware node reference count underflow

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146251

Introduced by commit 6dbe6c0 ("gpio: Propagate firmware node from a
parent device") in v5.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00fdbd466ed9d96d7e4b3443cf616e222118bc34]
stable/6.18: [bf07a67099afe17202d592d344a6e5f969fce686]
stable/7.3: [026e4bc587c10210608f295675bff62d01008b68]

CVE-2026-146252: Bluetooth: hci_serdev: stop write_work before closing the port

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146252

Introduced by commit de8892d ("Bluetooth: hci_serdev: Close UART port
if NON_PERSISTENT_SETUP is set") in v5.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62fd917f6d2df1a399a453138c2b7cbd563f8f95]
stable/6.18: [4f67eea6f77717bffa4bb4924d7960adc9bd68be]
stable/7.3: [98fa2ee73c3bf78f7dca252b229327755c22ab79]

CVE-2026-146253: udp: only quit inuse scan early on identical
SO_REUSEPORT sockets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146253

Introduced by commit df56005 ("udp: inuse checks can quit early for
reuseport") in v4.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d77700039d09479f81f0bc8b73002af8ec95d3f7]
stable/6.18: [4c12ee54adde78eb77e4ba0e91c2736df3cee6cf]
stable/7.3: [d9a0161cfc6ada586c691a9ada3936c672d37df9]

CVE-2026-146254: sched_ext: Don't enable or disable a task being
forked on class changes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146254

Introduced by commit f0e1a06 ("sched_ext: Implement BPF extensible
scheduler class") in v6.12-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c8dc4ec717f2ec7cb883b691f67c715e7d2b02a]
stable/6.18: [f7aafac81bd5dcc1c4e950b9c292671a94d55848]
stable/7.3: [1835dc395c1de887cc876beec84f4adf054eb74f]

CVE-2026-146255: sched_ext: Fix ops_state and ops.dequeue() locking
races in dispatch

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146255

Introduced by commit ebf1ccf ("sched_ext: Fix ops.dequeue()
semantics") in v7.1-rc1.
Introduced by commit cb86607 ("sched_ext: Don't run ops.dequeue() with
a DSQ lock held") in v7.3-rc5.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6418ae3b17d35d1eae5647256d834b4a9fd3bf0d]
stable/7.3: [ab209f6d042f75e4aa808caac9da10833c5f8fbe]

CVE-2026-146256: smb: smbdirect: set the listen backlog before calling
rdma_listen()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146256

Introduced by commit dc691b9 ("smb: smbdirect: introduce
smbdirect_socket_{listen,accept}()") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e54e4d515617980e3c4787c3c6c278cd6c177c4]
stable/7.3: [b785f275204265b7c125961e0ddd20ffa70f19c5]

CVE-2026-146257: smb: smbdirect: don't let MR work requests miss the QP drain

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146257

Introduced by commit b043220 ("smb: client: let destroy_mr_list() keep
smbdirect_mr_io memory if registered") in v6.18-rc2.
Introduced by commit de5ef8e ("smb: smbdirect: introduce
smbdirect_mr.c with client mr code") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6fea946cc9b6c433003e6bdd0afcda49f15e3082]
stable/7.3: [7ef6c4018d92c0856be64266d34cfeac46a81cdc]

CVE-2026-146258: smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo
a disable from the teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146258

Introduced by commit d1f1876 ("smb: smbdirect: introduce
smbdirect_connect[_sync]()") in v7.1-rc1.
Introduced by commit eb3ed1e ("smb: smbdirect: introduce
smbdirect_accept_connect_request()") in v7.1-rc1.
Introduced by commit 099db50 ("smb: smbdirect: introduce
smbdirect_connection_negotiation_done()") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d897094ac920399c749d4fb3b43f45bb40c27bc5]
stable/7.3: [9e116af1e2b024dbf3255d6bf0049d4e94d2ab1b]

CVE-2026-146259: smb: smbdirect: don't post a partial PDU after a send error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146259

Introduced by commit 2c1ac39 ("smb: client: use smbdirect_send_batch
processing") in v7.0-rc1.
Introduced by commit 54abc69 ("smb: smbdirect: introduce
smbdirect_connection_send_iter() and related functions") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d285192e0ddab9a0b6b9818e24690aa83dc7c40]
stable/7.3: [8054eb084d886b6634228793a9da141a84b6030f]

CVE-2026-146260: smb: smbdirect: don't post sends on a torn-down connection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146260

Introduced by commit 422a243 ("smb: smbdirect: introduce
smbdirect_socket_destroy[_sync]()") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca5599276023ce4f1eecdd81b6717bca6c2ef8f2]
stable/7.3: [70589fd98c320c8b0fdc0696cdd16e179efbdfdc]

CVE-2026-146261: smb: smbdirect: don't register MRs on a torn-down connection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146261

Introduced by commit de5ef8e ("smb: smbdirect: introduce
smbdirect_mr.c with client mr code") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18b6f16beb5d85b73bd215addafb10af2d302ae1]
stable/7.3: [a2c8ce7df3858d13c5b64a0b03d3946875dde04b]

CVE-2026-146262: smb: smbdirect: give back granted receive credits if
a send fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146262

Introduced by commit 54abc69 ("smb: smbdirect: introduce
smbdirect_connection_send_iter() and related functions") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e1e34913f139dde235d56adf0d1dcc924a51f16f]
stable/7.3: [a94844287399d64f77c625c4d54706817ec002e9]

CVE-2026-146263: smb: smbdirect: don't expose DMA addresses as iova of our MRs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146263

Introduced by commit c739858 ("CIFS: SMBD: Implement RDMA memory
registration") in v4.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bb1a167d17eba1a77efe02e128424500bd956081]
stable/6.18: [b79a38f8d1148fbc5c5361fa4a8e60ac8bb67f53]
stable/7.3: [2a8178cdd6469728064e0cc21de017a828a8c596]

CVE-2026-146264: smb: smbdirect: don't deregister an MR before its
registration completed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146264

Introduced by commit b043220 ("smb: client: let destroy_mr_list() keep
smbdirect_mr_io memory if registered") in v6.18-rc2.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [889adf190f6b1796d3c665d787d3e001f255d4af]
stable/7.3: [653e9b9cc5c3189a1a06f90cb85dea2ba9e0d995]

CVE-2026-146265: smb: smbdirect: wake up the credit waiters after a failed send

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146265

Introduced by commit 54abc69 ("smb: smbdirect: introduce
smbdirect_connection_send_iter() and related functions") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d167078375a6fb51072b689f8537d5eb9abe9267]
stable/7.3: [2e1f9a4dafe8055fa5be8a0a013a36f229d2f31d]

CVE-2026-146266: smb: smbdirect: use separate cqes for MR registration
and invalidation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146266

Introduced by commit c739858 ("CIFS: SMBD: Implement RDMA memory
registration") in v4.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [108fabae9ab2430f29bc0510b158c92506f6331f]
stable/6.18: [21018ee9420f8fcbf94afaeaeec7c5e9734424f3]
stable/7.3: [9f4b6c8c6562445e32be87a4f877f8c64bb41130]

CVE-2026-146267: smb: smbdirect: introduce
smbdirect_connection_invalidate_rkey() and its logic

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146267

Introduced by commit c739858 ("CIFS: SMBD: Implement RDMA memory
registration") in v4.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3258f5edc0944c0e75950adcfc879959b47b760c]
stable/7.3: [48ef8375e28fa24b94b360c15cbc0a4c5469f331]

CVE-2026-146268: smb: smbdirect: give back the send credit if waiting
for a recv credit fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146268

Introduced by commit 8cf2bba ("smb: server: fix last send credit
problem causing disconnects") in v7.0-rc1.
Introduced by commit 54abc69 ("smb: smbdirect: introduce
smbdirect_connection_send_iter() and related functions") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c432ba0c7cfc60f36d26cb1740158b309b73ce0a]
stable/6.18: [f8d67c4c9156b74b27fb5c1e0baca284bac8e6f0]
stable/7.3: [56ce95bf71a9b58abc9b028044e72fa2ce3121e7]

CVE-2026-146269: smb: client: don't use server->smbd_conn without a
reference or lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146269

Introduced by commit b8aef8c ("smb: client: make use of
smbdirect_socket_create_kern()/smbdirect_socket_release()") in
v7.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [34e616231b295ba71371d4dfcf47f677639e7597]
stable/7.3: [715fc832e42553716b16b8564f9128cf50a797cf]

CVE-2026-146270: smb: client: use clear_and_wake_up_bit() for the
inode flag bits

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146270

Introduced by commit c11f1df ("cifs: Wait for writebacks to complete
before attempting write.") in v3.15-rc2.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f5ed6b20ad03c3de05d90f998401041e5715372d]
stable/6.1: [112632dac76cc1a7030b24c95b221e701667a07a]
stable/6.12: [ec9dd5a150d77f6a127fed64f767a4831f0057fc]
stable/6.18: [ba6177703c56b05b28809434edef5cc30e13bf8c]
stable/6.6: [7e5b031d7e74f0e205aea16d5662cd0f71a67468]
stable/7.3: [734f00f3917d5a25ace1d2173332540ce65ced0b]

CVE-2026-146271: smb: client: use a counter for the nonce of encrypted messages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146271

Introduced by commit 026e93d ("CIFS: Encrypt SMB3 requests before
sending") in v4.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00f21240b7d35885ecc74437232e56523e04ad3f]
stable/6.12: [1f811571df13dcdd2a9660a8dc7fe9e379d04711]
stable/6.18: [d5cf9a43a866f9e2ce69193a8bfc5915f39966b7]
stable/6.6: [24eddb0f0a47881653b1b3ac3ff802ed75dc7ef5]
stable/7.3: [65b79b0536d40fb08f5071dc8cfffc5ec7c9f02b]

CVE-2026-146272: smb: client: fix shift of SID authority[0] in sid_to_key_str()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146272

Introduced by commit 193cdd8 ("cifs: fix SID binary to string
conversion") in v3.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b2599ac91a8f489e7c65e3adf999d48cf060173b]
stable/6.1: [0c7b34cadb37e51f1790908096b6eccb5355cfbd]
stable/6.12: [e3e9aef5675fa55cb0b9b2d250f93433173316e0]
stable/6.18: [75d9281a3dcfb7ec9cdedd344cba1156584db6e8]
stable/6.6: [360d4a1e111adf491d7cdf99441acd4a3b0320f6]
stable/7.3: [9628e9436f28f022bf0597bc2315c2e439800a97]

CVE-2026-146273: ksmbd: ignore the allocation size create context on a
read-only share

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146273

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fecd3599f21255553989b4a4303de77ec05ac556]
stable/6.18: [6f25323b0a8a75824bd78f97b121b167932f5b2d]
stable/7.3: [6e969698c9eb6bcd4ec2c96f06a48f1b7ec5cf05]

CVE-2026-146274: ksmbd: fix out-of-bounds read in expired-session LOCK check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146274

Introduced by commit a47634c ("ksmbd: expire SMB sessions when
Kerberos tickets expire") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [91d16c8a2d6b161eac4907eb5a9442510e4f2ce2]
stable/7.3: [a21e7430162a7df40ce5d9faf862802905bc5a2b]

CVE-2026-146275: smb: compress: fix LZ77 match length on big-endian

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146275

Introduced by commit 94ae8c3 ("smb: client: compress: LZ77 code
improvements cleanup") in v6.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b62aa64ed00237526f4ac67358d742e192c7a00]
stable/6.12: [dc0634953db1a606ae86c2a7cfe573a7f43c2005]
stable/6.18: [a3607aba98ff084bbdf55ef5d1fc45509ec822cf]
stable/7.3: [1adebd887220015c3f32b5cdbe6f915370b8d0d8]

CVE-2026-146276: selinux: check FILE__MAP when rechecking remapped backing files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146276

Introduced by commit 82544d3 ("selinux: fix overlayfs mmap() and
mprotect() access checks") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [1c8761d7cd8004646c585f2bfe639ee529a54652]
stable/6.12: [5e05338734c4968f69b8c9c1af8af9a057413239]
stable/6.18: [a7bdc1a46fdf2dbb239a8b53e78a70a8316214e3]
stable/6.6: [90fc217e73d3d89908ca2cdfcf05261b1d1c9237]
stable/7.3: [35bb324c4075d5f9e53e6490caabd0dd0230abfe]

CVE-2026-146277: selinux: fix uninit-value in selinux_socket_connect_helper()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146277

Introduced commit is not determined.Fixed in v7.4-rc7.


Fixed status
mainline: [1b1cc7056350690d9408bdd7c097777b29774282]
stable/6.1: [229ffad0474af341ae33479d1f14054dfd9d0c3c]
stable/6.12: [da813f0aaf3893a54afc0787e0f1a8672b32aeb0]
stable/6.18: [e19cfb83604eb1c784fa1df34d96f58ede6b29eb]
stable/6.6: [129d497e832e499a259e1384caf1cf882368f5f5]
stable/7.3: [f2346efea8372975c730fc870437b03571e17646]

CVE-2026-146278: selinux: zero-initialize permission name array in
masked av dump

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146278

Introduced by commit 44c2d9b ("Add audit messages on type boundary
violations") in v2.6.32-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a471ad2f7da23c42dce84b44bf104ff9d1d2ecf]
stable/6.12: [27e1d29cc8bf042def2284f97cb885aaf9f80db3]
stable/6.18: [0d924708164a52243f5a03533a65e44e86666bd2]
stable/7.3: [adfaf0582e39bc31ae511c5185050dc1fae05997]

CVE-2026-146279: selinux: restore the context string on -ESTALE retry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146279

Introduced by commit 9ad6e9c ("selinux: fix race between old and new
sidtab") in v5.12-rc7.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [ba99bb497c067d195a385f8d42e2db981776ca23]
stable/6.1: [a0f621f34e8ef6aac144c3eab0bc5df637aea5de]
stable/6.12: [d9830d52784d2abc4215917f769a82687af3916c]
stable/6.18: [36c63bc0228e3e7f4e94a7e134418e5f449e547d]
stable/6.6: [92514d1e22dd338df7b2ab73c64ae8b0a967efea]
stable/7.3: [18992343da2aa061667d6d977419b0522f4d4a7c]

CVE-2026-146280: selinux: recheck backing files on remap_file_pages()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146280

Introduced by commit 82544d3 ("selinux: fix overlayfs mmap() and
mprotect() access checks") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [e4c92daf5c50a040912f15ca47698f165bd85b5c]
stable/6.12: [51415a353725a47081e01ba7a2e45ce47591bde3]
stable/6.18: [2f303b5c090782b666c69c401c594bc0c3056450]
stable/6.6: [49ba0b1b5d0460dd353cfc61dcfeac5351829f23]
stable/7.3: [103dadeedd27a10c80104b68470aee25fdcbcfcb]

CVE-2026-146281: selinux: read the inode SID once in selinux_inode_permission()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146281

Introduced by commit 5d7ddc5 ("selinux: reduce path walk overhead") in
v6.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8dfe78633ca298f3917c927019fbdd0d6381d431]
stable/6.18: [292438b0e92aab2ad701f9f9d28486332bf036bf]
stable/7.3: [6bd19b2afeafb4bf2f655c1e922aded11d0b5bed]

CVE-2026-146282: selinux: prevent stale AVC insertions after policy changes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146282

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [de870d5d7396362b521d790cf4c0c70ba4c43d08]
stable/6.12: [1579a8e2fb79531824f378b36fe48ebc551ff566]
stable/6.18: [25c1ca537d7baaec72976f71cd3000b357cd35d5]
stable/6.6: [fa9ebafe0b4c3ad365f695d318e601971466d128]
stable/7.3: [f8faa86e547e5370b759c8b28493f36ae542b924]

CVE-2026-146283: selinux: do not cache permissive grants after
enabling enforcing mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146283

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d688f79f6753346ec04e2f2c5583e11a72f27d9]
stable/6.12: [9e17ee2e6cc040b41553ccf79a0a80fe4162c600]
stable/6.18: [8a3466193fea39b759aeede3ff47ef1939faa0fe]
stable/6.6: [fc289424674fc9d6d3736b412c8656df8f9617d8]
stable/7.3: [7c15d1607e459274d0347e48922120614f142a88]

CVE-2026-146284: mptcp: wake up blocked senders when no sf left

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146284

Introduced by commit 27e5ccc ("mptcp: fix dangling connection
hang-up") in v6.6-rc3.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [9b69b178aa4a78e7ef4f14e3624fbf7d1ebed2bc]
stable/6.12: [305827d15e56be77d525cc339829d1181ac81fc0]
stable/6.18: [b4772b4e58f14afc4773a86a1d64f649b711ba19]
stable/6.6: [e196467dd90521b41c24dc58d386f7d87543c8b5]
stable/7.3: [275e48ea847114e82b7ec9d65ae2226c39131a6f]

CVE-2026-146285: mptcp: reclaim forward memory after coalescing skbs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146285

Introduced by commit 9db5b3c ("mptcp: borrow forward memory from
subflow") in v6.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [b59b9d8d190a5cc36495071d774657e6e33238ad]
stable/6.18: [f66e0822dbf347ae5801cbc01b73200230ce97cf]
stable/7.3: [a3d758b6791d1cb4d955fb7ac814860831d42b30]

CVE-2026-146286: mptcp: don't charge the backlog twice at accept()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146286

Introduced by commit 6228efe ("mptcp: leverage the backlog for RX
packet processing") in v6.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [29062f1e5fc65f6f73bebc759dd62d313ef1f3cf]
stable/7.3: [ac49ac8c1114e4a06ff8de7d9ce4c44c93e2fe4b]

CVE-2026-146287: mptcp: don't charge a shared page twice at accept()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146287

Introduced by commit 9db5b3c ("mptcp: borrow forward memory from
subflow") in v6.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [224b448247370fd0c58401d3bd758d1cb9702be0]
stable/7.3: [dd4e312c6eff458b995e469e804fcff0273bdded]

CVE-2026-146288: mptcp: count orphans as TCP does

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146288

Introduced by commit e16163b ("mptcp: refactor shutdown and close") in
v5.11-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8d0127f2d6f4e1e9c72649e76bde3953516bb163]
stable/6.18: [268d209749faeaddd6dc8223a837d70f777ebe38]
stable/7.3: [31771436ca783b6da136f21fa38dd97027ec8126]

CVE-2026-146289: mptcp: limit an orphan probing a zero window

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146289

Introduced by commit e16163b ("mptcp: refactor shutdown and close") in
v5.11-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d3e282cfc3542f17a6e5dc1726a3ceca358a90e]
stable/6.18: [b3d69f39eef383dcb7c2a9998dd6432767bf7a51]
stable/7.3: [151a4ec1475fe4b54d2ac3aa8178ec44cc951c40]

CVE-2026-146290: pmdomain: rockchip: Roll back power-on when leaving idle fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146290

Introduced by commit 6b2690d ("pmdomain: rockchip: fix
rockchip_pd_power error handling") in v6.15-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [faa6cd23f6269990b09ec63849239aae5cdb238b]
stable/6.18: [d9d4092a9984f528fa003145f1283e68d8da1d87]
stable/7.3: [6d5eda53d26d5714ae49953ac1a99ca2a03c2118]

CVE-2026-146291: pmdomain: imx8m-blk-ctrl: Remove the power notifier
on probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146291

Introduced by commit 9cb6d1b ("soc: imx: imx8m-blk-ctrl: Scan subnodes
and bind drivers to them") in v6.4-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4ea9ccc93ed7c3e220541a668da49d2d3c4c9a04]
stable/6.12: [9468ddbb117217a66b9bc63325e123bf3f8daefc]
stable/6.18: [4cec4c77114b5b4b68853da4b183b15ec882a074]
stable/6.6: [95d45d1436f39781dcf797322bbac604cebe7495]
stable/7.3: [8e0091f0ca013ec027a321d6727023587e3abad6]

CVE-2026-146292: pmdomain: core: clear states after freeing them

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146292

Introduced by commit 9d976d6 ("cpuidle: Factor-out power domain
related code from PSCI domain driver") in v5.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [831f98ccaebdb71649519eea75094f16a633fc89]
stable/6.12: [b3ac665e3bef392ee49e18a8e197baba8b08abac]
stable/6.18: [6f290fa558fb6aef0a4ee1ef52889f69065bff94]
stable/7.3: [2d0540761878365e599d43178118bd9a7b1773b3]

CVE-2026-146293: pmdomain: core: Wait for device link removals before
dropping genpd->dev

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146293

Introduced by commit 18a3a51 ("pmdomain: core: Add the genpd->dev to
the genpd provider bus") in v6.17-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e279833a5362089b65aa512299782fccfc66e1ea]
stable/6.18: [f4191d4b022c8d0acaf061ed2005cacf7ae17b7e]
stable/7.3: [5dd81b4cdc513860086d7c3bf5f9875595d812ff]

CVE-2026-146294: perf/core: Fix UAF from remove_on_exec with perf_event_open()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146294

Introduced by commit 2e498d0 ("perf: Add support for event removal on
exec") in v5.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4aa81df6bb45e9cf693c86849fe90d4e3dd85bbc]
stable/6.1: [6bb92dc955fa1e9760ad9bf45dedb1b3507c7309]
stable/6.12: [11c77d21cc5b1822ab70b40f0a88535364141541]
stable/6.18: [e2b8a820b348c14217336864aaa0d8c8d9c65ae6]
stable/6.6: [1d1b70c1c98dae855ad89e15c5efa44e7cf16a1b]
stable/7.3: [5f09e15d3e4d2fd6d3452cd99b67867ccbd7a238]

CVE-2026-146295: perf/core: Fix perf_sample_data reuse across software events

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146295

Introduced by commit bb447c2 ("perf/core: Set data->sample_flags in
perf_prepare_sample()") in v6.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b57e800b6e70a0957642ab2bf1db3e176ac229b5]
stable/6.12: [d613a1f05288b5323458e4eacd6e4fb8db7429fd]
stable/6.18: [c8d612458cb3b820476004ba81f3fd3a9b37f0e3]
stable/6.6: [a73f5c2fe4409ed8714fbebb156f2f2713c4926d]
stable/7.3: [5657f24f5bdaa0418c160ed598dd3b3084c7cb48]

CVE-2026-146296: perf/core: Fix perf_pmu_register() sysfs race

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146296

According to the .vulnerable file, this bug was introduced by commit
62b8563 in v3.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dd1e556d9a5aef3e731fbe31ae43d9b4eaf05c1b]
stable/6.12: [00d8020312c2568bd94abad188fa0c54ad00c292]
stable/6.18: [c17d8f4e238083e9474dbf146a196b8d29437001]
stable/7.3: [bf28c7204522f188441568e2e6d4d795281d459a]

CVE-2026-146297: perf/core: Drop css refcount on
perf_cgroup_ensure_storage() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146297

Introduced by commit c2283c9 ("perf/cgroup: Grow per perf_cpu_context
heap storage") in v5.7-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5637dd68129a35e0935eda7e7989a86e6d17ff52]
stable/6.12: [c06544fdf37ec63f83a1d6c356b51d521fd6429d]
stable/6.18: [563ee2a51123f36898fa4fc608bdb7cc0228054d]
stable/7.3: [afba2fa16f2d2c383674ec704f80517a04185988]

CVE-2026-146298: perf/core: Don't let BPF programs read an
uninitialized sample address

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146298

Introduced by commit 7b08463 ("perf: Use sample_flags for addr") in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c9ef606bc68a7bbbaa5fc9cef968a5226c12a283]
stable/6.12: [9052cf538465e4888078215a5f3f56f5b1392b59]
stable/6.18: [11a2f6b60bf638cecabfe05c147f1929cb2925a4]
stable/6.6: [653276ed9bab98324a9d5045ba5122a098844d46]
stable/7.3: [5bd72b934f4cfec17f3274d9d44d488dd75013fd]

CVE-2026-146299: perf/core: Check perf_allow_kernel() in
PERF_EVENT_IOC_SET_FILTER

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146299

According to the .vulnerable file, this bug was introduced by commit
e6745a4 in v6.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [037a68742191108e996c6138051032c0182a10b4]
stable/6.12: [ef2ad78249689b78a1eb49027f3135f6852ccb7b]
stable/6.18: [7340fecdc5a56e1e4f7988fa3aa0685404cf9656]
stable/7.3: [38062e788f0aa9ee25bd776dee26d81fc39ff69f]

CVE-2026-146300: perf/core: Cancel hrtimer on perf_pmu_unregister()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146300

Introduced by commit 9e63020 ("perf: Use hrtimers for event
multiplexing") in v3.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [35fbc5a85891b2550425c7365ee3e011b505760b]
stable/6.12: [8a968f5bbe60740031e6d04c5787c6c9f1709457]
stable/6.18: [74836d3bea1ffd03468f19d7922f04ba1021aa49]
stable/7.3: [732014c9a8fa3e1831a223aafd6e9486984312dc]

CVE-2026-146301: misc: fastrpc: fix NULL rpdev dereference when
session alloc fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146301

Introduced by commit 7c11df4 ("misc: fastrpc: Fix device_open when no
session is available") in v5.1-rc1.
Introduced by commit 4624840 ("misc: fastrpc: reject new invocations
during device removal") in v6.4-rc5.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [85f055e32e9fdb2059a281d2898666c442f839b7]
stable/6.12: [e35769c1ccf131dee4eea4e889a2fa9bf8636256]
stable/6.18: [bebb67eab21de9cbd853e3af4bc44c434952f7fc]
stable/6.6: [4e82b7925109fdbe42108811179a88ed8ce4a1d3]
stable/7.3: [94796087917274c644fa584c8ea4a52074518ea8]

CVE-2026-146302: misc: fastrpc: drop the DSP-response reference on
channel removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146302

Introduced by commit c68cfb7 ("misc: fastrpc: Add support for context
Invoke method") in v5.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5cb8f2410bee3fe47bb152d0878cfce0ed716930]
stable/6.1: [b37265996839a95fca9787bb10640838317ef48e]
stable/6.12: [c82b4224a7840e506605f08dd598e68a1a632024]
stable/6.18: [6333d8f3cae5a0ea83ec8e79e1bbbe45f1a85433]
stable/6.6: [598608fc0be91a334e3edf457625d083157a2b8d]
stable/7.3: [b67b0d6dc925a07a0c927fb6d294d0a317292db3]

CVE-2026-146303: misc: fastrpc: avoid duplicate DMA mappings in
fastrpc_create_maps()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146303

Introduced by commit 10df039 ("misc: fastrpc: Skip reference for DMA
handles") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [f116b7202308edfe857ce95e9de5f806fbb6448e]
stable/6.18: [74f6b5d3dfdfe1924a892827b8e7413428c9de5d]
stable/7.3: [2c63a72be4d33b806288947c514d41516626a7c3]

CVE-2026-146304: wifi: nxpwifi: validate tid in the RX reorder-table lookup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146304

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50c68a1b51426e00c6b27cb2361947708287f85a]
stable/7.3: [04ce15fe9d4bc261009408c2139955fd6518eb27]

CVE-2026-146305: wifi: nxpwifi: validate TID in ADDBA and DELBA
command responses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146305

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7433b6cc9afcd26fb2211a837f977770efdf9033]
stable/7.3: [4f16fb6b01620c9e7f04f01643dbfc483ba13662]

CVE-2026-146306: wifi: nxpwifi: validate ext_scan buf_size against
event buffer length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146306

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [16c49b85ee7ac5f63eb4c2ae99d30a66774042d6]
stable/7.3: [79b7654e39b4ab871f60de3b8fea543d36f42801]

CVE-2026-146307: wifi: nxpwifi: validate command response size against
buffer length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146307

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e6af8fff2c954ea19f49fefc8b016489716a9ef3]
stable/7.3: [e41728c9be375487dbe72297249910a70201b480]

CVE-2026-146308: wifi: nxpwifi: own beacon data used by channel switch work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146308

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46892358549e8805987a1c05c97ad209c1a8e0fa]
stable/7.3: [8d8744ad2a67d0fae5ea825bc001f6a74dc314bd]

CVE-2026-146309: wifi: nxpwifi: cancel channel switch work on teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146309

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4fc2a562f9b0ecdb027ed8a7f5a0bd8932b34a03]
stable/7.3: [d0264c0c01f48e847cb5c83003b85ce1767ea33d]

CVE-2026-146310: wifi: nxpwifi: bound the pairwise-cipher OUI walk to
the IE length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146310

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [96b20f09d6545a16c5bdbf6b42d5628f55c7fbcb]
stable/7.3: [f6d742916d3209ec101bcb1aed069dc93a8bc50d]

CVE-2026-146311: wifi: nl80211: reject ADD_LINK for an already valid link ID

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146311

Introduced by commit 7b0a0e3 ("wifi: cfg80211: do some rework towards
MLO link APIs") in v6.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c534437362a4e744ab1e79d91c024996ecfec381]
stable/6.1: [561bb0428603dec91092a1442f5dbdfb73681245]
stable/6.12: [6fac864b74ada2c3b57c6bb0a0d4228fa91b3d8c]
stable/6.18: [742a5d457a25ddb8cd336adb8f651e258b69586e]
stable/6.6: [96f7cb1850b567b98d6165782710532bb9a49099]
stable/7.3: [3f1cad01f94863dd4d998509afbbaf952e5b0f6f]

CVE-2026-146312: wifi: mac80211: handle failure to re-add interface on
address change

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146312

Introduced by commit 3c06e91 ("wifi: mac80211: Support
POWERED_ADDR_CHANGE feature") in v6.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce5d626e5dbd7bce8cf817d68c2213fee894bf71]
stable/6.1: [2af227593ed68451efc965701c23ef09fafc1bc0]
stable/6.12: [4692c2b9fdc03a98b3ce1e15a5660a550180a654]
stable/6.18: [3211c7ffbc9bd6b27adade4a6c3e37473ba51081]
stable/6.6: [7e4678af3b353c611d5396739f75fa2a629127e3]
stable/7.3: [f0eca516b3a8f1fcb2ae2f2a670626098bc1f4eb]

CVE-2026-146313: wifi: cfg80211: don't parse the SNAP header of a
too-short A-MSDU subframe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146313

Introduced by commit eaf85ca ("wireless: add
ieee80211_amsdu_to_8023s") in v2.6.34-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ae7fe607a117e3c3c6e30e485b8c0c026519458]
stable/6.1: [551189e1b47b3dc25171fe97622eb4040c1c8edf]
stable/6.12: [c3bb62b038d8ab4131f4db137eaf828547cfcab8]
stable/6.18: [96760b4230671231729cf0eb012f7b7be0d2a5b7]
stable/6.6: [8b295e2eb0542676eb3c00da67a648a148fe21b1]
stable/7.3: [ffab90a44c11b5445cf02ac46eae0286dd77a33a]

CVE-2026-146314: wifi: cfg80211: initialize BSS nodes after failed rehash

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146314

Introduced by commit 7f12e26 ("wifi: cfg80211: make hash table
duplicates more survivable") in v6.11-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [d27d35947de7e2fd5e05f2d6ff69f95f3b333115]
stable/6.1: [5bf8b2c14984cc0a2b457d6b9dc74f62c8764cba]
stable/6.12: [f90e8d31233640a09a99489b0863dbd5bf11e7b4]
stable/6.18: [9735cfd2fc500e43d6da8c7f944ec9df3c5ca5e8]
stable/6.6: [d49aca95876c302c0f377c6dc45802ff92e083da]
stable/7.3: [b8478925a4d94c0ae43c46c3f3d34641a5676d60]

CVE-2026-146315: wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146315

Introduced by commit 8f13c87 ("brcmfmac: Split brcmf_sdiod_buffrw
function up.") in v4.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f935e48bd9a6006dca4d755459dc428e14d5ee86]
stable/6.1: [80aa6a41c7f38b475671a7ee106b87a799b406ea]
stable/6.12: [15170a06578a3381c6e15a9f43a0f465848334ef]
stable/6.18: [c4c28dbf368ecc298c3c05f621e86444f4b4c29f]
stable/6.6: [b2ff74262ea9eb7900157003258a91dfb574443e]
stable/7.3: [358e6351be9c952874f355220c9c5ff0af46cc8b]

CVE-2026-146316: watchdog: dw_wdt: Stop ping worker on system suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146316

Introduced by commit f29a72c ("watchdog: dw_wdt: Convert to use
watchdog infrastructure") in v4.6-rc1.
Introduced by commit 1bfe888 ("watchdog: dw_wdt: add stop watchdog
operation") in v4.16-rc1.
Introduced by commit 7985dce ("watchdog: dw_wdt: manage reset line
during system suspend/resume") in v7.4-rc7.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18 stable/7.3

Fixed status
mainline: [050604ae00f10fe8baf633ea403c6a0b94ff5f50]
stable/6.12: [2c075ba4d35a1c31b54f0cbacf2ff4b6cbc4be1b]
stable/6.18: [d67be2630bc6e9ddd1ba0e15993588966152f2a6]
stable/6.6: [52957e8530591e5e7bb55f9abe8c41d1deabd66d]
stable/7.3: [ba58f4433225767a434a9587b78f9c225d3ad453]

CVE-2026-146317: watchdog: aspeed: bound the pretimeout before scaling it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146317

Introduced by commit efa859f ("watchdog: Add Aspeed watchdog driver")
in v4.8-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62d7bde5363b4b7c0b4a1284662e3a4324c453f6]
stable/6.12: [d1445ae90f6236d199265bcad62d528b6207dbdc]
stable/6.18: [644a8c2219c40e59fcc8d3c62e5c8fb269a6e85b]
stable/6.6: [fc1ad42c464bc72637830d9109f5d6cfd8a85577]
stable/7.3: [5079842dce3c1be96d5f8533f55c30f7cdada1ac]

CVE-2026-146318: virtiofs: fix potential unmount or device removal
hang due to stuck FORGETs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146318

Introduced by commit a62a8ef ("virtio-fs: add virtiofs filesystem") in v5.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [74dc246d03885123395dd253c27841b5be10d09d]
stable/6.1: [40c895aaba3bacda542bf0c1c512644a7ff8d68b]
stable/6.12: [8ac41a0176ce6d0a5fc6b8ab068656fc2405c73b]
stable/6.18: [f199811f63018127855b48e44f26400961722adf]
stable/6.6: [901992cb13997a179b5b898cea5b1622c7970a03]
stable/7.3: [a85a69c4dd1383b145e602b71b6e2a4eb17ea199]

CVE-2026-146319: virtiofs: fix lost wakeup on a full virtqueue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146319

Introduced by commit 106e4df ("virtio-fs: improved request latencies
when Virtio queue is full") in v6.11-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fc4ad17583311d0d2ff2941790724813a83e75c6]
stable/6.18: [3a49909fa7f106c7a566213f5c1066802b31c143]
stable/7.3: [5c4758685b3909e43142a82eaa899222e9839025]

CVE-2026-146320: parisc: unwind: Stop at interruptions from user space

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146320

Introduced by commit 05dc16d ("[PARISC] unwinder improvements") in v2.6.22-rc6.
Introduced by commit c8921d7 ("parisc: Fix and improve kernel stack
unwinding") in v4.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [73806deb4cb1e8eb777fc67f99454610056d7c17]
stable/6.1: [0bff8fbe910fd6761a50f968337b82337e9de4d3]
stable/6.12: [3d51d410833e3d11a60b5dbf9114347fe50dbbb7]
stable/6.18: [df0813214c8dc4186171d2c79dac5124d3b7435c]
stable/6.6: [e7e352487a78651f37cd109a62a74b6e4fefb7da]
stable/7.3: [fb850357fa5e40c8a7bb90db53dc713346c41ff1]

CVE-2026-146321: parisc: uaccess: Avoid double evaluation of ptr in __get_user()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146321

Introduced by commit 89f686a ("parisc: Revise __get_user() to probe
user read access") in v6.17-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [f2bec61d798b56168af6d1ffdeec6eee7abcf181]
stable/6.1: [43076685a9d4f776aec0f0bd8ba0bf2e0baab6e3]
stable/6.12: [6eaa35e18af00c28b5d2b060123a033ce21f76dd]
stable/6.18: [06bead0cf4c71fd47fade1375af951ce078e62fa]
stable/6.6: [1c74921d34a6355dbafce45df009bcd00e467bd4]
stable/7.3: [8520c74f74d9f95f98b8ba522fe0c0f45f63f37d]

CVE-2026-146322: nvmem: layouts: onie-tlv: check both field header and
value bounds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146322

Introduced by commit d3c0d12 ("nvmem: layouts: onie-tlv: Add new
layout driver") in v6.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ebb9064ed8d9532e0f47d2799e6b89c7f2874d7]
stable/6.12: [1a06f5d57893c2706742636e783874763a162b9c]
stable/6.18: [2b8ef1dfb5fa09ff9b7f0d922b557dd3e75d3717]
stable/6.6: [4c77dfae124917b3d0f624a56050256284b12a7e]
stable/7.3: [a6d75dd6063dff34d9a3624c9ecda16e80a55823]

CVE-2026-146323: nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146323

Introduced by commit 096030e ("nvmem: sprd: Add Spreadtrum SoCs eFuse
support") in v5.5-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d30099b8b784aa9c4b6505317ebd0c45c0bf57a]
stable/6.1: [4c2d2835ea1f946366a23a87f283a0bf109eaa17]
stable/6.12: [a9fccc7011fd249b5b52ad9c528ff163323bfbfb]
stable/6.18: [bfd048fee5efef33faf5e0fd5e6ffcddab699348]
stable/6.6: [f88d0697a621d3ab12514989efdcfb5e567824b6]
stable/7.3: [d9898bc1bb8b4c5c10ca5b7003643e33f2d63009]

CVE-2026-146324: nvme: limit Write Zeroes to 65536 logical blocks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146324

Introduced by commit b94e8cd ("nvme: fix Write Zeroes limitations") in
v5.12-rc4.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [49a768272ae1445714efc6ab2b23f9de1398d61e]
stable/6.18: [cd3b093591ca4f3f88e6b3831e36c68e8b8c6514]
stable/7.3: [147e82194a8d9687a5e825b78ade2cb8879a666d]

CVE-2026-146325: nvme: bound the reservation report retry loop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146325

Introduced by commit 28c97ba ("nvme: Add pr_ops read_reservation
support") in v6.5-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e02b31c13e4e19e41daee4920f427b3800b7f28d]
stable/6.12: [0e4a03256fa381bda5df79ba52fba271147dffc5]
stable/6.18: [990d125f3d6b828d92ee026444d6d588ac79695c]
stable/6.6: [8040f1a9e15e97576e5dddc663b78e82b66efb01]
stable/7.3: [db524f4081b8321b2fc9bede7449732327ec466e]

CVE-2026-146326: nvme-tcp: avoid overflow in the R2T length check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146326

Introduced by commit 3f2304f ("nvme-tcp: add NVMe over TCP host
driver") in v5.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [08be423d20e892e2606172cf69015d34ac170786]
stable/6.1: [68b74e1a5094beeb1cdb12cfcdf41e61ec43fc29]
stable/6.12: [b318eac2b68c3706e6634b6d11e36461d01e299a]
stable/6.18: [d5e25831de78dcfb32c002d85ed3374855479d36]
stable/6.6: [24a4b8425302cd39fce9e30046c376b261ea5f78]
stable/7.3: [cf5e023267988b3b0a1332081109b9315f0923b2]

CVE-2026-146327: nvme-multipath: delete the ANATT timer after draining ana_work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146327

Introduced by commit 0d0b660 ("nvme: add ANA support") in v4.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [083775310ce4fa21fa80f82b852f85de05f30329]
stable/6.18: [63b6eb4810ba60249c83f4622716bae203d2640b]
stable/7.3: [e94fe4e097ed27d7b11a40153de15772f7af4def]

CVE-2026-146328: nvme-fcloop: initialize port structures before publishing them

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146328

Introduced by commit 38803fc ("nvme-fcloop: fix deallocation of
working context") in v5.7-rc1.
Introduced by commit 437c0b8 ("nvme-fcloop: add target to host LS
request support") in v5.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d2590da0412eef1b0d625651303bfbc117d06a3c]
stable/6.18: [368411fe173841bfcef4eebbabece63bad4db8c1]
stable/7.3: [e1ffc1ddf52f4cf51d92d054494905051eb0c903]

CVE-2026-146329: nvme-fc: initialize I/O queues added during reconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146329

Introduced by commit 3e493c0 ("nvme-fc: fix nulling of queue data on
reconnect") in v4.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aa8eb1b3cd6fa85e0c3558f9588070f807c6d14d]
stable/6.1: [75601e7153944ab19224d2a8c313af9bac5d13d3]
stable/6.12: [5568a7fba74546cb8d654b21d7d96472dd14b8b6]
stable/6.18: [4114618cfb7832cb4aa9014095d0b5da7516f533]
stable/6.6: [3680b7e1d8ee6dade1136f064731656eeb25bcb7]
stable/7.3: [75454c1a257801e9f1301088152d802da2d6ac53]

CVE-2026-146330: nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146330

Introduced by commit b71cbcf ("nvme-fc: don't hold rport lock when
putting ctrl") in v6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [02b9aa085f50f0a97d3e52a45a2eea86fbb79be2]
stable/6.1: [afad2704354ac23d518c73fb1d9b1ced65df5d57]
stable/6.12: [dc3c0c7b35631959656a9d1b408a5c2a6dbb75a0]
stable/6.18: [2d712b9bfd7a56b914f57516dfe570e38b923cae]
stable/6.6: [cbee5ba566213b0eb5b0f3e7c01171540316d747]
stable/7.3: [3b8e3e58b6b190f9b9c410cded9d7eceb66a100e]

CVE-2026-146331: mmc: sh_mmcif: unmap DMA buffers only after the
transfer has stopped

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146331

Introduced by commit eae3098 ("mmc: sh_mmcif: Terminate DMA
transactions when detecting timeout or error") in v3.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [702e559583c042e660ca161ed6ce4fc7b668e826]
stable/6.1: [ce771ab378df727923642ea5d707c742a2efb890]
stable/6.12: [6248a8dc09137cb1153184f500df8face9c5157c]
stable/6.18: [8307301b657968f3707dd4c40b98f5471b659600]
stable/6.6: [4e56a068d16db13f28803e3e020e87c95c1df509]
stable/7.3: [cdcf419d8b5c4dd6694463966705a44ef9726459]

CVE-2026-146332: mmc: mmci: do not count a data CRC error as a complete transfer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146332

Introduced by commit b79220b ("mmc: mmci: add variant property to not
read datacnt") in v4.20-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f904000c6cd503a7c81c6424dd6bbcccc4043bee]
stable/6.1: [596eb3cf81babe9abdb2c1485c3e1a9deaf30b03]
stable/6.12: [e4da2094d1597ddbdf6bd1c2e2259b09de423b7c]
stable/6.18: [0ad09c952667f8c2351c5bec138e0d54ece7efd1]
stable/6.6: [d88684106bbea1e69b7338a09ae61887b347d4c3]
stable/7.3: [f1fec68cb83015b155e4af4d3917775794b3039c]

CVE-2026-146333: mmc: core: use GFP_NOIO for SD cache flush buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146333

Introduced by commit 130206a ("mmc: core: Add support for cache ctrl
for SD cards") in v5.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6e5942759482e446b67f3ee4fd20e9e271d0d31]
stable/6.1: [0758af6e92fd30e041757a12185d239c6de755bd]
stable/6.12: [d8c1b920704e8ada1761b214c8b549e20b07617d]
stable/6.18: [76b5f33ec9eef92c4f239291eb7d78ba8fdd53b8]
stable/6.6: [3c087239fff68629af964181da8bb84530179a70]
stable/7.3: [b54f6445f67ab9398fc82679fdaa85c66c4fb7d5]

CVE-2026-146334: mmc: core: Mark the end of a truncated scatterlist

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146334

Introduced by commit 6a79e39 ("mmc_block: ensure all sectors that do
not have errors are read") in v2.6.29-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4951075e3e0e94ec928f8bd71587840c8c5f806]
stable/6.1: [257fa278733ec3679c9eae65b3aed44d6aada9c8]
stable/6.12: [08c0796f9b0e53b142dc07718087b022d2d453cd]
stable/6.18: [663724fad8f6123b312e8ba3bf2b27cf6ca685ef]
stable/6.6: [aef02917c8dc969395245f6e294aa0a6aefd2cd6]
stable/7.3: [99dfba0bb53e955853afb146820eeca38057def9]

CVE-2026-146335: mmc: dw_mmc: drain bh_work on host removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146335

Introduced by commit f95f385 ("mmc: dw_mmc: Add Synopsys DesignWare
mmc host driver") in v2.6.38-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5c9c3f4797759316396958b3b040334fe17766e7]
stable/6.12: [f23151f2eaab1e1b38fb733b9687bff5b0c21890]
stable/6.18: [2d699c38a289165b2ecb803ddb25fa2ba26665cb]
stable/7.3: [093336ed675e50197e46146e8397021d1e12a2ed]

CVE-2026-146336: memstick: ms_block: don't erase the old block of an
unmapped LBA

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146336

Introduced by commit 0ab3049 ("memstick: add support for legacy
memorysticks") in v3.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a4b78fd9dd7aea9fe5a4e471de883b81563fc3f8]
stable/6.1: [67bc7e1ebb4c7c362e135bbf10edfe1ccb0f99a6]
stable/6.12: [036a0be706251ec3c6460f53bf79ed28af26d93c]
stable/6.18: [6acaba380530e118ead695ab9b1ada0019775a0b]
stable/6.6: [7bd450521dc3a6e9aa1cdcfe3aa128fc9564512a]
stable/7.3: [a73aa0a1e3b7ce35ac1a70b0265c3fbd156f4c3d]

CVE-2026-146337: memstick: ms_block: Fix potential block buffer leak

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146337

Introduced by commit 0ab3049 ("memstick: add support for legacy
memorysticks") in v3.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5f68338613a7f1ec92abbc2f87df1b8bac46d564]
stable/6.1: [4c5660979cbfdd54cb9fa6c6e6d006cfdeb2093a]
stable/6.12: [ee4c008d3d148a824bba488d486c6ab871b711de]
stable/6.18: [464b208a4bb90dfa9204c960028f512a9640a5d0]
stable/6.6: [17a0d9d6281966a4c547e44f2d1cedced9bd0dee]
stable/7.3: [6968925913343b4fa7d4de73e756184faaf539b8]

CVE-2026-146338: memstick: ms_block: fix double free in
msb_ftl_initialize() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146338

Introduced by commit 0ab3049 ("memstick: add support for legacy
memorysticks") in v3.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [28c026de19715af0cb170e067277bbfbd4e56c3e]
stable/6.1: [1637047957e9490af246a8be2a07daad7d838f05]
stable/6.12: [12be3b91baf6fb42a078ff529facaaa8902716dd]
stable/6.18: [d581531caa0e9ddda52371f13ce221fc3c4a3379]
stable/6.6: [f66c86daf49d1463ebfc8808597bb0118d1af14a]
stable/7.3: [c2e8522a32fd81b4f2743b57d72f27b2b83c55b3]

CVE-2026-146339: memstick: mspro_block: wait for running dispatches in
mspro_block_stop()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146339

Introduced by commit d0be122 ("mspro_block: convert to blk-mq") in v5.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b2500658fed1be1b79bee3a819164e5f05ae3e26]
stable/6.12: [9b92bafdcdb5b6661cd701508a7d464ad713aae7]
stable/6.18: [2b2932df3f8e7dcc5f07563d93562036d7ec2972]
stable/6.6: [82a4c99546ad5c4d8cd24e9c9b76008c938e81f6]
stable/7.3: [9e1facd658066e9b3bb4f2176eeb67aa93fac7ee]

CVE-2026-146340: memstick: mspro_block: don't hand a finished request
back to the host

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146340

Introduced by commit d0be122 ("mspro_block: convert to blk-mq") in v5.0-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e9003c64510d41ffd1cd4ae1bae11648571587c1]
stable/6.1: [252de7c884408e500e14a628f3ad0df5704ebbe4]
stable/6.12: [09a84430061d5f4cd546de77913ba2881926529a]
stable/6.18: [60eccabe90ec6e43b80ce0a7687f94dbb7dd3552]
stable/6.6: [fbdc2a1561132a2324abad5f1f8778081eaed5e2]
stable/7.3: [1f05a79118b93d601bce2e54608f61f4d234f41b]

CVE-2026-146341: media: intel/ipu6: serialize vma_list accesses in the DMA ops

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146341

Introduced by commit 9163d83 ("media: intel/ipu6: add IPU6 DMA mapping
API and MMU table") in v6.10-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [870d766e75582759e2cb3d214a4c39aad4b031ea]
stable/6.12: [8961d5d2685c8728bdceeb919a324379603f50f1]
stable/6.18: [f61fac1e87bba0f089d0a494fd155916f3f983fa]
stable/7.3: [e7afe5eb378419beab412e30ad8d9b163032cb48]

CVE-2026-146342: media: intel/ipu6: move busy check to
ipu6_isys_vidioc_s_fmt_vid_cap()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146342

Introduced by commit 3c1dfb5 ("media: intel/ipu6: input system video
nodes and buffer queues") in v6.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06ace3d487f622b41f80026414c71c1a3d837afc]
stable/6.12: [37dde99e229c0fcaacbc406e9cc13a057744bb00]
stable/6.18: [494803a13a52e02ed8df87d41b2257bad924a3ae]
stable/7.3: [361c975dcc65cd81106136704881e3647dc2fd9e]

CVE-2026-146343: media: videobuf2: publish buffers in bufs_bitmap
under mmap_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146343

Introduced by commit a286b08 ("media: core: Add bitmap manage bufs
array entries") in v6.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [11f186f4d3138575ed0a1a4bf9a4974b92fbef1a]
stable/6.12: [a91d60d1dd521b905130b7d9a1cc1c2a581c02d3]
stable/6.18: [7bfb037c6e65ba090e90418890784ad7a2c8fd92]
stable/7.3: [912164ca7927eb09a72da0919078c0770f67cb3a]

CVE-2026-146344: media: amd: isp4: fix self-deadlock in
isp4sd_start_stream() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146344

Introduced by commit 4e5e7a7 ("media: platform: amd: isp4 subdev and
firmware loading handling added") in v7.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [77b61b23d71479769014bd05f6ead45604d4d7fc]
stable/7.3: [98b13e638e137b38db0767f152752e8044d9ec99]

CVE-2026-146345: KEYS: Reject keyring creation with overridden credentials

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146345

Introduced by commit 3b11a1d ("CRED: Differentiate objective and
effective subjective credentials on a task") in v2.6.29-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd7e96c6c90bb18c9b23f2bbfbbde4d89ac6d88a]
stable/6.1: [ac28779a3e2c9779aec5649fab2e172b32da8046]
stable/6.12: [237cfa973afbfa902f5ec5ac3da97931f6daf260]
stable/6.18: [25282df31d4e091274b776187128635de893835a]
stable/6.6: [a6638f1de9b1cccd30321c6127cea5a8e1f2e41c]
stable/7.3: [c571b723b7d5c86252edcd45cf7c5dcdd8692bd1]

CVE-2026-146346: KEYS: Return user session keyring on lookup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146346

Introduced by commit d84f4f9 ("CRED: Inaugurate COW credentials") in
v2.6.29-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3ade1217e41d3006e87465174492b132bc044b77]
stable/6.1: [63b23e056914254f4f305dad96e8b403218d935b]
stable/6.12: [44821b6754d1d277112c20941c59dbc6f936008a]
stable/6.18: [20dd1d3355e3333ada950bae877dff4ea5f9d36a]
stable/6.6: [ae43dbe5683bf8cdc45fe315fae8e7e96723a41c]
stable/7.3: [e223a90e294196e21829185f1f58b7c8e931aed2]

CVE-2026-146347: KEYS: trusted: Wait for RCU callbacks before module unload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146347

Introduced by commit d00a1c7 ("keys: add new trusted key-type") in v2.6.38-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aa9e16503df947958b35b5d163d5ff28ac48c6ca]
stable/6.1: [782e7c9801f65e30a2ff3a66db26135673eb0742]
stable/6.12: [da265a4c0081000a1c4f72602db9cba7434595ef]
stable/6.18: [0ee7ce011b05d03fd4d0099183be2a5e44ac4204]
stable/6.6: [61eaf8d7b94637d0d556711ed5564f526e2b495b]
stable/7.3: [64ea49246b0d084035707a9885405e12f7a43257]

CVE-2026-146348: KEYS: encrypted: Wait for RCU callbacks before module unload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146348

Introduced by commit 7e70cb4 ("keys: add new key-type encrypted") in
v2.6.38-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [745776f37a149cbded01f22b0416d8e63e42302f]
stable/6.1: [55a70b0f631489d0a7554a1eab806a4c60040e64]
stable/6.12: [fd95fd9cceca0ae632b7279db8d980796daa05f2]
stable/6.18: [9008ce561ad5e50c6679f5761dd14faf61273f09]
stable/6.6: [bd0600145fd892956f12c861f1af86c5338a27ed]
stable/7.3: [149cd87b1708dfb85a8e02b9bb2cdf9ac09b2477]

CVE-2026-146349: KEYS: Protect key instantiation and rejection against
type removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146349

Introduced by commit 0c061b5 ("KEYS: Correctly destroy key payloads
when their keytype is removed") in v3.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3ffdba7de62c7493b7ea33982bf316092301cabd]
stable/6.1: [ed8512cce3611e2e24ae55731c11cb8f81205106]
stable/6.12: [7baaf947f32966c8b53013981ccb182d824be325]
stable/6.18: [eb2bf92e2daa3eb1465b56873704e6564be1fc99]
stable/6.6: [feb558df86e265bd8737a74b6f9b4dcd52fbca51]
stable/7.3: [c04e7d5c9918f44a7f1fc3470afa0cd5e3e5e393]

CVE-2026-146350: Input: xen-kbdfront - check info->ptr and info->kbd
before dereferencing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146350

Introduced by commit 3ef8a2e ("Input: xen-kbdfront - allow better
run-time configuration") in v4.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19ac3e9cc71193de1036320cb2f6daaeb2feb905]
stable/6.1: [0f304b56d4dac903b8a1d1798e83a8195fe5375e]
stable/6.12: [8848915ba6bd20452cd555a3819a7da56301c6e2]
stable/6.18: [fd876513d0396431075aa3ffa6cabf62b67b21bc]
stable/6.6: [181b06c6a662b0ef85e809895cf09ba7d90652c6]
stable/7.3: [d6c716b4921b9f13ebffc66f7f0e124129a0755b]

CVE-2026-146351: Input: xen-kbdfront - bound the backend-supplied keycode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146351

Introduced by commit 4ee36dc ("xen pvfb: Para-virtual framebuffer,
keyboard and pointer driver") in v2.6.26-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [141bafd1ff19e080676accff7ece4ca8e91017b6]
stable/6.1: [d9b4ef641c50d068d0a3ab6c60f42809d46dc1a4]
stable/6.12: [dcec7fea9cda7e800da98dabbcd3d47f6e766edf]
stable/6.18: [c4289773f0de37fa6e7772c51d3042079072e371]
stable/6.6: [9c47e5952bf75f485bd3378b9e5363991516f73f]
stable/7.3: [068c0a6379662143a5cee80f78faa055909829b7]

CVE-2026-146352: Input: synaptics-rmi4 - check for NULL drvdata in
rmi_set_attn_data()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146352

Introduced by commit b908d3c ("Input: synaptics-rmi4 - allow to add
attention data") in v4.10-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0ce50f9fd7b29ecc92f105c63c6f000d5cf7912f]
stable/6.1: [510079aac64ebb65dddb4d85eba4d27f3b2bece1]
stable/6.12: [d886834fe6d9b893b4a35083e297a11f286036a1]
stable/6.18: [fd10ba4fef7df48c49e81f5833dea8b8a61ee681]
stable/6.6: [b9d317228c4d10ff3ff6d5003593ec11c5c8e140]
stable/7.3: [c35e7ab0d5b96b0d71d7843dd938d793db81418a]

CVE-2026-146353: Input: stinger - zero-initialise driver state in
stinger_connect()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146353

Introduced by commit 17dd3f0 ("[PATCH] drivers/input/joystick: convert
to dynamic input_dev allocation") in v2.6.20.16.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5c49f10c44a50c6dca6ba28ca1141e85525ea1f9]
stable/6.18: [faa40472acb973e67bd0924a7c02fbc133ce73b9]
stable/7.3: [0111b9d11a99b30ec6981d2aa3d9854e6d55aa63]

CVE-2026-146354: Input: raydium_i2c_ts - validate report parameters

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146354

Introduced by commit 48a2b78 ("Input: add Raydium I2C touchscreen
driver") in v4.8-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [47d15cbc6b0d602f237108e415f15e57640fb7c7]
stable/6.12: [d48064c8458471c2e288df3f01a3937cb8a8be78]
stable/6.18: [4b240a0a14aa9cc6d712ee84b860f6973c96fea6]
stable/6.6: [24a91e91bab349818d26f966724c5d4ba4a5ea6e]
stable/7.3: [ece26d88d6b49e13c58dc7c55e7a85dde5543c65]

CVE-2026-146355: Input: matrix_keypad - only stop and start active
device across sleep

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146355

Introduced by commit bab7614 ("Input: add support for generic
GPIO-based matrix keypad") in v2.6.31-rc3.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [853cdc5a9518cf7db444dff499ffcb530fe99560]
stable/6.1: [064d950e910e9db1d5e921dca9658562e83c5b89]
stable/6.12: [a37667bbfb5a679575bd51d2e5556301c580a928]
stable/6.18: [61b0f3d1536935216541191cb5cd7f899e2cf741]
stable/6.6: [f5ac630bb0c3b9519a577084ad15f72ca4a7df17]
stable/7.3: [a06e7886aefc00215318d864cbd227772cd70823]

CVE-2026-146356: Input: cyapa - validate firmware image size in
cyapa_pip_check_fw()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146356

Introduced by commit 5812d30 ("Input: cyapa - add gen5 trackpad
firmware update support") in v4.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [084816d2c8c16e45ce208a5a245355912deff644]
stable/6.1: [9747fb31c6f538841863c648b5d0f3771dfd9260]
stable/6.12: [a148c82720a7439327ca60c3048964241c8f6b58]
stable/6.18: [20413afb1ca471c57c70532eeb1c27ac2ea651b9]
stable/6.6: [3bba8bb1af2f3f259c1d93b122fcf9c9f17dfc0f]
stable/7.3: [3507f3dd4ab1b82beed10c903b8dfe27d09b9fe6]

CVE-2026-146357: Input: applespi - disable touchpad registration work on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146357

Introduced by commit 038b1a0 ("Input: add Apple SPI keyboard and
trackpad driver") in v5.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22b19cf2f74af7e7135d2421b85c63b69bca3d3b]
stable/6.12: [a19770dade16e4a938fb2aae80b1af472cccfe37]
stable/6.18: [4dc9dc9fc450bcff7be989ed303057b125772947]
stable/7.3: [02ffe067b0597572f259bea26ef99d9e97c839bf]

CVE-2026-146358: i2c: riic: Wait for bus free after bus recovery

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146358

Introduced by commit ba9e1b5 ("i2c: riic: Implement bus recovery") in v6.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12

Fixed status
mainline: [6c99e618d6ee85ee833d9e91bd6d2507a4dd9bcd]
stable/6.18: [c693c0fd6930dd5995f1a456e03d2262efa509f2]
stable/7.3: [ea9a907e4a320a3c3cd21dc6a4f5c3993dbc5528]

CVE-2026-146359: i2c: qcom-geni: Clear dma_buf pointer after releasing
DMA buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146359

Introduced by commit 357ee88 ("i2c: qcom-geni: Store DMA mapping data
in geni_i2c_dev struct") in v5.12-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [fbfde1cf74356d8f400ca672c4930f475a9b3fc6]
stable/6.1: [15d16597f34d4abaa66ade511aa68704e1acd758]
stable/6.12: [d2a8c7fee8bfdc51942c6fc8f278bdf94b8701eb]
stable/6.18: [1861dcc52d89a5131ee920e61a8bc87580f6ebae]
stable/6.6: [97d01c7215d3bfc897e0a0fe101ac454885ff20c]
stable/7.3: [c9d605c80496c32ba6f7a19b8a12495b21b51bda]

CVE-2026-146360: i2c: octeon: Fix infinite loop in clock divisor calculation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146360

Introduced by commit 114c69f ("i2c: thunderx: Clock divisor logic
changes") in v6.10-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d6a4116629018cc42ea12f337236129cce5c54d]
stable/6.12: [0a7a77171f9472a2e56fd86b5aade228e234c534]
stable/6.18: [bc7d2b7059d0a5ee706a13090e973f587378e374]
stable/7.3: [eebb2e514da253ade9709722d513217e65646113]

CVE-2026-146361: i2c: imx-lpi2c: Clear rx_cmd_buf pointer after
freeing in lpi2c_imx_dma_xfer()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146361

Introduced by commit a09c8b3 ("i2c: imx-lpi2c: add eDMA mode support
for LPI2C") in v6.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d8c3597234f6feb88aa8c56de2f1d5988d08c5ee]
stable/6.18: [ec4f5758fae00cdbc13bbb8be21fc40ff45b4632]
stable/7.3: [1ef58e84fb88570567bb83a9a85ce84f2011c582]

CVE-2026-146362: i2c: cgbc: Propagate hardware errors when polling read status

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146362

Introduced by commit 6894f64 ("i2c: Congatec Board Controller i2c bus
driver") in v6.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [34a28b62732f62e33def8d056472b27e713be106]
stable/6.18: [f078bde46cf3fad9d9fb00a1fd3fe939c68cd0cb]
stable/7.3: [52cd3aa1f2f516f01da0789772f219b8d8be6931]

CVE-2026-146363: firewire: core: defer old_rom assignment until
kmemdup() succeeds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146363

Introduced by commit b330f98 ("firewire: core: use cleanup function to
release cached configuration ROM") in v6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f87aec12a42b7c8bcfbb931b71d19f5786ee1fe5]
stable/7.3: [3409cfbce2ce95e50c3dc4dc3d4bd19c0f05a254]

CVE-2026-146364: EDAC/versalnet: Fix use-after-free in remove_one_mc()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146364

Introduced by commit d5fe2fe ("EDAC: Add a driver for the AMD Versal
NET DDR controller") in v6.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a95cfe28d0d96b68826498aab90e494b9f6bd22c]
stable/6.18: [8c413977dee389c0f3948fd37539f45a8400a5b8]
stable/7.3: [f7f545eaa1967128c7c9a8063eab3b65edeacd35]

CVE-2026-146365: EDAC/versalnet: Fix device_register() error handling
in init_one_mc()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146365

Introduced by commit d5fe2fe ("EDAC: Add a driver for the AMD Versal
NET DDR controller") in v6.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d34d54bb9bbe57c648f68819dd520995618eb196]
stable/6.18: [0218a31612b7415fde64c2eb39eb13e0fec463e4]
stable/7.3: [89f7f4ab8fd2837e9689309bb9d4611ab040b33f]

CVE-2026-146366: mm/rmap: avoid reusing batched TLB flush generations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146366

Introduced by commit 5ee2fa2 ("mm/rmap: fix potential batched TLB
flush race") in v5.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [40e0fcedf9c39c3a4a0100323c101506b4206394]
stable/6.18: [9381e610def01a8b3cfba09c7ccc775b792bfcc9]
stable/7.3: [1d09331fc5af70f982dfd1038e62aeda242345b6]

CVE-2026-146367: mm/hmm: account for subpage offsets in device-private PMDs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146367

Introduced by commit 10b9fee ("mm/hmm: populate PFNs from PMD swap
entry") in v6.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [66553146ef02aecf683bdca922a92e5471f8ffdd]
stable/7.3: [a1c607c02217db78f9357b1ce6c2021d5ae40bb9]

CVE-2026-146368: net: reset the mac header in __dev_direct_xmit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146368

Introduced by commit 35fcde7 ("xsk: support for Tx") in v4.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [748d6366ed6bd93dd4e5d0023b285ecf056e9d04]
stable/6.1: [b5d3c2af38aae172b6610be09ee8c095348766f5]
stable/6.12: [73bc57a0ea229ac0e3ab118f3501694956a6f7a9]
stable/6.18: [8cd7c4ff72cb75871b92a776a7407b95513ee75f]
stable/6.6: [0a4f42d95475b6f347fdf4f8cb3ee834b3ea3937]
stable/7.3: [06f2323bce318fcb0b5b66b0edf396cadc7eb016]

CVE-2026-146369: net: keep txq->trans_start on repeated netif_tx_stop_queue()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146369

Introduced by commit 95ecba6 ("net: fix races in
netdev_tx_sent_queue()/dev_watchdog()") in v6.12-rc5.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [593142f8baa58b5b06ee35f4e15cf0f490f9695b]
stable/6.1: [b25a5dd5f5f063fded479d7140ce0cc768eaef48]
stable/6.12: [b7caee7952ab03af5376eeca510e48fce90c387c]
stable/6.18: [451ad44319a5a421d8a140e7bd47a44e1bea0399]
stable/6.6: [779d43fface524f6a39ba2944d78f3fa8227ec6f]
stable/7.3: [c859ffc76c25d4222ee3ba600452c3e151b3e04a]

CVE-2026-146370: net: fec: fix TSO DMA mapping failure handling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146370

Introduced by commit 06a4df5 ("net: fec: fix improper use of
NETDEV_TX_BUSY") in v6.1-rc4.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt

Fixed status
mainline: [ca35739fb53ea494c12e82a5fada934b4cec1fc8]
stable/6.1: [62ef6942d1ea9258c0fc8f5972bc710ef6792a6b]
stable/6.12: [2a20b69f76e54cb1f9b8916e8839f209aa4abd13]
stable/6.18: [d4019b554dab23b94cb2c791248d2a43cabcd346]
stable/6.6: [81f4ee3c800307843f4a1ec1424ef2105a4fcdac]
stable/7.3: [9a472fac46288764c28976a1f5d82d6c982dbe75]

CVE-2026-146371: net: ethernet: mtk_eth_soc: reset dma_addr for every RX

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146371

Introduced by commit 2d75891 ("net: ethernet: mtk_eth_soc: support
36-bit DMA addressing on MT7988") in v6.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62a62abea3150f4ada4bda942e5b520a3c54dad1]
stable/6.12: [f7e37c50833ec67c2c37dadcc390bd2f3fe4e20d]
stable/6.18: [a3097350181a2dcfe37311c001b1a712b58ba7b5]
stable/7.3: [54734c47698f4abe100e4bd91e2dd224d93e4bee]

CVE-2026-146372: net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146372

Introduced by commit beb1930 ("dpaa2-eth: recycle the RX buffer only
after all processing done") in v6.7-rc4.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [5a3d7fad06b5ea74280f6b14ad837f45d1f19d0f]
stable/6.12: [e85e0e42e52690fb67004276e26c4fd871e0aaaa]
stable/6.18: [ccb400176f0baacf3171cf6ca9f042a100c82a96]
stable/6.6: [8d58f191113ed1b9b4f6fa6ce714f87740bd5859]
stable/7.3: [a64b7e942a26df02141a2e51665c9a1ef6427bca]

CVE-2026-146373: net: don't fragment decrypted skbs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146373

Introduced by commit e8f6979 ("net/tls: Add generic NIC offload
infrastructure") in v4.18-rc1.
Introduced by commit 659a289 ("tcp: add datapath logic for PSP with
inline key exchange") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a4b2f431908edcaad6a2f21afd1c8d4b1dc70d1]
stable/6.12: [cb9d0e5f0c1624d1d11ba9a397cfd439b1e7909a]
stable/6.18: [3854594efbe53af0893a611793dbec313cb70d5b]
stable/7.3: [74e289c75aa7f454fcec27cf55644bf56bd3882b]

CVE-2026-146374: net/x25: release the route on a nonblocking connect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146374

Introduced by commit e21dba7 ("net/x25: fix nonblocking connect") in v5.5-rc7.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [d7125270506fc835861b11c289d2202fea9fc777]
stable/6.1: [e650b6f7ac5d6e5fcc1e1b857a8abde870708950]
stable/6.12: [981e7b2e1d685afbfec2c8be37f755fe30cf02de]
stable/6.18: [5d17725e4cb28843321c64bcfcd40d662b97cef5]
stable/6.6: [0fcf259effb91bf20739add8dd392eccefd47229]
stable/7.3: [b5da65831f46846eceef4da05fe33f130839d00a]

CVE-2026-146375: net/sched: act_gate: bound the cycle time and start
time arithmetic

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146375

Introduced by commit a51c328 ("net: qos: introduce a gate control flow
action") in v5.8-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [836cbd7b947f195b65c8818b7d9c24da6657cb9d]
stable/6.1: [06f0ea2123b1d70cfb347caeec318ad2adab092d]
stable/6.12: [f6a8d11e187c6297b46b96c802011ed9ae04f2c1]
stable/6.18: [a1ce5639ccb6bd8c23d4973793f806654be7509b]
stable/6.6: [69061cabc509134c52402e07b2c1285a21d1ec32]
stable/7.3: [a91c0563d2941ad8bd8efcabb549863e392d3b27]

CVE-2026-146376: net/rds: tcp: bound the memory held for an incoming message

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146376

Introduced by commit 7004108 ("RDS: Add TCP transport to RDS") in v2.6.32-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9015a3b827aebccbc8d410acecec29915b780b54]
stable/6.12: [dceec734520d2eee4c800f167c56f4efd278d914]
stable/6.18: [63348e32a4c6f76f135ab120f512173995a38f1d]
stable/7.3: [4adb0bc11f20ac0442997380782430d99cf78210]

CVE-2026-146377: net/mlx5e: ring the tx doorbell when an accel offload
drops a packet

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146377

Introduced by commit 2ac9cfe ("net/mlx5e: IPSec, Add Innova IPSec
offload TX data path") in v4.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bfc41dd2f61c24a880d3088ff2e2cc64469cbc32]
stable/6.1: [12a0b49dad24af0a3e6cedb701ee06cd46a513db]
stable/6.12: [e6dfb16e1d229a2185474096fc22cd10bc3a3868]
stable/6.18: [9430c20b3597b5ae1d25790b0bece4150f4d9e2e]
stable/6.6: [a71740356daf157c0cca4f51702ff27438de1a2c]
stable/7.3: [9a590186aec72d43f7b054c5bf76d08413762e4d]

CVE-2026-146378: slimbus: qcom-ngd-ctrl: Fix potential DMA buffer
leaks on teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146378

Introduced by commit 917809e ("slimbus: ngd: Add qcom SLIMBus NGD
driver") in v4.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [177918ccb90a468fd9b0890b507990278851a03c]
stable/6.1: [b76d8158722bdcf60854956368102db27a7cdf2f]
stable/6.12: [3b2d40fb6eec5edbc6dd944566d4673ffaafeae4]
stable/6.18: [4bbc5ea7c6f2141c14546b1399adc5372731d0b9]
stable/6.6: [2992233130e1d5b31b1ff600a899cd78b18c649b]
stable/7.3: [eff2a56493d08ccdeebc33d6f8322f66aa2e8ad8]

CVE-2026-146379: serial: rp2: remove ports on IRQ request failure in probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146379

Introduced by commit 0160028 ("serial: rp2: use 'request_firmware'
instead of 'request_firmware_nowait'") in v5.13-rc4.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt

Fixed status
mainline: [dd590dea30fb33bf016ad1302e56cccce515f946]
stable/6.1: [8dee9149029696821bc22552e0e37b8fe93c9d9a]
stable/6.12: [5053597fefcc3b9ca734a5ef9ad291e2f6b6b1c0]
stable/6.18: [e00b2bec84d5fb043c8cdcd3632cc3feeba4b80b]
stable/6.6: [18b35ac94b2d0c3fae5b3f9b0c9efb23ce8ef815]
stable/7.3: [1e00e5e86b4ce82dca6970e65e673587b69a5ca7]

CVE-2026-146380: phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind
to avoid use-after-free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146380

Introduced by commit 787f245 ("phy: phy-bcm-ns2-usbdrd: Broadcom USB
DRD PHY driver for Northstar2") in v4.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a14efb16083531e442de4c7897bce74ac8635e8]
stable/6.1: [aa248096485730ec666364f2b41d4ba4d8c42021]
stable/6.12: [41af7e1d87953976c83c3a2de4a2ec6fedaafd6d]
stable/6.18: [14b54625a6b202905c6045e9bbb664cb62c9ac5d]
stable/6.6: [035620ca8b41b6a964691ef3cd285800aa7d5e11]
stable/7.3: [30f9895f5c2ca13baaa478994173bd19d6ccdaf1]

CVE-2026-146381: PCI/sysfs: Fix pci_write_legacy_io() lockdown checking

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146381

Introduced by commit 747b9bb ("PCI/sysfs: Add lockdown checks to
legacy I/O and memory handlers") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [b788bedeca21f1566725849096fee77164c8db51]
stable/7.3: [e96735d70a1a8a94e43d738ef28e344d213a4711]

CVE-2026-146382: power: supply: core: fix use-after-free of supplier names

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146382

Introduced by commit f6e0b08 ("power_supply: Populate supplied_from
hierarchy from the device tree") in v3.10-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae66bd41b86fd8f69950054d5de8c721550161da]
stable/6.18: [68b9c9e92d8f59d836951f9ebdbdb191d07e7e4c]
stable/7.3: [5dfb60abca5a55fb7c082af73e35ce0fcc16a046]

CVE-2026-146383: seg6: check segments_left in the pulled SRH to fix an
out-of-bounds read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146383

Introduced by commit fbbc5bc ("seg6: ignore routing header with
segments left equal to 0") in v5.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [229a3df3965f65d673a40b89433518812091eee5]
stable/6.1: [5af564b6db8b9c382c8398e3f2c93a80209b2d88]
stable/6.12: [ea8acab197bff0dc5dc0147d88c6e9f4aed01594]
stable/6.18: [1f7ed65d6f083f872931090c3f0bfcb5251724b7]
stable/6.6: [4b0e8b7f397fdcf1be1ae869ddec38acc4169efb]
stable/7.3: [7ce0ec4a052cb9f9122cee73d7076c294cf4491b]

CVE-2026-146384: sctp: preserve the peer transport during INIT error cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146384

Introduced by commit add5237 ("sctp: Fix oops when INIT-ACK indicates
that peer doesn't support AUTH") in v2.6.27-rc7.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df41f9ba1ab171d598044a353b96e5f8dfceb988]
stable/6.1: [24cb4f12c905941552955e79d7f179c3c6b742d9]
stable/6.12: [bf1bca8f745ef34ce2864b29eb7aa74005185c5d]
stable/6.18: [53e77a6c4e413cb3d2c0cc4defd3b77ab1d51961]
stable/6.6: [26800e46a0ee9e6e04cc44c2d49b6c9ebac0ee4d]
stable/7.3: [0e3a919c020ef0f50016020d6f2ec94ff7534745]

CVE-2026-146385: uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN
is not set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146385

Introduced by commit 2b14449 ("uprobes, mm, x86: Add the ability to
install and remove uprobes breakpoints") in v3.5-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [26ad5e531d98f084752eca22494ebcd320b9ba04]
stable/6.18: [21085d03478ab4871cc2da932602bc967646300a]
stable/7.3: [55739b60789ea6f03a4af4363b938d3d4a617707]

CVE-2026-146386: tracing: Sync and disable fsnotify_work before
removing trace instance

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146386

Introduced by commit 91edde2 ("ftrace: Implement fs notification for
tracing_max_latency") in v5.5-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a559f93c571944445902b4da4e08ddf7c4f94e3b]
stable/6.18: [c964a5005cd5fea01e6bfc7acd6249be5020a9b8]
stable/7.3: [d99f9f3a162235bb5e4218a89cd918dc72487a2b]

CVE-2026-146387: tracing: Do not cache the event across trace_pipe splice calls

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146387

Introduced by commit 3c56819 ("tracing: splice support for
tracing_pipe") in v2.6.30-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fcf0f6e4347a7e4e9f794bba6cc8c3440a2af49e]
stable/6.1: [43b5939650c7d67d767197199ac6a5722802a405]
stable/6.12: [0f9844820d642942f8e44a35f2390011faea5132]
stable/6.18: [211a190dfac5ca72969c1e57ddffd00b775fddea]
stable/6.6: [4b7a2d5733410902931f110806e93c3d39765959]
stable/7.3: [bed7953b392f3b66531fb169fd5a46722e0827b4]

CVE-2026-146388: tun: clear the socket file pointer on release to fix
a struct file UAF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146388

Introduced by commit 66d1b92 ("tun: don't zeroize sock->file on
detach") in v3.6-rc2.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14eed1b19c6680dd9c8f6d8db5092a5fdeacb123]
stable/6.1: [c4631acc0eb7ee2311c33f921f5094100f815ebb]
stable/6.12: [8ce57956f402e71d70209022f4ce68aaf579a606]
stable/6.18: [2857c57c0c3c4ee643826969d4928681e22f60fa]
stable/6.6: [30370c0aabdf99c35eb4c16abc183bacf0b47dde]
stable/7.3: [4d78143106a21776d3ae700e49b5107e78dc39bd]

CVE-2026-146389: tcp: Skip congestion control updates for the same instance

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146389

Introduced by commit 8fb1a76 ("net: Update an existing TCP congestion
control algorithm.") in v6.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [39920e20d7e3adea0ae70955bd7984d7f54c9c16]
stable/6.12: [70d6149d7ea57edf790a9522e6d8f6352cc82a50]
stable/6.18: [0e687bb50d42ea7fbe6b2a0bc5e88715e7693ff0]
stable/6.6: [54978f12eeba46c81199414f8ab2b4749629e886]
stable/7.3: [a4035844f99c276a38a63716032ad47f6bd7174c]

CVE-2026-146390: tcp: avoid table_perturb overflow on single node hosts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146390

Introduced by commit e67b72b ("tcp: use alloc_large_system_hash() to
allocate table_perturb") in v5.19-rc2.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e9d9699e23504269824e7dbb9272576ced3d3b64]
stable/6.1: [547211272257c2eb26cf7a9aff35fbfcef2af27d]
stable/6.12: [a7379f4ce304c8f24ecd7501ccddace0c76b3141]
stable/6.18: [80c60e4554bea44cffb5d22d58bff685a0ba2361]
stable/6.6: [aea0359da82e7adce4b970d5011397d978a458ff]
stable/7.3: [3da50e2b41fa4403a04cb9cf143ba6f48e170226]

CVE-2026-146391: tap: clear the socket file pointer on release to fix
a struct file UAF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146391

Introduced by commit 501c774 ("net/macvtap: add vhost support") in v2.6.34-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [602cf8a57e5b474e23240e5c86c800691cff07cd]
stable/6.1: [63bbe3d741d5629b2051f56d17cb35ec14863c1c]
stable/6.12: [4fee75870e0984bdb43b731a0c509c2f87af746e]
stable/6.18: [6f76b5a97628e4e7071a0b050135ab3042752d4d]
stable/6.6: [7597b650f908a5ec71d3b440c1be93c5a0930630]
stable/7.3: [5abf1dd6430cd1f1874c5f5bdd2bbadfad292876]

CVE-2026-146392: mac802154: validate pinned interface before beacon transmission

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146392

Introduced by commit 5f26a69 ("mac802154: fix netdev use-after-free in
beacon worker") in v7.2-rc7.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [95f8663344549635ca33a5c7448139378f912ee8]
stable/6.12: [21ba15120adda4d587859ae533ae5e26785bc451]
stable/6.18: [559ac96264e0b50564b3175bc870d7307f289123]
stable/6.6: [8e30625ee35172a32b36f1afbf05a1ea33a46353]
stable/7.3: [b6c5a7e62e31220cb6fa92cc254ae7c2064cefb7]

CVE-2026-146393: mac802154: fix uninit-value in ieee802154_header_create()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146393

Introduced by commit f30be4d ("mac802154: integrate llsec with wpan
devices") in v3.16-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b2c0ed45f1eabd449b569b0b8d9f1ab0b46164a2]
stable/6.1: [0c907baae73f9e602a0f2f0b2541420b7e9a8d0e]
stable/6.12: [20119fa6fe01a1c33903c8f5f3e1cb9971ab93cd]
stable/6.18: [5f3989b093a72ec8dab637941d0ca67c1b39468f]
stable/6.6: [77d3f62da5dd07c5db1866d2869c5d25e1a1e370]
stable/7.3: [4ed766241c9fb2043f076bc93e1f7f07dc9264be]

CVE-2026-146394: mac802154: avoid extra skb references in RX queues

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146394

Introduced by commit 57588c7 ("mac802154: Handle passive scanning") in v6.3-rc1.
Introduced by commit d021d21 ("mac802154: Handle received BEACON_REQ")
in v6.5-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6b4e5919526f89f85b2ab6541a824ad6aacf1df6]
stable/6.12: [c347c296c5ff154c66a66b6586e38516d88f925a]
stable/6.18: [63ec980959690bedebec7a353dae24c643e59bf3]
stable/6.6: [886b2eeb2aa3f3ab8eb76d85c3d7588eabb14e75]
stable/7.3: [d44b303f8e902c1fec44d5dbc30c4810f10ecdf7]

CVE-2026-146395: ipc/msg: serialize receive permission checks with IPC_SET

Announce: https://www.cve.org/CVERecord?id=CVE-2026-146395

According to the .vulnerable file, this bug was introduced by commit
41a0d52 in v3.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3c19a3c827f1c47541dae8a541a35a0606c64cf9]
stable/6.1: [0f72be66c58e751acc6ab921ff0332f540a829e7]
stable/6.12: [5415eac8926cc3893d78e1c9a274431e0bf5d01a]
stable/6.18: [821718e0485e46215f098b080f3412f8387f885a]
stable/6.6: [daeff00959b3c5809871ad697a339ddb1203d2a0]
stable/7.3: [74a900427efeee2b8c1b1fda31086d3542c8aab6]

CVE-2026-156708: ipc/msg: keep expelled receivers from taking new messages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156708

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c24a7b1e6914a04910b2a3a88a37f723b6cd78dd]
stable/6.1: [54152ccc56e825f6105dabe6c4f34a34b9161d55]
stable/6.12: [426dcc144fdc56ef3f4d45481c9deadaed27737e]
stable/6.18: [d7902932e8c203c0eff50e61ed3cd2f2063bb01d]
stable/6.6: [b0d01749c1aa06371d76e21a91f53dc38f4103ea]
stable/7.3: [d6d8beec4e43f033d31d5f694cbbb79fdd3be36f]

CVE-2026-156709: ieee802154: look up the wpan_phy dump ifindex in the
caller's netns

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156709

Introduced by commit 66e5c26 ("ieee802154: add netns support") in v4.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [680451326592b1c6e37197f6deaac34bd65f5d8a]
stable/6.1: [f33c50507cffbdf7726f10bf032f40bf8b3605bd]
stable/6.12: [23fdd34183017240ae1747b49b4fe0f6e46155b7]
stable/6.18: [ae009e7f9b28105048c7a86ee5d89cf9e8c00ce6]
stable/6.6: [d4de295fc9cb1dc1e6afb8f181241ae22f4e06e8]
stable/7.3: [9e090cb1d7dca53878f2b15968d6c690fc1819c5]

CVE-2026-156710: ice: Fix page fault on XDP_PASS skb allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156710

Introduced by commit 93f53db ("ice: switch to Page Pool") in v6.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [8edd5216eb40e8d41035933dd1be3d5aab5ef8ba]
stable/6.18: [d7768b9b23d156cda3f926cdff1589b17a864c81]
stable/7.3: [96f366235cb28f384b9948f86405d8c46bc19a8f]

CVE-2026-156711: fuse: make readdir requests big enough for the largest dirent

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156711

Introduced by commit 27992ef ("fuse: Increase FUSE_NAME_MAX to
PATH_MAX") in v6.15-rc1.
Introduced by commit 4dd6f6d ("fuse: back uncached readdir buffers
with pages") in v7.2-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [3c8dc614fb628cdc5e1ed142f4ef21d0897981f8]
stable/6.18: [8ea6e5f07f88272706cc2ef8d351789f9c637116]
stable/7.3: [1cd2ef1bb85b52c617109862ddbbe80ec782a784]

CVE-2026-156712: fuse: don't truncate under a shared inode lock in
fuse_direct_IO()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156712

Introduced by commit 1535240 ("fuse: allow non-extending parallel
direct writes on the same file") in v6.2-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [19a98978259e6b447d1eb2eaba35d897762b4ab5]
stable/6.18: [b156b00416ede827c9763d436b336cf15eb1a8ef]
stable/7.3: [7766ac1f75e8d4abb9028c86a002f98970e6fd9a]

CVE-2026-156713: fprobe: Use unique IDs to tell fprobes apart

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156713

Introduced by commit 4346ba1 ("fprobe: Rewrite fprobe on
function-graph tracer") in v6.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b053c350a4ab17ac9d7a8da91ad2d0742e4488b]
stable/6.18: [38fffe921851d10ca89532cecaede0475c3f542d]
stable/7.3: [7b1648d4c0386e1b38bcc58c236e5e97b4515a31]

CVE-2026-156714: crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156714

Introduced by commit 20df21a ("crypto: aes - Add CBC and CBC-CTS
support using library") in v7.3-rc1.
Introduced by commit 94efa0c ("crypto: aes - Add XTS support using
library") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [92006eac8202bad8a1df6f6c81a3fe504e069cc9]
stable/7.3: [23f10a8d055689d664995468ae5ab7b38f71faf8]

CVE-2026-156715: cgroup: don't lose a task in css_task_iter when a
migration fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156715

Introduced by commit 5ee01f1 ("cgroup: fix race between task migration
and iteration") in v7.0-rc3.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [32c7f8ae3bba90b86d2b93bc8bbcf97879be5bfb]
stable/6.1: [7e2019f01160a8f5db90bd81ece1df1a1f0149ab]
stable/6.12: [15d468968fc6e9a291cf37742ca864836f8ea559]
stable/6.18: [4b8c52a218d8b5fcddd8dc5fa89a8ab61ed9f6fb]
stable/6.6: [264282e99edba890cf80351d2f6bf3661f8679be]
stable/7.3: [2fab7c1d27ad3e4088355243c365a71c5a597631]

CVE-2026-156716: cgroup/freezer: check own tasks and descendants for
the frozen state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156716

Introduced by commit 76f969e ("cgroup: cgroup v2 freezer") in v5.2-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e381a1ef59ed36fbfcbb2061bad057a3b496d92]
stable/6.18: [0009de02ef3e398828e0956cc749f38964fa4ac3]
stable/7.3: [b2ab5fe43be55594d483597dc856c984ae0cab3e]

CVE-2026-156717: 6lowpan: fix netdev_priv() type confusion in lowpan_event()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156717

Introduced by commit 5609c18 ("6lowpan: iphc: add support for stateful
compression") in v4.6-rc1.
Introduced by commit 2ad3ed5 ("6lowpan: add 802.15.4 short addr
slaac") in v4.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [092207b6f1b6da952d9fd71aa92a5215e20bc6c9]
stable/6.1: [86f8907a1d0bf892063af1f9c24d2cd6101f12ff]
stable/6.12: [67e763655f9e7ff2f2e1a97aee7b5edd5a0a1b6c]
stable/6.18: [d28f6d4fcdf31391b742c87370611da76069cc12]
stable/6.6: [be81a1a1bcc039cce45a6577ae7fe9e6b48d1a4b]
stable/7.3: [3d9ccc09ba9b31349d092681580257e77eb3f726]

CVE-2026-156718: tty: reset ldisc to N_TTY on reopen after hangup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156718

Introduced by commit 638b964 ("tty: Fix the ldisc hangup race") in v2.6.34-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [699fe2b4c55beea9c9a1e98cd429212eeee1fc36]
stable/6.1: [a82807eabdfc38a40b329d8e205403cdded753b3]
stable/6.12: [807f33f1f29fc783dd78618de9467112fe515f40]
stable/6.18: [ed55bc30928bbdf2eba409a212439c07bf23b3d6]
stable/6.6: [c746f27f4a7ee089e383dce0f5bbcc1f856f77a2]
stable/7.3: [c41ae2d27c05ef9ae26d719894527f0c2fc3e976]

CVE-2026-156719: ring-buffer: Let the reader spin on head page update

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156719

Introduced by commit 77ae365 ("ring-buffer: make lockless") in v2.6.32-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14424c3f2a05b3186174705dbbdd6f9eee7796c2]
stable/6.1: [3d5603a4fc3857f215650213b370861059f1ca00]
stable/6.12: [f5c73a8e5a713a26b238b29b48b6628a5b820de3]
stable/6.18: [a5d5eb2956bfd31040d1362516f59e5fc84c99db]
stable/6.6: [a9aa64e96d7f13ea82fa237c62b8be7a19bb4c76]
stable/7.3: [55e8ffd6b73a17cb8dc638c2b6ad622c44bfc4e4]

CVE-2026-156720: safesetid: use real GID for GID policy lookup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156720

Introduced by commit 5294bac ("LSM: SafeSetID: Add GID security policy
handling") in v5.10-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6fcbf4d870209160f85553f3c8dacef771cec0c0]
stable/6.1: [7bcc53ca1a636852890737def42af6c09806bcc5]
stable/6.12: [395e24aa53ae3a0b7ba1fe3b5d0e185f138d25a1]
stable/6.18: [cb91442d05dfddc4369774b2254295138f6f85f6]
stable/6.6: [216583780b2d7e7a7374416686cd15e8e2a7583a]
stable/7.3: [4aeb9876aa126a5ca7ac0a5521920d3dce197b46]

CVE-2026-156721: spi: omap2-mcspi: lock the DMA request bit updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156721

Introduced by commit 53741ed ("spi: omap2-mcspi: add DMA engine
support") in v3.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a8e3a6453f2a83790fa29b462cd8079667912a18]
stable/6.12: [cbcbc79d92800aa3fc7f3f6889e1f5f86c5a1c44]
stable/6.18: [3bf439c172b4117df45ab41d94cb9138d0ff42d1]
stable/6.6: [8e2dce5844706240b04bd6ac66d63250dab17404]
stable/7.3: [4f1176f3a431864a460061e4718d625d2c954a21]

CVE-2026-156722: thunderbolt: Keep the USB4 port when component_add() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156722

Introduced by commit 5dddb41 ("thunderbolt: Link USB4 ports to their
USB Type-C connectors") in v5.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [65f634533c8eacd6e6e8acb38cd905ce11e765ef]
stable/6.18: [47cfe602bab7c5ed87b84a17be64e81f7f8e3b55]
stable/7.3: [425ee163d94c0bd26eff0831dfefa5cbfef5c555]

CVE-2026-156723: thunderbolt: Return -ETIMEDOUT if XDomain peer
returns ERROR_NOT_READY

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156723

Introduced by commit 8e1de70 ("thunderbolt: Add support for XDomain
lane bonding") in v5.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a026947e08d65375df593de2d02fbfacdf34b173]
stable/6.12: [f63e0d9ff0777ffe931af9126f49deab2399d606]
stable/6.18: [29cfeb7b386ae5dad1dde2f3ac0e9577b7fc4276]
stable/6.6: [443c8e9e97aa3cce2d02db77bfe3308756aae3b3]
stable/7.3: [ae79acc7c379bdff14de555c0bf6c92fa8d16d10]

CVE-2026-156724: phy: rockchip: inno-hdmi: Fix potential stale clock provider

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156724

Introduced by commit 53706a1 ("phy: add Rockchip Innosilicon hdmi
phy") in v4.20-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e7d2f93a4426ea6b33dbca1ce585a9876e3a7344]
stable/6.18: [9a3f7d7c26268f05403a15409491c68befb7eac5]
stable/7.3: [3ceab5732f80625f326b5603bf2e97ce013051d2]

CVE-2026-156725: thermal: intel: hfi: Guard against uninitialised
hfi_instance on allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156725

Introduced by commit 2d74e63 ("thermal: intel: hfi: Handle CPU hotplug
events") in v5.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a578fc474fc74d3934a67ecbaaf81e22b2554f4]
stable/6.12: [bfa93182d3177e9744553f50730f2805b2a8b12c]
stable/6.18: [c90ad62dc8ea237368764c7db5fa518dcffd69a7]
stable/7.3: [f41d16a5e10317a0448c19cb88322be46f3b906f]

CVE-2026-156726: thermal: intel: hfi: Pass byte size to
alloc_pages_exact() and free_pages_exact()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156726

Introduced by commit 2d74e63 ("thermal: intel: hfi: Handle CPU hotplug
events") in v5.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e1b6fcb8ddf14115ead153671dc02e1e7027a64d]
stable/6.1: [5e72e1a1f1e100ffc69ee67cf5c0f08cc561cc63]
stable/6.12: [04a0c44b0890e567bbfdefb032628bba7cd48622]
stable/6.18: [1459ff5173dfc6ff7da0d45dd3e729ad230922da]
stable/6.6: [d570bd2f9d723b01cf0eaa6758253ef3581047ba]
stable/7.3: [895ab71cb6ca770f6b53065227f67b95a6c19625]

CVE-2026-156727: thermal: int3400: Clean up ODVP attributes after
unregistering thermal zone

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156727

Introduced by commit 006f006 ("thermal/int340x_thermal: Export OEM
vendor variables") in v5.8-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [38c09e6e349a059cace68d65ff83f840e7951a95]
stable/6.1: [09f2e27094e1f88bcb9e4af32f55e5cdd20a9045]
stable/6.12: [57d4f7ae641c4e5c152ad90f7f76c97c25224b48]
stable/6.18: [c281590fdc9cdfa9586fa43ec70dc2527455e659]
stable/6.6: [29aaa4ab1f1b5bb4ad8f6c55847ce0f5167975e2]
stable/7.3: [2c0d06333014bc338001b367050defc6dd87cbef]

CVE-2026-156728: xhci: sideband: check virt device under xhci lock
when stopping endpoints

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156728

Introduced by commit de66754 ("xhci: sideband: add initial api to
register a secondary interrupter entity") in v6.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b40b739367e87f7758be421c64edb09bd9137b5b]
stable/7.3: [e833c183174c3d520a5ce5c589b0782388d131ab]

CVE-2026-156729: xhci: sideband: avoid use-after-free of stale virt
device pointer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156729

Introduced by commit de66754 ("xhci: sideband: add initial api to
register a secondary interrupter entity") in v6.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [425f5e122911bb28dbeb4cdfe3b513ea24efa689]
stable/6.18: [808410248b08b46213ae0f34028779c4346f1068]
stable/7.3: [948534ed061ca684d921c6488606c1f0d9754159]

CVE-2026-156730: xhci: fix use-after-free for errors mid TD on empty
halted rings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156730

Introduced by commit f42a36b ("usb: xhci: Fix handling errors mid TD
followed by other errors") in v6.12-rc4.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a8e5706313d8bb3bce0aadd7ccf675cf16f8c34d]
stable/6.18: [f70d9e98ec2a64a5964149c208d96e6d274bee88]
stable/7.3: [7d8c26c4127d5c0a07fa547f97a1f3f8d3cc5d93]

CVE-2026-156731: xhci: fix NULL pointer dereference of rhub_port in
xhci_urb_enqueue()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156731

Introduced by commit e3d757d ("xhci: include all root port children in
recovery prevention on link error") in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [3a8ea89f018971d8b595ebf61022871d991a0299]
stable/6.18: [0e407e216dc6bfde2310a8d48aef9244cf6c348d]
stable/7.3: [d1fe4bdd3e17be1c183237c32409e3cf27130bef]

CVE-2026-156732: usb: xhci: Demote isoch buffer overrun message to debug level

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156732

According to the .vulnerable file, this bug was introduced by commit
986a92d in v2.6.36-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dfc1860a283ceb44abe1a2b7b98a3047dad5bc0e]
stable/6.1: [91a2052735a26edfe89f78a91858fb82a5a1242f]
stable/6.12: [90696b6000615ab5cfaefa71dffa0b69844d3f9d]
stable/6.18: [950ccebbf0365aa22af117840883fd177c868c24]
stable/6.6: [745c6b2b47bbc30827628d262137418b9f7ce6f8]
stable/7.3: [286bb8123f7a94c397fcb9307d8c3080f7246d17]

CVE-2026-156733: usb: xhci: Fix ep0 maxpacket update on enabled slots

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156733

Introduced by commit e34900f ("xhci: Reconfigure endpoint 0 max packet
size only during endpoint reset") in v6.8-rc1.
Introduced by commit af8e119 ("xhci: Fix Panther point NULL pointer
deref at full-speed re-enumeration") in v6.11-rc4.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e214556a001aa4c5b4e6597acb20a3007e6a763d]
stable/6.12: [d89fed0868603831adb37359378ef865b0304b9a]
stable/6.18: [31ef7c331070b3f4d4b9836ee299f1a8d37cce21]
stable/7.3: [2dbb43c83e9a52a03112dc11652d33ec98f6a257]

CVE-2026-156734: xhci: Give back URB under lock in xhci_urb_dequeue()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156734

Introduced by commit 36dc016 ("usb: host: xhci: Support running urb
giveback in tasklet context") in v5.5-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2249ae4ff9bda7eb7ed6899c2a5cac53db40b2d8]
stable/6.1: [676547609be1cfaf7d73db5989d7feb0e55e882e]
stable/6.12: [ce147d3bac437cb9cd14fae543e0322016a88598]
stable/6.18: [cbb3027c5f95aaa571b2b2fb2ceb5c640ba04226]
stable/6.6: [d87b3d55c03c4d5bd456f62c0f5492b6b4565cb0]
stable/7.3: [8285845f154df1bee6f2e6aae3c78a236c375ae3]

CVE-2026-156735: usb: gadget: f_printer: clamp GET_DEVICE_ID
pnp_string to ep0 buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156735

Introduced by commit 24b7ba2 ("usb: gadget: function: fix dangling
pnp_string in f_printer.c") in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt

Fixed status
mainline: [2e46e41432edc540bb5e47a3e0b76a5892cd7ec9]
stable/6.1: [597925d0f6ca6b61a9e10bbe48e74e3c39c5caf9]
stable/6.12: [a0b16f038c9959835a00c0985d32a1f104ae1a87]
stable/6.18: [1138a8a94ccd855c5fbdf0eb11ef48243374a5e4]
stable/6.6: [b30e4341a181a701597de48986567bd65296170e]
stable/7.3: [94062a509c34bad10ca0b97a8204f1a9f7cc9a17]

CVE-2026-156736: usb: gadget: f_printer: fix pnp_string use-after-free
on reconfigure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156736

Introduced by commit 24b7ba2 ("usb: gadget: function: fix dangling
pnp_string in f_printer.c") in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt

Fixed status
mainline: [3cd2ba6950de2c3fa8eea06b394c511b19144dc4]
stable/6.1: [503e978b62643ffa4e39c20a73aa2ed24169323d]
stable/6.12: [2e3ba71bcb70225c90574d4af69b880d49ce1872]
stable/6.18: [fd587254fe49a9ec82be54a692cef1053d36f2b9]
stable/6.6: [99bf12d49ac671727c34cfa7c2a56dbe3d58cd5a]
stable/7.3: [978054b8e8db25ba8122c06c87b4890e4beb992a]

CVE-2026-156737: usb: gadget: f_fs: Fix mmgrab()/mmdrop() balance.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156737

Introduced by commit 5eb5c72 ("USB: gadget: ffs: fix mm lifetime
handling") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [101813b8015a53f0e7d118f4e201ec368e7902fa]
stable/6.1: [984bb1b6e79324db91e70dd5ec271fd7ddf54a68]
stable/6.12: [8424c5ec52542eaa92a9eb325af1a21a73b238b0]
stable/6.18: [862b7357aff94f925561f666c58eb27d8b355137]
stable/6.6: [5f5fcca13a09fc5bdbc55ba47d2a1cb42009b1b4]
stable/7.3: [64c3db75cbf9b0c3dd6071482384956f948f713d]

CVE-2026-156738: usb: gadget: f_ncm: prevent double-free of OS descriptor table

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156738

Introduced by commit 7934092 ("usb: gadget: f_ncm: Add OS descriptor
support") in v5.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [0f02f0a79b33c3e1ce210837b6fcf26819306d5a]
stable/6.1: [69c71d20ec2dabc52179412cb2b4950fde0e2750]
stable/6.12: [295aed257d9399690bd3fc0db1b410f265d6e2a5]
stable/6.18: [5aa9573e69e428844250a2a6a56987dbd10f4c26]
stable/6.6: [c360a97f339a1e22ae3f0b261701eb7c2f1925a1]
stable/7.3: [6bdd73262a70fa0d6b567dea6775d0adef90e363]

CVE-2026-156739: usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156739

Introduced by commit 6d3865f ("usb: gadget: NCM: Add transmit
multi-frame.") in v3.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3146702513069d070a8374e20ee0da3a256da2d0]
stable/6.1: [14298a1ec2d42e18301900925e00523df6f43ce6]
stable/6.12: [bbdffb401651afe3d73b5b627247523cf926b2f2]
stable/6.18: [5639909ef39eda2f7e9f525627076c6b7115cc7f]
stable/6.6: [5102a64da3f43b7d8285679b375a5cc035825cd0]
stable/7.3: [d89b898dd5ca041923259cfc2bb8bbdf3d8509e2]

CVE-2026-156740: usb: gadget: f_hid: avoid copy_from_user() under
get_report_spinlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156740

Introduced by commit a139c98 ("USB: gadget: f_hid: Add GET_REPORT via
userspace IOCTL") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cb1c6d7e59eb120dcc4e81c50019111572f69fb0]
stable/6.12: [12669fffb62a57f900dd2437e14d05319c6f4b18]
stable/6.18: [795e59ab03db9d9894b12640aff0d5dbeb41e925]
stable/7.3: [05b7653b052718a8447ee794ef4de27152c5bd98]

CVE-2026-156741: usb: gadget: f_hid: keep GET_REPORT request across disable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156741

Introduced by commit a139c98 ("USB: gadget: f_hid: Add GET_REPORT via
userspace IOCTL") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9fdbe5124cf609d1ba10083a2a68c8266fc643c]
stable/6.12: [7bfd01b2299e1fe403042f0038de4e41a16d5831]
stable/6.18: [7d93f74d5eea96ea013f0165d77abe14c5ec0f3c]
stable/7.3: [d0900741eae9f5bf95c008b44228c509bd0009d0]

CVE-2026-156742: usb: gadget: r8a66597: fix NULL dereference for
unmapped endpoints

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156742

Introduced by commit c414424 ("usb: gadget: R8A66597 peripheral
controller support.") in v2.6.32-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c303c716cac30f9358ac68f754483914778e80de]
stable/6.1: [014dc6fd916937b77797b07ac5e9060e3f788b4a]
stable/6.12: [6b012e3ca4fe80f07263863fdd9a2a43eee1f647]
stable/6.18: [197ac1b10eac29243d88992387d1a150c06ad973]
stable/6.6: [9c2eb998622ab693b91a8f425b9f8203c4dcded0]
stable/7.3: [793e841b0144561181681959146123593ff9b52c]

CVE-2026-156743: usb: gadget: pch_udc: Disable VBUS work before
removing the gadget

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156743

Introduced by commit dd63180 ("usb: gadget: pch_udc: Detecting VBUS
through GPIO") in v3.4-rc1.
Introduced by commit 637b78e ("usb: gadget: pch_udc: Detecting VBUS
through GPIO with interrupt") in v3.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b5ffda46ae0d8713963dffdb1caac82275edc3d8]
stable/6.12: [41efdb957d83e950ed69264e308def35076ffeed]
stable/6.18: [ff7694563e1ac44e57d267d89275ce2682617240]
stable/7.3: [6af12df6978d8bb4cdae0e8a3a75d5327d593542]

CVE-2026-156744: usb: gadget: ncm: validate the NDP chain before parsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156744

Introduced by commit 370af73 ("usb: gadget: NCM: RX function support
multiple NDPs") in v3.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46c53aa3b831135fdcb5893d0885b1bc43394c00]
stable/6.1: [7d870e902bb9b8ad2f5113d05b76d0af99e41714]
stable/6.12: [271af98a067f03211be614ef0db7b9bded738ce9]
stable/6.18: [6a095d9824ac65b33f9635bf694b661bb6e095ff]
stable/6.6: [83376941d0faed15f18552040a705dd86f8da963]
stable/7.3: [ee36a0c51b4f83e551db670b44491df8d9afa29c]

CVE-2026-156745: usb: gadget: midi2: copy configfs strings for live functions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156745

Introduced by commit 29ee7a4 ("usb: gadget: midi2: Add configfs
support") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5bca7b3fc800ebd33692b8b444ca134a3d1e6f08]
stable/6.12: [daa88e7cf15c28465e40aef9544f1cfea39c224a]
stable/6.18: [19a3bbe11265d33ec76caa5dab0f25c17ad2091b]
stable/6.6: [aeeb737df65b20ed8363041403a857eae94b95a5]
stable/7.3: [1f2bf33f77d1bb4fdd531ca67df981e34b7f2922]

CVE-2026-156746: usb: gadget: m66592-udc: Free the IRQ before
unmapping registers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156746

Introduced by commit 4cf2503 ("USB: m66592-udc: peripheral controller
driver for M66592") in v2.6.23-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81fbc49e54cd8a8d10677878cc98a76d44797ea8]
stable/6.12: [152c00858343fcd48a88731f669d278b70245d8b]
stable/6.18: [5e863b9c7eb62d13fac68f79378af14fa100ca40]
stable/6.6: [acbc4f77f4c6755049ab96ded419aa5ed147bd5e]
stable/7.3: [1f4c4373825807bfced4333ca0efd54ceee8d5b2]

CVE-2026-156747: usb: gadget: f_uac2: prevent invalid bInterval auto-selection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156747

Introduced by commit 355a05d ("usb: gadget: f_uac2: Optionally
determine bInterval for HS and SS") in v5.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d44e9ddadf4ef9a8ee72da8350d3f3cdef1830b0]
stable/6.1: [4dfb5a9c32948218817cf66f2de03b3badd47b27]
stable/6.12: [a0cbb20bb188bd8c5e13756c1a56355cc70a6f37]
stable/6.18: [6e1501698b5931d525ba013c7ce1ce77e5743570]
stable/6.6: [75f16e09c5eccf39f938e064d495d3f6c5ff1ddb]
stable/7.3: [ba948099f373e4201e7d45b23afa5a6979870747]

CVE-2026-156748: usb: gadget: f_phonet: don't call gether_get_ifname()
on a non-u_ether netdev

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156748

Introduced by commit 8340874 ("usb: gadget: f_phonet: add configfs
support") in v3.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee7b2cade62ff4565049b0abdd6359645fb7999b]
stable/6.1: [4ac6bc6b7b5f400c6147cfa6e499ee836aad9ab7]
stable/6.12: [5c18aa36852bb422e0288dced248d4f2e4efd26f]
stable/6.18: [3acb4f9dd52d8fb5898ec350e1d6ae2dda659f28]
stable/6.6: [bf1646f39a15e0d376339a076b2cc3684e793d4f]
stable/7.3: [d2b42c80042ddc9c6946c4b06d3203e0993eb934]

CVE-2026-156749: usb: gadget: f_loopback: fix descriptor leak on unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156749

Introduced by commit 10287ba ("usb: gadget: always update HS/SS
descriptors and create a copy of them") in v3.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3b6b2bb5170c0840fa0f68d6106aa79152b7ef56]
stable/6.1: [37ed1c915a1f07c71e82addb6c5a23b143428d67]
stable/6.12: [bc12f9dd01e31353bf37a34aa0daf9bfbb7933e7]
stable/6.18: [a80f1867ac2200a05a24e08c9d28bbaa11e4a32d]
stable/6.6: [87bf1aff40b3f477052842d3b1bcaae0e6745bc8]
stable/7.3: [fe4e197e183113a8c6ad029e6e64a83b8214c430]

CVE-2026-156750: usb: gadget: configfs: zero-terminate Unicode property data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156750

Introduced by commit 7419485 ("usb: gadget: configfs: OS Extended
Properties descriptors support") in v3.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a7d9a926501ff2c7a11d5cbd86d20b305b71bea]
stable/6.1: [65125cc513d36790a9d4e3b0e012f82ee1171a91]
stable/6.12: [cd3852b88e3b5260ba1edc71239c3d53c5bd0e7d]
stable/6.18: [fd02570cfedf482d55b3ad6f90c1ef0e31f50202]
stable/6.6: [1815df1f74245a93d5be01473b40abd7d90a6f1d]
stable/7.3: [6b2a63235e177817707455d850754071e770df37]

CVE-2026-156751: usb: core: hcd: Skip PHY rollback on failed autoresume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156751

Introduced by commit 178a0bc ("usb: core: hcd: integrate the PHY
wrapper into the HCD core") in v4.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9d8f8d4d28261bd122afa458d5fabd3323b94c79]
stable/6.1: [e5f2995fd70510683c7f47cc7115048c9fb192ce]
stable/6.12: [791bda7c55e5d877daa71ab1a26ca36272ad1eec]
stable/6.18: [b8e54b9688ed7f0e028f4d6a0b4d23cb6ab88d8f]
stable/6.6: [7d83c48954bf13cc703c12df0da3f17b05e67531]
stable/7.3: [fbf1f11a385546cc5fc38ff7140f785d5fb86831]

CVE-2026-156752: usb: hcd: Cancel BH giveback works on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156752

Introduced by commit 8fea0c8 ("usb: core: hcd: Convert from tasklet to
BH workqueue") in v6.9-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9c50cfb39a4b73ba5eba4ec822d46bb1f2f84d88]
stable/6.12: [68a1c666c499090aad095b26aab3d490fcf42e4e]
stable/6.18: [1121b9d5b7e1bb7247f456ffd37bf462345f8946]
stable/7.3: [6d8d07118183d49f8e38b5f086b99d2322aef1da]

CVE-2026-156753: usb: gadget: tegra-xudc: Disable reset delayed works

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156753

Introduced by commit 49db427 ("usb: gadget: Add UDC driver for tegra
XUSB device mode controller") in v5.5-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e2fe662f2f10f1f46a1b00611b73411760609ed4]
stable/6.12: [9613a2c429c38b5b6d4be6ab6d22d84927d80dbc]
stable/6.18: [73e3a4769853c1a08e812ff03635b1f7917c6da8]
stable/7.3: [c38f8ec67508dde54a2c9c9f9d93a5787ef664c4]

CVE-2026-156754: usb: gadget: tegra-xudc: Unregister VBUS notifier

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156754

Introduced by commit 2582d62 ("usb: gadget: xudc: Refactor update data
role work") in v6.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [21fcab32394fed89c89e2a2a80e81b6af315b7c1]
stable/6.12: [faf294916de6378c0bf1ef0d85cbce7c5bf1d751]
stable/6.18: [1dc8d31c1344ea9ee149c9d38ba70ab5aa0cbbe4]
stable/6.6: [9d5850b43ce1a8b6d48cb00396c70d35ef32aca7]
stable/7.3: [1305912c3d67f4b8f09e7b71441c94eb2f829e0f]

CVE-2026-156755: usb: gadget: u_audio: call period elapsed under the stream lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156755

Introduced by commit 773e53d ("usb: gadget: u_audio: remove cached
period bytes value") in v4.18-rc7.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d16f1dbf64a44271f6d247148fd602299edb09c2]
stable/6.1: [0290792201d08623e89f528054ce5cbf6183203a]
stable/6.12: [486027555c1d476a86ba873c55d355843f7d7e40]
stable/6.18: [0405719962cb9203c4876c030e0bc1acb5282a96]
stable/6.6: [b6e421655c33115a3fbf22d84245737585202783]
stable/7.3: [45cd93d53436ea4e176af6238bc7f3567e1373cc]

CVE-2026-156756: usb: gadget: u_audio: don't exceed maxpacket when
adding a residue frame

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156756

Introduced by commit 9bb87f1 ("usb: gadget: f_uac2: send reasonably
sized packets") in v3.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d14ac98f16a6bcb9d0b8ec49bfd39e4eef793c7d]
stable/6.1: [bd4ad72dc3fc556c5aef46bbf30057bc321708a3]
stable/6.12: [a78d484929b0f528696fbf87ca57f7c4a8fc426c]
stable/6.18: [1eaad3409d6025d0f83d757078db218c2f4528eb]
stable/6.6: [29520d195ba494eeefb2067337294f9683045d1c]
stable/7.3: [15dbe6ff58a2f5bb78cd0381cc14263b9499a99c]

CVE-2026-156757: usb: gadget: uvc: fix oops on a premature STREAMON

Announce: https://www.cve.org/CVERecord?id=CVE-2026-156757

Introduced by commit 48dbe73 ("usb: gadget: uvc: set req_size and
n_requests based on the frame interval") in v6.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e97963853647730d1bfa170afd95c30a683b6f02]
stable/6.18: [100af549978ae228db8d944059738b348906a836]
stable/7.3: [515ca5e5ccc662b06185e35a0f76706a5b679c56]

CVE-2026-157350: usb: gadget: uvc: fix dwFrameInterval array leak on
frame removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157350

Introduced by commit 46919a2 ("usb: gadget: uvc: configfs support in
uvc function") in v4.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8709574b038995b47a473dd4073ee62baf02f87c]
stable/6.18: [8df32e70c3d82b299dfcd5b68344e37ba7f9197b]
stable/7.3: [4b7dc8b4910360ca6cd5d97f720ad2a9ddbfb056]

CVE-2026-157351: usb: gadget: uvc: fix use-after-free in uvcg_extension_drop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157351

Introduced by commit 0525210 ("usb: gadget: uvc: Allow definition of
XUs in configfs") in v6.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [640c2b7b2d5f215d76a670048ab1dc174400097f]
stable/6.12: [40762b7b6aee205d9a558d197dc51ad7d8ce5f00]
stable/6.18: [1c5ceedb870a7a16eacd1b4dad510c57b9ab689f]
stable/6.6: [19e023bcc34200360e78d36bd439dd0bef26183d]
stable/7.3: [4d3bac8b5f8d461941e926f412fcf0a9679aa29c]

CVE-2026-157352: usb: gadget: uvc: reject zero interval in uvc_v4l2_s_parm()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157352

According to the .vulnerable file, this bug was introduced by commit
48dbe73 in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [087ed08145e406535a6613aef5607ceef2ade518]
stable/6.18: [83478fe37bd5c74c60e5d626d3dd201f3c91d304]
stable/7.3: [7bf21940a0dd073afcb6d097eaf11949df53e594]

CVE-2026-157353: usb: mtu3: Prevent dr_work rearm during teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157353

Introduced by commit 18cfd7b ("usb: mtu3: rebuild role switch flow of
extcon") in v5.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [814360eb865c185bc01fe1ce7df7c8c7d5bb7375]
stable/6.12: [79dce03a27fd0df5bfcf161e193c1e234dfa28f9]
stable/6.18: [6805ec37488580aa7fd0de6b9c279ab6936c1783]
stable/7.3: [beb38a614a0b2159e415abf972c56ecf291c6eb0]

CVE-2026-157354: usb: pci-quirks: abort xHCI handoff if MMIO is inaccessible

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157354

Introduced by commit 66d4ead ("USB: xhci: BIOS handoff and HW
initialization.") in v2.6.31-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [187b32cd9db4d514b3062ac6647c105ef6a12d15]
stable/6.1: [1eb5fbacff8504db1c6f77e6a831dc571d162c0f]
stable/6.12: [27359f94dd77d2c49c7bfbc8b3dfb1b65c214298]
stable/6.18: [50d1704c35cd12f6e184a80fdd1e748e6eb0f822]
stable/6.6: [72bdc29810b26e1de1216724312ed5e5cfeef8c4]
stable/7.3: [e4da2c7e89ede79b4ecabb383454fd0582fea329]

CVE-2026-157355: USB: serial: mct_u232: fix NULL-deref on open() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157355

Introduced by commit 3580718 ("USB: mct_u232: clean up read
implementation") in v3.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [748ea6c389c01af93a1d372876ab4176e3f0a916]
stable/6.1: [8fa3b8314bed1f0501a50161c721cc26529f2c48]
stable/6.12: [61815166e52b84976e3004ee2b07c2994819714f]
stable/6.18: [b6479eb9565ed9f75e069da53aa78e48f9fc94c3]
stable/6.6: [db91f88228302683d22e7fec9a5ed439ee670462]
stable/7.3: [5d843c514b40d825b030a82499b9150a045bdf3f]

CVE-2026-157356: USB: serial: f81232: drain work on failed open

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157356

Introduced by commit 87fe5ad ("USB: f81232: implement read IIR/MSR
with endpoint") in v4.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d091d9a05f78af9332785f1767467a0a88d24233]
stable/6.1: [9f9e53446e61305b89931f186d4444d3a04871e3]
stable/6.12: [dc2cc6dbd6cc687c0977dc604cacc1975fddcecb]
stable/6.18: [0928a598b3e03ab0f1c57bc053bb690b1b3f3b6c]
stable/6.6: [abe02324db140da1ac44ab421a65a8d7f923a4e4]
stable/7.3: [7823848c856c71200a03016348a4235e0909277d]

CVE-2026-157357: vsock/bpf: do not count psock->ingress_skb as data to read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157357

Introduced by commit 634f1a7 ("vsock: support sockmap") in v6.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [68ece668d3d2b886f7bd7a81e1775661b9e27f4c]
stable/6.12: [1a7c9bd4a60ffb53e618135c6e158595a239cbd9]
stable/6.18: [871d300e2cd6546f6dbe978de2d10ca3aac40314]
stable/6.6: [905da41ca965481efea21e5b4ff986958d540808]
stable/7.3: [1ac05d54399189d0e655160412dc70c94180335c]

CVE-2026-157358: xsk: initialize the struct netdev_bpf passed to ndo_bpf

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157358

Introduced by commit 3d57b2c ("idpf: add XSk pool initialization") in v6.18-rc1.
Introduced by commit 091a3b6 ("gve: Use extack to log xdp config
verification errors") in v6.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [f973fc680174260d7338d6249b815bb4f088265a]
stable/6.18: [e404c79541cd0ed795d578dc1c693d9c0320b11b]
stable/7.3: [340a859bad3211efe0325dc4a715435427dc6403]

CVE-2026-157359: workqueue: Fix stall on pending pwq with no inactive work items

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157359

Introduced by commit 5797b1c ("workqueue: Implement system-wide
nr_active enforcement for unbound workqueues") in v6.9-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [587aacc3f2b9c29cd9ded3f20b223f4357f50789]
stable/6.12: [8dde808bb6fe54f35b75882ddb53fff29501451b]
stable/6.18: [8a67b3b464fe259118bcba1202ede679e6486764]
stable/6.6: [6741dd3fd38e47c08bc39d11ef5fa141fa6d0441]
stable/7.3: [0d72b3213a0a068fe062e63f7a7e9ece70b9b583]

CVE-2026-157360: drm/xe: Reject vm_ops->access on BO mappings of an
unplugged device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157360

Introduced by commit f85dc3c ("drm/xe: Add xe_bo_vm_access") in v6.14-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62279a76302ad4a16b277037b09be12eb6a1f867]
stable/6.18: [0001b71ebd1a87c6cc9d3b3df8851a03d6a5582b]
stable/7.3: [5a1a10b78c4b0e435115b0521597d349fec1507e]

CVE-2026-157361: drm/xe/oa: Use the drm device address_space for the
OA stream fd

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157361

Introduced by commit 41255b2 ("drm/xe/oa: Use drm_gem_mmap_obj for OA
buffer mmap") in v7.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2b96a739d0d17647607c678d61af7596725856b]
stable/7.3: [f268e9c98bb521956e2d3c7380536a655c11ac36]

CVE-2026-157362: drm/xe/oa: Ignore a HW tail pointer outside the OA buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157362

Introduced by commit cffd778 ("drm/xe/oa: Enable Xe2+ overrun mode")
in v6.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b0cdb88f0fc82a4ea1da2793b45b7001f6e2233]
stable/6.12: [138df58541e63be84ce9b1adbb2e0a60378578b0]
stable/6.18: [eb4bec62540344f4edea36206f4788db5fd87b6d]
stable/7.3: [ca75bbd439e9b2db88c22fc05b8e7d0727c63293]

CVE-2026-157363: drm/xe/vm: restore userptr invalidations on VMA op unwind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157363

Introduced by commit b06d47b ("drm/xe: Port Xe to GPUVA") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f2f8677e35a3542cb35270fefffc4742a65f056]
stable/6.18: [3dc04aec6b572fa9ef71598502cf6378388833ba]
stable/7.3: [0722e753db2eaa99fb439347b39edcc602eccb1a]

CVE-2026-157364: drm/xe/vf: Free preempt fences on rebind worker retry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157364

Introduced by commit 1faeeea ("drm/xe/vf: Avoid indefinite blocking in
preempt rebind worker for VFs supporting migration") in v6.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f892fb26089efa82fcd278cd3a92e8f2dc493a48]
stable/7.3: [e025d94d159f0c574b671918c32d84649641517f]

CVE-2026-157365: drm/xe/sa: allow callers to specify interruptible
suballocator waits

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157365

Introduced by commit dd08ebf ("drm/xe: Introduce a new DRM driver for
Intel GPUs") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e825028ae19d6cf6af47ee2105c6a7611fc68bf9]
stable/6.18: [8f1a98cd7c4718edf19f309b7ccd1a3230d197f2]
stable/7.3: [806ba90c41a07af8138e5c30d073e38b495a115f]

CVE-2026-157366: drm/sched: Prevent overwrite of non-existing timestamp

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157366

Introduced by commit f7fe64a ("drm/sched: Split free_job into own work
item") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a18ae57cfd01f72fbab3182d7c034956694bcd55]
stable/6.18: [f9433d83ea862860d96d1a62aa159083b481a3f7]
stable/7.3: [22d48ed4cee0f10a06fb62d2909ec2a53fe21865]

CVE-2026-157367: drm/nouveau: Clear fence channel in no-signaling path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157367

Introduced by commit 29ba89b ("drm/nouveau: rework to new fence
interface") in v3.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [91b0c2dc7d3b958e954ce0cc6479545c91290670]
stable/6.1: [076958f4cd4c013dcea5c33bb63e4c18fab1ea33]
stable/6.12: [9a5d60405c48ad18dfb41547b9653554c3088125]
stable/6.18: [826422308cb0dc95e76b02b66966b0a6e8e4e806]
stable/6.6: [83a6f8368335431e7323e3a53e074ba5d48f8d32]
stable/7.3: [e6327646bde72ac1041ea2d0aa9a27d2d957e0ce]

CVE-2026-157368: drm/nouveau/disp/nv50-: don't divide by zero when the
DP link is not trained

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157368

Introduced by commit 3147ce0 ("drm/nouveau/disp: move link training
out of supervisor") in v6.7-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [449c2357bad7868654a987423f2d73ceb5f809a7]
stable/6.12: [baec58337600e85597343dbcdd0a535b85d8a4c3]
stable/6.18: [0273632b9308d51cb08b2e7e8cfc63366fb4c4a3]
stable/7.3: [84362a58377a7fb1a55582421c6488a92866158c]

CVE-2026-157369: drm/msm: Check drm_sched_entity_init() return value

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157369

Introduced by commit fd17713 ("drm/sched: Account entity GPU time") in v7.2-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [91de241e22f52a3ac44634e68133306444587231]
stable/7.3: [26d2bf6143e27a4b38cb8ef342412df9bd5f13f9]

CVE-2026-157370: drm/mediatek: Keep the mutex node reference across
deferred binds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157370

Introduced by commit 119f517 ("drm/mediatek: Add DRM Driver for
Mediatek SoC MT8173.") in v4.7-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1b1dbdb20548d5f100b00ac14eed793196a9d2ff]
stable/6.1: [10013b751eeae5c82dcbf2b777fad227e839a0ae]
stable/6.12: [1e067ca78eab51880ecdab9b03372738bd924bba]
stable/6.18: [6fcc23bb75bfce4e0b9000c33167b43daaf9f860]
stable/6.6: [00171aacf84a68f9337c5d8dee099c3f6019f2a3]
stable/7.3: [f3debed7da147dfc947563523e40657a47c6c308]

CVE-2026-157371: drm/imagination: Don't truncate the layer count in max_rts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157371

Introduced by commit 6eeddda ("drm/imagination: Implement free list
and HWRT create and destroy ioctls") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [502ea48d0d8fa5dd0c31dc449efb3d82deef8efe]
stable/6.12: [ab649208a9f31a7f7556792115ad8d9958320008]
stable/6.18: [fee3c6be08ec4db35d4f4f067f8913f348b135b0]
stable/7.3: [53951d226e1604863b5e7f28f4d4594709283568]

CVE-2026-157372: drm/imagination: Destroy the common FW object when
HWRT data setup fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157372

Introduced by commit f1f55ed ("drm/imagination: Fixed oops when
misusing ioctl CREATE_HWRT_DATASET") in v6.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [804817b9b4fba26c12fb8eb4edad4d4b99a2d848]
stable/6.12: [8bad2b55f26c0a708ab98b540b9fed8269564d6b]
stable/6.18: [02c41595c5e4a056a5ab0e7b3718b7876ca4e5e7]
stable/7.3: [e75fd93a06fbee04753314eebba8e09c688a4a0d]

CVE-2026-157373: drm/i915: Reject relocation writes to RO userptr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157373

Introduced by commit 0b10076 ("drm/i915/userptr: Enable read-only
support on gen8+") in v4.19-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [236c9d89ca546c554ba19ee5b2caa66ec236b0b1]
stable/6.1: [16cb44c6cf8431fd23e5eae1337cd643b44535a6]
stable/6.12: [0756b583ba86cddfaee9de299b3987bada033b1b]
stable/6.18: [b7e28664ece614ecaabd6e227af0fe7fb7af08d1]
stable/6.6: [599334544632106a6f75d6021a17fde8f2ec70dd]
stable/7.3: [57639ece6199787bd4bf4dc288318c6acecc1385]

CVE-2026-157374: drm/i915/gem: Free sg table on failure to acquire second folio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157374

Introduced by commit 957ad9a ("drm/i915/gem: Avoid iterating an empty
list") in v5.9-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4d6c459103197d6a7fe77919b11cf2c682fdc0ed]
stable/6.1: [c67443dcba8c20428a77f2ece446b347e4a09d54]
stable/6.12: [d61778e8b7c1fb61b292fb8310d25026b0438557]
stable/6.18: [fe944dd5e217e370a8ccba3787e01cabda9634ce]
stable/6.6: [09e8ab6190eb1d852ed88132bf407d5c76331f4d]
stable/7.3: [367fc4edf534c0b2f79710ab96d0db12a497fe3f]

CVE-2026-157375: drm/etnaviv: Check drm_sched_entity_init() return value

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157375

Introduced by commit fd17713 ("drm/sched: Account entity GPU time") in v7.2-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a422f9637735d07ea1d095cd203aed6a6362ce59]
stable/7.3: [ab8c66bf1f076ce0bc5616c0de9cf21984ad02b7]

CVE-2026-157376: drm/etnaviv: Release context id on failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157376

Introduced by commit d306788 ("drm/etnaviv: allocate unique ID per
drm_file") in v6.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f6764fb95e197944bdacfdc718a43d7fd6529ee0]
stable/6.12: [197f72d611676596820b152dd223018b7279600a]
stable/6.18: [848d65fcbf368991ae49e1229a9cdb71335302e7]
stable/6.6: [4600b5e8c77fe7a8e774a38e7e250015a39201f1]
stable/7.3: [066a93b94d5280a2192d80e414040722f93681b2]

CVE-2026-157377: drm/amdkfd: lock event_mutex while counting events for CRIU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157377

Introduced by commit 40e8a76 ("drm/amdkfd: CRIU checkpoint and restore
events") in v5.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e9f81dc09014e736bbd86ea3f197006eb9a76e5a]
stable/6.1: [7d3b70f04c4e6c9a983f354f28c06cd6adc88e7e]
stable/6.12: [aa8348752da0e02f1e463422e77aece99e503178]
stable/6.18: [7fc988de1d3c47c7a098f90e892d3c56d48f6657]
stable/6.6: [362f76c8df8cd785f068ab6f580c5c7cf4a739b4]
stable/7.3: [44a443d4c3b497246ca6e77d05e81f50d1eda3c4]

CVE-2026-157378: drm/amdkfd: invalidate destroyed events and track all
active waiters

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157378

Introduced by commit 5273e82 ("drm/amdkfd: Improve concurrency of
event handling") in v5.19-rc1.
Introduced by commit 34d292d ("drm/amdkfd: Asynchronously free
events") in v5.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5935007cb10431d878b45a9406c2aae23ae1f199]
stable/6.18: [8ed3f76568708b495dffbb3e555d1b86dfcde84b]
stable/7.3: [ece37a683664cb0f9ad5fb847f72f7cf2f7bac5d]

CVE-2026-157379: drm/amdkfd: don't give a GPU access to SVM ranges when no VM

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157379

According to the .vulnerable file, this bug was introduced by commit
f80fe9d in v5.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f5afbdc590016b17aa66ec8ed6b20bfe884d9e02]
stable/6.1: [e45b4d89afd3ae708ad2e184af54ea11f380de18]
stable/6.12: [3dc2501ae9981a458fe815357e8ec95a061e16ab]
stable/6.18: [f253ceb0871543f4dde6089f3f94e03453c03738]
stable/6.6: [ee1b27774d48cba72eaee7dc757abe79ffbcecbc]
stable/7.3: [12a418e4fff8a61d607dd2f24b419f35021883c3]

CVE-2026-157380: drm/amdkfd: Check ownership of device pages for DMA mapping

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157380

Introduced by commit 1d5dbfe ("drm/amdkfd: classify and map mixed svm
range pages in GPU") in v5.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4f29c96e9f07f62aaf2656c62629b39ed569b2cc]
stable/6.12: [e6feebe0bc6c0ecd98401da75dd8ca582aff2193]
stable/6.18: [709b85245be96507b7c55b55475106c18342ee5b]
stable/6.6: [18031cac9abb7fac28dfbabe92533f9f4bdf0d10]
stable/7.3: [4afc09794f034dc7d99a9a72ec9beeb84664ed9a]

CVE-2026-157381: drm/amdkfd: Correctly handle multi-xcc mqd size in CRIU restore

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157381

Introduced by commit f19d808 ("drm/amdkfd: Check bounds on CRIU
restore queue type and mqd size") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [8a37614bcd382da36337a271b8945d0dc0cdb111]
stable/7.3: [9f288f69f8c12e0f9701223950bc6534df78a63f]

CVE-2026-157382: drm/amdkfd: Swap order of svm_range_dma_unmap_dev and
migrate_vma_finalize

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157382

According to the .vulnerable file, this bug was introduced by commit
0b0e518 in v5.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e88805eec2975dccf772d77c33c12da08b5305cb]
stable/6.18: [0fbd75493285ff3a80d715ae86c5a2b12202fde8]
stable/7.3: [ddd7159e8c48be3fb00017f46c6620b40f06e5c8]

CVE-2026-157383: drm/amdkfd: return the memory violation data to the debugger

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157383

Introduced by commit 2b36de9 ("drm/amdkfd: add debug query exception
info operation") in v6.5-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [57737b8f4dd23ead54a09f68c079d8ea0eed79f3]
stable/6.12: [9d7074256ad0b0b6a3dc7c041ee747288d7c82c5]
stable/6.18: [2d18d171429a1254a4c7202d0fd7b73a0f02eceb]
stable/7.3: [bd34ccb6e4c237d94f45b3ea0f9438e6cceb7d14]

CVE-2026-157384: drm/amdkfd: fix use-after-free in create_process() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157384

Introduced by commit 3248b6d ("drm/amdkfd: Use mmu_notifier_get") in v5.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [389ce3e5088d5156921fba809f759dc778d834b4]
stable/6.18: [f46afee7135496837a06517ef6b9997723946428]
stable/7.3: [c7112fd031a77c6fd439226a63623d1414a7c2e4]

CVE-2026-157385: drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157385

Introduced by commit 0ed704d ("drm/amdkfd: Handle lack of READ
permissions in SVM mapping") in v6.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [4731720b3dbc02990a08326afbb7beb0e1dde9f7]
stable/6.12: [a55e0790a7a2bb6978f7047cf3022e912fa66fd1]
stable/6.18: [c4d5d803bc59ff550e4e6c515f51d52a13fc5d6c]
stable/6.6: [00ce31238d6e52e2450ff260cfcfbb335c40d67a]
stable/7.3: [746d9664e6c4dd6b9106090951045f7d8ca76ff8]

CVE-2026-157386: drm/amdkfd: Fix context ID cleanup after failures

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157386

Introduced by commit fac682a ("amdkfd: identify a secondary kfd
process by its id") in v7.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [85071c568b1630dc1fe78e35a051c587c45eca4d]
stable/7.3: [b767f0cf89b589b54fbb0563734ef0f7ef4a57a6]

CVE-2026-157387: drm/amdkfd: Fix a race issue at
svm_migrate_copy_to_ram() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157387

According to the .vulnerable file, this bug was introduced by commit
48ff079 in v5.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [affd5345aa4fbda5cc51c5be64958a0dafe851c4]
stable/6.18: [9d5c6481299dce84eddbfd33655ebed4e0d64e5a]
stable/7.3: [0ff9552defb039a1cec3d202a23efe8e300cd78a]

CVE-2026-157388: drm/amdgpu: wait for queued user submissions at suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157388

According to the .vulnerable file, this bug was introduced by commit
049fc52 in v4.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1d54c8ddb6669ffc9136e87ce03129f90df3cf9f]
stable/6.1: [8eda5e91414ed708c32f0141eee9f86453e4346f]
stable/6.12: [c8337a795f47f058f14e5b3b3c69771fa581a9ef]
stable/6.18: [46654b1d5a1c5c382fbee1fc260c953aa52d4b7d]
stable/6.6: [7d5f4f70895a9d85c64ec96800687c8fa25f030c]
stable/7.3: [1ea61947d627eab5b939b4e9c77aba232b1b4ce5]

CVE-2026-157389: drm/amdgpu: unlink userptr bo_vas under the notifier_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157389

Introduced by commit b6444d1 ("drm/amdgpu: fix calling VM invalidation
in amdgpu_hmm_invalidate_gfx") in v7.2-rc1.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [07b8608a4c3564bde3d4e48a4cf5ed0ea099d037]
stable/7.3: [949592e8f06e3c37246626a6759632cd3e229ca5]

CVE-2026-157390: drm/amdgpu: skip PCI slot reset and resume if the
device was not prepared

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157390

Introduced by commit 785c536 ("drm/amdgpu: Release reset locks during
failures") in v6.16-rc3.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9d588a01e5d7a42c4a77bc3229718a609e16726]
stable/6.18: [e8b47f79ae1bcfd8c34f0ec9829d7f658499e1fc]
stable/7.3: [20082f2ce02098d693dbb82a25c806d0cb8ae285]

CVE-2026-157391: drm/amdgpu: reject userptr BOs at address 0

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157391

According to the .vulnerable file, this bug was introduced by commit
1c82449 in v7.1-rc6.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [969fb2be04314c2d0f9071ab511d8ab71035cd05]
stable/6.1: [baa4d3b5e08b6826edc968f86e98fc2b758441dd]
stable/6.12: [f993381b23c03550af583ca9df87fa20835da935]
stable/6.18: [db2a55f0cb2dcfd12f2f3e3b6ec357b9aea08b00]
stable/6.6: [1d2ac99bbd407f2f82d311f2566a4b9daf97889f]
stable/7.3: [ce4aadd3da1c753539f594369509d3019781e17e]

CVE-2026-157392: drm/amdgpu: Fix potential stale ACP domain on
initialization failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157392

Introduced by commit 57be09c ("drm/amdgpu: fix multiple memory leaks
in acp_hw_init") in v5.4-rc2.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [58a022995ceca386bbba352fb29f04c8e4a58f13]
stable/6.1: [e0411a9bccc70cfab600af52b96fe2865773fb7e]
stable/6.12: [a75b1e4fe4b9ce56e6357a35c67abdd4ed86f45e]
stable/6.18: [9c7faa7918ab85c23f2471b1d14296f0b076f4c6]
stable/6.6: [77989b2f60f5b6ce2f175f5d10255043f7ac45de]
stable/7.3: [63dc46971311a7c3a9659ee15545cd5ae075b2fc]

CVE-2026-157393: drm/amdgpu: keep the commit padding when re-emitting
submissions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157393

Introduced by commit a17ef94 ("drm/amdgpu: rework ring reset backup
and reemit v9") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4da6437456f0ccefba9a2dea98ec25a72372eaea]
stable/7.3: [8445b9b5334e49236ca55496e4989197e543cdee]

CVE-2026-157394: drm/amdgpu: initialize r in amdgpu_vm_bo_update()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157394

Introduced by commit bc56678 ("drm/amdgpu: stop syncing PRT map
operations") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a66d93ac6e1cc40db3daf2dc5c1d66fb14e08e44]
stable/6.18: [35703ff3891258b0cd6ae967eed6071ef7516807]
stable/7.3: [380798dbbcc07f654ad7b1aed9e51445964b653e]

CVE-2026-157395: drm/amdgpu: initialize r in amdgpu_ttm_clear_buffer()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157395

Introduced by commit 23bd7e6 ("drm/amdgpu: get rid of
amdgpu_ttm_clear_buffer") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [89abac69b89bcb7c11c0bb4038e012a8c03d590b]
stable/7.3: [0268d447cb87d7d950d6049440e7544ab5495cfd]

CVE-2026-157396: drm/amdgpu: fix NULL deref in error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157396

Introduced by commit 8473bfd ("drm/amdgpu: fix error handling in
amdgpu_vm_init") in v6.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [677cb870c2be354109597428f9d8651208465877]
stable/6.12: [aba87c5ecabc5a92aa795fa7225c1fd404528339]
stable/6.18: [2d0c0b95fb1cb24a6d92708315c45feffd6eff5b]
stable/6.6: [1cdab5cae9965253982c033ef05385e7c5905b00]
stable/7.3: [098ff4c5263fb9525526980d6ea623d7b13bc810]

CVE-2026-157397: drm/amdgpu/mes: keep the RS64 context slot bitmaps
across MES re-init

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157397

Introduced by commit 4ae2e53 ("drm/amdgpu/mes11: get MES process/gang
contex size") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e28daba76453f5e2180f557c7211d25c269a489f]
stable/7.3: [2cb040cafebfbe361fbb223cb161ac2009c52611]

CVE-2026-157398: drm/amdgpu/gfx9: deactivate all compute HQDs before
MODE2 on APUs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157398

Introduced by commit c3988a7 ("drm/amdgpu/gfx9: Fix Ring and IB test
fail after mode2") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [851fb23c38be595f9255a4245a0c3c38869f0d36]
stable/6.18: [959cea6746ca1ca538c4e3cf9a9f54ff3f6457af]
stable/7.3: [d37478a2057826365eae22dbb60dc6e66b2ae149]

CVE-2026-157399: drm/imagination: Fix the value of
ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157399

Introduced by commit a26f067 ("drm/imagination: Add FWIF headers") in v6.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c8f6ef3d41ea781227869e11a625a6fae574af57]
stable/6.12: [5eafdcadceba92ecad44d0a7c82b875370da2076]
stable/6.18: [19a69fade3c35235fbc364138e8226cb76a2dfb3]
stable/7.3: [bff166992f4d85c95b442b56948339d49b3a0ddc]

CVE-2026-157400: drm/v3d: Fix double free of query arrays on parse failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157400

Introduced by commit 9ba0ff3 ("drm/v3d: Create a CPU job extension for
the timestamp query job") in v6.8-rc1.
Introduced by commit bae7cb5 ("drm/v3d: Create a CPU job extension for
the reset performance query job") in v6.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c986bc5918cbbb438eb57211c9d0b3de2878cd0]
stable/6.18: [7963c12f7de3c81574d0d09ac1ae421dbc2742d7]
stable/7.3: [263088484caa9f50e2887a0a205f17de80e12d63]

CVE-2026-157401: gpio: mpsse: return -ENODEV when the USB interface is gone

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157401

Introduced by commit c46a74f ("gpio: add support for FTDI's MPSSE as
GPIO") in v6.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad0efeeaea17057249a7fd126df141115fbcba2d]
stable/6.18: [b20c9764de925b414f1e8b646bf71354e416bb09]
stable/7.3: [d44fa0797ab2dc64e66d5e551e487b4f1a5255d4]

CVE-2026-157402: gpio: cadence: Restore irqsave locking for the
generic chip lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157402

Introduced by commit 76045e9 ("gpio: cadence: use lock guards") in v6.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e78236a3cada1e34587aa9bc6e31130b91827ef5]
stable/6.18: [473887901a7afe95a3c42d3ad71a93f6e0f5f692]
stable/7.3: [240a59d14357560864513a7cbdd41eee46f80b78]

CVE-2026-157403: gpiolib: fix kfree() of an error pointer in
for_each_hwgpio_in_range()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157403

Introduced by commit 6fd9c99 ("gpiolib: use gpiochip_dup_line_label()
in for_each helpers") in v6.8-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [78fe71a32ccefb0196fcb640fed41707fdaeb9ad]
stable/6.18: [db3cff49261e5e1481866b326c2fafc300734932]
stable/7.3: [d179b4f33512d5f301213e2d878703199708ea3c]

CVE-2026-157404: gpio: cdev: fix memory leak in lineinfo_changed_notify

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157404

Introduced by commit 1feb5d3 ("gpio: cdev: fix kernel stack leak to
user-space in error path") in v7.3-rc5.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [b7ec917b515d0d3cdafc248d7b823b408ee1181c]
stable/6.18: [0209261e0c847b7db967b6b522c92fbf40882997]
stable/7.3: [21f7c4d5a2b0aa2ed5b7428eee58571e8078d385]

CVE-2026-157405: gpio: virtuser: fix one-byte overflow in lookup entry key show

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157405

Introduced by commit 91581c4 ("gpio: virtuser: new virtual testing
driver for the GPIO API") in v6.11-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [51bd7c3f245efbc473af8a631d73fe0e2f01ed8a]
stable/6.12: [de75913d42e410d375015075a82ddde4e1d9ca35]
stable/6.18: [d197f4e39db8ee48256c6b123e0e4e51fcd65c44]
stable/7.3: [11cec00618a75045618053474499fbfa2c6bb0d7]

CVE-2026-157406: gpio: sysfs: free the chip attribute group name on unexport

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157406

Introduced by commit 4fa9322 ("gpio: sysfs: export the GPIO directory
locally in the gpiochip<id> directory") in v6.17-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ba3a9580adaa9ad1cf7b0af497934f3d7496307]
stable/6.18: [1e90e95e6b953525c908074a5d43f9b3086e1ced]
stable/7.3: [5d0b5314794d98691bfc38e1f2fef7a58c94e9fd]

CVE-2026-157407: gpiolib: let the character device free its IRQs first
on chip removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157407

Introduced by commit ec8b6f5 ("gpio: free irqs that are still
requested when the chip is being removed") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [93552fdc4a400ed2742f57502c42439a4b7da293]
stable/6.18: [eb2e2b721827fd450b7ee68c50aa583eea608106]
stable/7.3: [a8a1b86c498da4b070b75d7c1f0c3b1f0d49a7a5]

CVE-2026-157408: gpiolib: cdev: don't leak the IRQ name when the chip is removed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157408

Introduced by commit ec8b6f5 ("gpio: free irqs that are still
requested when the chip is being removed") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [f46725141e3db9bfd7531a039e15171f7326135f]
stable/6.12: [5418993ad5bab286b42eefdcce39798f024997b3]
stable/6.18: [2105987fcec06dd6d94cb57a271c36b845b37c4f]
stable/7.3: [904b288d53d4ea101d5fead93e1b1616f3868e1f]

CVE-2026-157409: gpiolib: cdev: do not free line IRQs again after the
chip is removed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157409

Introduced by commit ec8b6f5 ("gpio: free irqs that are still
requested when the chip is being removed") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [dceb3a75ee3300d98ecc6d1bfd1b45ef14fb5a13]
stable/6.12: [e08863f31e5f7bcfae5eb2c4c4e10ff71059e1f6]
stable/6.18: [cf6b1a4fd69bbd5be75a46d3617d56f3d26f52f4]
stable/7.3: [43aa817e4edd1bfa2bef623ea6bc4f7303c21eae]

CVE-2026-157410: gpiolib: cdev: don't sleep in the SRCU read section in read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157410

Introduced by commit bdbbae2 ("gpiolib: protect the GPIO device
against being dropped while in use by user-space") in v6.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [a3a1dbaf7460ad69d3c8d01d42832411531bc4d8]
stable/6.12: [c4d8f46442bb0d0e81732cc2c6a17527662752b9]
stable/6.18: [3b856cc7cbf893d20d20a57ff55ee9876d351214]
stable/7.3: [e625785194e0b53790cdfef7bc276592e3e3ecae]

CVE-2026-157411: usb: phy: gpio-vbus: free the interrupt before
cancelling the work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157411

Introduced by commit c2344f1 ("USB: gpio_vbus: add delayed
vbus_session calls") in v2.6.30-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cee5aea1d1e98c1e29d74a72058013eb1cfec4f4]
stable/6.1: [aed2f09a210f641148f139161bda3c025723d5c1]
stable/6.12: [9c7db94c3fc21eee0d929d6c40b9fbe5321477c9]
stable/6.18: [871adb42a2ca57e584856c1019fea81b306f874d]
stable/6.6: [6b5a5e15150d10e6f93d72c6bcb6ca8711ab750e]
stable/7.3: [70483909af397a3f0cdef257a91095370a02f8f6]

CVE-2026-157412: tee: fix page count in register_shm_helper() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157412

Introduced by commit d5cf5b3 ("tee: fix register_shm_helper()") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [12f2ff98369b3b1072e8ceb98f3bdc13154304bd]
stable/6.12: [2bbc098b135feaf754660332fe454f13675e94f1]
stable/6.18: [d749c33abdf6e15310c98197cf032674ba0cac50]
stable/7.3: [a58a94caaceb18950e7eb3730c19f8ec7c989f17]

CVE-2026-157413: tee: shm: don't warn on an oversized page array in
register_shm_helper()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157413

Introduced by commit 033ddf1 ("tee: add register user memory") in v4.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5]
stable/6.18: [1ee6c70d4d61aaf3be22a387fa6888a162ece273]
stable/7.3: [45c865c99d21b2b292fc39019f6e79104ea168e6]

CVE-2026-157414: tee: shm: sync DMA memory for the device before it is lent

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157414

Introduced by commit ab09dd6 ("tee: add tee_shm_alloc_dma_mem()") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a03553ffeb58e618b8938b11f59b8c8729f278c]
stable/6.18: [e4e95fdc90f70904ef4874c5f5711a5cfd6f2b23]
stable/7.3: [21cf445852420585de89ef2e46651a464b505350]

CVE-2026-157415: tee: avoid accessing dma-buf shared memory after put

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157415

Introduced by commit 146bf4e ("tee: new ioctl to a register tee_shm
from a dmabuf file descriptor") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [76313284b6a34ae7fde7ce18f815d25bdb1f5e62]
stable/6.18: [c5b63e5b45cde256a44701d06b8257d486c283eb]
stable/7.3: [7870493b2dce2159000c18e3c17acba9a50220c8]

CVE-2026-157416: dma-buf: dma-fence: Fix timestamp misordering

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157416

Introduced by commit 76250f2 ("dma-buf/fence: Avoid use of
uninitialised timestamp") in v4.13-rc2.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22b496b8716a7083d63357014918bd60b2af9121]
stable/6.1: [530a6cd480b4edc1b515a5066e2e29441a80b99b]
stable/6.12: [ae2d99cb3b635cc6d724145e4cda98c05abfbee4]
stable/6.18: [d7dcc279edbf9f4e2ad1dffa2980c9977b029525]
stable/6.6: [7bc0f3a4abe5482e7bf52db3107ee7ec7bf71bf8]
stable/7.3: [70356e25e364d480f67562a22ff274f47d1632b4]

CVE-2026-157417: dma-buf/dma-fence: Prevent misordering for error checks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157417

Introduced by commit d6c99f4 ("dma-fence: Wrap querying the
fence->status") in v4.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [878c885830ef004a32e8974c4d1ae14e2ea30c5a]
stable/6.18: [fc9e0070558f504a6152b8283942ace7d1301b3c]
stable/7.3: [75e6120dc82782f89cafd2abdbdedeefccb410ff]

CVE-2026-157418: efivarfs: fix off-by-one in efivar_validate()
variable name matching

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157418

Introduced by commit 630ba0c ("efi: Fix out-of-bounds read in
variable_matches()") in v4.6-rc6.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [044f27a852ba0658da793f9a45feb9474974674a]
stable/6.1: [91bdb2edb7e652db9ff1876abc886e419065b388]
stable/6.12: [9b28ac1503434bde53d1ef80d32a31afedc54648]
stable/6.18: [a305c33869956326166d50919e1fe8d4ac9b7828]
stable/6.6: [7e8f5806cdfc675b639b18cd44268af41ca955f4]
stable/7.3: [383e9a5a80e806f543a2cec25343e3ed299ae5cd]

CVE-2026-157419: efi: efivars: Don't dereference NULL __efivars in efivar_lock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157419

Introduced by commit 472831d ("efi: vars: Add thin wrapper around EFI
get/set variable interface") in v6.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8f8dc0d419fba286722611dae31119c48280c319]
stable/6.1: [0cbe94cdc724a6e61280ca0c5a04634f1a368cd1]
stable/6.12: [b6d879532aba094187bdec15f4547606c68dd594]
stable/6.18: [f52fceea0818201e34bf72d13869e7b4bface63f]
stable/6.6: [b2b0b1dfe718b2a98f5b904a704d8ecc72f69ec4]
stable/7.3: [34105364765a656523719cd175d181ace14cb36c]

CVE-2026-157420: efi: Don't destroy runtime workqueue on
efisubsys_init() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157420

Introduced by commit 98086df ("efi: add missed destroy_workqueue when
efisubsys_init fails") in v5.9-rc2.
Introduced by commit 13c6da0 ("efi: Allocate runtime workqueue before
ACPI init") in v7.1-rc5.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [7fdccfe74edc8fed4d11bd9d8e23d6442df393a4]
stable/6.12: [9a250c523c6cef3baeedd0ae3c2ab3c17b2ede4a]
stable/6.18: [82487a655e5f2704fccc7b3927ec53d1cb0b5b60]
stable/6.6: [c8fc4efc64bf4a7392a93d93d5d16b77cd5fcc87]
stable/7.3: [9f14ca8a380d42eee12d27d1ee945d0500c7e23e]

CVE-2026-157421: arm64: tegra: Make the NVDEC power domain a subdomain
of NVJPG on Tegra210

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157421

Introduced by commit 961e69a ("arm64: tegra: Enable NVDEC and NVENC on
Tegra210") in v6.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4521950c3ce2d0370f442eba8d5ee3316991856a]
stable/7.3: [8a9641622f918ba0b39a32365d21c05a56e95de6]

CVE-2026-157422: arm64: module: Use text-poke for late PLT/veneer emission

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157422

Introduced by commit 91b89a6 ("arm64/module: Use text-poke API for
late relocations.") in v6.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a7e632493acf33b7c17f922678377bc26b877d50]
stable/6.18: [da9f0b9242e2c53289353dee894f58f74da6c9da]
stable/7.3: [6de05f2978d88b57eec85c789ae94ef6cf68177e]

CVE-2026-157423: iommu/vsi: Unlink the IOMMU from its old domain under
that domain's lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157423

Introduced by commit 917ace8 ("iommu: Add verisilicon IOMMU driver")
in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ecceb7dba63cb63ca920f87bb43afaaf3a56c618]
stable/7.3: [665b1ea3b665878758b094902e14d6ad895bcbed]

CVE-2026-157424: iommu/vsi: Don't use the identity domain as a paging domain

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157424

Introduced by commit 917ace8 ("iommu: Add verisilicon IOMMU driver")
in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9cd3aa3d2bff8e797866ebbc3e9ac86b66fbe294]
stable/7.3: [d02f542c432fec46de9010898651f526ad01a81e]

CVE-2026-157425: scsi: target: iscsi: Queue login_work under sk_callback_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157425

Introduced by commit 25cdda9 ("iscsi-target: Fix initial login PDU
asynchronous socket close OOPs") in v4.12-rc4.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [1b495c4bf5e65c1707a1b789b382599e91f3ba33]
stable/6.1: [d1dd5c0ab733040d1df292a9a84c54863e3f15f9]
stable/6.12: [a0fa14e0b25ff5570a49fb4ddf76dcd0cea8ac3b]
stable/6.18: [56f2a9a67b6babd858fdb05a65fffaa404f6776d]
stable/6.6: [a52f8214d41bfb7f708cff693b6a9c12d8e568de]
stable/7.3: [13cd6c6a616fbdea1260536f58af8b9e34b98921]

CVE-2026-157426: scsi: core: Clear cmd->flags for terminal queuing error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157426

Introduced by commit 54bebe4 ("scsi: core: Clear flags for scsi_cmnd
that did not complete") in v6.15-rc4.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [ef6c90a59d5ca5d2cb3ec02b11b65b3407d36a23]
stable/6.1: [9d74014205f11e89ca6e0b640d517a8ea6bd78dd]
stable/6.12: [983c50f5773453bbb58fb3d2cd792af7b81d93ba]
stable/6.18: [4b489ef85dad21ae28e20ec657d9a465ecb766d8]
stable/6.6: [47a8cebc652290ed7958a13bae7537c694551bd3]
stable/7.3: [ebfe92d2ee5fc430941849e7510efc4f7360b67c]

CVE-2026-157427: scsi: target: core: Reject emulated data-in commands
with a data-out buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157427

Introduced by commit 05d1c7c ("target: Make all control CDBs
scatter-gather") in v3.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5024fac61bb1733f07a930ccfda9526be45fc849]
stable/6.18: [0c815c59d4a40eca5a0f429088e1f4c50a1be13b]
stable/7.3: [394385dd79bd150c7fdc5078055f4bf075f0fe4f]

CVE-2026-157428: scsi: ufs: core: Disable exception work before removing hwmon

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157428

Introduced by commit 322c4b2 ("scsi: ufs: core: Add temperature
notification exception handling") in v5.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f38b29f3e677050bd3ea6f23b270934cad181dd3]
stable/6.12: [632ff24c2e30d77cd901f7afc6fe4c2611b74cf4]
stable/6.18: [83dafb7100a3a0613754d6fbd873b1e8085f31b9]
stable/7.3: [af036df8f48d11b445d2086881b837688a9f3e87]

CVE-2026-157429: scsi: leapraid: Bound the phy index used to update card links

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157429

Introduced by commit 5597088 ("scsi: leapraid: Add new SCSI driver")
in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1bf643f0e7e387cd83cca1628e672b38aac95d6]
stable/7.3: [6362592638d37766232dcf2dc31d6bd531be3c6d]

CVE-2026-157430: scsi: mpt3sas: Fix out-of-bounds cpu_msix_table read
on CPU hotplug

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157430

Introduced by commit f92363d ("[SCSI] mpt3sas: add new driver
supporting 12GB SAS") in v3.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14bc5d239dddb3ce1264de74b8460c0a61745563]
stable/6.1: [fef4f53ba9c4a39a93bb01052739c760d1f22b4e]
stable/6.12: [fc217d03f40e3f45e0e87543996793e0ff33dbb5]
stable/6.18: [f3e5746d039be05553557d90949506ea1ee69659]
stable/6.6: [9f430ca4786d83cd7c553349aac4e6ef319b60a9]
stable/7.3: [5c30026cad0e6009b78dacd88feb49900d3e7ec0]

CVE-2026-157431: scsi: rpmb: core: Guard frame requests and teardown with mutex

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157431

Introduced by commit 1e9046e ("rpmb: add Replay Protected Memory Block
(RPMB) subsystem") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e0696bf65006d888c713ff54269c7fd32bbe62a7]
stable/6.18: [ad032d5ef78af1a9c3ad53a6b3c44c9f44c8ba5a]
stable/7.3: [eb66200c297053c7d7be2561933320ec3b006d9e]

CVE-2026-157432: scsi: target: core: Compare all six ISID bytes when
identifying a nexus

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157432

Introduced by commit c66ac9d ("[SCSI] target: Add LIO target core
v4.0.0-rc6") in v2.6.38-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb8fd1da808feef6af8686986fedcfe45c693dc8]
stable/6.18: [8f6692281c468b68ff28990816d2366324f718f5]
stable/7.3: [e82eb9caec60ea88a1cb31414401c0666c8e47d7]

CVE-2026-157433: scsi: ufs: ufs-pci: Check hba->vops in system PM callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157433

Introduced by commit bb44826 ("scsi: ufs: ufs-pci: Fix S0ix/S3 for
Intel controllers") in v6.18-rc5.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [947d8e9a4d1ea6cc71427e7f701e5c2cf35391c9]
stable/6.1: [3ad32242200f91e13483e0e6890a7b229515d36f]
stable/6.12: [f776fc15f7b2cd4f09c1e07fd2e3fe644332f740]
stable/6.18: [629ebf75276d560ecaf8cb098de963eed267b20b]
stable/6.6: [e2db25ef0b95b1ade216e7458d94392cade24365]
stable/7.3: [a281fcb2674e9716467462106f6f1e95708c3a6f]

CVE-2026-157434: scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157434

Introduced by commit 4d2095c ("scsi: libfc: Revisit kref handling") in
v4.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cbd9818ebed38fd8ddd6af7335d60908aceb93f4]
stable/6.1: [d39899d6c7d89cbcba0df0d5fa269372363168e7]
stable/6.12: [52a0d0eb46324c2e193397c4048b86d0618f19ca]
stable/6.18: [b8e86ac318170ee986d985b6050b8506735db3e3]
stable/6.6: [2cc45974276e07fefaf93f09b2c86dcb343f726b]
stable/7.3: [04c17d41464c5d952584f714d0bd420b4e7697ab]

CVE-2026-157435: scsi: scsi_ioctl: Require write access for the
depopulation commands

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157435

Introduced by commit db49672 ("ata: libata-scsi: add support for the
REMOVE ELEMENT AND TRUNCATE command") in v7.3-rc1.
Introduced by commit 1e307ca ("ata: libata-scsi: add support for the
RESTORE ELEMENTS AND REBUILD command") in v7.3-rc1.
Introduced by commit b448bb4 ("ata: libata-scsi: add support for the
REMOVE ELEMENT AND MODIFY ZONES command") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [040d27029306f59a78c3af32f665693590244043]
stable/7.3: [9a0dff5f0df6254b4e43a238d8fd18fbf4544fc5]

CVE-2026-157436: hwmon: (da9052) Tie the tsiref regulator to the hwmon device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157436

Introduced by commit d72fd52 ("hwmon: (da9052) Use
devm_regulator_get_enable_read_voltage()") in v6.10-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [425756f937f134d175b5fe263581d8db90fa1afd]
stable/6.12: [1c419a09fa928122ffd3922c684cdbc8d87faa67]
stable/6.18: [ec61151580189462be551997c167b26f87f0532a]
stable/7.3: [04855e5fe2c1f0115f35741523a3d75c1d2d9679]

CVE-2026-157437: hwmon: (emc2305) fix division by zero for a small tach reading

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157437

Introduced by commit 0d8400c ("hwmon: (emc2305) add support for
EMC2301/2/3/5 RPM-based PWM Fan Speed Controller.") in v6.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [094bd75eae81cee2aee6fdfc947234c02929fd23]
stable/6.1: [05eb4357641f829b78f11d06748c6b28bac147cd]
stable/6.12: [b3a4d3e0393cd8f0ac64a82d42b1ba9074f0d32a]
stable/6.18: [fa57efff3e602ad8e3af5763ea4237e40ac95f2d]
stable/6.6: [c2156bf5620ea9ffff54ba35a2e2e611eaa27031]
stable/7.3: [e7b44b113bc2763c62485ff25d8de210f434beb5]

CVE-2026-157438: hwmon: (it87) Lock the device while reading the
temperature sensor type

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157438

Introduced by commit 6593eac ("hwmon: (it87) Add support to detect
sensor type AMDTSI") in v6.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba608a1c473ef0b0704b9b4ac582217f9e2299b5]
stable/6.12: [d1d28a74e7281e8f895b9596dbd8128e4534563c]
stable/6.18: [3d9d14e95dcb6b8f1c0cd6ee7dc119c7bcb0c77a]
stable/6.6: [020565f8e3ce2adf46f1e798a7b2b1523dd75ff0]
stable/7.3: [07c3b13b69299f023fc898d45a119b6e1828693b]

CVE-2026-157439: ring-buffer: Add missing cnt increment for remote ring buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157439

Introduced by commit fbd1743 ("ring-buffer: Add non-consuming read for
ring-buffer remotes") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [76a0a6d58318fff8b14530ed9b99c7065995db29]
stable/7.3: [c2a7757c4b29181fcea5c925b3a4a1b60b773712]

CVE-2026-157440: sctp: preserve stream scheduler across outq teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157440

Introduced by commit 5bbbbe3 ("sctp: introduce stream scheduler
foundations") in v4.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1be830de8cbce6122f32ac968ae20591a35043b]
stable/6.1: [927c7a187faae831c7a1a1e9009033a71c560f52]
stable/6.12: [f0e9791e3fd4e0214c12e8d3ba7e1e48a489f833]
stable/6.18: [6a6fd5ac6e9bd0682a75e81dcc7aee5146c866cc]
stable/6.6: [ab45cf35273dee0db22172e1335ba7b35671c179]
stable/7.3: [5b3e047aafa9b8434012bbba7c698eb6bcebf481]

CVE-2026-157441: ionic: limit TSO segments to the minimum Tx ring size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157441

Introduced by commit 0f3154e ("ionic: Add Tx and Rx handling") in v5.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0778833b9602b2f1b331e2a2d69243847aea95d0]
stable/6.12: [3c97680f0d97d9621ec84b8d2ca23385e46041d6]
stable/6.18: [a1d58bc163b669f13391254f31bae0b1e25a2e74]
stable/7.3: [df7ca6ab58775194a40adaa483cc8dbdffc17525]

CVE-2026-157442: can: j1939: do not pass a NULL skb to the socket layer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157442

Introduced by commit 9d71dd0 ("can: add support of SAE J1939
protocol") in v5.4-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0495e9b28d47d73bc8db82f646eb1b4c4ce1f890]
stable/6.1: [1cf398bd09e5db8f2764962dffcdcb98bc774cb6]
stable/6.12: [8a87611507feda8c08df1ca0214efcbdd1d954ce]
stable/6.18: [f89eff2b2f74d8c070663bd0aa6a4ae9f2e45934]
stable/6.6: [00af3321141aa1ea442604af372a6abb37a08d36]
stable/7.3: [0c5fe3684b3a8e35dbb323447c307cbc13a8b3e7]

CVE-2026-157443: can: j1939: avoid address-claim timer deadlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157443

Introduced by commit 9d71dd0 ("can: add support of SAE J1939
protocol") in v5.4-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [32ef7b4de77b3462b1d784efecd2fcfd79ac9884]
stable/6.1: [aca212556cfdcfb276ea575aa7146f78ad0a7f42]
stable/6.12: [07d0078d0e2f46bad904beb07566445f76182a02]
stable/6.18: [0b6faf6e943d6a99f829f9a9c0c5769f663512b4]
stable/6.6: [0bba0e1020d87fb72818ecc6eebd77efe498ad26]
stable/7.3: [f881cc0705aefc642883eefa4bd94dce0d9a7802]

CVE-2026-157444: can: bcm: use a private mutex instead of lock_sock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157444

Introduced by commit ffd980f ("[CAN]: Add broadcast manager (bcm)
protocol") in v2.6.25-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcea265a4c045c9119e5623d0959b27bb2a74340]
stable/6.18: [9476728823550cae156d089cbc0df3c1ef3a7612]
stable/7.3: [dd8be23b0e931405d7aecc955ad7805bda41f966]

CVE-2026-157445: can: bcm: copy the CAN frames outside of lock_sock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157445

Introduced by commit ffd980f ("[CAN]: Add broadcast manager (bcm)
protocol") in v2.6.25-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2bdc43c05f92628c824fbee497d0f1e7bc47893]
stable/6.1: [ae763c11d263538d8f82056752a7c81404621ecb]
stable/6.12: [25bce87b818d5d7792f61872f1e6a122447527a0]
stable/6.18: [05c172cc8fe24fafc31da1d10f6db5960417a068]
stable/6.6: [d9964599d0d384fe458a6d341c9ec2fcef2e3a2d]
stable/7.3: [8dec1abd82f284ca37eb950f7ecc77282069d251]

CVE-2026-157446: can: raw: use a private mutex instead of lock_sock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157446

Introduced by commit c18ce10 ("[CAN]: Add raw protocol") in v2.6.25-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7c5b6e1968449bf4c9ca7f25b1d70b385c313e3]
stable/6.18: [4af2916d5293e6cea119586b6b3ad3d7edc39639]
stable/7.3: [7dde45cb413767b42c8fb59956133d6947dc3c0f]

CVE-2026-157447: can: isotp: always start the rx timeout in
ISOTP_WAIT_DATA state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157447

Introduced by commit e057dd3 ("can: add ISO 15765-2:2016 transport
protocol") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4b558c0ccb62637788d5b643a17eba5757ce1ba5]
stable/6.1: [defb27dd4ca3f12c220d52aaceec4b236c302a39]
stable/6.12: [9eb9e7f52bd991cdd0e88aa40e1c10777203d101]
stable/6.18: [2c9e7cffce5012029ed8d8f924732252147cc715]
stable/6.6: [8587d1037bb2713edbe8b59807fcd12d73400820]
stable/7.3: [ec92f7e20eeeaf9ec297f30173507038a738df85]

CVE-2026-157448: can: isotp: use a private mutex instead of lock_sock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157448

Introduced by commit e057dd3 ("can: add ISO 15765-2:2016 transport
protocol") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c781fc329528ca26db2c4005d1e6efb92aa256e6]
stable/6.18: [6a3ba0c234ab2707053adb5a34a7d822c54e0c06]
stable/7.3: [353112e48a34d7a6b87a62991215f452739393d4]

CVE-2026-157449: can: gs_usb: gs_can_start_xmit(): don't leak
uninitialized memory over USB

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157449

Introduced by commit d08e973 ("can: gs_usb: Added support for the
GS_USB CAN devices") in v3.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4dfaa1160683505334c7c1ea5959099679d7dc42]
stable/6.12: [12138b8087a4926c869bbc44ab5fbd4881dde0f5]
stable/6.18: [b0400a347e213fa55fc68134a54d4ebbfa078bce]
stable/6.6: [72ef4859c548d45027bb6909ac091a2f2af179fe]
stable/7.3: [2288cef35e80a9b98d62c3fad82070de70276d5b]

CVE-2026-157450: ALSA: us144mkii: Do not submit a MIDI URB when there is no data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157450

Introduced by commit 67afec1 ("ALSA: usb-audio: us144mkii: Add MIDI
support and mixer controls") in v6.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa538061ca584f76bc93ba5c249e75445ed712c9]
stable/6.18: [befe58bcc01db2c249fdf69f86d5d2d0b8c3bd2e]
stable/7.3: [f97404134cc6fa7d8f03a92f1abbb10c2edfc83e]

CVE-2026-157451: ALSA: ctxfi: wait for a running system-timer callback
in the free path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157451

According to the .vulnerable file, this bug was introduced by commit
8cc7236 in v2.6.31-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d5c191586820816616028040f7facb21c2ecef9]
stable/6.18: [75264ed2756fad6b49c7e120c6f94a50e877964b]
stable/7.3: [dae2cb62278f5bf9275c5979fdfb63b19665829c]

CVE-2026-157452: ALSA: core: seq: Fix race at
SNDRV_SEQ_IOCTL_SET_QUEUE_TIMER ioctl

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157452

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ffe0f6f3e264b2b1893b02b6568d1192833b651d]
stable/7.3: [b247f532f26bcc4a15371cf4946cd57a02470e9e]

CVE-2026-157453: ALSA: pcm: Avoid forcibly changing to OPEN state at
hw_params errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157453

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [66adf342798fd3048eb89fabb141032c6fca2e66]
stable/6.1: [b9dd0f88616a30a244eb02e3dfe382c40205b125]
stable/6.12: [a3b035a590a3ae4fbc614318bd448461a3b91ded]
stable/6.18: [8f8c2b7d7727abc8a9f5e160cc3774ce35eefb89]
stable/6.6: [e1d3478877c4efb9504ecf9b1189c53720a84317]
stable/7.3: [07bac492b8c1b1002c5e5497deabbbdff9d27946]

CVE-2026-157454: ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157454

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d568a121a63aa81b0f1aeecde1c0c09a97261278]
stable/6.1: [65604952347309dec1f5e64516c1cbcbdf1f29c3]
stable/6.12: [a090e53853a60d383945a0458aa52c3cb5e66256]
stable/6.18: [bb38a36baf24fa894540134f960f56b1e3f1c423]
stable/6.6: [18973438b90b86065cc078d6cf42ce70f43d6a9e]
stable/7.3: [4569ed14e0a24f33b4e391ffbcc86dddcf8bfe5c]

CVE-2026-157455: ALSA: pcm: Reject hw_params with buffer size changes
while mmapped

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157455

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3fc55e92b5ab921591f128f3dbac141de888dca7]
stable/6.1: [449db5b202fa960083567874afc26568481bc80b]
stable/6.12: [713d8c518ae0ccd2139b8591ba4640a1530f45a3]
stable/6.18: [c904bb0674d908298d7b74597b7974e35807d722]
stable/6.6: [4fce4462b5e888d25cccd342d0dfa250f36cc5f1]
stable/7.3: [8d3121fe7596cf5a3c67b81e893303303886974d]

CVE-2026-157456: ALSA: pcm: derive the audio timestamp for the DEFAULT type

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157456

Introduced by commit 3179f62 ("ALSA: core: add .get_time_info") in v4.1-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d3c629d40d87696adbcf5b7ae46fe86f5d33ffbb]
stable/6.1: [279267f23493458fddb37ff1170efb982f6301ec]
stable/6.12: [b811a164f8c675dd707406c435c5b1ff4505571f]
stable/6.18: [e930d1d73f4bb01ed0da846c7f14fd7140ad5ae3]
stable/6.6: [e54e910304f2b80aa8ce44d42eb29f2aea87d773]
stable/7.3: [54addf9f74f4f3974212c809f38c6b7b4394cba1]

CVE-2026-157457: Bluetooth: btrtl: Propagate errors if
btrtl_vendor_read_reg16() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157457

Introduced by commit cd8dbd9 ("Bluetooth: btrtl: Avoid loading the
config file on security chips") in v6.18-rc6.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [c3cdaaa5cb5bd4c256fd0944a5df938529eb8dce]
stable/6.12: [366fd2be73d09c5acf9eb198247ff58823f670d3]
stable/6.18: [e6896c370d872de4f129e833c57d1c329bd6c46c]
stable/6.6: [18259c41023ef356c813d83de8142f49f82ed2bd]
stable/7.3: [7b386de4b217b78b779540de1290f126d6f7dbef]

CVE-2026-157458: Bluetooth: btrtl: Return -ENOMEM if bt_skb_alloc() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157458

Introduced by commit 9a24ce5 ("Bluetooth: btrtl: Firmware format v2
support") in v6.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fc4527d1e1b655a61824cb02a9e07753d90fdf47]
stable/6.12: [7de63943ac5832d81a0e339e13f49b37ea0dfb60]
stable/6.18: [b2726a4cbc6eb8daceac76cb3b8722385ab25970]
stable/6.6: [c5cc211397c9db12d19754d8b9649dad791de19f]
stable/7.3: [08ddfb0cce5d6238b745173c905d36b105630971]

CVE-2026-157459: gve: do not verify the XDP configuration on program
or pool removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157459

Introduced by commit 75eaae1 ("gve: Add XDP DROP and TX support for
GQI-QPL format") in v6.4-rc1.
Introduced by commit fd8e403 ("gve: Add AF_XDP zero-copy support for
GQI-QPL format") in v6.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e6df06398b2c6f5ceff6c825bcf3b79794575af7]
stable/6.12: [d5cebeb9bbf068d107cb5b4edecf0c14d2f67718]
stable/6.18: [685ae165c4e3419bc8d188d820ded51acbf6ffee]
stable/7.3: [0eba1c1c8ee43edd6d809d6493796f58f692c5c8]

CVE-2026-157460: gve: fix checksum state and gso_segs of HW-GRO packets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157460

Introduced by commit e637c24 ("gve: Advertise NETIF_F_GRO_HW instead
of NETIF_F_LRO") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [bda3c8381653343f1b94d26853f531f30b3ddfc9]
stable/6.18: [cb6440e06a617315227d8b5f9a986554be300c5e]
stable/7.3: [941f14fe4a7b43a293ac420956c6e8bbd5a9ba45]

CVE-2026-157461: l2tp: revalidate IPv6 flowlabel after ancillary data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157461

Introduced by commit a32e0ee ("l2tp: introduce L2TPv3 IP encapsulation
support for IPv6") in v3.5-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [83adde8bf05c2a20e149ea22cb24a385d9b107aa]
stable/6.1: [e1a7461d5c3885764c741f542efca297a5385562]
stable/6.12: [7eab833abbfd0c170ba5d385f78974d43e49836c]
stable/6.18: [476f5e3c24aa6feba5f78c55caf42f1b04c49942]
stable/6.6: [b15c5922a3bd9f6fd686d3f9130f4edae9c92393]
stable/7.3: [8e1ad9c94933a5fa61d4f17bf9143e22738033c6]

CVE-2026-157462: psp: don't encapsulate ipv6 packets with extension headers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157462

Introduced by commit fc72451 ("psp: provide encapsulation helper for
drivers") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad1ce01d218acbf1fea40c8d5e4abf6f2f57c452]
stable/6.18: [d389a3b273e9599cdba68b88439337e166f671fe]
stable/7.3: [77083b28ad5a01185f3c4b5c4169b3811ea713e7]

CVE-2026-157463: ipv4: icmp: don't quote decrypted payload in icmp errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157463

Introduced by commit 784abe2 ("net: Add decrypted field to skb") in v4.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [098c4ae912cd1e6fcb10d3df4cfd685272ffad6a]
stable/6.12: [09873cc69cc87d1e2299fb23bd6f75201434e8a9]
stable/6.18: [a198ee6f2cb50ed99d00ef8668276ee00bf5381e]
stable/7.3: [3096bf91d4179564e76c971c4f9a06de8ca500bb]

CVE-2026-157464: ipv6: don't send redirects for decrypted skbs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157464

Introduced by commit 784abe2 ("net: Add decrypted field to skb") in v4.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2cca0ee2bc1fab31f3bdc4f949660440ac044efc]
stable/6.12: [d131ac0567e749774c1d2fa2fd9da5b1b3368dd7]
stable/6.18: [c526a33de0380baa7952e32ee8edd3380b6466a3]
stable/7.3: [2a0dcfafc126692c9b9b6a9fcbebe47c490e2abe]

CVE-2026-157465: ipv6: icmpv6: don't quote decrypted payload in icmpv6 errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157465

Introduced by commit 784abe2 ("net: Add decrypted field to skb") in v4.19-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9fe7a5d3164330caa2b43a12bb59771b147d1fb]
stable/6.12: [97758fbde5e470cd035b84983e8adf120b2d810d]
stable/6.18: [ce4ed5943b83aef57fda2ec127ff8f7126273bf5]
stable/7.3: [945a4fd1175d1d8b2e21cb9fc280f1e75f304e77]

CVE-2026-157466: ipv6: raw: revalidate flowlabel after ancillary data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157466

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0240cf9464ce6afaa5dcf661e17c113bd05b4860]
stable/6.1: [83aaa5440b966752fff67f552918c094e8d26b05]
stable/6.12: [9755130709937a483d2a19c4586dc065f6420e97]
stable/6.18: [7b9b177c44a8d1a4e20b630554a024b400da80e2]
stable/6.6: [e25480fcf5b94eb998373346ca2dd52ecbc19eaf]
stable/7.3: [50e461761a98fc36ebad8977dc31154498dd0fd0]

CVE-2026-157467: ipv6: Do not insert a route whose nexthop device left the netns

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157467

Introduced by commit 8e5f1bb ("ipv6: Narrow down RCU critical section
in inet6_rtm_newroute().") in v6.16-rc1.
Introduced by commit eb1ac9f ("ipv6: anycast: Don't hold RTNL for
IPV6_JOIN_ANYCAST.") in v6.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [542ad8622023155ced4f0b57d24226563a89d405]
stable/6.18: [1daa5a2b78c679179e6c044a34a0a81f1e673d86]
stable/7.3: [159b714092f9bcd23fbbe2af317be2da3fb93da3]

CVE-2026-157468: ipv6: udp: revalidate flowlabel after ancillary data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157468

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3a2fdc77a6885bc602d4664b327e8f07aa7ff88a]
stable/6.1: [6c846d2197f0106ce025e1c453a69a0bbf52ee7c]
stable/6.12: [ce911cbabae4f0e10a531a61936c78f4a82f8d46]
stable/6.18: [c645c7a58f1d0c856cbe142d5777a6b21d5b9459]
stable/6.6: [14c47bdccb295999f3bda6b89454ada047717af7]
stable/7.3: [60356e1a64568f6af51faf3f9525a9370657eb9b]

CVE-2026-157469: udp: unlink GSO segments before per-segment receive

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157469

Introduced by commit cf329aa ("udp: cope with UDP GRO packet
misdirection") in v5.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a5b9826329a6c87b12eab6f5b1ac342f3f85240f]
stable/6.1: [4a264b7e3674abef48738e8ff67d8b501a74fc73]
stable/6.12: [c1319869a5f8740a4e0939233910e493fefbba98]
stable/6.18: [033b60eeb39352e4cb42f490677c95974d14a69b]
stable/6.6: [8bdf7688c38c511af5c2c851e663e3ce3293c764]
stable/7.3: [2c50eff6f4ccfdde8b80dcc54ba74bed5d72d759]

CVE-2026-157470: mm: memcontrol: don't lose track of exiting OOM victims

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157470

Introduced by commit a72f73c ("cgroup: Don't expose dead tasks in
cgroup") in v7.0-rc4.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ff056011e9f7604683694c9c4a3daf102c785921]
stable/7.3: [7e1c5a1898af81e97c113c9617dc5ddabde7f912]

CVE-2026-157471: rust_binder: use u64 for node and handle reference counts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157471

Introduced by commit eafedbc ("rust_binder: add Rust Binder driver")
in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [89f33682b2c34b12b3a7a549ba94a808f0c7c98d]
stable/6.18: [8b5ea5d1b9283b117756b71ad2f0045c5ce3e470]
stable/7.3: [06e8eb0c173ac0a1981330da797d2b36877b5386]

CVE-2026-157472: rust_binder: read u64 pointer in BC_FREE_BUFFER

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157472

Introduced by commit eafedbc ("rust_binder: add Rust Binder driver")
in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8c17faca445929c3c5218ffc371c11ef89faf3e]
stable/6.18: [a69c225d11a90773695389ac7dbb2af094200999]
stable/7.3: [b20d749e7306957e77c977c6d6c2545cea688072]

CVE-2026-157473: rust_binder: make work items of a deleted node a no-op

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157473

Introduced by commit eafedbc ("rust_binder: add Rust Binder driver")
in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ebc1e7ee2e906e93bba17e74de264f92819e348]
stable/6.18: [b22250db7dbd7c1589dd308c87067f2c6ebc604c]
stable/7.3: [f1434272f0790d73097f65684e133117ca52371a]

CVE-2026-157474: rust: bindgen: Preserve sched_statistics alignment

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157474

According to the .vulnerable file, this bug was introduced by commit
313c428 in v6.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db75368a8696a63ba83b56ad8420f1e2fe3b32a3]
stable/6.18: [402da516cfd34973e79fedc37735e69c619265f9]
stable/7.3: [2d657e31694e2a074805a400f1c0dc2cb2639a24]

CVE-2026-157475: sched_ext: Enforce SCX_CAP_BASE in core-sched task selection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157475

Introduced by commit 46a85ae ("sched_ext: Tie cpu occupancy to
SCX_CAP_BASE through the task slice") in v7.3-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06d89904f7bfe3f538f4386c5bdc4c8f9a27379e]
stable/7.3: [c78ba85331c67ba0148200acbf9ac8e0760acc01]

CVE-2026-157476: sched_ext: Fix unbounded format string reads in the bstr kfuncs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157476

Introduced by commit f0e1a06 ("sched_ext: Implement BPF extensible
scheduler class") in v6.12-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b2b011d3d9cd7e01308ba8fa5775dcd1f2f11f70]
stable/6.18: [d07ce47142841271be35da405267eff0970e87ce]
stable/7.3: [d3e6d0eab6a79780ce86c07004619c0d49bd6bec]

CVE-2026-157477: sched/isolation: Publish new HK_TYPE_DOMAIN cpumask
under cpuset_mutex

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157477

Introduced by commit a84097e ("cgroup/cpuset: Call
housekeeping_update() without holding cpus_read_lock") in v7.0-rc3.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [05afa0c55015b3c7f3c2136dde7fbcfe5195b21f]
stable/7.3: [dc92dfb085399cfe6d37f125f1b5eb67ad5a255b]

CVE-2026-157478: sched/deadline: Clear stale rq->dl_server when
core-sched replaces a pick

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157478

Introduced by commit bd9bbc9 ("sched: Rework dl_server") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d2583cb031135d3e2f6eeec9049fc2066fd3655c]
stable/6.18: [c529f4e975e26295ef2d0b92b06516efb76210ec]
stable/7.3: [687ee30a4551f9c9bea2edbffb592d2935f38d99]

CVE-2026-157479: sched/deadline: Don't charge core-sched forced idle
to the DL servers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157479

Introduced by commit a110a81 ("sched/deadline: Deferrable dl server")
in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f4626e1c3c14306453e89bfc7799bd295f38b402]
stable/6.12: [bb6c4e57eacbade4c175e76735e4e7e59d733b94]
stable/6.18: [7cd46893cf1d43d7f8b0fb961882fb3b61e7419a]
stable/7.3: [4b387ab9548003f498c2e6f9d909a83f687c903d]

CVE-2026-157480: sched/core: Clear a stale rq->core_pick after dequeue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157480

Introduced by commit 4feee7d ("sched/core: Forced idle accounting") in
v5.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b704f052aa943903be7140fa8bd805b1de9d5afb]
stable/6.12: [5b90e0eba98da54d883a542457567e8345035138]
stable/6.18: [0bffdeddf53bef2b27b5df29a9781461d4cc211f]
stable/7.3: [3fd90943aa130dffe8e61a446dceab360a63979c]

CVE-2026-157481: sched/core: Don't take the idle fast path while the
core is forced idle

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157481

Introduced by commit 3dcac25 ("sched/core: Introduce SM_IDLE and an
idle re-entry fast-path in __schedule()") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [029c90c449bfe0e200cdeb24c5b1a775764c0006]
stable/6.12: [50dfe391a59586d16a573f49c7f1fc765c66d168]
stable/6.18: [49907d45514d8007fee9ec100ef3569bc5ea024c]
stable/7.3: [a58973c7a0c820de1967f4eb011bbdcb2672e9dc]

CVE-2026-157482: sched_ext: Don't route tasks to SCX before
__scx_enabled is fully patched

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157482

Introduced by commit f0e1a06 ("sched_ext: Implement BPF extensible
scheduler class") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8e156b9218f9f1f8b866d8e253145afdb01cf289]
stable/6.18: [069f896c871c8733c5c017c9c2fab7033b12ff73]
stable/7.3: [30a9eddd5f8e8ca4cb99d4407d00cd8390a58d97]

CVE-2026-157483: btrfs: fix loss of fsynced file after link into new
dir and unlink

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157483

According to the .vulnerable file, this bug was introduced by commit
e02119d in v2.6.29-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0c1d820ec6485511775521d7b9368a5ca5ef901]
stable/7.3: [a35354402a298daf7ef8511bbb9b40ae0ae758df]

CVE-2026-157484: btrfs: zoned: skip missing devices when releasing
active zone reservations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157484

Introduced by commit a7e1ac7 ("btrfs: zoned: reserve zones for an
active metadata/system block group") in v6.6-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e599b1a2275f9b8a4ac79fdd9ac8cf5f0c9ba5eb]
stable/6.12: [e2d38aad06414d81119341fbba93262ed0efdd65]
stable/6.18: [96349d94c39713a73b2d9fd49b38af2fad62bbf7]
stable/6.6: [6038c3fde546d899457fa97e61c91a4e50d9f914]
stable/7.3: [e9a06c36cf2b6bd2d7a7aae7192261b3584a6d63]

CVE-2026-157485: btrfs: fix double release of data space on failed
direct IO COW write

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157485

Introduced by commit 1851309 ("btrfs: update btrfs_space_info's
bytes_may_use timely") in v4.8-rc4.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [71d71bd5f9d025dca5c885cb0044b20a9c70f6e3]
stable/6.18: [f21a22744e844187dedb75a241399a4d8e256b58]
stable/7.3: [c7574f5c6910a153e94068b7b6fa4eef6f358644]

CVE-2026-157486: btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157486

Introduced by commit 5fd76bf ("btrfs: fix relocation crash due to
premature return from btrfs_commit_transaction()") in v5.17-rc7.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6b456f4640f5319f1f3223cba5faddb5970ae809]
stable/6.18: [a0a26eb797714ea599c6d5b86c4ae5d29f9deafa]
stable/7.3: [5856f61f3b7b11d23561f86f1578eb66e8d0d2d2]

CVE-2026-157487: jbd2: check return value of blkdev_issue_flush() when
committing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157487

Introduced by commit cc3e1be ("ext4, jbd2: Add barriers for file
systems with exernal journals") in v2.6.33-rc3.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8e62a68c59fc6171c51e919beff5dff6e473f4e]
stable/6.1: [33a7c924b4aa4cac125fc500788bde7f00d31df4]
stable/6.12: [1819d1f54e9a4931813675e9bcc2a9747ce04fc9]
stable/6.18: [5e70d37fc719f3ee0e9d64300d14431ad241fb30]
stable/6.6: [594d72c5d8b5a4b5ff4df0ef60bbb2e0b15ad46b]
stable/7.3: [1b4be1ef75798c34d5c25d51c6f3e4180e405b22]

CVE-2026-157488: ext4: propagate errors from fast commit block cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157488

Introduced by commit 8016e29 ("ext4: fast commit recovery path") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4a5cc4d1a7f0b22fef7e42e6fbedd4c41ff7ac77]
stable/6.12: [b0c73f9b8144fa249d88f44c497eabf71254c3ae]
stable/6.18: [827359d18ec4f557ca9e2e9f61d89057e88b7b7a]
stable/6.6: [ed7630edd954838cee5cd126619276c79234fe2a]
stable/7.3: [3d796844ddb5c7bbfb4fbcb6df8d5d69ed3cc17b]

CVE-2026-157489: ext4: fix WARNING in ext4_journalled_invalidate_folio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157489

According to the .vulnerable file, this bug was introduced by commit
53e8726 in v3.8-rc2.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [263f338d312a7a57ce50591142e743e5782c628f]
stable/6.12: [f15a81d58cbd5e74200aaae327f03b298544bd23]
stable/6.18: [3dd6ba441aaa62a9d0db847be2e189f11bc9c9eb]
stable/7.3: [deea1d0bc8b8d192afb15b8b63a1e6f1b8d04954]

CVE-2026-157490: ext4: propagate errors from fast commit bitmap rebuild

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157490

Introduced by commit 8016e29 ("ext4: fast commit recovery path") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2c1c8c412bb801c12cd6931ff626e64c45ec9c15]
stable/6.12: [8ce699fe0365812da3461888871cbb71694f6fe1]
stable/6.18: [482b5c9f3950ab2213e774c821a513d65f108810]
stable/6.6: [1a6b9610a656a42367a58905c1978eb824e60c76]
stable/7.3: [eecb3019aa24a8f236c15dc84497194e43731dd4]

CVE-2026-157491: ext4: drop extra ea_inode ref in cached-block reuse path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157491

Introduced by commit 0a46ef2 ("ext4: do not create EA inode under
buffer lock") in v6.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [180354ab292fae2d0448df3ea61ba9ebf1e9f3bc]
stable/6.18: [76b5527eaf8b9068f5dbd046f4ee0e80cc4b0a76]
stable/7.3: [a28255ec382f71c1067c02df1330866fbbfca1e4]

CVE-2026-157492: ext4: don't free the tmp_inode tree after a partial
migration swap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157492

Introduced by commit c14c6fd ("ext4: Add EXT4_IOC_MIGRATE ioctl") in
v2.6.25-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [337c173f966c1fbb1aad6dfdf4243323e3b7e304]
stable/6.1: [f9561bc7d36320c9fa3046dfe1f933dd93efbe69]
stable/6.12: [4fea6faa5e6e500ee5c8ed70346a2799b1154304]
stable/6.18: [0ecf6d46ade491005993d523831141436e2a51a9]
stable/6.6: [b2eb29749c557946ff39d16aaedd3ee7fe9bec36]
stable/7.3: [e15a440d2f41fa3e70c2fe73ab450efefe6477e1]

CVE-2026-157493: ext4: free fast commit replay state on failed mounts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157493

Introduced by commit 8016e29 ("ext4: fast commit recovery path") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f62b22b69aefa031ab65b46794a64e448edaa9ae]
stable/6.18: [db598052b990b17c790d38ad9c1a53561298a8a7]
stable/7.3: [9815c25dbbfa91719856b1818637650fcdceff10]

CVE-2026-157494: ext4: add bounds check for e_value_offs in
ext4_read_inline_data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157494

Introduced by commit 67cf5b0 ("ext4: add the basic function for inline
data support") in v3.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3b9f870a75492c1704448cd27ec13781948033ed]
stable/6.1: [4fbce130276d2e5bec4dd7708620c3f8edd6533d]
stable/6.12: [0d1a0933735229f394c364e56228e1b5c5cb2dfc]
stable/6.18: [8a4ea578155fdfcc3e42bcdffc8fdab04dea0221]
stable/6.6: [e27722c0e2f45f2e7a4157bf0e334e98023c4021]
stable/7.3: [3cbc3131dda248c89f487b7f3c657c4734802b7f]

CVE-2026-157495: ext4: return an error when a journal block is not mapped

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157495

Introduced by commit 62913ae ("ext4, jbd2: add an optimized bmap for
the journal inode") in v6.3-rc2.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [2cfcd9fa8734c1c526de8a17bda00db0a454e276]
stable/6.18: [c4eaa4ba01634235d3559bfc61ee131684c3b559]
stable/7.3: [ada3ecf82632e778063789a19440b9d5cd522ad0]

CVE-2026-157496: ext4: skip eof zeroing when the zero range covers the eof block

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157496

Introduced by commit c4602a1 ("ext4: move zero partial block range
functions out of active handle") in v7.1-rc1.
Introduced by commit f4265b8 ("ext4: add FALLOC_FL_WRITE_ZEROES
support") in v6.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0872c44eda1f936b766bf87a384286986ef1b7c]
stable/7.3: [986b1645eb90032d5f33415d198668c66333e75a]

CVE-2026-157497: ext4: save converted extent before merging

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157497

Introduced by commit 716b9c2 ("ext4: refactor split and convert
extents") in v7.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8d90b9ab0875a6a838125e4980c8c6ab4a021c0a]
stable/7.3: [0a8c5aafdeb637a0eca05aa75a2555f2ac908836]

CVE-2026-157498: ext4: fix discard work use-after-free on failed mount

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157498

Introduced by commit 55cdd0a ("ext4: get discard out of jbd2 commit
kthread contex") in v5.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d7c94601664d19cea230601f377e5fb8a2ec4fe]
stable/6.12: [7613504b71b659100c5d9936a1697e19bf38bae1]
stable/6.18: [0bb7d9bdb084072e5ac587b74db84fa40e50eafe]
stable/7.3: [2623ecd6d63384dcbef83ec9d4922cb5cbff7e36]

CVE-2026-157499: ext4: avoid buffer/folio lock inversion in
__ext4_get_inode_loc()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157499

According to the .vulnerable file, this bug was introduced by commit
5b67d43 in v6.15-rc4.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [bb94c7a5d31b9a5ea2237ef53d050ddd29e2cf74]
stable/6.1: [08585a60b472f96baa27cebc3d05fb3b54f683fc]
stable/6.12: [7333307b26db3115afc3371a06e7e1364120111a]
stable/6.18: [b6fe419e75f3b6fbf0b6c345c685cc6ff489f345]
stable/6.6: [c60588b5cab2f24ea4e026bf7510d37a110810ed]
stable/7.3: [55c01f9dd43a977e4c406bce890d392f5b0a736a]

CVE-2026-157500: ext4: cap migration extent length at EXT_INIT_MAX_LEN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157500

Introduced by commit c14c6fd ("ext4: Add EXT4_IOC_MIGRATE ioctl") in
v2.6.25-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b0a3f2c102e8c718e03be45f831e279ba9f6b112]
stable/6.1: [685d4435c1d470dd477798bf9cda6e14365ed587]
stable/6.12: [90b0ce1f97191eff19644b26a6781a39fdabad65]
stable/6.18: [f24f9cd7e7450f94d17a96bf88685e660e132a2f]
stable/6.6: [f453df56d31d4e0151a1fc941746b57caef8524e]
stable/7.3: [79ac875f9aeaed47187465a6602bef7eb934e49c]

CVE-2026-157501: ext4: fix buffer_head leak in ext4_ind_map_blocks() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157501

According to the .vulnerable file, this bug was introduced by commit
bab08ab in v3.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [79c818505d4a7bee51fb9a5c935e2fc9889c01c5]
stable/6.1: [b1d9503c8e871db03dbd1cf5b8190f0a5041257d]
stable/6.12: [ae6b46880f58a76cb39012579c6bf1228c324014]
stable/6.18: [afdb52638d46e9a710f03657f45b5bbe8c76eafb]
stable/6.6: [507d1e2fa546e91ad4faab775b212ca972bc8c42]
stable/7.3: [71060689239d023237330a7fa1b6a65ad7574a62]

CVE-2026-157502: ext4: fix failed migrate freeing extent tree blocks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157502

According to the .vulnerable file, this bug was introduced by commit
267e4db in v2.6.26-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6bda1a98b7ce2f88a0e206756999f608f8437722]
stable/6.1: [6c2f9eb4a814dc45f90b55440a677b380968a6b0]
stable/6.12: [255211718d9d0eb7edaa71a6186459b544f9b6f7]
stable/6.18: [189b70cf8366d3a6cca16ff3eabea9a5b40bf314]
stable/6.6: [9475c704cce7db355e34084c809e090a2b8f3c3d]
stable/7.3: [ac64503657608d869355fdc9ad45dbfc0c7092ae]

CVE-2026-157503: ext4: clear in-inode xattr space before adding the first xattr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157503

Introduced by commit ac27a0e ("[PATCH] ext4: initial copy of files
from ext3") in v2.6.20.16.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [356c926061758e4a578f3d42069eca65f13d1e80]
stable/6.1: [a2ab4aec3f074e45b2bf529017317fc0b2e85a45]
stable/6.12: [e4f95414fbb3a4871095e5385b09164b3da924b4]
stable/6.18: [9593e6933596425ab5a65a6430cb04845a4b59a0]
stable/6.6: [9e8cb268a9cf28923ae0e7b5067b32807de34992]
stable/7.3: [6c5e66c64261368e74a2d2b388e1fcb7987a0ad9]

CVE-2026-157504: ext4: record writeback error when discarding pages on
failed delalloc

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157504

Introduced by commit c4a0c46 ("ext4: invalidate pages if delalloc
block allocation fails.") in v2.6.28-rc1.
Introduced by commit cb53054 ("ext4: fix up error handling for
mpage_map_and_submit_extent()") in v3.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8eb922c5c4672aa872d1459d74ce5d6fa8846031]
stable/6.12: [d8858c58e58a9d653fc9dc4a6e149985c55b3960]
stable/6.18: [3d709847087aa08439aaa8e94415361b4a5ceb00]
stable/6.6: [da5ca75ba33462065d9658f241f04b49c5846b70]
stable/7.3: [e4cf85aef6a06cfbc9ab65009f41dfb7234ac944]

CVE-2026-157505: ext4: track zeroed out blocks of unwritten extents
for fast commit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157505

Introduced by commit aa75f4d ("ext4: main fast-commit commit path") in
v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd169c27f0ab7fb274c2ebedf23b0e56d66e4fa0]
stable/6.18: [69cc8d08badf7ab246a25441146857dc7afa9f03]
stable/7.3: [72f1ca6343b88b87383467b71073206090f901e6]

CVE-2026-157506: ext4: don't cache unzeroed blocks as written after a
failed zeroout

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157506

Introduced by commit 308c57c ("ext4: if zeroout fails fall back to
splitting the extent node") in v5.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [79906e00636e7e7831489e9c6a53dad1ec7a3399]
stable/6.12: [c4ffe93c36fba99aebfc31279087e1b5df5fd19e]
stable/6.18: [eb142bc45bd481a0b4fc12e06b9fbbfb0b221a0b]
stable/6.6: [efed900f9af2a5acc8518ff6daa5eaf176234498]
stable/7.3: [ce5379dce3bf47529fda31c711fe077669ca4e24]

CVE-2026-157507: ext4: don't fail journal recovery on an incomplete fast commit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157507

Introduced by commit 8016e29 ("ext4: fast commit recovery path") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ff06f373c1d796f2c4f196c8bee9cd7ea5ee3c96]
stable/6.1: [876900897bfafe6c8ce5ebd0b30e9107ff08917e]
stable/6.12: [fa65199364078d7ffe56e06c81bb9024443b733a]
stable/6.18: [f39470d6582b33a596ca7f043167bfa8d6373ce5]
stable/6.6: [eafc8ebb3ee4e193f11bdb52261ebdf77aca8c37]
stable/7.3: [695b80ea1ba62001c2518dd2181050e902e0af4b]

CVE-2026-157508: ext4: skip holes when shrinking the extent tree in
fast commit replay

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157508

Introduced by commit 8016e29 ("ext4: fast commit recovery path") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [44d3b834bef881c7ee9d5454661d54e6a562c53e]
stable/6.1: [f965f94e89683c95a8be5787f29ae72ca0e2070c]
stable/6.12: [b069fdb819f5e347e60454a94731f213f33da88c]
stable/6.18: [e18976507e3476bfc9d25ad44f160e87241d4ea8]
stable/6.6: [16547c67fe6b2b72d1a5d1add3547def52b491b5]
stable/7.3: [f0684f364dabe09ef17c02ef1fc16a9e1e1fa575]

CVE-2026-157509: sched_ext: Don't allow unlocked kfuncs from
ops.dump() and ops.init_cids()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157509

Introduced by commit 4c30f5c ("sched_ext: Implement
scx_bpf_dispatch[_vtime]_from_dsq()") in v6.12-rc1.
Introduced by commit 874fdc0 ("sched_ext: Add ops.init_cids() to
finalize the cid layout before init") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4fec59cdc2f3cdcdbb71d665b53daf384b36d60d]
stable/7.3: [296cd3d0ec1cf5b680610a37d7dedaba4d618e41]

CVE-2026-157510: jbd2: don't start a fast commit while the journal is
marked empty

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157510

Introduced by commit ff780b9 ("jbd2: add fast commit machinery") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [543341eba8f4f2c6de0aa7b74b3c50dd2c5825b4]
stable/6.1: [43b52c0d2c25fa959a9e4f118b653513489d93e0]
stable/6.12: [7f12f7800a1d8a33290cf62417e4bfe579ba3097]
stable/6.18: [70f01d4c56d7b82d9385e8b9b1e457feb6ac0954]
stable/6.6: [cad07ef6fe62c4d08c12c7d716368ea7c66a4409]
stable/7.3: [95a09582a99d4132078bef9bb46d296aec07cb4a]

CVE-2026-157511: ext4: do not advance i_size on a buffered write that
copied nothing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157511

Introduced by commit 665575c ("filemap: move prefaulting out of hot
write path") in v6.14.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e5db68ec43e9afc56ca3141ed16c70f0c6a48b0f]
stable/6.18: [133c470386e8142801ec29863f9bc03fdfe1007d]
stable/7.3: [371d3654d975959313678c8a749c56fe2d65634d]

CVE-2026-157512: ext4: do not report inline conversion allocation
failures as fs errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157512

Introduced by commit ed9356a ("ext4: convert inline data to extents
when truncate exceeds inline size") in v7.0-rc6.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [bbae5e26222e901ca412927ef8b4662e6586171a]
stable/6.1: [d38546b255af6ce9c62cbac5c1784e96fdf7c093]
stable/6.12: [b89ce7788bef3ae342fb7cd5198cecb853930aef]
stable/6.18: [80a3fff7a3c1dab35736e4481718c2192c8e4bfd]
stable/6.6: [35af18131126799dc3feb679c4c2948f62af7f9c]
stable/7.3: [b11f05034ab7b8e0dc1d21ab28e231c606f44da6]

CVE-2026-157513: ext4: validate inode block references during fast commit replay

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157513

Introduced by commit 8016e29 ("ext4: fast commit recovery path") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [58b186b5bbd295b0a3001ef4d40af1ea84501e5c]
stable/6.1: [b304263a6f6a313e01f0ef2d4d18c1abebbaf948]
stable/6.12: [d1ed1071e06071c8e533a2db6128811334224605]
stable/6.18: [02a975f6b7a08c4cad2fb4966b45d76fba660089]
stable/6.6: [4a1f75761d62692035cc59d469e265674b9edede]
stable/7.3: [5f9c71c18a466fcec0454221e86d59eaf0329412]

CVE-2026-157514: ext4: report unwritten extent conversion failures as
writeback errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157514

According to the .vulnerable file, this bug was introduced by commit
744692d in v2.6.34-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7b42853f32d97febf8e71e6a07b805b61f7a108c]
stable/6.12: [266ef7a1892024956b3f5d5f3c4c46aa8f47fa47]
stable/6.18: [a8fdf6ddca7c685c4ca892d2cb4ae42cea6dd25b]
stable/6.6: [ff7c9d941974e34937f27ec4a5b451d8b9c0bba4]
stable/7.3: [5fd3051223a089ad4f28a184682324aee2a35872]

CVE-2026-157515: ext4: fix extent status cache clearing when
truncating inline data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157515

Introduced by commit 0add491 ("ext4: remove extent cache entries when
truncating inline data") in v5.15-rc4.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d5fd7d0564d800d42302c6750b74b78f655fe81d]
stable/6.12: [86cdb84f7a64903e79ec8081e2e108e24c086745]
stable/6.18: [692982fb1f1b5c82ea1272c0f570d40cc604bd97]
stable/7.3: [0846ebdf49159c9f968462757b07d93103fa768e]

CVE-2026-157516: sched_ext: Attach fair_server before tasks fall back
to fair on disable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157516

Introduced by commit e7b6342 ("sched_ext: Auto-register/unregister
dl_server reservations") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [97e1c7d467d07734f8f5c8c64730e1f7c415bd46]
stable/7.3: [03f5afa15714b9952c07c70fac1eb7aee23ae782]

CVE-2026-157517: perf: Fix perf_remove_from_context() event scheduling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157517

According to the .vulnerable file, this bug was introduced by commit
050735b in v2.6.35-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d095321349222961813333277881b3c74f10b17b]
stable/6.12: [dca0c4f655d7941eeb12ad9a6f23386434c6d600]
stable/6.18: [84e54d868a61c6547090c90836ba5ef04c4b04f3]
stable/6.6: [fff645f73897ec8114839acf5ebf1f7fc63ee383]
stable/7.3: [55ef739467c40bfc6861f066a35d86cb1b017ef0]

CVE-2026-157518: mm/execmem: handle potential allocation errors in the
maple tree

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157518

According to the .vulnerable file, this bug was introduced by commit
2e45474 in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d80773cedde2eb66e5702d383b5eff0190e7693d]
stable/6.18: [0ddec64e3b09ad6210ee25aecee5ceaf3df59e34]
stable/7.3: [02095ab57bc5dcd60a2d38a7bd73d7229484693e]

CVE-2026-157519: tracing: Restrict perf filters that read kernel strings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157519

Introduced by commit 5967bd5 ("tracing: Let filter_assign_type()
detect FILTER_PTR_STRING") in v5.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9eb7e9068b26120b201e4b10237a5bbe5b95d855]
stable/6.12: [7bdb7b28fd07a317f7a45d5f7fabaff8c928a2bf]
stable/6.18: [aa98af956af917699439f4d0480f3bf1f6c848a7]
stable/7.3: [448002257bad8871645e447dcd95bdba0f305761]

CVE-2026-157520: ASoC: tas2781: Avoid possible zero-division

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157520

Introduced by commit 05ac384 ("ALSA: hda/tas2781: A workaround
solution to lower-vol issue among lower calibrated-impedance
micro-speaker on TAS2781") in v7.0-rc3.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f66297be665c067d2e96da9ce1c5767b587e17b7]
stable/7.3: [e1ba4f3376e45da5bee646b69b3e799e9ea6e1db]

CVE-2026-157521: virtiofs: zero the reply region of the argument buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157521

Introduced by commit a62a8ef ("virtio-fs: add virtiofs filesystem") in v5.4-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d2eb896e634c5c843600780164a9fc0f0cedf72]
stable/6.1: [9553e262e0bb8c1a3da85fac773f7509aa55f45b]
stable/6.12: [47db49e8a3ffcc6e7b039dcbd70248ad459991d4]
stable/6.18: [6a04797180b2517ae1397b9cb40d87e5c47fd687]
stable/6.6: [07747d7a71533f4cf0c037a86f299afb2bf1ba7b]
stable/7.3: [589f5b29de973340ce20743c46eec4ce28138121]

CVE-2026-157522: ASoC: meson: gx-formatter: change stream lock from
mutex to spinlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157522

Introduced by commit a295be8 ("ASoC: meson: gx: add gx-formatter and
gx-interface") in v7.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0bd345a04dc4e74fdd610464506706df0a46ff8a]
stable/7.3: [f5c9ff7d05fe6d38237ff8e000db8aa602bd1d46]

CVE-2026-157523: tcp: bound the rto_min of a route in tcp_rto_min()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157523

Introduced by commit 05bb1fa ("[TCP]: Allow minimum RTO to be
configurable via routing metrics.") in v2.6.23-rc5.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [314b35c8173cb5726ae4c3dd401d982e16de9482]
stable/6.1: [0597fc3945694277a1ec9cbec3c852879bbaa9c4]
stable/6.12: [800c7b0b6c1d90419c801376c4b6e16a552c8292]
stable/6.18: [ab8d7bdccbc541496126d55328f7a99480ccf44c]
stable/6.6: [e1ad70edefd98022ff7812be96a083ed0762392d]
stable/7.3: [471860bdc7ed3081d96d2990f981b6998ee1faa5]

CVE-2026-157524: tcp: don't let __tcp_set_rto() return 0

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157524

Introduced by commit 05bb1fa ("[TCP]: Allow minimum RTO to be
configurable via routing metrics.") in v2.6.23-rc5.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d2a5ad0367725f2833bbfcec25aae1e69d71ba1]
stable/6.1: [00b17b64f419c115cee572000788da617fec6b4c]
stable/6.12: [5d6655afc8bc35efd422b0f6f6cb936b4e4e0af3]
stable/6.18: [66f44c6fc16ce7b156db3c3f0e9f5b279abe22a6]
stable/6.6: [d157e1573c159ae04330fac22e950e8892f1cf84]
stable/7.3: [08a6774c54fbc7c838aa787421a4bce13ff25b29]

CVE-2026-157525: ALSA: memalloc: Fix DMA allocation retry cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157525

Introduced by commit dd164fb ("ALSA: memalloc: Drop special handling
of GFP for CONTINUOUS allocation") in v6.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9a4a81718b057eb8768ea87aceacafdfaf3a8b38]
stable/6.1: [a046a61db3e1efbd9ff28ae9425794cd521956d6]
stable/6.12: [78b3cdbcef7667da9e4c151e1f4a1a52ebc25948]
stable/6.18: [2856fda542696d72ad807f74e797a3f1ea73d010]
stable/6.6: [4b419a2b89c864c7c06dbb49b60122c681eff072]
stable/7.3: [6da6ed32c69bab8feba9f3e3730863c288d2a9cb]

CVE-2026-157526: veth: wake the peer txq when deleting NAPI

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157526

Introduced by commit dc82a33 ("veth: apply qdisc backpressure on full
ptr_ring to reduce TX drops") in v6.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [b2f4c44d7d83770ee1f235a732d8e1fd831c4926]
stable/6.12: [dd9e28fdb424136c77c6ec061cbc1f8cfe3420b3]
stable/6.18: [1880e0b4ba54c98df19a5336a8d02f45c13611da]
stable/7.3: [11086706ef4f3139f5ce0e62d00895dceec0dd4f]

CVE-2026-157527: amt: create relay tunnels only from authenticated Updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157527

Introduced by commit cbc21dc ("amt: add data plane of amt interface")
in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ddd3a1c207f2f777f01d02110e556a187da73c6]
stable/7.3: [4f38636aa049c90278e1ee64889c4df39245615d]

CVE-2026-157528: amt: reject a gateway Query or Data from 0.0.0.0
before a relay is learned

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157528

Introduced by commit cbc21dc ("amt: add data plane of amt interface")
in v5.16-rc1.
Introduced by commit 30e22a6 ("amt: use workqueue for gateway side
message handling") in v5.19-rc8.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4fa7f8daed658c122bf0407dca9d5a26863f37c]
stable/7.3: [0f2d68e4a05efdfa3cf59e2ca81715af507b4e8c]

CVE-2026-157529: amt: fix use-after-free when a Membership Update
re-arms a freed tunnel

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157529

Introduced by commit cbc21dc ("amt: add data plane of amt interface")
in v5.16-rc1.
Introduced by commit bc54e49 ("amt: add multicast(IGMP) report message
handler") in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5931fd2440de6ade0b0017d718635c6dceb0d95a]
stable/7.3: [3c26d56469ab5d6d0098aff20621859c3b652a9e]

CVE-2026-157530: amt: stop receiving before amt_dev_stop() tears down its state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157530

Introduced by commit cbc21dc ("amt: add data plane of amt interface")
in v5.16-rc1.
Introduced by commit 72d3b9a ("udp_tunnel: Remove synchronize_rcu() in
udp_tunnel_sock_release().") in v7.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd057fd9c742cd37a210452c8ffff1777a3fd205]
stable/7.3: [effa79e7b806f6a00c557b481627491e3ad03cff]

CVE-2026-157531: net/mlx5e: Hold sync_lock while resetting VXLAN ports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157531

Introduced by commit c5eb51a ("net/mlx5e: Fix VXLAN synchronization
after function reload") in v5.10-rc4.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d61480a622be17e5aa981f7ef4e6a0230b1d9049]
stable/6.1: [2a87372ff9abd0c6e7bf738182a112c506963e24]
stable/6.12: [8c8210dd13a9ce075cf784216a2a792ce258e919]
stable/6.18: [6142f23f02164486bcb293fdb9ecd7e7d6e064c6]
stable/6.6: [25ca07d6a01be8f462880b793fb69dca14cd7f11]
stable/7.3: [ba224366607a8fdf037c01e39af7625078cd6ef4]

CVE-2026-157532: zonefs: check multiplication overflow in zonefs_fname_to_fno()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157532

Introduced by commit 3a8389d ("zonefs: handle integer overflow in
zonefs_fname_to_fno") in v7.1-rc5.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [fe779a359d40ece9060932467b5dbe464d43f00e]
stable/6.12: [d60be33b0b63449b189d0711e63a585e9f26e836]
stable/6.18: [920a9309ae67d55f9b6e5e2d3d4be14a1688e8b7]
stable/6.6: [0f78644639e94f9d08d3ac45e50be9fa07ab989f]
stable/7.3: [db27e9d064b53bb8e3961c0c01a845f390d9b77c]

CVE-2026-157533: drm/vc4: dsi: Register the PHY clock provider with devm

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157533

Introduced by commit 4078f57 ("drm/vc4: Add DSI driver") in v4.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db9a489077cbe9217b7bc2b47ebf0fabc5f1a56f]
stable/6.1: [6054c90c3115a9fa449adedeb892a8c10dbdff3e]
stable/6.12: [92b6314dd925c83ea34fc0fd6f44990bba13fe23]
stable/6.18: [b767e661ac57d0783660c452608a128ab13470fa]
stable/6.6: [f9af38d5b127f41e890c38b7a6d9debe40b18410]
stable/7.3: [f9f28f8ceb020f87a64c04ce6e7df42cc8622d34]

CVE-2026-157534: net: lan969x: fix RX ring stall on frames from inactive ports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157534

Introduced by commit d84ad2c ("net: lan969x: add FDMA implementation")
in v6.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1a47bc214d00fbfaeb9a963a8aac2e4e58d36e71]
stable/6.18: [8ca16766878514a33c2cf5a58ff59ffe60246c0d]
stable/7.3: [afb64e2a44934ffe29bc3ed4ce3bb2a07940f7f2]

CVE-2026-157535: net/mlx5e: Fix XSK pool corruption when switching channels

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157535

Introduced by commit 3b88a53 ("net/mlx5e: Defer channels closure to
reduce interface down time") in v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [ff1ee9cc8993b1e5cf6459108dba1576fee221d0]
stable/6.18: [39e148f52d6e26759562bd87bbc413e885b1638b]
stable/7.3: [4f5d376d78f9677e928da63f514182a740b54662]

CVE-2026-157536: tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157536

Introduced by commit ff4cc3a ("[TUNTAP]: Allow setting the linktype of
the tap device from userspace") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0a3778b93be43f80ac529a1305a521ac55207a95]
stable/6.1: [fc2d9a4ecf1952cf3287ebd251cb82c92b27ab97]
stable/6.12: [d6f4b76abde4e2ee8f50e529d1b56d5b32a48c3e]
stable/6.18: [a6ed57d41e2e2208a2cbd67988bf476397dbf369]
stable/6.6: [2d302fa1a87eedb5bf7e75c547b3579d399ad48a]
stable/7.3: [455cb0b38b48fe8cb7637878edacef7679b06cd3]

CVE-2026-157537: net: spacemit: Hold RTNL lock in emac_resume() and
emac_suspend()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157537

Introduced by commit bfec6d7 ("net: spacemit: Add K1 Ethernet MAC") in
v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f60eae61466cca9b50690bd3f2b5b4b2397d9376]
stable/6.18: [ce8f6df71d90fad02d36760128f5b1b16f55e4e2]
stable/7.3: [8789751fb462a521a16cead9cfdccee1c78f728f]

CVE-2026-157538: net: spacemit: Fix TX timeout work deadlocking on itself

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157538

Introduced by commit bfec6d7 ("net: spacemit: Add K1 Ethernet MAC") in
v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0dcf21648f258d2be36def2aacc8c7ee5e15e2ee]
stable/6.18: [9dae89362450f9670d3eb21c0499ab04bb8ae8e7]
stable/7.3: [5f6d591adfad8293fe36eff35e52db08dd591eaa]

CVE-2026-157539: net: ena: set admin device pointer before queue allocations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157539

Introduced by commit da580ca ("net: ena: add device distinct log
prefix to files") in v5.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c5e5ac57b559962498886435394b9cbcef20d553]
stable/6.1: [a8d1835719450c6b9a5e28b43f1deefb107eaf27]
stable/6.12: [1fb433c88e54b4e366d8e56782d9eae299008ddd]
stable/6.18: [08f1c4d8d9cccc4a2ffe083f119279e3820f768d]
stable/6.6: [d4ca58dc855c7d77e72b80df8d3dcd4b516b34df]
stable/7.3: [e3b90df2eadb18b245005188c56e51bf9b4a6033]

CVE-2026-157540: net: ena: avoid double-counting TX DMA mappings on failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157540

Introduced by commit 38005ca ("net: ena: add functions for handling
Low Latency Queues in ena_netdev") in v4.20-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6e9764591bcc34705d1c7bb13b31b7e161db4110]
stable/6.1: [76c06e1ab3cfcfc28aa461813da9f17a0ad2ee0f]
stable/6.12: [f81bae40e1874e8888ae960553310f9397806348]
stable/6.18: [2fc5c21c7a70b881c24943b7c7e0418a9578a381]
stable/6.6: [fe63694e81e4833777ef22a67c4df73f902ef653]
stable/7.3: [3c91ba6e8816e7fb4a8b49a1a792b966bd70e4fc]

CVE-2026-157541: net: stmmac: Clear DMA errors for multi-channel interrupts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157541

Introduced by commit 6ccf12a ("net: stmmac: use interrupt mode INTM=1
for multi-MSI") in v5.13-rc1.
Introduced by commit 1b9707e ("net: stmmac: enable RPS and RBU
interrupts") in v7.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [686b5f47f8cc6ec8ad092dd10d944a75d731ea5b]
stable/7.3: [db1668bc28583d1f418e335b99869588940d0e3f]

CVE-2026-157542: accel/rocket: Keep scheduler allocation in rocket_file_priv

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157542

Introduced by commit 0810d5a ("accel/rocket: Add job submission
IOCTL") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9bca2b5f1a4fa93ed628d47e66d1d8df86937131]
stable/6.18: [566c5d43487f2296913580156eaa09942cecbe5a]
stable/7.3: [5e6908c16bfc27b6d349b52855ec3bc4e8144011]

CVE-2026-157543: accel/rocket: Check allocations before use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157543

Introduced by commit 0810d5a ("accel/rocket: Add job submission
IOCTL") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d341ef030f3ceb8bf25e462b23c0b4addc5d7380]
stable/6.18: [62d03b677de7e18f3c9d5548686a697fb442796b]
stable/7.3: [c2565275d64b0a5c2fb71d91e2123b71e56b0b65]

CVE-2026-157544: Bluetooth: hci_conn: Free the unset handle when
adding a connection fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157544

Introduced by commit 181a42e ("Bluetooth: Make handle of hci_conn be
unique") in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [1f150a0bb8a1a2302f6895ac410f0aaaaa63b756]
stable/6.18: [abdeaea99df10971c50c2d22a7659d3c2451662c]
stable/7.3: [b057cfc03a05fd1f5467eff1ef04636426d5daa3]

CVE-2026-157545: net/mlx5e: rep, Fix races between devcom PAIR event
and uplink close

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157545

Introduced by commit 898b078 ("net/mlx5: Add send to vport rules on
paired device") in v5.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e9b2ad9b8384cd3c417cd5e2c3bc7eee4a72791]
stable/6.12: [6b1a31ce5544d334f3b3218ebc4a43d0e9752235]
stable/6.18: [c847b9fed3a7169974918c34f6ee0801566ac712]
stable/7.3: [fbcf84cf7a6938e2d98725468bbd357a859f4a2e]

CVE-2026-157546: regulator: axp20x: AXP313A: set ramp_delay

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157546

Introduced by commit 60fd7eb ("regulator: axp20x: Add support for
AXP313a variant") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [29219e5254abb48aa98feb1b5d7e7002bc917cec]
stable/6.12: [dd737744e0ba2164f61e79948f0a51002fa2bddc]
stable/6.18: [5e1b026c5f1d9886098f8213ccd90555df369ed5]
stable/7.3: [6886c2c1713ada1ed2453711845aaeec63c11a2d]

CVE-2026-157547: pinctrl: ocelot: do not use the chained irqchip
behind a sleeping bus

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157547

Introduced by commit 181f604 ("pinctrl: ocelot: add ability to be used
in a non-mmio configuration") in v6.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5cf0969621bc014b5305e6ff8b7e28f20060c3e8]
stable/6.1: [12e3e9413dc68a196149c78810531d4fc087870c]
stable/6.12: [91de4f774dcf76bb703f1fe49c4dbac2f54e5c7a]
stable/6.18: [517bfc0421690fbd8bbf6b7c9ddb4968a72bf0e9]
stable/6.6: [37bcab2f32eab268770eb04d1c46e2445836b326]
stable/7.3: [3da3cd5df417e07ae51f86f76c4f65cfc222db3a]

CVE-2026-157548: pinctrl: ocelot: use a raw spinlock for the GPIO regmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157548

Introduced by commit c297561 ("pinctrl: ocelot: Fix interrupt
controller") in v6.0-rc6.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [754c5f89ae2eafd6aabb4ef01917211faa0485ce]
stable/6.1: [ddb8cd14a3efb292233c2c3f3b848fa698170999]
stable/6.12: [d195a0d75983364a5ca1ebf9d6710aa8b0ab4d7f]
stable/6.18: [48b2073ee881ba3194524b7d9a26ac5858910984]
stable/6.6: [6b315f0140b1c7a96bce9f7df065d303bf970988]
stable/7.3: [ba21a62cbcfd70e08ca3670335e7102c86521e0a]

CVE-2026-157549: bonding: reject IEEE 802.15.4 and 6LoWPAN devices in
bond_enslave

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157549

Introduced by commit 872254d ("net/bonding: Enable bonding to enslave
non ARPHRD_ETHER") in v2.6.24-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [297ae15901733df7562a6781613fb49f3d270401]
stable/6.1: [9316c4039f824b963f47d365e314a835cc402f63]
stable/6.12: [0ee1650e4f6e659e9399503fefc764ec08878b99]
stable/6.18: [b391084a2e7d642d75462c81bbc99279a2ceaaf4]
stable/6.6: [2d72a3eea8aabd573c007b3af3162317b84199e2]
stable/7.3: [d11194842228ad9a86b1bc29ac029efc9f6b463c]

CVE-2026-157550: drm/vmwgfx: Fix NULL vs error pointer bug in
vmw_prime_import_sg_table()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157550

Introduced by commit b32233a ("drm/vmwgfx: Fix prime import/export")
in v6.9-rc5.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [1914e9ac680d04613d25e545a2733d2e4d870fe3]
stable/6.12: [0ad32b30ddf60f1e3407f1da9e288fe5ecf9a1ba]
stable/6.18: [3d305903116d27055a7ce161ef737b24cf551f64]
stable/6.6: [0dabec1feca278a2ccd0c5205e3000901fe06578]
stable/7.3: [b641c139dcb6dcd7d9dff45149b2d03656ef1380]

CVE-2026-157551: sctp: validate SACK pull length against chunk length,
not skb length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157551

Introduced by commit 730fc3d ("[SCTP]: Implete SCTP-AUTH parameter
processing") in v2.6.24-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [533ec433efdc11196f438da90d683053a57257ff]
stable/6.1: [31ead3551e0821147d997f59301e78ea99214e1e]
stable/6.12: [beb2a6fadbc140d25c08eaeb5056bd3b826e8771]
stable/6.18: [31fef67f2cb7b9df7a6fbb359d9b3fec2514186c]
stable/6.6: [62d4112a8053714f7f5b33c2aa42fea7d44d64b3]
stable/7.3: [a6663f5c339eb899198708a711a095b83e772a7e]

CVE-2026-157552: virtio_net: Disable AF_XDP pools on queues above
curr_queue_pairs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157552

Introduced by commit 09d2b31 ("virtio_net: xsk: bind/unbind xsk for
rx") in v6.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1932779607d2fc895464c676a2a420aa07403976]
stable/6.12: [9f5edd77fe26117d246b452095465e64fdc67b7a]
stable/6.18: [e984c7abc905ab2df69720f5ad8dbbca66cb0338]
stable/7.3: [681bf1383740e111c9d44556bfd0a37268e4367f]

CVE-2026-157553: team: validate the length of U32 and S32 option data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157553

Introduced by commit 3d249d4 ("net: introduce ethernet teaming
device") in v3.3-rc1.
Introduced by commit 6982163 ("team: add signed 32-bit team option
type") in v3.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [de9886cb02f3efeba86a9c6f5f9f6a31d8b006fe]
stable/6.1: [89290e78bf2f3dca585d213d03ad8aa818d61522]
stable/6.12: [9bec7e50cf70d566fa0e22caa5fe4ca7286eb955]
stable/6.18: [6c270d36d473005096ec624eb0e00ddd808086b1]
stable/6.6: [f924ce45c83a360422f8a1ed6ba9d540f627e85a]
stable/7.3: [4f07b6310cc7842ae215e8461b74e6977def28ad]

CVE-2026-157554: net: dcb: flush rewrite table on device unregister

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157554

Introduced by commit 622f1b2 ("net: dcb: add new rewrite table") in v6.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6836fa400109ac8495224a35f9b2c16dc9d0d129]
stable/6.12: [0e1483e26e30847eb56a607b19720dd4a5bee540]
stable/6.18: [975ac2409010aaeece9cc6e304f2e8635df0a0f2]
stable/6.6: [c068be0f144575ed2c66ec915d4601053ee94f48]
stable/7.3: [5bb86e4c17d290d49faa5fef59b8498f2b127366]

CVE-2026-157555: ipv6: ioam6: do not modify shared tuninfo eh.nexthdr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157555

Introduced by commit 3edede0 ("ipv6: ioam: Support for IOAM injection
with lwtunnels") in v5.15-rc1.
Introduced by commit 8cb3bf8 ("ipv6: ioam: Add support for the ip6ip6
encapsulation") in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5aac571d919087d766d85729e0b53f41d275eb7b]
stable/6.12: [180f1a99184968204fbc138bb75a8493014fe9fb]
stable/6.18: [8f7fcc0b5055c87f881752cd57836dffe1bf704a]
stable/7.3: [0a466d5fcf8dcbc0af2ec7cd4e9eaff34ff80e48]

CVE-2026-157556: cxl/region: Reject a repeat write of an endpoint
decoder to targetN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157556

Introduced by commit 9995576 ("cxl/region: Move region-position
validation to a helper") in v6.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [b8183f9259b55fd79ecd0f2039bb4e9393eac936]
stable/6.1: [9d0e1457647f4994f34ca10b1e71c07c645e1e95]
stable/6.12: [18bc617c91a8e0f3c5a2829bd43d6d8c47cb9fd3]
stable/6.18: [da4f3fc00ba3a2057fe4b550648133fc7ac47efb]
stable/6.6: [eb201d196ad27b9fb90953c7f2d5a61c5966ffa4]
stable/7.3: [8c64774e875f5218f03f59d947e60e82e7164f6b]

CVE-2026-157557: ASoC: meson: aiu-fifo: prevent sleeping when spinlock is held

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157557

Introduced by commit e871231 ("ASoC: soc-component: use io_mutex
correctly") in v5.9-rc1.
Introduced by commit 6b59c53 ("ASoC: meson: aiu: fifo-spdif: soft
reset the S/PDIF datapath on start/stop") in v7.2-rc4.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [0d40a91ca56e727851fddf3567982e14bcdbde5b]
stable/6.1: [a2139bf5e57e0a07a803b857e0df7781d097041c]
stable/6.12: [f1c9ac0e82c9a39ffe03b8880377d773d81bb647]
stable/6.18: [d297809c79ba05496f098a0906073fa4210563d3]
stable/6.6: [fc2cd65a61ad2f4a1a5041df4763d58fe3950fd1]
stable/7.3: [cda0397da4859f4b631d3f615e4aa40d2e82a9e7]

CVE-2026-157558: Bluetooth: L2CAP: clear the SDU before the receive callback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157558

Introduced by commit ce60b92 ("Bluetooth: compute LE flow credits
based on recvbuf space") in v6.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [76248359ac32e97cd7d1bd55a4c94a2ad4009871]
stable/6.1: [07f715a5e7e310fd8db39b01ca6bdf2e852d29dd]
stable/6.12: [afbbf0a45c7616ca41f870871eb73c95668c6dd8]
stable/6.18: [2ec45872fa333ea8695d50d65a2d8713ea968f50]
stable/6.6: [050241ad3df2df5eb9c9eb83d698a550a912dc3c]
stable/7.3: [a0bdc0f2c8f9cca5e3dbbccd5aff0e659ebc8c18]

CVE-2026-157559: accel/rocket: wait for a running IRQ handler before
resetting a core

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157559

Introduced by commit 0810d5a ("accel/rocket: Add job submission
IOCTL") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dce0eba182f2e18c5b5312d6ca18eb23dce73531]
stable/6.18: [0f937eb672713dad015b5a7997696b7bd6bf81a3]
stable/7.3: [23c10352381bbe9bdd199ec205312d46903fbde8]

CVE-2026-157560: accel/rocket: release the shared device's devres on teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157560

Introduced by commit ed98261 ("accel/rocket: Add a new driver for
Rockchip's NPU") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [349a91af66d6a50ac3b82fd025dca7289a5b8ec3]
stable/6.18: [a7fd5db8b6ad96a5f09b4416a2a8b77c30ab95db]
stable/7.3: [6aabd3ee3e2401522136a1df94cf0c9536ad7e0d]

CVE-2026-157561: ipvs: do not create conns from packets with port 0

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157561

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7439e0fed91f55e4b48b9e725ad60575cb881d09]
stable/6.1: [7f997d662a6cefe73c3cb0124c0ef72f6b45362e]
stable/6.12: [f0788907e81555148972d2c7f35720eab9d70b29]
stable/6.18: [a4aac05d1696cabf8be292a5cad76caa20ad3ee5]
stable/6.6: [5dfc06e69c64d8af6e3e6f9b35b06615a7592b8c]
stable/7.3: [34731d58bf8cb689080686b9a0ac1a353145fe44]

CVE-2026-157562: bpf: Fix verifier model mismatch on
__sk_buff.remote_port narrow read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157562

Introduced by commit 8a31db5 ("bpf: add access to sock fields and pkt
data from sk_skb programs") in v4.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4722bac72de6f220e3e89fad04588ce606d49e6e]
stable/6.1: [2f7bd2a9e490d38b4acc53e88d3c3b420927bc4c]
stable/6.12: [d8b3745d31742598dc9b91a4b3bb1099afbc8c06]
stable/6.18: [70cd3886e98cc7940d4621a30cbbcf5a7de2d000]
stable/6.6: [c2b3b2ce909f9ede7caa5b28cab99a26359a7d8b]
stable/7.3: [842ece5d3962faeafa3d0969b01464b814b82a34]

CVE-2026-157563: bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157563

Introduced by commit 6af36ae ("lsm: add backing_file LSM hooks") in v7.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [ab86b62012b9e046b9b7d7f4b637e31eab273549]
stable/6.12: [9ddf8426d2280922b1b97feb49094d8bc4aa3a7e]
stable/6.18: [96ce0a6756582ce211ebc3634b194edcc25c0dd2]
stable/6.6: [8bd431bc7d6561db3b5b1993c3477859bebae262]
stable/7.3: [662c3a867db347727a4b0718463555db740d34fa]

CVE-2026-157564: accel/qaic: Harden checks in BO execute and wait IOCTLs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157564

Introduced by commit ff13be8 ("accel/qaic: Add datapath") in v6.4-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d48ea86919434695da12d280dccab72b094397e1]
stable/6.12: [34cf0992eaab396066daabab5760bf65eefed3f8]
stable/6.18: [686fa34b6a4e1e0aed2c45b44a492c607efc1c20]
stable/7.3: [e76188ba1dfc57f93b482b8ba77dad0f165a6f69]

CVE-2026-157565: bpf: Use dedicated workqueue for freeing BPF programs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157565

Introduced by commit 7221066 ("mm: vmalloc: offload
free_vmap_area_lock lock") in v6.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bd59a58663895778da607fd02a8f17a93db97d16]
stable/6.12: [4bab942f595b8903a3a12ec9a07e2bbf3f9dbe8b]
stable/6.18: [9e53abb3aa32af1df306190be09ca7ed2f66795a]
stable/7.3: [2f2aedea06e7e088a1b81938ba41b6e911c642b2]

CVE-2026-157566: bpf, sockmap: Fix ring capacity invariant break in
bpf_msg_push_data()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157566

Introduced by commit 15ab054 ("bpf, sockmap: Several fixes to
bpf_msg_push_data") in v6.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [f6562cd116a013a5a9b549e51d79ba658f9f8981]
stable/6.1: [02aa01f4e65ab37ba97b1b56149643dbe7301364]
stable/6.12: [474f49544cb110b0047ef475534386631e6665fc]
stable/6.18: [4096d1343da3d3347770701c55018e1b874f2afe]
stable/6.6: [36c1074dc62673f93fd8352e16099c16b8692790]
stable/7.3: [79621961227bc0a52fc09885dab45d35000a751d]

CVE-2026-157567: Bluetooth: L2CAP: Fix size check for receive buffer space

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157567

Introduced by commit ce60b92 ("Bluetooth: compute LE flow credits
based on recvbuf space") in v6.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [3b069de8a5d688c7e8381b99d6cdb7467fcae0de]
stable/6.1: [fa2c7eefe55df513037b5188b81edf0e8d7be0ec]
stable/6.12: [3fa20919fce6bf76069666bd5c22f56c3e3d0a72]
stable/6.18: [95ee56cd6f085e8d854bbb5d1d3c888feb75d1be]
stable/6.6: [5fa575c6f9ce8d56a03a1701d20dba6a417e8260]
stable/7.3: [0d5a195766a72b706064485e7725a999a568aea6]

CVE-2026-157568: Bluetooth: hci_sync: Drop the command's sk reference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157568

Introduced by commit cba6b75 ("Bluetooth: hci_sync: Make use of
hci_cmd_sync_queue set 2") in v5.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f3183d7ad10120437bcc3f4a751cd256ba69793f]
stable/6.12: [a56de6c12ad46b89a32fcb4a64f0a82681dee8ad]
stable/6.18: [01d2327035edff3f008a5857f0bc574fbf1faa32]
stable/6.6: [4ffda6bcb6d4d76fdb898a1ab992cdbbbaddc289]
stable/7.3: [39d7655117e71a6f348fde75d43fa065657dcaea]

CVE-2026-157569: Bluetooth: SMP: Fail if local and remote public key X
coords match

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157569

Introduced by commit 6d19628 ("Bluetooth: SMP: Fail if remote and
local public keys are identical") in v5.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt

Fixed status
mainline: [fd038b82c71baa8dfb80e1781e53c0dbbda84e70]
stable/6.1: [7685c2b22d1343ea422f377de7498b8997503d54]
stable/6.12: [51dac8ef4497e072f5a35502779a85eed0148a39]
stable/6.18: [22578695b735e6220e5fd312cb457a5ca2415a74]
stable/6.6: [82974ea4613c7ab01cecd37cf695528e989ef5b0]
stable/7.3: [57f801f9ffa30bd0a0fe02e8fb248b996da51a75]

CVE-2026-157570: RDMA/mlx5: Add missing error flow in mlx5_ib_set_vport_rep

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157570

Introduced by commit d6c9b4d ("{net/RDMA}/mlx5: Add LAG demux table
API and vport demux rules") in v7.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da0c7b9ba5e91b745aeb857be096a60d63c27ec8]
stable/7.3: [d46e2850f7d9b27c4a0604a5f9b563361f2ef699]

CVE-2026-157571: powerpc/perf/vpa-dtl: use GFP_ATOMIC for DTL buffer allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157571

Introduced by commit 4708fba ("powerpc/vpa_dtl: Add interface to
expose vpa dtl counters via perf") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9500416c8aa7c271b85be6a0d5856da62b60223a]
stable/6.18: [2a4258c8f58bb5810d898a19e9931b2aeb3b87ea]
stable/7.3: [de230a22c383e2cc1ad166a819d9a949d79a58aa]

CVE-2026-157572: Bluetooth: vhci: Serialize packet reception with
device creation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157572

Introduced by commit 23424c0 ("Bluetooth: Add support creating virtual
AMP controllers") in v3.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f8ba3e2e82f06cbd469d6ee249fbf86c138247c9]
stable/6.1: [21b3819c4e56580eda32ad4514d9cc52f4628b57]
stable/6.12: [497fe895871af8fde3e37ffcabfe54f4e5ae7fb5]
stable/6.18: [07baaeb71d34dec9f68cce586dac313d57eba33c]
stable/6.6: [eab6d2d120f060c765f4b251de10848e27588ffe]
stable/7.3: [43196629116d635be875c48a121d715cba447261]

CVE-2026-157573: Bluetooth: vhci: Flush suspend work after removing debugfs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157573

Introduced by commit d16e6d1 ("Bluetooth: hci_vhci: Fix calling
hci_{suspend,resume}_dev") in v5.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [58d8a0955065fb00824865dca5b573a1becbb1ca]
stable/6.12: [22e51e0f057bf3ef2759678c9c8c2a34fc9a4cd2]
stable/6.18: [c93fa7e1c4fad1ffdf50776430d95c842f8475b0]
stable/6.6: [4eadf0ff98c9f17b10aee89b6687e182fede03bb]
stable/7.3: [35c08358c26d52f778437f118bb32d7194545153]

CVE-2026-157574: Bluetooth: hci_conn: Initialize the device before
hash insertion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157574

Introduced by commit 94d9ba9 ("Bluetooth: hci_sync: Fix UAF in
hci_disconnect_all_sync") in v6.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [d9a1bd14caf5d235499319f7aee9e641c12d90a9]
stable/6.12: [e5a39d80974096971486e7b652b5da4bdcd39694]
stable/6.18: [71465883b37e1f4c96e529ae46ecebca1eae756b]
stable/7.3: [0d7aa90ffbdbb6ac2af1fa68dd798e34b34727f3]

CVE-2026-157575: iomap: don't punch delalloc under a dirty EOF block

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157575

Introduced by commit f43dc4d ("iomap: buffered write failure should
not truncate the page cache") in v6.2-rc1.
Introduced by commit f6f91d2 ("xfs: punch delalloc extents from the
COW fork for COW writes") in v6.12-rc4.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6fe08320c38cc1165dc9193dcd3aa5539a6f9e73]
stable/6.12: [f2b67d63acf4bfae972fe85233d5fd7d2bad9b6b]
stable/6.18: [a3e77d577ca3d7bac18cc05e68d3818b66bdff23]
stable/7.3: [67c6c22a20fdb5ca5ae26f44958753e8166687ec]

CVE-2026-157576: xarray: clear the new head's parent before freeing the old head

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157576

Introduced by commit 58d6ea3 ("xarray: Add XArray unconditional store
operations") in v4.20-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9378306c5d3db7e733d60a8b85a22b2b143ecffd]
stable/6.1: [0c3e97f41fee6e11e769241fcdc6ab4541d758ac]
stable/6.12: [5b0af4ff05dd408a2318637d23d33aa9453a7e91]
stable/6.18: [73b8bab264e93fb8ec4b83a5c57ffa7a0c76e66d]
stable/6.6: [440ec0831f3e40f7589b3a8584caca0f79d730b1]
stable/7.3: [404d86a4950eba05e15250f706c2399a8f7cc70e]

CVE-2026-157577: scsi: ufs: mcq: Poll OCS after sq cleanup for device
management commands

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157577

Introduced by commit 8d72903 ("scsi: ufs: mcq: Add supporting
functions for MCQ abort") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e510b597d8afca2e790e2b5429bc5e01e3386f65]
stable/7.3: [cf2bea3d17cfb43581da1b0603eead2fefe2e68b]

CVE-2026-157578: nvme-tcp: wait for in-flight TLS handshake callback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157578

Introduced by commit be8e82c ("nvme-tcp: enable TLS handshake upcall")
in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [284894b212b5895047c4159525467510d707de5a]
stable/6.12: [a5b9c241a13fd3016cff1aade719534f4ef1a226]
stable/6.18: [db187f430051d7c7716cd48f3c27a91c82ae190a]
stable/7.3: [65dfe2d683a5afc4961361c007e0cb69904a1c8e]

CVE-2026-157579: nvme-pci: shut down the controller if disabling the
HMB fails on suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157579

Introduced by commit e5ad96f ("nvme-pci: disable hmb on idle suspend")
in v5.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82dd68297483afdc3be48e9d77f2dc4adb7a6941]
stable/6.1: [1d46daec81a8c99f982508eeb4898d4e235487e1]
stable/6.12: [8e5717deba09aa9612f0b76b8b24bb65425631c2]
stable/6.18: [3984c3ef593ca24ea91fcc8b8b9a60c86912b597]
stable/6.6: [c5ffb71026018c00fd7cf10be2baa9d2a6b5fe48]
stable/7.3: [4ab1865942fc952120a3c2946a9722d3a9890f13]

CVE-2026-157580: RDMA/uverbs: Zero the QP attrs in ib_uverbs_query_qp

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157580

Introduced by commit 7ccc9a2 ("IB/uverbs: Support for query QP from
userspace") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [997ca6555b9fc38a4048fcc477e5f3a26cbe4415]
stable/7.3: [5f93cc57f58949fea293742762fd09e2798b9cab]

CVE-2026-157581: scsi: leapraid: Fix init_cmd_priv error handling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157581

Introduced by commit 5597088 ("scsi: leapraid: Add new SCSI driver")
in v7.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [04feb5fd2c23894ebc2cdaf4a4cc38b8667b17ac]
stable/7.3: [10dd5ce3de1109c40f0e0fec6680f19acb98352b]

CVE-2026-157582: bpf, sockmap: Clear the end mark of elements added by
push and pop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157582

Introduced by commit 9974d37 ("skmsg: Fix invalid last sg check in
sk_msg_recvmsg()") in v6.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0048086bd3616b2b3b1b0f122f6268360769a756]
stable/7.3: [04271b1ffbce13dc058fe399ad54037e5c47db30]

CVE-2026-157583: bpf, sockmap: Keep the rest of the cork after a redirect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157583

Introduced by commit 4f738ad ("bpf: create tcp_bpf_ulp allowing BPF to
monitor socket TX/RX data") in v4.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [13c41b87e4a7f587cfec463c7b02bdbb543caa80]
stable/6.1: [68d1dab1d334cabaa5ec0ab3fffcdb7890975832]
stable/6.12: [a555493717650151d96c282501f22bae97415689]
stable/6.18: [2a9465de36c0892439be9ccef07979d72d297ce3]
stable/6.6: [cee46103e1fe95d97b6f6a1dba85da5767c23130]
stable/7.3: [e7b7ee268ba4afaff95ed4da545e26c88b7c20a4]

CVE-2026-157584: bpf, sockmap: Check that the redirected message is the cork

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157584

Introduced by commit 4f738ad ("bpf: create tcp_bpf_ulp allowing BPF to
monitor socket TX/RX data") in v4.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [815cfc482e631f713d18944d4e81c1d41fe91fcb]
stable/6.1: [2eaa50b9d556eb2283c5911e90bd6f8caf1953b9]
stable/6.12: [5d4722584dfb51ebcda86d80b1487dafce5b5bc2]
stable/6.18: [7848610a4d739b8d6b32ca8ea94b739eede6420e]
stable/6.6: [df9440282b5457cc88082f389724d3796b298ff3]
stable/7.3: [9d095ad69994a901da129d4e623c2bc446c4f221]

CVE-2026-157585: bpf, sockmap: Clear the redirect target before the
sk_msg prog runs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157585

Introduced by commit e5cd3ab ("bpf: sockmap, refactor sockmap routines
to work with hashmap") in v4.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4c2fe0b9a6206420cc71e1ba4675238b43cb18f]
stable/6.1: [63fc96c0508d77c5c87bbf101b50b45c01863ea9]
stable/6.12: [d66636e12db4a53a97489a1b255b0055bc4922bc]
stable/6.18: [ea609ba901f1c6ed2a6c78f44dc62a33ea8a6c19]
stable/6.6: [d0346aa211111438f28082d453fac9f7999f9a90]
stable/7.3: [eb3ec7af5ff61e0e5f9fcd96eee38408c2e5b9d7]

CVE-2026-157586: bpf, sockmap: Don't copy 0 bytes into a full cork

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157586

Introduced by commit 604326b ("bpf, sockmap: convert to generic sk_msg
interface") in v4.20-rc1.
Introduced by commit 031097d ("net: skmsg: fix TLS 1.3 crash with full
sk_msg") in v5.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a912358996f8f9ac16690c358b05bbcfc59f7666]
stable/6.1: [032497faecb0eb91d3087264de9ecfae2a6686bc]
stable/6.12: [b4342f9ada658b7434c2059f027861bfded9b035]
stable/6.18: [1ab29dad59d6c79d8be56844d1b1a936fabad3ce]
stable/6.6: [511bd1d6b92299ba3a42e51d64eff77a5cf6fd59]
stable/7.3: [847fa795c0cc58625e73b14c1608adb0601212d8]

CVE-2026-157587: bpf, sockmap: Reset the copy position when corking

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157587

Introduced by commit 91843d5 ("bpf: sockmap, add msg_cork_bytes()
helper") in v4.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [12c45473dfe7b5438d253e67bc7bdf2bb98e3108]
stable/7.3: [1fea7a2366c1a17b6f4469537e697ed2dc0db67d]

CVE-2026-157588: bpf, sockmap: Check the TCP state in recvmsg()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157588

Introduced by commit e5c6de5 ("bpf, sockmap: Incorrectly handling
copied_seq") in v6.4-rc4.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [9f5763e6287a7a35a807c527874e7033ba3038cc]
stable/6.1: [abdb0a9ce35826a35df132a0ef06c7aaa4e6b0ad]
stable/6.12: [f06aa0972ba4e512435646b01db0ee90a70d34fc]
stable/6.18: [5c46f4f398948b85346a3ac6f08d336d2827d13e]
stable/6.6: [d6051d1f0b5dedfc34f75ba4b3ac74e6d6bd489d]
stable/7.3: [064e9a7d5654a0e2edda4a37db6ee3ea209c505b]

CVE-2026-157589: net: Leave sk_stream_wait_memory() once the socket is dead

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157589

Introduced by commit 4f738ad ("bpf: create tcp_bpf_ulp allowing BPF to
monitor socket TX/RX data") in v4.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [430775a30b1f2d3998d2201b74be0e8e502dedbf]
stable/6.1: [64dcb8a664a295ebd6e0c1263e37166be2cbf74a]
stable/6.12: [fac3b4a3ae848091234665420987f939bae5d6a0]
stable/6.18: [f761624344fa84749787f21a8df2781cf3079940]
stable/6.6: [ae642952f1c0c303c6ed59c083e29c7d6b808cc3]
stable/7.3: [6d786e09df2f15c058f4fd3d7b4aeb7cb1ecb6dd]

CVE-2026-157590: bpf, sockmap: Check the target of an egress redirect
before each send

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157590

Introduced by commit 4f738ad ("bpf: create tcp_bpf_ulp allowing BPF to
monitor socket TX/RX data") in v4.17-rc1.
Introduced by commit b8b8315 ("bpf, sockmap: Remove unhash handler for
BPF sockmap usage") in v5.16-rc1.
Introduced by commit c5c37af ("tcp: Convert do_tcp_sendpages() to use
MSG_SPLICE_PAGES") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4aeaad1c536ef640539aaafe728a8a4b096603f4]
stable/6.12: [f37703665f1c4bedce54f0fa71f2ef4ec3b01536]
stable/6.18: [c77c3d137c3762be4e3d18b277dc3612ccc3d729]
stable/6.6: [d3b5e3ad0ec74d8068b4975c050d269044598e21]
stable/7.3: [8731ff7a04679ad3ee510811d334e08936344498]

CVE-2026-157591: bpf, sockmap: Give no progs to a TCP listener

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157591

Introduced by commit 0c48eef ("sock_map: Lift socket state restriction
for datagram sockets") in v5.15-rc1.
Introduced by commit b8b8315 ("bpf, sockmap: Remove unhash handler for
BPF sockmap usage") in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c036a39ba293186832436f2e6d2798f397f6fa7]
stable/6.12: [0be09eee4ff709f20b918f486f1d40380efc9f22]
stable/6.18: [ece081e5383d140f3955a438310d60ba8c499122]
stable/6.6: [e8198db1230923e21be3dba0eea41ea1330e9e75]
stable/7.3: [6eb2d1c2ff417258fc96671d337d24f91df91d2b]

CVE-2026-157592: bpf, sockmap: Clear the resume state of a stopped psock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157592

Introduced by commit 3b4f14b ("bpf, sockmap: fix duplicated data
transmission") in v6.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [51e0f3d60be57379329b4933a1d63bbdbeb8b99e]
stable/6.1: [d8ddbadec60f58726db994eabd66c88e6e17c1c4]
stable/6.12: [c5262ead56b64f3a0794245bc322a01d3a1b8b97]
stable/6.18: [5cb0ea71e713dd479a76c493cb43bcf02cd2e9b1]
stable/6.6: [af9af5099f3011cde27959249caaf1efdc8f2b1a]
stable/7.3: [7b4be9a203cae9abf3116c134af4d97d66e38538]

CVE-2026-157593: bpf, sockmap: Subtract all dropped bytes from the return value

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157593

Introduced by commit ca70b8b ("tcp_bpf: Fix the sk_mem_uncharge logic
in tcp_bpf_sendmsg") in v6.13-rc2.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [fa84be67b5bc2999c6962e18c5deee2e90483bfb]
stable/6.1: [6b8afc921e65705380350bb7d2014b6d6f57de75]
stable/6.12: [16f75055769277461e998662f27c691288f98786]
stable/6.18: [f6a102f1469732e8b3249247aab16b07dc233e5c]
stable/6.6: [1d16d09131f79e6ef8bbcbe30764fddaed7d5b76]
stable/7.3: [2a42a6e82ce30a5c32a0e9c96220ee655db830a0]

CVE-2026-157594: bpf, sockmap: Write sg.start when recvmsg() faults

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157594

Introduced by commit c9c89dc ("bpf, sockmap: Fix partial
copy_page_to_iter so progress can still be made") in v5.10-rc5.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b889ea1f6dbeab953a3b1e752cc1d4fda2c46927]
stable/6.1: [102b06117a3e7b0d274978b44110efedb3cc3468]
stable/6.12: [801c710ac0f22ab3810b311b24f862270f34e646]
stable/6.18: [62773287f41e5225777e88347be35e1a50a31274]
stable/6.6: [2a2db0142b6913b26d863c21ad6c9c187528ab83]
stable/7.3: [f265dddf1a1399e25ce3f500a15ac382f90ab3ae]

CVE-2026-157595: scsi: bsg: Don't copy sense data to user memory when canceled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157595

Introduced by commit 7b6d325 ("scsi: bsg: add io_uring passthrough
handler") in v7.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2b2bb55990cf1d9dbd59ee326d545798061fce97]
stable/7.3: [b8e19804093bd89f8ebd804d577ff03ee5012d83]

CVE-2026-157596: RDMA/irdma: Do not change mr->pd in driver during rereg_mr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157596

Introduced by commit 5ac388d ("RDMA/irdma: Add support to re-register
a memory region") in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [ab5389ccf8bcd312a620f974ef94c174067ac1c8]
stable/7.3: [a37af7c4d9a26be67302ef585b9edf22cd0d6271]

CVE-2026-157597: RDMA/irdma: Do not allow rereg_mr to revive defunct MRs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157597

Introduced by commit 5ac388d ("RDMA/irdma: Add support to re-register
a memory region") in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [6b5c8236e3008f7795ce558a9235c38f829a94a4]
stable/6.12: [88feed3e7a1dcaf7892f39d3f942cffea7f84fc5]
stable/6.18: [a20f735ba5f38863454065de5533edca8a85a386]
stable/6.6: [96b1a4e5d0836500a0736584d7b99c254b7f5a56]
stable/7.3: [6ecd33b513dafcad8e4346403b66ebc405be53b0]

CVE-2026-157598: RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157598

Introduced by commit 9376932 ("IB/mlx4_ib: Add support for user MR
re-registration") in v3.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a7ff66ebcb81abf65967513cc51788e5bdb32a92]
stable/6.1: [0ed118426cccb8247a9eb2eaa9d74eea0fd459ba]
stable/6.12: [4c4e3ccd148e0d7769a22ddcb7f735fd55626bcc]
stable/6.18: [7906b1f87f57c040b94eda0820910d86754ec84e]
stable/6.6: [cf13e80f9beadc5841b60370dc0ef7a31c711d7b]
stable/7.3: [b78558f8d636e40403c95ad87d5e7f77891d05ff]

CVE-2026-157599: RDMA/irdma: Fix paged PBLE and virtual AEQ for PAGE_SIZE > 4K

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157599

Introduced by commit 44d9e52 ("RDMA/irdma: Implement device
initialization definitions") in v5.14-rc1.
Introduced by commit 915cc7a ("RDMA/irdma: Add miscellaneous utility
definitions") in v5.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cefc2270e42baed46d64d7d79fa23172bbad9533]
stable/7.3: [ceeae1c6371070f99b2c90b143731ec9a3e483db]

CVE-2026-157600: RDMA/irdma: Fix FRWR logic for PAGE_SIZE > 4K

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157600

Introduced by commit b48c24c ("RDMA/irdma: Implement device supported
verb APIs") in v5.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d706625c62b45135ffd6f40b669081c4896dde6f]
stable/7.3: [ff3b989544ef63af97656acd4103e6a9d496cc8a]

CVE-2026-157601: RDMA/bnxt_re: Bound FRMR page list by max_num_sg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157601

Introduced by commit 1ac5a40 ("RDMA/bnxt_re: Add bnxt_re RoCE driver")
in v4.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ac39883b95322df170461d980953b0fcbf993332]
stable/7.3: [85ad616a74d11e81cfc24a63501a365371c499e0]

CVE-2026-157602: RDMA/bnxt_re: Remove shared page mmap entry on
alloc_ucontext failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157602

Introduced by commit 24ce947 ("RDMA/bnxt_re: Use the common mmap
helper functions") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6be33e5725ee7f0db72577104daaeb569f5938bb]
stable/6.12: [549a511a9d500f044eafce13a1e52c52dd9cf5e0]
stable/6.18: [70180aa52af7f90bfedbca76089772502a4e100a]
stable/6.6: [6783d265001bcaf63baba1876715eac884c65b25]
stable/7.3: [38fe64e36712ae227529e100a73f758aeec44b29]

CVE-2026-157603: RDMA/bnxt_re: Reset cqe pointer each poll_cq iteration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157603

Introduced by commit 1ac5a40 ("RDMA/bnxt_re: Add bnxt_re RoCE driver")
in v4.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7da2c5c60017d2c2bf3453d5aed68a3551e9e99]
stable/6.1: [a8bd3d9f764a38bb12536debd97b974c341c1c90]
stable/6.12: [81ecb2de2174cfb3bb7650eeac2e87fd8655828f]
stable/6.18: [e0ea9cc2eebdd092e01f051bae6ea5b7bbc535b3]
stable/6.6: [b4d8575c829921663766402f1c0b6d4e87be463b]
stable/7.3: [53f8fc5f44be5272e553964b0156a3333043cd9f]

CVE-2026-157604: RDMA/bnxt_re: Do not treat CQ error notification as a
command completion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157604

Introduced by commit 1ac5a40 ("RDMA/bnxt_re: Add bnxt_re RoCE driver")
in v4.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [02df984377d14381cdddb3d94bfc263486590d5b]
stable/6.1: [6649b04a4fc946fdb022673d4c217984abce7bb7]
stable/6.12: [0499ae6a67a8399b3f4d8c4e1337067e5e9c6cd0]
stable/6.18: [f8c214576da4c9223044215eea3288e97acbc960]
stable/6.6: [b45c60731429f8656a550f67ccfc4696de1fb057]
stable/7.3: [a84f88a39faa7501375d81cd51fd180cecb3c872]

CVE-2026-157605: RDMA/bnxt_re: Clear stale RCFW resp pointer when wait ends

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157605

Introduced by commit 3022cc1 ("RDMA/bnxt_re: Avoid the command wait if
firmware is inactive") in v6.5-rc1.
Introduced by commit 691eb7c ("RDMA/bnxt_re: handle command
completions after driver detect a timedout") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [756cfa339d1b117676107049f650dad5414d6ec4]
stable/6.12: [b195fd246e97b63a41e35912c92c2cf4593e5557]
stable/6.18: [177b18d335c77055399527b15b5af9c9c32a7610]
stable/6.6: [3eb8edf01c114dd6ac91c7d3a37521fe9863acc2]
stable/7.3: [53d769d481790724e66f3aef8f149abccc554fd7]

CVE-2026-157606: RDMA/mthca: Fix off-by-one in mthca_map_user_db()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157606

Introduced by commit 56483ec ("[PATCH] IB uverbs: add mthca user
doorbell record support") in v2.6.13-rc3.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0246639e79a4132b68cb41ba28e41333d7c742d0]
stable/6.1: [e1912dbdcfd52d571e0f1f6af2fd75bbef2950f2]
stable/6.12: [ef94e7ed32e87590bdde717b2f6fe99a3d372bfc]
stable/6.18: [5375141615117731f68bbd7f783a8201be35387e]
stable/6.6: [58bd15512a31075d4e806ccf53a570c082c543a4]
stable/7.3: [72f5697a1eda8b3462d10704492b140dbbc62b80]

CVE-2026-157607: IB/usnic: fix wild pointer dereference in
usnic_ib_qp_grp_dump_rows()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157607

Introduced by commit 256d6a6 ("IB/usnic: Port over
usnic_ib_qp_grp.[hc] to new usnic_fwd.h") in v3.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [289ea23b7bdeea303d3ac16a0f24a684cb48bdca]
stable/6.1: [211d9e2b877431fc1e6abed7cb91a9c9064d1526]
stable/6.12: [5b5a53fda1191d037904115c1070d734ea984bdf]
stable/6.18: [3792c114e07943f086dbc70d7060e0dddc61a3e7]
stable/6.6: [38aec7c2bb7c7fcaf4a52f53277b862ecf0c11db]
stable/7.3: [c5fb505ff067d16d76e6a274ac33444dd3bc9357]

CVE-2026-157608: iio: light: hid-sensor-als: Don't read past the end
of short fields

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157608

Introduced by commit ed5514c ("iio: hid-sensors: Added ALS") in v3.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c83cc7d7ed204245ec50d974aefcfcc66e910cd5]
stable/6.1: [7ebf05906bdfd99ab1d5404ff58f527eefbc98b6]
stable/6.12: [de6b321b744017a7322cdfc7a209eae4d6744b1e]
stable/6.18: [328b5756d716aa379ea5f3de712c4723c20d4aae]
stable/6.6: [416068538f132056839ad9186d5ea3f046017edb]
stable/7.3: [68fc0f22982135201fd127f83b613b5c7827b546]

CVE-2026-157609: iio: adc: mcp3564: reject devices without match data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157609

Introduced by commit 33ec3e5 ("iio: adc: adding support for MCP3564
ADC") in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e50a03490120f1978c323741013457bc5c4582c]
stable/6.12: [ea76a49588876781a4867d546553bc6b7bd686e2]
stable/6.18: [ea736bdad870581d119481861bca84ab9ae9c696]
stable/7.3: [e29fa7fb59143cde1ce4604b54c274a7735d43d1]

CVE-2026-157610: spi: virtio: fix DMA alignment

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157610

Introduced by commit f98cabe ("SPI: Add virtio SPI driver") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d59338d3f934033afa4c1ef9c28041eedae7aceb]
stable/6.18: [a094b355733a15c76528a699d3b3e9127b32c6f3]
stable/7.3: [9469d9ebd3452faddf88d29bca6557a211130e4f]

CVE-2026-157611: media: videobuf2: Fix dma_buf reference leak on
__prepare_dmabuf() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157611

Introduced by commit 95af7c0 ("media: videobuf2-core: release all
planes first in __prepare_dmabuf()") in v6.12-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [53cd6d2839785e258b207927de350c82f28a8a51]
stable/6.12: [ba75e16dd09776c8be67cc1cb6f6cc7216843d1e]
stable/6.18: [9a817cb0cd08e2f799d12de0f970103b66d1dffa]
stable/7.3: [7e78a92e2d17fd822d36c9ecfe81bf70d5467e75]

CVE-2026-157612: media: videobuf2: Attach deduplicated DMA-buf using
maximum plane length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157612

Introduced by commit 03a979b ("media: videobuf2-core: attach once if
multiple planes share the same dbuf") in v6.12-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [975beab5e8945bfbfc0b824c210a19293f2fba1b]
stable/6.12: [003cacee30a3b13d3f0e1b4cf663c0ac1becddfe]
stable/6.18: [2900ff867c2822dc48abb417c68e6a42cb33e4c3]
stable/7.3: [3a28bf573acff7bfb0281bd314ebeba484338e6f]

CVE-2026-157613: btrfs: zoned: fix possible race for reserved_active_zones

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157613

Introduced by commit a7e1ac7 ("btrfs: zoned: reserve zones for an
active metadata/system block group") in v6.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e595d77ef1be9562b2aab7f8aeccf03df91fbe26]
stable/6.12: [34b357541413afcbde65c77d5487d7c952348f3b]
stable/6.18: [769ebf1cd358847a1449faf412778beca9baffd6]
stable/7.3: [c207e9bc01d6f2a7b1a811054c141e2bd01d6782]

CVE-2026-157614: btrfs: fix zeroing tail of copied inline extent when reflinking

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157614

Introduced by commit 3115deb ("btrfs: reflink: make
copy_inline_to_page() to be subpage compatible") in v5.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e41512e1134e5695149e264951a79dcac958fd2]
stable/6.12: [f97df80c2fd5226ab7f17ff64c43801390511ea9]
stable/6.18: [82c48f0fcdd125474b42f669f1b6e29711f03c11]
stable/7.3: [4146c4be484b848decbf047322d072e04d48cad2]

CVE-2026-157615: perf: Fix use-after-free read of ctx->task in
event_function_call()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157615

Introduced by commit 0017960 ("perf/core: Collapse common IPI
pattern") in v4.5-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f85bca6e8f038ddcd82e79e2b139e35a239446c]
stable/6.12: [c9bb7ee66ec7c014fb7ed7b6605af791374cb3fc]
stable/6.18: [bb4bf266f9268ae834814f35f262643988689555]
stable/6.6: [0b82af5dd8e61cbf2e5bc3170186bcf6e661dd9f]
stable/7.3: [20a0e2439f0e788e9ac0a2215acbbc1209c2434a]

CVE-2026-157616: perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157616

Introduced by commit f06cc66 ("perf: Optimize perf_cgroup_switch()")
in v6.7-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [d4cfe088dab780abde3a00e0ae9c34a143aedfda]
stable/6.18: [ccf37c31e1590ec67b31ee766483b463e004d3b4]
stable/7.3: [c9160a94f7552142d57198bdd4c7de8b4e48eaa4]

CVE-2026-157617: sctp: use GFP_ATOMIC for ASCONF primitives

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157617

Introduced by commit 9f7d653 ("sctp: Add Auto-ASCONF support (core).")
in v3.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6200c8035ef341800264128530210056f498f15]
stable/6.1: [efd4e5e515ea34ca83149f1ab0eb4c3844c361b2]
stable/6.12: [97355e768d38d1f6989fffc5da857f5a0e98c29f]
stable/6.18: [0991b26f5fad37f802776d7be0c1fb277b08ee6c]
stable/6.6: [3601991593c8052d10c083bf4c80009e8ab42f14]
stable/7.3: [c3e0e598708947284cd49aa62e92b0781a29a4cf]

CVE-2026-157618: tipc: reject implicit connection using service-range
sent from connection-oriented socket

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157618

Introduced by commit b97bf3f ("[TIPC] Initial merge") in v2.6.20.16.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6a428a9770d6f8a0c66760452fc207d1788b82f]
stable/6.1: [6152628bb4b823800730ba7a08bcf232991bfe79]
stable/6.12: [a981866fb1d63bd349aa0d4b53f20a0f140730d2]
stable/6.18: [96d77c30872c89ce9af2259584530de8ada42700]
stable/6.6: [74d093c3e8c40de849137008b6d2ad0f5e2bbd7a]
stable/7.3: [b51ded332c0278c44688c03d404951bb312615db]

CVE-2026-157619: tracing/probes: Guard kprobe and fprobe dispatchers
with tracepoint_srcu

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157619

Introduced by commit a46023d ("tracing: Guard __DECLARE_TRACE() use of
__DO_TRACE_CALL() with SRCU-fast") in v7.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7ca3bd50b02eea46fbddd25d15a26af039bd1240]
stable/7.3: [2bf4f51832d6e6cc781e1cf9be3e1112594c1543]

CVE-2026-157620: tracing/probes: Fix race between probe execution and
event file removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157620

Introduced by commit a6ed2ae ("tracing: Switch to kvfree_rcu() API")
in v5.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3d72601e0d97ef248b589ca9cd01ca6571526b01]
stable/6.1: [21df56210e887d3df06c4ba909b97398e1d46b2e]
stable/6.12: [640f6957bc9df36cb5cccf59e858fb814a966b07]
stable/6.18: [79ab18a024311bf61fd7908bfb1f5bb251141db6]
stable/6.6: [c4f56f7461abefdd20bcfc3ad085bf9b67f55d4c]
stable/7.3: [efbbfa9697da7ae9b57a7720506c6f6df9a3fdb7]

CVE-2026-157621: tipc: fix memory leak on error path in tipc_mcast_xmit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157621

Introduced by commit dca4a17 ("tipc: fix potential hanging after
b/rcast changing") in v5.5-rc3.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [79356be1f0a4eec8912e22472257381332328db5]
stable/6.1: [0d2eb2e006205b071239bfc39566625d607d9f07]
stable/6.12: [96e9316b10ffb0d19b986fdc62de3ab03e16bb7e]
stable/6.18: [62f33a81289f3a596a2a68cc1e76fb00068409b8]
stable/6.6: [da1e67ad6d50174902a6e957c121648f1af7fb18]
stable/7.3: [35ac6f1a2a81cb562a1f0bc9380655f1111f46a6]

CVE-2026-157622: tracing: Order var_set against the variable value in
tracing_map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157622

Introduced by commit 2734b62 ("tracing: Add per-element variable
support to tracing_map") in v4.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bde71e1d3d0548474616697e2dc1869451e4b48d]
stable/6.1: [2ab426c74d72008ea4da6d8cc259317c80f62c5e]
stable/6.12: [e18af1be5bb2fdebf2a41306900f0e28f3ca49d5]
stable/6.18: [f7ae2ebe2b39631eb00b911c51987abc56ad23cf]
stable/6.6: [768c804097fec0c92474a45c71077a73e1625dc7]
stable/7.3: [f5c8e968c794568155833888fc1880073bae277b]

CVE-2026-157623: tracepoint: Defer static call switching for faultable
tracepoints

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157623

Introduced by commit a363d27 ("tracing: Allow system call tracepoints
to handle page faults") in v6.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bef2ad76e3cbe449b9ba956ffebb0eb7215e2a16]
stable/6.18: [7f50e416f6d775964f412bc1e40fdffec9d13520]
stable/7.3: [ddeb5fed145823a3b6263e528e9a2302b2e2f9fc]

CVE-2026-157624: ASoC: tas2781: Fix wrong config count used in fw header parsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157624

Introduced by commit 915f5ea ("ASoC: tas2781: firmware lib") in v6.5-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3bb8ef7119298ae3e24cc787d719dd79b60546e1]
stable/6.12: [017c78634c6dbd5b86895faa55b00f456b1be1c6]
stable/6.18: [773e72331c3c4fd52adfd9518c2d3704b96379ec]
stable/6.6: [5d1d1a51f6f6a0d124c5baf1b37922a1515de80d]
stable/7.3: [33fc94385617f9216939bf138e9cf74f86dfc7f0]

CVE-2026-157625: gpio: mvebu: don't request the PWM GPIO under a spinlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157625

Introduced by commit 757642f ("gpio: mvebu: Add limited PWM support")
in v4.12-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5576f17a4cca87864ec975492e442e1636b7d743]
stable/6.1: [25fbddb6d1303fa10bcaa8c7d9fd4d17a3ed9800]
stable/6.12: [2865c339c3ac1a9cbb6cc75d9fb91f2959fd3705]
stable/6.18: [cd416c09a610a3cf61e5b4fe6b9412ede80c7679]
stable/6.6: [c09fc807bda057c6457e2bd693bdf95e289fd75a]
stable/7.3: [2d33596e2ea310466630fb7ffd70ff6248578cbd]

CVE-2026-157626: gpio: mvebu: restore suspend-time irq masks under gc->lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157626

Introduced by commit 02af7ea ("gpio: mvebu: keep resume masks within
the irqchip cache") in v7.3-rc5.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/5.10 cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12
stable/6.18 stable/6.6

Fixed status
mainline: [9615e6b160d0a9d9f826bb155795b101a4ebd897]
stable/6.1: [98cf330030e94667640a52f82b2acd2de08d848c]
stable/6.12: [c6aed37b6fdaa94a572a6049225fef4a3b2b597b]
stable/6.18: [6469ae772a97a370070aebd22c2e0a8296dacb14]
stable/6.6: [9afec9c27cd6466cb57fee4f75bdb83c107b5c61]
stable/7.3: [6fe558480696873c896f6be2240cb29010b2ec9b]

CVE-2026-157627: gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157627

Introduced by commit b6730b2 ("gpio: mvebu: Add support for the Armada
7K/8K SoCs") in v4.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8b666b6a7c6e70e22665ab082c5f7b1a15680def]
stable/6.1: [dea2138d1ba4b29d19e3e6ace1d8baa1be6acb71]
stable/6.12: [16317a49c01106c20ae14937468a9ec7fab3e5ff]
stable/6.18: [1df678b539845c04843bc4e7f4dbcfd3c6f407d2]
stable/6.6: [e2e8349ea71af6c7af6d455646a27223351fdfb2]
stable/7.3: [25b8fb3909649326bbb5960832a0b45bbc9668c4]

CVE-2026-157628: net: update RX queue kobjects during device unregistration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157628

Introduced by commit bd0b2e7 ("net: xdp: make the stack take care of
the tear down") in v4.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [39938b43216c6b673630304413616042d6cced3f]
stable/7.3: [3943cbed3771bc1a9d70ba732a3bbb20e5217aa6]

CVE-2026-157629: bnxt_en: refuse to open a device with stopped DMA

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157629

Introduced by commit 74608fc ("bnxt_en: Ring free response from close
path should use completion ring") in v4.5-rc3.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1bea2c32f2367a3701f9ad9f54454e3682aa239c]
stable/6.18: [e2007d772e12e66cfbb8916b9f6f249f16a5259b]
stable/7.3: [39f9c45a6db8e1b121507e714d8a4fd142bfee17]

CVE-2026-157630: bnxt_en: stop DMA before releasing rings the firmware
did not free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157630

Introduced by commit 74608fc ("bnxt_en: Ring free response from close
path should use completion ring") in v4.5-rc3.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a21be382802e7307eb74384253223caf3f098cbd]
stable/6.18: [3ff89d5126fa671bc21a90a630eb2e0a165fb92f]
stable/7.3: [e57889e0264603d78aafa4626485eaf3fddef57c]

CVE-2026-157631: ice: lock VF config while changing its MSI-X vector count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157631

Introduced by commit 05c1668 ("ice: set MSI-X vector count on VF") in v6.7-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3ce88c9ab2caa47497304451bcb34a00db43cb3b]
stable/6.12: [405974c1a6917daf5f74900566ade8725719ad1c]
stable/6.18: [ef9cba6982a132e63004ff23de1f45dea018baf3]
stable/7.3: [4c6bd889d96420b5a72590a54019437c262a646f]

CVE-2026-157632: drm/i915/guc: Reject unsolicited deregister-done G2H

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157632

Introduced by commit b97060a ("drm/i915/guc: Update
intel_gt_wait_for_idle to work with GuC") in v5.15-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a36b5f39809d551ff3443c1b49179f6090b1bb37]
stable/6.12: [1914aa1d93102fcbf30906fa762dc88e6c775e2f]
stable/6.18: [824f1d38034d2a7bfd2169092428d06a549d121b]
stable/6.6: [55de67b5f299ba83942d2cc9710ac4cca2780f3f]
stable/7.3: [cd6100e6e37a50c5e884d2e9c3db6673fa1e86e4]

CVE-2026-157633: drm/i915/guc: Range check GuC-provided engine class
and instance

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157633

Introduced by commit f7957e6 ("drm/i915/guc: Handle engine reset
failure notification") in v5.15-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8f8c07d1eeaac8e41f41b2acc86f48d7d8a8b7cd]
stable/6.1: [b546126cf9149ecea86ecd6122d29dab0f888649]
stable/6.12: [a9dd13402b60fa724b71d124326a5d04512ae624]
stable/6.18: [74c117ca2bd89bb089cd4987c194c55f733a37cf]
stable/6.6: [9213061356ce862ddd705aa344e6fb49c07ba4b7]
stable/7.3: [bda708b196085e535df3cded064095017b2adac5]

CVE-2026-157634: drm/i915/pmu: Use a delayed wakeref put in get_rc6()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157634

Introduced by commit 07779a7 ("drm/i915: Mark up the calling context
for intel_wakeref_put()") in v5.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a380c11887773d9d870afbe7e356927b16077d6]
stable/6.12: [8b6e34415a7373dbbc35755aa17ba2c26b749c22]
stable/6.18: [33edad17150c9ce8691f8d10e37f1765b51c3af4]
stable/7.3: [c08ffcc6ac183afe25c9aad3c793158e27d5915e]

CVE-2026-157635: drm/i915/guc: Use a delayed wakeref put in
guc_engine_busyness()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157635

Introduced by commit 77cdd05 ("drm/i915/pmu: Connect engine busyness
stats from GuC to pmu") in v5.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4bb63ec3463abb17d2d86e22a56274d1a4174ab4]
stable/6.12: [c57eb5caa42d2ce38d8154d91b6def85b79c457e]
stable/6.18: [550bfae462db569f977f8d8382ee9c7adc95f54b]
stable/7.3: [f5a6af318901e3167a30fba13ea2734567d91055]

CVE-2026-157636: net: sparx5/lan969x: don't report host FDB entries to
the bridge

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157636

Introduced by commit 9f01cfb ("net: sparx5: Use Switchdev fdb events
for managing fdb entries") in v5.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a1263432522e04e3e56b2af6925cae8ab271566]
stable/6.1: [cc25760e8554f967a1df004b1554c339109c1d59]
stable/6.12: [82c6ed26efb717b8c965ecf3abe5738cdd5b285d]
stable/6.18: [14f707e2c1e28b68f0d0024efed0a2f77b991374]
stable/6.6: [73f5ecbc5535298271065b7faccf3801edcfede6]
stable/7.3: [5ea3d34c178f512585f01d4823a0d3264be9a1e7]

CVE-2026-157637: tcp: Don't queue skb to listener's backlog.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157637

Introduced by commit ade9628 ("tcp: drop dst in tcp_add_backlog()") in v5.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5fa1d7b4f5290e2587b16436203b42f263ff5272]
stable/6.18: [426f009939bfc5e580ea28d96b5b07022ccaee8e]
stable/7.3: [87bfe3ef61b532d418c864da5cf8a17a4f18a273]

CVE-2026-157638: ipv4: do not trust ICMP-locked PMTU while forwarding

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157638

Introduced by commit d52e5a7 ("ipv4: lock mtu in fnhe when received
PMTU < net.ipv4.route.min_pmtu") in v4.16-rc7.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [f3d14cc756d52b777940c60773c776e47d023154]
stable/6.1: [218a30a6f70fe93e247c6802287965f77c1d76e8]
stable/6.12: [ff0b68cc2fb81380ffa09367d1b0612a398a9707]
stable/6.18: [347e419121f3f439aa4f17f3eb46d8b56615bb1b]
stable/6.6: [c05dfac5345c588c62e2766fe13c34a2b5b0d5fa]
stable/7.3: [2d6167ff1a7da6c7774607a1150b40689634c45f]

CVE-2026-157639: ice: Fix uninitialized ndlist in ice_lag_rebuild()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157639

Introduced by commit 3579aa8 ("ice: update reset path for SRIOV LAG
support") in v6.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4cb319e4c63cc393532eb33d4560b700e2fb7f14]
stable/6.12: [68f1390bc2495e5e8835e541bb9bd58f569b19cb]
stable/6.18: [5a07c1ea6427d384a95e0edcf63f29669bbd4c00]
stable/6.6: [974e6fc625e98a68cf4a6764f12237ebf6cca3bc]
stable/7.3: [48a47824883c0ab3a33c8fa9e11bfe88540848c3]

CVE-2026-157640: gtp: don't account echo responses to the ingress device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157640

Introduced by commit 9af41cc ("gtp: Implement GTP echo response") in v5.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a9b43e10b3b7747fcd25598537cdbfd0699fbbba]
stable/6.1: [83d31c987ab416aa129ae1405ff4ee9ac0c1b495]
stable/6.12: [3daef3e4f487a407c36b893931a29743189c2f1f]
stable/6.18: [b5e863ce15695b0a58ad56a93c2cfba456ac0da8]
stable/7.3: [9a2144ea521cf75855d1b188a799667d432ee25b]

CVE-2026-157641: net/mlx5: Enter error state on surprise removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157641

Introduced by commit 41798df ("net/mlx5: Drain wq first during PCI
device removal") in v5.8-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a8133b10d21cd65ccdf0cba9279b8fae2938297]
stable/6.12: [0c6ad468bc7ea7057b16f45f5558f472dcb93b30]
stable/6.18: [757debfd6589d10116241e149115dbd399524658]
stable/6.6: [414ac15aafbcd50de9cc9c3279070320f107d011]
stable/7.3: [07599a60eb951026c912ee7d136751b68766043d]

CVE-2026-157642: netfilter: nf_conntrack_reasm: do not set transport
header to fragment header

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157642

Introduced by commit 6aafeef ("netfilter: push reasm skb through
instead of original frag skbs") in v3.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e048a66805d89abb1694a6cdb3353a0ec2322792]
stable/6.12: [d2335c72c2e8504fcfc9aa0081c1ac77c74103fa]
stable/6.18: [5b1d2f82437906aecf69178af5439055a8e92bfa]
stable/6.6: [3a1ec21f0975c1e2486bf83d88cc962ce93b01b8]
stable/7.3: [860c980366b59865f9ea7e1fe2750e06dd3c1f0b]

CVE-2026-157643: netfilter: nfnetlink_queue: drain cleanup work on netns exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157643

Introduced by commit 936206e ("netfilter: nfnetlink_queue: make hash
table per queue") in v7.0.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [60c6d3f41fd2dc22e1782f2a1ba9cf1cd498cb1b]
stable/6.12: [0b8771b305420afc617c87672872dca874b85c30]
stable/6.18: [580b824ee17de7ce31b2ddea2c295427aeb704b5]
stable/7.3: [6380423790191871af6f77f60d03d77f2c61bcd0]

CVE-2026-157644: drm/meson: constrain the DW-HDMI regmap range

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157644

Introduced by commit 3f68be7 ("drm/meson: Add support for HDMI encoder
and DW-HDMI bridge + PHY") in v4.12-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ae1fdeacbe4c5b690e0bd4eba43003bd18f6079]
stable/6.1: [7a471c4a70ab90f373909bb7a881c51c50e76bd5]
stable/6.12: [f06d50fd0b497fef907d52999c3c75d03e307012]
stable/6.18: [c762d395b0aae1548acfec6c386fe32f287911b0]
stable/6.6: [51acfc7fb21630f8a25fdaf870e7686495fecf2f]
stable/7.3: [6a95bc4f1d082c15328e6cd4793bc9de5adccfe2]

CVE-2026-157645: drm/verisilicon: check old state CRTC in plane atomic_disable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157645

Introduced by commit dbf2177 ("drm: verisilicon: add a driver for
Verisilicon display controllers") in v7.1-rc1.
Introduced by commit 8c4ae21 ("drm: verisilicon: add support for
cursor planes") in v7.2-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e75c12ea2f5cdcd079aaedf800a419105aaf8cd3]
stable/7.3: [03a8934a55775cf50cfd1b8cf95357262c8d986a]

CVE-2026-157646: drm/verisilicon: fix DC8200 primary plane disable
clearing FB_EN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157646

Introduced by commit dbf2177 ("drm: verisilicon: add a driver for
Verisilicon display controllers") in v7.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ffcdbd36612d090ac1f1cddd971129c85f81538f]
stable/7.3: [8fe299611831afefbdec5dcb448c45cbd59f1ed2]

CVE-2026-157647: s390/sclp_tty: Bail out on invalid GDS entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157647

Introduced by commit 30c2df5 ("[S390] sclp: event buffer dissection")
in v3.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a121ef2df95e0bfaa36d95dacdb994fc07af216c]
stable/6.1: [f07281ec00c65f74ea6db34132be2f45f032c34b]
stable/6.12: [bb4121b181f03b3d738c99591fb7d1c035120c6a]
stable/6.18: [e23eff4024a5511d544d2007c9c58c92e275ea95]
stable/6.6: [1593bfa0f645f8883ff5d3dd5206ca00788f0fe3]
stable/7.3: [365ecaae1185c73500d41df15d9f7f8053b6402c]

CVE-2026-157648: s390/sclp: Bail out on invalid GDS entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157648

Introduced by commit 30c2df5 ("[S390] sclp: event buffer dissection")
in v3.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a5ca5e4ba952ffc73da6901399609074465b5cb1]
stable/6.1: [8cf805cdc40d851b554b5c6020a22823a3702818]
stable/6.12: [4964017931d273cd373d574b5f17aecb4ce11729]
stable/6.18: [9ed59b84ecfbc59695bfa7a68b50a38eb30254dd]
stable/6.6: [300634b5c1865802773c3d558e0a46696b544169]
stable/7.3: [5842ac187469be0683da907ccce73ba7ba34a1bb]

CVE-2026-157649: tls: avoid recursion in tls_rx_rec_wait()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157649

Introduced by commit 6db015f ("tls: handle data disappearing from
under the TLS ULP") in v6.17-rc2.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [fa381479d45d84171c19aa0d4ed7335030fe0c71]
stable/7.3: [c30fdf9db236a12256d800bab417cf2d7eeefbc5]

CVE-2026-157650: af_packet: prepare the virtio header before reserving
an RX frame

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157650

Introduced by commit 58d19b1 ("packet: vnet_hdr support for
tpacket_rcv") in v4.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a9607fbde2d780ea93f6b814fc8c809ca3f3cb0]
stable/6.12: [072fffdb2944ed5ac3bb86a8efe4a8f5694de9ee]
stable/6.18: [4a650c7021acbfab143e82cff05ea9debc72c6e7]
stable/6.6: [1067105bf658883fdf7b60ac4f9fa434880b1670]
stable/7.3: [9e73c38762bda6dbe1266aaa5b11a667aab7b899]

CVE-2026-157651: net/mlx5e: Fix channel stall after NAPI moves to another CPU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157651

Introduced by commit a8c2eb1 ("net/mlx5e: Stop NAPI when irq balancer
changes affinity") in v4.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba743a69106a8bfdefe5b2c51887f3e51bfa8896]
stable/7.3: [25963e81856c0a00386ed5dafca51054ba0688f8]

CVE-2026-157652: bnxt_en: Acknowledge the NQ before completing NAPI

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157652

Introduced by commit 0fcec98 ("bnxt_en: Add new NAPI poll function for
57500 chips.") in v4.20-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bde171e8b8ed1479aec7df741595b15e53c77e35]
stable/6.1: [d1963e87317568ab2f185b3363538a79d73c2b3c]
stable/6.12: [045073ca21d34aa600ebe87ac7c99b578f02664d]
stable/6.18: [091915e9a26510e25a64df14718c3132e7bd96a8]
stable/6.6: [51f78c16d1c1cecacc91f3f75becaa3b50035189]
stable/7.3: [c07e7cd154df185b2c536acdfa0bc8ee7643e763]

CVE-2026-157653: net: stmmac: remove STMMAC_DOWN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157653

Introduced by commit 34877a1 ("net: stmmac: Rework and fix TX Timeout
code") in v4.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86639dd80105f75a6aa613fbbb5b4d2958a442b5]
stable/6.12: [3fad89e02f82897d2644397d4eb89f0220062ed2]
stable/6.18: [6431ee28e652bfe0c795c373752036b9b42f2095]
stable/7.3: [d7ef29fa8557113f887912a551d7a396c9b24472]

CVE-2026-157654: ip6_gre: return the full header length from ip6gre_header()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157654

Introduced by commit 76cc0d3 ("ip6_gre: skb_push ipv6hdr before
packing the header in ip6gre_header") in v4.14-rc2.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [52c4864252b005693930fad3b4596be78ccee930]
stable/6.1: [9b70b3151ef7bc74634311f78e1302508bb64624]
stable/6.12: [7e073c3d03fe2848fa3aa37f47b73fd09699cd27]
stable/6.18: [22374ab5fef7ce6ea3e99288385639d6de719542]
stable/6.6: [4482e1e862dc9438aba7c4c6233eaf544c3e3120]
stable/7.3: [4f7a9e49ede892df2e537df7fba2f12223bbe1d4]

CVE-2026-157655: ip6_gre: clear the optional GRE fields in ip6gre_header()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157655

Introduced by commit c12b395 ("gre: Support GRE over IPv6") in v3.7-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aac2d3a2eb42e55f0e13e42c1d093600a1ef81d4]
stable/6.1: [680f3dfe1fefc7d2a9302f539aa787ef01e7a324]
stable/6.12: [6a6c5cb853bbf3b36e79cf04b6b3c52594b03d6a]
stable/6.18: [42e762d5627750ae58817249bf846fd976dc0608]
stable/6.6: [4667452c023b7c3e8f7c37fbca30355f7e5bf41b]
stable/7.3: [3e0f0db90332c5b917694a2d29f797ab3e31c913]

CVE-2026-157656: ip_gre: clear the optional GRE fields in ipgre_header()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157656

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [480e4c7108fbb9f6487ccaf7d3ca1b7cbfbb3224]
stable/6.1: [103ee2032d3a987e1414459e798629e9b6d5b20a]
stable/6.12: [a1deaaf2a1e0b20dac8634a3bfcdfd7fc8bed093]
stable/6.18: [f09ccd6b06f219fbf2df94cf0b72526c8662301d]
stable/6.6: [607b937715c2a67c74eae97d426c3d7f2f20f17c]
stable/7.3: [5d6cfd7c8d69e1f5ad9910ea0eef98f67b6ed7d9]

CVE-2026-157657: soc/tegra: pmc: Fix NULL pointer dereference in
powergate debugfs file

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157657

Introduced by commit b2a3e82 ("soc/tegra: pmc: Pass PMC context as
debugfs data") in v7.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c810a7d641c5daea788fd1e6e88cd9ca6d393006]
stable/7.3: [f932d59e79c099bbe93097110db2565a505692b9]

CVE-2026-157658: uprobes: avoid postponing return-probe SRCU lease expiration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157658

Introduced by commit dd1a756 ("uprobes: SRCU-protect uretprobe
lifetime (with timeout)") in v6.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [be4c8222d931dc63b69d242b843b44b46fa0b193]
stable/6.18: [27a9c6782cdd08859cf800432a2f2c06cea91019]
stable/7.3: [e17041a34920a653b5ecadbf7edadb459a4e3c39]

CVE-2026-157659: net/mlx5: Fix RoCE steering use-after-free on eswitch
mode change

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157659

Introduced by commit 80f09df ("net/mlx5: Eswitch, enable RoCE loopback
traffic") in v5.2-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2]
stable/6.1: [9f3dc322f8e9b431528d8a75d12679b4e2a8e319]
stable/6.12: [7f89bd0ee4af9977c356238ea220623ff9da0cc2]
stable/6.18: [76f70626313b8d8133cc015d5938435126f77ee1]
stable/6.6: [e338850ff2ab68cd4dafea0282302ae30a5eb0ca]
stable/7.3: [bfb370290d9d460a0d17947761e5f8992388fc8a]

CVE-2026-157660: rds: free zerocopy cookies when the socket is destroyed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157660

Introduced by commit 401910d ("rds: deliver zerocopy completion
notification with data") in v4.17-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [43435bd91b77c5c5716a9e30c04a3d1a3734d2ca]
stable/6.1: [df8785564408b35e3a5534e3d806e4e3983ae573]
stable/6.12: [1f431917c4dea9366fe44a1fc5371368147068b5]
stable/6.18: [49b99bfe7f717fdeba0f8b6f5bfa048784952d38]
stable/6.6: [a1ff04f4965e0abfd92b8f8e4aecf22486f90d7f]
stable/7.3: [1c0bbb169d4e1b8d46243e7a80e8fad9fd24835a]

CVE-2026-157661: tcp: Pass inet_sdif() to __inet_lookup_established()
in tcp_v4_err().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157661

Introduced by commit 3fa6f61 ("net: ipv4: add second dif to inet
socket lookups") in v4.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e5ef708e7ca42fe96b3ed5d7a7eddbe54a14ed9]
stable/6.18: [5387cd172df8d2a08e3b16d016b4fd4098f3b8c7]
stable/7.3: [576395436204e20f8452a7cc22efcfff541e1409]

CVE-2026-157662: tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157662

Introduced by commit 482fc60 ("ipv4: introduce new IP_MTU_DISCOVER
mode IP_PMTUDISC_INTERFACE") in v3.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a5da643d2a8ada9b842901b70644683c1a9c94eb]
stable/6.12: [6dce870601956779381a0b71bf4781ebc8ac7203]
stable/6.18: [346a20a51e0d0f4593c47f2afdcf82273f86fb49]
stable/7.3: [2fc20c52243b097494771b83823829419df570df]

CVE-2026-157663: tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_rcv().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157663

Introduced by commit 079096f ("tcp/dccp: install syn_recv requests
into ehash table") in v4.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d988860c93294ec9d4e71cc63a0c630ce9303547]
stable/6.12: [708de3af1192cfc60df2c8868b0a631acc978123]
stable/6.18: [d59a0322a39fbd88f288d8517c4da2e056c7280d]
stable/7.3: [f42c6d73f4aabff42cbf8d9861debd2e6116087e]

CVE-2026-157664: tcp: Don't bypass GTSM check for reqsk in tcp_v[46]_err().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157664

Introduced by commit 26e3736 ("ipv4: tcp: handle ICMP messages on
TCP_NEW_SYN_RECV request sockets") in v4.1-rc1.
Introduced by commit 2215089 ("ipv6: tcp: handle ICMP messages on
TCP_NEW_SYN_RECV request sockets") in v4.1-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [817b41f5ebafc2ff4d6f72f2081c683bf926cf9b]
stable/6.1: [f9bba95770b78203b0dc55eb6e6b2fbac64f8b83]
stable/6.12: [2004c141be9dadf6d551a21cdef21873c2aa6a9d]
stable/6.18: [0c3e8115f42651f28c3d427e433ea7b356de939c]
stable/6.6: [b913f2a80a1a7acf785ce73c412e8fea13c913c5]
stable/7.3: [dd18211b2bfe6004b59ac3e18a2134ee9f93b441]

CVE-2026-157665: tcp: Don't use inner IP TTL for IP_MINTTL in tcp_v4_err().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157665

Introduced by commit 97e3ecd ("TCP: check min TTL on received ICMP
packets") in v2.6.34-rc3.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9fdd3fac63fb9ef94a4a0149a972efef792eb977]
stable/6.1: [0f9d2d1a1b042b8565951e659e3cb5a33305a9a7]
stable/6.12: [140bcce1436d123cb09d812b8ec14bc83eef8310]
stable/6.18: [41362260f80e384dcc2c7a8d13264de576b05990]
stable/6.6: [fad6fd5867a0f3f8cd06176d0e559f519db24c43]
stable/7.3: [e96c7722fb99a333145a649cc433e4a69a20c58b]

CVE-2026-157666: net: wwan: iosm: return the callback result of
synchronous tasks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157666

Introduced by commit 3b57526 ("net: iosm: bottom half") in v5.14-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0bb7528278b631f6aecc80eb526d862ffa89cf87]
stable/6.1: [e9b750df84fdf7451b79cd8406b5ca9d2f50acd7]
stable/6.12: [3f2ac86e532c1c123df1799819e1ec6273ac0370]
stable/6.18: [ea13fd185c862bee13aeef70f9730273db57083e]
stable/6.6: [6ae61167dff608aa26d71bfd17ec6871b95ff204]
stable/7.3: [80b5fde4e6138c5eafa15b6540d7d7dad1c7e036]

CVE-2026-157667: vsock: only undo SS_CONNECTING when connect() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157667

Introduced by commit d021c34 ("VSOCK: Introduce VM Sockets") in v3.9-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2966c7be52ff8f9833cb28ca82af908bef3cb92]
stable/7.3: [39e0be18f0524bd4208c7a6bf5c106eae034afe5]

CVE-2026-157668: drm/nouveau/fifo: use global nonstall event on legacy FIFO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157668

Introduced by commit 55e1a59 ("drm/nouveau/fifo/ga100-: add
per-runlist nonstall intr handling") in v6.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45eaf328e2e7459c44f3eadd52ebc627c61f7f5e]
stable/6.12: [8771febfb5f4aa7a18fa9b55997fad996f746400]
stable/6.18: [1afd35045a056137fad620ccd52ce05b78eb3485]
stable/6.6: [6bde121899764cfb63e586214716da119b58435d]
stable/7.3: [95b23f463e242d177e181a9cd1e93bf28e7b9270]

CVE-2026-157669: s390/mm: Skip holes in identity mapping in set_memory()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157669

Introduced by commit edc1e4b ("s390/vmem: split pages when debug
pagealloc is enabled") in v6.5-rc5.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [44ae1baa5e5c545045d820b4f6be0284af027e28]
stable/6.18: [55817623149c7024d56cc319c475c2e5f040f01d]
stable/7.3: [ebd8c94071f67eb2bbfb605c00bdd5dfdd7bbfc3]

CVE-2026-157670: net/mlx5e: Copy back only replay_esn after an IPsec ESN update

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157670

Introduced by commit b2f7b01 ("net/mlx5e: Simulate missing IPsec TX
limits hardware functionality") in v6.4-rc1.
Introduced by commit d05971a ("net/mlx5e: Add SW implementation to
support IPsec 64 bit soft and hard limits") in v6.4-rc1.
Introduced by commit 4c24272 ("net/mlx5e: Listen to ARP events to
update IPsec L2 headers in tunnel mode") in v6.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3af1d1597021988c9c078938160cff335f6ac0f1]
stable/6.12: [63eecebf57eb4a9f6e8a51f32ca7a43ba4ff7ac0]
stable/6.18: [b0af0d6037d9da46b351b4de7a640e5561db25ec]
stable/6.6: [1fe39c74bf2da45ba4811ea2e5f8fb04120723b2]
stable/7.3: [0c0a4ad6e707ab81917d8c6571658bd485560951]

CVE-2026-157671: net/mlx5e: Drain pending hardware event work before
freeing IPsec SA

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157671

Introduced by commit 8c582dd ("net/mlx5e: Handle hardware IPsec limits
events") in v6.2-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [c9852b827150972037028e893266d4de1058474d]
stable/7.3: [7fd7c83e77e610522836c7469939a9d7704c10a9]

CVE-2026-157672: net/mlx5e: Fix IPsec SA modify/stats update race

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157672

Introduced by commit b2f7b01 ("net/mlx5e: Simulate missing IPsec TX
limits hardware functionality") in v6.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c850df54aa7ea9c0c45c5de1bcea358b93e715a4]
stable/6.12: [50dc3df8b24fd843bbdee903e03b3abdebf0f313]
stable/6.18: [41de368abf942c7d5c451cf341134a66490d6ca6]
stable/7.3: [ea02978fc2abd6e3b1d6308c6712b1283f29a9f4]

CVE-2026-157673: net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157673

Introduced by commit 403b383 ("net/mlx5e: Store all XFRM SAs in
Xarray") in v6.2-rc1.
Introduced by commit 91bafc6 ("net/mlx5e: Handle IPsec offload for RX
datapath in switchdev mode") in v6.6-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d06c5e6489ec962f48042ea6cae1f5546fca5d44]
stable/6.12: [fe8ab5fa13d04a7a86a6704de4e5b2c6dd760575]
stable/6.18: [8ec6fe47584416b7ab165725b5111dd399862376]
stable/7.3: [e3740b989804edba5efd5c30761b0c1a3b79ea26]

CVE-2026-157674: tcp: fix division by zero in tcp_cong_avoid_ai()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157674

Introduced by commit e78aea8 ("bpf: tcp: Put some tcp cong functions
in allowlist for bpf-tcp-cc") in v5.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19727ac1afdaa3dac66e0f75daca7c3d156e1ca9]
stable/6.1: [5e7d4b886a45ce1fa23254d6c6899f90f8d91ddd]
stable/6.12: [e0c60fa0e4fa379268dee17dee955a30b93e0fe4]
stable/6.18: [9e2b52ade084b5ffac431b30b8b7d63f2569b363]
stable/6.6: [aa0bec3cc2578487bcdd59d1e13d86cb7b4e24b8]
stable/7.3: [b8f8442cc32ad73ff0ee66eb4eac0d62e1189e73]

CVE-2026-157675: ipv4: keep scanning the leaf when a nexthop object is unusable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157675

Introduced by commit af7888a ("ipv4: Refactor nhc evaluation in
fib_table_lookup") in v5.7.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f2096d28b9c14cadeafe4c30c6c841369a888ba]
stable/6.1: [7c00386b6d3a9171a6607e694ee5e3862e8256e0]
stable/6.12: [e84f3c499b32d128dd8901693d3f441f446c1007]
stable/6.18: [7741cdd9a9f3811b82ff25d43f40599b5f64414c]
stable/6.6: [66ff72a1cbb9fb8d5c24b1a7d79267ffa464dd1d]
stable/7.3: [76dbc4a9afa0488ce0c2ac5b2e52001f2501a894]

CVE-2026-157676: slimbus: messaging: hold lock until transaction is completed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157676

Introduced by commit afbdcc7 ("slimbus: Add messaging APIs to slimbus
framework") in v4.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f71224d54dde7448e81932b0b1d1a054367787b0]
stable/6.1: [689e654d7cea95eec65e17be0d20aef28db1d2aa]
stable/6.12: [8fb1c83c1e7bfeb74c471f0904e0a9ea60e6b6c6]
stable/6.18: [c8e1db816f90b31d1c490bacae4ac0b7e91c1b56]
stable/6.6: [1cbe9e102d307c17bffaa71cc87709767fe055ff]
stable/7.3: [c7230296bba6beaba2a1d580d5a68aa0b16f5414]

CVE-2026-157677: scsi: target: tcmu: Fix inode use-after-free in
global data block pool

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157677

Introduced by commit b6df4b7 ("tcmu: Add global data block pool
support") in v4.12-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcb67621a580ad3850ed47d953bdd93576e67c11]
stable/6.1: [c9ef1d3c1e16c4c699b61bcd1621df0f9bd33b37]
stable/6.12: [e01b370f5f1bb093f37ab776c7625fb6616fa2d3]
stable/6.18: [fb536ab734e1c2ffd0bb3d3e43dcf422bc1e867b]
stable/6.6: [398dc323f4dc8e1249251c70062d537c48b49ae1]
stable/7.3: [ee4d91eb143d19108a3a1d4e83980a91f19811e6]

CVE-2026-157678: xhci: check for halted host before accessing virt
devices in xhci_check_args()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157678

Introduced by commit 203a866 ("xhci: Avoid NULL pointer deref when
host dies.") in v3.11-rc3.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d692f99a9e918867c6d8b273608ef426fd715c2]
stable/6.1: [f04e8eae21e04c53f6e2a4c751f918d6651d173b]
stable/6.12: [c208858fce6549044bf0214b72a41b4687cd7a48]
stable/6.18: [4e364afe1837d06b73506edcb956009ef7e63949]
stable/6.6: [ee5333038a120e6f83c556cf07be59ca8103c3e4]
stable/7.3: [66e155967e1f19feb70d19d8736380003126deed]

CVE-2026-157679: erofs: reject turning inode_share on during remount

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157679

Introduced by commit 5ef3208 ("erofs: introduce the page cache share
feature") in v7.0-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1639ff1e7ab79ead8bfad51b1aeb94f7b1e3092]
stable/7.3: [4d62a70fa9d65f2f48873ef0b5f6bf6a5ab6a65b]

CVE-2026-157680: wifi: mac80211: clear the MBSSID options when
starting an AP fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157680

Introduced by commit 1719642 ("mac80211: MBSSID support in interface
handling") in v5.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [35c42b20ac87165c054c582380aa0ff0de8aeb4a]
stable/6.18: [b48a5746cf4fba0e79561fc9f93e63aabdbab389]
stable/7.3: [d606d2ce75afbde450116cc86a97d246a8e79362]

CVE-2026-157681: wifi: cfg80211: unlink hidden SSID members of the
merged BSS on CSA

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157681

Introduced by commit 0afd425 ("cfg80211: fix duplicated scan entries
after channel switch") in v5.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a0f515842cdc5fd690b6251ac3a7adf5f79f335a]
stable/6.1: [66da12a63ce76a2b1d14fd9593cf177f9016ee51]
stable/6.12: [96c55149d59f60062a2f8aa1309ad1fe0d510585]
stable/6.18: [746a4e74a1a8ab8e39c27001c86030c81ea90bea]
stable/6.6: [1b4309acc9c9712863c084e2a125a71c594b9479]
stable/7.3: [a0224b421dedc1e14463535ef15a69a7636acbbb]

CVE-2026-157682: wifi: mac80211: Handle AP_VLAN in station link changes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157682

Introduced by commit 90233b0 ("wifi: mac80211: Create separate links
for VLAN interfaces") in v6.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [c5c2e33710b5925e1a5a0019e7b575c229c223b6]
stable/6.12: [9f603c00c98ca09f886ee419fae418a93e1ecf26]
stable/6.18: [1ccddf5aac82f10cd4e72577727447bd47b90ad2]
stable/7.3: [1be19b6fe41e2e0bf7c64d0c79002322d619d797]

CVE-2026-157683: wifi: mac80211: reject a monitor channel without a
running interface

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157683

Introduced by commit 9d40f7e ("wifi: mac80211: add flag to opt out of
virtual monitor support") in v6.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [df1506479c60da2b6ea247f69258053449ae4f90]
stable/6.18: [8fe772dcc20c85e99328d572f606d9d2a4dafb4f]
stable/7.3: [1b688daa22edc4e77c34906fcd11e2aefbd16668]

CVE-2026-157684: wifi: mac80211: remove real monitors from the driver on suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157684

Introduced by commit 9d40f7e ("wifi: mac80211: add flag to opt out of
virtual monitor support") in v6.13-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cdfd08165b88dc633303c575c088034d5a959381]
stable/6.18: [e594dae4475fb19b6fb69a459b75c6844068c354]
stable/7.3: [b2f3a2c9858c0830c3878868502470ceeeed3e66]

CVE-2026-157685: wifi: mac80211: use owner vif for AP VLAN station TXQs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157685

Introduced by commit e937b8d ("mac80211: Add TXQ scheduling API") in v4.16-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6acf038efc458eb1e70c5e9c00b71326b4ca52aa]
stable/6.1: [5d43251d2c9905333314113edbaa4e05aaece4ba]
stable/6.12: [e43e67056b118004d3bd5942ca6bafd2b2fd84d8]
stable/6.18: [d5d7ac852706f808c3d55e1e5d450a70ab729630]
stable/6.6: [4b49eea6c239d6a9d49bbd3e5e56fe3fdaa1920a]
stable/7.3: [aa2c96339ecf91bc19210aadf43ba79a898f192c]

CVE-2026-157686: firmware: qcom: pas_tee: handle a NULL resource table

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157686

Introduced by commit b6f7978 ("firmware: qcom: Add a PAS TEE service")
in v7.3-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c44eef6401b625f292f51e854e5a829e2e6748e1]
stable/7.3: [f63884db595fc51d7fe10799aaa18b86e4d7b774]

CVE-2026-157687: arm64: dts: qcom: agatti: Make the ADSP remote heap no-map

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157687

Introduced by commit 3fbf3b8 ("arm64: dts: qcom: agatti: Add
memory-region for audio PD") in v7.4-rc1.
Fixed in v7.4-rc7.

Bug introduced commit was backported to following branches.
stable/7.3

Fixed status
mainline: [689dfffc33af9f74cd42a69f948fb5ca7b5a44a5]
stable/7.3: [bd0b9ec5bf3928f50b81a0b81156111b67173e7b]

CVE-2026-157688: tee: qcomtee: user: check the parameter count from
the supplicant

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157688

Introduced by commit d6e2908 ("tee: add Qualcomm TEE driver") in v6.18-rc1.
Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5f1bad1c10cbd008a6b2042cc4cb486f6b2e29e2]
stable/6.18: [954ed41d3481020ab716b680ba65b962d1132809]
stable/7.3: [4c204db6ec47eee09debcd16f974f01c95de529a]

CVE-2026-157689: Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157689

According to the .vulnerable file, this bug was introduced by commit
7bb3186 in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [21139b3ac62ab1599d22e5b33cf571f9ea4193cf]
stable/6.1: [b0fd03c4471aca75e11569a493fc1329dc771a5a]
stable/6.12: [d7a65b594a36a41a2134212802d5e16907857004]
stable/6.18: [4cbd5d27212e93d5f6bb9b9bd3b5af6e5a381418]
stable/6.6: [7692863abdee76a02a7f38c3ccb0d37cbfe1799c]
stable/7.3: [479fab88c9fa7afce846222838301aeec3733022]

CVE-2026-157690: workqueue: Fix drain_workqueue() missing work items
chained across pwqs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157690

Introduced by commit c8efcc2 ("workqueue: allow chained queueing
during destruction") in v2.6.38-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94ff2d27fafad99c63c02ab4d7e148c37e4eff80]
stable/6.1: [819b3dbf8d9c27ca9e0e49c478527ea0f02ba0c7]
stable/6.12: [395f2b10499b34ed493e3ebd26ce47edfa91b21a]
stable/6.18: [277ae163ffa39e8f5da5d9246132a31d7101226d]
stable/6.6: [0fc6bbeba1aa99974607ecd7b31006032e0948d4]
stable/7.3: [5227bab661b17566d817490c5a1968362e3e3e89]

CVE-2026-157691: KVM: x86/mmu: Reload MMU on *every* page pre-fault
attempt/iteration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157691

Introduced by commit 6e01b76 ("KVM: x86: Implement
kvm_arch_vcpu_pre_fault_memory()") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [355323a4dc945d0176f54c324aa44943820f932f]
stable/6.18: [1fc132aabc3980928c79ab8283b88286214d5791]
stable/7.3: [87154f308edaf52aba71f964a962d443f1323948]

CVE-2026-157692: io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157692

Introduced by commit a8edbb4 ("io_uring/rsrc: enable multi-hugepage
buffer coalescing") in 6.12-rc1 and b4e4105 ("io_uring/rsrc: raise
registered buffer 1GB limit") in v7.2-rc1. Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b24e8943f90105a06677ab3c187ee8f93a4f2183]
stable/7.3: [6349b2901032983be65c5d76c41628b04f2c2226]

CVE-2026-157693: io_uring/sqpoll: report an RCU Tasks quiescent state
from the SQPOLL loop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157693

Introduced by commit 6c271ce ("io_uring: add submission polling") in
v5.1-rc1. Fixed in v7.4-rc7.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ba31d002f5ff411bc6cb167c319bebd63f6c1fd]
stable/7.3: [97c9a31b39c253935607e067e3206a9cf7abdfa4]

CVE-2026-157694: mm/mremap: recheck PUDs under the page table lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157694

Introduced by commit 0881ace ("mm/mremap: use pmd/pud_poplulate to
update page table entries") in v5.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [402882943dfa8bab5c2bcc66189f9fb2828f248e]
stable/6.1: [50add6de77d25b48cd72631ea05b4388af21e68b]
stable/6.12: [33549ad48bfe291bf762da996da1db4d783a0210]
stable/6.18: [cb28df75be1701710ee5f5eab923c1c6c95d3b4b]
stable/6.6: [e8c2484e270cfbc3cc1213e2b35fa96d54660946]
stable/7.3: [43617ca336fbf67634ce38fa34e9afa8bc75d8de]

CVE-2026-157695: mm/mremap: fix moving PUD leaves

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157695

Introduced by commit a00cc7d ("mm, x86: add support for PUD-sized
transparent hugepages") in v4.11-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [440c8779757f09f290770b1d361dc1516a9d0b3e]
stable/6.1: [6ffc96b345fb40621472238bb53b6b3be12668b0]
stable/6.12: [0cd3154f7137cfc768d0af9aee333bf5f875705e]
stable/6.18: [a6afd344052234f12a28d964b7d54e742b8e4285]
stable/6.6: [9ef5a23cad676cec9f0bd313e08a2d7a86ed5cce]
stable/7.3: [341816b6d716f5b9d1d84934e22e65d4ebd6422c]

CVE-2026-157696: mm/mremap: use pudp_huge_get_and_clear() when moving huge PUDs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157696

Introduced by commit 7d846db ("mm/mremap: convert huge PUD move to
separate helper") in v5.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4417d08034a7b4a3083e0e2d95429d4542524f2]
stable/6.1: [0e92e11331002d084cd703e195d28b27ccb6d4f9]
stable/6.12: [457eef66d45738ef3db1eeae58723095aa40fdad]
stable/6.18: [5c22d956ad9ce8bb03a988614d772836ec95b3e0]
stable/6.6: [43c90883b254a642e4499883f679379e0febb72f]
stable/7.3: [03d4251b6a010f1cafce2686162f73fff57cfda5]

CVE-2026-157697: ovl: check ownership before changing system.* xattrs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-157697

Introduced by commit 1175b6b ("ovl: do operations on underlying file
system in mounter's context") in v4.8-rc1.
Fixed in v7.4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [355f76d45b4bddf95e15aab6f2ea9a036450386c]
stable/6.18: [87e63daadb0bad5d34443e2389a6ac9c12f4d3e4]
stable/7.3: [bfe325fdcd6bbff9db3358425306025ed1685b8d]


* Updated CVEs

CVE-2026-100007: ntfs: persist the dirty state after the final
put_super() commits

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [b06b4fc2138ded8ee0b3dc602991ff6dbb10dd0a]
stable/6.6: [6626fb859f4c4772f2f59751d23937716e03f98f]

CVE-2024-56544: udmabuf: change folios array from kmalloc to kvmalloc

stable/6.1 was fixed.

Fixed status
stable/6.1: [add6167423398256c2c354a250c626c432cc73ca]

CVE-2025-38039: net/mlx5e: Avoid WARN_ON when configuring MQPRIO with
HTB offload enabled

stable/6.1 was fixed.

Fixed status
stable/6.1: [373700f2942635ffe98105b1696f455f0756540b]

CVE-2025-39965: xfrm: xfrm_alloc_spi shouldn't use 0 as SPI

stable/6.1 was fixed.

Fixed status
stable/6.1: [5d3d52e48f311f04e3236254cf45048991b58860]

CVE-2025-40303: btrfs: ensure no dirty metadata is written back for an
fs with errors

stable/6.1 was fixed.

Fixed status
stable/6.1: [d472f5fe4817a7e7b098f745105e2940469b1472]

CVE-2026-139120: blk-mq: set up a queue under tag_list_lock

stable/6.12 was fixed.

Fixed status
stable/6.12: [821c8f247ab8acf3e6131d87e7b0234ef7aa4bf4]

CVE-2026-139192: cgroup/cpuset: Fix incorrect effective_cpus bug in
update_cpumasks_hier()

stable/6.18 was fixed.

Fixed status
stable/6.18: [720950519a7075563ba3169c3f68e548cf6e4952]

CVE-2026-139194: cgroup/cpuset: Don't allow a child root partition
under an isolated parent

stable/6.18 was fixed.

Fixed status
stable/6.18: [7df2462d0f0f137c49cc4fe7ec131cf2d23c0943]

CVE-2026-139615: vfio: Reject a second cdev open before mutating
shared device state

stable/6.12 was fixed.

Fixed status
stable/6.12: [29be1065f5d4901c51b3a778f9abe4b822b8f0dd]

CVE-2026-143581: maple_tree: fix rcu reader NULL dereference after the
tree is emptied

stable/6.1 was fixed.

Fixed status
stable/6.1: [bef0b3d2c51dd2e83f212ce6608936d56e50aab4]

CVE-2026-145998: usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [4715e70ba0ea12d1a46f2be967fe2a5540ffc8c6]
stable/6.6: [ff871483f491677a40c6bbc0f1b54aa4bd953a9f]

CVE-2026-146005: watchdog: core: Don't report time left for a stopped watchdog

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [49d3e9dffb392a36c921f760cb53d2fd3dda38d2]
stable/6.12: [6cb9ad9c44a2f69c91793b3088aaddb0e4144a90]
stable/6.18: [893493851557a29157d27ff4ded53d3e696d9368]
stable/6.6: [f8457c76f4d2d2bba54119e5f574e360315f070d]

CVE-2026-146007: mptcp: leave an orphan's DATA_FIN to the worker

stable/6.18 was fixed.

Fixed status
stable/6.18: [0e5be76a484deaec909bcb4429bff5142c2b0c02]

CVE-2026-146009: mptcp: gate diag sequence counters on CAP_NET_ADMIN

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [864b2ae013949af16592b73ebc5db5d189edaac2]
stable/6.12: [22d230dcd37d0a6f46e0a6476850f2b7415dd230]
stable/6.18: [9ed32cf0f3778ac497dfe9ba51700c34e4dab322]
stable/6.6: [3506d5e3590c4793eb506b145df7426b54891c39]

CVE-2026-146011: mptcp: drain the queues of a listen() that fails

stable/6.1 was fixed.

Fixed status
stable/6.1: [5ca778eb6b571a0bcbbf7c112c28c678c7befb15]

CVE-2026-146013: mptcp: don't leak an orphan when the PM closes its last subflow

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [ba00b51366e64e0d43462b1630c3165928c24435]
stable/6.6: [b24efd18d5d6e062435dbf6e4ca408c7382d121d]

CVE-2026-146017: virtio: Release the OF node when unregistering the device

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [e5b431f62c8371fb10f2cb0d8aaa1eebedc690b4]
stable/6.6: [177d24b9bd3ca56e785b302d80b76a577d0cfbef]

CVE-2026-146019: x86/entry: Make SafeRET robust also against NMIs

stable/6.12 was fixed.

Fixed status
stable/6.12: [d2ab996d1536eeaef929a60b601bd5a363d5c405]

CVE-2026-146023: ipv6: do not wait for a running gc in ip6_dst_gc()

stable/6.18 was fixed.

Fixed status
stable/6.18: [6853d760bceae3b6ee62305dc7b4a8c4a489bb9a]

CVE-2026-146025: scsi: target: iscsi: Run the Time2Retain handler in
process context

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [c5ee882a7889375e6cea8e52c128f59b72bde67c]
stable/6.12: [f725848a5fe71a1668239ad76e1c2cc33bf7d20e]
stable/6.6: [2ecb00a97ce6df4ae21c429340d45e547097b70a]

CVE-2026-146026: selinux: reject a 65535-byte xfrm context that
ctx_len cannot hold

stable/6.1 was fixed.

Fixed status
stable/6.1: [bb4d80884a14cc330edec350e578bdf58ad76aa3]

CVE-2026-146028: xfrm: fix IPv6 first-fragment protocol decode

stable/6.6 was fixed.

Fixed status
stable/6.6: [531bb71d46bd9384b0bdd53da349f7a158906446]

CVE-2026-146029: xfrm: fix selector matching for IPv6 atomic fragments

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [8a9985747443ae512c24eb7e05c6a9dfbb09eb41]
stable/6.6: [18e4ec75c36d386a8a1291accd0ad168f795079f]

CVE-2026-146030: xfrm: ipcomp: account full fragment pages in truesize

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [2fb800c1460fb31af9522d7bbd5dca048d60447a]
stable/6.12: [3a78a1493c904c506d3f5cf0c89cb0aa50240cfc]
stable/6.6: [54767b58600de94b408fc096211275bd4b57e4e7]

CVE-2026-146032: netfilter: bridge: detach conntrack template on
invalid IP frames

stable/6.1 was fixed.

Fixed status
stable/6.1: [7a4f0e809334d0c3463bac2e8b160aded651d34e]

CVE-2026-146036: net: fix xfrm_state refcount underflow and leak in skb_ext COW

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [c4adae37cee6cc8a3f17b7277e8207a892ec415d]
stable/6.12: [764a00afb01e6cefec1a5f32c8fe676b56e199bc]
stable/6.18: [c330d5bebde3c172170bc54b340432d1ef1d7169]
stable/6.6: [e57f6e1e85bcb92a15fb2518a3947cfff30ebabd]

CVE-2026-146038: net: skbuff: limit folio refcount when copying skb
frag references

stable/6.12 was fixed.

Fixed status
stable/6.12: [79d03890b210abebda249312717aaa48e02472a8]

CVE-2026-146041: mm/huge_memory: use NOFS when allocating while splitting folios

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [7dcb4ef2f8d3bf4e55ccd0a543499345214eae7b]
stable/6.12: [58aec69c596176a967fd666b94302e170eb9d2f7]
stable/6.6: [778d28eae2195e85630adadaef589ac020af3b2c]

CVE-2026-146042: nvmet: fix one-byte overflow in configfs string show callbacks

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [a04620dc1df505fc6ea36a47e8d7a8ba12ececd9]
stable/6.12: [a4673a31f3e1a1bdc67be075c23bf24ae437901c]
stable/6.6: [dbe54bc28d7cd91c08eb87c93b569f06a706181f]

CVE-2026-146043: tcp: drain the queues of a listen() that fails

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [91ad527adab1b9d51f87e88807afbaef3abaf839]
stable/6.12: [46854926236745f430d7c8890a9be5401474b1b5]
stable/6.6: [5fef0b1811e380d25a9bc2f07b52ae1e55cc6fc5]

CVE-2026-146044: xfs: force all shared extent swap to use rmap shared path

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [77ffc1b10f1c06fb285b49360e7ab5516583742f]
stable/6.6: [4841fee4391c6ce4137959f3e772b4d0f7fae4fd]

CVE-2026-146052: mm: report all-zero cachestat for DAX mappings

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [cdfbf3460a90be49d69916335efe426519706893]
stable/6.6: [79271916f38d15f88b9dc95c9d5ebce2af953ac3]

CVE-2026-146055: tracing: Free all event filters after RCU synchronization

stable/6.18 was fixed.

Fixed status
stable/6.18: [e420f1341cee0d44759697519684475bc3239bde]

CVE-2026-146057: tracing: Hold file reference in splice buffer_ref

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [2f0fb4ce9fe4b3713b1112af87bf94e6e90b893d]
stable/6.6: [8a58ecc14b27b24c8c7201f66cb5e1dbfbc03363]

CVE-2026-146058: mm/damon/core: fix damos_walk() hang with zero
watermarks interval

stable/6.18 was fixed.

Fixed status
stable/6.18: [3e6a6c466957d074222397edadc1f2ebff50e75e]

CVE-2026-146061: ntfs: bound the adjacent cluster in MFT bitmap extension

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [b06b4fc2138ded8ee0b3dc602991ff6dbb10dd0a]
stable/6.6: [6626fb859f4c4772f2f59751d23937716e03f98f]

CVE-2026-146063: bpf: Destroy inode storage after an RCU grace period

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [f5c0262e43191127e9dd64220f4e7d148a404c75]
stable/6.12: [9d96b91158cc3de2b693ded24681184a53f846c2]
stable/6.18: [88f634f0e918244792dcf86e6f5ae7e112a96f92]
stable/6.6: [12c704c6a6d9b433a158321d9a9cc69d695f684a]

CVE-2026-146068: bpf: Reject kprobe_multi links on coming modules

stable/6.6 was fixed.

Fixed status
stable/6.6: [32b5d2e7f12694ba0bc8003b829dfac141209319]

CVE-2026-146071: gpio: pxa: Publish the legacy IRQ domain after GPIO
setup succeeds

stable/6.1 was fixed.

Fixed status
stable/6.1: [d0ad99f96e870c358b6a9bf88e7354cc959dc003]

CVE-2026-146072: gpio: avoid undersized array bitmap in get fastpath

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [f28313ebf6d2e1fcdcb74899ffc901df807ee756]
stable/6.6: [eb3628d4991733c17cb19870fd64576450ce2913]

CVE-2026-146076: drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [6b8f7a9d1d47309811dd2f7436602f3ceedd094a]
stable/6.12: [1d97ec2a1f29594749730d8dc467d81c46b3af48]
stable/6.6: [c41f784a384d83c43bd86bc39e34035d5db796c2]

CVE-2026-146078: drm/xe/guc: Sanity check GuC-reported hwconfig table size

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [4ee645590c64ed3b422d7533457782db0b4f8984]
stable/6.18: [068d39d84ff4355c7dddbd109bb2b29c62af3cfc]

CVE-2026-146083: net: don't leave napi->timer queued when deleting a napi

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [3375951b98697a3294fa9c22d04f707ed338611d]
stable/6.12: [d06a006f3ec38efb5488111699af1f98eb139bd1]
stable/6.6: [25c99fe0282011e42998ea744a7061894eb8d939]

CVE-2026-146085: mm/hugetlb: charge the copy made at fork to the parent

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [5bbd89f9240acc71e979d8ebdd7bf12e7c4fd0fd]
stable/6.18: [2b77a0e456836634a643d88bab89c38970613c76]

CVE-2026-146086: net: keep skbs that carry a socket out of gro_cells gro

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [236ee958a2f95ae64f2041d0e4687362fe50cdf2]
stable/6.6: [a170c84f7e3b4e3cf2b3551abba0fe41b6d1ddea]

CVE-2026-146089: genetlink: Reject joining multicast groups no family owns

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7b1fa28c661757b2f1cb746dfcfef443277d64d0]
stable/6.6: [340a43bafa428cee9cba731f74655ed98b8c54d3]

CVE-2026-146095: iomap: disable I/O polling when direct I/O must wait

stable/6.1 was fixed.

Fixed status
stable/6.1: [e5c5321de674dc9f61f4f7192675a54f2773e8db]

CVE-2026-146101: netfilter: conntrack: limit master chain depth

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [31e1904315665af895cfe23e05a4cbee75e058ec]
stable/6.12: [cd97c23b01f05f66393758f8b9cecb7a8e2f68bc]
stable/6.18: [e52ddb0b4919fb8bfbc2c9a256cb6dc223bcedc0]
stable/6.6: [7f485c85b5019641ed2a1a647a4e72ab0f27f215]

CVE-2026-146111: gpio: sifive: Unregister the GPIO chip on unbind

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [826377678c159e8dbdd51410544831b0d23f9069]
stable/6.6: [fdd500551a2e03c740824f1422ca84074499ecae]

CVE-2026-146117: xfrm: Give GC list nodes their own storage

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [4dfe03ce8dfc46a6891e0fb1fbdf8e67c41e0559]
stable/6.6: [0840fa927510fd08212c59fbbbaeabd97ad383bb]

CVE-2026-146120: sctp: pick the AUTH key by the data chunk type that is sent

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [372e6e5c2a457a3cf72ba432f1d9b394bfff931f]
stable/6.12: [aa76b5ba9a1843c77605c71eb9c49b453013d7fc]
stable/6.6: [f60d743ac8d782c9280e6938eb533f159968b348]

CVE-2026-146122: netfilter: synproxy: prevent unbounded recursion in
transmit path

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [a51fbf0d700d877611df2073fb751e8f3254fea7]
stable/6.6: [4102825202a84cb28e49c615827e6a01900cceec]

CVE-2026-146125: btrfs: fix return value to report partial success for
direct IO writes

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [b6ab833f6b37af806e571d0e747402979b94fc1a]
stable/6.6: [4d1b9bd3f313413c0a3d84d8f1afdd6136c93d36]

CVE-2026-146128: btrfs: zoned: finish the zones of a relocated block group

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [cb22fc9bf2d7849359b8bf931e567c09fc6fc56a]
stable/6.12: [4720e74bfd7463bf4a5bca9c0f9c9aa6c7d6a1ef]
stable/6.18: [3da2d14dd0960cc789daabfd3de6cc965327411d]
stable/6.6: [db01865cf9a80f643be41ff98e04cedb3e3ba29e]

CVE-2026-146134: fs: validate atomic writes after O_APPEND and limits

stable/6.18 was fixed.

Fixed status
stable/6.18: [048c44032ff8059c15056ca3fcd2b185b90a279f]

CVE-2026-146135: Bluetooth: hci_conn: Terminate a BIG before its
periodic advertising

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [0ba466a046c568c2dc885fa064f4deeb4ffe5723]
stable/6.6: [83df1585871c724d87eeee543fe7504537b17c2d]

CVE-2026-146136: Bluetooth: hci_conn: Fix BIG cleanup while BISes are
still bound

stable/6.12 was fixed.

Fixed status
stable/6.12: [e83dfcd903464de58153b1b4ac33cebd06895036]

CVE-2026-146137: Bluetooth: hci_event: Terminate a PA sync nobody accepts

stable/6.1 was fixed.

Fixed status
stable/6.1: [30908c5b6052be0348fbb9a627b5e6279a4473b2]

CVE-2026-146144: drm/mediatek: Validate gamma_lut size

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [bc729f3f6bf75b60f3cdccb106623d6aee549b53]
stable/6.12: [45a7817623264466c8c202991a1f3172d494eab7]
stable/6.18: [c2f05b89827a267a4399eae543e8a07820c38602]
stable/6.6: [a03d51faa044144644c7e944b1d4904b56c2fcce]

CVE-2026-146151: xfrm: hold migrated states through rollback

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [0a956557c812993c399e4edd998876e0b3fa648a]
stable/6.12: [66e45240a69d7f7d4dd01b3beaaf4269b147b82d]
stable/6.18: [81570ed416a00d5fdbdc0bae0f7a0ff970a56775]
stable/6.6: [8dc3b6821539e63dda3eca9428a566d525adb55e]

CVE-2026-146155: ntfs: validate and reserve bad clusters at mount

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [b06b4fc2138ded8ee0b3dc602991ff6dbb10dd0a]
stable/6.6: [6626fb859f4c4772f2f59751d23937716e03f98f]

CVE-2026-146157: lsm: put the copy up creds when an LSM hook fails

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [52ee3ebae9ab8184c9545ef5af4980def13a079d]
stable/6.6: [75bb52c58b61b85ccff58bfd0885fdd76a834597]

CVE-2026-146159: ata: libata-core: Disable LPM on ADATA SU650 with
firmware XD0R3C0F

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [529b5ca4d28b285213cf9481ea438c12fa03583f]
stable/6.6: [02410188b8ab254c6f2cc69b9df2c24a5eef2810]

CVE-2026-146162: mptcp: pm: don't let listeners pin their netns

stable/6.1 was fixed.

Fixed status
stable/6.1: [3f17420b036de6a6fd8618887ade06a3e1124b9d]

CVE-2026-146163: mptcp: fix use-after-free of the subflow context on
the delegated list

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [eccf0c084fb2dabbc9bce0eed7f7717611ddd221]
stable/6.12: [a670f17fccb38eb6879f4d9fd1ecdcad5b2f8a48]
stable/6.6: [bbd0b4f40d2b50147bb9fdd675ce01857db228d3]

CVE-2026-146167: inet: reject unhashed sockets during timewait purge

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [b2ad6f8e9823b5ddc3ad0a6ebc9e61a909f98b0f]
stable/6.12: [6f5e37d1175355ce535c88207c8ccf4724595c56]
stable/6.6: [f5396dc42c399b0546e6a986ef9a5a04afe0b5dd]

CVE-2026-146168: fs: reintroduce SB_I_MULTIROOT

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [8d82af7cb96d96d7aaf9eb1c5b25b27362bfe5fd]
stable/6.12: [1abf3d3c784617c0cb46fc5ef89bd9126697ab69]
stable/6.6: [1f19d749fb5a7257649d94de2af5631ba12b1759]

CVE-2026-146173: fhandle: only warn about disconnected directories

stable/6.12 was fixed.

Fixed status
stable/6.12: [0aeb8af2bd543ef2d92524f992ad561926501e8c]

CVE-2026-146178: net: skbuff: limit folio refcount when splicing from sockets

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [e90c7a95980e22541b4e1d4a581359d105aea98c]
stable/6.12: [495774f285b4a2b6d5e244e6afa3002f1f6fe436]
stable/6.6: [18c8f4ebd932f3ecb664b4905c8509efcfefbdc8]

CVE-2026-146180: mm/migrate_device: fix use-after-free of the anon rmap

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [60b0273c991a7a66957cdfb1f13d7293a8fb9b6b]
stable/6.12: [1ad8eb7ea9f532c3a6ed99d2404132a5a58b86a7]
stable/6.6: [aed81f5cf53569e95e96ee669689403d381c4605]

CVE-2026-146181: mm/migrate_device: fix ksmd oops on a migrated KSM page

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [c7180758214624808d3a3d7a8f927348f4e9fbe9]
stable/6.12: [9cadfefdcd1bd789beef7fa6f890c0866c5b1f09]
stable/6.6: [d423154d58d7d47b9313a3ce317c3afb935279da]

CVE-2026-146188: mm: flush stale TLB entries before installing a CoW'ed folio

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [4fcc808ff30d0a73fb7cef678f7fb458faecad72]
stable/6.6: [f1d9774c35838bcf3f4891fe30ac3969805c0335]

CVE-2026-146189: mm/vmscan: flush deferred writable TLB entries before
unlocking the folio

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [aa888755a835d08d7b9b9ab382c7f1636fad81aa]
stable/6.12: [cc025b8171440707a08d93a8fbb20410250d81b4]
stable/6.6: [644ed0c025ac5a3d81ee0ffdd6c5f45e6b5ceb56]

CVE-2026-146191: mm/migrate: allocate destination folios before locking a batch

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [e9709d186238711491ae0afc0674e2819b876e82]
stable/6.6: [42cfe046f71b32002ff63da71979f586a83c0981]

CVE-2026-146192: mm/memory: mark unshare copies dirty to fix MADV_FREE data loss

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [0887966079e4527a3772f98d2caea6d221c5f7f9]
stable/6.12: [655c123723be3ed96fdf34fc6f5b537e3992a22f]
stable/6.6: [b0b72a88feea9c099ca618ec23c94236de1d6e37]

CVE-2026-146193: mm/madvise: fix MADV_FREE handling for PMD-mapped THPs

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [bc39b7590009e5cf2a125ba5054cdd40b679b3ce]
stable/6.12: [e4a796d099779cfc94217b088df075b1b43ceed5]
stable/6.6: [7e656419e3299f0d703cf46fe34840de9927cc01]

CVE-2026-146195: mm/hugetlb: fix mremap() racing with page migration

stable/6.1 was fixed.

Fixed status
stable/6.1: [1ef4dc6672e5cf161b1d262721ffbfd8224d8655]

CVE-2026-146197: hugetlbfs: fix unmapping folios from private VMAs

stable/6.1 was fixed.

Fixed status
stable/6.1: [0503b4bce1cb2e2319855b6ae9ff2ae433084cdd]

CVE-2026-146208: net: initialize sk_peer_lock in cloned sockets

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [650acb91e12064cb6eef96b40e6526e9f22684d0]
stable/6.12: [5e8b8c412b380e56a1e550d023e9a8434c513cf0]
stable/6.6: [b532b422037e788a0fcde863b2e945cb7ac6a3eb]

CVE-2026-146212: nvmet: bound zone append to BIO_MAX_VECS segments

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [7c1ebd6256651d00809a5a376955d599ec129286]
stable/6.12: [0e946311f189ac0dc0f50d887ebd4a4c651ffcd4]
stable/6.6: [28fb525eb7ae04585537017e210b37eddedc1762]

CVE-2026-146214: nvmet-fc: skip hostport handling when the LLDD
provides no hosthandle

stable/6.12 was fixed.

Fixed status
stable/6.12: [20b4c2a8a3740b53a048b4ba5a323b81498be383]

CVE-2026-146219: tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [ef670ef4d6f5eb02fbe758111ff415a764f72767]
stable/6.12: [3c9c558a102b8ab36f6173e495d38d20968ff5a1]
stable/6.6: [c81cdc018767e6e84eae4c58d47bfdf49437eae8]

CVE-2026-146229: x86/fpu: Ensure guest FPU is resident in hardware
when updating actual XFD MSR

stable/6.1 was fixed.

Fixed status
stable/6.1: [d49aabe8fc5bc95cb6306673d565222e6a07cd1a]

CVE-2026-146230: x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if
guest FPU isn't in-use

stable/6.1 was fixed.

Fixed status
stable/6.1: [1c86bbf8f7e75f1e5cde157f12e9d7c7efb871e2]

CVE-2026-146231: KVM: Invalidate all GFN=>PFN caches when VM and/or
its process is dying

stable/6.1 was fixed.

Fixed status
stable/6.1: [a05f94bc66e2d7d319045d0a5e10bbd0fad9ae2d]

CVE-2026-146232: KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if
the unmap may block/yield

stable/6.1 was fixed.

Fixed status
stable/6.1: [304310043df3da16e8b5c528b7f4bd226e8978ce]

CVE-2026-146233: KVM: x86/mmu: Flush all TLB entries, not a precise
range, when yielding

stable/6.1 was fixed.

Fixed status
stable/6.1: [c4c0630a01ff2cee1f48a4a77b0fc0f4d43c6e9c]

CVE-2026-146236: KVM: x86: Reset local APIC timer metadata on RESET,
INIT, and KVM_SET_LAPIC

stable/6.1 was fixed.

Fixed status
stable/6.1: [4c34e4883a9e0a35684acdbb7be5a8ee78d35b2b]

CVE-2026-146237: KVM: x86: Disable hypervisor (VMX Preemption) timer
if TSC deadline wraps

stable/6.1 was fixed.

Fixed status
stable/6.1: [ba95af0709ae2914f143c4d457e5de2bbdf128a9]

CVE-2026-146238: KVM: x86/mmu: Flush TLBs if child SPTE is zapped when
splitting a huge SPTE

stable/6.1 was fixed.

Fixed status
stable/6.1: [3b54560043346ed2767d3181869057c6e3c4dd34]

CVE-2026-23451: bonding: prevent potential infinite loop in bond_header_parse()

stable/6.1 was fixed.

Fixed status
stable/6.1: [0fefb9e98542473d8f65b6a0723fef0898afb54c]

CVE-2026-63812: f2fs: fix incorrect FI_NO_EXTENT handling in
__destroy_extent_node()

stable/6.1 was fixed.

Fixed status
stable/6.1: [c6923204605eba44676d3b586cf94e2edbd31432]

CVE-2026-64001: ALSA: pcm: oss: Fix setup list UAF on proc write error

stable/6.1 was fixed.

Fixed status
stable/6.1: [8c7e9b3e6a3661bfb8ff684be9f8e051ab22fdb0]

CVE-2026-72397: hwmon: (pmbus/core) honor vrm_version in pmbus_data2reg_vid()

stable/6.18 was fixed.

Fixed status
stable/6.18: [08ff62321ff6a999cfb0ef22dfef91b1933790f5]

CVE-2026-72463: xfrm: Fix dev use-after-free in xfrm async resumption

stable/6.6 was fixed.

Fixed status
stable/6.6: [b13bc8de5d47591a16cfa0c100a7e7f6df638ab8]

CVE-2026-72472: nfs: use nfsi->rwsem to protect traversal of the file lock list

stable/6.6 was fixed.

Fixed status
stable/6.6: [c572c8b4191a276f5d5fe1ee04608ccf514634a0]

CVE-2026-74638: drm/v3d: Serialize the scheduler timeout handlers

stable/6.12 was fixed.

Fixed status
stable/6.12: [e7cdbfc54e56be4175ecc921c49f295faf8fb325]

CVE-2026-74677: net: usb: ipheth: fix carrier_work UAF on disconnect

stable/6.6 was fixed.

Fixed status
stable/6.6: [4a3f0b22d94748eab3e1b41a17e2c8bf4ae3079f]

CVE-2026-74752: sctp: validate cookie AUTH state before use

stable/6.1 was fixed.

Fixed status
stable/6.1: [48cd9ebe7f02d34f59cd4189d3ff14f867526539]

CVE-2026-80579: fbdev: clear fb_info->mode before deleting a videomode

stable/6.12 was fixed.

Fixed status
stable/6.12: [1677734092f99011f0db424095c4920bfa3ecd9d]

CVE-2026-80580: fbdev: bound mode sysfs output to the sysfs buffer

stable/6.12 was fixed.

Fixed status
stable/6.12: [a5bc3cb2266b546c30e1cb62bb07016024330cdf]

CVE-2026-80785: fbdev: serialize mode sysfs access with lock_fb_info()

stable/6.12 was fixed.

Fixed status
stable/6.12: [59fc85309a6492b6310b3b14e29a02d0f2e67240]

CVE-2026-89637: smb: client: fix UAF and buffer leak in
cifs_check_trans2() for malformed secondary T2

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [8929a565d0b72545053a2e36bcea035efd21f5c9]
stable/6.12: [08940bc27ee8da3ec9841d2431998be7c6b05c69]
stable/6.6: [6101a0336092e112708d7d68b10e8877278b6bdd]

CVE-2026-90119: ALSA: ice1712: Fix the card leak at probe error with
the auto-cleanup

stable/6.1 was fixed.

Fixed status
stable/6.1: [fa007d401c0327e00218de4c59505461e9f8e2d6]

CVE-2026-92491: firmware: arm_scmi: Roll back partial protocol table
registration

stable/6.1 was fixed.

Fixed status
stable/6.1: [68953a84117c18f0c5597b93258e58c092f2a451]

CVE-2026-92500: ext4: use fsdata to track inline data write state and fix race

stable/6.12 was fixed.

Fixed status
stable/6.12: [ccc33d1c36acb8f635bb137cc5cb22a874509c2c]

CVE-2026-93799: wifi: iwlwifi: mvm: validate sta_id in BA window status notif

stable/6.1 was fixed.

Fixed status
stable/6.1: [f123ab44f7de4c6320e4530df3e2bd2077b416c7]

CVE-2026-97989: vduse: validate virtqueue alignment

stable/6.1 was fixed.

Fixed status
stable/6.1: [a3f74ac350b04378d163bec109b5fa0c7e77d69b]

CVE-2026-98079: btrfs: zstd: fix lost wakeup when waiting for a workspace

stable/6.1 was fixed.

Fixed status
stable/6.1: [8ca942b1f65f467d22e9d5275ce0eaea3f59651d]

CVE-2026-98097: tipc: Dont send random pad bytes in RESET/ACTIVATE messages

stable/6.1 was fixed.

Fixed status
stable/6.1: [752345a39c09df48cd62f544387b0d65d16d6ce4]

CVE-2026-98118: netfs: Fix readahead synchronisation issues by loading
all folios upfront

stable/6.18 was fixed.

Fixed status
stable/6.18: [4f29562595e00ec9d21b0aef0149fddfb9ecafea]

CVE-2026-98271: net: skbuff: do not leave stale header offsets after
pskb_carve()

stable/6.6 was fixed.

Fixed status
stable/6.6: [3d2afcf1efb4a2d178bf56fd7a97dee58baf335a]

CVE-2026-98284: netlink: do not free nlk->groups while lockless
readers can use it

stable/6.12 was fixed.

Fixed status
stable/6.12: [5a2d69cc4a15a6a3524fa2a74ad94ac2e0d2c8a8]

CVE-2026-98285: net: bridge: vlan: fix bugs caused by switchdev deletion errors

stable/6.12 was fixed.

Fixed status
stable/6.12: [7b167958ade818e3c36917f6a7d3b3e6adfcef7b]

CVE-2026-98289: af_unix: Unify scc_index when finalising SCC in
__unix_walk_scc().

stable/6.12 was fixed.

Fixed status
stable/6.12: [92de0eb5cda3ef7ecfb722202b9658214d05dd5c]

CVE-2026-98317: neighbour: Enforce min/max to NDTPA_INTERVAL_PROBE_TIME_MS.

stable/6.12 was fixed.

Fixed status
stable/6.12: [7418a82cb48c287cb275a1a8c79e194b22689c43]

CVE-2026-98318: smb: client: validate absolute native symlink targets
before NT fixups

stable/6.18 was fixed.

Fixed status
stable/6.18: [5371292bd5127cabc11a1f9a46c9f8a54bd1a6e9]

CVE-2026-98321: netfilter: nf_nat: unregister and release hooks on error

stable/6.12 was fixed.

Fixed status
stable/6.12: [d568da6c2d7bf99a466d12140823be067f4493e1]

CVE-2026-98330: wifi: cfg80211: get the wiphy out of a dying network namespace

stable/6.12 was fixed.

Fixed status
stable/6.12: [0e1e11f79faf20c06aa56961912653d6aceee2e9]

CVE-2026-98332: wifi: mac80211: only operate on TDLS peers in the TDLS code

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [bfb301463a7be3855a5c2a8060a28722f6b4711f]
stable/6.18: [fb2e1dd6625c2ad066cbd5e86718c81a1194bed4]

CVE-2026-98393: net: ipv4: Fix UDP length overflow with PMTU discover
and big MTU

stable/6.12 was fixed.

Fixed status
stable/6.12: [562bf6ee2a704e9a40fcd813ae1f9b5413a05695]

CVE-2026-98394: af_unix: Return immediately when manage_oob() returns
NULL for 0-length buffer.

stable/6.6 was fixed.

Fixed status
stable/6.6: [a429f771afed91029a5aff17ecfd7bbebc0dad5b]

CVE-2026-98401: net: iptunnel: fix stale transport header during
tunnel decapsulation

stable/6.6 was fixed.

Fixed status
stable/6.6: [c33110b466f1cc4377d7cccaa0074900506ced5f]

CVE-2026-98424: wifi: cfg80211: undo netns switch if renaming the wiphy fails

stable/6.12 was fixed.

Fixed status
stable/6.12: [3b0a8c0b46813e3f4808b65986a5833f8c22440b]

CVE-2026-98530: kprobes: Fix permanent hang when flushing the kprobe optimizer

stable/6.18 was fixed.

Fixed status
stable/6.18: [0c667f76f356292fcfb1338040449bb949b900ac]

CVE-2026-98540: fprobe: Terminate the fgraph_data list when the
reservation is not filled

stable/6.18 was fixed.

Fixed status
stable/6.18: [161d8fbd66bc9d81d0b5e7f975fd51546f97df76]

CVE-2026-98599: bpf: Reject non-negative offsets in stack_slot_obj_get_spi()

stable/6.18 was fixed.

Fixed status
stable/6.18: [a002bcb5fe016cbafc033eb2081e3b2721c01488]

CVE-2026-98789: bpf: Fix objects stuck in free_by_rcu_ttrace

stable/6.18 was fixed.

Fixed status
stable/6.18: [ffa4028231e256de5e87b3ffdfd05142577e0dec]

CVE-2026-98801: net: restrict SO_RESERVE_MEM to TCP sockets and cap max value

stable/6.6 was fixed.

Fixed status
stable/6.6: [b124b59d4e74d4fdc91c8b4b12a6b46d955d4c2e]

CVE-2026-98802: seg6: ensure packet data is writable before modifying
SRH and IPv6 DA

stable/6.12 was fixed.

Fixed status
stable/6.12: [5f088235867875cb100fd719d65777ec32692ec3]

CVE-2026-98813: bpf: Hold map BTF for the memory allocator destructor record

stable/6.18 was fixed.

Fixed status
stable/6.18: [fa8412a091879f30b7fe76179238d8244f08ffcd]

CVE-2026-98814: nvme: fix command effects log lifetime for multipath heads

stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.12: [21a06e8f98b26fa889b51b964d93fd023d1e69a3]
stable/6.18: [d7d2da42beeaf8252ec0331db416d3716f9357b6]
stable/6.6: [cb55f2b93ed86d3e75d6abb0637561bbc93a57c9]

CVE-2026-98816: bpf: Fix overflow of jump offset in constant blinding

stable/6.18 was fixed.

Fixed status
stable/6.18: [20f4a139822e32f021be885b74811c71b3886856]

CVE-2026-98820: blk-mq: set RQF_USE_SCHED when the operation is known

stable/6.12 was fixed.

Fixed status
stable/6.12: [2b27fef1e0e973ea01fc5dfd4bf4f7731a129aae]

CVE-2026-98829: wifi: mac80211: drop oversized fragments to avoid
extra_len overflow

stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.12: [92bd7c83a1d91e1939f492002ff455e59ec34d00]
stable/6.6: [ebc352f07d6c368c692cb11c1fcc2d4aecb7d197]

CVE-2026-98960: btrfs: don't stash io_uring encoded data across -EAGAIN

stable/6.18 was fixed.

Fixed status
stable/6.18: [49b11d2d328987cce28129d516a27978f0b791ca]

CVE-2026-98972: cgroup/cpuset: Don't access cpuset_cgrp_subsys.root in
is_in_v2_mode()

stable/6.18 was fixed.

Fixed status
stable/6.18: [e822bf74a5a6fccd859134f2ee378f86103c9a52]

CVE-2026-99208: drm/xe/oa: Zero OA buffer at allocation

stable/6.12 was fixed.

Fixed status
stable/6.12: [eaa730efa4b99404734c6781feb74da3b0b0f0d5]

CVE-2026-99211: netlink: reset skb headers before unicast and
multicast filtering

stable/6.1 was fixed.

Fixed status
stable/6.1: [8e3b7de6f0ec78486fe6f34a0bfaeadd2ac32bfc]

CVE-2026-99500: s390/pci: Fix resource leak in zpci MSI setup

stable/6.18 was fixed.

Fixed status
stable/6.18: [c11108ebe6e0f0e119aa4245343d5de5f86cd5ca]

CVE-2026-99501: s390/pci: Fix MSI directed-mode teardown IRQ bit count

stable/6.18 was fixed.

Fixed status
stable/6.18: [f6c50d7672b91d3a76250b1eea8f5dbf56ff4bf6]

CVE-2026-99502: s390/pci: Fix double-free and NULL deref in zpci MSI
domain cleanup

stable/6.18 was fixed.

Fixed status
stable/6.18: [11311f2a2e3482b745aa9a13bbb1a82a4cf09d2b]

CVE-2026-139082: Bluetooth: L2CAP: hold conn->lock for
__l2cap_ecred_conn_rsp_defer

stable/6.18 was fixed.

Fixed status
stable/6.18: [920983ddbb607445e1b5730229f1ab66d9ec7c83]

CVE-2026-139084: Bluetooth: 6lowpan: use l2cap_chan_close_unlocked()

stable/6.18 was fixed.

Fixed status
stable/6.18: [b194e8d182d11fbcd5a28e8a59929f39b95fabf8]

CVE-2026-139085: Bluetooth: L2CAP: fix race condition in l2cap_sock_shutdown()

stable/6.18 was fixed.

Fixed status
stable/6.18: [d087cfe0c3896c092dc88d95b6512f368dac8888]

CVE-2026-99499: s390/pci: Fix use-after-free race in zpci floating
interrupt cleanup

stable/6.18 was fixed.

Fixed status
stable/6.18: [a702ee2ee21e1ee0210707d90300ab233fda94f5]

Regards,
-- 
Masami Ichikawa
Cybertrust Japan Co., Ltd.

Email :masami.ichikawa@cybertrust.co.jp
          :masami.ichikawa@miraclelinux.com
