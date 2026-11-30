Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29432.1796032071906263439
 for <cip-dev@lists.cip-project.org>;
 Mon, 30 Nov 2026 01:47:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=shivanand.kunijadar.v45@mail.toshiba header.s=key2.smx header.b=A5NpK7bN;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: shivanand.kunijadar.v45@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:Cc:
	Subject:Date:Message-Id:MIME-Version:Content-Transfer-Encoding;i=
	shivanand.kunijadar.v45@mail.toshiba;s=key2.smx;t=1796032068;x=1797241668;bh=
	ns1c1Gy5Sh1VuoDoHYlx9pcdWdAbUIj/xaJGrlCeSsM=;b=A5NpK7bNBAxA0LZeV/KL4W6YURw0A5
	XWI9MH8M56y673D/+p/0CoSx3tyC2htyURkzNbJ6ZYjObTazIhr4QnpnhQMqcoilQ1oGctd+WvToq
	tqvTibCOOByW/iCuAfCRNFIPrDXay/+vv0q8jG7O0hgYd/Y+pkJgxVn8pBtpBSR+gEgj5T8Dy2xe+
	K9yQEZQJAuf1kgObM624tLgPLM7HjTIsHc+G4ezmS/D3rHIMStuaVXFHLdlHOwmclFQr7h52mtoAH
	E3mvqJjJm+p0lB0a+4wIthzn7/XSxZLVISZJCtyAclm5lB1XxMkPPkgjYX2RQhVVqCJwj25daxG5n
	KxRw==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6AU9llE52022855; Mon, 30 Nov 2026 18:47:48 +0900
X-Iguazu-Qid: 2yAbSJ9ntQmGrI2w2o
X-Iguazu-QSIG: v=2; s=1; t=1796032067; q=2yAbSJ9ntQmGrI2w2o; m=ZMHJhkVcY8bPL23QGMKIRDHmRpyy/vCtV7dJbQ4Q35Q=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jdK2C43rBz1xnZ; Mon, 30 Nov 2026 18:47:47 +0900 (JST)
From: shivanand.kunijadar.v45@mail.toshiba
To: cip-dev@lists.cip-project.org, jan.kiszka@siemens.com
Cc: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>,
        kumar.dinesh.h95@mail.toshiba, kazuhiro.hayashi.f74@mail.toshiba
Subject: [isar-cip-core][PATCH v2] factory-reset: Avoid unconditional stop_watchdog() invocation
Date: Mon, 30 Nov 2026 15:03:09 +0530
X-TSB-HOP2: ON
Message-Id: <20261130093309.1791125-1-shivanand.kunijadar.v45@mail.toshiba>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 30 Nov 2026 09:47:45.0249 (UTC) FILETIME=[D9C9B510:01DD80AF]
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 09:47:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25244
Content-Type: text/plain; charset="utf-8"

From: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>

Invoke stop_watchdog() only when start_watchdog() has been called previously.
Prevent unnecessary stop_watchdog() execution when the watchdog is inactive or
when a factory reset has not been triggered.

Signed-off-by: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
---
 .../files/factory-reset-script.tmpl                             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
index 3216dc9..e9c76d9 100644
--- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
+++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
@@ -93,6 +93,6 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "factory-reset"; then
         esac
         log_end_msg "Reset device: $target_device"
     done
+    stop_watchdog
     log_end_msg "Factory Reset"
 fi
-stop_watchdog
-- 
2.39.5


