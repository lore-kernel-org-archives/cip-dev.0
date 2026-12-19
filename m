Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.162])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10856.1797660691995999167
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 22:11:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0002 header.b=rx326dgZ;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0003 header.b=iDDOQodt;
 spf=none, err=permanent DNS error (domain: fpond.eu, ip: 81.169.146.162, mailfrom: uli@fpond.eu)
ARC-Seal: i=1; a=rsa-sha256; t=1797660686; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=i5QDvumkV3U7aK0G6TNEq4TEmyn4Rf2ViuoUhRUh52mJGbTMX3L1oup65zVYeaubNs
    ZJvUveZLoH+8sJmCzBTYWxggjUwfJzQA6ixgih9cWT2XXkUGKZ0H1O22QDx9NbBiV/j1
    aum9fXz93Wx25iKrJVgvigoyPE5W4HdoXAod30HuHwN7b9hd2QEotldl6kGBmz9P7eKX
    lcqwWm7MeO5BxGOWTP7j18u7KIOzNCCve73cWyHPOeTRH4Suaa/QqnNSPTOWcCK073YF
    wCbJG4eyhHO+rrPUij7DRAR9w4sQ27yhWVsXr/RF5PuyHkMJIBtOGhvOFB5ZQVLD0SXF
    opCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797660686;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=TyoiKFLBn7Kr2D+KnARb2lAyg96pqxlLZzNaQ9BaMsI=;
    b=TxuZ60FYnxM+NSs/oFPG+edsBYC11Z0Wnp2aur9hpA2yUwcGCwb0/YoW5z+Ul4HmKN
    ij8spIFVDEeRXbFUtSRaRHgWLWsTBEbdgLxFW8+l/R9qE4N2dar1VLf4APOdwdJuB4h6
    7SNDNtHYyfpjUTj4lADuZ8PcaS8+Nm+SeU1y/qR4Q1YQS1vSLvuFhUgxtVLgGx/W7uYF
    VNjYxw6G4RXCRG27wDkVpDxF7mRi5vaJGhZASj+P57EmBb10BQQ0q5yhthvd2ICpSVUc
    E/xSvn3J1M411ZjR35tomkfDS4KoirBg7fGUzNBVq7HhmDOBB7NioUwkSV6YxG9O/MdW
    IMjg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797660686;
    s=strato-dkim-0002; d=fpond.eu;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=TyoiKFLBn7Kr2D+KnARb2lAyg96pqxlLZzNaQ9BaMsI=;
    b=rx326dgZJTD+HqRswn3CA0JwB+Y5IZwO/6ySjWua9AIGoBsBTtz34v3j58yAyX6L93
    Sw4ca5hy8lZExNiAgDnXvzpH6AUoGyzcsCjy2NvDjsYJAIK0ruNpCDlFPhbrZtIUeXe3
    VmbNARPOweYUTIawCYLKbyISly3lLQiX2B99qKIao0zq3NBqQAfgWP/d7a7MiCqb1L2B
    JxOyQGWtiTiiXvpgL7P5XO+gFF0O0V3Iny4bUu1qE6ctAjaMM8EcvKyApIomKp2lsC18
    OaiHzHUkz5Cv+v7IwgrxHx4fPeYgJubGPE6dpdhG9Q1ZWq1l9wn0Q5EsqKd0jVanCOXA
    sqbA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797660686;
    s=strato-dkim-0003; d=fpond.eu;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=TyoiKFLBn7Kr2D+KnARb2lAyg96pqxlLZzNaQ9BaMsI=;
    b=iDDOQodtfH1UtGZxLO86wbfLg5408XZJGISYQR51x0uUDpsEIXwmtjstZIK82ud6J0
    aJfVqirL8ybCBIeKc0CQ==
X-RZG-AUTH: ":OWANVUa4dPFUgKR/3dpvnYP0Np73amq+g13rqGzvtHhj3fsqaRNGvj/OPg=="
Received: from open-xchange-core-mw-gw-5.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.3 AUTH)
    with ESMTPSA id z81ed22BJ6BQRuN
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 19 Dec 2026 07:11:25 +0100 (CET)
Date: Sat, 19 Dec 2026 07:11:25 +0100 (CET)
From: Ulrich Hecht <uli@fpond.eu>
To: pavel@nabladev.com
Cc: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Message-ID: <882682503.1048497.1797660685882@webmail.strato.de>
In-Reply-To: <ayMSYmV_v-7cihX8@duo.ucw.cz>
References: <506124872.6332.1796885540387@webmail.strato.de>
 <ayMSYmV_v-7cihX8@duo.ucw.cz>
Subject: Re: [cip-dev] Request for review for 4.19-st22, 4.19-cip138
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 36604
X-Originating-Client: open-xchange-appsuite
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sat, 19 Dec 2026 06:11:36 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25447


> On 12/16/2026 11:36 PM CET Pavel Machek via cip-dev <pavel=3Dnabladev.com=
@lists.cip-project.org> wrote:
> Few more reviews here:
>=20
> a > 629e4a5bb07362 mm/memory: reject remote COW faults on PFN mappings
> a > b0235b542071ff ALSA: compress: fix buffer leak on failed SET_PARAMS
> a just a robustness against fs corruption > 8ac9e63ae1602d f2fs: release =
a removed xattr node in roll-forward recovery
> a explanation why not adding 4 bytes would be needed > 2cfca74ba1d1ea f2f=
s: bound the SIT/NAT bitmaps by the checkpoint pack

LLM says "4.19's `__bitmap_ptr()` for `CP_LARGE_NAT_BITMAP_FLAG` does NOT i=
nclude `+ sizeof(__le32)` (unlike 5.10)". I'll edit the commit message.

> a > a2aa83625cf4fc f2fs: remove mappedtodisk flag usage in mmap write pat=
h
>=20
> Dunno. I don't feel good about this one. 400 lines, patch no longer
> maches description, as we are not adding a spinlock.
>=20
> Original bug is namespaces vs. can. I'd say that's not exactly common
> use case.
>=20
> But this is quite a major surgery, and I don't think we are testing if
> can works at all after the changes...
>=20
> ! 400 lines, patch no longer matches the description: this no longer adds=
 a spinlock. Are we sure about this one? > 3093f40df42f1d can: protect the =
receive lists with a per-device lock

One triage run produced much more compact backport:

```
Confirmed facts (verified with tools on `linux-4.19.y-st`):

- `net/can/af_can.c::can_rx_unregister()` contains the exact silent bail=E2=
=80=91out the commit removes: `if (dev && !net_eq(net, dev_net(dev))) retur=
n;`, and the per=E2=80=91device lists live in `dev->ml_priv` (`find_dev_rcv=
_lists()`), i.e. they travel with the device when `dev_change_net_namespace=
()` moves it. Receiver entries store *untracked* `r->sk` / `r->data` pointe=
rs.
- Trigger paths without RTNL exist in 4.19: `raw_bind()` and `raw_release()=
` take only `lock_sock()` and call `raw_enable_allfilters(sock_net(sk), =E2=
=80=A6)` / `raw_disable_allfilters(dev_net(dev), =E2=80=A6)`; `bcm_release(=
)`/`bcm_rx_unreg()` also run without RTNL. `gw.c` is RTNL/netlink serialise=
d, and `isotp` does not exist in 4.19 (`grep isotp net/can` =E2=86=92 no ma=
tches).
- CAN devices are movable between namespaces in 4.19: `dev_change_net_names=
pace()` only rejects `NETIF_F_NETNS_LOCAL` and `drivers/net/can` never sets=
 it (grep =E2=86=92 no matches). So the TOCTOU window between the caller's =
`dev_net(dev)` read and the re=E2=80=91read inside `can_rx_unregister()` is=
 reachable, leaving a receiver pointing at a freed `sk` (`raw_release()` =
=E2=86=92 `sock_put`) or a freed `bcm_op` (`bcm_remove_op()` =E2=86=92 `kfr=
ee`) =E2=86=92 UAF.
- The upstream root=E2=80=91cause change (per=E2=80=91device `spinlock_t` i=
n `struct can_dev_rcv_lists`) is not portable: in 4.19 that struct is defin=
ed locally in `net/can/af_can.h`, is allocated at `NETDEV_REGISTER` and `kf=
ree()`d under the *per=E2=80=91netns* `can_rcvlists_lock` via `remove_on_ze=
ro_entries` / `dev->ml_priv =3D NULL`, so a lock inside it would be destroy=
ed while held and the `d =3D=3D NULL` path in `can_rx_register()` leads to =
the double=E2=80=91free seen in the earlier reviewed backport [*]. `struct =
can_ml_priv`/`can_set_ml_priv()` do not exist in 4.19.

Assumptions: that an unprivileged user=E2=80=91namespace user can create an=
d move a vcan device (netns move needs `CAP_NET_ADMIN` in the owning userns=
), and that netlink `RTM_GETLINK` jobs are RTNL=E2=80=91serialised.

Therefore I backport only the security=E2=80=91relevant part of the commit:=
 `can_rx_unregister()` resolves the lists *and* the protecting lock from th=
e device, so the subscription is always found (no silent return, no leftove=
r receiver, no UAF). The locking rework (per=E2=80=91device lock, RTNL remo=
val) is skipped as infeasible/unnecessary in 4.19 (raw/bcm already keep RTN=
L where they need device lifetime, and `d`'s lifetime is bound to the per=
=E2=80=91netns lock).

```diff
--- a/net/can/af_can.c
+++ b/net/can/af_can.c
@@ -530,30 +530,43 @@ static void can_rx_delete_receiver(struct rcu_head *r=
p)
 /**
  * can_rx_unregister - unsubscribe CAN frames from a specific interface
  * @dev: pointer to netdevice (NULL =3D> unsubscribe from 'all' CAN device=
s list)
  * @can_id: CAN identifier
  * @mask: CAN mask
  * @func: callback function on filter match
  * @data: returned parameter for callback function
  *
  * Description:
  *  Removes subscription entry depending on given (subscription) values.
+ *  The receive lists of a CAN device travel with the device when it is
+ *  moved to another network namespace, so with @dev !=3D NULL the device
+ *  selects the receive lists and the protecting lock and the subscription
+ *  is found independently of the current namespace of the device.  The
+ *  caller has to keep @dev valid (device reference or RTNL).  @net is onl=
y
+ *  used for the 'all' CAN device lists (@dev =3D=3D NULL) and for the rec=
eive
+ *  list statistics, which become imprecise when @net is not dev_net(dev).
  */
 void can_rx_unregister(struct net *net, struct net_device *dev, canid_t ca=
n_id,
 =09=09       canid_t mask, void (*func)(struct sk_buff *, void *),
 =09=09       void *data)
 {
 =09struct receiver *r =3D NULL;
 =09struct hlist_head *rl;
-=09struct s_pstats *can_pstats =3D net->can.can_pstats;
+=09struct s_pstats *can_pstats;
 =09struct can_dev_rcv_lists *d;
=20
 =09if (dev && dev->type !=3D ARPHRD_CAN)
 =09=09return;
=20
-=09if (dev && !net_eq(net, dev_net(dev)))
-=09=09return;
+=09/* The receiver entry and its untracked pointer to the caller's data
+=09 * (socket, bcm_op, ...) live in the receive lists of the device.
+=09 * Returning silently when the device has been moved to another
+=09 * namespace after can_rx_register() would leave the entry behind,
+=09 * leading to a use after free of that data.
+=09 */
+=09if (dev)
+=09=09net =3D dev_net(dev);
=20
 =09spin_lock(&net->can.can_rcvlists_lock);
=20
+=09can_pstats =3D net->can.can_pstats;
+
 =09d =3D find_dev_rcv_lists(net, dev);
 =09if (!d) {
```
```

[*] This is a "second generation" backport made after the first attempt fai=
led review. In such cases the backport is attempted again but given the rev=
iew results as notes so it won't repeat the same mistakes.

Arguably this a completely different fix as well, but more minimal and, I w=
ould assume, easier to review.

Currently the backport picked is always the one with the best "facts/assump=
tions" ratio. Maybe picking the least invasive (as a proxy: smallest) is a =
better approach.

CU
Uli
