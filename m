Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29619.1797056393703943866
 for <cip-dev@lists.cip-project.org>;
 Fri, 11 Dec 2026 22:19:53 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: srs0=y2ax=j7=tuxon.dev=claudiu.beznea@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DB2460CC9;
	Sat, 12 Dec 2026 06:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4EA1F00936;
	Sat, 12 Dec 2026 06:19:50 +0000 (UTC)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
To: nobuhiro.iwamatsu.x90@mail.toshiba,
	pavel@nabladev.com
Cc: cip-dev@lists.cip-project.org
Subject: [PATCH 5.10.y-cip] i3c: master: Fix recursive locking in i3c_master_do_daa_ext()
Date: Sat, 12 Dec 2026 08:19:49 +0200
Message-ID: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sat, 12 Dec 2026 06:20:02 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25358
Content-Type: text/plain; charset="utf-8"

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

When i3c_master_do_daa_ext() was introduced, commit c46b1e20b2ca ("i3c:
master: Fix recursive locking during device registration") had not been
merged yet.

That commit fixes recursive locking during device registration by moving
the locking around the i3c_master_register_new_i3c_devs() calls into
i3c_master_register_new_i3c_devs() itself.

Drop the locking around the i3c_master_register_new_i3c_devs() call in
i3c_master_do_daa_ext() as well. As i3c_master_do_daa_ext() is currently
called from the resume path of the renesas-i3c driver, this fixes the
following deadlock reported by lockdep:

 WARNING: possible recursive locking detected
 5.10.276-cip81-00002-g5b94c14b05d4 #3 Not tainted
 --------------------------------------------
 sh/228 is trying to acquire lock:
 ffff00000ecfcfc0 (&i3cbus->lock){++++}-{3:3}, at: i3c_master_register_ne=
w_i3c_devs+0x78/0x280 [i3c]

 but task is already holding lock:
 ffff00000ecfcfc0 (&i3cbus->lock){++++}-{3:3}, at: i3c_master_do_daa_ext+=
0xa4/0xdc [i3c]

 other info that might help us debug this:
 Possible unsafe locking scenario:

 CPU0
 ----
 lock(&i3cbus->lock);
 lock(&i3cbus->lock);

 *** DEADLOCK ***

 May be due to missing lock nesting notation

 6 locks held by sh/228:
 #0: ffff00000e222438 (sb_writers#5){.+.+}-{0:0}, at: vfs_write+0xc4/0x22=
0
 #1: ffff00000f6a9288 (&of->mutex){+.+.}-{3:3}, at: kernfs_fop_write_iter=
+0xf0/0x1b4
 #2: ffff00000b5c2b30 (kn->active#99){.+.+}-{0:0}, at: kernfs_fop_write_i=
ter+0xf8/0x1b4
 #3: ffff800011ff0d68 (system_transition_mutex){+.+.}-{3:3}, at: pm_suspe=
nd+0x108/0x330
 #4: ffff00000b676188 (&dev->mutex){....}-{3:3}, at: __device_resume+0x84=
/0x244
 #5: ffff00000ecfcfc0 (&i3cbus->lock){++++}-{3:3}, at: i3c_master_do_daa_=
ext+0xa4/0xdc [i3c]

 stack backtrace:
 CPU: 0 PID: 228 Comm: sh Not tainted 5.10.276-cip81-00002-g5b94c14b05d4 =
#3
 Hardware name: Renesas SMARC EVK version 2 based on r9a08g045s33 (DT)
 Call trace:
 dump_backtrace+0x0/0x1c4
 show_stack+0x18/0x2c
 dump_stack+0x110/0x160
 __lock_acquire+0xc14/0x20fc
 lock_acquire.part.0+0xe0/0x230
 lock_acquire+0x68/0x84
 down_write+0x68/0xfc
 i3c_master_register_new_i3c_devs+0x78/0x280 [i3c]
 i3c_master_do_daa_ext+0xac/0xdc [i3c]
 renesas_i3c_resume+0x134/0x2ac [renesas_i3c]
 dpm_run_callback+0x38/0x8c
 __device_resume+0xb8/0x244
 dpm_resume+0xcc/0x170
 dpm_resume_end+0x18/0x30
 suspend_devices_and_enter+0x1d0/0x540
 pm_suspend+0x2a4/0x330
 state_store+0x8c/0x110
 kobj_attr_store+0x18/0x30
 sysfs_kf_write+0x4c/0x7c
 kernfs_fop_write_iter+0x120/0x1b4
 new_sync_write+0xe8/0x184
 vfs_write+0x1c4/0x220
 ksys_write+0x68/0xf4
 __arm64_sys_write+0x1c/0x2c
 el0_svc_common.constprop.0+0x7c/0x1d0
 do_el0_svc+0x24/0xa0
 el0_svc+0x20/0x30
 el0_sync_handler+0xb0/0xb4
 el0_sync+0x180/0x1c0

Fixes: a75484e99b08 ("i3c: master: Add i3c_master_do_daa_ext() for post-h=
ibernation address recovery")
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/i3c/master.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 0f6e7cad1100..14691f1008a9 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -1614,9 +1614,7 @@ int i3c_master_do_daa_ext(struct i3c_master_control=
ler *master, bool rstdaa)
 	if (ret)
 		return ret;
=20
-	i3c_bus_normaluse_lock(&master->bus);
 	i3c_master_register_new_i3c_devs(master);
-	i3c_bus_normaluse_unlock(&master->bus);
=20
 	return rstret ?: ret;
 }
--=20
2.43.0

