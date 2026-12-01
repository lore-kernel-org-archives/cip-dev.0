Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9299.1796127188785979758
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 04:13:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=bW75hoMv;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 090C010E4D3;
	Tue, 01 Dec 2026 13:12:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796127182;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=uxnFlnql5C3KnnWgjMVPETEYuG8GfORVzJsyY8AXGso=;
	b=bW75hoMv+acLwmtAVymYNIxKWh2MZb7XL3nQnX+JnVpq4tVYpS20HNmQenWNTWFeZWTFXG
	4TsrkCUvzqeKo/EQWUgHpQB/jF41n8E85hIHqfBFsG50e7SjS0BnQNFgfiYyhB4YKEhgnJ
	10eTdmKy4Z233PPprA/DMOMWbG1CgmDgbvH39Ei5/p52AX0jerEXe52Bg91tJh18w6oWP3
	x8gUmfOr770z2Mp6XguZ1zzPHiutU3/k375+jr4LaSYjO68enm1BdEEIoJudATwoiL9sKR
	ehCgcXJAfWck+oVc6tQbJR4tNOiC0RHBvXlfMLgJaR1DsSxopjdMZnQJ0fgVyQ==
Date: Tue, 1 Dec 2026 13:12:56 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Dickson Wu <dickson.wu@certik.com>
Cc: Greg KH <greg@kroah.com>, cip-dev@lists.cip-project.org,
	Pavel Machek <pavel@nabladev.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Ulrich Hecht <uli@fpond.eu>,
	Yongchao Wu <yongchao.wu@autochips.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH 5.10.y-cip] usb: cdns3: gadget: fix state inconsistency
 on gadget init failure
Message-ID: <aw65yAwnicbSFB0m@duo.ucw.cz>
References: <20261127-cip-cdns3-510c-v1-1-56e5faa149b9@certik.com>
 <2026112729-zips-gargle-7886@gregkh>
 <awn_K39uYLTg9DWv@duo.ucw.cz>
 <CAFaZ9eqp+wcnP=phoPmyBoeZQP5mfMw9ZDODwSJqkNb6_hxSZw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="AaWokJTu7dyBA7Rx"
Content-Disposition: inline
In-Reply-To: <CAFaZ9eqp+wcnP=phoPmyBoeZQP5mfMw9ZDODwSJqkNb6_hxSZw@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 12:13:17 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25253


--AaWokJTu7dyBA7Rx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > Could you share some kind of motivation / background why are you doing
> > this? Do you have product using -cip? Or is it just AI advertising?
> >
> > There will still be 5.10-stable releases, no? This is not -cip
> > specific, so I'd preffer this to go there.
>=20
> Fair question. No product on -cip, and nothing to advertise. I'm a
> security researcher, and I've been going through security fixes that
> reached mainline and the newer stable trees but never made it to the
> older ones downstreams still build on.

Thanks for answers!

> I was sending the 5.10 ones to stable, but Greg said on stable@ earlier
> today that 5.10.y has had its final -rc and won't take anything more.
> That's why I moved them to -cip, since that's where 5.10 keeps going.
>=20
> If these aren't useful for CIP, just say so and I'll stop sending
> them

Ok, let me take a look. It looks like we'll need to start
self-mainintaining 5.10.

I'll review your patches, and likely we'll apply them.

But I'll ask two things:

a) only backport fixes for bad bugs. "user can gain root"
counts. "random data corruption" counts. "root can crash machine" or
"bad dts can result in memory leak"... lets ignore these.

b) write one or two lines in the footer why the bug is bad. "malicious
machine on local LAN can crash system" would be good explanation.

Thanks and best regards,
								Pavel

--AaWokJTu7dyBA7Rx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw65yAAKCRAw5/Bqldv6
8mOrAJ95Pg335sgVCr9lMhX6OBB1Lkv1KQCfWzF68js32W4J9Gs7bRwBYGkaiLM=
=4XON
-----END PGP SIGNATURE-----

--AaWokJTu7dyBA7Rx--
