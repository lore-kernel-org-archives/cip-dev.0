Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6341.1797455070487014081
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 13:04:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=gzAcBgmY;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1B743102DA6;
	Wed, 16 Dec 2026 22:04:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797455064;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=lQm2/yzJXc76gTBLFRYapZgx/Stpzgw/1WoIDWpra5g=;
	b=gzAcBgmYZd+KrMp1XmGqcpddPx7j14LrjsniFaiFdwOVejHPALZqRYku3MEp0mj42XQzVo
	xIxEHxhbKc9WFryxyJHaqAG4jDDRn+FzsEfwrN3eh3I0xxSyh0lTspvg21zHVOjeqr3RCA
	70V49RzrEXMg49j54yePLrZlvjl3fvq56k7d5IhiZdOssMrMZSq+lgisA2nyQZvUtOu3Md
	hIqcWOyD9yaBa0rRwDm3OeFpHX+b0eo0+23WdFENo3qjK6951AL50pLcGV2Ja4EqhDUB79
	0Em4iUPStr/hioSIwVjk9UkKqDM0FOKp6XDe0blt405ywc4ucNX7NHvKZ99wHw==
Date: Wed, 16 Dec 2026 22:04:19 +0100
From: Pavel Machek <pavel@nabladev.com>
To: claudiu beznea <claudiu.beznea@tuxon.dev>
Cc: Pavel Machek <pavel@nabladev.com>, nobuhiro.iwamatsu.x90@mail.toshiba,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext()
Message-ID: <ayL80xdkdYIvYqcP@duo.ucw.cz>
References: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
 <ax7ilFZe3917eRoY@duo.ucw.cz>
 <74a5e47b-d8dc-4e69-8917-1af579be0018@tuxon.dev>
 <ayAGgck7fIswswS-@duo.ucw.cz>
 <6a4195b3-faad-4390-bead-c245a6ae0e05@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="zR7qh0T6dlnubkrP"
Content-Disposition: inline
In-Reply-To: <6a4195b3-faad-4390-bead-c245a6ae0e05@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 21:04:41 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25430


--zR7qh0T6dlnubkrP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > > Commit c46b1e20b2ca ("i3c: master: Fix recursive locking during device
> > > registration") fixed the recursive locking by dropping the
> > > {down,up}_read(&bus->lock) calls from i3c_master_do_daa(),
> > > i3c_master_register(), replacing them with {down,up}_write(&bus->lock=
) calls
> > > in i3c_master_register_new_i3c_devs() and ensuring the device_registe=
r()
> > > calls from i3c_master_register_new_i3c_devs() are not done anymore wi=
th the
> > > bus->lock held.
> > >=20
> > > Doing so, the i3c_bus_normaluse_lock()/i3c_bus_normaluse_unlock() fro=
m the
> > > i3c_master_do_daa_ext() need to be dropped as well to avoid recursive
> > > locking.
> > > Otherwise a down_read() is followed by a write_read() which leads to
> > > > > deadlock.
> > Thank you, makes sense. Does this have equivalent upstream commit? (If
> > no, why?)
>=20
>=20
> The patch proposed here has no equivalent upstream commit because
> i3c_master_do_daa_ext() was introduced in v5.10 as a separate API (though
> commit a75484e99b08 ("i3c: master: Add i3c_master_do_daa_ext() for
> post-hibernation address recovery")) to avoid touching the existing users=
 of
> i3c_master_do_daa().
>=20
> In upstream i3c_master_do_daa_ext() is based on i3c_master_do_daa() and it
> was introduced after commit c46b1e20b2ca ("i3c: master: Fix recursive
> locking during device registration").

Thanks a lot for explanation.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply it if it passes testing and there are no other comments.

Best regards,
                                                                Pavel

--zR7qh0T6dlnubkrP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayL80wAKCRAw5/Bqldv6
8huXAJ9w1JskYIddkWHyTS4nLgvJB7WoUQCgpLdH0cDOoMBpC+C2aG3Qqxfe0Ho=
=YCmQ
-----END PGP SIGNATURE-----

--zR7qh0T6dlnubkrP--
