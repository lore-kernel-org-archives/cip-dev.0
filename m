Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43966.1796077092760846472
 for <cip-dev@lists.cip-project.org>;
 Mon, 30 Nov 2026 14:18:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=B279htW6;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C4814107714;
	Mon, 30 Nov 2026 23:18:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796077086;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=TA+pdAmeQT2KB6I11+0/SteMscQGcsEId0ckaqqK76c=;
	b=B279htW6b+SAqa5l7EPvXNrE4bHsFbz2/bcw0IJ5/is9ImxerwELfxneoxtdclkWgPAnQW
	G8BzS+JlI88LVACleCoM/p0Pq+sQDoveDbZzf0oCAXjM8SqNEVtSb654S72AY/WN5qM04/
	bI9TxXG31HSB9xAT+nmMHhU7yuYMfbEEHx185GCxj7y5HU+dz9uY22lNoteYz9+W9Ewxy8
	MUfSZyhjBYSzKyWOYa6SZ1Yja4J/hUr2rI8Ubzul1l/CWk9JuU7cNcVShIpLCuy67Gg31N
	pDc/E9GQRb0Q8ZpIHSDJHzDufCNhqGi6344x1OZxjrcSr6OlKwb2VMq41inRKw==
Date: Mon, 30 Nov 2026 23:18:02 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [PATCH 6.12.y-cip 00/23] Renesas: Backport DMA fixes and
 improvements
Message-ID: <aw32GhVxMDgq5VX6@duo.ucw.cz>
References: <20261126155545.3834937-1-tommaso.merciai.xr@bp.renesas.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="mSn0KUslekxRFB1x"
Content-Disposition: inline
In-Reply-To: <20261126155545.3834937-1-tommaso.merciai.xr@bp.renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 22:18:21 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25245


--mSn0KUslekxRFB1x
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This series backports cyclic DMA, runtime PM and suspend to RAM
> along with preparatory and cleanup patches into linux-6.12.y-cip.

I will have some minor comments here, but those should be fixed in
mainline, first, so they should not block the merge.

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply the series if it passes testing and there are no other
comments.

Best regards,
                                                                Pavel

--mSn0KUslekxRFB1x
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw32GgAKCRAw5/Bqldv6
8sGMAJ9xPTLJ2uo/qaNDNjTQvHT0B0ONNgCgwx76e5x8XRiGhsNkDYyFCp4n28g=
=4w1H
-----END PGP SIGNATURE-----

--mSn0KUslekxRFB1x--
