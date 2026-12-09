Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4187.1796845342347017270
 for <cip-dev@lists.cip-project.org>;
 Wed, 09 Dec 2026 11:42:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=VJLYnt0V;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 194591021EA;
	Wed, 09 Dec 2026 20:42:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796845336;
	h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=XY4WzbiOkunGwecDC6YoHK2PxLTTutL1DU6cFbseMWY=;
	b=VJLYnt0VQv3YZLVdlFEQWXlsiuqY1hYrwNDrYM9LXBgAW179J0rXkCsi3A/4fh8bJAN1DR
	h2n0MBNbm1E0d9zcV4GJBEcmwJtG8Coh4uc7XqXdEaTx6B1Av9Y5ZzC6/SSQjGqjUR6r/A
	T7rN8HKwOoqeaavcbFTItNOOEyyzi8bFIiE6zvmeUPsdU0ED9fu51hW8fLU3VXe26coWFK
	dt7jBV656nEfxnrA1KF0813JssXZ0mp8IL9Rs67BOIPyy94lRTgHb3eJ8WXKQM/bZ0SIY0
	5j80p9VOB9kE/bNnncI1JQ6iIyDMzjVBMaDHUmgvDbAEYADBAiQWNEzdc9Efmg==
Date: Wed, 9 Dec 2026 20:42:12 +0100
From: Pavel Machek <pavel@nabladev.com>
To: jan.kiszka@siemens.com, cip-dev@lists.cip-project.org,
	Chris.Paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
Cc: claudiu.beznea.uj@bp.renesas.com
Subject: [ANNOUNCE] Release v5.10.276-cip81
Message-ID: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="eJfmkZHmRL3GHoPO"
Content-Disposition: inline
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 09 Dec 2026 19:42:28 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25314


--eJfmkZHmRL3GHoPO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

New -cip release should be available at kernel.org.

Note that this is start of self-maintainance. There were rejects in
ravb_suspend/ravb_resume. I believe I solved them right, but someone
should double-check.

Relevant patches are:

f2c0ffbcc10ce... net: ravb: Simplify ravb_suspend()
b6a0e4e8036f5... net: ravb: Simplify ravb_resume()

Trees are available at

https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git/log/?h=linux-5.10.y-cip
https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git/log/?h=linux-5.10.y-cip-rebase

And their content should be identical.

There are also tar archives, at:

https://mirrors.edge.kernel.org/pub/linux/kernel/projects/cip/

Best regards,
                                                                Pavel

--eJfmkZHmRL3GHoPO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxmvFAAKCRAw5/Bqldv6
8sUWAJ0fbwCoZC2DJmwvfw7nBweseNXKOQCfYRkSx9xzcMZvio5zRnu6CH95CMk=
=52Co
-----END PGP SIGNATURE-----

--eJfmkZHmRL3GHoPO--
