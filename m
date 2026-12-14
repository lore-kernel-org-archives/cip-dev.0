Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72093.1797242934173598483
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 02:08:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=badrikesh.prusty@siemens.com header.s=fm2 header.b=Sj3o6o9A;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-1328765-20261214100852dfea703ceb00020747-5dy2ae@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 20261214100852dfea703ceb00020747
        for <cip-dev@lists.cip-project.org>;
        Mon, 14 Dec 2026 11:08:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=badrikesh.prusty@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=ugJxBT2Zn1f3+8VYINLBbJXqxGsbwaekmzc3HbWzWY0=;
 b=Sj3o6o9AEuaTAzkkUc1IbP2kfx1freOlqheVItLJHmwoKp7lqsHNu/2v13Fj+QFc5VF0G4
 qpB3O3o6KVafjXaKld9ySy9MB4gDLYhPNQNZdV5OOS0A6iAZAM+H/cJdE+GPmPzhDVcU9r9m
 RGt6sCdI5jZZm4Ypua6ZBIc/z4IAg1KtN9Vv4C70Kk4iOt4i/3R4ckxfkpGIu3QEnX25mSbi
 zoD/v3926AA9KYgr7L5RAJhic3bVwdYEvj6oIm133atIIF1IBOt5fhi1wi9XvgGNeDRaMyHn
 KhfdH2f+qe/qCgUodTvx6D3qvCcbpbn/6TZRzJK4UcWGYILK9/kbKOGA==;
From: Badrikesh Prusty <badrikesh.prusty@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	quirin.gylstorff@siemens.com,
	Badrikesh Prusty <badrikesh.prusty@siemens.com>
Subject: [isar-cip-core][PATCH] initramfs-factory-reset: use 1M block size for wipe and show progress
Date: Mon, 14 Dec 2026 05:08:29 -0500
Message-ID: <20261214100829.624620-1-badrikesh.prusty@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328765:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 10:09:03 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25372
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
feedback. This preserves 100% physical data sanitization while reducing
wipe duration by ~80% (tested down from 15 min to 3 min on AM62x EVM)
and ensures users have visibility on long wipes on large storage.

Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
---
 .../files/factory-reset-script.tmpl                          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
index e9c76d9..93c3593 100644
--- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
+++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
@@ -73,8 +73,9 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "factory-reset"; then
         if [ "${wipedisk}" = "true" ]; then
             log_begin_msg "Clear device $target_device"
             device_size=$(blockdev --getsz "${target_device}")
-            if ! dd if=/dev/zero of="${target_device}" bs=512 \
-                    count="${device_size}" conv=fsync; then
+            count_1m=$(( device_size / 2048 ))
+            if ! dd if=/dev/zero of="${target_device}" bs=1M \
+                    count="${count_1m}" status=progress conv=fsync; then
                 log_warning_msg "Could not clear partition $target_device"
             fi
             log_end_msg "Finished clearing device $target_device"
-- 
2.39.5

