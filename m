Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2522.1795805531309986638
 for <cip-dev@lists.cip-project.org>;
 Fri, 27 Nov 2026 10:52:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@certik.com header.s=google header.b=dWBMZ5VR;
 spf=pass (domain: certik.com, ip: 209.85.210.174, mailfrom: dickson.wu@certik.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so6663848b3a.3
        for <cip-dev@lists.cip-project.org>; Fri, 27 Nov 2026 10:52:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795805530; cv=none;
        d=google.com; s=arc-20260327;
        b=IWR5SAlTq/PZ90TysiKRdgXePRuvlq+y0V+vTaphGQKDbDP4v+DB9N740t7VCg/jjx
         2kAwyi/ZtRe6f7/TX0Yn3WRUymbR7L9zf50qIcTV+oy8/+dL0LgLlJA6lVstWPVaRoqi
         XVO/ElpfEOVdrNTfTDNK5joxpyO1X8uti4VxQl9GwfiTKtKZ5IM20M75d9vD4JGl29JA
         wisUnN/xGn0Jqa3rmDPZNDupWoTPZ42OVOuXHn/Y4nNeT6ZvO9pjGIlrpiheBZJXMbp2
         bJPtu1ZDnWZa/Nnre80OigeMxTz0s08rYBh5G34Xtl1xbCnzzAvbTOfYT8ACt3YmOX3z
         wMQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=q93v57zPn2xmCbL5Y+J1Q4E4wvK5vAu0gKbayenJJrA=;
        fh=R0E9wNUQ/0n8Ahj2jaJVJ/Rkcu+YIThxjiwVj6fBTtk=;
        b=qOu/QJCSQjF9MOIqJftj2dNaP7RrPqC4RzU4H1mELL2UL0X24Fq0q3Lo1sVzJJ86c5
         bGCe4dPOYXeaCLh2X0W/X9eb6lNSxoKNHLLviF2hUQxu5yO07CRktl/eDKX0Olr4Lbj3
         jLzC7xxIr5k8GnHS76mMox1of0o1qAvFXBSF6NDyXlzXN7ims6TD72YXlQSKCzFeSZ9n
         qPrCuFaR+VL2wqkDRnNWEaI6lmnFbvzZGan3XamklF0ezJJaSo7iXN0vuTP5JBPSTlnu
         t5OVL7Uvc5la2CD4tEJludp6T3YvxF4zV9Z930aUHjXJRRtKakfOJgsx5QP8RWUn1RFV
         6/iw==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795805530; x=1796410330; darn=lists.cip-project.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q93v57zPn2xmCbL5Y+J1Q4E4wvK5vAu0gKbayenJJrA=;
        b=dWBMZ5VRUJja+P5iQ5YtUKM3qSs04WueXsw8802tFGk3qyrnY1wUG3ZmfOqobls46L
         ycmGFZncqZ2oWMN9hd/QuhnlfXxsIFQW7xlNBcm2yQQzBd9rk94RZjY2HnGD4OOlhK9D
         qcg+pM8ic3lrhXAKJYrMFp67KCe53QHKzrd2g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795805530; x=1796410330;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q93v57zPn2xmCbL5Y+J1Q4E4wvK5vAu0gKbayenJJrA=;
        b=V22p1aT93+VPZUXR8AJIIEiAV2HC/I3eXdUTPumPJEaODqvC5PEiJ8XBXIwQ9BD1jO
         OlwMyP2eJzilIaH/8T10DgZ1DvxIr2ziBigCKi/THM4ahEPGI7br0irIEM9feaPmBU03
         WvJC9ulYw7P7PnfAsmdsfbxpB274qMwnE/k1GsSiYUq2dkhFe7iHi1AU1Qw97ZLeYuvs
         A7x6ZCAIKzeZDJmSiAEFoAnHqhzDUYioytfUIZaBuk/Lne+qbkvdSCUsbiqoId5Cd6iF
         V5rDXVFXYvCahOu2egYhqF38zjpOVb8ax/LPRP0yVmsTlTqgQ04d6/VHvnRSceuSKUyS
         nUqA==
X-Gm-Message-State: APuU4Z/OVueYMxlXAyV1PGEPQUBKNqgm7O7CwIkbxMrLhXV0YPWnzVQO
	9kHk14B/NXNjp2jmXLx4ckjNw/DW48IE06pNF1JD4d+PuSmFxmG0zk4V1H+/boPmMd2O4nVPXlA
	zX5+HSUURFFjlCnZt0fRRX36vzHU9JPV1hI6auzgcVu7kg8qDyeCKzpWoUA==
X-Gm-Gg: AZFdTZeopJez2mLB3hXwmQL3ZZroIWxDv/rALGWuoR6C3eFXQo9mgwFMXQ23lEtTLbB
	z1MNResLiwxPhTAf68Vc3ufegjZ9gMBKegoj9zvda8vAN9YLB51ZIYqkteGZ1/1RFtCt8Gfm21H
	o9bc/4ma/LiQlPSBtaD3ZJgSFhsgv6QEPBcc74aCn4Og1/aJKYbq9jRMoYxhXaKZGqjz8NHkG4r
	mZNePi0aeAo31wMyauUghO17s+3Kj2G0kP8Uaokkc3k8aYHftq/e6DU9M6IGWExGVjYHdqHjXJU
	uV07LdgSecnN7uZ8nhsU7xb1Uf1W4nmuO41PXV13TFD/g8tivUsvRW7zrkIurw1WF4Hf5J6OYR5
	MCusJrQ6qaFUbE0d+vRyVj49eCXiKQHV4Fw0UJsBzhbn4XkYgfQCAswuzm9EB7Kdb9T6sxec90P
	21hM+ZhhqG17K59PUQgUnKGvZ4Nw6nr80X1PK0oF5O3I4qo/yywqQ3/9ShPFFMZ6b0+hrX2IhoQ
	sqvPFeWlA4wltedIikF5wEtFXoZLY5B8wMx
X-Received: by 2002:a05:690e:4007:b0:679:c803:98d1 with SMTP id
 956f58d0204a3-67df452b36cmr9214072d50.152.1795805218571; Fri, 27 Nov 2026
 10:46:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 27 Nov 2026 10:46:57 -0800
MIME-Version: 1.0
In-Reply-To: <2026112729-zips-gargle-7886@gregkh>
References: <20261127-cip-cdns3-510c-v1-1-56e5faa149b9@certik.com> <2026112729-zips-gargle-7886@gregkh>
From: Dickson Wu <dickson.wu@certik.com>
Date: Fri, 27 Nov 2026 10:46:57 -0800
X-Gm-Features: Aa3M54o7cosuMHt-QWhs8eHEQtBjHB9Qd-qez-EhtP8ls-KVf4RuqQcvKAY3A2M
Message-ID: <CAFaZ9ep6+cQud2+ehFevnv70+yhpmqiTD6iEpsFMBmkUjMcnWg@mail.gmail.com>
Subject: Re: [PATCH 5.10.y-cip] usb: cdns3: gadget: fix state inconsistency on gadget init failure
To: Greg KH <greg@kroah.com>
Cc: cip-dev@lists.cip-project.org, Pavel Machek <pavel@nabladev.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Ulrich Hecht <uli@fpond.eu>, 
	Yongchao Wu <yongchao.wu@autochips.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 03:33:34 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25236

On Fri, Nov 27, 2026 at 01:11:56PM +0000, Greg KH wrote:
> There's no need to send cip-only patches to the usb public mailing lists
> (or any other lore.kernel.org list).

Ah got it, sorry for the noise! I'll keep the CIP ones to cip-dev and
the people involved from now on

Thanks,
Dickson


On Fri, 27 Nov 2026 14:11:56 +0100, Greg KH <greg@kroah.com> wrote:
> On Fri, Nov 27, 2026 at 12:18:44PM +0000, Dickson Wu via B4 Relay wrote:
> > From: Yongchao Wu <yongchao.wu@autochips.com>
> >
> > commit c32f8748d70c8fc77676ad92ed76cede17bf2c48 upstream.
>
> There's no need to send cip-only patches to the usb public mailing lists
> (or any other lore.kernel.org list).
>
> thanks,
>
> greg k-h
