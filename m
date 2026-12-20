Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38180.1797801071563535745
 for <cip-dev@lists.cip-project.org>;
 Sun, 20 Dec 2026 13:11:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=NY1q3ds4;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A66BC111C71;
	Sun, 20 Dec 2026 22:11:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797801065;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=3Y9rKlHRjt0OF+qFLpD0yjsN8B1hkUr1xsE83AfJp1w=;
	b=NY1q3ds4JGtdd1boqGpiGKrBmb9CmCNgpLQDiTsOFg2L93djF1PYHN9eO4fpLmZ6QW2E4V
	NBU4xLUV7aaZWTfWk5h/ivjTiZL26k0YUaOWgsBAPgBL93QVEo6biLB9JdLQ53tN/13cOb
	ME7q9MCZGX1HVO/bSIa+xxy/C4NZTI5UVf0qZ6MJWSU0k6cNuKRCatD0u8Ctums0xS+NUv
	VS84W+k2GsE4vouQykTsjocwTyOBfJm9Vb/q8KaqYP45KxlnToriWmQdlUBSehaopaypqm
	ZsFxHebcgq752Z1YtyFNFeyoxhHY3RFUZVc0cY3XrtVuLuXG2jlMhHs/RDQufQ==
Date: Sun, 20 Dec 2026 22:11:02 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Ulrich Hecht <uli@fpond.eu>
Cc: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"pavel@nabladev.com" <pavel@nabladev.com>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Subject: Re: Request for review for 4.19-st22, 4.19-cip138
Message-ID: <ayhEZuqxOeJhXLq9@duo.ucw.cz>
References: <506124872.6332.1796885540387@webmail.strato.de>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="fyQqmFfkDAjVkWPa"
Content-Disposition: inline
In-Reply-To: <506124872.6332.1796885540387@webmail.strato.de>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sun, 20 Dec 2026 21:11:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25449


--fyQqmFfkDAjVkWPa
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

Some more reviews below. There are spurious changes in comments (like
bli->BLI, " "->"  ", etc.). I believe we should not be doing
that. There are also spurious changes in code, like adding !! when
assigning to the bool. That's not welcome, either.

Best regards,
								Pavel


a > b6b12e0d328f1b ALSA: usx2y: Require a buffer of two URBs
a > 31307863209d7a xfs: fix temporary cursor leak in btree shift corruption=
 paths
a just a robustness > 085e8baeb62f9f genirq: Move interrupt thread exit_wor=
k object to irqaction
a > b51f6c2c92d47a ixgbe: reserve TX timestamp after skb preparation
a > 59644b17bb2b2f posix-cpu-timers: Fix pid refcount leak in do_cpu_nanosl=
eep() signal path
a > 2b5161284bbb69 phy: core: Fix race-condition between _of_phy_get() and =
try_module_get()
a patch is now very different from original > 855478d4a25435 inet: reject u=
nhashed sockets during established lookups
a > a049853f0909b2 xfs: check fork type against dabtree block magic number
a unneeded changes from the original, !! is not needed for bool > cb7c4eb89=
bb7fa ovl: read the nlink xattr of every indexed non-dir
a upstream commit has different changelog > 0b9fb0aab7ef10 net: sched: avoi=
d qdisc_reset_all_tx_gt() vs dequeue race for lockless qdiscs
a > c6720ef4efff45 netfilter: nf_tables: fix use-after-free in nf_tables_ad=
dchain()
> 9be744b5026701 net: usb: pegasus: do not advance rx_skb->data on dropped =
frames
!! unneccessary formatting change, just a API fix, should we add pr_once()?=
 > 087a58b0854b36 net: ipv4: add zero check for snd_cwnd_clamp
a just a robustness > 3cc84397a662cc ALSA: hda/intel: Add sanity check for =
BAR0 size
a just a robustness > 882fc6ab3224fc wifi: ath10k: trigger hardware recover=
y upon rx failures
a > ce621b1c6664f6 keys: Avoid the owner account dereference in named keyri=
ng lookup
a > a10573cd809b78 Bluetooth: L2CAP: access chan->conn safely in get/setsoc=
kopt
a > 96aa8ba2939795 dm-integrity: require stable writes for internal hash mo=
des
a > 5a5db2c1d09fee ipv4: avoid divide by zero in fib_rebalance
a > 1e5a2d74e79cd4 dm-crypt: fix a tiny race condition in crypt_dec_pending
a FSNOTIFY_CONN_FLAG_DESTROYING  0x01 <- I'd set it to 4, to match upstream=
=2E > 35027ad3c59abf fsnotify: prevent mark additions during connector tear=
down
a is it at right place?, something changed BLI->bli in comments; could we t=
each LLM not to do tweaks in comments? It changed " " -> "  " for example. =
> 374089baf3ba74 xfs: buffer pins need to hold a buffer reference
a > 211de182434ecb dm-crypt: reject the lmk IV mode with AEAD ciphers
a > 55b9d0607ef93e tipc: hold a reference to nodes found by link name
a > 1e88e4783acfb5 tty: abort break signalling on hangup


Best regards,
									Pavel

--fyQqmFfkDAjVkWPa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayhEZgAKCRAw5/Bqldv6
8klKAJ97Y3T2iNwev/CRYa73m5N2af+LcACeNFZ2BWgR3dtaISHBPW8kd0RAyuU=
=BW3j
-----END PGP SIGNATURE-----

--fyQqmFfkDAjVkWPa--
