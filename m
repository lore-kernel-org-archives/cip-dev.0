Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3091.1796370939698325488
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 23:55:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=badrikesh.prusty@siemens.com header.s=fm1 header.b=ZORaayUq;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.225, mailfrom: fm-1328765-202612040755369ff8bb760b00020740-cplvpz@rts-flowmailer.siemens.com)
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 202612040755369ff8bb760b00020740
        for <cip-dev@lists.cip-project.org>;
        Fri, 04 Dec 2026 08:55:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=badrikesh.prusty@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=5LftYwNQwgj8k+X/PUstUqe1fCN1E2+xwmp8rNJ6+wk=;
 b=ZORaayUq/qAKZazcTE2htiDoF1OO657k8K2FV4/bi559wWsXCC2EkAonIuSoYw2MtZGV8E
 t0dlWIietFRfDPcV+iyJEUtYoZF+OIlraG3eyhfgjOhBngb0sA2dwixiGshwGOQfOhZVo/o8
 ICSurNoKjOUDuDczjV/Mbn/m6n226d1LnCFAM+IAO+EUADN946MKR9szF1cTGyr4BdwS2H+j
 SEVn4SscxrPxqNdFD8jhd2zMi+WAfGGI58f+mc8gNsaM/y2UXQ+Ey5Jd0J3O/NaQeA87331d
 g4WEhSdQ1ORZW50FTqeJemfcx3PFUmMQbRDcUM4MvaHtx3hMpqXvbcuw==;
From: Badrikesh Prusty <badrikesh.prusty@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	Badrikesh Prusty <badrikesh.prusty@siemens.com>
Subject: [PATCH] linux-cip: Update to 5.10.275-cip80, 6.1.193-cip63[-rt33], 6.12.120-cip37
Date: Fri,  4 Dec 2026 02:55:16 -0500
Message-ID: <20261204075516.175850-1-badrikesh.prusty@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328765:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 07:55:41 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25300
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
---
 ...6.1.189-cip61-rt32.bb => linux-cip-rt_6.1.193-cip63-rt33.bb} | 2 +-
 recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb             | 1 -
 recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb             | 1 +
 ...{linux-cip_5.10.272-cip79.bb => linux-cip_5.10.275-cip80.bb} | 2 +-
 .../{linux-cip_6.12.118-cip36.bb => linux-cip_6.1.193-cip63.bb} | 2 +-
 .../{linux-cip_6.1.190-cip62.bb => linux-cip_6.12.120-cip37.bb} | 2 +-
 6 files changed, 5 insertions(+), 5 deletions(-)
 rename recipes-kernel/linux/{linux-cip-rt_6.1.189-cip61-rt32.bb => linux-cip-rt_6.1.193-cip63-rt33.bb} (59%)
 delete mode 120000 recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb
 create mode 120000 recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
 rename recipes-kernel/linux/{linux-cip_5.10.272-cip79.bb => linux-cip_5.10.275-cip80.bb} (68%)
 rename recipes-kernel/linux/{linux-cip_6.12.118-cip36.bb => linux-cip_6.1.193-cip63.bb} (59%)
 rename recipes-kernel/linux/{linux-cip_6.1.190-cip62.bb => linux-cip_6.12.120-cip37.bb} (59%)

diff --git a/recipes-kernel/linux/linux-cip-rt_6.1.189-cip61-rt32.bb b/recipes-kernel/linux/linux-cip-rt_6.1.193-cip63-rt33.bb
similarity index 59%
rename from recipes-kernel/linux/linux-cip-rt_6.1.189-cip61-rt32.bb
rename to recipes-kernel/linux/linux-cip-rt_6.1.193-cip63-rt33.bb
index 8da2d14..7d80ea4 100644
--- a/recipes-kernel/linux/linux-cip-rt_6.1.189-cip61-rt32.bb
+++ b/recipes-kernel/linux/linux-cip-rt_6.1.193-cip63-rt33.bb
@@ -7,4 +7,4 @@
 
 require linux-cip-release.inc
 
-SRC_URI[sha256sum] = "805490d21893c71af2fe8dcc4e45fa5a1c53619414894072390d6b3ad9fc79b6"
+SRC_URI[sha256sum] = "0e876a9ef7af01f59b83429cd24966b640fbc9fe77682ba2a7ec515d7a563cd3"
diff --git a/recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb b/recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb
deleted file mode 120000
index fd2ee35..0000000
--- a/recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb
+++ /dev/null
@@ -1 +0,0 @@
-linux-cip_6.12.118-cip36.bb
\ No newline at end of file
diff --git a/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb b/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
new file mode 120000
index 0000000..cc6011f
--- /dev/null
+++ b/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
@@ -0,0 +1 @@
+linux-cip_6.12.120-cip37.bb
\ No newline at end of file
diff --git a/recipes-kernel/linux/linux-cip_5.10.272-cip79.bb b/recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
similarity index 68%
rename from recipes-kernel/linux/linux-cip_5.10.272-cip79.bb
rename to recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
index dad120e..f50b0c5 100644
--- a/recipes-kernel/linux/linux-cip_5.10.272-cip79.bb
+++ b/recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
@@ -11,4 +11,4 @@
 
 require linux-cip-release.inc
 
-SRC_URI[sha256sum] = "d3a621032b579b47692c9127b3e2c643d508e394c5e25f6a6a2606a6571892ca"
+SRC_URI[sha256sum] = "ff914f7cc46f1dea726c32e490c4f246ffb885dc52d94bf49c7e6eb835bb7453"
diff --git a/recipes-kernel/linux/linux-cip_6.12.118-cip36.bb b/recipes-kernel/linux/linux-cip_6.1.193-cip63.bb
similarity index 59%
rename from recipes-kernel/linux/linux-cip_6.12.118-cip36.bb
rename to recipes-kernel/linux/linux-cip_6.1.193-cip63.bb
index fe927ac..45795e3 100644
--- a/recipes-kernel/linux/linux-cip_6.12.118-cip36.bb
+++ b/recipes-kernel/linux/linux-cip_6.1.193-cip63.bb
@@ -7,4 +7,4 @@
 
 require linux-cip-release.inc
 
-SRC_URI[sha256sum] = "44f217dad9f40bf17cbcda7e5ef62940ce05f35347e036a65b90a8094c76f4bc"
+SRC_URI[sha256sum] = "0a47d209adb099db4082b73def1cda1c07267cf465c14a62f376503e2e5f1239"
diff --git a/recipes-kernel/linux/linux-cip_6.1.190-cip62.bb b/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
similarity index 59%
rename from recipes-kernel/linux/linux-cip_6.1.190-cip62.bb
rename to recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
index 831fbc0..be528a9 100644
--- a/recipes-kernel/linux/linux-cip_6.1.190-cip62.bb
+++ b/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
@@ -7,4 +7,4 @@
 
 require linux-cip-release.inc
 
-SRC_URI[sha256sum] = "404a492ac47b321f2657e1345821e9aac16bb07f8d8703ca1774f59016fa6c3c"
+SRC_URI[sha256sum] = "ccd4efa9830142f8f9d094ca610f767f39b6b7aaf790ed0565f2f09dcab3911e"
-- 
2.53.0

