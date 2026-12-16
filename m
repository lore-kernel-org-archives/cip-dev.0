Received: from www1548.sakura.ne.jp (www1548.sakura.ne.jp [219.94.163.188])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5265.1797403528895581478
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 22:45:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tombo-works.com header.s=rs20240205 header.b=zK9wiBmE;
 spf=pass (domain: tombo-works.com, ip: 219.94.163.188, mailfrom: kinukawa@tombo-works.com)
Received: from tombo-works.com (CEPci-07p92-6.ppp18.odn.ad.jp [211.131.35.6])
	(authenticated bits=0)
	by www1548.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BG6jDrG004266
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Wed, 16 Dec 2026 15:45:26 +0900 (JST)
	(envelope-from kinukawa@tombo-works.com)
DKIM-Signature: a=rsa-sha256; bh=qFc0xliB/kDzNHHR2daWWbaILKqBMF7Gk8ANOFbu6vA=;
        c=relaxed/relaxed; d=tombo-works.com;
        h=From:Message-ID:To:Subject:Date;
        s=rs20240205; t=1797403526; v=1;
        b=zK9wiBmEDWjCa5W07q8wKMmJgOqinRhG9HgnMJ6w2UrLO3SinHeaQc+OMu4kIljI
         kWRk5IarxbSvB0wAPzhwP3HcVffxevl6oKXujeRKM3rOsPeZZuZqoV8PdeG8aTn8
         5+B35IHKcCCQR+KAVX9AX7Jb2Epc5au9gAQ319TfAFbS5PZR1h5t6UMpiy+m5OMl
         tOyUMRp/4ftlrTHgyrGPfvsji3NzASp+kn9VHjd2CowZGKceYIk0AlXmn37bFyVb
         utFNND1nvt0hRWbvfGEYV3CfLJ+wqZcdf2rLAdawyvLcTytxclX/8C9jgDaCPYb1
         yTfQ86VakQpsKcGaRNwJrw==
From: Ryota Kinukawa <kinukawa@tombo-works.com>
To: cip-dev@lists.cip-project.org
Cc: Pavel Machek <pavel@nabladev.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Jan Kiszka <jan.kiszka@siemens.com>,
        Florian Bezdeka <florian.bezdeka@siemens.com>
Subject: [PATCH 6.12.y-cip] ARM: 9483/1: select HAVE_POSIX_CPU_TIMERS_TASK_WORK
Date: Wed, 16 Dec 2026 15:45:04 +0900
Message-ID: <20261216064504.413236-1-kinukawa@tombo-works.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 06:45:40 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25419
Content-Type: text/plain; charset="utf-8"

From: Karl Mehltretter <kmehltretter@gmail.com>

commit 8a58a41100ea377e978d99600ec24a9bd0273662 upstream.

Commit c6e61c06d606 ("ARM: 9463/1: Allow to enable RT") enabled PREEMPT_RT
on ARM but did not select HAVE_POSIX_CPU_TIMERS_TASK_WORK. This leaves
CONFIG_POSIX_CPU_TIMERS_TASK_WORK disabled, so CPU timers expire in hard
IRQ context.

On PREEMPT_RT this makes run_posix_cpu_timers() take the sleeping
sighand->siglock:

  BUG: sleeping function called from invalid context at spinlock_rt.c:48
    rt_spin_lock from lock_task_sighand
    lock_task_sighand from run_posix_cpu_timers
    run_posix_cpu_timers from update_process_times

ARM handles TIF_NOTIFY_RESUME on all return-to-user paths, including v7-M.
ARM32 KVM host support was removed by commit 541ad0150ca4 ("arm: Remove
32bit KVM host support"), so the select need not be conditional on KVM.

Select it to defer POSIX CPU timer expiry to task context.

Reproduced with setrlimit(RLIMIT_CPU, ...) and a busy loop. The same path
is used by setitimer(ITIMER_PROF or ITIMER_VIRTUAL) and POSIX CPU timers
created with timer_create().

Assisted-by: Claude:claude-fable-5

Fixes: c6e61c06d606 ("ARM: 9463/1: Allow to enable RT")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
Signed-off-by: Ryota Kinukawa <kinukawa@tombo-works.com>
---
Backported to v6.12.120-cip37 (89e4cf8b99ed), where upstream c6e61c06d606
was backported as dd0482df34d4 ("ARM: 9463/1: Allow to enable RT").

Tested on ARM32 hardware (Xilinx Zynq-7000 / Yokogawa F3RP70) running
v6.12.120-cip37 with CONFIG_PREEMPT_RT=y and CONFIG_DEBUG_ATOMIC_SLEEP=y:
- Verified CONFIG_HAVE_POSIX_CPU_TIMERS_TASK_WORK=y and
  CONFIG_POSIX_CPU_TIMERS_TASK_WORK=y in /proc/config.gz.
- Verified setrlimit(RLIMIT_CPU), setitimer(ITIMER_PROF), and
  timer_create(CLOCK_PROCESS_CPUTIME_ID) under busy loops complete as
  expected with no "sleeping function called from invalid context" BUG
  in dmesg.

Backport preparation and test execution were assisted by Google
Antigravity (Gemini 4 Neon).

Previous discussion:
https://lists.cip-project.org/g/cip-dev/topic/linux_6_12_y_cip_missing/122773202

 arch/arm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index bbf84b0ac..f1a6990ba 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -128,6 +128,7 @@ config ARM
 	select HAVE_PERF_EVENTS
 	select HAVE_PERF_REGS
 	select HAVE_PERF_USER_STACK_DUMP
+	select HAVE_POSIX_CPU_TIMERS_TASK_WORK
 	select MMU_GATHER_RCU_TABLE_FREE if SMP && ARM_LPAE
 	select HAVE_REGS_AND_STACK_ACCESS_API
 	select HAVE_RSEQ
-- 
2.43.0

