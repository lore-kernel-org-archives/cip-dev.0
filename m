Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3626.1796240995272936524
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 11:49:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=Dg49UrpH;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BECC210F9DD;
	Wed, 02 Dec 2026 20:49:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796240989;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=i197UvcCPHDKmtiITn9EkxzQWr2VjjaqPFLvwAZc4lc=;
	b=Dg49UrpH00lNfBDaArjrOFmyfk750n6Y7op+9zzVrhKyw22WtGeqtwSm/uZdZXydCuTJ4F
	TyvCj5qujTzb2eoSWGacvRkIxY1tEJnnpKicbgNjZDCxXRRDS3o6gw4cudK/e/UXUx5waw
	W5rIIcD9a7JyCwruCWtoTm0cBH+kNBIrBvZ5bvWzmU90xbiigLyKtxZ7ZOG/d7ozVnXH9l
	2LPHdJHnDK90FdzXUH6wxOnCXLrZGbFg9IBYM9ZQ+n4jwowsuIUNolmocB8H4EemlCDCHt
	m8IWRy6eVN7NlYZqkYV1oZON+0UkPCrxFnCnohf/c4ydLxdThkDOMD8lpef5Tg==
Date: Wed, 2 Dec 2026 20:49:45 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 6.12.y-cip] arm64: dts: renesas: r9a07g044: Add DMA
 properties to serial nodes
Message-ID: <axB2WVsQSLlhK-gH@duo.ucw.cz>
References: <20261126201941.1459949-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="U8l7ihcy1pO732e6"
Content-Disposition: inline
In-Reply-To: <20261126201941.1459949-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 19:50:05 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25284


--U8l7ihcy1pO732e6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> commit d61a35b0a3e43ea91781c41e02046b7d73fb3f1e upstream.
>=20
> Add DMA properties to the serial nodes on the RZ/G2L SoC.

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply it if it passes testing and there are no other comments.

Best regards,
                                                                Pavel


--U8l7ihcy1pO732e6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxB2WQAKCRAw5/Bqldv6
8lpOAJ9Aj4W5F7UMv88dUP8gXdHSLOVBHwCfYAgi6tBiqITLccdGLahb9A1vvNc=
=3d0x
-----END PGP SIGNATURE-----

--U8l7ihcy1pO732e6--
