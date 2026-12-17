Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2793.1797530650713289503
 for <cip-dev@lists.cip-project.org>;
 Thu, 17 Dec 2026 10:04:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=B5p2SvHi;
 spf=pass (domain: tuxon.dev, ip: 209.85.218.48, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so193465366b.1
        for <cip-dev@lists.cip-project.org>; Thu, 17 Dec 2026 10:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797530649; x=1798135449; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o+vvej5rootTqUz00WylqTPoqjH6pI6GpST+a3immlg=;
        b=B5p2SvHiGKdKlnSuT3ED7MuK91Kz4mnltG+EaIIUAOjOPhi2keZPKLah0u++aKST/M
         OY51igqXMHEF0i45QPPDHg2Ss/Wfzz36oBDAa990/azimq5ZHNKkoOdIrAyfN7TqOdgO
         z+8LNWI8TFb4ht1SjZnrqAMUC3Q/otc/slZgnMvBx8OdyaaLiTCKibHPHXJW/m/kTfT5
         Myp0lKihN36Prfet9gL6LxWh9zsL+5nzvjaTBhETRV4B+84riw6GumjNC4m35lEgLSQR
         7hfBxTjBwjqlsWh9s3BZpZjy7iokTA/DCmU1vHlCa7JlG+0HwwVizlGS/Juomonlwgk+
         VA/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530649; x=1798135449;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+vvej5rootTqUz00WylqTPoqjH6pI6GpST+a3immlg=;
        b=QmTahYizNJhiFZFZ2yixV1jJwGSvIYzhzz6ZtLZSzVL09nhzPfKrjapUkPXQpt9HHG
         BT5NoixTgmU5WpDCIQJh4ikVs3Hl2QdMA9Xk4vTrhJz5qftrn9jOWjRF+F3EzI8l8SkC
         sZ5oYD096HttV+PXEF6MFdKX87QmoecR3yw5RRrrQVOgK2fXmPexuoFVeJqNZ5yvgW4u
         41XftQvJQMRs7TD591T6IiPq9MEIxvtKE5yErgief75Lrg4ZYUvEDmgslARXap1E5HHr
         24JfIDORJ03nKOllxPgYq6yHAlItrEncsjiqOYnbINR0Jc3gE/pYzQSzggtxXmr6wehp
         aABQ==
X-Forwarded-Encrypted: i=1; AL+hErElERMJY+GRsKXlerRVakaxxhxpfOM2V07SIolk2Jw8/UnLu/LYZWecjo6m0Yzp/ZZMWUjPbFJ7@lists.cip-project.org
X-Gm-Message-State: AB4q+uGObN1ANl6yKlokiatAnVod7kSqYjeFqfqapDzExQ9GRwfwFVPa
	rzHIvkU5sGJixvcLArG0xaA5VU0y8gJTa/6BiL64LpheUbu3U0XrUeP9L+1jwNOSfw0=
X-Gm-Gg: AZFdTZeZWmfRGNLiib8KF3aOVqKxGuv73cfo6fgYBBrAyr+RIKJgdY/Gu3XZmpLNpQd
	2kyCuthGbtGiCqm6IZDqlHRbtJuOhZhxo+49DIQ7o6GWGW5cmtiwW8JTn2fIGW8Tm65pv9zzqZV
	mkYxkznDAj6HFK0/Ck0JKBLVJYn9jCa9TMwxjBXNmhGqc2saKpSSertNTrGvu5mcj4O9BcSO+fv
	H/T/WAKB+k+Hu8QN732FiFLPqnul0eDIGQBjeipyXOQ0JRT0pli7v+uI722ORB5E0r0TT2UZjrA
	D1MTcPJ3o601XTszY37dG7M3S0lPeP9dd23NqArGPwxdO2qgG6OHPVQHjhAr2qVIlufyPtvp+cT
	4SBEvickEdJCBHUxLF40tcn04qUBTT9eRSmdGDpS/cIfcKIyE8/SL1fFYjyNbR8aAfhcfShdo9d
	cxzUAWWxqcpcYit5CYE1XgLBXE0NiXFaePaW5kdFh+yFznkS0ibrEB2Q6wlp2dIcy37jRVtjRIh
	WwYtPIte3nQDuCMCtKeBEjBb67sl8kyHMrl7UQ0i5nhhA7aBeYgubfAIBP0zRdJL+Wspxxf2V6a
	sA47vD0TFRYJJbYIWZoK9EEHakkfcds/j4uJceU1PnEJANAKhIVSKjJNiqVCQfNFmd150j+VJiz
	fZ0k0
X-Received: by 2002:a17:907:3f9e:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c56a3853c48mr194618166b.35.1797530648643;
        Thu, 17 Dec 2026 10:04:08 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1bd9sm199573066b.42.2026.12.17.10.04.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:04:05 -0800 (PST)
Message-ID: <e8729f00-37b8-4b86-9888-f7829322ff13@tuxon.dev>
Date: Thu, 17 Dec 2026 20:04:04 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.1.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext
To: Pavel Machek <pavel@nabladev.com>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, cip-dev@lists.cip-project.org
References: <20261212062000.2364217-1-claudiu.beznea@tuxon.dev>
 <ayQRd1ACOMSOR0RZ@duo.ucw.cz>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <ayQRd1ACOMSOR0RZ@duo.ucw.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 17 Dec 2026 18:04:15 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25437

Hi, Pavel,

On 12/17/26 18:44, Pavel Machek wrote:
> Hi!
> 
>> When i3c_master_do_daa_ext() was introduced, commit 015fcf330c29 ("i3c:
>> master: Fix recursive locking during device registration") had not been
>> merged yet.
>>
>> That commit fixes recursive locking during device registration by moving
>> the locking around the i3c_master_register_new_i3c_devs() calls into
>> i3c_master_register_new_i3c_devs() itself.
>>
>> Drop the locking around the i3c_master_register_new_i3c_devs() call in
>> i3c_master_do_daa_ext() as well. As i3c_master_do_daa_ext() is currently
>> called from the resume path of the renesas-i3c driver, this fixes the
>> following deadlock reported by lockdep:
> Thank you, applied.
> 
> I added "()" to the "subject" line of the commit to match 5.10
> version.

Thank you for taking care of it.

Claudiu
