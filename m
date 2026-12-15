Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.95347.1797319371623440530
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 23:22:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=badrikesh.prusty@siemens.com header.s=fm2 header.b=K9m2rZjX;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1328765-20261215072248a77ce0a99b00020789-mbe6nz@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261215072248a77ce0a99b00020789
        for <cip-dev@lists.cip-project.org>;
        Tue, 15 Dec 2026 08:22:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=badrikesh.prusty@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=D9W+RzQisPighj5Ti48ZK6+wFL7I4+mjpOgUq1COtLo=;
 b=K9m2rZjXQaCuuKzTkpxFrkDs+nqtgbf1UwmpS53683YmU4HTCEFKA6zIvFHu9K1G0S0Xxs
 DDNcDnHaUiwO6x+ylMreetxf3VivHMgFbtJ4+KH7rdvAPg8RD1UcPXq/mzfmzk41liU7guhW
 +laqZjpt3OzoF6s2M3zm/q/m/awinOaIm3Tjdq36qMSBtAKbQP11sY++pD5Zx7wQgQf9YgLa
 b9IIwmLhGoUTO32IbuUe/HMw7GYhwFW2SJRbvCZ/dZFS3pwDWpfU2BM6ZG5tt/wR4SGiNwo3
 owQ6Ac5Vz/5pAbo0KfUuUrNI8BE3RWKVZdRj4kWXTv6yoxILDmQ39gXA==;
From: Badrikesh Prusty <badrikesh.prusty@siemens.com>
To: jan.kiszka@siemens.com,
	cip-dev@lists.cip-project.org
Cc: quirin.gylstorff@siemens.com,
	Badrikesh Prusty <badrikesh.prusty@siemens.com>
Subject: [isar-cip-core][PATCH v3] initramfs-factory-reset: use 1M block size for wipe and show progress
Date: Tue, 15 Dec 2026 02:22:36 -0500
Message-ID: <20261215072236.661145-1-badrikesh.prusty@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328765:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 07:22:55 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25396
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
 .../files/factory-reset-script.tmpl                    | 10 ++++++++--
 ...hook_0.4.bb => initramfs-factory-reset-hook_0.5.bb} |  0
 2 files changed, 8 insertions(+), 2 deletions(-)
 rename recipes-initramfs/initramfs-factory-reset-hook/{initramfs-factory-reset-hook_0.4.bb => initramfs-factory-reset-hook_0.5.bb} (100%)

diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
index e9c76d9..2599b48 100644
--- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
+++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
@@ -73,10 +73,16 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "factory-reset"; then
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
+            if ! dd if=/dev/zero of="${target_device}" bs=512 \
+                    seek=$(( count_1m * 2048 )) count="${rem_sectors}" conv=fsync; then
+                log_warning_msg "Could not clear remaining sectors on $target_device"
+            fi
             log_end_msg "Finished clearing device $target_device"
         fi
 
diff --git a/recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.4.bb b/recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.5.bb
similarity index 100%
rename from recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.4.bb
rename to recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.5.bb
-- 
2.39.5

