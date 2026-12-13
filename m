Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.59281.1797186204813268269
 for <cip-dev@lists.cip-project.org>;
 Sun, 13 Dec 2026 10:23:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=IzHxCJYW;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0858E102500;
	Sun, 13 Dec 2026 19:23:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797186198;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=oS94W083mkZDSWPAty1fVdKO4hgmd8zEsm4xBGNfhgE=;
	b=IzHxCJYWLtg2sJX2uLajyCnbg4iE/9UzfS58grctePVfm2kvkV1ehMKUSNyl2imyijZ4CM
	lQ5xwLz+E7vJwHaziUBG23d5k5n4BeAdR55LFE1zqvBWiCmtvuwcWwhnm89z8xeGXrgj3p
	hSSUp7yzvNicXzGGPFOVbImERDJqlOywYJVKTFtZQoNw0F4SK6DIc3RXOLRg2lPEgmWljJ
	qa0/Ez808xf2lN048nLg4XclhtUpNPwFqAb/okfgD3U+PIOxHJuVHXId7qLV9d8CNLysEL
	YSGkVSxzJP74nIowlHqhg7B3p/Ll20jOixE60yIw3/LTxSzkowWCWb8D8cTyLg==
Date: Sun, 13 Dec 2026 19:23:16 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext()
Message-ID: <ax7ilFZe3917eRoY@duo.ucw.cz>
References: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="Zs1jND7jrZfWdfas"
Content-Disposition: inline
In-Reply-To: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sun, 13 Dec 2026 18:23:33 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25365


--Zs1jND7jrZfWdfas
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> When i3c_master_do_daa_ext() was introduced, commit c46b1e20b2ca ("i3c:
> master: Fix recursive locking during device registration") had not been
> merged yet.

I still don't see commit c46b1e20b2ca ("i3c: master: Fix recursive
locking during device registration") in 5.10 tree.

> That commit fixes recursive locking during device registration by moving
> the locking around the i3c_master_register_new_i3c_devs() calls into
> i3c_master_register_new_i3c_devs() itself.

I don't see locking being moved around, I see locking being removed.

I see how that helps with lockdep, but I don't see why code is still
correct after the patch. Can I get better explanation?

Thanks and best regards,
								Pavel

> Fixes: a75484e99b08 ("i3c: master: Add i3c_master_do_daa_ext() for post-h=
ibernation address recovery")
> Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> ---
>  drivers/i3c/master.c | 2 --
>  1 file changed, 2 deletions(-)
>=20
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 0f6e7cad1100..14691f1008a9 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -1614,9 +1614,7 @@ int i3c_master_do_daa_ext(struct i3c_master_control=
ler *master, bool rstdaa)
>  	if (ret)
>  		return ret;
> =20
> -	i3c_bus_normaluse_lock(&master->bus);
>  	i3c_master_register_new_i3c_devs(master);
> -	i3c_bus_normaluse_unlock(&master->bus);
> =20
>  	return rstret ?: ret;
>  }

--=20

--Zs1jND7jrZfWdfas
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCax7ilAAKCRAw5/Bqldv6
8tfjAKCD9ufSrWWqf6jdV3xID7ArnJXZmwCgieFYxEeBM93Zsva605xMrqMspN8=
=a7PT
-----END PGP SIGNATURE-----

--Zs1jND7jrZfWdfas--
