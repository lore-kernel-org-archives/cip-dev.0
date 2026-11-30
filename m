Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44412.1796077157865275456
 for <cip-dev@lists.cip-project.org>;
 Mon, 30 Nov 2026 14:19:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=Gwo14Qwz;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 69E7F109608;
	Mon, 30 Nov 2026 23:19:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796077152;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=8mHdFKDDhQbVviUMi5FQPOzynKEXcWpTfo3l8JX4L9E=;
	b=Gwo14QwzLClkt0YExdQmVvW7mGubxjVAyr/K/3kAY7l1gasXf3+DBZ/n0hyD3YPwqXmnGy
	US6FII8JB0nLgcV2ebkZ8qItfsjL9XST3a7uiPQXKNkCDho7k5n5vYbYBm9ay7GR/hePD5
	LCunihYbJky/Hm1F0SqQtYRpTsyj2Y9ZzcaKjh3v32UguNQnJ9/xjZOGFaR+ZrwLMiuJFM
	UE4KgMr5tpLUfMdwVU1FxaKKSWsxP6eYTntzfiRlOXhz+3szF8eL/DHO1fzF4RhPcb5yro
	zxK08TSVWpzMRrbRWTZ4dfiYGQ/oNn4SQ1rDZQk8VMoYsGdm1hOqXcHwKb7m0g==
Date: Mon, 30 Nov 2026 23:19:09 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip 00/27] Renesas: Backport DMA fixes and
 improvements
Message-ID: <aw32XT52L_oO357R@duo.ucw.cz>
References: <20261126152204.1297798-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="3KmCFuABO2kHknl6"
Content-Disposition: inline
In-Reply-To: <20261126152204.1297798-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 22:19:20 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25247


--3KmCFuABO2kHknl6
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

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply the series if it passes testing and there are no other
comments.

Best regards,
                                                                Pavel

--3KmCFuABO2kHknl6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw32XQAKCRAw5/Bqldv6
8upJAJ4jOYVi1USmjDt5k7v654ttAbp0gQCfdVRL7VVOukeR4k3NVjbcs8c+Kb0=
=YvML
-----END PGP SIGNATURE-----

--3KmCFuABO2kHknl6--
