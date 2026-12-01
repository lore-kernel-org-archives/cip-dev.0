Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23624.1796163760870518284
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 14:22:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=SibrEITS;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C952C109597;
	Tue, 01 Dec 2026 23:22:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796163755;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=hCHLtH5lKWZjfvBuQ9NV7J6lXBXTnRiWgXf/IFt9I7o=;
	b=SibrEITSlxZo0LyGR+ryQ4fuqsEzizizQ28/F0DOr+B4TY+orgetzYOBAoR5y0A9FCCTxN
	NptkcDXcBvIt+zqrthaGrdsXLS5rk8H9qIHtwfPZh9UlHvMPbI6sLV9TPoatRAryrreTKn
	Yj9MpiG4RjbT+klsrYb/tYE6K1cYEfeyMPsQCv76L+RLSwpaVa/7CsLDAe5k4S1koGZ8Nn
	NqlzEEAGjLJeu13rflEAkZ37cV7z/FiwRtqvvreJpR3XY++jB0+yp1DYdvd6fUSzkUGRzH
	NLV8v9TFL8jit4uuRxaom8b1BDb1NIIFt3KysDxholTuC4n5MYHiNmLYSjN8uQ==
Date: Tue, 1 Dec 2026 23:22:33 +0100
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
Message-ID: <aw9IqW92KoN44VZ9@duo.ucw.cz>
References: <20261126155321.3834347-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="VjXzkYAFvcGpLtQg"
Content-Disposition: inline
In-Reply-To: <20261126155321.3834347-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 22:22:42 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25270


--VjXzkYAFvcGpLtQg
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
> series https://lore.kernel.org/all/20261126154747.3832917-1-tommaso.merci=
ai.xr@bp.renesas.com/

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply the series if it passes testing and there are no other
comments.

Best regards,
                                                                Pavel

--VjXzkYAFvcGpLtQg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw9IqQAKCRAw5/Bqldv6
8qXqAKCAH38aJ2F/zspp9pLrMdksVqvK0QCgulMauVlvE5HL4ATW7ECoZdBIkA4=
=G6oG
-----END PGP SIGNATURE-----

--VjXzkYAFvcGpLtQg--
