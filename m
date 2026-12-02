Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32047.1796200178085835636
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 00:29:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=T5TgFVrX;
 spf=pass (domain: tuxon.dev, ip: 209.85.221.48, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11415928f8f.1
        for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 00:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796200176; x=1796804976; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xYD/ya4O3FWNxw6cSkcMfeh3rW5QSHp9zAftTR+W7H4=;
        b=T5TgFVrXU6p8PWtya4sHZnv6H7fjX/mp9EkCZV6lFp4Bv4FgeyD/GBGWE3ka2AWxq1
         QUa0lEIkgDwJH2l/uvSuE+yKgTUJpVIKqqhhv+2hs8OtBLIOXnlpMZEAatDrNcNdojns
         CgjbNrKxGtyYP0OH2ZXVgjoW73w3/e6szaTDfAWgJkztRPRjNqaWIeZHrt52rsr4rn2W
         q5FXDJ6y+FloMBGUQHZhvhp81G9WFdmT/f/VK9suXbGrAhqZF3fvsYX7EXgnnWfpQV9T
         sdn5zVLQHpCslkqu3eGiBgohamGZry719+6AR/1+6hVaRbvBf2u6+d8n7YLXpfsvOlBZ
         +BHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200176; x=1796804976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xYD/ya4O3FWNxw6cSkcMfeh3rW5QSHp9zAftTR+W7H4=;
        b=bk4Yw3C797/6on3IrsemIBytEv5nDWTjsJkbzbmEGybx75lLSXqjjWBShgK71RGgm5
         DNlLjfjLv96ZpKe4cJzqieBrpMjs5YW2P4CuN9izGZbfBru3gijL54mqZsn2xxQ7zY6Y
         odc72Npitq2CxdVAUzxn4+r8WvTv2FGmm2mTA809IDRkjCzR1+kDblz4Rs5/QMNoW+r5
         vfJ3jNP2QvR37gerIOenvOZA/91AljDkIyWkfEjCJYi39yHWqdCgZiSCshRFhtSYAgGb
         q0mSAJe/2tQuxdLbfVODQqiECZ+edwq4Abd4qn/Zbf8kcbdy6DHQxDJ4/CM0oy0aAT5S
         v6sg==
X-Forwarded-Encrypted: i=1; AL+hErFph3eziRp6T8osiioKtY1n689UJsv4j73jdxkM3HRVVITiwitvgvb0A7WucJeYcpN0H7tnAOaY@lists.cip-project.org
X-Gm-Message-State: APuU4Z8BqD/uRCSr+OFy0j3aapjvqQ4J53URjjdS06wrEMu02zuXOZAC
	p+VwQkAqD+ljmFXyc+l+kALIusGlJhcwj2pqD6Q4uJU3ywpqNkBPF2D9uUVV1fAmPpE=
X-Gm-Gg: AZFdTZcMTG54WQCoWxL/Qo3H6t5iypNcTwy1B9yqCao+6PZ00rNSX+DOyIdyWWNAkjb
	G74g2Z9jdmazQUzs4d1iMuO80nbnxnCoatYiQ+7ZipqOiSxvkquZNqiUZEiwrQgY+HqKM6DNLI2
	5DZoo1/4F8lC8Q+PtCoPBxGxHGypxr6yow5qE+9B3heXH3xm7k3Z8cHFq5AMOdaH3VhdIdxRsLy
	TPvgKvmsyTGpoMUCEWCRr9ABabJ88JWfbyrCpi2BH18w5WTWBwfPB7WEs9R/GCpb32Q/LT62dCM
	GFNXl/XPx8QJud5ib+gedRrswcbZiT7E7Us5cPyK5MRR0tSlEkJqP4oPoiZExN41r5lvAFIOtI4
	HS16AlrqzGhERt9AH4bfU3eCkWBJI7Bo8N1yStki4ARbd2aJBc+bYQHMb6X76ua40Z/9+BVh1zF
	8SLBxd5N+QsX6OjNjBvuOIcB/sMHHPjaAkBVUJZLHIFJzv5kN4vao8bUGzyQcTPmCBn5W9P8CzD
	IeFgleu1x4lirc9yed2SpJlHuute1XiznbIdEHFDubATS5AGr6+LpZmC36in408CH46W2nxGCkS
	t9/1Y5rtRSoJ8Oa+dPfLJ+k8jP5SPRD5gkih
X-Received: by 2002:a05:6000:4705:b0:48f:c4fb:6bb6 with SMTP id ffacd0b85a97d-4abb400bb83mr75786695f8f.12.1796200176041;
        Wed, 02 Dec 2026 00:29:36 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm74295783f8f.49.2026.12.02.00.29.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:29:35 -0800 (PST)
Message-ID: <1a4c9142-4776-46a6-8e4d-6eee2968c1cb@tuxon.dev>
Date: Wed, 2 Dec 2026 10:29:32 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.10.y-cip 25/27] dmaengine: sh: rz-dmac: Add runtime PM
 support
To: Pavel Machek <pavel@nabladev.com>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, cip-dev@lists.cip-project.org
References: <20261126152204.1297798-1-claudiu.beznea@tuxon.dev>
 <20261126152204.1297798-26-claudiu.beznea@tuxon.dev>
 <aw61JHpa-Uiyn10w@duo.ucw.cz>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <aw61JHpa-Uiyn10w@duo.ucw.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 08:29:44 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25277

Hi, Pavel,

On 12/1/26 13:53, Pavel Machek wrote:
> Hi!
> 
>> Protect the driver exposed APIs with runtime PM suspend/resume calls
>> before accessing HW registers. As the current driver leaves runtime PM
>> enabled in probe, the purpose of the changes in this patch is to avoid
>> accessing HW registers after a failed system suspend leaves the runtime
>> PM state of the device improperly reinitialized.
>>
>> In that case, the driver remains bound to the device, the APIs are still
>> exposed, and any access to HW registers without runtime resuming the
>> device may lead to synchronous aborts.
>>
>> To avoid leaking resources in case of runtime PM failures, save the error
>> code returned by PM_RUNTIME_ACQUIRE_ERR() in rz_dmac_terminate_all() and
>> return it only at the end of the function to allow the cleanup code to
>> run. A similar approach is used in rz_dmac_free_chan_resources().
>>
>> Because some exposed APIs (e.g. ->device_terminate_all()) may be called
>> from atomic context according to the documentation, mark the DMA device as
>> pm_runtime_irq_safe().
>>
>> This patch prepares the driver for suspend-to-RAM support.
> 
> 
>> diff --git a/drivers/dma/sh/rz-dmac.c b/drivers/dma/sh/rz-dmac.c
>> index d5181f21538b..5b6d08fdade1 100644
>> --- a/drivers/dma/sh/rz-dmac.c
>> +++ b/drivers/dma/sh/rz-dmac.c
>> @@ -520,12 +520,21 @@ static void rz_dmac_free_chan_resources(struct dma_chan *chan)
>>   	struct rz_dmac *dmac = to_rz_dmac(chan->device);
>>   	struct rz_dmac_desc *desc, *_desc;
>>   	unsigned long flags;
>> +	int ret;
>> +
>> +	ret = pm_runtime_resume_and_get(dmac->dev);
>> +	if (ret) {
>> +		dev_err(dmac->dev, "RPM resume failed for channel %s, ret=%d\n!",
>> +			dma_chan_name(chan), ret);
>> +	}
> 
> Ok, so we failed to power up the hardware... why are we continuing?

To free the resources. E.g.:
- descriptors list reinitialization: rz_lmdesc_setup()
- vchan resources: vchan_free_chan_resources()
- descriptors in ld_free: kfree()

The channel is going to be released when rz_dmac_free_chan_resources() is 
called. If we return due to runtime PM issues those resources will end up leaked.

> 
>>   	rz_lmdesc_setup(channel, channel->lmdesc.base);
>>   
>> -	rz_dmac_disable_hw(channel);
>> +	/*  Skip touching HW if RPM resume failed. Let the cleanup do its jobs. */
>> +	if (!ret)
> 
> There is extra space after "/*".

Good catch.

Thank you for your review,
Claudiu
