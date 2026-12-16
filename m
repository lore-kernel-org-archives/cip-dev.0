Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2881.1797390475704727003
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 19:07:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@codewreck.org header.s=2 header.b=V77/Nl3R;
 spf=pass (domain: codewreck.org, ip: 62.210.214.84, mailfrom: asmadeus@codewreck.org)
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id 4220914C2D6;
	Wed, 16 Dec 2026 04:07:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1797390472;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KJAXMuDSQ5xCO3wpfWNAhEukliEJH/IUbXSsJc415Cg=;
	b=V77/Nl3Rbjo+ofGyKByGWPmZiUKkNWYqR/+SWL4ZR1bE3CqVujpPrCPet+LAAu4PkAzCVa
	3HHzc57i8xxP7by9i+Q8XAAJ2N5NuRkbsu9bPQqGjOpoO5oSzN/5ycj/cFMJ6Sxq7K1W07
	qGRPg8VEeXXhyzqU3pq/ly0vwqFN8WciOWJmPZWJUDqWNBwWBmAID9PW45yaVc0LhD4vsI
	gay8QQNGqbfznBAQFrkcdJxJW4KNofh+IE9aMA86GOlXYhLDetFyTPl4pzGDM5q9wl9YSA
	9mCbAyVMpu9moaBaj8AhwVZqnF/G2FYh5Gy90EdR42oP54sNIIwedPeQeAGafQ==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id be6f6d92;
	Wed, 16 Dec 2026 03:07:49 +0000 (UTC)
Date: Wed, 16 Dec 2026 12:07:34 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: christoph.steiger@siemens.com
Cc: cip-dev@lists.cip-project.org, jan.kiszka@siemens.com,
	felix.moessbauer@siemens.com, quirin.gylstorff@siemens.com
Subject: Re: [cip-dev] [RFC PATCH 2/4] kernel: add kernel SBOM series
 backported for 6.12-cip kernels
Message-ID: <ayIAdujQr6iUN6K5@codewreck.org>
References: <20261215114130.455776-1-christoph.steiger@siemens.com>
 <20261215114130.455776-3-christoph.steiger@siemens.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215114130.455776-3-christoph.steiger@siemens.com>
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 03:08:05 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25417

Hi Christoph,

thanks for this work!

I don't have time to check your cve check script right now but I asked a
coworker to check for me and will get back to you (.. which might take
until next year given my current schedule, but will get there..)

until then I also had a backport of these patches in 6.12 so I just
checked this patch frist.

We resolved the Makefile conflicts the same way, but a couple of
remarks:
- I'm not using yocto so I'm not too concerned but I'm not sure how much
sense it makes to keep the patch there instead of in our -cip trees, I
recall someone asked you to submit the patches to stable@v.k.o instead
of cip and you said Greg didn't want them, maybe in that case we could
reconsider having it in cip kernel (or ask Greg again in case he changes
his mind.. :-))
- the patches don't contain the upstream commit hash, OAwhich would
be necessary for stable/cip; I'm not sure if it is for this repo.
It's not hard to add back from commit message, but something to be aware
of.
- we probably don't need it but I also had picked up 658325c9c507
("scripts/sbom: add documentation") at the start of the series,
and you're missing c16ce856e422 ("scripts/sbom: catch ValueError from
malformed shell quoting") that came in later and we probably want to
take
- doesn't really matter either but patch 15 (Makefile: sbom: ignore
unsupported commands) indentation is incorrect (tabs should be converted
to spaces)

Christoph Steiger via cip-dev wrote on Tue, Dec 15, 2026 at 12:41:28PM +0100:
> Patch 15 was necessary since the SBOM script currently does understand
> the arch/x86/Makefile.postlink script:
> 
> ```
> Skipped parsing command /usr/bin/make -f ../arch/x86/Makefile.postlink
> vmlinux because no matching parser was found
> ```
> 
> This is not problematic for SBOM generation, and the only error that
> occurs. It fails the build though, so we simply ignore the error for
> now.

Ah, the arch/x86/Makefile.postlink was removed in 6.15 (in e6a03a666995
("x86: Get rid of Makefile.postlink")) so this probably didn't raise any
eyebrow..
mips/ppc/riscv/s390 still have one though so the sbom script probably
should be taught about it eventually, but I think it's fine to ignore
for now. I had only tried it on aarch64 so didn't notice...


Thanks!
-- 
Dominique
