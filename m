Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.69180.1797226854098838021
 for <cip-dev@lists.cip-project.org>;
 Sun, 13 Dec 2026 21:40:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=THjSq58d;
 spf=pass (domain: tuxon.dev, ip: 209.85.128.54, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so17111665e9.1
        for <cip-dev@lists.cip-project.org>; Sun, 13 Dec 2026 21:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797226852; x=1797831652; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NJhz7lAcS50Y4HJNUNlDO1x0QzZ+IEqzmIFDDcRcgU=;
        b=THjSq58daIQnpswfSc+rmnDx2Kt35WhRBrPOVpYcLITaIP4MoRFDt3eWOFGOnGYACM
         lUGOfrNehls6zbaa/ZtVMrKuXqPIW6GHDGBfolXaVkj0uQ90PabO0DLiaJ5xf1c24hp+
         pIy52de1fVBejOOXumCJ47g4BOR47FVNH9+B1w7VtlxkMm1mXNKumYqjYiBuu03RLTVW
         f48GNc+O1dReLEJrFNSYzgpKPh1T+PW2oqGyYcusJC0uTUJdqJ0oxdd6tB3BtlAS8DfJ
         /9vI0jBh09pOMhz1somhQARta5ZNNnXu2UpwVn4bdb7k0UhWomaSGR3MlMzC9hggj6FC
         bcqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226852; x=1797831652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NJhz7lAcS50Y4HJNUNlDO1x0QzZ+IEqzmIFDDcRcgU=;
        b=Ox6bwGgr1TvEPITKnjsI0pkpz5M9MUON+VlHSiQ4Lym81FIrXkXR6N61ZrF/E75hOh
         AuP4222T0kpkHkxtcd6rSE3LwFrACOhRuKGULxHjmG6EKXvNKCJr6CODT4wjb7zT4ynx
         YMTRtB/phFbzXdx/cZoZE3/XlXPw2EbxRVMI7U+M1i6JEHYBx1xheXgoVwIFJcU/5Wqe
         +P0PXMj6gMSC9/adHAJEoPNIvjXHUp1k/s5DQsSF2VrodC2Z+/yzmLV2F8riW+vArCmq
         oWsUa7HAVWBdn/zmE5+ZgjwF6E9NUpn0EDwRFjqzf++EmdmZDoiTEOHl9NtNxKPezXUu
         K+4A==
X-Forwarded-Encrypted: i=1; AL+hErGdqk195hsz+xJQQIHycCgspSC4BXemwWEaMPe9B56cvty/KegBKFn7z5/Kz3i21adolYv1W8q7@lists.cip-project.org
X-Gm-Message-State: APuU4Z9GZfDBKShjHWO8f+jIvPMf4NcZ29sQiIXCa/O7MWVKE558SN7r
	Ld9OI32lcL2i6Htw2vZUcaS1ZLTDxG0rHORRtbvCGgNMpefoxRAhtfiwOpj2sCDFICU=
X-Gm-Gg: AZFdTZeHQCFZ9Me9HdL2Ef2L8UGb5hxJq6g/V/J6D39eAp2hjNPJC9ztA+w6F+5Mbq4
	mslGSHQ6bSLflyxl93qIlLrpNMBbGZBXpRT6HA7MRQN1Lu7/y8BH00mTLURDvTeCXbygTRNGjkn
	5LggvyHspaVhsHM6WM1o195nH8P1iEHOyx709S9cQJksygwRStxqleEPVESPDzwbLswT6g3lOFR
	LWEXvqf3nOktZ0hCNJU+3XYlLXAbvJKs8vZFpmN0p6nrodhjLn+M81Y3vqUOKPhBUI1PTUueO+D
	4+0aRuUgBRpLrNl/8gX/U7YojNF/n9q7R5IeFce6U1uZoWzdUgxCtpECi7ikWfqTFkC9RPDsOq+
	DwFIoRbgze/wEDnGZXzQvGXJ7MR6WKYqTMMMtFPFeXiFdvengTkgV+T/7p/kLqDmE5rnl04n+XS
	YwHOsXqPAlMwZ23u5KjpHXtzk1a/AZPCVOIx81W31RLokCgrJEUrQzm3hzBKi+7wrQBjK1mDkmk
	JWGGWZwSJ6bit/1lOq0okSkb2sBNtPCh3GMNK0TpsFBsN24LfsHdct2nBB+IyqoiBuGnE7PUV+o
	qunAal5HPwbvdjuxsuGuR0q+6XKnucfd6R9T
X-Received: by 2002:a05:600c:3f16:b0:4bc:2c02:7489 with SMTP id 5b1f17b1804b1-4bc34d57a8emr93726685e9.20.1797226852145;
        Sun, 13 Dec 2026 21:40:52 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.244])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm148354625e9.1.2026.12.13.21.40.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:40:51 -0800 (PST)
Message-ID: <74a5e47b-d8dc-4e69-8917-1af579be0018@tuxon.dev>
Date: Mon, 14 Dec 2026 07:40:50 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.10.y-cip] i3c: master: Fix recursive locking in
 i3c_master_do_daa_ext()
To: Pavel Machek <pavel@nabladev.com>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, cip-dev@lists.cip-project.org
References: <20261212061949.2364154-1-claudiu.beznea@tuxon.dev>
 <ax7ilFZe3917eRoY@duo.ucw.cz>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <ax7ilFZe3917eRoY@duo.ucw.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 05:40:57 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25367

Hi, Pavel,

On 12/13/26 20:23, Pavel Machek wrote:
> Hi!
> 
>> When i3c_master_do_daa_ext() was introduced, commit c46b1e20b2ca ("i3c:
>> master: Fix recursive locking during device registration") had not been
>> merged yet.
> 
> I still don't see commit c46b1e20b2ca ("i3c: master: Fix recursive
> locking during device registration") in 5.10 tree.

I have the following on my tree:

git tag --contains c46b1e20b2ca
v5.10.276
v5.10.276-cip81
v5.10.276-cip81-rebase

Also:
- CIP: 
https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git/commit/drivers/i3c/master.c?h=linux-5.10.y-cip&id=c46b1e20b2ca5d065f0e545ca2cee295643484da

- stable: 
https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git/commit/drivers/i3c/master.c?h=linux-5.10.y&id=539a7a7f27145fd18e4883ce30f752252f8ddfd5

Am I missing something?

> 
>> That commit fixes recursive locking during device registration by moving
>> the locking around the i3c_master_register_new_i3c_devs() calls into
>> i3c_master_register_new_i3c_devs() itself.
> 
> I don't see locking being moved around, I see locking being removed.

Is this better for you:

Commit c46b1e20b2ca ("i3c: master: Fix recursive locking during device 
registration") fixed the recursive locking by dropping the
{down,up}_read(&bus->lock) calls from i3c_master_do_daa(), 
i3c_master_register(), replacing them with {down,up}_write(&bus->lock) calls in 
i3c_master_register_new_i3c_devs() and ensuring the device_register() calls from 
i3c_master_register_new_i3c_devs() are not done anymore with the bus->lock held.

Doing so, the i3c_bus_normaluse_lock()/i3c_bus_normaluse_unlock() from the 
i3c_master_do_daa_ext() need to be dropped as well to avoid recursive locking.
Otherwise a down_read() is followed by a write_read() which leads to deadlock.

Thank you,
Claudiu

> 
> I see how that helps with lockdep, but I don't see why code is still
> correct after the patch. Can I get better explanation?
> 
> Thanks and best regards,
> 								Pavel
> 
>> Fixes: a75484e99b08 ("i3c: master: Add i3c_master_do_daa_ext() for post-hibernation address recovery")
>> Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
>> ---
>>   drivers/i3c/master.c | 2 --
>>   1 file changed, 2 deletions(-)
>>
>> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
>> index 0f6e7cad1100..14691f1008a9 100644
>> --- a/drivers/i3c/master.c
>> +++ b/drivers/i3c/master.c
>> @@ -1614,9 +1614,7 @@ int i3c_master_do_daa_ext(struct i3c_master_controller *master, bool rstdaa)
>>   	if (ret)
>>   		return ret;
>>   
>> -	i3c_bus_normaluse_lock(&master->bus);
>>   	i3c_master_register_new_i3c_devs(master);
>> -	i3c_bus_normaluse_unlock(&master->bus);
>>   
>>   	return rstret ?: ret;
>>   }
> 

