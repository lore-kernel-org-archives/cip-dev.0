Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35904.1796217875683451803
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 05:24:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=izDr7F4K;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 00556107B90;
	Wed, 02 Dec 2026 14:24:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796217870;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=aXnr4X2OJ4CS+x4dVjdjCqlVyKOo2/JsAECYGSXctfE=;
	b=izDr7F4KM3W3DuFnmnvjUha6DW1dqIsGWznjFIsi2jmli8MLzlLN+ne91UO0QzEC5TU1+b
	xd3DHrjeoUIWEvcT8X3OQBY0p9Ub9qGytZRSjR62/jPtDJ7mCaNYMDFRhR2uxs7SFCHZZS
	wSqHwvahUwdw16P6ZfXJIWUhMpsFk5ZAR77G5r/etkoZcuAhWQ8kdPhr/WQzdQxtY5r0TG
	X1wB/XF7KLRGGMKa8HBYbN/vM6IBzm2OzH2TT4Ml/NnwqaJwG4Sa8PqTpcJkcHZxlZFtyt
	FJxTkTtif8w/CKRArjaqXDKMgKF8FHj2+9L+c5bRomil6q/aBdd8QjtH5CZp8A==
Date: Wed, 2 Dec 2026 14:24:27 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [PATCH 6.1.y-cip 00/12] Renesas: Backport audio and serial
 support
Message-ID: <axAcCwVaEdtDVs4Q@duo.ucw.cz>
References: <20261126155321.3834347-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="dtg7dbeHxqIVFfS1"
Content-Disposition: inline
In-Reply-To: <20261126155321.3834347-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 13:24:43 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25283


--dtg7dbeHxqIVFfS1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This series switches the rz-ssi driver to use cyclic DMA. Along with
> it a DMA fix was added. This fix needs to be applied after the rz-ssi is
> switched to use cyclic DMA, to avoid any regression. This series add also
> rspi suspend/resume support.

Thank you, applied.

Best regards,
								Pavel

--dtg7dbeHxqIVFfS1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxAcCwAKCRAw5/Bqldv6
8jH/AJsGkfKxXE2zTN/1XmbEMFUxNfdi1QCdFPVal3USPHdEvkx/GwSy0MujiHo=
=kyWK
-----END PGP SIGNATURE-----

--dtg7dbeHxqIVFfS1--
