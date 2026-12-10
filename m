Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11268.1796865330566296513
 for <cip-dev@lists.cip-project.org>;
 Wed, 09 Dec 2026 17:15:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@atmark-techno.com header.s=gw2_bookworm header.b=a/vzDxm3;
 dkim=fail reason="dkim: body hash did not verify" header.i=@atmark-techno.com header.s=google header.b=AvUtiWEJ;
 spf=pass (domain: atmark-techno.com, ip: 35.74.137.57, mailfrom: dominique.martinet@atmark-techno.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
	s=gw2_bookworm; t=1796864853;
	bh=Ud1yaM7mfvn3lcFp/6sa9A9MBMMt96L0MTuQjx/EIBQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=a/vzDxm382F5UjAp7oLVj7bhPkN7ulYxqkXdhFP98ukTpIBi2JoYidr5yQ5Hcz6ey
	 Zyv6HvKf4r2vom3QXqDULq4ZhBHAiRaCRSRGNd/BGSBkdcVsNNrp2J7UgosAwCwoWV
	 EAnctKxyxCh24HjRighuJuFKxGSpC2hGajfsAiz9+MS7rA+lA0Gqq0AknAzjtj1rvf
	 HS7J6S5/b4QGqwjcFYPg6SuHSJsyzWsq4owgLq/9rlC5J36vMz3GyC2lcqUIZ9ApZc
	 J5o8LOiB1MAcXlRNKfGoY4GFO6vvW7RRHBxeLA41c4lfYi8nvn4Gy9a5Eu9xNzuNG2
	 p4XDLzBpDb0Wg==
Received: from gw2.atmark-techno.com (localhost [127.0.0.1])
	by gw2.atmark-techno.com (Postfix) with ESMTP id 412DF109
	for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 10:07:33 +0900 (JST)
Authentication-Results: gw2.atmark-techno.com;
	dkim=pass (2048-bit key; unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=google header.b=AvUtiWEJ;
	dkim-atps=neutral
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by gw2.atmark-techno.com (Postfix) with ESMTPS id 3E6162D3
	for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 10:07:31 +0900 (JST)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso1245005ad.3
        for <cip-dev@lists.cip-project.org>; Wed, 09 Dec 2026 17:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=atmark-techno.com; s=google; t=1796864851; x=1797469651; darn=lists.cip-project.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6oD10PV6AWDThnoAMFoA2+lQ2AFNe+oJSqh1dZwb3Bw=;
        b=AvUtiWEJ/2V1toOs9Vxdo8lZtQrUExKxWr2pwDq5R29LMbdSbZ2PwOvzBBLkeJPE/s
         FM4jkaMWBPZBhckgtHB7K6IMXctD4UvQdVSXjIYmCp6s9l/RIM0xVAK+pGdSyG3GVNiP
         jYQl7yGCEV/Sc6HvP5z2wnMyCamYBbuDTxFqCodNPygEZ52/5Phz7+Na0jkCqHH3D32o
         I9NAfGmt6E78b6/8fJqD3w1ZvfSQG8k883RNiLObrRj2XlJgLQ7h8NNlllFpj/7QqJ7X
         LU909+0sb2qfVQPMKGBtNgDBEv8xlVUrBCaPUJC3+SvsyVNXrjGdJYR93WPgiH3VUYxU
         dCpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864851; x=1797469651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6oD10PV6AWDThnoAMFoA2+lQ2AFNe+oJSqh1dZwb3Bw=;
        b=pvBdsll9Yjw301mwj/zIsXJXc4jbSlJw44GLXxxqDHVY7VZUvt3sxjLtVROx8CGLyS
         d77ITd7cdHcoEaHKbd1Fb92M7Nr/lEvdt5J6pnw/EmG+VohQEzhGfl1wrvWMKSLsg0NF
         VmFgVGJYyeWD/8tkdpocZmXThoyW/ktqBObpHKHv+PLWsr1VTPU/oreqoeucamstiMKj
         TXDA5M1BzA3/2HWMe3OolQsfMnQN3bvoe6LZKEvYzaI1mFJ2LtjD/P7XNs30gqwJDDYP
         hDwi6DmwgopUSS/0YNP+KHhqGwSKGnA+BdjzX1dLrvkx3OmFNjRUtWXVoR92dPPy6n78
         G3Pg==
X-Forwarded-Encrypted: i=1; AL+hErEGXMWBXMN+XtjdLo5RLvv0AxPaxSOF787geybaG1pcoFQtaul9BgqR9rsxFZZ/gcaRS7DdkeZP@lists.cip-project.org
X-Gm-Message-State: AB4q+uHaDlVxs4Uoz9dkPHSveGO+qPD9YQrBrrRc5nW/U6L5BatU9Xgf
	gVfgDRoWnMtg/V5crnsH353sGPxJtN2T5PJmYtW5ONFLlggqKnsIhdPdvxDSn4qPvcWk4rrwfEr
	+CP3xN9QrTVmo6lygV4lYXiAtGLdfqkILjOypImMQ1p/XPwCkWcKGugvvIvFNVbzYL9Fm
X-Gm-Gg: AZFdTZf6pzTzaU/aT0XIjhyXQXUkxCLvOp/amQiG/D5tBsVzfmtc8MV/g0Pzal3yMSN
	cwATWe8GGqm7n9/vbeIb491d0GwlfiWBKUa4EVlmlHzFYIgpL4tJNjpRb03qi6Xr4dIp3qSD/xi
	hDAxtGyWmKiQTwOyAstV2uxqzgxB7VYaBHFTZpPa62bxduRkOy9auywKci1Q1iG9Igx3hXWCDOV
	FOMKOLgZqAzjojOZ3LIpwQV0Ab25XjgZft3oX8c3IPhit7GZgGYJVgaKMlkRHgobQCoe4VQmuhL
	DfFPquISiaetDylCwu1IkNcfUT4lnq2reGS8zJHAc2TjHA22yTcl9YpBmFNRUAHJ6S+Pueq4JRI
	UWvYvrhW5Xdyb10aAkehEAWLSLqae9xS211v648iG3SYDX5pnOttx6ii9y+aCrN6yDdFvfjEMB0
	csErMSu1xzwk3lDjwyGe9N
X-Received: by 2002:a17:902:d2c7:b0:2ef:a639:8b2e with SMTP id d9443c01a7336-2f42c5336a2mr43101385ad.33.1796864850746;
        Wed, 09 Dec 2026 17:07:30 -0800 (PST)
X-Received: by 2002:a17:902:d2c7:b0:2ef:a639:8b2e with SMTP id d9443c01a7336-2f42c5336a2mr43101145ad.33.1796864850262;
        Wed, 09 Dec 2026 17:07:30 -0800 (PST)
Received: from localhost (sodcd-04p2-40.ppp11.odn.ad.jp. [203.139.65.40])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f42c3c5cc0sm26335675ad.38.2026.12.09.17.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:07:29 -0800 (PST)
From: Dominique Martinet <dominique.martinet@atmark-techno.com>
To: pavel@nabladev.com
Cc: jan.kiszka@siemens.com,
	cip-dev@lists.cip-project.org,
	Chris.Paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba,
	claudiu.beznea.uj@bp.renesas.com,
	Dominique Martinet <dominique.martinet@atmark-techno.com>
Subject: [PATCH] net: ravb: re-add rtnl lock in resume path after merge
Date: Thu, 10 Dec 2026 10:07:27 +0900
Message-ID: <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
References: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 01:46:08 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25316
Content-Type: text/plain; charset="utf-8"

5.10 stable commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in
suspend/resume path") added the rtnl lock in both suspend and resume
path around wol enabled code and ravb_open/close

OTOH cip merge 47dfbea3b237 ("Merge tag 'v5.10.276' into
linux-5.10.y-cip") only added the suspend path locks,
this adds the resume path lock.

Signed-off-by: Dominique Martinet <dominique.martinet@atmark-techno.com>
---
Hi Pavel,

Pavel Machek via cip-dev wrote on Wed, Dec 09, 2026 at 08:42:12PM +0100:
> Note that this is start of self-maintainance. There were rejects in
> ravb_suspend/ravb_resume. I believe I solved them right, but someone
> should double-check.

I believe we should also add rtnl_lock in ravb_resume() as was done in
5.10.276 commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in
suspend/resume path")

Since the tag is already out I sent a patch, I'm not sure what's
appropriate here?
(How do you coordinate reviews for cip branches, there's no -rc?)

(I don't use this driver so this is absolutely not tested, but I did
check it builds with COMPILE_TEST=3Dy)

 drivers/net/ethernet/renesas/ravb_main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ether=
net/renesas/ravb_main.c
index 681e4c4a5463..5ba7f294d257 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -3201,18 +3201,24 @@ static int __maybe_unused ravb_resume(struct devi=
ce *dev)
 		return 0;
=20
 	/* If WoL is enabled restore the interface. */
+	rtnl_lock();
 	if (priv->wol_enabled) {
 		ret =3D ravb_wol_restore(ndev);
-		if (ret)
+		if (ret) {
+			rtnl_unlock();
 			return ret;
+		}
 	} else {
 		ret =3D pm_runtime_force_resume(dev);
-		if (ret)
+		if (ret) {
+			rtnl_unlock();
 			return ret;
+		}
 	}
=20
 	/* Reopening the interface will restore the device to the working state=
. */
 	ret =3D ravb_open(ndev);
+	rtnl_unlock();
 	if (ret < 0)
 		goto out_rpm_put;
=20
--=20
2.55.0.dirty


