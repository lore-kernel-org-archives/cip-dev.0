Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6381.1797455166539317854
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 13:06:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=jMLgxCig;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C5CD7102DA6;
	Wed, 16 Dec 2026 22:05:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797455160;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=haZpCy94WAnNmhFx0g1E8o5+F5eoCwouYSt16fD+cVs=;
	b=jMLgxCigRSNBdQCwS/+GgulgJ92v6htDazd56cAly9fBR/DBEJ1vaJws6NBRElUht1LqhY
	7iK4VeVG3jbJw7hmWXdfPSonHG+I144b6RQziTvoDUjnq2cpBqvVJ6M3sq/GNrLph8+9dl
	in72DYsHS/7Q7GF3smTOcpsKsnOPYp2eexnJPcioiUzU13zBoxGMlzBGcNZCg4JxbdnaGn
	X9pLqGt7J4ASyO0WPrZLR9pIVXKnt2OQVFA6J41FNHxSwiZZf+49zKWjkvBg+alRhc12PW
	7kKDY2kcOZQGWGIqQFOr9DFdPGJGmOfwvKqbzZfCWuGZDxgWXIxKddHvKqoeUg==
Date: Wed, 16 Dec 2026 22:05:58 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 6.1.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext
Message-ID: <ayL9Ni7VGli77eK3@duo.ucw.cz>
References: <20261212062000.2364217-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="/tJZ4SWq0dotp7Rm"
Content-Disposition: inline
In-Reply-To: <20261212062000.2364217-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 21:06:11 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25431


--/tJZ4SWq0dotp7Rm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> When i3c_master_do_daa_ext() was introduced, commit 015fcf330c29 ("i3c:
> master: Fix recursive locking during device registration") had not been
> merged yet.
>=20
> That commit fixes recursive locking during device registration by moving
> the locking around the i3c_master_register_new_i3c_devs() calls into
> i3c_master_register_new_i3c_devs() itself.
>=20
> Drop the locking around the i3c_master_register_new_i3c_devs() call in
> i3c_master_do_daa_ext() as well. As i3c_master_do_daa_ext() is currently
> called from the resume path of the renesas-i3c driver, this fixes the
> following deadlock reported by lockdep:

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply it if it passes testing and there are no other comments.

Best regards,
                                                                Pavel

--/tJZ4SWq0dotp7Rm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayL9NgAKCRAw5/Bqldv6
8lZ+AJ95jp+i9sOLrPkVCFxy6dH0ujYXgQCeNB9EIZlAVVQOeqAOatKhnmSWjls=
=kJAB
-----END PGP SIGNATURE-----

--/tJZ4SWq0dotp7Rm--
