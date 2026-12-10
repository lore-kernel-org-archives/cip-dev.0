Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20105.1796907509322905320
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 04:58:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=gouravsingh@siemens.com header.s=fm1 header.b=LzzwpsHa;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1333022-20261210125826512754e96400020788-wmka_c@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261210125826512754e96400020788
        for <cip-dev@lists.cip-project.org>;
        Thu, 10 Dec 2026 13:58:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=gouravsingh@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=tPQXax6op5LtHmFBgpD0JprzjUjfoiFEb86T6MoA4gQ=;
 b=LzzwpsHa0hbX3r6Ipf0SR7GycDZw0UlGR8JTXfpiQJJYDHGfwOQIvnzVap44pFnaO16TPH
 zn8rnRJ6P0fNeZYMQJad4zlJwQSESwQUsk775MjbuKPbu0u5r9VfU9NkbsGCD4/5s81x49Rb
 Abt/qO6ZENKloupAXdg/AAWMv0lwfPnLOhOsrIVX/+nhvn+fkKm1YxTTxc/O8zAfmTwOCX6D
 ihcs4ISdd80ADp1kX+mhrT5jj6FBPIjWUEMUEHXiTGIrYYDVDELRaSuvM8+JOO36Oc1J+wzx
 HWSYJVAPA6BRsDszpQrySXtNfK5WIvNvW7T6ffrXCuXoL5yP6I3J2FzA==;
From: Gourav Singh <gouravsingh@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	Gourav Singh <gouravsingh@siemens.com>
Subject: [isar-cip-core][RFC][PATCH] security-customizations: Fix CR 2.6 remote session idle termination
Date: Thu, 10 Dec 2026 18:28:07 +0530
Message-Id: <20261210125807.350053-1-gouravsingh@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1333022:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 12:58:33 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25320
Content-Type: text/plain; charset="utf-8"

OpenSSH ClientAlive probes detect unresponsive network peers rather than
idle users at the terminal prompt [1]. Consequently, the existing
ClientAlive configuration fails to terminate idle SSH sessions when the
client host remains connected, leaving IEC 62443-4-2 CR 2.6 unsatisfied.

Fix this by replacing the sshd ClientAlive configuration with an
/etc/profile.d/ script that sets and exports a readonly TMOUT for
interactive SSH sessions. This aligns with the CIP security test
suite expectations [2].

[1] https://bugzilla.mindrot.org/show_bug.cgi?id=2627#c4
[2] https://gitlab.com/cip-project/cip-testing/cip-security-tests/-/commit/13a574222450323951c4ead8b02bc8f3d4b231f4

Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
---
 .../files/ssh-remote-session-term.conf                |  8 --------
 .../files/ssh-remote-session-term.sh                  | 11 +++++++++++
 .../security-customizations.bb                        |  6 +++---
 3 files changed, 14 insertions(+), 11 deletions(-)
 delete mode 100644 recipes-core/security-customizations/files/ssh-remote-session-term.conf
 create mode 100644 recipes-core/security-customizations/files/ssh-remote-session-term.sh

diff --git a/recipes-core/security-customizations/files/ssh-remote-session-term.conf b/recipes-core/security-customizations/files/ssh-remote-session-term.conf
deleted file mode 100644
index 171ea9b..0000000
--- a/recipes-core/security-customizations/files/ssh-remote-session-term.conf
+++ /dev/null
@@ -1,8 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-# CR2.6: Remote session termination
-# Terminate remote session after inactive time period
-
-ClientAliveInterval 120
-ClientAliveCountMax 0
diff --git a/recipes-core/security-customizations/files/ssh-remote-session-term.sh b/recipes-core/security-customizations/files/ssh-remote-session-term.sh
new file mode 100644
index 0000000..566f237
--- /dev/null
+++ b/recipes-core/security-customizations/files/ssh-remote-session-term.sh
@@ -0,0 +1,11 @@
+#
+# SPDX-License-Identifier: MIT
+#
+# CR2.6: Remote session termination
+# Terminate idle interactive SSH sessions after inactive period.
+
+if [ -n "${BASH_VERSION:-}" ] && [ -n "${SSH_TTY:-}" ]; then
+    TMOUT="${TMOUT:-300}"
+    readonly TMOUT
+    export TMOUT
+fi
diff --git a/recipes-core/security-customizations/security-customizations.bb b/recipes-core/security-customizations/security-customizations.bb
index e5855a4..68c06a4 100644
--- a/recipes-core/security-customizations/security-customizations.bb
+++ b/recipes-core/security-customizations/security-customizations.bb
@@ -16,7 +16,7 @@ MAINTAINER = "cip-dev <cip-dev@lists.cip-project.org>"
 DESCRIPTION = "CIP Security configuration for IEC62443-4-2 evaluation"

 SRC_URI = "file://postinst \
-           file://ssh-remote-session-term.conf \
+           file://ssh-remote-session-term.sh \
            file://ssh-pam-remote.conf \
            file://ssh-hardening.conf"

@@ -31,9 +31,9 @@ DEBIAN_DEPENDS:append = ", libpam-passwdqc | libpam-cracklib"
 # Append systemd PAM package to limit concurrent sessions in Debian trixie
 DEBIAN_DEPENDS:append:trixie = ", libpam-systemd"

-do_install[cleandirs] += "${D}/etc/ssh/sshd_config.d/"
+do_install[cleandirs] += "${D}/etc/ssh/sshd_config.d/ ${D}/etc/profile.d/"
 do_install () {
-    install -m 600 ${WORKDIR}/ssh-remote-session-term.conf ${D}/etc/ssh/sshd_config.d/
+    install -m 644 ${WORKDIR}/ssh-remote-session-term.sh ${D}/etc/profile.d/
     install -m 600 ${WORKDIR}/ssh-pam-remote.conf ${D}/etc/ssh/sshd_config.d/
     install -m 600 ${WORKDIR}/ssh-hardening.conf ${D}/etc/ssh/sshd_config.d/
 }
--
2.39.5

