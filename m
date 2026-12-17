Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.823.1797525889386978279
 for <cip-dev@lists.cip-project.org>;
 Thu, 17 Dec 2026 08:44:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=Ufx4JFe4;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B7D1010245C;
	Thu, 17 Dec 2026 17:44:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797525883;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=ms/vzF9f0kkXytYYRu0BEPuSdBcIo+4hdGzQITQAXcw=;
	b=Ufx4JFe4uo4GCm0U1t7nD/1xQW+VcsRZheeV78z9dwuCt8XTkXYFGRNVoko1KgXbhWKgnn
	V2vgqKL1ZL1cA0PM1MY58P0skfPbOpU292s8Wwt+2psLXlHJqFjyZVaXe/pu5AfdewL5/7
	yu29PcxwitAELRfhgseDKtzyJwTYf1EBmSFxjGY7uWkW4i4GwaALo81ICNTy87d8FB9oxR
	szLWqbOIOcywWIh5Yl2kAc9D1Pdsk75cYlBhXIO1EX911q/b2dFKFvtf546UiWiepuYZYO
	8J/Fv3BhB6ycqgNTpl2ljCZoT+AtONvr9KpDGRsdCojyuhYX3iIh2w2/pnZz1w==
Date: Thu, 17 Dec 2026 17:44:39 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 6.1.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext
Message-ID: <ayQRd1ACOMSOR0RZ@duo.ucw.cz>
References: <20261212062000.2364217-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="QUPV2GUjDHlunI5g"
Content-Disposition: inline
In-Reply-To: <20261212062000.2364217-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 17 Dec 2026 16:44:55 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25435


--QUPV2GUjDHlunI5g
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

Thank you, applied.

I added "()" to the "subject" line of the commit to match 5.10
version.

Best regards,
							Pavel

--QUPV2GUjDHlunI5g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayQRdwAKCRAw5/Bqldv6
8oieAJwNtOXnmC37IkYRf5ixha7ozWtMGQCfSZzh8zbnj1FaJKHuuUIG1ksE6Ek=
=eMUf
-----END PGP SIGNATURE-----

--QUPV2GUjDHlunI5g--
