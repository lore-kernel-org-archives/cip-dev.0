Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9011.1796723809035990492
 for <cip-dev@lists.cip-project.org>;
 Tue, 08 Dec 2026 01:56:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=A2fAnHbA;
 spf=pass (domain: tuxon.dev, ip: 209.85.221.53, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso260532f8f.2
        for <cip-dev@lists.cip-project.org>; Tue, 08 Dec 2026 01:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796723807; x=1797328607; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xbx8meODG7niHdfr3zwjBxkHpg9t4AgaybdAfo/2/0k=;
        b=A2fAnHbAqZpx0iuFDRtWETiqEBVpaWh7SuEt1fpEewXkaDBySgnyigrJzw2QbYgLTh
         /E69kZe1CKUVEAzM37Y9JRAszJnsxw+W0h+1qs6hVTcKxETM6kcfeLOB135YC1kO7+li
         dlluCATH8btHx689EYu+cK4ToYuT3wpGmgnwB/71L7UpSsDXEO47zCxABblTifbeiWai
         zuPb7vOanq0s069F/rhAGb5Ej6QkySnK/tbFrK6PPhfbw3conZaj7YpX2xt+UzNLntMh
         PqWvlXOgsbltVJSedG2qAJom6Xtl0P8337dugmUZW2TrwPVqioom8n3RkHw5ksY80oeE
         JwrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723807; x=1797328607;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xbx8meODG7niHdfr3zwjBxkHpg9t4AgaybdAfo/2/0k=;
        b=iwTrFYJtoX6xs7IsX5ReSWkEywuYlP++DhbV2bglxSEOJ8pigFI7qQKY8t55n4BFCm
         tXwtHu3YYwRhMpSm1b8eLe85T5Q5PoJu/CB2WZ6l8yUOv7dYFSjRwSiZRPUj57XxpvWu
         0lZo+/HkT6u1bPmjnOVVbLuZVV3FAcnFsn5t0WSq/ghefni6WHnOn/K+TZLvvhFOMme4
         WobPJcVXq2vuuMP6pzZ9Eij8/Q7cfK6BDRuN3WVxffk+jYD3EeNSE3v2Lyf79T8TR+d6
         udKGjjCr2ftdbuZoV0cscxS0v7uIMGE0k1kqFoJ3aBa2y/8jkyaq7kSZ8koHC2O4s/uE
         waPg==
X-Forwarded-Encrypted: i=1; AL+hErGCLSrn7mDI1jGkWakAm7Amd/RDpJy7S9dkkVjTsICc4yZ3MfWPSwO8gaNQZ0PG0RQy1cTbGC4/@lists.cip-project.org
X-Gm-Message-State: AB4q+uFgfY7qHJdRFPd3XixxpJhSh37164iSmzPSuuH02mk426BEA+Qp
	y+9pMvT/V0fgx1S29J3HMtIPogq4wS7bqn4yOsfewfY8GY7SL6aklSQKHQ7cdYO2/S8=
X-Gm-Gg: AZFdTZf7296HGSFjZNjc5Iy1jNRHU23VgassFpG8ILNnfydI47oIxkBqP5/8FeGm7Js
	lVoqwZqwdNd1gPG0DvPKfY4r29Q18tVhqAZX09fLjQCDuoEFQ6qfN5SLMS/bnHrExC+oLUDb0oO
	wbitSJymBa/Fn7IJcTnAbR1YmzZ3fxnpND3iHQvYljGLnwBfVaKECvuxKamGBWcyuEpBYMXHEi0
	Gy3Jlw/zfPB7goLl6lOt9hUODEPZOdPODLjrjPmv42k0g89RnBg3X05WI2sOenzOdy+uYaZvsDJ
	VbRczLGlLIs9sfYzjNH2bL55/4h+qzDjB9MooEC1MBhUkaogfBBKhAbiADgboCzEMWEkKVoMzDi
	HA1nW505k/jf2gej4LSums6kZq89Ylm2TJ5usZso84FJu6o9d7wpLzM4HYKf5ufgpoJ7Aw+opP2
	3fAhdLNj8WEx4ftywH+HETxmZ8IxA76GZWyFdzgCudwNf7s1CxAncQfl+kCGrGs7pu9USE/QPm5
	vro3xuam2KkHM71yw3/paGlNRZ7+K/K0RHwvnLIebvJDKBhbfebrzr/Cfk/qLwfzzgooOG3E0aj
	3Qk3SpgYU6ElcDYeXDDS8cQVJI3CxZrE5g==
X-Received: by 2002:adf:e009:0:10b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4d1e974de7fmr18638692f8f.23.1796723807356;
        Tue, 08 Dec 2026 01:56:47 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.35])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e29b89dsm33062882f8f.8.2026.12.08.01.56.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:56:46 -0800 (PST)
Message-ID: <a83293c5-f65c-4e8d-85a3-195dda362044@tuxon.dev>
Date: Tue, 8 Dec 2026 11:56:45 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5.10.y-cip 09/11] ASoC: renesas: rz-ssi: Use generic PCM
 dmaengine APIs
To: Pavel Machek <pavel@nabladev.com>
Cc: nobuhiro.iwamatsu.x90@mail.toshiba, cip-dev@lists.cip-project.org
References: <20261126152553.1298561-1-claudiu.beznea@tuxon.dev>
 <20261126152553.1298561-10-claudiu.beznea@tuxon.dev>
 <axAbfIAsUIBjy2RM@duo.ucw.cz>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <axAbfIAsUIBjy2RM@duo.ucw.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 08 Dec 2026 09:56:54 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25313

Hi, Pavel,

On 12/2/26 15:22, Pavel Machek wrote:
>> +++ b/sound/soc/sh/rz-ssi.c
>> @@ -642,19 +621,41 @@ static irqreturn_t rz_ssi_interrupt(int irq, void *data)
>>   			rz_ssi_stop(ssi, strm_playback);
>>   		}
>>   
>> +		if (!rz_ssi_is_stream_running(&ssi->playback) &&
>> +		    !rz_ssi_is_stream_running(&ssi->capture) &&
>> +		    rz_ssi_is_dma_enabled(ssi) && is_stopped) {
>> +			if (ssi->playback.substream &&
>> +			    ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK])
>> +				dmaengine_pause(ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK]);
>> +			if (ssi->capture.substream &&
>> +			    ssi->dmas[SNDRV_PCM_STREAM_CAPTURE] &&
>> +			    /* Avoid calling pause twice in case of half duplex. */
>> +			    ssi->dmas[SNDRV_PCM_STREAM_PLAYBACK] !=
>> +			    ssi->dmas[SNDRV_PCM_STREAM_CAPTURE])
>> +				dmaengine_pause(ssi->dmas[SNDRV_PCM_STREAM_CAPTURE]);
>> +		}
> You are hitting line length limits here; it would be better to push it
> into helper function to reduce indentation level, and to place "!=" at
> beggining of next line so it is clear what is going on.

For future submissions: mainline was adjusted to use 100 chars/line limit. Some 
subsystem still use the old 80 chars/line rule (e.g. PCI). For CIP, should we 
adjust the patches to respect the 80 chars/line rule?

Thank you,
Claudiu
