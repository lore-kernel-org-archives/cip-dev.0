Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37967.1797800068937277933
 for <cip-dev@lists.cip-project.org>;
 Sun, 20 Dec 2026 12:54:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=jOeqzklk;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C93C5111CC4
	for <cip-dev@lists.cip-project.org>; Sun, 20 Dec 2026 21:54:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797800062; h=from:subject:date:message-id:to:mime-version:content-type;
	bh=VNsS/s/pRvpGyHpAGprtr57+N1yTjWUaYmRPtvWryVs=;
	b=jOeqzklkOgGDxfbbckzJ5K4bm9yn7LPNiYgOk9M0MZ0jFnsW6KhlGgorvVpYFgpvBC/tGP
	kpUbQByz0JVPbB/qsAki7Det5c+KaSCD6OHe8hR9f0b8qH8nJxHGuBw9e6W2HA4/hsdCHs
	wDIDB8/roKSu6XCY9BMLYcwClXpXO2khIqVKCSxZ6je1I9eBQtelX5rxWtaTEVggVEOulD
	LdQDAaj80ecolFH2TzjlShnO4m/njU8SfRlfYAggo1IWCcZzzvMGgtu0+pQN3Loe2YDJHD
	XCoHJtdrf2Xb5NnRPCpa2S6od9ELCG/bpLPY/+NmkusVQxuaiz2Nx4vw1k8vXw==
Date: Sun, 20 Dec 2026 21:54:20 +0100
From: Pavel Machek <pavel@nabladev.com>
To: cip-dev@lists.cip-project.org
Subject: CVE-2026-145930 aka Dirty Wrap
Message-ID: <ayhAfMjCvg6ZqzqM@duo.ucw.cz>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="uE62In77RERo3mwE"
Content-Disposition: inline
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sun, 20 Dec 2026 20:54:39 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25448


--uE62In77RERo3mwE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

If CVE has a name, it is scary. But this one should not be too scary
for embedded operation.

You should not really let untrusted users log in to system with	old
kernels, and you should really trim down config, probably not using
modules.

If you are not using bonding and tls modules, please disable
them. Actually please disable any unused features in kernel, to reduce
attack surface.

If you are using bonding + tls,	please see the blog entry below, and
let us know (current plan is _not_ to	do early releases for this).

https://www.csb-it.hu/en/blog/dirty-wrap-linux-kernel-vulnerability-cve-202=
6-145930

https://www.cve.org/CVERecord?id=3DCVE-2026-145930
https://almalinux.org/blog/2026-12-17-dirtywrap-cve-2026-145930/

Best regards,
     								Pavel=09

--uE62In77RERo3mwE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayhAfAAKCRAw5/Bqldv6
8m7xAJ0dnaIbUwnR68KZXDkX447tUOXW8QCfYssPJdi4kPDbXspR5vl8BX2HWK4=
=cf+E
-----END PGP SIGNATURE-----

--uE62In77RERo3mwE--
