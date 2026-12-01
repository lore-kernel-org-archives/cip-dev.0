Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9793.1796128483897402253
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 04:34:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=hT8rOYSN;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5983B10D43F;
	Tue, 01 Dec 2026 13:34:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796128477;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=PifTOCqTiXElmytQyv59AApIeG90JD9RdWLuJYA7Lp4=;
	b=hT8rOYSNqaWHuchxXQSyMQDMOPfq1t55I2LrY8sn6fNVrUkKDdAjeLKWziGAyY8mR8ZU3h
	KD7oxyb7wgQFJm26K8aMvvvyMTuj1G7hHgmWCi5ldOMHCy7jKO9IjwerbT43jmgWi3Hpdm
	ADqITJ7Cjm9RuVev1h5PbSLuyJ60HRSHsxKd2qTj0wp5abQqs4x4OqXMVJgZD7oAQtJKSl
	Kn2CiAKy4QC55akUyLSrZKih1LNUY18D/j64gbcNKWxKsHQ7QblJ8E4NtDSjtDDIaJFi17
	KcTsusVyCiQfB2CFVvhprocaJdU0D/Kg1eN4paQ8glA7XTgn0M39fxPjVpVbAg==
Date: Tue, 1 Dec 2026 13:34:33 +0100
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
Message-ID: <aw6-2U7NFCQEWCdV@duo.ucw.cz>
References: <20261126154747.3832917-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="C6PtCm/hS6PkrbeY"
Content-Disposition: inline
In-Reply-To: <20261126154747.3832917-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 12:34:48 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25254


--C6PtCm/hS6PkrbeY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> This series backports cyclic DMA, runtime PM and suspend to RAM
> along with preparatory and cleanup patches into linux-6.1.y-cip.
>=20
> This is the equivalent work done for linux-5.10.y-cip kernel [1].

Thank you, applied.

Best regards,
							Pavel

--C6PtCm/hS6PkrbeY
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw6+2QAKCRAw5/Bqldv6
8jaCAKCNaRkfEuGa4ROCMX1pEVOJ8FMyXACcCzPoUFBATvtZpon4xFg0I0ZcInM=
=s8rE
-----END PGP SIGNATURE-----

--C6PtCm/hS6PkrbeY--
