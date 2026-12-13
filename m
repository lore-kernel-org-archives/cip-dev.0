Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.59011.1797185039085811691
 for <cip-dev@lists.cip-project.org>;
 Sun, 13 Dec 2026 10:03:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=IGslZbEq;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A4A21024FC;
	Sun, 13 Dec 2026 19:03:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797185032;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=H9AiJfee1tRdL8tuwor5/udX+e59SolOjpk1H00rKAQ=;
	b=IGslZbEqj8doI8OnX00QnfEFXJunLn8HMn/C9BkAdYa1FanFAnfImDOv8LaZ3eS4icx+MP
	5XZQgABZhcCfbqRMUPKT6s5fGChFIphLg55stMs2WsV4dSBDMD0b3G3b+OTdqdz7Y7SHz+
	bA89Nh9vSINwjiuSli1KFuRU+JnAKd7M+twMk2nXtmjplseuNkk5Do/cui9Kf2P/qjonCC
	YQsYsj6jupc10kSTqyguSri8vcXTIcxiNHoxAZ7eVeoxfZQfQrhQd5hgdRkqUj5d0+i2s3
	PrjUuKxvaoDmgtlMKNT2XEb8OgB6bCDmSTZ+hfo/Iv0QKICvY6WWHANyz7Hztw==
Date: Sun, 13 Dec 2026 19:03:48 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Dominique Martinet <dominique.martinet@atmark-techno.com>
Cc: pavel@nabladev.com, jan.kiszka@siemens.com,
	cip-dev@lists.cip-project.org, Chris.Paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba,
	claudiu.beznea.uj@bp.renesas.com
Subject: Re: [PATCH] net: ravb: re-add rtnl lock in resume path after merge
Message-ID: <ax7eBA0Q1qN5lUbX@duo.ucw.cz>
References: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
 <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="3knJogqLu3GETgiz"
Content-Disposition: inline
In-Reply-To: <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sun, 13 Dec 2026 18:04:03 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25361


--3knJogqLu3GETgiz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> 5.10 stable commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in
> suspend/resume path") added the rtnl lock in both suspend and resume
> path around wol enabled code and ravb_open/close
>=20
> OTOH cip merge 47dfbea3b237 ("Merge tag 'v5.10.276' into
> linux-5.10.y-cip") only added the suspend path locks,
> this adds the resume path lock.
>=20
> Signed-off-by: Dominique Martinet
> <dominique.martinet@atmark-techno.com>

Thank you, applied.

Best regards,
								Pavel

--3knJogqLu3GETgiz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCax7eBAAKCRAw5/Bqldv6
8gyUAJ9WELeELAJMxAh9a1WY7FeNEZB1ngCgxJ0SBepqiuAUwPTL7tA6/gEwqrw=
=wCpw
-----END PGP SIGNATURE-----

--3knJogqLu3GETgiz--
