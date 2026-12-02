Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29064.1796184824003638144
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 20:13:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=badrikesh.prusty@siemens.com header.s=fm1 header.b=I9yYESlX;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-1328765-202612020413404fb03297200002078a-hqd6jq@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 202612020413404fb03297200002078a
        for <cip-dev@lists.cip-project.org>;
        Wed, 02 Dec 2026 05:13:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=badrikesh.prusty@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=rHGKctLHtreegvaHh3kmtwZlRXb3AzHREADzppPi4LI=;
 b=I9yYESlX6NbSYCoR4ZzdHFqjxC3wKhv1aCGH/PAlJ6TIAeM/lIVXOKYxdMQHcLRv15dP6V
 Y26xsrOei7N7OAZ36eEaleLyKRAplab/1PVLU/sUlrqUhR7xo00dHzsAXV16p5DoVHmZw9L0
 uFeI+KLpOEvF2lKeo+/nUrf7EtU78SQ1JtyF0m28yfr8t7RJaqsoOEdH5FIM4kNip800Q3Iv
 Znxm+j5gCwK+8C3b/DUjKhKoCXEKfAzDJFlzusrzzmYEteZxdjAW8Ib9m657VDgpv/hLEWIG
 PhDwwHRuYarVhB/RbjkLZBTxteUq0iLkejYxEUJo+4+n4o/sHlSgBWng==;
From: Badrikesh Prusty <badrikesh.prusty@siemens.com>
To: cip-dev@lists.cip-project.org,
	jan.kiszka@siemens.com
Cc: Shivanand.Kunijadar@toshiba-tsip.com,
	quirin.gylstorff@siemens.com,
	Badrikesh Prusty <badrikesh.prusty@siemens.com>
Subject: [isar-cip-core][PATCH v2] swupdate-config: Switch default digest-provider to opensslCMS
Date: Tue,  1 Dec 2026 23:13:27 -0500
Message-ID: <20261202041327.82378-1-badrikesh.prusty@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328765:519-21489:flowmailer
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 04:13:47 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25273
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
 .../{swupdate-config_0.2.bb => swupdate-config_0.3.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename recipes-core/swupdate-config/{swupdate-config_0.2.bb => swupdate-config_0.3.bb} (93%)

diff --git a/recipes-core/swupdate-config/swupdate-config_0.2.bb b/recipes-core/swupdate-config/swupdate-config_0.3.bb
similarity index 93%
rename from recipes-core/swupdate-config/swupdate-config_0.2.bb
rename to recipes-core/swupdate-config/swupdate-config_0.3.bb
index 99e7a16..23b71a1 100644
--- a/recipes-core/swupdate-config/swupdate-config_0.2.bb
+++ b/recipes-core/swupdate-config/swupdate-config_0.3.bb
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

