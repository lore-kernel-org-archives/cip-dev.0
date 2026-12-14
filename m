Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71974.1797242723023530192
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 02:05:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=gouravsingh@siemens.com header.s=fm2 header.b=CLFSlIo9;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-1333022-20261214100521d61c09d21a0002075c-0s2o7i@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261214100521d61c09d21a0002075c
        for <cip-dev@lists.cip-project.org>;
        Mon, 14 Dec 2026 11:05:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=gouravsingh@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=24/wDiXLe6lr8Lu5h7sQC3AJm3Z4HvDIHQwDBsoALMI=;
 b=CLFSlIo9JissBaBcbaEGbnIMczkfyt6WkaC42HBNVuDkLPFeeuTJoXBzuZD1X0+bVySQxJ
 nUF/H7vKwgiIfSGvvq8DBGsF7QgTHsj4SsUK0R3wMbJugEUNb1dIf7oqvZT+jTT5Rn+riu1t
 autMkA9LdUCS5nN7Ju2sYO9ILtRsu5GwRqWh97yrtDfJre7Fs5uzDRC7sfJRDKONoBZPbJT/
 /ERKq7Z1jOw/nIuD2DXKxYAIjzCYQl7nRDaD7DhRix4+bwU/wJlDxlWj9IczfV7H1nTGzWYA
 qieUxuQk3QYD0RriTcYD8KAtVUYxAWdxkXY+LORlbp+gb3pLgwvfFCeg==;
From: Gourav Singh <gouravsingh@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	shivanand.kunijadar.v45@mail.toshiba,
	Gourav Singh <gouravsingh@siemens.com>
Subject: [isar-cip-core][PATCH v2 2/2] security-customizations: Use ChannelTimeout for remote session termination
Date: Mon, 14 Dec 2026 15:35:04 +0530
Message-Id: <20261214100504.522254-2-gouravsingh@siemens.com>
In-Reply-To: <20261214100504.522254-1-gouravsingh@siemens.com>
References: <20261214100504.522254-1-gouravsingh@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1333022:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 10:05:33 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25371
Content-Type: text/plain; charset="utf-8"

ClientAliveInterval/CountMax only detect unresponsive peers via protocol
keepalives. Since client software automatically responds to these probes,
idle user sessions remain open indefinitely.

Use the native ChannelTimeout directive (supported in OpenSSH >= 9.2) to
terminate inactive remote sessions directly at the SSH channel layer in
order to satisfy IEC 62443-4-2 CR 2.6.

Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
---
 .../files/ssh-remote-session-term.conf                       | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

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

