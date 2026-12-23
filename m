Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7225.1798018611641587036
 for <cip-dev@lists.cip-project.org>;
 Wed, 23 Dec 2026 01:36:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=gouravsingh@siemens.com header.s=fm2 header.b=gE5hCQ39;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-1333022-20261223093648ea8e28235200020758-1btfsl@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 20261223093648ea8e28235200020758
        for <cip-dev@lists.cip-project.org>;
        Wed, 23 Dec 2026 10:36:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=gouravsingh@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=L2SJ+JaM3m4kVqE3GWE1QYMlyMS7O0sFYeXOCLPCmwU=;
 b=gE5hCQ3924NEB9bOiMaQlLKe3RKrbRL2+LJKg3LRA3+jxHJxb4tstAq5GWBXEOv9uRMwkK
 2Gp7VBLK3p2rh3vH6ZJ/dT58J8thPuimgrsVZC3Y3jf1WHwL262yKpQkiJmPqX7HcEoXfmSp
 RdCHfjhizhiH6VfE789sgfmsfsA369t1x2xBmpO2/kfhE8RaYXZK3OqtsX0lGncGrNqr3Vfk
 F01xgQbgahWu1V0FS9fN4DWR3CaPhA+b8uJJQRm9V1tJNJVaNF4AmjtzIaRIfTuxc1wsCOJE
 65uvxf2M3aV//NPLsfmR3lC1/IX6yt2/BVmdAPgs6oMr8RFEEQhMBb4A==;
From: Gourav Singh <gouravsingh@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	Gourav Singh <gouravsingh@siemens.com>
Subject: [isar-cip-core][PATCH] linux-cip: Update to 5.10.276-cip81, 6.12.122-cip38
Date: Wed, 23 Dec 2026 15:06:28 +0530
Message-Id: <20261223093628.971147-1-gouravsingh@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1333022:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 09:36:59 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25485
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
---
 recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb             | 1 -
 recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb             | 1 +
 ...{linux-cip_5.10.275-cip80.bb => linux-cip_5.10.276-cip81.bb} | 2 +-
 ...{linux-cip_6.12.120-cip37.bb => linux-cip_6.12.122-cip38.bb} | 2 +-
 4 files changed, 3 insertions(+), 3 deletions(-)
 delete mode 120000 recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
 create mode 120000 recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb
 rename recipes-kernel/linux/{linux-cip_5.10.275-cip80.bb => linux-cip_5.10.276-cip81.bb} (68%)
 rename recipes-kernel/linux/{linux-cip_6.12.120-cip37.bb => linux-cip_6.12.122-cip38.bb} (59%)

diff --git a/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb b/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
deleted file mode 120000
index cc6011f..0000000
--- a/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
+++ /dev/null
@@ -1 +0,0 @@
-linux-cip_6.12.120-cip37.bb
\ No newline at end of file
diff --git a/recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb b/recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb
new file mode 120000
index 0000000..071b9d2
--- /dev/null
+++ b/recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb
@@ -0,0 +1 @@
+linux-cip_6.12.122-cip38.bb
\ No newline at end of file
diff --git a/recipes-kernel/linux/linux-cip_5.10.275-cip80.bb b/recipes-kernel/linux/linux-cip_5.10.276-cip81.bb
similarity index 68%
rename from recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
rename to recipes-kernel/linux/linux-cip_5.10.276-cip81.bb
index f50b0c5..e480e1f 100644
--- a/recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
+++ b/recipes-kernel/linux/linux-cip_5.10.276-cip81.bb
@@ -11,4 +11,4 @@

 require linux-cip-release.inc

-SRC_URI[sha256sum] = "ff914f7cc46f1dea726c32e490c4f246ffb885dc52d94bf49c7e6eb835bb7453"
+SRC_URI[sha256sum] = "ca0b0acbe6b363fc8bba1b2fc559cb48c8eb56bb1b1b22c288b04103ab6dbc0d"
diff --git a/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb b/recipes-kernel/linux/linux-cip_6.12.122-cip38.bb
similarity index 59%
rename from recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
rename to recipes-kernel/linux/linux-cip_6.12.122-cip38.bb
index be528a9..6907638 100644
--- a/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
+++ b/recipes-kernel/linux/linux-cip_6.12.122-cip38.bb
@@ -7,4 +7,4 @@

 require linux-cip-release.inc

-SRC_URI[sha256sum] = "ccd4efa9830142f8f9d094ca610f767f39b6b7aaf790ed0565f2f09dcab3911e"
+SRC_URI[sha256sum] = "f276af263f00f06c15d0b98c445e17352688413e3665db524671c1d99f178f01"
--
2.39.5

