Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5878.1798011195697637020
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 23:33:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=sari.sercan@siemens.com header.s=fm2 header.b=f+HXVuPk;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-1334722-202612230733120370dd33180002071c-qcmktt@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 202612230733120370dd33180002071c
        for <cip-dev@lists.cip-project.org>;
        Wed, 23 Dec 2026 08:33:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=sari.sercan@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=NJ+4viGbeCkgMGS+Nuy4yVOAwZzOIOBNZebfTpywqgY=;
 b=f+HXVuPkjwDkQmFy3GyHPuIDikWjSbBATGk7iPS+InaFVmfLWc4K7tgiB9+q/a9yfeU6n3
 MWJ3RxgIUOW4CzmKlisZVR2CabEG1NVh8gjWqzqMFYj2BCfS4SIFTp+LqNb1w8qQrm3CCJHi
 AyNHKBp+8HdjpbCz2wGlqwZkU5I4gnuGLA9SetNSbEuPGWIfPmBuc15Dd/MPMT3PV1HRl9j8
 uAN9ciZn0H8SqqhLANYn2FEywcu5E/rIiToWd7N6/SVDMhwqhE/Yelpp/sOOog/K/vCK0q0S
 UPr1zR14jo71BKmtQTNIulUxuZmeVsrHZdsg1cbXD6GRjPEyhYzhfnVg==;
From: Sercan Sari <sari.sercan@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	Sercan Sari <sari.sercan@siemens.com>
Subject: [isar-cip-core][PATCH v3] initramfs-crypt-hook: emit TPM DA lockout metric
Date: Wed, 23 Dec 2026 08:33:09 +0100
Message-Id: <20261223073309.3266720-1-sari.sercan@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1334722:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 07:33:22 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25483
Content-Type: text/plain; charset="utf-8"

The TPM dictionary-attack (DA) lockout counter increments on unclean
shutdowns and failed unlock attempts, and eventually locks the TPM.
Its trajectory cannot be observed from the running system without
querying the TPM again.

After each unlock attempt, when the lockout counter is non-zero, emit
the DA counters (lockoutCounter, maxAuthFail, lockoutInterval,
inLockout) as a single 'tpm-da:' key=value line to /dev/kmsg, so a
rootfs service can track them via journald without touching the TPM.
The metric is emitted on both the success and the failure path, so a
lockout is still reported before the hook panics.

Signed-off-by: Sercan Sari <sari.sercan@siemens.com>
---
Changes since v2:
- Bump the initramfs-crypt-hook recipe version.
- Unroll the one-line case statements in tpm2_report_da_metric.

 .../files/encrypt_partition.clevis.script     |  2 ++
 .../files/encrypt_partition.systemd.script    |  2 ++
 .../initramfs-crypt-hook/files/tpm2_functions | 27 +++++++++++++++++++
 .../files/tpm2_functions.buster               |  5 ++++
 ...k_0.12.bb => initramfs-crypt-hook_0.13.bb} |  0
 5 files changed, 36 insertions(+)
 rename recipes-initramfs/initramfs-crypt-hook/{initramfs-crypt-hook_0.12.bb => initramfs-crypt-hook_0.13.bb} (100%)

diff --git a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
index ceeacd1..e473dfb 100644
--- a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
+++ b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
@@ -16,8 +16,10 @@ open_tpm2_partition() {
 	tpm_device="$3"
 	if ! TPM2TOOLS_TCTI="device:$tpm_device" usr/bin/clevis luks unlock -n "$crypt_mount_name" \
 		 -d "$partition_device"; then
+		tpm2_report_da_metric
 		panic "Can't decrypt '$partition_device' !"
 	fi
+	tpm2_report_da_metric
 }
 
 enroll_tpm2_token() {
diff --git a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
index 94346a8..40eeb4d 100644
--- a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
+++ b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
@@ -15,8 +15,10 @@ open_tpm2_partition() {
 	tpm_device="$3"
 	if ! /usr/lib/systemd/systemd-cryptsetup attach "$crypt_mount_name" \
 		 "$partition_device" - tpm2-device="$tpm_device"; then
+		tpm2_report_da_metric
 		panic "Can't decrypt '$partition_device' !"
 	fi
+	tpm2_report_da_metric
 }
 
 enroll_tpm2_token() {
diff --git a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
index 1c6bbff..05cc53a 100644
--- a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
+++ b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
@@ -65,3 +65,30 @@ tpm2_key_get() {
 tpm2_key_del() {
 	tpm2_evictcontrol -C o -c "$TPM2_HANDLE"
 }
+
+# Extract a TPM2_PT_<name> property value from the capability dump in $2
+tpm2_da_prop() {
+	echo "$2" | awk -v k="TPM2_PT_$1:" '
+		$1 == k { if (NF > 1) { print $NF; exit } f = 1; next }
+		f && /0x/ { print $NF; exit }'
+}
+
+# Emit the DA counters to the kernel log when the lockout counter is non-zero, once per TPM device.
+tpm2_report_da_metric() {
+	case " $tpm2_da_reported " in
+	*" $tpm_device "*)
+		return ;;
+	esac
+	da="$(tpm2_getcap -T "device:${tpm_device}" properties-variable 2>/dev/null)"
+	da_counter="$(tpm2_da_prop LOCKOUT_COUNTER "$da")"
+	case "$da_counter" in
+	""|0x0|0)
+		return ;;
+	esac
+	tpm2_da_reported="$tpm2_da_reported $tpm_device"
+	da_maxfail="$(tpm2_da_prop MAX_AUTH_FAIL "$da")"
+	da_interval="$(tpm2_da_prop LOCKOUT_INTERVAL "$da")"
+	da_inlockout="$(echo "$da" | sed -n 's/.*inLockout:[[:space:]]*\([0-9]\).*/\1/p')"
+	echo "tpm-da: counter=${da_counter} maxfail=${da_maxfail:-?} interval=${da_interval:-?} inlockout=${da_inlockout:-?}" \
+		> /dev/kmsg 2>/dev/null || true
+}
diff --git a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
index 453ba97..09338ef 100644
--- a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
+++ b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
@@ -22,3 +22,8 @@ tpm2_key_get() {
 
 tpm2_key_del() {
 }
+
+# tpm2_getcap is not in the buster initramfs, so no DA metric is emitted.
+tpm2_report_da_metric() {
+	:
+}
diff --git a/recipes-initramfs/initramfs-crypt-hook/initramfs-crypt-hook_0.12.bb b/recipes-initramfs/initramfs-crypt-hook/initramfs-crypt-hook_0.13.bb
similarity index 100%
rename from recipes-initramfs/initramfs-crypt-hook/initramfs-crypt-hook_0.12.bb
rename to recipes-initramfs/initramfs-crypt-hook/initramfs-crypt-hook_0.13.bb
-- 
2.39.5

