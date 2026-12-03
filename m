Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3402.1796331766571562330
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 13:02:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=IpNeFyA0;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3A44E11065F;
	Thu, 03 Dec 2026 22:02:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796331760; h=from:subject:date:message-id:to:mime-version:content-type;
	bh=+12Ly3wJDf4nyludQ9u8u4meELzV5Zeu7vyVkUvAG6s=;
	b=IpNeFyA0AoDuQclChOgXO52tv+BG1Ehe6pNozErs+XG06dUYUdlhePFko7ZjOc9BemfF+U
	khY03tgzhrDppqG+4dkboDmrnwM5SzS8YSPcGKyP5bvAT8M6bFysPSWp0/Qzmpk2KlwxIl
	ImGJH4f3F0H0NtVP671Io2TqEgvZOJjeonyCSbYDd66Mit3Pxd8VK4XbElzBCQVKBqQehi
	B2maw/vEDe2vLga7Ds8RWtLMD9R8rneuL4mjcw4I1xUBTUBlH3RJR4yw46PRkurSyJlJBo
	JWqxzcXp1Bid6uEZoXIYvePypWV/tp8MXtDHBuaUtC9g5IfWWFTwqdK9SKLzMw==
Date: Thu, 3 Dec 2026 22:02:37 +0100
From: Pavel Machek <pavel@nabladev.com>
To: jan.kiszka@siemens.com, cip-dev@lists.cip-project.org,
	Chris.Paterson2@renesas.com
Subject: [ANNOUNCE] Release v6.1.193-cip63-rt33
Message-ID: <axHY7Rn4J2yUyh4V@duo.ucw.cz>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="00Tq2bk8OLCYmp22"
Content-Disposition: inline
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 21:03:06 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25296


--00Tq2bk8OLCYmp22
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

New realtime trees should be available at kernel.org.

Trees are available at

https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git/log/?h=3D=
linux-6.1.y-cip-rt
https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git/log/?h=3D=
linux-6.1.y-cip-rt-rebase

And their content should be identical. There are also tar archives, at:

https://mirrors.edge.kernel.org/pub/linux/kernel/projects/cip/

Best regards,
                                                                Pavel

--=20

--00Tq2bk8OLCYmp22
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxHY7QAKCRAw5/Bqldv6
8gacAJ42/CwHTW/2G5LMDkmiBZxl72ASEgCdGkJUnKYyiVkWdNKNnUIpMUA+JsU=
=pbJR
-----END PGP SIGNATURE-----

--00Tq2bk8OLCYmp22--
