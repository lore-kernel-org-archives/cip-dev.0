Received: from esa.hc514-86.ap.iphmx.com (esa.hc514-86.ap.iphmx.com [207.54.83.18])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24060.1796003629775812060
 for <cip-dev@lists.cip-project.org>;
 Sun, 29 Nov 2026 17:53:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@hitachi.com header.s=hitachi-com-20240118 header.b=rnJq3Ydc;
 spf=pass (domain: hitachi.com, ip: 207.54.83.18, mailfrom: takuo.koguchi.sw@hitachi.com)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=hitachi.com; i=@hitachi.com; q=dns/txt;
  s=hitachi-com-20240118; t=1796003629;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=d0VOfFtR4xDz+wzIceKC/NUyQQYHIwfrof5sgjTXHUs=;
  b=rnJq3YdctTHr8eWE2sebOmvVe7UwUn2QPWpMzEedz7mRKiN4JxvI7jBT
   AM6KNGotZ6FLDGhn562FYD5AYyimqeQVZ437UVv/6sjVTS3mNGcPczfCN
   qKihqNg8hW1FY1XRlwxLWikgwsWfJ7WNW/UakTJ9bVqDi0SryIul3nigm
   8=;
X-CSE-ConnectionGUID: TnTVHk0bTJCacY9L0TEspg==
X-CSE-MsgGUID: sacVV4miRFm2eJiYavZgew==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="23730721"
Received: from unknown (HELO mlsv1.hitachi.co.jp) ([20.18.96.99])
  by ob1.hc514-86.ap.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 01:53:44 +0000
Received: from mfgw12.hitachi.co.jp (unknown [10.178.97.249])
	by mlsv1.hitachi.co.jp (Postfix) with ESMTP id 9E9C1405C0F;
	Mon, 30 Nov 2026 10:53:42 +0900 (JST)
Received: from bandara-OptiPlex-5070.yrl.intra.hitachi.co.jp
 ([133.144.234.40])
	by mfgw12.hitachi.co.jp with ESMTP
	id XqaMxHHC59Y0LXqaMxFT3I; Mon, 30 Nov 2026 10:53:42 +0900
From: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
To: Harry Yoo <harry@kernel.org>
Cc: cip-dev@lists.cip-project.org,
	linux-rt-devel@lists.linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [PATCH] memcontrol: protect drain_local_stock() with get_cpu_var()
Date: Mon, 30 Nov 2026 11:15:08 +0900
Message-Id: <20261130021508.2135388-1-takuo.koguchi.sw@hitachi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <awb6bJ1-_8zeyTYQ@thinkstation>
References: <20261125043900.3618611-1-takuo.koguchi.sw@hitachi.com> <awb6bJ1-_8zeyTYQ@thinkstation>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 01:53:53 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25233
Content-Type: text/plain; charset="utf-8"

Hi Harry,

> This doesn't look like a patch for the latest mainline.
> Which kernel version is it based onto?

Sorry, I should have put that in the subject. It is against
linux-4.4.y-cip-rt, v4.4.302-cip115-rt63 (4550c560d01f).

Mainline and v4.19-rt are not affected: there drain_local_stock() runs
with interrupts disabled since db2ba40c277d (v4.8). In 4.4-rt only
get_cpu_light() protects it (6026be2f750c), which disables migration
but not preemption (on !CONFIG_SMP it is just barrier()). We reproduced
the problem on 4.4.62-rt73, v4.4.302-rt232 and v4.4.302-cip115-rt63
(ARM, !SMP, PREEMPT_RT_FULL). With the patch, our reproducer shows no
drift on v4.4.302-cip115-rt63.

I will send a v2 tagged [PATCH 4.4.y-cip-rt] with a changelog that
explains the race, and answer Sebastian in that thread.

Thanks,
Takuo
