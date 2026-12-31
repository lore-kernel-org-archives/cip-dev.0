Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37454.1798731915066985455
 for <cip-dev@lists.cip-project.org>;
 Thu, 31 Dec 2026 07:45:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=hW9Zr/SQ;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 77F2C10E234;
	Thu, 31 Dec 2026 16:45:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798731909;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=iq6mTNbFFk5RpcBfQVmER4SVWOCteer3uFfOqVbY6EQ=;
	b=hW9Zr/SQkPN5hhf9Dy8JuRY9cLVb2s5vSNlOuttFy9jZLcxDOVEzvAPuFBpM8q3YHB7PmB
	pvV8aCfsRBTqoywrfUgNLPWCD92wPHHQfWeCv83zcAm9pQhFkMuTkbmTwUFe7TzWIGckas
	qyAbmKyFqtAhdS0/l3cmzRZIE91Hg6nrxFryum6YUsIT+xneDwDP7gPkWpB5ywtbIeL/Sb
	W+yGkHS28bssXPFp047OMlwCBW1v7QRa3eOLcxDvcT3IlShrnIz2IC/nnWFkWfAFeJpT8G
	PXAOj0oGKwTNTo6PSZipzcE28eHuWux+8Qc0F+XKSt2Hk5jM+JY/P99W5lkHwQ==
Date: Thu, 31 Dec 2026 16:45:07 +0100
From: Pavel Machek <pavel@nabladev.com>
To: pavel@nabladev.com
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [cip-dev] [PATCH 6.12.y-cip 0/8] media: rzg2l-cru: Switch to
 v4l2_fill_pixfmt_aligned()
Message-ID: <azZ4g9gCDwWOVvcZ@duo.ucw.cz>
References: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
 <18F3FE5B04147F8E.1579467@lists.cip-project.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="xSsfhF0Utkt2FVeT"
Content-Disposition: inline
In-Reply-To: <18F3FE5B04147F8E.1579467@lists.cip-project.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 31 Dec 2026 15:45:22 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25501


--xSsfhF0Utkt2FVeT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > This series backports the conversion of the RZ/G2L CRU driver to
> > v4l2_fill_pixfmt_aligned() to linux-6.12.y-cip, along with the related
> > v4l2-common updates.
>=20
> My comments from 6.1 apply here, too.

After additional explanation, it seems this fixes some corner cases
with unaligned row sizes; I'll likely apply the series if it passes
testing and there are no other comments.

Best regards,
								Pavel

--xSsfhF0Utkt2FVeT
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCazZ4gwAKCRAw5/Bqldv6
8l7KAJ9tUdo4dIn1YiUzB5UUm7JHA8qU9QCgxMv7rW1TssFDPf+sSDyGG7vKqVM=
=m2Bb
-----END PGP SIGNATURE-----

--xSsfhF0Utkt2FVeT--
