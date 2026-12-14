Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72053.1797242721170966293
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 02:05:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=gouravsingh@siemens.com header.s=fm2 header.b=RinRdlAy;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-1333022-202612141005173df39b4a2b00020709-befekq@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 202612141005173df39b4a2b00020709
        for <cip-dev@lists.cip-project.org>;
        Mon, 14 Dec 2026 11:05:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=gouravsingh@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=FeYXIhbFt9c5N5wwNfjWVc0wKH6k9bbD5Maqqa37ruM=;
 b=RinRdlAyBGX3Fk1DlfiOauEHXgljaGaFsaW9oNlWyOWoXTe9BLBrkvjB18ZlYlvo5So1KR
 GMnrvQkYuXuZA6kIB7HAtoLZrCOpdDXDYYesS4uwIhTNE+za/EozFQT3eeHFKeOIYj7TCcRu
 MlqBSmzghGuXK4VpIdFMsK06OJVLSUxJ+v5dS3uYnI2p0KwHtxzwiakRhqCJVo3m0GG6yeAE
 RjGPLwjpl/UVMDHnYuOxcHH1l/k+KzCI9hoAu6w421O2P0G8UkNrJZN1w9T/WKniDgD7gvu4
 XUpedc+fNdW8y93XK1x6UL+r+3letjK6sFSEj2WbvPQt7OwppcoUC5mA==;
From: Gourav Singh <gouravsingh@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	shivanand.kunijadar.v45@mail.toshiba,
	Gourav Singh <gouravsingh@siemens.com>
Subject: [isar-cip-core][PATCH v2 1/2] security-customizations: Move ClientAlive settings to ssh-hardening.conf
Date: Mon, 14 Dec 2026 15:35:03 +0530
Message-Id: <20261214100504.522254-1-gouravsingh@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1333022:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 10:05:24 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25370
Content-Type: text/plain; charset="utf-8"

ClientAliveInterval and ClientAliveCountMax are used for dead-peer
and connection-health monitoring rather than user inactivity timeout.
Move these settings to ssh-hardening.conf where other SSH hardening
options reside.

Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
---
 recipes-core/security-customizations/files/ssh-hardening.conf | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/recipes-core/security-customizations/files/ssh-hardening.conf b/recipes-core/security-customizations/files/ssh-hardening.conf
index 3699370..5e41e1b 100644
--- a/recipes-core/security-customizations/files/ssh-hardening.conf
+++ b/recipes-core/security-customizations/files/ssh-hardening.conf
@@ -8,3 +8,7 @@ MaxSessions 2
 X11Forwarding no
 AllowAgentForwarding no
 AllowTcpForwarding no
+
+# Detect dead/unresponsive SSH clients
+ClientAliveInterval 120
+ClientAliveCountMax 0
--
2.39.5

