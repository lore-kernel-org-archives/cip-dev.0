Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23310.1796163795887001191
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 14:23:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=Nls4Q//5;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1260410EBFD;
	Tue, 01 Dec 2026 23:23:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796163790;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=mJJ+3FptKxj1PGoXYHa/5NJJ2GsIPYCDCg2ULizxNZs=;
	b=Nls4Q//5ilY5KIbmYThmTYDGRS1I5lUTw4kIJ43nOW8QxnyyzSe8GX2NDp61Y5jQ31tf3+
	CVgJ2YbCoZeCLU2dVtQnN7tg41qY7kOaX3qoVA8KmMjyopnkjJIkHA/XZKZ5i9ZFX22NtU
	DIif7ublx5w2fh6u7FL7YrDr83jCiqkabjEV2Qi9zJuQCeCRuFyk1zLebv144DMx+XVHtN
	LGDfxzp+0Q6EGOKj+jzwJx/TvoPqRnGM4HDpxySbAq29gYRsxK0PGymAQ5mJgJg2G3xwd/
	X61I5P1h7uhkM12cjGBSstfkCKWB1ApwPFwC8wZBtkq4qBSDisXY8OvXYamakA==
Date: Tue, 1 Dec 2026 23:23:07 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip 00/11] Renesas: Backport audio and serial
 support
Message-ID: <aw9Iy1D081MeDS0s@duo.ucw.cz>
References: <20261126152553.1298561-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="ecz/9UIQj81El1zF"
Content-Disposition: inline
In-Reply-To: <20261126152553.1298561-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 22:23:22 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25271


--ecz/9UIQj81El1zF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> This series switches the rz-ssi driver to use cyclic DMA. Along with
> it a DMA fix was added. This fix needs to be applied after the rz-ssi is
> switched to use cyclic DMA, to avoid any regression.
>=20
> For bisectability reasons, this series needs to be applied on top of
> series https://lore.kernel.org/cip-dev/20261126152204.1297798-1-claudiu.b=
eznea@tuxon.dev/T/#t.
>=20
> I tried to limit the number of patches per series. Please let me know
> if this needs to be further improved and will consider it for the
> future sumissions.

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply the series if it passes testing and there are no other
comments.

Best regards,
                                                                Pavel

--ecz/9UIQj81El1zF
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw9IywAKCRAw5/Bqldv6
8k5fAKCzerAmUGkpIcNIXJaEgbj4gGWcNQCePZ+YjzqI3h4Q649JDKqXXu3p9U8=
=rAy+
-----END PGP SIGNATURE-----

--ecz/9UIQj81El1zF--
