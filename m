Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.103614.1797351022382783441
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 08:10:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=ayM6fG2L;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0D0C1037AC;
	Tue, 15 Dec 2026 17:10:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797351016;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=qVF3TuKSyWmMYRJEUMID7QzXHIe2JNohmVzGXg7SHCg=;
	b=ayM6fG2LjinMQzkAeXDyzMRG1Kh4aX+853BTb4zavzijjPHI0Era6l4cXi1ChMT6WXojfk
	2XRYpseDhpTKscbWDah1ix6/hhr6Z1k90XqJsZTDgfJKabogmBXOqjvoS5j0jehduo2LXx
	+dlVfKnEXZ+nexHa3P1knJrgPPIxF37b7YxkAghZThhoc28qG/Tus4bMrkdoDAF1v/QVR/
	dKB4c3tZ5miHS3u6fRltIMl+FoqoEecm97TzVuMyUSTW94ui/lew3Gl/+3LO7Fft/q4Xxp
	9rMI6eLfrYVmyMymUJRDWgA5ArrSjGqQW2Cvuj5Q/BmO0D6+MsoFjKfemT38VQ==
Date: Tue, 15 Dec 2026 17:10:12 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Jan Kiszka <jan.kiszka@siemens.com>
Cc: Ryota Kinukawa <pojiro.jp@gmail.com>, cip-dev@lists.cip-project.org,
	Pavel Machek <pavel@nabladev.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Florian Bezdeka <florian.bezdeka@siemens.com>
Subject: Re: linux-6.12.y-cip: Missing ARM: 9483/1 (CVE-2026-90305)
Message-ID: <ayFmZKplzUI9Cvxh@duo.ucw.cz>
References: <CAALxPJ1APC3voPhFn1L0N-VWu_0gVd4CnZKRz=O2EqVDXgp79g@mail.gmail.com>
 <fe0eaa5b-0acd-4c2f-989e-2925aa39d91d@siemens.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="5VwRP8CnYKaC5P/x"
Content-Disposition: inline
In-Reply-To: <fe0eaa5b-0acd-4c2f-989e-2925aa39d91d@siemens.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 16:10:24 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25412


--5VwRP8CnYKaC5P/x
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > Thanks for backporting ARM32 PREEMPT_RT support to linux-6.12.y-cip.
> >=20
> > In v6.12.120-cip37 (89e4cf8b99ed), commit dd0482df34d4 ("ARM: 9463/1:
> > Allow to enable RT", upstream c6e61c06d606) is included, but its
> > CVE-2026-90305 fix is still missing:
> >=20
> > =A0 8a58a41100ea ("ARM: 9483/1: select HAVE_POSIX_CPU_TIMERS_TASK_WORK")
> >=20
> > Could this commit be backported to linux-6.12.y-cip?
> >=20
>=20
> Thanks for pointing out! Looks like we all missed this.
>=20
> Nobuhiro, Pavel, do you want the patch on the list, or will you just
> pull it for the next 6.12 update?

I guess I'd prefer Ryoto to submit a patch. Hopefully that will mean a
bit more testing, and a better Sign-off trail.

> > Separately, while looking at moving from patch-6.12.x-rt to plain
> > linux-6.12.y-cip with PREEMPT_RT: is there any plan to revisit
> > backporting the ktimers thread series (49a17639508c and prerequisites)
> > to 6.12 / linux-6.12.y-cip [1]? That would also be very helpful for
> > PREEMPT_RT users on 6.12.
> >=20
> > [1] https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de/
> > <https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de/>
>=20
> Thanks for proposing. Did you already look into which patches exactly
> are needed and how well they apply?
>=20
> I haven't heard voices yet that asked for it, but then I just realized
> that at least some own users I had in mind are on the Debian -rt kernel,
> and that one has the patch.

Unlike the oneliner above, the series is not trival. Good explanation
would be needed. (Is there unbounded latency in the current 6.12-cip
with PREEMPT_RT?)

Best regards,
								Pavel
--5VwRP8CnYKaC5P/x
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayFmZAAKCRAw5/Bqldv6
8hyrAJ9LXfV1VmYuo1pi7bzljCBaGbUkzwCfRbj3Fo/a0TWRb6Fvh4FoMcSO1d4=
=qIQs
-----END PGP SIGNATURE-----

--5VwRP8CnYKaC5P/x--
