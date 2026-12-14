Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.85190.1797280882151898447
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 12:41:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@codewreck.org header.s=2 header.b=D+uzGlhw;
 spf=pass (domain: codewreck.org, ip: 62.210.214.84, mailfrom: asmadeus@codewreck.org)
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id 2C60C14C2D6;
	Mon, 14 Dec 2026 21:41:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1797280879;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tB0LJ7EWCS46toFgplBpT/6Ic4d3wg5R30QoL/oa7Sg=;
	b=D+uzGlhwLAHvLGi2PHGtQ4b5mvx0zx7TU92sfaENcvkwFmacPPlw9lvbuS4ioaUNGZ1kj3
	nVPTLXDxw/jcIhfuA9vx3rKgvzPz6H50E2RiVUGmaskpl0jmlFcayJhwJAPQBzxnMTbrYs
	QQsF+NGUlDjfCWbY3nZ0p1qEG+LIXk5IhprfrD/WbzOUhV/sWGVVXfgTFAnVezaILpUybr
	gi0nlgMbvUgPEzo+oLpxUYmRJSh9eu+fQmPzY0cRPtgbSFkjjEf0E08ECBfB147l6HiAE/
	/jlo92XEBb+YszNw66WydeBggTCY9llLNNkKx4kozxqtJyjRmDAnEuk5wYwlaw==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id 01ad1e70;
	Mon, 14 Dec 2026 20:41:16 +0000 (UTC)
Date: Tue, 15 Dec 2026 05:41:01 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: Pavel Machek <pavel@nabladev.com>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, cip-dev@lists.cip-project.org,
	dominique.martinet@atmark-techno.com
Subject: Re: [PATCH 5.10.y-cip] Bluetooth: hci_serdev: Fix use-after-free in
 hci_uart_unregister_device()
Message-ID: <ayBUXSz2XIdFnjEJ@codewreck.org>
References: <20261214004823.2562572-1-asmadeus@codewreck.org>
 <ayADiXUR1lzkGR9G@duo.ucw.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayADiXUR1lzkGR9G@duo.ucw.cz>
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 20:41:27 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25391

Pavel Machek wrote on Mon, Dec 14, 2026 at 03:56:09PM +0100:
> > From: ZhaoJinming <zhaojinming@uniontech.com>
> 
> "Upstream commit xxx" mark goes here.

Ok, Greg/Sasha accept patches with the default "cherry picked from
commit xx" in trailer for stable@ but I'll move it here for cip


> > Signed-off-by: ZhaoJinming <zhaojinming@uniontech.com>
> > Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> > (cherry picked from commit 21139b3ac62ab1599d22e5b33cf571f9ea4193cf)
> > [Dominique: Fixes tag added based on the regression report below]
> > Fixes: eeca795cec6d ("Bluetooth: hci_qca: fix use-after-free in ibs debugfs files") 
> > Link: https://lore.kernel.org/r/G3Xw3NyPAgmXZsDjQH4tU2uS8QdQspfzFZ7_gCKdCbvxt2UOiN87itpBBIrEBVvbcCqNSAy5pguTtfkeVdjuQUXKO8t46Xq3bloTNrM2fqI=@a7snv.com
> > Signed-off-by: Dominique Martinet <dominique.martinet@atmark-techno.com>
> > ---
> > I'm (mostly) following regressions@lists.linux.dev so picking this up
> > while I noticed; if this overlaps with someone's duty here and causes
> > more work than it helps I'll stop but otherwise I'll be happy to
> > continue to forward obvious ones as patches; just let me know.
> 
> Did you modify the upstream patch in any way?
>
> Quick scan suggest it is identical to upstream. We don't need help
> with those, scripts will pick them up.

It's identical to upstream appart from the Fixes tag in the commit
message (which is why it's missing right now); I also checked the patch
made sense in 5.10 context and builds but that's work you'll have to do
again anyway.

It's queued in 6.1+ stable kernels though, so if scripts check these
queues I assume they'll find the patch from there?
Only time will tell but I'm doubtful this patch will get tracked by the
kernel CVEs etc as it has no Fixes upstream, and I sort of assumed it
might be missed, but if scripts check other queues it's probably fine
and we can safely drop this.

Thanks,
-- 
Dominique Martinet | Asmadeus
