Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.219])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.42771.1797820309706989744
 for <cip-dev@lists.cip-project.org>;
 Sun, 20 Dec 2026 18:31:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0002 header.b=nuk5mWF3;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0003 header.b=y28vO1DU;
 spf=none, err=permanent DNS error (domain: fpond.eu, ip: 81.169.146.219, mailfrom: uli@fpond.eu)
ARC-Seal: i=1; a=rsa-sha256; t=1797820299; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=rzC9TfvnD/bF6Igv1LUn+I2lfE3V5CRmo5mXGQeTg2vmBD+2vMoeswNsWFMbJ9SF6E
    xhqLinicsiKrjIQZcDUKlfDc83o6GvI7kYmE7F+MmsHFXUHDbN4eZBOW/fJw00EEQ8Ai
    glC7+E75Sa/VsWJhnjC1kqihIP1LNxYi3DW4W/Gl2z21OR6Tpq61QGdXl67eHs/YPUeq
    jLUMbywWsnDvjUH+mPt/UguJBKq4GWnza/s4UkGT/57LOyvR4knk4HhsfLwE2jmObDQZ
    aKs3sVJowSK1ELVCUwLRgz9o/FxdG8m1ApJKmLSwYiU0SXFus6URmIQAO+EKg7V/4Zgq
    l+pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797820299;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=LBQUOUSSD9P4xamskunxaoBciSdJv2lEfAND9m4Ph7s=;
    b=GLNDC+ZADAhG0S0O6C7BGx4xwJHdonzZoIN/5bJEOKplG6fWQ5LA+/kZojmLQaHLNl
    JgNBKcrJ5npxFrByuzNWLoOk+mta8INQcUY+T6Ku5+QF4S5Kvw7w62kQ1ZnSmWgQRChX
    26HBcI/DPSyEo24JNkBpI8R4xTOWUjX1f+R1jXrklUKWjkmiARk8+0YgdtQjVG88WVFO
    0GbCIupYqLCE1y0U/IjihFmTzewf6zcHVRnFs7kZ5G3CnfGJyQV2i3JECh6aQk1CbuVr
    SnoIAhFOkpiXfofMOdUAx3M5Wq/sGd2yBj424Zq9+85HM0ReojWKe3qtgfBL2B57U449
    hTGg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797820299;
    s=strato-dkim-0002; d=fpond.eu;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=LBQUOUSSD9P4xamskunxaoBciSdJv2lEfAND9m4Ph7s=;
    b=nuk5mWF3L3TKv1pT/b+0Du/7+PE6tFb7LCAoHx7i2IPFn99WbxINuGOxcGbsMAgBtf
    I+kI73no1nls7i4JqCsMcmxpAXH9ZQWdjx16XjjJUCoz3JcyUsyULRE5lSA3jX/tDsM1
    eC2VmxxN/j6YnmH/ILHWZs3Dwz34ufn2HwfFwkPPsTzvU3lGP9MJVJoFXmWk6I1ORw0L
    yKxIBS9HIza0gNmTVpuvnY14x13ANKz207QyCut75U7f3zCpMKAa5+BuBktnBd75STHE
    iu3mJtiQ8ryl7CwFgPIq710SPy7Grgfy5pft3RJF2+NYueIzxNsdCf2owfRcmd4chRki
    nhmw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797820299;
    s=strato-dkim-0003; d=fpond.eu;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=LBQUOUSSD9P4xamskunxaoBciSdJv2lEfAND9m4Ph7s=;
    b=y28vO1DUa6W8oprEQvHv12NcAEBcJ0J5km8X4P6IdqBC6sIZWTOrO+pO/QTPklITNp
    Wworx3gwQf020OTe1tCA==
X-RZG-AUTH: ":OWANVUa4dPFUgKR/3dpvnYP0Np73amq+g13rqGzvtHhj3fsqaRNGvj/OPg=="
Received: from open-xchange-core-mw-gw-30.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.3 AUTH)
    with ESMTPSA id z81ed22BL2VcVFw
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 21 Dec 2026 03:31:38 +0100 (CET)
Date: Mon, 21 Dec 2026 03:31:38 +0100 (CET)
From: Ulrich Hecht <uli@fpond.eu>
To: pavel@nabladev.com
Cc: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>,
	"nobuhiro.iwamatsu.x90@mail.toshiba" <nobuhiro.iwamatsu.x90@mail.toshiba>
Message-ID: <1387133066.30209.1797820298795@webmail.strato.de>
In-Reply-To: <ayhEZuqxOeJhXLq9@duo.ucw.cz>
References: <506124872.6332.1796885540387@webmail.strato.de>
 <ayhEZuqxOeJhXLq9@duo.ucw.cz>
Subject: Re: [cip-dev] Request for review for 4.19-st22, 4.19-cip138
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 39784
X-Originating-Client: open-xchange-appsuite
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 02:31:55 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25450


> On 12/20/2026 10:11 PM CET Pavel Machek via cip-dev <pavel=nabladev.com@lists.cip-project.org> wrote:
> Some more reviews below.

Thanks!

> There are spurious changes in comments (like
> bli->BLI, " "->"  ", etc.). I believe we should not be doing
> that. There are also spurious changes in code, like adding !! when
> assigning to the bool. That's not welcome, either.

While reviewing these I have already added language to forbid changes in comments unless they are factually wrong, and was going to do the same for whitespace. I guess adding coding style to the list would be a good idea as well. Maybe even spelling. I'll have to investigate what works best here.

CU
Uli
