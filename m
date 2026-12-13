Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.59123.1797185727094442692
 for <cip-dev@lists.cip-project.org>;
 Sun, 13 Dec 2026 10:15:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=fXvjU8V6;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 60DF0102500;
	Sun, 13 Dec 2026 19:15:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797185721;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=NsTS6M5stFw/7Wi04eNH4ErLngNeBs//UH1w0Amc+NY=;
	b=fXvjU8V6OEo/deereES62yMU5MKrhNqZwFSLC7LwsyOjKDw/IJnq1m/LxkgDKczwb03M+E
	lj3sTMdKnhIf6mF0fmLZ5RaNLduQatB5PDG5Y8WXEy9XuxPAyY7hw/ZsKCZzMrN9QIBsYl
	MSp5xW9+eIub9Zaalt3yfV0h02hJG/B36BxkZnrSe00sVCFBOPkW72gPLqqpQB3UlZq8qp
	rOklPdGCks8KrcdqEzZjmiqEocu0hL8S44Cjdnq+rz/tMhMzX94NE+jO2fR+eKQPwVYm2m
	aXeNP6YKM/h1D0E/schvSCxlEIzgOy7FxNpJftsui7aa6ppJ/UWQA4MCXJeWpg==
Date: Sun, 13 Dec 2026 19:15:17 +0100
From: Pavel Machek <pavel@nabladev.com>
To: dickson.wu@certik.com
Cc: cip-dev@lists.cip-project.org, Pavel Machek <pavel@nabladev.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Ulrich Hecht <uli@fpond.eu>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH 5.10.y-cip] usb: gadget: f_fs: copy only received bytes
 on short ep0 read
Message-ID: <ax7gtahLbrRbbNJY@duo.ucw.cz>
References: <20261127-cip-ffs-510b-v1-1-740c3a4fb9b3@certik.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="cwz0iCMn8vfDDQsd"
Content-Disposition: inline
In-Reply-To: <20261127-cip-ffs-510b-v1-1-740c3a4fb9b3@certik.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sun, 13 Dec 2026 18:15:33 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25364


--cwz0iCMn8vfDDQsd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> From: Michael Bommarito <michael.bommarito@gmail.com>
>=20
> commit 4e036c10e7f4df5d951c69cc3697bc8e209c6d02 upstream.
>=20
> ffs_ep0_read() allocates its control-OUT data buffer with
> kmalloc() (not kzalloc) at the Length value from the Setup
> packet, then copies that full len to userspace regardless of
> how many bytes were actually received:
>=20
>     data =3D kmalloc(len, GFP_KERNEL);
>     ...
>     ret =3D __ffs_ep0_queue_wait(ffs, data, len);
>     if ((ret > 0) && (copy_to_user(buf, data, len)))
>             ret =3D -EFAULT;
>=20
> __ffs_ep0_queue_wait() returns req->actual, which on a short
> control OUT transfer is strictly less than len.  The
> copy_to_user() call still copies len bytes, so on a short OUT
> the last (len - ret) bytes of the kmalloc() buffer --
> uninitialised slab residue -- are delivered to the FunctionFS
> daemon.

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply it if it passes testing and there are no other comments.

Best regards,
                                                                Pavel

--cwz0iCMn8vfDDQsd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCax7gtQAKCRAw5/Bqldv6
8hEhAJ4kYHxQtnbxlgy577vKnAlKC4kUYACeNAoG6nfZDc1obsIQ5gyQ4uDFwo0=
=3EEg
-----END PGP SIGNATURE-----

--cwz0iCMn8vfDDQsd--
