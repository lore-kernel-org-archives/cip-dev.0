Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76781.1797260180385978328
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:56:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nabladev.com header.s=dkim header.b=E1tYaQPS;
 spf=pass (domain: nabladev.com, ip: 178.251.229.89, mailfrom: pavel@nabladev.com)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DADDA102A16;
	Mon, 14 Dec 2026 15:56:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797260174;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=2sP7gM/hAv9rAjIg4J8hcql74z4f9FQeiaapCwCB9fc=;
	b=E1tYaQPSanGdgzzR9lWivLsWGGJUNnTpkY0k21qUQOyPU1ZBAWKGztelegWS4JOQc1+kvI
	jyTAv9A0KEk6XewPsA12FoEPEGOBpcn0aFx6u5aA5v6/HYHnXCC6zHO5rUfHywLdHqy9dw
	Q4LaJ/O+3LMQVimGaYBSYL7dcfEQvU6/3wiJnwmCydHOuQUaQcZtyHveTkEARiLs5zYazM
	t580ccog8yHZeaZuXWg0q4gaoiBXQOr2uwHyWm/u80gjI5fr7Hjsf30i/7wf/9dqv6L/4K
	5jDhIkkSbGypMhrTItrOINv6VY+3Ev+Kb2T5cTInZmcxnR4B6vrjQ0hnFRsGAA==
Date: Mon, 14 Dec 2026 15:56:09 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Dominique Martinet <asmadeus@codewreck.org>
Cc: pavel@nabladev.com, nobuhiro.iwamatsu.x90@mail.toshiba,
	cip-dev@lists.cip-project.org, dominique.martinet@atmark-techno.com
Subject: Re: [PATCH 5.10.y-cip] Bluetooth: hci_serdev: Fix use-after-free in
 hci_uart_unregister_device()
Message-ID: <ayADiXUR1lzkGR9G@duo.ucw.cz>
References: <20261214004823.2562572-1-asmadeus@codewreck.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="WO0uBpyJQFPiwYFx"
Content-Disposition: inline
In-Reply-To: <20261214004823.2562572-1-asmadeus@codewreck.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:56:31 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25386


--WO0uBpyJQFPiwYFx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> From: ZhaoJinming <zhaojinming@uniontech.com>

"Upstream commit xxx" mark goes here.

> hci_uart_unregister_device() frees the HCI device (hci_free_dev)
> before cancelling write_work via cancel_work_sync(). If write_work
> is executing concurrently on another CPU, it can access hu->hdev
> and write to hdev->stat after the memory has been freed.
>=20
> Additionally, HCI_UART_PROTO_READY is not cleared until after
> cancel_work_sync, so the write_wakeup serdev callback can still
> schedule write_work via hci_uart_tx_wakeup() even after
> hci_free_dev has freed the device.
>=20
> Fix this by mirroring the same ordering used in the tty/ldisc path
> (hci_uart_tty_close, hci_ldisc.c:565-593):
> 1. Save the PROTO_READY state and clear it under the write lock so
>    a concurrent hci_uart_tx_wakeup() cannot re-schedule write_work
> 2. Cancel write_work (no new work can be scheduled and no work is
>    in flight)
> 3. Unregister the HCI device
> 4. Close the protocol (may access hu->hdev and the serdev device)
> 5. Close the serdev port (safe now that write_work is quiesced and
>    protocol is done)
> 6. Free the HCI device
>=20
> Also free any partially transmitted frame (hu->tx_skb) left over by
> write_work once the transmit path is quiesced, since hci_uart_close()
> would skip hci_uart_flush() because HCI_UART_PROTO_READY is cleared.
>=20
> Signed-off-by: ZhaoJinming <zhaojinming@uniontech.com>
> Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> (cherry picked from commit 21139b3ac62ab1599d22e5b33cf571f9ea4193cf)
> [Dominique: Fixes tag added based on the regression report below]
> Fixes: eeca795cec6d ("Bluetooth: hci_qca: fix use-after-free in ibs debug=
fs files")=20
> Link: https://lore.kernel.org/r/G3Xw3NyPAgmXZsDjQH4tU2uS8QdQspfzFZ7_gCKdC=
bvxt2UOiN87itpBBIrEBVvbcCqNSAy5pguTtfkeVdjuQUXKO8t46Xq3bloTNrM2fqI=3D@a7snv=
=2Ecom
> Signed-off-by: Dominique Martinet <dominique.martinet@atmark-techno.com>
> ---
> I'm (mostly) following regressions@lists.linux.dev so picking this up
> while I noticed; if this overlaps with someone's duty here and causes
> more work than it helps I'll stop but otherwise I'll be happy to
> continue to forward obvious ones as patches; just let me know.

Did you modify the upstream patch in any way?

Quick scan suggest it is identical to upstream. We don't need help
with those, scripts will pick them up.

Best regards,
								Pavel

> +++ b/drivers/bluetooth/hci_serdev.c
> @@ -385,20 +385,54 @@ EXPORT_SYMBOL_GPL(hci_uart_register_device);
>  void hci_uart_unregister_device(struct hci_uart *hu)
>  {
>  	struct hci_dev *hdev =3D hu->hdev;
> +	bool proto_ready;
> =20
> +	/* Wait for init_ready to finish to prevent registration races */
>  	cancel_work_sync(&hu->init_ready);
> -	if (test_bit(HCI_UART_REGISTERED, &hu->flags))
> -		hci_unregister_dev(hdev);
> -	hci_free_dev(hdev);
> =20
> +	proto_ready =3D test_bit(HCI_UART_PROTO_READY, &hu->flags);
> +	if (proto_ready) {
> +		/* Clear HCI_UART_PROTO_READY under the write lock so a
> +		 * concurrent hci_uart_tx_wakeup() cannot re-schedule
> +		 * write_work via the write_wakeup callback once the device
> +		 * is torn down.
> +		 */
> +		percpu_down_write(&hu->proto_lock);
> +		clear_bit(HCI_UART_PROTO_READY, &hu->flags);
> +		percpu_up_write(&hu->proto_lock);
> +	}
> +
> +	/* Unconditionally cancel write_work AFTER clearing PROTO_READY.
> +	 * This ensures that concurrent protocol timers cannot requeue
> +	 * write_work, permanently preventing double-free races and UAFs,
> +	 * and guarantees no write_work is in flight before the serdev
> +	 * device is closed.
> +	 */
>  	cancel_work_sync(&hu->write_work);
> =20
> +	/* Free any partially transmitted frame left over by write_work now
> +	 * that the transmit path is fully quiesced. hci_uart_close() would
> +	 * skip hci_uart_flush() because HCI_UART_PROTO_READY is cleared.
> +	 */
> +	if (hu->tx_skb) {
> +		kfree_skb(hu->tx_skb);
> +		hu->tx_skb =3D NULL;
> +	}
> +
> +	if (test_bit(HCI_UART_REGISTERED, &hu->flags))
> +		hci_unregister_dev(hdev);
> +
> +	/* Close the protocol before freeing hdev (intrinsically purges queues).
> +	 * Some protocol close handlers (e.g. qca_close) may still access the
> +	 * serdev device, so keep the serdev port open until this completes.
> +	 */
>  	hu->proto->close(hu);
> =20
> -	if (test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
> -		clear_bit(HCI_UART_PROTO_READY, &hu->flags);
> +	if (proto_ready)
>  		serdev_device_close(hu->serdev);
> -	}
> +
> +	hci_free_dev(hdev);
> +
>  	percpu_free_rwsem(&hu->proto_lock);
>  }
>  EXPORT_SYMBOL_GPL(hci_uart_unregister_device);

--=20

--WO0uBpyJQFPiwYFx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayADiQAKCRAw5/Bqldv6
8r6bAKCvfRQ71dHMLY/gUxupVfLOGjJTuACeM3wuV4KJNSYwzTVGDIfvO1xWWEs=
=nmYH
-----END PGP SIGNATURE-----

--WO0uBpyJQFPiwYFx--
