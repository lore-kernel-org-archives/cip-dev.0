Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35863.1796217788251076074
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 05:23:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=bzw5uc81;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 54B8110E7FA;
	Wed, 02 Dec 2026 14:23:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796217782;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=zBS3W8C3TbMA+FJ4qUJUSJC371QXvaSSKkG6iHfnHaw=;
	b=bzw5uc81tI3SABFtjeY7b5q3tSzX6Xe+kJ8sWVr9WTHo0BpdH/mI9/pe3qIsy/0U8inBgB
	ucVJp0UZmBrfQyweD4AUymqpPiTa01oDcdPR7YqxRYumv1Wo+jxbJro0gdPqm1A22XZPiP
	dXImWJmQQO32R2qjXO0yhWew9rTlDwHbhAf9XmLdz0/Nakj00wZB7tKHVy67R6qIzTghvu
	V10AdodCL9UXzpNz2kAIm5Meg4eV4AAyQ7Z1yZNMmwQOh97Bts90A//RJZVVe8pGKnw1m8
	QYEjt+T7WNpusyRArtXuGuYvK8viqsAq3tx3y+VPhv/XHFlQ4kXacsi2VAmgEw==
Date: Wed, 2 Dec 2026 14:23:01 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip 00/11] Renesas: Backport audio and serial
 support
Message-ID: <axAbtSrUzjq4XDwK@duo.ucw.cz>
References: <20261126152553.1298561-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="cKlCgL5khvqH9Dez"
Content-Disposition: inline
In-Reply-To: <20261126152553.1298561-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 13:23:13 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25282


--cKlCgL5khvqH9Dez
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This series switches the rz-ssi driver to use cyclic DMA. Along with
> it a DMA fix was added. This fix needs to be applied after the rz-ssi is
> switched to use cyclic DMA, to avoid any regression.

Thank you, applied.

Best regards,
								Pavel

--cKlCgL5khvqH9Dez
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxAbtQAKCRAw5/Bqldv6
8joUAJsHWMhfcMzNqLrO7vYefUocZrBVEgCfagdcxUAFYTO1QxvQDmdKxIitw7Q=
=mhvS
-----END PGP SIGNATURE-----

--cKlCgL5khvqH9Dez--
