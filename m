Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.134])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71324.1797239185170913461
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 01:06:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=shivanand.kunijadar.v45@mail.toshiba header.s=key2.smx header.b=tt4GeAF8;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.134, mailfrom: shivanand.kunijadar.v45@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:Cc:
	Subject:Date:Message-Id:MIME-Version:Content-Transfer-Encoding;i=
	shivanand.kunijadar.v45@mail.toshiba;s=key2.smx;t=1797239182;x=1798448782;bh=
	aMCdcQTNmMwvUOZujm1YGUu1CLtF73xZnYv1hi5OgQs=;b=tt4GeAF8li2pinOI0tywZ1GG13ZUDU
	fQwqY7mxv7JHboZ7vB+JY0LNEkF/2Z53imVdXUkUt+jMB3QruwErPmMUaHbNTyfF/PJyBzLGSIQfc
	nYzrr9FhxY6gJHfLaRwE9muzkcg5awIlWhMjz9VOcgeoIuJeGVLBrJA5umjNUf6au9gtP+ALIGXHj
	1UjQsc+FVRMvthtEblXuBvEC9zTNZMjpao23cLKkehb7REufxzAgq79/qYw/uXn+hWcCbEkjOfMkS
	pwVX8M6zSw1HkcN+4X+3xsSX7zgI1KVTI7QxvloVhasd0XKXXaNBgxqL4060AyLiP3/QzSWm9CF93
	/9yQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1800) id 6BE96LRx1716753; Mon, 14 Dec 2026 18:06:22 +0900
X-Iguazu-Qid: 2yAbSJ9ntoWT9gLD73
X-Iguazu-QSIG: v=2; s=1; t=1797239181; q=2yAbSJ9ntoWT9gLD73; m=1uTjcPIJ4/CEtwCfPn4ZpH3VNCxapKsL7oA7leztT6U=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jnvRx0Fdjz1xp1; Mon, 14 Dec 2026 18:06:20 +0900 (JST)
From: shivanand.kunijadar.v45@mail.toshiba
To: cip-dev@lists.cip-project.org, jan.kiszka@siemens.com
Cc: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>,
        kumar.dinesh.h95@mail.toshiba, kazuhiro.hayashi.f74@mail.toshiba
Subject: [isar-cip-core][PATCH] ssh-pam-remote.conf: Remove deprecated ChallengeResponseAuthentication option
Date: Mon, 14 Dec 2026 14:21:23 +0530
X-TSB-HOP2: ON
Message-Id: <20261214085123.3225184-1-shivanand.kunijadar.v45@mail.toshiba>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 14 Dec 2026 09:06:19.0045 (UTC) FILETIME=[61AD9550:01DD8BAA]
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 09:06:32 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25369
Content-Type: text/plain; charset="utf-8"

From: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>

From bookworm, ChallengeResponseAuthentication is replaced by
KbdInteractiveAuthentication in sshd config.

https://manpages.debian.org/bookworm/openssh-server/sshd_config.5.en.html#KbdInteractiveAuthentication~2

Signed-off-by: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
---
 recipes-core/security-customizations/files/ssh-pam-remote.conf | 1 -
 1 file changed, 1 deletion(-)

diff --git a/recipes-core/security-customizations/files/ssh-pam-remote.conf b/recipes-core/security-customizations/files/ssh-pam-remote.conf
index ea120b2..c2ee1f3 100644
--- a/recipes-core/security-customizations/files/ssh-pam-remote.conf
+++ b/recipes-core/security-customizations/files/ssh-pam-remote.conf
@@ -2,6 +2,5 @@
 # SPDX-License-Identifier: MIT
 #
 # Enable PAM configuration for Remote Session
-ChallengeResponseAuthentication yes
 KbdInteractiveAuthentication yes
 AuthenticationMethods keyboard-interactive
-- 
2.39.5


