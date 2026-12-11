Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22723.1797025652975483527
 for <cip-dev@lists.cip-project.org>;
 Fri, 11 Dec 2026 13:47:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=KVJLTAAG;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 57CCD102784;
	Fri, 11 Dec 2026 22:47:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797025646;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=EO/lRG7YWcC5bq+XlgFgjjuqc2xMTc09sRUYxihIGpY=;
	b=KVJLTAAG0UTVkXqkNyMea18KmGl22AnPU4Hqgo0f3cJNiNg7VaNSQzdC3W2yEsCVQA0PuZ
	Jzh/7SziUp0YF97xs+S9ZtlokqPBDy8XwSWaq70tCJikymp0oXzMU4ycAZcJiv6P2aWWv9
	mib8RRQFNW2qTp81AW+J4d+OuHA5vY+XqX5yiqB8PhUIFQ94aH5W2jPOKPjYPcn7LDUsp7
	x4FoVZynffB7iU9MkqUFOPH3j9N3z4XebX6y/sYmuy8es+uL0M7V89Pzdvp3K2UeNtIJ/2
	8/awBMotW9KuCBIopz79Bt2s7b2jopSpNGOBgLNPw/+593rekPldf0C6naorKQ==
Date: Fri, 11 Dec 2026 22:47:22 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Dominique Martinet <dominique.martinet@atmark-techno.com>
Cc: pavel@nabladev.com, jan.kiszka@siemens.com,
	cip-dev@lists.cip-project.org, Chris.Paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba,
	claudiu.beznea.uj@bp.renesas.com
Subject: Re: [PATCH] net: ravb: re-add rtnl lock in resume path after merge
Message-ID: <axxvaiCp3drOSgL3@duo.ucw.cz>
References: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
 <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="VBOACe9MlXnSgJ9C"
Content-Disposition: inline
In-Reply-To: <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 21:47:36 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25357


--VBOACe9MlXnSgJ9C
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

Thanks for spotting this.

> Signed-off-by: Dominique Martinet <dominique.martinet@atmark-techno.com>
> ---
> Hi Pavel,
>=20
> Pavel Machek via cip-dev wrote on Wed, Dec 09, 2026 at 08:42:12PM +0100:
> > Note that this is start of self-maintainance. There were rejects in
> > ravb_suspend/ravb_resume. I believe I solved them right, but someone
> > should double-check.
>=20
> I believe we should also add rtnl_lock in ravb_resume() as was done in
> 5.10.276 commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in
> suspend/resume path")
>=20
> Since the tag is already out I sent a patch, I'm not sure what's
> appropriate here?
> (How do you coordinate reviews for cip branches, there's no -rc?)

Patch looks good to me and it has appropriate reviews, unless someone
objects I'll simply apply it and it will become part of 5.10.277.

Best regards,
								Pavel

--VBOACe9MlXnSgJ9C
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxxvagAKCRAw5/Bqldv6
8gS4AKCzzErnWNYWkQLQOi+kLADzzWEVMwCgg1u7ov6OahsrdUiQdqwooBYb6Sc=
=j/z/
-----END PGP SIGNATURE-----

--VBOACe9MlXnSgJ9C--
