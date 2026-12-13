Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.58997.1797185299583830012
 for <cip-dev@lists.cip-project.org>;
 Sun, 13 Dec 2026 10:08:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=CeTm/MSR;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BDCDD102500;
	Sun, 13 Dec 2026 19:08:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797185293;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=uZuonHU7j5Q/lnClS696kLgSO5dkEJVn+N2y2syvW/I=;
	b=CeTm/MSRKf2fjZUO67GmZ7v9CbOzTp5yLVXnj751WjvaKwv4kb6L5LZW3xpoC0N0vm/kvx
	UVg5q4fJiegTpA+hyfTGNO+DzbbmPHl1mHJGB9GNvZlve3HbZShc8ZF2vt/vDCjp+yr1yP
	TcxFaWAZ8h4ocEVH0muiijJzbXAnhG+ROK/0xEFCIKSaRuiVFDuptjzuTv6filXAyfdjT+
	i8MyYFBCRWvuIONPNFhL1FDrM0hoxR+0tRT84cCdOSC1ulsnG2F+LLzh8nEweb2IsQF857
	nDFhHkK3rqBhZIT6Swc3ZKvGnQKDZqgOfzP/SJV9nj+7ehBquI6hMMDVNn0DmA==
Date: Sun, 13 Dec 2026 19:08:10 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Dickson Wu <dickson.wu@certik.com>
Cc: Pavel Machek <pavel@nabladev.com>, Greg KH <greg@kroah.com>,
	cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Ulrich Hecht <uli@fpond.eu>,
	Yongchao Wu <yongchao.wu@autochips.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH 5.10.y-cip] usb: cdns3: gadget: fix state inconsistency
 on gadget init failure
Message-ID: <ax7fCuWgN8hkuFOq@duo.ucw.cz>
References: <20261127-cip-cdns3-510c-v1-1-56e5faa149b9@certik.com>
 <2026112729-zips-gargle-7886@gregkh>
 <awn_K39uYLTg9DWv@duo.ucw.cz>
 <CAFaZ9eqp+wcnP=phoPmyBoeZQP5mfMw9ZDODwSJqkNb6_hxSZw@mail.gmail.com>
 <aw65yAwnicbSFB0m@duo.ucw.cz>
 <CAFaZ9eqSOCEXpNS+tJM6o980kCa_Ob7jVLCiYB00MT5RkZTn9Q@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="YrmOjH2WlIWb4KBB"
Content-Disposition: inline
In-Reply-To: <CAFaZ9eqSOCEXpNS+tJM6o980kCa_Ob7jVLCiYB00MT5RkZTn9Q@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sun, 13 Dec 2026 18:08:23 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25362


--YrmOjH2WlIWb4KBB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > a) only backport fixes for bad bugs. "user can gain root"
> > counts. "random data corruption" counts. "root can crash machine" or
> > "bad dts can result in memory leak"... lets ignore these.
> >
> > b) write one or two lines in the footer why the bug is bad. "malicious
> > machine on local LAN can crash system" would be good explanation.
>=20
> Makes sense, I'll do both from now on. Going by that bar, here is
> where the four 5.10.y-cip patches I sent stand:
>=20
> - net: skbuff: propagate shared-frag marker in skb_zerocopy(): an
>   unprivileged user can write into the page cache of a root-owned
>   read-only file through nfnetlink_queue or an openvswitch upcall
>   with ESP. Worth applying.
> - usb: gadget: f_fs: copy only received bytes on short ep0 read: a
>   malicious USB host can make the gadget hand uninitialised kernel
>   slab memory to the FunctionFS daemon. An info leak, so your call.
> - usb: cdns3: gadget: fix state inconsistency on gadget init failure:
>   needs root to switch roles after a failed gadget start. Please drop
>   it.
> - KVM: SVM: Inject #UD for INVLPGA if EFER.SVME=3D0: guest correctness
>   only. Please drop it too.

Thank you, will do.

Best regards,
								Pavel

--YrmOjH2WlIWb4KBB
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCax7fCgAKCRAw5/Bqldv6
8l9qAJ9Z/E16MhoKflb7V6SoOPIrq3RaRwCeJnJiePLYKAIam3Fn1nYXohd5Kjc=
=Z4CH
-----END PGP SIGNATURE-----

--YrmOjH2WlIWb4KBB--
