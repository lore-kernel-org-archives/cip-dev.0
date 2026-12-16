Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8226.1797460586617075866
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 14:36:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=KfYV0GLZ;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 82F65103963;
	Wed, 16 Dec 2026 23:36:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797460582;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=9qG7r8IH0NEhROK88wNpptP1+ZIjLjduv48srnbyq5E=;
	b=KfYV0GLZnlSWiDk7hiSavf1rWZ38RUO5B9/PctSJiJQLPsLUxmBj65F92YAR3lADwlBhxk
	uk+oHGGv2TMyKY8Sfsw3+sdH3tInann5Rnqju3+i8yP1wvqMMGvbkN57YujVi+hcAo2lyk
	nBiGS+WzxnF4/uSdufLJydGHqPdUhBDdaYIQhWm42+8KjXjfOq77WnVVibD0i4js0HnuNY
	o1hQ3vRHCRY4/XbCyHl2WoM+QdKSqYT1jtkID2hpUAdWWlPhdGUEQJhsQy7AJvR2S5UZP4
	AS+HJ3oQsuybRfS5KFvXuRcyfT4DimnEqjzSPpx6LUjyLPXIQ8BI+58cpeg/AQ==
Date: Wed, 16 Dec 2026 23:36:18 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Ulrich Hecht <uli@fpond.eu>
Cc: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"pavel@nabladev.com" <pavel@nabladev.com>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Subject: Re: Request for review for 4.19-st22, 4.19-cip138
Message-ID: <ayMSYmV_v-7cihX8@duo.ucw.cz>
References: <506124872.6332.1796885540387@webmail.strato.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="JS8sQYvVepVPvEa7"
Content-Disposition: inline
In-Reply-To: <506124872.6332.1796885540387@webmail.strato.de>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 22:36:31 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25432


--JS8sQYvVepVPvEa7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> Here are the adapted backports for the upcoming 4.19 kernel release. Ther=
e's a total of 121; 36 by Qwen-3.8-27B and 85 by Qwen-3.8-Flash-Next, label=
ed with "Assisted-by: SLTR:qwen-3.8" and "Assisted-by: SLTR:qwen-3.8-flash-=
next", respectively.
>=20
> As always they can be found in https://git.kernel.org/pub/scm/linux/kerne=
l/git/cip/linux-cip.git/log/?h=3Dlinux-4.19.y-st-rc
>=20
> I assume it will not be possible to manually review all of this in
> detail, so please tell me when you are finished.

Few more reviews here:

a > 629e4a5bb07362 mm/memory: reject remote COW faults on PFN mappings
a > b0235b542071ff ALSA: compress: fix buffer leak on failed SET_PARAMS
a just a robustness against fs corruption > 8ac9e63ae1602d f2fs: release a =
removed xattr node in roll-forward recovery
a explanation why not adding 4 bytes would be needed > 2cfca74ba1d1ea f2fs:=
 bound the SIT/NAT bitmaps by the checkpoint pack
a > a2aa83625cf4fc f2fs: remove mappedtodisk flag usage in mmap write path

Dunno. I don't feel good about this one. 400 lines, patch no longer
maches description, as we are not adding a spinlock.

Original bug is namespaces vs. can. I'd say that's not exactly common
use case.

But this is quite a major surgery, and I don't think we are testing if
can works at all after the changes...

! 400 lines, patch no longer matches the description: this no longer adds a=
 spinlock. Are we sure about this one? > 3093f40df42f1d can: protect the re=
ceive lists with a per-device lock

Best regards,
									Pavel

--JS8sQYvVepVPvEa7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayMSYgAKCRAw5/Bqldv6
8pwXAJ9VS+u/H7dHSlWGJb9836GOR7uOtACgvhc2G3XUDe7fqgPjqX12fNwZXbw=
=VeJI
-----END PGP SIGNATURE-----

--JS8sQYvVepVPvEa7--
