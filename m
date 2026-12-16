Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4371.1797398825489374741
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 21:27:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=twuz7Zs0;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: pojiro.jp@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a43c0b706so2461659eec.0
        for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 21:27:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797398825; cv=none;
        d=google.com; s=arc-20260327;
        b=VxSnp2eQnPJeaM+uUFKuftPPpEAdsX5sxjW/n5/0QBGCQWhcRP6hyc8BZ5ruWw+aXU
         2tso1VlkFugG3R2Fm3o5Uosj9v5LKMpk33iZVgo+25gM8utibK3zKof8ci5+RB+qQzFk
         yMFwACzcKPacstU7awiTQZCwZ8zwEVkNmumgnVF+U+0fa3EQ601KG2O6b+Dfb1g/Ry0y
         VKWVdY46+iVe+5OFHQTRrvqZvFaHtrbx9VZnU3mTY/NKAkJlsxgzGoUrp3OGmoS46rN+
         IkBpZLr1u6Qb53hIwdTKEbZaDiVX0Ss7JJHM3I2PqGJqwUsR3FQqSII+nRnR6sj7agFB
         ZIsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ImihcmbLiJCW+2nIjmnTvL1dO4lz6UiA+314t7UvLik=;
        fh=cTuzTwHcpqkPdqbGf7RUdHmLbqXmjX0NkLuYGRm9YkI=;
        b=QLnLlD1JGk7g0jkwsKgC35WMqqC2PmppezqvzSD2Bhrhc6xGVWzj/F+evsxYfKEnnf
         l3nitd1qRerZ9Q8DwPgdatxqZcaSWari6jJmmDjPRLQmVKh4j1kjIDqSfsHQwfg4QmZQ
         JhjVdd4mhOSd2BLNMSt1LaNpK9ftvGz8F2zjf4FXq+u0KrPPNFTEe5A8aX/amUwuzpkF
         O/Yg4OVIdrcoiRHA8GTXC43SkW7k2/odFMlYxMdwyvakO4jBHItBXFYEiT+XmBnEbFrj
         taj9w5QRCs5wSjwm3EHWHUDjI0MtCTf3cNK2btzNt46bvecnmtA1Bi9fBs3Iq7Gyyjfx
         /d2w==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398825; x=1798003625; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ImihcmbLiJCW+2nIjmnTvL1dO4lz6UiA+314t7UvLik=;
        b=twuz7Zs0eVu85sK4zGDVUEXN7mFoFpD1P6GwgEzS4w4yt7WHkUocQh0vV5T9xf55qo
         II8pNdqqF+eoaDlgudnAyID216bnJYwozwp24PDW8qWq9sFWgC+cMLelWT+zMXA78FtV
         AEqrWsrA1le2VeIdXAdQboRwcvrUqP+34u248pwcTpoWDZWuTfcDgCdGfJcju3xEEEaM
         t8VBibKerNug1r1dI8iHy6FGSPvfxRmOxh+dzUmQK6Vrdz436IOArrcy+wSCG8gD1+PX
         CGzILL6DqGdLXMgJJJaONNPG9jEPuXgS3V8ZZP0zfAgm53ybwK4RthM2RToqBnymaNvE
         Hhjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398825; x=1798003625;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImihcmbLiJCW+2nIjmnTvL1dO4lz6UiA+314t7UvLik=;
        b=q2Y/wiTAGREDTsKebOavN6pp0WtC0CidaW4rPIlO57AUnG84i0+MSiX8U3k9X+aeSm
         MUyZ4k8+HAwLHlotcmtDJWEFVGNa4MherI0B8D5TY6RU3rc5wBbt6gWDnDQTRJCBSIvn
         2Bv2HKyVhPQBBRYOJojOGGCNLsVXSXsSL9n5cZLvw2OBQ+3KytGQW2p6hp0pzQEUW1Rn
         21iDCoRWs0rAVgcPY/hICfAcg68Euk3Lh4WnHX2i9Ug9quKsM5pXJMiti56xGJqdqnQy
         A8sYd302AHiEcVkvp40e/EX9oPb6dtnWvb95LX43RTuZUSHs/U7+jN2mYtpP2S3uTYMZ
         JOlg==
X-Forwarded-Encrypted: i=1; AL+hErEnVBEVcFAO8DjoO1qSTVM2SlIEBu0B2A2KGW+e7PDoE5vBXob/vnsvLK5aFs60eGBUpurgU5Ae@lists.cip-project.org
X-Gm-Message-State: AB4q+uFFoLmQxbhoEaSD9ZZMowMKjJQKQT7rPTLYVud11vlQ/ZFp4WIc
	t7gKaYxIig2dPxMWrJY6HsPCrzvdS1jbzlmMIVcQC1DATxVrgOlDq7ZZQ1DOD/f+PJ/nyZBkDJd
	5DFgM02a4SnPH2zD7pc7Qt0qiJ9cmjA==
X-Gm-Gg: AZFdTZfDmUM7H7whWicGm0nO/M27NGHsw+tJVeCxNl34SJMyqjGk7JemB+YPztbwj+Z
	lVgM0uhKB2YXfrrg7oa1QiXHtLNPVsYOnepgzb8RW6KCUODFc+M8QCO3Rba1yQ0aqaq4Jk6t5xq
	WpR06mm4sLC8lmEtM2SlV5E2SaALIXHqeaTP/r9RKmT7Sx5RJCWSph48Qlql8GKpkoMaUm3UCMx
	eNzwLo9XLejzgluDC5vA0am63gMr9kYinCJ+n1NbM3XMx0uYEYPe7Ih/Mf0JYSrF5QId1gkVDh7
	QYbqOeJbINn2GLxcZnPGYr8PUSSsn74BN5hZxWUtlLZd1hR9TL5NO4DHE9wEjRAUpmVEOtHvWPI
	9/j6FBO8OL563zGV1m7cHdiKqeiuPRpN/YnTpWlGzeYJmyLHu04Vx1sWF3AX1w93SBqC72oR+90
	zBF6aOQ+QmBVfHQcZD1q0uO6WEqaiL20hq9dMCB3/y
X-Received: by 2002:a05:7300:fe04:b0:386:3e56:d039 with SMTP id
 5a478bee46e88-38a57603bb9mr1489976eec.9.1797398824686; Tue, 15 Dec 2026
 21:27:04 -0800 (PST)
MIME-Version: 1.0
References: <CAALxPJ1APC3voPhFn1L0N-VWu_0gVd4CnZKRz=O2EqVDXgp79g@mail.gmail.com>
 <fe0eaa5b-0acd-4c2f-989e-2925aa39d91d@siemens.com> <ayFmZKplzUI9Cvxh@duo.ucw.cz>
 <8321b638-b490-48da-9e86-a46e4eed9caa@siemens.com>
In-Reply-To: <8321b638-b490-48da-9e86-a46e4eed9caa@siemens.com>
From: Ryota Kinukawa <pojiro.jp@gmail.com>
Date: Wed, 16 Dec 2026 14:26:46 +0900
X-Gm-Features: Aa3M54rmaCJY2riVXTGhRO_tPOIBdma1-JDZE-1z51ghnNdY_PqmA2KgoDJoF5g
Message-ID: <CAALxPJ2n0RVhP7kj3hoT8LPCHb63ybRdmD-RjfyKENwCO+gSwg@mail.gmail.com>
Subject: Re: linux-6.12.y-cip: Missing ARM: 9483/1 (CVE-2026-90305)
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: Pavel Machek <pavel@nabladev.com>, cip-dev@lists.cip-project.org, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Florian Bezdeka <florian.bezdeka@siemens.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 05:27:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25418

Thanks for the replies.

For ARM: 9483/1 (CVE-2026-90305 / 8a58a41100ea):
Sure, I will prepare, test, and submit a separate [PATCH 6.12.y-cip]
backport patch for it.

For the ktimers series:
With AI-assisted analysis (patch application verified locally), I
checked the applicability against v6.12.120-cip37 (89e4cf8b99ed):

- Upstream commits (3 patches):
  1. 7a7f5065bc1d ("hrtimer: Use __raise_softirq_irqoff() to raise the soft=
irq")
  2. a02976cfce4f ("timers: Use __raise_softirq_irqoff() to raise the softi=
rq.")
  3. 49a17639508c ("softirq: Use a dedicated thread for timer wakeups
on PREEMPT_RT.")
- Applying all 3 upstream commits in order succeeds cleanly with
  git apply / patch --fuzz=3D0 (minor line offsets only; not build- or
  runtime-tested yet).
- Applying 49a17639508c alone without the first two fails with 3 hunks
  (2 in kernel/time/hrtimer.c, 1 in kernel/time/timer.c), as Sebastian
  noted earlier.
- In a quick check of mainline history and lore, I did not find any
  subsequent "Fixes: 49a17639508c" commits.
- Note that 6.12-rt (e.g. patches-6.12.121-rt26) still carries the older
  v2 patch gated on CONFIG_PREEMPT_RT (timersd), whereas mainline
  49a17639508c is v3 gated on CONFIG_IRQ_FORCED_THREADING /
  force_irqthreads() (ktimerd).

Since this analysis was AI-assisted and I do not understand the
core softirq/timer internals to properly own and defend a backport
during review, I'd like to leave the decision and submission
of the ktimers backport to the maintainers if you decide to pick it up.

Best regards,
Ryota Kinukawa


2026=E5=B9=B412=E6=9C=8816=E6=97=A5(=E6=B0=B4) 1:57 Jan Kiszka <jan.kiszka@=
siemens.com>:
>
> On 15.12.26 17:10, Pavel Machek wrote:
> > Hi!
> >
> >>> Thanks for backporting ARM32 PREEMPT_RT support to linux-6.12.y-cip.
> >>>
> >>> In v6.12.120-cip37 (89e4cf8b99ed), commit dd0482df34d4 ("ARM: 9463/1:
> >>> Allow to enable RT", upstream c6e61c06d606) is included, but its
> >>> CVE-2026-90305 fix is still missing:
> >>>
> >>>   8a58a41100ea ("ARM: 9483/1: select HAVE_POSIX_CPU_TIMERS_TASK_WORK"=
)
> >>>
> >>> Could this commit be backported to linux-6.12.y-cip?
> >>>
> >>
> >> Thanks for pointing out! Looks like we all missed this.
> >>
> >> Nobuhiro, Pavel, do you want the patch on the list, or will you just
> >> pull it for the next 6.12 update?
> >
> > I guess I'd prefer Ryoto to submit a patch. Hopefully that will mean a
> > bit more testing, and a better Sign-off trail.
> >
> >>> Separately, while looking at moving from patch-6.12.x-rt to plain
> >>> linux-6.12.y-cip with PREEMPT_RT: is there any plan to revisit
> >>> backporting the ktimers thread series (49a17639508c and prerequisites=
)
> >>> to 6.12 / linux-6.12.y-cip [1]? That would also be very helpful for
> >>> PREEMPT_RT users on 6.12.
> >>>
> >>> [1] https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de=
/
> >>> <https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de/>
> >>
> >> Thanks for proposing. Did you already look into which patches exactly
> >> are needed and how well they apply?
> >>
> >> I haven't heard voices yet that asked for it, but then I just realized
> >> that at least some own users I had in mind are on the Debian -rt kerne=
l,
> >> and that one has the patch.
> >
> > Unlike the oneliner above, the series is not trival. Good explanation
> > would be needed. (Is there unbounded latency in the current 6.12-cip
> > with PREEMPT_RT?)
>
> It's fixing a prio-inversion issue that could even deadlock (we've been
> there...).
>
> Sebastian said back then that the dependencies are only optimization,
> but we might be better off to have them all, also to stay in sync with
> 6.12-rt here.
>
> Jan
>
> --
> Siemens AG, Foundational Technologies
> Linux Expert Center
