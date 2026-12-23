Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.223.1798060342526508320
 for <cip-dev@lists.cip-project.org>;
 Wed, 23 Dec 2026 13:12:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=OfBshTq5;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2A8281120AF;
	Wed, 23 Dec 2026 22:12:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798060336;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Zcal1cpSzmNN/57zBjRCciny7VNg1OwZZnBt7wchJfw=;
	b=OfBshTq56gXAdRVlgBLtNv2d45jL4YOIot65eTUNgNunH0q3bLX0h9G06B8ClTom7QRN5P
	8NQHfaGFNpRoHzaTmhTQbN7mpNMHRpG2L4VRHBCi6fBCy7QcRiiwJR7vrOBV9z1nWTFoEc
	uM1UYMD4SFKZreVVpezKkWLNCmENSVQyACqXgS0oAJIiWDED8SCox+mTizxjpvWbNjLpKY
	PPx23ofp9HuLEgGnbAonuMfSoyn6wIuzl15nVMYty1qV1rTXatfKq3nGAxqOxgJrn6zvft
	jmoFQReYLSbjVCwcnK81hbSDvPGe6asuhv031zxzfh28O7IuFOu61RwHUvoxyQ==
Date: Wed, 23 Dec 2026 22:12:14 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [PATCH 6.12.y-cip 0/8] media: rzg2l-cru: Switch to
 v4l2_fill_pixfmt_aligned()
Message-ID: <ayw5Lgb4sHPArYTW@duo.ucw.cz>
References: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="7op5k5RLlUnrwmQH"
Content-Disposition: inline
In-Reply-To: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 21:12:32 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25491


--7op5k5RLlUnrwmQH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This series backports the conversion of the RZ/G2L CRU driver to
> v4l2_fill_pixfmt_aligned() to linux-6.12.y-cip, along with the related
> v4l2-common updates.

My comments from 6.1 apply here, too.

Best regards,
								Pavel

--7op5k5RLlUnrwmQH
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayw5LgAKCRAw5/Bqldv6
8s/7AKCbYX5c3R8MhsdiJAo+OtmpuL/V+QCgh2k7xur5fJmFnx732eMO/9UVCvg=
=MoNZ
-----END PGP SIGNATURE-----

--7op5k5RLlUnrwmQH--
