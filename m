Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29696.1797056404703520539
 for <cip-dev@lists.cip-project.org>;
 Fri, 11 Dec 2026 22:20:04 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: srs0=y2ax=j7=tuxon.dev=claudiu.beznea@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A849040AAF;
	Sat, 12 Dec 2026 06:20:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0511F00936;
	Sat, 12 Dec 2026 06:20:02 +0000 (UTC)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
To: nobuhiro.iwamatsu.x90@mail.toshiba,
	pavel@nabladev.com
Cc: cip-dev@lists.cip-project.org
Subject: [PATCH 6.1.y-cip] i3c: master: Fix recursive locking in i3c_master_do_daa_ext
Date: Sat, 12 Dec 2026 08:20:00 +0200
Message-ID: <20261212062000.2364217-1-claudiu.beznea@tuxon.dev>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sat, 12 Dec 2026 06:20:12 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25359
Content-Type: text/plain; charset="utf-8"

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

When i3c_master_do_daa_ext() was introduced, commit 015fcf330c29 ("i3c:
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
 6.1.193-cip63-00002-g09fdc0301381 #11 Not tainted
 --------------------------------------------
 sh/221 is trying to acquire lock:
 ffff0000127dedf0 (&i3cbus->lock){++++}-{3:3}, at: i3c_master_register_ne=
w_i3c_devs+0x78/0x280 [i3c]

 but task is already holding lock:
 ffff0000127dedf0 (&i3cbus->lock){++++}-{3:3}, at: i3c_master_do_daa_ext+=
0xa4/0xdc [i3c]

 other info that might help us debug this:
 Possible unsafe locking scenario:

 CPU0
 ----
 lock(&i3cbus->lock);
 lock(&i3cbus->lock);

 *** DEADLOCK ***

 May be due to missing lock nesting notation

 6 locks held by sh/221:
 #0: ffff00000d979438 (sb_writers#5){.+.+}-{0:0}, at: vfs_write+0xa4/0x2b=
0
 #1: ffff00000dbf0688 (&of->mutex){+.+.}-{3:3}, at: kernfs_fop_write_iter=
+0xf0/0x1c4
 #2: ffff00000ba99dd0 (kn->active#75){.+.+}-{0:0}, at: kernfs_fop_write_i=
ter+0x100/0x1c4
 #3: ffff80000a581e90 (system_transition_mutex){+.+.}-{3:3}, at: pm_suspe=
nd+0x114/0x33c
 #4: ffff00000bb150f8 (&dev->mutex){....}-{3:3}, at: __device_resume+0x84=
/0x244
 #5: ffff0000127dedf0 (&i3cbus->lock){++++}-{3:3}, at: i3c_master_do_daa_=
ext+0xa4/0xdc [i3c]

 stack backtrace:
 CPU: 0 PID: 221 Comm: sh Not tainted 6.1.193-cip63-00002-g09fdc0301381 #=
11
 Hardware name: Renesas SMARC EVK version 2 based on r9a08g045s33 (DT)
 Call trace:
 dump_backtrace.part.0+0xe4/0xf0
 show_stack+0x18/0x30
 dump_stack_lvl+0x8c/0xb8
 dump_stack+0x18/0x34
 print_deadlock_bug+0x220/0x224
 __lock_acquire+0x1094/0x20d0
 lock_acquire+0x1ec/0x320
 down_write+0x58/0x1e0
 i3c_master_register_new_i3c_devs+0x78/0x280 [i3c]
 i3c_master_do_daa_ext+0xac/0xdc [i3c]
 renesas_i3c_resume+0x134/0x29c [renesas_i3c]
 dpm_run_callback+0x38/0x90
 __device_resume+0xb8/0x244
 dpm_resume+0xcc/0x170
 dpm_resume_end+0x18/0x30
 suspend_devices_and_enter+0x1c0/0x564
 pm_suspend+0x250/0x33c
 state_store+0x8c/0x110
 kobj_attr_store+0x18/0x30
 sysfs_kf_write+0x4c/0x80
 kernfs_fop_write_iter+0x130/0x1c4
 vfs_write+0x224/0x2b0
 ksys_write+0x68/0xf4
 __arm64_sys_write+0x1c/0x2c
 invoke_syscall+0x44/0xf0
 el0_svc_common.constprop.0+0xfc/0x120
 do_el0_svc+0x24/0x94
 el0_svc+0x48/0xc0
 el0t_64_sync_handler+0xb8/0xbc
 el0t_64_sync+0x18c/0x190

Fixes: 1d0f89be2124 ("i3c: master: Add i3c_master_do_daa_ext() for post-h=
ibernation address recovery")
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/i3c/master.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 6cce7016bfa3..c69d3672d3d6 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -1706,9 +1706,7 @@ int i3c_master_do_daa_ext(struct i3c_master_control=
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

