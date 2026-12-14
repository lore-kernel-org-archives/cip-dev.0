Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.82535.1797273889294746907
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 10:44:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=gouravsingh@siemens.com header.s=fm2 header.b=crAyxNPb;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.228, mailfrom: fm-1333022-20261214184446c16eef6019000207a2-zzyxc8@rts-flowmailer.siemens.com)
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 20261214184446c16eef6019000207a2
        for <cip-dev@lists.cip-project.org>;
        Mon, 14 Dec 2026 19:44:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=gouravsingh@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=qTB+sflIhf8cMxIeXZfdsMmPscnTasO2CmxFHh51UwA=;
 b=crAyxNPbWjtx7/tglJkC8Rzzjw8GrC5XNocOs8DwRLJMK0eYyIBvViSahVwe8bF6tbC11t
 0YxqhmdxmrlOg+X7WE1Ddmi/xhLyWbWQnrWCOfUL4bAfyRwkvorVj3ts9XJwDbYka5ZG9pic
 /prsi7aVIvmnWzArkuNph91lKcB4qWLv0CqdPAojxW/zJvdr3ckA1MbrVP69IdRIdUD4jHBf
 k49Aa6RRgqHNGVcHkKjC3Ym5AgCEA2VSeLEhWM00YN52IViJePUcl01KTMH9R2khornQEXQe
 zlFXUP4vwkMdDozoHJWIPnXIkA/r4iH1fps/KMidmw+h2obTg0DIHSAw==;
From: Gourav Singh <gouravsingh@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	shivanand.kunijadar.v45@mail.toshiba,
	Gourav Singh <gouravsingh@siemens.com>
Subject: [isar-cip-core][PATCH v3] security-customizations: Use ChannelTimeout for remote session termination
Date: Tue, 15 Dec 2026 00:14:31 +0530
Message-Id: <20261214184431.541185-1-gouravsingh@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1333022:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 18:44:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25389
Content-Type: text/plain; charset="utf-8"

IEC 62443-4-2 CR 2.6 requires terminating remote sessions after a
defined period of inactivity.

ClientAliveInterval and ClientAliveCountMax only detect unresponsive
peers via protocol keepalives. Since client software automatically
responds to these probes, inactive user sessions remain open
indefinitely.

Move the ClientAlive settings to ssh-hardening.conf to retain dead-peer
detection alongside other SSH hardening options.

In ssh-remote-session-term.conf, use the native ChannelTimeout directive
(supported in OpenSSH >= 9.2) to terminate inactive sessions directly at
the SSH channel layer to satisfy CR 2.6.

Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
---
 .../security-customizations/files/ssh-hardening.conf         | 4 ++++
 .../files/ssh-remote-session-term.conf                       | 5 ++---
 2 files changed, 6 insertions(+), 3 deletions(-)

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
diff --git a/recipes-core/security-customizations/files/ssh-remote-session-term.conf b/recipes-core/security-customizations/files/ssh-remote-session-term.conf
index 171ea9b..96bdd41 100644
--- a/recipes-core/security-customizations/files/ssh-remote-session-term.conf
+++ b/recipes-core/security-customizations/files/ssh-remote-session-term.conf
@@ -2,7 +2,6 @@
 # SPDX-License-Identifier: MIT
 #
 # CR2.6: Remote session termination
-# Terminate remote session after inactive time period
+# Terminate inactive remote interactive SSH sessions after 5 minutes (300 seconds)

-ClientAliveInterval 120
-ClientAliveCountMax 0
+ChannelTimeout session:*=300
--
2.39.5

