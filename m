Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17808.1796149390268355258
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 10:23:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=Ff1RKiR7;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0719710D476;
	Tue, 01 Dec 2026 19:23:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796149383;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=XGrIae8LQqXw3WVMKjHyWYY+TpY5Yj+r+yqcsqBedp8=;
	b=Ff1RKiR7YmK2Kw4oRllBwdScO9F300vukzRSc3NIZ3OD3WYro0jsPfYC6qg5Qa/VRCAH8q
	V8Q022/38ptMJJfbnAzBiopJzI7Vyiw3nodASCwlACQcUuDbZQP0V8mN8wnvFQiJptjDm8
	9xmeZPV+1ReD4tIfHxNcquFZrEaDJ/NRRxQBXhwVKavRNujQaad3uufaaV4093YX6zw3EH
	PgCs7H/w0GiyFai/AWnH6fmvGkWXs4O9jZCuCKjXiTp9YefGRYbLrktTpIGkZzQ8mroSNu
	Cwhrs1l0KOBFob0f67OcJp2k7ht7ntAz39douIG4+luprafoR8diRF3xs6cl3g==
Date: Tue, 1 Dec 2026 19:23:00 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip 00/27] Renesas: Backport DMA fixes and
 improvements
Message-ID: <aw8QhGiAVBwbTpwJ@duo.ucw.cz>
References: <20261126152204.1297798-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="GWdXHn6yhkN1a9de"
Content-Disposition: inline
In-Reply-To: <20261126152204.1297798-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 18:23:17 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25266


--GWdXHn6yhkN1a9de
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> This series backports cyclic DMA, runtime PM and suspend to RAM
> along with preparatory and cleanup patches.
>=20
> I tried to limit the number of patches per series. Please let me know
> if this needs to be further improved and will consider it for the
> future sumissions.

Thank you, applied.

Best regards,
								Pavel

--GWdXHn6yhkN1a9de
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw8QhAAKCRAw5/Bqldv6
8pJUAJ4w+DVaocvQKtFMpuh6QpnHrTlu2wCgl4/UOXUGXSO1SiHcbE5pQR71sWg=
=vMX3
-----END PGP SIGNATURE-----

--GWdXHn6yhkN1a9de--
