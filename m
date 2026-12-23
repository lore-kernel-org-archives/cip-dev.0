Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.198.1798060181666477105
 for <cip-dev@lists.cip-project.org>;
 Wed, 23 Dec 2026 13:09:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=VROR7qad;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 898E8112093;
	Wed, 23 Dec 2026 22:09:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798060175;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=YvK0xNDj7NvlcVPhSgSG/zoMz9pgB/i/KU4pWKXayps=;
	b=VROR7qadfjz1Oei3xctAKQ5s6xbjTHn8omwcQuFUcPAUpfQ4aZlLioP8DirWaxsnsXTgS5
	6iaY948YwfrphWLi67B1/GbaGLlqwtVSwexHi0ZZvO1ILIlLrPcYUHVXrVmYHioC5hqRk2
	JM6ck8v1z3r2SRZXiviYKHEhSVPyjQnKqzISk8lZ7L9OQmSMcuR4sk5JvXy4ceZfRCtcyS
	NB/TcCO4PF6W6UIRh5QBarHKDm5c7vRn1X1EtlohDWVnNDDMdKq86L64oNuT+04KuJ83Om
	BzhAZ9zxxDoFPvNxXf1N+mwbc5EJfavDTTfwXJC+R3a1XqQbOG9pO5f/xutjlw==
Date: Wed, 23 Dec 2026 22:09:32 +0100
From: Pavel Machek <pavel@nabladev.com>
To: tommaso.merciai.xr@bp.renesas.com
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [cip-dev] [PATCH 6.1.y-cip 00/10] media: rzg2l-cru: Switch to
 v4l2_fill_pixfmt_aligned()
Message-ID: <ayw4jPb-9ajYAhqB@duo.ucw.cz>
References: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="/sgdn3By150vlP/l"
Content-Disposition: inline
In-Reply-To: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 21:09:52 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25490


--/sgdn3By150vlP/l
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This series backports the conversion of the RZ/G2L CRU driver to
> v4l2_fill_pixfmt_aligned() to linux-6.1.y-cip, along with the related
> v4l2-common updates.

Ok, so this is quite a lot of changes, and a lot of it is generic
code. It does not look bad.

But at the end, Renesas specific changes say "no functional
change". So... why apply this? It is a nice cleanup, but it changes
generic code. Do you have more series depending on this?

>  .../platform/renesas/rzg2l-cru/rzg2l-core.c   |   3 +-
>  .../platform/renesas/rzg2l-cru/rzg2l-cru.h    |   4 +-
>  .../platform/renesas/rzg2l-cru/rzg2l-ip.c     |   5 -
>  .../platform/renesas/rzg2l-cru/rzg2l-video.c  |  16 +-

30 lines saved in your code.

>  drivers/media/v4l2-core/v4l2-common.c         | 254 ++++++++++--------
>  include/media/v4l2-common.h                   |  79 +++++-

100+ lines added in generic code. Needs better justification :-).

Best regards,
							Pavel

--/sgdn3By150vlP/l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayw4jAAKCRAw5/Bqldv6
8qYEAJ9HN5ZfrWVrvJH4YOZWzU6rnIbYzACePC+H2+/OWIX3wydMlRZ7zZjmtQg=
=0D+T
-----END PGP SIGNATURE-----

--/sgdn3By150vlP/l--
