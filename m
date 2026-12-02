Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35721.1796217404774777514
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 05:16:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=bd1FYQ2k;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0E03110E7FA;
	Wed, 02 Dec 2026 14:16:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796217398;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=mzbGHPTRmr3+aK+c+9t/HLTBdh246V8VCC550M1WQf0=;
	b=bd1FYQ2khgTVVvRCSaAhYIad2+ziTiIdqi0Lr0IUQPHtZV/ylKoTkalJJte9vFJ3tFwnzW
	Puqpr1mKsaKICtB7On8ZPuI1YQVFtz1Nl1bQsv6zVySXJktEfgxg/QGykswKNnimXUiPwj
	vB1ZYH0YYxoZUqkyOgd3Wgd4QqlLWPF9CaYWBsmEZbNY92JfFj+1WAzcEiBhespk/ZoNE9
	crv2PLXYp9JR+80FUXXdKIqDwvDy0zYbyFmd0T5ZGksZmAgnP1NTlvnEM1N+8bGEshS6jv
	+LchlvDE/9pda3EsO8bR5nR4RqCu3nUYrWMpdEcuvBwFZU5TV+T/XtswdManeg==
Date: Wed, 2 Dec 2026 14:16:34 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [PATCH 6.12.y-cip 0/8] Renesas: Backport audio and serial support
Message-ID: <axAaMgCKjXU2wKRQ@duo.ucw.cz>
References: <20261126160119.3836850-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="O8bf151HYi+kImxa"
Content-Disposition: inline
In-Reply-To: <20261126160119.3836850-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 13:16:53 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25280


--O8bf151HYi+kImxa
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This series switches the rz-ssi driver to use cyclic DMA. Along with
> it a DMA fix was added. This fix needs to be applied after the rz-ssi is
> switched to use cyclic DMA, to avoid any regression. This series add also
> rspi suspend/resume support.

Thank you, applied.

Best regards,
								Pavel

--O8bf151HYi+kImxa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxAaMgAKCRAw5/Bqldv6
8tdFAJ4s0/N7HNf4ttTWwUdYnrdXdoQRagCfWNmtrfcv0owaBJmkBZKy9qcvCek=
=T7nl
-----END PGP SIGNATURE-----

--O8bf151HYi+kImxa--
