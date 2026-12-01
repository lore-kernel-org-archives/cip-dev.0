Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9062.1796125543578888684
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 03:45:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=dyLGVOEB;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 72B0010E5C3;
	Tue, 01 Dec 2026 12:45:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796125537;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=O7gkC4p5Xsz21AfnPfG+xG3rHaqudvzRo7oOM2dUyWk=;
	b=dyLGVOEBJaoXS0J4A9YPBQnfftXYk3zvte47HlgW9NCv8c3U5wTzGo8vyd+0GRcPlpO4Ez
	rW5+TH4z1bg7g0XqbJDSUGah0c1RDSVuPz/pVlOI+y0e+QReJLq5pYUWrcqkm5XlxVqGNn
	2dRn3ZUqD2VdZF8c/sLgwLeSQhxKqUKvLNR5mAa4eSjGquB7ZWXE5TE//5/TBPfn92KV2f
	2Wzza56GCDdnb+9pPidNGC8Y8XniQLsWqK7X2iHOigf4UpicbHrKh3X5tT7RIRTnZA40d1
	e9Izgja0iBcmmqDmLPmZSX8fibOU/U6CsXGL3wplSX8AHhyORQw2tCmf7BiqkA==
Date: Tue, 1 Dec 2026 12:45:32 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [PATCH 6.12.y-cip 00/23] Renesas: Backport DMA fixes and
 improvements
Message-ID: <aw6zXKKcGHd5roJ_@duo.ucw.cz>
References: <20261126155545.3834937-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="Mm2u/+w71fqH0Uft"
Content-Disposition: inline
In-Reply-To: <20261126155545.3834937-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 11:45:45 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25250


--Mm2u/+w71fqH0Uft
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> This series backports cyclic DMA, runtime PM and suspend to RAM
> along with preparatory and cleanup patches into linux-6.12.y-cip.
>=20
> This is the equivalent work done for linux-5.10.y-cip kernel [1].
>=20
> [1]
> https://lore.kernel.org/cip-dev/20261126152204.1297798-1-claudiu.beznea@t=
uxon.dev/T/#t

Thank you, applied.

Best regards,
								Pavel

--Mm2u/+w71fqH0Uft
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw6zXAAKCRAw5/Bqldv6
8tv2AJ9bXbAXPNwTI7pKLgHQ5rSOIHSx7wCePJ4/EaSNdWFzR63HJoFTZ37DyK0=
=9ofr
-----END PGP SIGNATURE-----

--Mm2u/+w71fqH0Uft--
