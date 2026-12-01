Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20116.1796154329784693243
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 11:45:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=badrikesh.prusty@siemens.com header.s=fm1 header.b=O83MSbJR;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-1328765-202612011945261f86a5074f000207b8-csq2gk@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 202612011945261f86a5074f000207b8
        for <cip-dev@lists.cip-project.org>;
        Tue, 01 Dec 2026 20:45:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=badrikesh.prusty@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=5ujpf2x8NhXhG9ulPqJUAvyxgDc5VacrqTovGsBpPvg=;
 b=O83MSbJRASQl5U28RphNWEHP03mcJTwpLKxcm7TrpHmr1o5oBq/DXwz4hqPlcLtyTDJgTp
 pnHeOgDcpfqdlyRwj6WSb0UjtcalofQXqKpSlD08lk1vE0pxgKZ/sISHWCGTsWl2TSFMltV3
 fJ7Bze58k/ACSbQhUN5FNp9BphWCMXH98SQ34wOeSPF+0227bBMJK461H9+6E2yA+qd1lVIG
 P4VSOoBE0jttLS2i/WKnZGGGMl9AbVr8MwbOsOCH5aOtXsYlgDtsMrqTmNcHRkvslSJuFIbo
 N7vBrveKvPNxsVIphV+hVhHOIaVKr/a5WsuYMyCPlO79aeWhjcKlJiHQ==;
From: Badrikesh Prusty <badrikesh.prusty@siemens.com>
To: cip-dev@lists.cip-project.org
Cc: jan.kiszka@siemens.com,
	Shivanand.Kunijadar@toshiba-tsip.com,
	Badrikesh Prusty <badrikesh.prusty@siemens.com>
Subject: [isar-cip-core][PATCH] swupdate-config: Switch default digest-provider to opensslCMS
Date: Tue,  1 Dec 2026 14:45:00 -0500
Message-ID: <20261201194500.76232-1-badrikesh.prusty@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328765:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 19:45:38 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25267
Content-Type: text/plain; charset="utf-8"

Commit d0bfc9a3 introduced the 'digest-provider' configuration for
SWUpdate >= v2025.12 (targeting forky/sid) with a default value of
'pkcs#7mbedtls'. At the time, Debian's swupdate packaging built with
both OpenSSL and mbedTLS support enabled.

However, Debian unstable/forky dropped mbedTLS support in commit
45675c48d8e6 ("Drop mbedtls providers") [1], removing libmbedtls-dev
and CONFIG_SSL_IMPL_MBEDTLS=y from the package. Consequently, the
Debian binary now only provides OpenSSL crypto engines (opensslRSA,
opensslRSAPSS, opensslCMS) and GPG.

Because 'pkcs#7mbedtls' is no longer registered, SWUpdate fails on boot:
    [ERROR] : SWUPDATE failed [0] ERROR swupdate.c : main : 1016 : Verification provider pkcs#7mbedtls cannot be set
    swupdate.service: Main process exited, code=killed, status=11/SEGV

Leaving the variable empty causes SWUpdate to fall back to 'opensslRSA*',
which cannot parse the X.509 certificate used by isar-cip-core:
    [ERROR] : unable to load key filename .../swupdate-sign.crt

Switch the default SWUPDATE_DIGEST_PROVIDER to 'opensslCMS' to match
Debian's OpenSSL-only build and restore certificate verification.

[1] https://salsa.debian.org/debian/swupdate/-/commit/45675c48

Fixes: d0bfc9a3 ("swupdate.cfg.tmpl: Add digest-provider option for signature verification")
Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
---
 recipes-core/swupdate-config/swupdate-config_0.2.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-core/swupdate-config/swupdate-config_0.2.bb b/recipes-core/swupdate-config/swupdate-config_0.2.bb
index 99e7a16..23b71a1 100644
--- a/recipes-core/swupdate-config/swupdate-config_0.2.bb
+++ b/recipes-core/swupdate-config/swupdate-config_0.2.bb
@@ -22,7 +22,7 @@ PN .= "-${MACHINE}"
 SRC_URI = "file://swupdate.cfg.tmpl \
            file://hwrevision.tmpl"
 
-SWUPDATE_DIGEST_PROVIDER = "digest-provider = "pkcs#7mbedtls";"
+SWUPDATE_DIGEST_PROVIDER = "digest-provider = "opensslCMS";"
 SWUPDATE_DIGEST_PROVIDER:trixie = ""
 SWUPDATE_DIGEST_PROVIDER:bookworm = ""
 SWUPDATE_DIGEST_PROVIDER:bullseye = ""
-- 
2.39.5

