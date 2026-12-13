Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.59085.1797185602966476456
 for <cip-dev@lists.cip-project.org>;
 Sun, 13 Dec 2026 10:13:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=a/rwJv6X;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EA80610285C;
	Sun, 13 Dec 2026 19:13:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797185597;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=+bDfucpoxlNjeAoYc91CRqe7GB9pBFBNAioOW83NSvU=;
	b=a/rwJv6XztTBts1Nv+AGGBUZxwkG61eRcBksqxgF9RtBh9nI6MZewuGXUccBpd3iWU1c0P
	Hrh6rylwsg7cJyaCNzo4l8Wd2kOm60iD9hd2zCpg+5Ve77vS7Ux9wRHSJDLgqAfoFonuzA
	krZetj2D8CuncGJrHI8lxk0oZJye0RDfmLIXLd2J61Dsm02Z+6xf1GQgGiSYUlog0Fcp5g
	a2Fqd7+TQ4xa4dwvQVwW05Jr4uM6OUGmKliRQx1kfcnJGCWKpmfkQaktkyksfsEp8lwwQr
	yOfwdlQ7q0foYYGNI2Uu28YmuNJO3pT9hFsT8JiwDR9CpYHbnfqxOkVlNwxBwA==
Date: Sun, 13 Dec 2026 19:13:13 +0100
From: Pavel Machek <pavel@nabladev.com>
To: dickson.wu@certik.com
Cc: cip-dev@lists.cip-project.org, Pavel Machek <pavel@nabladev.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Ulrich Hecht <uli@fpond.eu>, Zizhen Liu <pointerliu@126.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH 5.10.y-cip] net: skbuff: propagate shared-frag marker in
 skb_zerocopy()
Message-ID: <ax7gObYH063kZ-Oe@duo.ucw.cz>
References: <20261127-cip-nfq-510-v1-1-100519287635@certik.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="NIcldUFBVJ/BrgR0"
Content-Disposition: inline
In-Reply-To: <20261127-cip-nfq-510-v1-1-100519287635@certik.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sun, 13 Dec 2026 18:13:33 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25363


--NIcldUFBVJ/BrgR0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> skb_zerocopy() moves frag descriptors from @from into @to and takes a
> reference on each frag, but it does not copy skb_shinfo(from)->flags into
> skb_shinfo(to)->flags.  A destination skb holding the same page-cache
> backed frags as the source therefore reports skb_has_shared_frag() as
> false.
>=20
> That breaks the invariant relied on by later in-place writers.  ESP input
> checks skb_has_shared_frag() before deciding whether an uncloned
> nonlinear skb can skip skb_cow_data(); with the marker lost, an skb that
> skb_zerocopy() built for nfnetlink_queue or for an openvswitch upcall is
> decrypted in place, letting an unprivileged user write into the page
> cache of a root-owned read-only file.
>=20
> Propagate SKBFL_SHARED_FRAG when frag descriptors are copied, as done for
> the other frag-transfer helpers.

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply it if it passes testing and there are no other comments.

Best regards,
                                                                Pavel

--NIcldUFBVJ/BrgR0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCax7gOQAKCRAw5/Bqldv6
8gD8AJ4wUzu7tDb94l9v3XaqX2vbF2TgvwCgpHTGct+quLyfgGj2pugnjHI/0MA=
=1SYT
-----END PGP SIGNATURE-----

--NIcldUFBVJ/BrgR0--
