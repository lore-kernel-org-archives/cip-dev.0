Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77925.1797262547555097339
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 07:35:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=lmqcq34S;
 spf=pass (domain: tuxon.dev, ip: 209.85.221.42, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1676444f8f.0
        for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 07:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797262546; x=1797867346; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1IQLY0ZMq2mNaQTwuR8aBQzEedUMQnv1AOsq7D6/lU=;
        b=lmqcq34SHAAPjXnJ/C2rCywLZoVMhlWCuzjPrGBdKkVoPFWfNgfQiXmXqXz1pB3LFQ
         ZA13dua/XuKtimbRi9bLT90txOBK8ky9q7MhinsyX5wce8hJK/yKjY6Na6YmLupiFd8H
         OtlXQBkRoGqUijq6hMnMl/xt7eI7XKETGDkl3U+kko7dLtcFfdueq/oouMc0/sLoPV5Y
         U28qeyk/QL5IumfI5XR6cApn36C1mNLPfHU2YSr2hRRCkdEJ9cyesOtWbasDdwtg3Hcm
         +FitypbjDG+U9rUeL4wYWRuczrR3u8MqNS1PekN15V7RzPL4mTiP35ZftqRSnzLSGdXK
         g86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262546; x=1797867346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1IQLY0ZMq2mNaQTwuR8aBQzEedUMQnv1AOsq7D6/lU=;
        b=x2y0+GomN9PMtZ98xUJga7igqPWoMyXXq55QjF2sYPd2+I+QAKH/Mw5b4m+D0TNZhv
         NSXMzICAhowBK1ZFMnEzQ4L+dqNF88/u+wQoDsz1z6NCBUV8Yh3/oOASsSONazRhU6vx
         2GPcaeMIitZ4MgTMnWm6zN+BR6isKiKxYeOHUK6J1OyjPRvRpeWjm3O1uUT2QCxfZGq2
         j+K9Vp15WnTseLSJyYc7xD69HvUN4K9bDvv/cIVZL0Ak9agFzb+HBgfedLnU5lcvxkHA
         EibS/fI7m5QDajDnw27WeAY5vsgipXSw9bh27BDqxhIeGztVO3CpHEODelpjPRmbqBwM
         1ncA==
X-Forwarded-Encrypted: i=1; AL+hErEyy4boG9QD+9vDbRLZ8ztzRRGuW1WCcwWERAlOkl1aCPy4nYkdPjy13AU99xn0Pkkbn1cGB2Fz@lists.cip-project.org
X-Gm-Message-State: AB4q+uE7dmW4X0GhChTIkBQypMXig8zLFqbAak8VNDxidzZusMx3jNuQ
	/CvA9Ue1X5rXQyPuB6WUSdAhIjqhudu/OQS8qKjJvGdqIbkKdrPXCl+NWj8jQ77tag0=
X-Gm-Gg: AZFdTZdg80L4aExut9hSfxORyiPgIM/gdrMMzwyqz6WfHalAC8mxD1aoBwX+q/62/qo
	EHQVbfqNBPhMCBmuSVgWVQgDvWpD67fLbWwW0a5lIVBDNiTk2x15Adgwls9DN2fpj0hzMXYy4mV
	Xm4GXZtlt/H1r+xcyiCJZ7b5pv/iFfKXoz/LE6Qxwy+8P1Y868GI4RdxkpNpxtXmZhlK8EoReRu
	TVye6k6vsAw6e3EDVgodlwLrUcfA7SyeWvvpNCicOjFUKz5AJENR2ChI1w1+pWuzh3kFxMneWvv
	eKtaemIzI3AUPHa3MuzqBCp4sIPyyXNiDJLOhIYfugM+VG6AWJ2umNSBR9qXNICiTsXrZBrDiCy
	8iGvNIf6+Fx6eRGMcvuuFv70f20SXxwjApCiV0cekRgaQIs4jpb1yuw39T56gzQt8p1obw8+YuM
	TF2hwvC1UlR1UPmqoXIVk8vFdNPvdrYA/uwVKwQeUq+HJzJQDx6aqgv9Mgg4LyJb7qM/etoSvsU
	GdqHgE9SwDE6KbdtzEGcAPQJHikt+1TF3JmOzNQ3J1dzi87j6cxyOz/O/zb1MwTBGoF0XNwOIer
	1QVyhB7QxzGPQVTssNcIaUfGQi1yCYREAlC6
X-Received: by 2002:adf:eb48:0:b0:4d1:73e9:44c2 with SMTP id ffacd0b85a97d-4e4e894188cmr10690597f8f.54.1797262545886;
        Mon, 14 Dec 2026 07:35:45 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261695sm10891532f8f.48.2026.12.14.07.35.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:35:45 -0800 (PST)
Message-ID: <6a4195b3-faad-4390-bead-c245a6ae0e05@tuxon.dev>
Date: Mon, 14 Dec 2026 17:35:44 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.10.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext()
To: Pavel Machek <pavel@nabladev.com>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, cip-dev@lists.cip-project.org
References: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
 <ax7ilFZe3917eRoY@duo.ucw.cz>
 <74a5e47b-d8dc-4e69-8917-1af579be0018@tuxon.dev>
 <ayAGgck7fIswswS-@duo.ucw.cz>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <ayAGgck7fIswswS-@duo.ucw.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 15:35:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25388

Hi, Pavel,

On 12/14/26 17:08, Pavel Machek wrote:
>> Commit c46b1e20b2ca ("i3c: master: Fix recursive locking during device
>> registration") fixed the recursive locking by dropping the
>> {down,up}_read(&bus->lock) calls from i3c_master_do_daa(),
>> i3c_master_register(), replacing them with {down,up}_write(&bus->lock) calls
>> in i3c_master_register_new_i3c_devs() and ensuring the device_register()
>> calls from i3c_master_register_new_i3c_devs() are not done anymore with the
>> bus->lock held.
>>
>> Doing so, the i3c_bus_normaluse_lock()/i3c_bus_normaluse_unlock() from the
>> i3c_master_do_daa_ext() need to be dropped as well to avoid recursive
>> locking.
>> Otherwise a down_read() is followed by a write_read() which leads to
>>>> deadlock.
> Thank you, makes sense. Does this have equivalent upstream commit? (If
> no, why?)


The patch proposed here has no equivalent upstream commit because 
i3c_master_do_daa_ext() was introduced in v5.10 as a separate API (though commit 
a75484e99b08 ("i3c: master: Add i3c_master_do_daa_ext() for post-hibernation 
address recovery")) to avoid touching the existing users of i3c_master_do_daa().

In upstream i3c_master_do_daa_ext() is based on i3c_master_do_daa() and it was 
introduced after commit c46b1e20b2ca ("i3c: master: Fix recursive locking during 
device registration").

Thank you,
Claudiu
