Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23292.1796163730999365263
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 14:22:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=CDt1inxW;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33B23109597;
	Tue, 01 Dec 2026 23:22:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796163724;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=83SX5pXh/jNacp8DIlbpov1uX9Zx2yzNoYw1oSsnB1Y=;
	b=CDt1inxWNfPynmT3PT2gB0y92KbhZt2tgNuIQsYJiswRgSN/uiNPjAEhonUAaaxxEkwRom
	BpCB+BHeJJgBuIQX/LattWt6GuTb0f6tepuoneP6rTKvjBD+smmvKd3YcHV/oQMMpuYqyj
	dU1HS7E6Odi8Kty14Sq+V50XSNhJyVPe9wRKQvMI+bAgdk8kVndOE1gfQWbmzWm2VvxsKM
	JaS1FCbTZ6sGMrx/7u0LyQL6kFvYUm8aQ+eQjrjKYOHNcDTU9MD5UVkNqRqZwLpADY3iT8
	M1GyarSOedQg2TP3BHSargcfE05p/IQGUs1Gdd8C7d15Kj70JWWtm2jZgTcuvQ==
Date: Tue, 1 Dec 2026 23:22:00 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [PATCH 6.12.y-cip 0/8] Renesas: Backport audio and serial support
Message-ID: <aw9IiHYjYhLMIMKC@duo.ucw.cz>
References: <20261126160119.3836850-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="LrtGvFqDE4Dq2dl1"
Content-Disposition: inline
In-Reply-To: <20261126160119.3836850-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 22:22:13 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25269


--LrtGvFqDE4Dq2dl1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> This series switches the rz-ssi driver to use cyclic DMA. Along with
> it a DMA fix was added. This fix needs to be applied after the rz-ssi is
> switched to use cyclic DMA, to avoid any regression. This series add also
> rspi suspend/resume support.
>=20
> For bisectability reasons, this series needs to be applied on top of
> series https://lore.kernel.org/all/20261126155545.3834937-1-tommaso.merci=
ai.xr@bp.renesas.com/
>=20
> This is the equivalent work done for linux-5.10.y-cip kernel [1].

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply the series if it passes testing and there are no other
comments.

Best regards,
                                                                Pavel

--LrtGvFqDE4Dq2dl1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw9IiAAKCRAw5/Bqldv6
8lOeAJ4jx0j7gMM40klDRdeRrdpcfh9XNACfdL6AFswSfim6A6ow0TpYzR+Ubso=
=GYm0
-----END PGP SIGNATURE-----

--LrtGvFqDE4Dq2dl1--
