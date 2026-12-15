Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.99095.1797339129147135077
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 04:52:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=RzaPSovU;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 30DFF102EBB;
	Tue, 15 Dec 2026 13:52:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797339123;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=T/z4IDsLTARQvqlPU+C5ELZn7NUz6YhhzMQt96z4tOA=;
	b=RzaPSovUVLw2SHTsEW/shvFOLAwadUDJ/YxRKPZKdH+jdKkd+DfUtca4xPpG+q5UW/ajdD
	pLrxZVyUALKNdoXjgIdtL+bD3AFHmVbtgB4adKXr2IHweyf5zl+92NbP4hgbRpJqtq8oia
	8Q/VhFbQpleZJRfwNL6N0n4O8CC2K9aUuyVf9JY7EAWWRzi9zoBmREODHZeXduN8fstjl6
	GQLGp6UZGp2xGeS+L4Qv57Cp4yExB/cs0NwSMxv953+kHsAzl+UkDU8ESAJRkPUHDOtntE
	xXNCj72ZvSweo+nDmfiMLsRa0UiB2glp5+QkBu8PvUtF4ExGG6LRIcZOki8qxA==
Date: Tue, 15 Dec 2026 13:51:58 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Ulrich Hecht <uli@fpond.eu>
Cc: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"pavel@nabladev.com" <pavel@nabladev.com>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Subject: Re: Request for review for 4.19-st22, 4.19-cip138
Message-ID: <ayE37p-f0srqD4W5@duo.ucw.cz>
References: <506124872.6332.1796885540387@webmail.strato.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="08vAMyKf+EGhGuH7"
Content-Disposition: inline
In-Reply-To: <506124872.6332.1796885540387@webmail.strato.de>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 12:52:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25406


--08vAMyKf+EGhGuH7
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
> I assume it will not be possible to manually review all of this in detail=
, so please tell me when you are finished.
>

Here are some reviews. Patches marked ^a are Reviewed-by: me.

a > 061cc426010717 ALSA: oss: Keep emulation modules loaded until object te=
ardown
a > d97c94f4955c74 ALSA: pcm: Unlink substreams before releasing them
a > 183877fc1a1c76 thermal/drivers/ti-soc-thermal: Cancel pending alert wor=
k on remove
a > 10805657d753fe init/main: fix false-positive kernel panic on environmen=
t variable overwrite
a > 025684c56d2ba4 ARM: mvebu: fix Cortex-A9 errata selection for Armada 38x
a contains unneccessary whitespace changes > d2486c2edb65bf xfs: cap the bl=
ock count of xfs_iomap_write_direct() at one extent

I'd like to see explanation of this one.

!! the patch is completely different > 305988524494d7 xfs: mark the inode p=
reallocated for pNFS write layouts past EOF
a > 955fc93aded81c mm/shmem: make shmem_file() check the file's inode

This one should not duplicate the code. Simply modify the helper, so
that we don't have two copies.

!! this patch introduces a bit too much code duplication > 15f217c28e7dd4 m=
m/filemap: read mapping->a_ops->free_folio under i_lock

Best regards,
									Pavel

--08vAMyKf+EGhGuH7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayE37gAKCRAw5/Bqldv6
8tvzAKCDNjGWQqqu7qN76tjvv54fwNBHiACglsodrqFBINEQ6WD6KEeUFan58rw=
=QgOE
-----END PGP SIGNATURE-----

--08vAMyKf+EGhGuH7--
