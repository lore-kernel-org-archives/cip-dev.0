Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18623.1796151369906390028
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 10:56:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@certik.com header.s=google header.b=jx+B9YWk;
 spf=pass (domain: certik.com, ip: 209.85.160.177, mailfrom: dickson.wu@certik.com)
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d2b4a99d4so117098141cf.1
        for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 10:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151369; cv=none;
        d=google.com; s=arc-20260327;
        b=fSJLQM8y34uhePJp2v87QezTKuErTxY5zFtrdWO1elmBEazVxoAImY1mebSVIsohmi
         sOBR5Y7CMQi8RaWwYsV77QDHh0WJtys0LDKEsbWu13UmDy4B3ifxPEoMJjc1LBeK09vE
         viFbNAJE32FtpJvhRoz6lQ5dx8zT248VtVKflTn92k9AkwIGJv8ypd+QCfY+ZOq1bBV4
         8tEW2g0QOvWsYPjk22D7aUtslfHdGqdI3ScYFBzP9aGPymmJKA3MVYnGI4UjignaZREX
         7hl5XfRBuSp2cJqvtBZ/rCAa09bfMq7l9c102LzVbT+5s11CY53/ViuEYFtCzlA+bMpK
         bqZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=JPvtO2QAFGfLJ/V+oOFHl1N5qFLKNN8h3BIbzSNx/5I=;
        fh=vvQrR8NPizq3Ko7dCj+3AEf5yT+GPlqRNbPaZieMUSw=;
        b=h1XchH9BUd2HTtPL/BNNyGyNCQsddvm2y3Dnk7kH31+MkbiHpJjLa+dLZbD8+VRbEg
         nK8Zjih/FUJceqkm1l4qXnxbJjKObKJ0/ODOlXC+7TzX2MavIX2nMCp4QTkakVa7WFRZ
         12iHmhogOueRNJ+S86M7NdDSyQOpgPxeC3hzbMp+iy1aYnx7vgCwwh3SjfCgLD5eVVjo
         MRAfgtIUaHtLPdQcmVSOA3O39wlMyLNU0ZakMUr4TwDUIqPQFL4pu+mhxR+TFrtdRMZH
         z2Tb3qIjvEkigDOzCfFHv0c9uwMvMq+/dW+8tBE9BBeSAyLZLc+SxsPkd0eMN/I4KTXc
         Gorw==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796151369; x=1796756169; darn=lists.cip-project.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JPvtO2QAFGfLJ/V+oOFHl1N5qFLKNN8h3BIbzSNx/5I=;
        b=jx+B9YWkfdel3K6bfW5/0RWmw9jTfn8OeNWUfe7dTHaB0lYtcRkdqdVlDtq+hbLzrE
         2tIndPLbEjY7iAlS/vBxTgimBUjrNJt+xvCpVDNl8CqSfMxjrVuHpfBJvRCph7mX3n+C
         lor9ggJzpLZi7N1fV5Tmx0fLlK3VOaUXs5vr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151369; x=1796756169;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JPvtO2QAFGfLJ/V+oOFHl1N5qFLKNN8h3BIbzSNx/5I=;
        b=VryIm+QfzkpeAnGiR9F0xgq8ND0UEWQ0Dg9JRqzaL/kMLihLu7JSC/OSpqLDqZL2aq
         HIlziZ++olcHmt+3Uc1hDuqsJopinVINIC+Vhu+zy/5wXCXOIH/dIUwrYK4zcR15JG42
         gknm+Szz9/0ZwGl1vgnp9PqjHgBJ7VUebKHUq15RyZGITNUS6LuCtNtjp7fHdTs5uSeq
         v6kNQ0Fho8MT1PzJvwdZaYQd24UMzFa5wmUuE2aE3WdEZfie8Oy9I1vG3KYG364WmzCh
         FWCzZdQNJ34OFa1Rw6kcs/jrdVWqnu875MCeZXbnobuZ2n6O+oK2hXqSJFs7wiQ8AMXR
         rdxQ==
X-Forwarded-Encrypted: i=1; AL+hErElIcroDNry2qbeqbb/SVN4+5+LEjjaBURIyveZ2eb70wZFtq3LNhBJ0pQb2fQ/YjPVooNFYIUc@lists.cip-project.org
X-Gm-Message-State: APuU4Z/FgZTGeLzCg10kYs+wX0JMez2XEFJ4klNVNmKtaxdpBD18FLAz
	WS6tuNGSsgKeWfZ/2Pa4mCuLKmTh2Ovqz0oH7o484wZCcq319C3HQE0+oxazKkqOLBbWwbcX9T4
	JS79QOCbhiBStMhfIOULMUIk82vdYb6spLE8g5WwaYXChI/MgL+RUJS/rkA==
X-Gm-Gg: AZFdTZcDrQJQkdMF2wlxwfgU+vShESocTBp19SnbviZfSgx+MfKBAlBzXzGfg9ilBJS
	pISvlGyZUWsXxfVob0jC+9l7VwXD6fg3TIkWfsAzBx9dLi9qq+lVfS9G2TYxrP4abBw4kMHspS+
	zF/47Gq2Q3+j8+SSGP88Od1wd82lfGD4Zg4Q75qBhsSbO57DcWPaQs6MeTQhw8apzvmdOInmPwR
	UHIsb2Qvz9rpHrE41mdSmSg3rTEjuJrPcF9iCJnydviF/Dhv8XiyHutb4x64VzebqO67UoxDTLH
	HIPPPbNibW65SV5HwYLT9dAf3ApCsfqePLzmB4ynQg28W73t7erVQVQEArVwlmXta5SDjgyAa2b
	uJ41PqoacwHZMMo9KShx3Skpv7K1klZNyK4elr0KXVt8eUycVspj0SkfUgPfFpg2TA1kW5W8g/t
	Y7xJiY/8U0KcAFx+O5cNVezK9VPoWNrxZn31B2G81Y144uywvjG6rG36bWM5CH9wfgRfQF4YZ4p
	/8kvPymc7wh8fFgYy+yh89NLBUZ3NSWUGNS6Yk=
X-Received: by 2002:a05:690e:190d:b0:679:9a1b:1f71 with SMTP id
 956f58d0204a3-67df4410b99mr16026091d50.56.1796151006547; Tue, 01 Dec 2026
 10:50:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:50:05 -0600
MIME-Version: 1.0
In-Reply-To: <aw65yAwnicbSFB0m@duo.ucw.cz>
References: <20261127-cip-cdns3-510c-v1-1-56e5faa149b9@certik.com>
 <2026112729-zips-gargle-7886@gregkh> <awn_K39uYLTg9DWv@duo.ucw.cz>
 <CAFaZ9eqp+wcnP=phoPmyBoeZQP5mfMw9ZDODwSJqkNb6_hxSZw@mail.gmail.com> <aw65yAwnicbSFB0m@duo.ucw.cz>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 1 Dec 2026 12:50:05 -0600
X-Gm-Features: Aa3M54pwJP9zPjRhFQCI1r2gaOjMSfHYCtRBy-kptTe6x9z6R8k0rSkRYF3On4U
Message-ID: <CAFaZ9eqSOCEXpNS+tJM6o980kCa_Ob7jVLCiYB00MT5RkZTn9Q@mail.gmail.com>
Subject: Re: [PATCH 5.10.y-cip] usb: cdns3: gadget: fix state inconsistency on gadget init failure
To: Pavel Machek <pavel@nabladev.com>
Cc: Greg KH <greg@kroah.com>, cip-dev@lists.cip-project.org, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Ulrich Hecht <uli@fpond.eu>, 
	Yongchao Wu <yongchao.wu@autochips.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 03:35:27 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25272

On Tue, Dec 01, 2026 at 12:12 PM, Pavel Machek wrote:
> Ok, let me take a look. It looks like we'll need to start
> self-mainintaining 5.10.
>
> I'll review your patches, and likely we'll apply them.

Great, glad they're useful.

> a) only backport fixes for bad bugs. "user can gain root"
> counts. "random data corruption" counts. "root can crash machine" or
> "bad dts can result in memory leak"... lets ignore these.
>
> b) write one or two lines in the footer why the bug is bad. "malicious
> machine on local LAN can crash system" would be good explanation.

Makes sense, I'll do both from now on. Going by that bar, here is
where the four 5.10.y-cip patches I sent stand:

- net: skbuff: propagate shared-frag marker in skb_zerocopy(): an
  unprivileged user can write into the page cache of a root-owned
  read-only file through nfnetlink_queue or an openvswitch upcall
  with ESP. Worth applying.
- usb: gadget: f_fs: copy only received bytes on short ep0 read: a
  malicious USB host can make the gadget hand uninitialised kernel
  slab memory to the FunctionFS daemon. An info leak, so your call.
- usb: cdns3: gadget: fix state inconsistency on gadget init failure:
  needs root to switch roles after a failed gadget start. Please drop
  it.
- KVM: SVM: Inject #UD for INVLPGA if EFER.SVME=0: guest correctness
  only. Please drop it too.

Thanks,
Dickson


On Tue, 01 Dec 2026 13:12:56 +0100, Pavel Machek <pavel@nabladev.com> wrote:
> Hi!
>
> > > Could you share some kind of motivation / background why are you doing
> > > this? Do you have product using -cip? Or is it just AI advertising?
> > >
> > > There will still be 5.10-stable releases, no? This is not -cip
> > > specific, so I'd preffer this to go there.
> >
> > Fair question. No product on -cip, and nothing to advertise. I'm a
> > security researcher, and I've been going through security fixes that
> > reached mainline and the newer stable trees but never made it to the
> > older ones downstreams still build on.
>
> Thanks for answers!
>
> > I was sending the 5.10 ones to stable, but Greg said on stable@ earlier
> > today that 5.10.y has had its final -rc and won't take anything more.
> > That's why I moved them to -cip, since that's where 5.10 keeps going.
> >
> > If these aren't useful for CIP, just say so and I'll stop sending
> > them
>
> Ok, let me take a look. It looks like we'll need to start
> self-mainintaining 5.10.
>
> I'll review your patches, and likely we'll apply them.
>
> But I'll ask two things:
>
> a) only backport fixes for bad bugs. "user can gain root"
> counts. "random data corruption" counts. "root can crash machine" or
> "bad dts can result in memory leak"... lets ignore these.
>
> b) write one or two lines in the footer why the bug is bad. "malicious
> machine on local LAN can crash system" would be good explanation.
>
> Thanks and best regards,
> 								Pavel
