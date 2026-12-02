Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3676.1796241029842933869
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 11:50:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=NgrvEVIt;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1F02A10F9DB;
	Wed, 02 Dec 2026 20:50:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796241024;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=ksLGwSsL0EZO2SfhogduEAApKRGIBdhG1h7d+n5FMkI=;
	b=NgrvEVItp7BFVbrmprUp9/K9+6vE1b0AWe0FWfFPTJMLzMxnZ9ZjWHKzsMzK6G+udsLzlv
	FBXNMRCSm5dxUlvpn7EcLhxOBuKaagC/kU3fzASYq83BP+GybBMDta6cvF5sPAPerv8gHJ
	pCJEdRHBkgv3yWS3BZtuQ20rzTUDbmkI3XpNodxvhlp5n88qUDrpGVd8acPzpiuPtNePiw
	RyW9fxiHcnUXOnDexRNLWAYWD9woWNLllSs4PYjBmbQktLAwE5x9qRX+LKB+8RwGAj/o2L
	hiBJ4gFvjuKvla0OVXiE/WAZed2jXUhgeaRx14jhWVLuhoUM4syjEJpQWP09Yw==
Date: Wed, 2 Dec 2026 20:50:22 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 6.1.y-cip] arm64: dts: renesas: r9a07g044: Add DMA
 properties to serial nodes
Message-ID: <axB2fhOrob-D1MkD@duo.ucw.cz>
References: <20261126201632.1459403-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="qL34fCp7+AdkHmcU"
Content-Disposition: inline
In-Reply-To: <20261126201632.1459403-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 19:50:35 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25285


--qL34fCp7+AdkHmcU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
>=20
> commit d61a35b0a3e43ea91781c41e02046b7d73fb3f1e upstream.
>=20
> Add DMA properties to the serial nodes on the RZ/G2L SoC.

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply it if it passes testing and there are no other comments.

Best regards,
                                                                Pavel


--qL34fCp7+AdkHmcU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxB2fgAKCRAw5/Bqldv6
8k7zAJ4nXjrjrVJwByMVX/qMu70sEODIoACeNL2QfWI2iZ+ap03sfWrxo9QyRCU=
=qKzW
-----END PGP SIGNATURE-----

--qL34fCp7+AdkHmcU--
