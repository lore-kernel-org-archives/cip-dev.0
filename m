Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.65916.1797209309627158264
 for <cip-dev@lists.cip-project.org>;
 Sun, 13 Dec 2026 16:48:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@codewreck.org header.s=2 header.b=hdbzVNUG;
 spf=pass (domain: codewreck.org, ip: 62.210.214.84, mailfrom: asmadeus@codewreck.org)
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id A7A7314C2D6;
	Mon, 14 Dec 2026 01:48:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1797209306;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RvAeiTogYPo0xf4m25Ajwof/a5u1R9BXCK8NT158aK8=;
	b=hdbzVNUG4KwQpGZuQ0DW/f+M6MuTdkO1+2cYi7L3EImQQzqL6HTyKo9gFW1k6v2iyKBKQH
	UTmQamKtCYZSySf1S2hW6rxkaxVzfK+YKpHGnViNTj91BkvsvEG1rdVDE9B9FHsY7Ein5Z
	Y35XzRd+YXy7nAokwvYAqHDtxhskf4SY9l1WHkbnOchJxePCgwQjPNhtB9WUAKWQIcR8h0
	UXy/CrBtDDKtnbIqypwJdkHezzSZHi1FtI9Rpe0F3rf7+S8zCcEosemBtlScLHWgaLkMWO
	EGpbvz9HhGNnNMwMiGIFpSiqlVEDhih3fYH9w2iB09+j2E/nAvSN1SG+UCjMJw==
Received: from gaia.codewreck.org (localhost.lan [::1])
	by gaia.codewreck.org (OpenSMTPD) with ESMTP id ac998315;
	Mon, 14 Dec 2026 00:48:23 +0000 (UTC)
From: Dominique Martinet <asmadeus@codewreck.org>
To: pavel@nabladev.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Cc: cip-dev@lists.cip-project.org,
	dominique.martinet@atmark-techno.com
Subject: [PATCH 5.10.y-cip] Bluetooth: hci_serdev: Fix use-after-free in hci_uart_unregister_device()
Date: Mon, 14 Dec 2026 09:48:23 +0900
Message-ID: <20261214004823.2562572-1-asmadeus@codewreck.org>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 00:48:32 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25366
Content-Type: text/plain; charset="utf-8"

From: ZhaoJinming <zhaojinming@uniontech.com>

hci_uart_unregister_device() frees the HCI device (hci_free_dev)
before cancelling write_work via cancel_work_sync(). If write_work
is executing concurrently on another CPU, it can access hu->hdev
and write to hdev->stat after the memory has been freed.

Additionally, HCI_UART_PROTO_READY is not cleared until after
cancel_work_sync, so the write_wakeup serdev callback can still
schedule write_work via hci_uart_tx_wakeup() even after
hci_free_dev has freed the device.

Fix this by mirroring the same ordering used in the tty/ldisc path
(hci_uart_tty_close, hci_ldisc.c:565-593):
1. Save the PROTO_READY state and clear it under the write lock so
   a concurrent hci_uart_tx_wakeup() cannot re-schedule write_work
2. Cancel write_work (no new work can be scheduled and no work is
   in flight)
3. Unregister the HCI device
4. Close the protocol (may access hu->hdev and the serdev device)
5. Close the serdev port (safe now that write_work is quiesced and
   protocol is done)
6. Free the HCI device

Also free any partially transmitted frame (hu->tx_skb) left over by
write_work once the transmit path is quiesced, since hci_uart_close()
would skip hci_uart_flush() because HCI_UART_PROTO_READY is cleared.

Signed-off-by: ZhaoJinming <zhaojinming@uniontech.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
(cherry picked from commit 21139b3ac62ab1599d22e5b33cf571f9ea4193cf)
[Dominique: Fixes tag added based on the regression report below]
Fixes: eeca795cec6d ("Bluetooth: hci_qca: fix use-after-free in ibs debug=
fs files")=20
Link: https://lore.kernel.org/r/G3Xw3NyPAgmXZsDjQH4tU2uS8QdQspfzFZ7_gCKdC=
bvxt2UOiN87itpBBIrEBVvbcCqNSAy5pguTtfkeVdjuQUXKO8t46Xq3bloTNrM2fqI=3D@a7s=
nv.com
Signed-off-by: Dominique Martinet <dominique.martinet@atmark-techno.com>
---
I'm (mostly) following regressions@lists.linux.dev so picking this up
while I noticed; if this overlaps with someone's duty here and causes
more work than it helps I'll stop but otherwise I'll be happy to
continue to forward obvious ones as patches; just let me know.

 drivers/bluetooth/hci_serdev.c | 46 +++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serde=
v.c
index c1da50d83cca..3e6175386a54 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -385,20 +385,54 @@ EXPORT_SYMBOL_GPL(hci_uart_register_device);
 void hci_uart_unregister_device(struct hci_uart *hu)
 {
 	struct hci_dev *hdev =3D hu->hdev;
+	bool proto_ready;
=20
+	/* Wait for init_ready to finish to prevent registration races */
 	cancel_work_sync(&hu->init_ready);
-	if (test_bit(HCI_UART_REGISTERED, &hu->flags))
-		hci_unregister_dev(hdev);
-	hci_free_dev(hdev);
=20
+	proto_ready =3D test_bit(HCI_UART_PROTO_READY, &hu->flags);
+	if (proto_ready) {
+		/* Clear HCI_UART_PROTO_READY under the write lock so a
+		 * concurrent hci_uart_tx_wakeup() cannot re-schedule
+		 * write_work via the write_wakeup callback once the device
+		 * is torn down.
+		 */
+		percpu_down_write(&hu->proto_lock);
+		clear_bit(HCI_UART_PROTO_READY, &hu->flags);
+		percpu_up_write(&hu->proto_lock);
+	}
+
+	/* Unconditionally cancel write_work AFTER clearing PROTO_READY.
+	 * This ensures that concurrent protocol timers cannot requeue
+	 * write_work, permanently preventing double-free races and UAFs,
+	 * and guarantees no write_work is in flight before the serdev
+	 * device is closed.
+	 */
 	cancel_work_sync(&hu->write_work);
=20
+	/* Free any partially transmitted frame left over by write_work now
+	 * that the transmit path is fully quiesced. hci_uart_close() would
+	 * skip hci_uart_flush() because HCI_UART_PROTO_READY is cleared.
+	 */
+	if (hu->tx_skb) {
+		kfree_skb(hu->tx_skb);
+		hu->tx_skb =3D NULL;
+	}
+
+	if (test_bit(HCI_UART_REGISTERED, &hu->flags))
+		hci_unregister_dev(hdev);
+
+	/* Close the protocol before freeing hdev (intrinsically purges queues)=
.
+	 * Some protocol close handlers (e.g. qca_close) may still access the
+	 * serdev device, so keep the serdev port open until this completes.
+	 */
 	hu->proto->close(hu);
=20
-	if (test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
-		clear_bit(HCI_UART_PROTO_READY, &hu->flags);
+	if (proto_ready)
 		serdev_device_close(hu->serdev);
-	}
+
+	hci_free_dev(hdev);
+
 	percpu_free_rwsem(&hu->proto_lock);
 }
 EXPORT_SYMBOL_GPL(hci_uart_unregister_device);
--=20
2.55.0.dirty

