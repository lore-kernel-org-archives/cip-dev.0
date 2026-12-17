Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.810.1797525923571120907
 for <cip-dev@lists.cip-project.org>;
 Thu, 17 Dec 2026 08:45:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=cY4hPXk4;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE5F110248F;
	Thu, 17 Dec 2026 17:45:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797525917;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=0alfbmgTBxnA29Q9A3Etc7zH8sGqfsQwcfJIGui/fTQ=;
	b=cY4hPXk4fIIhDlD4Goa7GZYmtO+5BHY9A8q+wlTlBxdD90tVD1FJUSHB7oK//tl2knfMlt
	ORRwKMKHfuDD5GTL4rL7P0rpiEi6MjOA2apV2SlW0GOYulgKHMjECni43Zs4mDUo8utGCs
	JbQcCjgSvNrq5+UghgpbDLPiJvKlyObHQvT3mv+w0mqEy4EEvAzLjftnhWflrHbFlBkyWo
	KYsW0ul7qxvctDzk2/DX40rkDQDua9cNVrwZF4BuA3NAB4rqtX+ZLcx5C0FGReyhqXSTvD
	nIO3oZLZigYOXXnDjuxd6LQDTwt9TEMwT6GkFwB3oxAqAI8BQwE/URvZEgQSDA==
Date: Thu, 17 Dec 2026 17:45:16 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext()
Message-ID: <ayQRnFh7PPOqSlE4@duo.ucw.cz>
References: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="2fyqPf4nQNWALDNY"
Content-Disposition: inline
In-Reply-To: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 17 Dec 2026 16:45:25 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25436


--2fyqPf4nQNWALDNY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> When i3c_master_do_daa_ext() was introduced, commit c46b1e20b2ca ("i3c:
> master: Fix recursive locking during device registration") had not been
> merged yet.
>=20
> That commit fixes recursive locking during device registration by moving
> the locking around the i3c_master_register_new_i3c_devs() calls into
> i3c_master_register_new_i3c_devs() itself.

Thank you, applied.

Best regards,
								Pavel

--2fyqPf4nQNWALDNY
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayQRnAAKCRAw5/Bqldv6
8mMNAJ92WcA21zTUnuMx5N6lMtv/fRQ2xQCfcoHfgyyviQgKlzITq1YR4saKG4I=
=82FJ
-----END PGP SIGNATURE-----

--2fyqPf4nQNWALDNY--
