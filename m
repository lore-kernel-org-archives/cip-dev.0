Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9187.1796125997226008710
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 03:53:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=IGWnSSNi;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6337E10D3AA;
	Tue, 01 Dec 2026 12:53:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796125991;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=nPnoWnpBpoz64+AW8Ngk5vSdgZW87CmYTKwux8XkV7c=;
	b=IGWnSSNi6LkK2Wz4pZTo80JGnKuYVgj1Rj9X3zax0CQElxEyGQ3BLW1+ZgFnbBsArop4gz
	c97Di75YCI5OfP6OPcx7S44b5iFzGhX0mIgT2G7GQAz35aT6Ly+iA2Z8fWvWMytve5wTKV
	YxocGTnQVd4UtiQAmUkLyJX6Xc9DPVPvb5hYsoDeO6c/LcQzRnpbOnnu5tUwgUQ9DeMObV
	gZLxU33quTrdQ93S/T/4Um+SQ4gWRkVGqIhnMNgbVPA4DeiwioEjYlRQfkmXYXZly3pkFm
	VDCrFFyyh3Hd0T8DPx+lq9M/fj4fhYSc6PZiGkJqhih6Moml47SGVOjMk0r97g==
Date: Tue, 1 Dec 2026 12:53:08 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 5.10.y-cip 25/27] dmaengine: sh: rz-dmac: Add runtime PM
 support
Message-ID: <aw61JHpa-Uiyn10w@duo.ucw.cz>
References: <20261126152204.1297798-1-claudiu.beznea@tuxon.dev>
 <20261126152204.1297798-26-claudiu.beznea@tuxon.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="cJOErAV5CQ8nk1Aq"
Content-Disposition: inline
In-Reply-To: <20261126152204.1297798-26-claudiu.beznea@tuxon.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 11:53:25 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25251


--cJOErAV5CQ8nk1Aq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> Protect the driver exposed APIs with runtime PM suspend/resume calls
> before accessing HW registers. As the current driver leaves runtime PM
> enabled in probe, the purpose of the changes in this patch is to avoid
> accessing HW registers after a failed system suspend leaves the runtime
> PM state of the device improperly reinitialized.
>=20
> In that case, the driver remains bound to the device, the APIs are still
> exposed, and any access to HW registers without runtime resuming the
> device may lead to synchronous aborts.
>=20
> To avoid leaking resources in case of runtime PM failures, save the error
> code returned by PM_RUNTIME_ACQUIRE_ERR() in rz_dmac_terminate_all() and
> return it only at the end of the function to allow the cleanup code to
> run. A similar approach is used in rz_dmac_free_chan_resources().
>=20
> Because some exposed APIs (e.g. ->device_terminate_all()) may be called
> from atomic context according to the documentation, mark the DMA device as
> pm_runtime_irq_safe().
>=20
> This patch prepares the driver for suspend-to-RAM support.


> diff --git a/drivers/dma/sh/rz-dmac.c b/drivers/dma/sh/rz-dmac.c
> index d5181f21538b..5b6d08fdade1 100644
> --- a/drivers/dma/sh/rz-dmac.c
> +++ b/drivers/dma/sh/rz-dmac.c
> @@ -520,12 +520,21 @@ static void rz_dmac_free_chan_resources(struct dma_=
chan *chan)
>  	struct rz_dmac *dmac =3D to_rz_dmac(chan->device);
>  	struct rz_dmac_desc *desc, *_desc;
>  	unsigned long flags;
> +	int ret;
> +
> +	ret =3D pm_runtime_resume_and_get(dmac->dev);
> +	if (ret) {
> +		dev_err(dmac->dev, "RPM resume failed for channel %s, ret=3D%d\n!",
> +			dma_chan_name(chan), ret);
> +	}

Ok, so we failed to power up the hardware... why are we continuing?

>  	rz_lmdesc_setup(channel, channel->lmdesc.base);
> =20
> -	rz_dmac_disable_hw(channel);
> +	/*  Skip touching HW if RPM resume failed. Let the cleanup do its jobs.=
 */
> +	if (!ret)

There is extra space after "/*".

Best regards,
									Pavel

--cJOErAV5CQ8nk1Aq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw61JAAKCRAw5/Bqldv6
8rQmAJ9zkvptU0jvkdya6/GBKHyQkFtFLACeMXBtIOzPHYSlAgr0FxLd0+HxcR8=
=tkGk
-----END PGP SIGNATURE-----

--cJOErAV5CQ8nk1Aq--
