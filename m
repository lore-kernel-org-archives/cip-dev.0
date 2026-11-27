Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5768.1795817991047336346
 for <cip-dev@lists.cip-project.org>;
 Fri, 27 Nov 2026 14:19:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@certik.com header.s=google header.b=MFyc4R8C;
 spf=pass (domain: certik.com, ip: 74.125.224.53, mailfrom: dickson.wu@certik.com)
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso10034568d50.2
        for <cip-dev@lists.cip-project.org>; Fri, 27 Nov 2026 14:19:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795817990; cv=none;
        d=google.com; s=arc-20260327;
        b=PUBLce4laJCi8uT8REbwoBWu9pZwikRFOPIHx0MaESkd/B21dWC7tzeu9cYK+ze9Dj
         P9Cgw8FkdBgvbodBZeRzPeqGhnO5dXAUEQ04UhadUkh9wRnZlN9Ppttve+mArqJjy0lw
         l77mecO5XB1n3GJHPKenwqN3Cot3+EAFLEuHvW7B7JooDZGOUXrehm+nANQQlZlRJVzT
         6qqhcM4d+TTXQRTj/X1Jko06ppMsmbzylj5VMbWB6Cmwwrq6EkueogqL4AEmtkTPBlyF
         FNdS6ta5cuoBl4wzEhc3Dd9LjNldgZhmwvU64iY3Y5jqO24KTixIKw2sPOcJ5Al+wOE/
         5n8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=tbApS0WijUjzsq3VfJRl8/I46amztfPHNmlj5QvfZSM=;
        fh=R0E9wNUQ/0n8Ahj2jaJVJ/Rkcu+YIThxjiwVj6fBTtk=;
        b=pL6pJ11l1eos4LorXtVBm3rRubMcbF+udVirYtmrrB7Ot0pF8PJl7a2xfC56b8oo8/
         TTDj3jh6cC94D1CiApmjPQMbFHU4sZn/71c/vEJnLKNMDa4ivxDvmmfwF68DVaQzxeQD
         Oo6AHsbdRCv9E/iAFrQYMdcRNVAd6W46AHoX96eutVzUtOI3NX0nbbQd1wHNBA9SDpKE
         8cFZ/rvAUG5OojX5de5iYJhesSSb0nGECqTtFFJytz3AydQsA6hmxjxgDMn9BpwbIyQz
         d5qfV5GGQjYmvO8LOGS464PolQO20CRNLE7BUnh2EfIRo58i8+lmvxwnopp7avAHTZ0D
         GmTA==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795817990; x=1796422790; darn=lists.cip-project.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tbApS0WijUjzsq3VfJRl8/I46amztfPHNmlj5QvfZSM=;
        b=MFyc4R8ClgdKW/h3wIZrssokZ9QdU7WSmH8a1Hip2AL/i1FV14c54M7qY6Bwcc21BM
         qDQ0RraPqz+1ljHx4pmRlqFoClinjRV7ZzdShoc3g27vlBPluKdf5JkWiYYguCJ6e7Tt
         N5RaEo7WXuqWQ0ybQobClZhrbi0L/y6wKDtdI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795817990; x=1796422790;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tbApS0WijUjzsq3VfJRl8/I46amztfPHNmlj5QvfZSM=;
        b=zYev4P3FAATT+2CXELtl7SDyu0VXl3zOzIiWdRKApTPJh7FUVPDY5h+i+x7VIHArUI
         j8FYM0gGJIINOAZPK8HkppOCD8+cYdy99OjYcf9GrqDZER51RhTbU4XiYXD/0T61c3dq
         aZcxA+rnrCxfJld9RRgSUdmTi80VR/si3kOGishlCv5fQoBedaNa2XJpl7ekox8EPtTG
         bUg1tTsv4Kau+JrqRthOxNEvt0t7r9ZV305Z34JlxZl6WFS9gQTTziDF0w/53oJ9XDNI
         DQNXZhHYroFN7/623uGaY4pSXgwudM7J62pft3zYQoSeDTGOW33jhSSMKTk+eFVekXlS
         GkQA==
X-Gm-Message-State: APuU4Z8IMkBetNcg0RpkrAFEyHAiDLmy6W75zlKf+0LzlzjY6jBeNQUG
	U8gNR7TKVqLgFdRV1asrtVGvKlREl194SuKBkHjb57238Nui4K0HqGqmMYBWwZvqa7/gB773CZG
	1xkC6MyV081QRd3G+sRsDqfy5BUQYDO/jsJmu6NZojA==
X-Gm-Gg: AZFdTZf54LGafIcsM4NQcPTIEONVR26UT/Fsl4H56100B8Br7Ll7Tpq6GTtX/xdEdpe
	CsDqG/Xx4OqOLm57YRQeK92DLFK/Xapv08dMrymkzipUaiXhiZP3125LBkwDJVK88es010nsRf4
	wR9B5bzUBitXFFHtGnn/ezep2GQdZlUFK7AmoMHa5to4qv38azyqwO0u0HC1HNONTq5ZfafJEp5
	rNaKHSO7MUe0imyC/QuvXxOPPnXTcur0TY8hR+fkuMHjP/LktPogy6w3QaMakHEO9dkCu0Efwjc
	sGsPqB/wpRNMWLPX5Kw4L377SGHuM/ZJ/tBDs+phKuenTZnwKxl/99KiWAbx3waAcjnRiUkAAxC
	idhAwkjJGjv0SpDelYOoat7WYTTQk8cAQykre9nluFN9XN7pZiri/qkidSen6/jYn7AjyUAoVzm
	M+2biaxzwtNd7abG/Cpns5uKtHgF+oSGNmeGiRpDWwSWAxdgkh14u9sgW+HgWHeUqOVDYCSluws
	rMg38eYzVvupjQ8Lq1+XQ9GUhYDHPkF15qmfHANmqUB0+lbL8NU33o46g==
X-Received: by 2002:a53:e3cc:0:b0:67c:f8c:228c with SMTP id
 956f58d0204a3-67df44bb47amr6598196d50.140.1795817990004; Fri, 27 Nov 2026
 14:19:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 27 Nov 2026 16:19:49 -0600
MIME-Version: 1.0
In-Reply-To: <awn_K39uYLTg9DWv@duo.ucw.cz>
References: <20261127-cip-cdns3-510c-v1-1-56e5faa149b9@certik.com>
 <2026112729-zips-gargle-7886@gregkh> <awn_K39uYLTg9DWv@duo.ucw.cz>
From: Dickson Wu <dickson.wu@certik.com>
Date: Fri, 27 Nov 2026 16:19:49 -0600
X-Gm-Features: Aa3M54pApVHAjr4tL-AXMrpk1mjexcurifaA53kD1Y16XS-LneTwAO_Awjaz35E
Message-ID: <CAFaZ9eqp+wcnP=phoPmyBoeZQP5mfMw9ZDODwSJqkNb6_hxSZw@mail.gmail.com>
Subject: Re: [PATCH 5.10.y-cip] usb: cdns3: gadget: fix state inconsistency on gadget init failure
To: Greg KH <greg@kroah.com>
Cc: cip-dev@lists.cip-project.org, Pavel Machek <pavel@nabladev.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Ulrich Hecht <uli@fpond.eu>, 
	Yongchao Wu <yongchao.wu@autochips.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 03:36:24 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25242

On Fri, Nov 27, 2026 at 10:07:39PM +0000, Pavel Machek wrote:
> Could you share some kind of motivation / background why are you doing
> this? Do you have product using -cip? Or is it just AI advertising?
>
> There will still be 5.10-stable releases, no? This is not -cip
> specific, so I'd preffer this to go there.

Hi Pavel,

Fair question. No product on -cip, and nothing to advertise. I'm a
security researcher, and I've been going through security fixes that
reached mainline and the newer stable trees but never made it to the
older ones downstreams still build on.

I was sending the 5.10 ones to stable, but Greg said on stable@ earlier
today that 5.10.y has had its final -rc and won't take anything more.
That's why I moved them to -cip, since that's where 5.10 keeps going.

If these aren't useful for CIP, just say so and I'll stop sending them

Best,
Dickson


On Fri, 27 Nov 2026 23:07:39 +0100, Pavel Machek <pavel@nabladev.com> wrote:
> Hi!
>
> > > From: Yongchao Wu <yongchao.wu@autochips.com>
> > >
> > > commit c32f8748d70c8fc77676ad92ed76cede17bf2c48 upstream.
> >
> > There's no need to send cip-only patches to the usb public mailing lists
> > (or any other lore.kernel.org list).
>
> Could you share some kind of motivation / background why are you doing
> this? Do you have product using -cip? Or is it just AI advertising?
>
> There will still be 5.10-stable releases, no? This is not -cip
> specific, so I'd preffer this to go there.
>
> Best regards,
> 								Pavel
