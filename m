Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37425.1798731824759721107
 for <cip-dev@lists.cip-project.org>;
 Thu, 31 Dec 2026 07:43:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=HaDDNlhx;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BE34E10CB23;
	Thu, 31 Dec 2026 16:43:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798731818;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=feXkNj4oU2sfeHO0F/2LF+3YxppwZTIkosFw1xSGop0=;
	b=HaDDNlhx0LwQ9IZp3ygEMV29vgaWglRKLNx3sErCCjSeKRIP8QaAHm8he7S12xFWO4pDMc
	H8RpNP4U5wcqlsxIZuQXr+4Ut3l/rIF+OQDL/pLKjtQZQn0nNbzEEpqky1Jf2vqJKFT1vk
	S663mutnNAaQReClvGivDz51/2ozi6qilBSMtAZ5TlXueliPMgPeMBmR4XbMh81bI+0Umz
	28x2EEQIxXgps9qbFgflfiESfL4ixy5YSG6XcCZwPS2FCgtDzWj782GiWwXU2XKKOTkcT+
	QWVrSDtaCDq67I3xYnPhgi1WnlWrPaHDHYAidDIL5D+gDknWRjVxxBehJR2BzA==
Date: Thu, 31 Dec 2026 16:43:33 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: Pavel Machek <pavel@nabladev.com>, cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [cip-dev] [PATCH 6.1.y-cip 00/10] media: rzg2l-cru: Switch to
 v4l2_fill_pixfmt_aligned()
Message-ID: <azZ4JUqw48Fbt7Yr@duo.ucw.cz>
References: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
 <ayw4jPb-9ajYAhqB@duo.ucw.cz>
 <azIooieUcCNMdipc@tom-desktop>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="fJft3Uam+YsW+ShX"
Content-Disposition: inline
In-Reply-To: <azIooieUcCNMdipc@tom-desktop>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 31 Dec 2026 15:44:42 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25500


--fJft3Uam+YsW+ShX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > > This series backports the conversion of the RZ/G2L CRU driver to
> > > v4l2_fill_pixfmt_aligned() to linux-6.1.y-cip, along with the related
> > > v4l2-common updates.
> >=20
> > Ok, so this is quite a lot of changes, and a lot of it is generic
> > code. It does not look bad.
> >=20
> > But at the end, Renesas specific changes say "no functional
> > change". So... why apply this? It is a nice cleanup, but it changes
> > generic code. Do you have more series depending on this?
>=20
> On linux upstream we solved the following [1]:
>=20
> "Dear All,
>=20
> While testing ov5645 + RZ/G3E we found out that the UYVY8_2X8/2592x1944
> is broken. The issue is that the CRU DMA engine requires the line stride
> to be a multiple of 128 bytes (RZG2L_CRU_STRIDE_ALIGN). v4l2_fill_pixfmt()
> sets bytesperline as width * bytes_per_pixel with no alignment, so for
> widths whose natural stride is not 128-byte aligned the hardware silently
> rounds up, causing a mismatch that produces visible horizontal banding in
> the captured image.

Thanks for explanation.

I'll go through the patches once more, but I'll likely apply them if
they pass testing and there are no other comments.

Best regards,
								Pavel

--fJft3Uam+YsW+ShX
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCazZ4JQAKCRAw5/Bqldv6
8npmAJsGK+n5o1WjKnp+1+hZttAkfgmgNwCfSkjJsQXqs5Ah7aYBMgIFUpAOotY=
=0HTa
-----END PGP SIGNATURE-----

--fJft3Uam+YsW+ShX--
