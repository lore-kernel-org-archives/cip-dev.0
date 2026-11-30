Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44404.1796077121862864485
 for <cip-dev@lists.cip-project.org>;
 Mon, 30 Nov 2026 14:18:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=JpCIIlRz;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 20405107714;
	Mon, 30 Nov 2026 23:18:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796077116;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=gTbGyTKWxNX5rJBRWKwkul0VbgShyQM6DsX6fkuTLMY=;
	b=JpCIIlRzPaMJmFPFnEA/bUtJWGxywf4SZh4RCV6sTlUkjkgBCazyppihCOnXXYTAD7xgnK
	cnL+6zFeL2L46z/g6cHIjMf8rUHfJSHC/1/RwWYe7msnWLd7Ez4xQidAf9pFgx9W7KEpmm
	2APPwXryO0xUig4bBR2UluV6S0oKzxRviUkuLMlCu9iAFCK4tOwkgLIKWczZuLsE3ozb0c
	C1jwfMWF2fPGCiI475vNMiZVkbjApBK9TRMfdCakz8xtnHhXnzLPsFfuCGf192l53lHvi4
	NPWGq9HnNdjRvOSSbH6ZhqK/K8YQb5sMpNquqFaY/IYFWtGRnIMLvIqr3nEmew==
Date: Mon, 30 Nov 2026 23:18:34 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [PATCH 6.1.y-cip 00/27] Renesas: Backport DMA fixes and
 improvements
Message-ID: <aw32OsvwPlGbr8YM@duo.ucw.cz>
References: <20261126154747.3832917-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="PdIaA+zMtaR2s50H"
Content-Disposition: inline
In-Reply-To: <20261126154747.3832917-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 22:18:50 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25246


--PdIaA+zMtaR2s50H
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> This series backports cyclic DMA, runtime PM and suspend to RAM
> along with preparatory and cleanup patches into linux-6.1.y-cip.
>=20
> This is the equivalent work done for linux-5.10.y-cip kernel [1].
>=20
> [1]
> https://lore.kernel.org/cip-dev/20261126152204.1297798-1-claudiu.beznea@t=
uxon.dev/T/#t

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply the series if it passes testing and there are no other
comments.

Best regards,
                                                                Pavel

--PdIaA+zMtaR2s50H
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw32OgAKCRAw5/Bqldv6
8iuiAJ4wvEkIq+UsJFyTlcjA8I0CM5laQQCeKAeqOhHTx6OzdleFnnXZvgqL3j8=
=ibTA
-----END PGP SIGNATURE-----

--PdIaA+zMtaR2s50H--
