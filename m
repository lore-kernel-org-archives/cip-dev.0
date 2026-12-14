Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77204.1797260938958067897
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 07:08:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=Xm9cBTiz;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0B9FA102911;
	Mon, 14 Dec 2026 16:08:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797260933;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=wVNgaGnzhCEO5BleVk141bxvp7cL6qGRzsoO50mhyaY=;
	b=Xm9cBTiztooWZFclpaNm02gJ4cUugbsseAe73xr+3YtIEYZY9kK8Ryo4y+KLq/yIXLQyNB
	jzOrkYfWK9Y5kh+aArGexUxOVV81MpFOql2i3RQf5x/DQvj4r0o7Phd+z4rQAJ44lvbtaV
	zid/f+cMl7wJOxFvr6XCxS90L6K8OtLV3tMdxzbIwfylx3IMkIpk37hzAquhLhW/tc9jVh
	vu7ZQR3ESu6PMyOSPVdJaf9GY3+Oc6+mep+prTqDyvJfP8vxZaU1xCom8ar+djxqKqdtyf
	HL8/Z1WAT8eng/VXbAnM8Nz9jibW4tHnLlnJS0yX14OSydoWXo/YvzP4cMalyg==
Date: Mon, 14 Dec 2026 16:08:49 +0100
From: Pavel Machek <pavel@nabladev.com>
To: claudiu beznea <claudiu.beznea@tuxon.dev>
Cc: Pavel Machek <pavel@nabladev.com>, nobuhiro.iwamatsu.x90@mail.toshiba,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext()
Message-ID: <ayAGgck7fIswswS-@duo.ucw.cz>
References: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
 <ax7ilFZe3917eRoY@duo.ucw.cz>
 <74a5e47b-d8dc-4e69-8917-1af579be0018@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="TuGhWZbTA6KjkQnS"
Content-Disposition: inline
In-Reply-To: <74a5e47b-d8dc-4e69-8917-1af579be0018@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 15:09:01 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25387


--TuGhWZbTA6KjkQnS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > > When i3c_master_do_daa_ext() was introduced, commit c46b1e20b2ca ("i3=
c:
> > > master: Fix recursive locking during device registration") had not be=
en
> > > merged yet.
> >=20
> > I still don't see commit c46b1e20b2ca ("i3c: master: Fix recursive
> > locking during device registration") in 5.10 tree.
>=20
> I have the following on my tree:
>=20
> git tag --contains c46b1e20b2ca
> v5.10.276
=2E..

> Am I missing something?

Sorry, my bad, something went wrong here.

> > > That commit fixes recursive locking during device registration by mov=
ing
> > > the locking around the i3c_master_register_new_i3c_devs() calls into
> > > i3c_master_register_new_i3c_devs() itself.
> >=20
> > I don't see locking being moved around, I see locking being removed.
>=20
> Is this better for you:
>=20
> Commit c46b1e20b2ca ("i3c: master: Fix recursive locking during device
> registration") fixed the recursive locking by dropping the
> {down,up}_read(&bus->lock) calls from i3c_master_do_daa(),
> i3c_master_register(), replacing them with {down,up}_write(&bus->lock) ca=
lls
> in i3c_master_register_new_i3c_devs() and ensuring the device_register()
> calls from i3c_master_register_new_i3c_devs() are not done anymore with t=
he
> bus->lock held.
>=20
> Doing so, the i3c_bus_normaluse_lock()/i3c_bus_normaluse_unlock() from the
> i3c_master_do_daa_ext() need to be dropped as well to avoid recursive
> locking.
> Otherwise a down_read() is followed by a write_read() which leads to
> > > deadlock.

Thank you, makes sense. Does this have equivalent upstream commit? (If
no, why?)

Best regards,
								Pavel

> > > diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> > > index 0f6e7cad1100..14691f1008a9 100644
> > > --- a/drivers/i3c/master.c
> > > +++ b/drivers/i3c/master.c
> > > @@ -1614,9 +1614,7 @@ int i3c_master_do_daa_ext(struct i3c_master_con=
troller *master, bool rstdaa)
> > >   	if (ret)
> > >   		return ret;
> > > -	i3c_bus_normaluse_lock(&master->bus);
> > >   	i3c_master_register_new_i3c_devs(master);
> > > -	i3c_bus_normaluse_unlock(&master->bus);
> > >   	return rstret ?: ret;
> > >   }
> >=20
>=20

--=20

--TuGhWZbTA6KjkQnS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayAGgQAKCRAw5/Bqldv6
8vaOAKCwN4WvmN0F9+TvL2kXCP/wk/WWigCgkJdSyyiX8SQssjHfymk9lUav59s=
=FEGh
-----END PGP SIGNATURE-----

--TuGhWZbTA6KjkQnS--
