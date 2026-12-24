Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17173.1798149407235748832
 for <cip-dev@lists.cip-project.org>;
 Thu, 24 Dec 2026 13:56:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=QKNsaDR2;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: sashal@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF0EE4457F;
	Thu, 24 Dec 2026 21:51:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9111F000DB;
	Thu, 24 Dec 2026 21:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149067;
	bh=gSgaH1erRTY37dGbZLiw8KhGKOoVw2HGnKzECmQSMCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QKNsaDR2LV1GnvOzmmKAfTgmQY17Geom/Kl+WiFip1kPMQHNi/UiNH0uTIB/lbUSY
	 huc/4+/u5jz7oI4MVspLJPveykrhdJ/+ua1wleCPZVKiu76uEGYzD3Lin1ufLMl2xM
	 ty2oU9WyreJ2s2NBLODrgARc+zfGEUWU3Q+T27VhelNsSAVamdYdUEQOAnXYNrb41k
	 riE49C7kGg2l3hSzi8QE7ozUN+LrBhwdIDOGDaaad4qtf0ibi5TMmsp0SE9VGySBUq
	 I7ouJM7k4hOtG+btJxxQc1Ac3IdvhWWBQySJDTEfBzIBDoi7d6QN4lVm2qmzIQbtpY
	 QU2MlukasIZXg==
From: Sasha Levin <sashal@kernel.org>
To: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Boqun Feng <boqun.feng@gmail.com>,
	rcu@vger.kernel.org,
	cip-dev@lists.cip-project.org
Subject: Re: [PATCH 6.1.y] rcu: Fix racy re-initialization of irq_work causing hangs
Date: Thu, 24 Dec 2026 16:50:58 -0500
Message-ID: <2026-12-24-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022416.30554-1-takuo.koguchi.sw@hitachi.com>
References: <20261224022416.30554-1-takuo.koguchi.sw@hitachi.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 25 Dec 2026 09:09:15 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25494
Content-Type: text/plain; charset="utf-8"

On Thu, Dec 24, 2026 at 11:24:16AM +0900, Takuo Koguchi wrote:
> This is a backport of an upstream fix that is in 6.12.y (b672daa89d1a8,
> v6.12.43) but not in 6.1.y (checked up to v6.1.196).

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
