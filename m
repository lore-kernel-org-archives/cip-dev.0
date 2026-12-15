Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.95030.1797317537018292489
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 22:52:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=badrikesh.prusty@siemens.com header.s=fm2 header.b=epbBpqYq;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-1328765-20261215065213a16aec38c90002071c-kqnpyn@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261215065213a16aec38c90002071c
        for <cip-dev@lists.cip-project.org>;
        Tue, 15 Dec 2026 07:52:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=badrikesh.prusty@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=FCj3TwV7VTg2fHJ9Ys2/75woa2FUEVeO5IloC9VMNNc=;
 b=epbBpqYqG1lvInlBm27vhb/wKbpXcoscSMvbF0v/Yon7waLuy2r7WxRJF2jDgt9HHiP4xD
 0UhX+jW2eD3vEv3HCeP0/HxmBC4GpHaxz2woRW0sAGJERV3x0Q4JHE3VPt0v7Z1eGulmii7K
 nhasghDZvaHb7tOeIV+jYL/DZD8LEEutFKRHyaIfdvHSq36PY+9Y7wu20tzdMVWJB5NTAfJU
 iGe3blyouRqK3dfXho06jpzENbj0n/JDIRz1ryojg5JILHHYRNeZt2T3bcF8ebBYqmvFy2Qd
 KTd7x5+h52TW6G/8Ud11Y+w1eA96SbjTsqT3syR/o2eglLdkpT9dp1hg==;
From: Badrikesh Prusty <badrikesh.prusty@siemens.com>
To: jan.kiszka@siemens.com,
	cip-dev@lists.cip-project.org
Cc: quirin.gylstorff@siemens.com,
	Badrikesh Prusty <badrikesh.prusty@siemens.com>
Subject: [isar-cip-core][PATCH v2] initramfs-factory-reset: use 1M block size for wipe and show progress
Date: Tue, 15 Dec 2026 01:51:43 -0500
Message-ID: <20261215065143.660557-1-badrikesh.prusty@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328765:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 06:52:25 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25394
Content-Type: text/plain; charset="utf-8"

Commit 810ffbe5 ("initramfs-factory-reset: Wipe partition before
creating a new fs") introduced partition wiping prior to creating a new
filesystem during factory reset. However, it used a block size of 512
bytes (bs=512) directly matching the blockdev --getsz sector count and
provided no progress output during the operation.

Writing in 512-byte blocks with conv=fsync causes massive write
amplification on flash memory and millions of syscalls. On targets like
the AM62x EVM with 16 GB eMMC, zeroing takes ~15 minutes with zero
console feedback, making the board appear frozen. On larger media (such
as SSDs with hundreds of gigabytes), a 512-byte wipe can take hours.

Switch to bs=1M for dd by converting the sector count to 1 MiB units
(device_size / 2048) and add status=progress for real-time console
feedback. Any trailing sectors not 1M-aligned (device_size % 2048)
are wiped in a secondary 512-byte run using seek. This preserves 100%
physical data sanitization while reducing wipe duration by ~80% (tested
down from ~15 min to ~3 min on AM62x EVM).

Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
---
 .../files/factory-reset-script.tmpl                  | 12 ++++++++++--
 ...ok_0.4.bb => initramfs-factory-reset-hook_0.5.bb} |  0
 2 files changed, 10 insertions(+), 2 deletions(-)
 rename recipes-initramfs/initramfs-factory-reset-hook/{initramfs-factory-reset-hook_0.4.bb => initramfs-factory-reset-hook_0.5.bb} (100%)

diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
index e9c76d9..27201d4 100644
--- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
+++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
@@ -73,10 +73,18 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "factory-reset"; then
         if [ "${wipedisk}" = "true" ]; then
             log_begin_msg "Clear device $target_device"
             device_size=$(blockdev --getsz "${target_device}")
-            if ! dd if=/dev/zero of="${target_device}" bs=512 \
-                    count="${device_size}" conv=fsync; then
+            count_1m=$(( device_size / 2048 ))
+            rem_sectors=$(( device_size % 2048 ))
+            if ! dd if=/dev/zero of="${target_device}" bs=1M \
+                    count="${count_1m}" status=progress conv=fsync; then
                 log_warning_msg "Could not clear partition $target_device"
             fi
+            if [ "${rem_sectors}" -gt 0 ]; then
+                if ! dd if=/dev/zero of="${target_device}" bs=512 \
+                        seek=$(( count_1m * 2048 )) count="${rem_sectors}" conv=fsync; then
+                    log_warning_msg "Could not clear remaining sectors on $target_device"
+                fi
+            fi
             log_end_msg "Finished clearing device $target_device"
         fi
 
diff --git a/recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.4.bb b/recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.5.bb
similarity index 100%
rename from recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.4.bb
rename to recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.5.bb
-- 
2.39.5

