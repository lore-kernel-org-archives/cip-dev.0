Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8499.1796982756542870248
 for <cip-dev@lists.cip-project.org>;
 Fri, 11 Dec 2026 01:52:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@codewreck.org header.s=2 header.b=vI9cWbZ9;
 spf=pass (domain: codewreck.org, ip: 62.210.214.84, mailfrom: asmadeus@codewreck.org)
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id 5863114C2DE;
	Fri, 11 Dec 2026 10:52:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1796982753;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tTF5YiKOoo33LLNDA4Vfcsq+JdII4b2z3ym9N7JU+w8=;
	b=vI9cWbZ9JRhrpzPEU+OPHqWrqsZnlM5eOFKQ5Y9ip1c0SI0dG50NN160rjASx75SBJUUGE
	PZOqRfIeD8jFdPM0lAxstEE0tIx8ApLJkU3dwi35szRZanUPVJrl9s2dMBLuxC2N0WT15i
	5WZ5yrkXh8eUMOLr5ek/n8a2BCI7TQi39Dlny2SWb4QyZYS5pwzThalBFt61b6YNT3YHBv
	xl52TfcZIhM2l9Uj/qDHzBFOMcFctrKWuWUPpiIzuJb4vkZeujlwUMd69ItWdmdNjLT3aJ
	5xVpy12wGwg/O0VXI/X1MycQwG5PDzB4COsOTFlxksWT67JyNDSBk7qvHoUxgg==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id 715a26c8;
	Fri, 11 Dec 2026 09:52:29 +0000 (UTC)
Date: Fri, 11 Dec 2026 18:52:14 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: claudiu beznea <claudiu.beznea@tuxon.dev>
Cc: dominique.martinet@atmark-techno.com, pavel@nabladev.com,
	jan.kiszka@siemens.com, cip-dev@lists.cip-project.org,
	Chris.Paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba,
	claudiu.beznea.uj@bp.renesas.com
Subject: Re: [cip-dev] [PATCH] net: ravb: re-add rtnl lock in resume path
 after merge
Message-ID: <axvHzjnLJ0_SFOtl@codewreck.org>
References: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
 <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
 <ea46978b-5ba9-48b4-96db-7cf4f9f8247b@tuxon.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ea46978b-5ba9-48b4-96db-7cf4f9f8247b@tuxon.dev>
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 09:52:47 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25353

claudiu beznea wrote on Fri, Dec 11, 2026 at 11:12:20AM +0200:
> On 12/10/26 03:07, Dominique Martinet via cip-dev wrote:
> > 5.10 stable commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in
> > suspend/resume path") added the rtnl lock in both suspend and resume
> > path around wol enabled code and ravb_open/close
> > 
> > OTOH cip merge 47dfbea3b237 ("Merge tag 'v5.10.276' into
> > linux-5.10.y-cip") only added the suspend path locks,
> > this adds the resume path lock.
> 
> Suspend path need to be adjusted as well. However, I see the LTS patch
> reached 5.10 CIP as commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock
> in suspend/resume path") with the adjustments to ravb_resume() as well. All
> should be good now.

No, unless 'now' would be after applying this patch (I don't see it
applied anywhere), there is a misunderstanding.

I sent this as a reply to the merge commit because the merge commit
removed the resume path (as described in the commit message of my
patch)

See for example this diff-merge, it only adds the suspend case, so this
patch adds the resume case that was dropped by the merge
----
$ git show 47dfbea3b237ba72b874c5df3219d57f89d1bd20 --diff-merges=1 drivers/net/ethernet/renesas/ravb_main.c
commit 47dfbea3b237ba72b874c5df3219d57f89d1bd20
Merge: 7b0263d93448 07cb8213d114
Author: Pavel Machek <pavel@ucw.cz>
Date:   Tue Dec 8 23:25:12 2026 +0100

    Merge tag 'v5.10.276' into linux-5.10.y-cip
    
    This is the 5.10.276 stable release

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 9698adeac65f..681e4c4a5463 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -3167,10 +3167,15 @@ static int __maybe_unused ravb_suspend(struct device *dev)
 
 	netif_device_detach(ndev);
 
-	if (priv->wol_enabled)
-		return ravb_wol_setup(ndev);
+	rtnl_lock();
+	if (priv->wol_enabled) {
+		ret = ravb_wol_setup(ndev);
+		rtnl_unlock();
+		return ret;
+	}
 
 	ret = ravb_close(ndev);
+	rtnl_unlock();
 	if (ret)
 		return ret;
-----

OTOH I don't use this driver so I don't really care, I just reviewed
this part of the merge as Pavel requested :-)

-- 
Dominique Martinet | Asmadeus
