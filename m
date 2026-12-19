Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.163])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10901.1797660655868289591
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 22:10:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0002 header.b=moae00We;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0003 header.b=VkJO1pKA;
 spf=none, err=permanent DNS error (domain: fpond.eu, ip: 81.169.146.163, mailfrom: uli@fpond.eu)
ARC-Seal: i=1; a=rsa-sha256; t=1797660645; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=NpVeGNgLHN9rSHRF5aEDo9eexXVdekbLNkXJS62+LnxqYSFKGiYS7DVQwcLNBGEz0J
    rS4cBjvRnyPDSS+GEkwlogkCaQdkXo+2sbH88nEwZOoZHBsqJymnBUKt9+JWMSkAuNB2
    Nq+B8q6rZEQSnq6tDba7tmuyZZ0KwikRyRhh4+o2g+Z6ILzBz2IYtmqTV/Nb9qI8LHfj
    H2wPsFsXtzFE2uCOg+F4k2YBiKKcG3sACDGXE8FsNViJFLDDSPK+iCByudg4bmtItoU0
    akkhH8N2n5IyffvEBoWzGDvYFY/WxSL9bj5sTeiqLU2VZM4Achk7jSwojLaLOS30CSgP
    TClw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797660645;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=hBJ9C8yj6oDuoeTH7l7ZL7ytySSQ+hwMxXZJDerQE2M=;
    b=JS1qiHaqPHICB/LnbEW7b7nxZqYzPfFk+cZy+0D9B/NM7ZIOPXskCFPcIEjKAHQb+r
    XN2mvlcDNlaOWW15MIWvf1fBaXwrZ6JxvN0nJkQP0+lwraaapccDuEObeIFwXjf26htU
    caNwxDmpPbmNSWXoaQCjNgye24ukxZokqvjOwZyd5zZdnrS6iPvQUCv/l7PtlK6BDuYu
    J1vH6lEuWyLiM8ZvQtruZKXYVW/i7GsFxan6taOIRkORwk5FreRIxQKJqpBJvEWhDd+d
    GZ/Q7jsaoX4Rv1ekQI0tLleoeyMtaiv2RJfnQoqCwNm3vh3pqgtk+TZ/IGztC4g5jY0K
    IOOg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797660645;
    s=strato-dkim-0002; d=fpond.eu;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=hBJ9C8yj6oDuoeTH7l7ZL7ytySSQ+hwMxXZJDerQE2M=;
    b=moae00We+zm9NaDqhGc2gA/MkGQdafEqqaNV5wRP/3ZZ7HaHd2ewpxvrnRvRGNGnhT
    jOk10FSbKmbj7ITLnRNuiEF5HDo8OzW0NQ3ZuzbK/f6wk6sH7jAKev0M2hK41QEFihDw
    PjNmxaskvMO4Y4GR0ku1CO9AXt95m2xrQg1wGnMuyW+fc4oN8z9+fRacc+hYHwWU0WD3
    orn9w6D8SCB7hIB2eb0Iqg3us/8CxlkpEVN+4Wap9yA3PAbuaBSvPLqN+wVCe5DJtAcq
    6t6z0T2NVO5KujiGT4u4kdvz1Te32f4+2AY49o14Fma5H8GXkFAOpavYDfxBe1RNrwPl
    d4Eg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797660645;
    s=strato-dkim-0003; d=fpond.eu;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=hBJ9C8yj6oDuoeTH7l7ZL7ytySSQ+hwMxXZJDerQE2M=;
    b=VkJO1pKAx2WjKLuiRFgMA7whg36sYcGRyuVbEqwZbojmWBXz3M80wBcY+W8pcRT/yI
    LQHx6WbIMdi4mZhzaUDw==
X-RZG-AUTH: ":OWANVUa4dPFUgKR/3dpvnYP0Np73amq+g13rqGzvtHhj3fsqaRNGvj/OPg=="
Received: from open-xchange-core-mw-gw-5.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.3 AUTH)
    with ESMTPSA id z81ed22BJ6AiRuL
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 19 Dec 2026 07:10:44 +0100 (CET)
Date: Sat, 19 Dec 2026 07:10:44 +0100 (CET)
From: Ulrich Hecht <uli@fpond.eu>
To: pavel@nabladev.com
Cc: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Message-ID: <968148864.1048495.1797660644832@webmail.strato.de>
In-Reply-To: <ayE37p-f0srqD4W5@duo.ucw.cz>
References: <506124872.6332.1796885540387@webmail.strato.de>
 <ayE37p-f0srqD4W5@duo.ucw.cz>
Subject: Re: [cip-dev] Request for review for 4.19-st22, 4.19-cip138
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 47970
X-Originating-Client: open-xchange-appsuite
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sat, 19 Dec 2026 06:10:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25446


> On 12/15/2026 1:51 PM CET Pavel Machek via cip-dev <pavel=nabladev.com@lists.cip-project.org> wrote:
> Here are some reviews. Patches marked ^a are Reviewed-by: me.

Thanks!

> a contains unneccessary whitespace changes > d2486c2edb65bf xfs: cap the block count of xfs_iomap_write_direct() at one extent

It doesn't change anything existing, it only adds new code.

> I'd like to see explanation of this one.
> 
> !! the patch is completely different > 305988524494d7 xfs: mark the inode preallocated for pNFS write layouts past EOF

This is one of the backports I had written by Qwen 3.8 27B because of time constraints; normally I would use Qwen 3.8 Flash Next, but that uses much more memory and is thus not as easily parallelized. Qwen 3.8 27B doesn't give a good justification. By now Qwen 4 has been released, so I had this patch redone to see if it does better. It produces code functionally identical to the older model's, but also provides the following reasoning:

"4.19 lacks xfs_iomap_eof_align_last_fsb() and the update_inode restructure; instead an else-if branch sets XFS_PREALLOC_SET | XFS_PREALLOC_SYNC (4.19's xfs_update_prealloc_flags() performs the sync log force internally), keeping the byte-based xfs_iomap_write_direct() call unchanged."

> This one should not duplicate the code. Simply modify the helper, so
> that we don't have two copies.
> 
> !! this patch introduces a bit too much code duplication > 15f217c28e7dd4 mm/filemap: read mapping->a_ops->free_folio under i_lock

There is a "minority" backport (i.e. 1 out of 3) that does change the helper, but that requires adding a function pointer to page_cache_free_page()'s arguments to make sure the read of mapping->a_ops->freepage doesn't happen outside the &mapping->i_pages lock. I'm on the fence, but the duplicating variant is easier to understand IMO.

CU
Uli
