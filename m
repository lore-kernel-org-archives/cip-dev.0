Received: from esa.hc514-86.ap.iphmx.com (esa.hc514-86.ap.iphmx.com [139.138.45.249])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24063.1796003633479397262
 for <cip-dev@lists.cip-project.org>;
 Sun, 29 Nov 2026 17:53:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@hitachi.com header.s=hitachi-com-20240118 header.b=bu9jPMZQ;
 spf=pass (domain: hitachi.com, ip: 139.138.45.249, mailfrom: takuo.koguchi.sw@hitachi.com)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=hitachi.com; i=@hitachi.com; q=dns/txt;
  s=hitachi-com-20240118; t=1796003633;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jhqXCgT54JsDaOf14qZLPxHhwA7wc7RmfbcfV0ocBAM=;
  b=bu9jPMZQCpH1392GrMLFPyHIIVBWljw8HdSywLSEq5gnOjZdtpFj8hM3
   G1j7XtXcDUB6w89YaPk5qLF57HVsVw2FFfOFITT39DZ6WBHGoR90NcUC7
   kDkCUYbv6JkffR4zmpY7S/Y3TuV8E+pWhgTA5vhss6BSg6P04riqcdRBN
   s=;
X-CSE-ConnectionGUID: lowjWkh8T1GDtKZ4u7/TrA==
X-CSE-MsgGUID: gbpJiolzQmGwTtibFlSq9A==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="595222600"
Received: from unknown (HELO mlsv2.hitachi.co.jp) ([20.18.96.99])
  by ob1.hc514-86.ap.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 01:53:50 +0000
Received: from mfgw12.hitachi.co.jp (unknown [10.178.97.249])
	by mlsv2.hitachi.co.jp (Postfix) with ESMTP id 7E010405169;
	Mon, 30 Nov 2026 10:53:49 +0900 (JST)
Received: from bandara-OptiPlex-5070.yrl.intra.hitachi.co.jp
 ([133.144.234.40])
	by mfgw12.hitachi.co.jp with ESMTP
	id XqaTxHHCl9Y0LXqaTxFT4C; Mon, 30 Nov 2026 10:53:49 +0900
From: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: cip-dev@lists.cip-project.org,
	linux-rt-devel@lists.linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Harry Yoo <harry@kernel.org>
Subject: Re: [PATCH] memcontrol: protect drain_local_stock() with get_cpu_var()
Date: Mon, 30 Nov 2026 11:15:15 +0900
Message-Id: <20261130021515.2135441-1-takuo.koguchi.sw@hitachi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261125151934.-RufHHEw@linutronix.de>
References: <20261125043900.3618611-1-takuo.koguchi.sw@hitachi.com> <awb6bJ1-_8zeyTYQ@thinkstation> <20261125151934.-RufHHEw@linutronix.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 01:54:03 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25234
Content-Type: text/plain; charset="utf-8"

Hi Sebastian,

> This breaks PREEMPT_RT and is nonsense. this_cpu_ptr() should not create
> any warning here and if it is then something else is broken.

Sorry, my changelog was misleading. There is no warning. The problem is
a race on the per-CPU stock that corrupts the memcg counters.

> There is no need to disable preemption here, this is invoked from a
> per-CPU worker.

On v4.4-rt it is also called directly, from drain_all_stock() for the
local CPU:

	curcpu = get_cpu_light();
	for_each_online_cpu(cpu) {
		...
			if (cpu == curcpu)
				drain_local_stock(&stock->work);

This runs in the task that hit the limit in try_charge(). Since
6026be2f750c only get_cpu_light() is held, which does not disable
preemption (on our !SMP board it is just barrier()). The per-CPU worker
is pinned but preemptible too.

So drain_stock() can be preempted while another task on the same CPU
uses the stock through consume_stock() or refill_stock(). drain_stock()
reads stock->nr_pages separately for the memory and memsw uncharges and
clears nr_pages and cached in separate steps, so the counters drift
apart and the stock can be left as {NULL, N}. On our 4.4.62-rt73 based
kernel that ends in a NULL pointer oops in
page_counter_uncharge() called from drain_stock(), on every charge until
a reboot. On v4.4.302-cip115-rt63 our reproducer shows the drift within
an hour; with the patch, it shows none.

As for RT: refill_stock() already calls drain_stock() with preemption
disabled since 8f3f54d23507, page_counter_uncharge() is lockless and
css_put*() releases through swork. With CONFIG_DEBUG_ATOMIC_SLEEP=y and
CONFIG_DEBUG_PREEMPT=y I saw no splats. Is there a sleeping lock on this
path that I am missing?

I will send a v2 with a changelog that explains the race and a Fixes:
tag. If you prefer a local lock covering all the stock users, I can do
that instead.

Thanks,
Takuo
