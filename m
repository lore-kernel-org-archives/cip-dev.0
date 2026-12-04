Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5371.1796381219200674636
 for <cip-dev@lists.cip-project.org>;
 Fri, 04 Dec 2026 02:46:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=ZsSvf19u;
 spf=pass (domain: tuxon.dev, ip: 209.85.128.47, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so7150575e9.1
        for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 02:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796381218; x=1796986018; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aB69z1TsAZq26C+glFIHTHHs0C3+Ep6s67ojL3CjLMQ=;
        b=ZsSvf19uPGlJjbpd2QMNO88k/Ce5A7yWZTEckC5Ell0hFYJkcS8WCSxBy8EV1sfe4r
         vQlx+8XX4Ek9e6ZE+NsG27I8bdNW72bCgBSP4Kh9AyS3dp+pdTSYPcv8A2gCDn3/DXfK
         xelyj0phMLrAcBKFs2tg/VXKLwUjhwxZdpSEnCYAp3fNTSBCviMZ+ADOKOP4bJjIlx14
         Zjzpydr8Dm5MGhIotkN8IrylmqV73XbYzmzIo+1OMPFTOdz1vFUyd0JuSykQhBXxcNlN
         jot9AUWunJNWwmFl67bxp7wt7LINTGpgGib1boYT/XsRgQ1Rcbxf0iJZDnEQfbkDlEFO
         fhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381218; x=1796986018;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aB69z1TsAZq26C+glFIHTHHs0C3+Ep6s67ojL3CjLMQ=;
        b=ToIgRDpn7MYLeZA1m7TI/cKDrDg5vFZ/VKuijVZIvGsy8csniBx4kpqqT5EX2oS/8Y
         VLOlAUyKvtdqk8MUIFgiHmqS4Gh+MLtYdm9T8dGFoYNclbw9LGmGlGzQucGWQ34Kp1Wg
         FZvq89JKS+4bl4MOE9xk7es2ODhybACZNKlSOW4nEZceRwmnoufNEsWQbrGY88DTnAzE
         0WOfYp6ysaRNLwtAblh6ZbFxOA1d/j0G5yfJ1/b8n0cXTtwyNwgFiLLC5xcrAogl+y59
         dvJmfGb3PwNBTE/sKZ8qXC/GUIAHFYRJWD+Fzx+WVRKydY6oHWm50ytCOq/3qC8RyiV8
         fjBw==
X-Gm-Message-State: APuU4Z8sgLD1MiF1jMQv1VzZ/2dn6V+7mzGJNBFivfbTnleXBsaKXdfB
	F46vuEQdPg9ZjlZQDQd3jHkHkemFJrnCrTQIiLbpYBstuLhLUweBUumftkFBFtkig6Q=
X-Gm-Gg: AZFdTZcUHY44B0gUxoRQGI1nQqchoZvLWtFfAJbN+ExkSznTqm7/ZKyxDkNfe88diDj
	4lwK9LlQ4zdyPtg+JXOVTLtwr+OT7ww3k7Bg01p9V57XkF6e5sVJhSN9460CCImcT7ykhOKqTV0
	4wHJFQFpmoAmWHr9T353ProRalMjGYxz7TICreGDfW6VKO8IRayQ7JnSDyJWyD3Dah44+8Y92oj
	+oKtYrC0cl40MMRJAKkF0+GJFbd3TO1Xm7YiJQNz6uME8P5FPdBj4XLgQlUlzoJK6eydacjjA7m
	YHrj8IzKmO1IXqW3X3QgVpC0QoH2g44c8I8r1WMVd60n6cXREAnZc9RFrw1hyxcND5mxCg5kdz5
	6efeQ09WsvmGoUFW0fcMxWdwlpudBF/U/Tc8rHBXQxRVUS6s8duj/mFczYjXxiU05Fv4E+1+nni
	JpCogxTS1tU66bFoOPfy/stUPASLKNvvH97UQOXSlEvSFNXpe11c5m4u7MgBSniMQazBkIqLv3g
	E7VP/DCjBmHAFpWNCuZnrU5gXAaTJT8ScttbA70aL3oeji0YzW45OYCW09AylQVe4Btd9C79VNc
	DBsnUkiWWjm1qHV6TnmECyff4j0iaZmKVQ==
X-Received: by 2002:a05:600c:670e:b0:4bb:e7b4:31e5 with SMTP id 5b1f17b1804b1-4bbeb877134mr26866935e9.9.1796381217295;
        Fri, 04 Dec 2026 02:46:57 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.35])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6b9516sm16394425e9.2.2026.12.04.02.46.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:46:56 -0800 (PST)
Message-ID: <845da297-787c-4acb-827b-a02bb37c9455@tuxon.dev>
Date: Fri, 4 Dec 2026 12:46:55 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] [PATCH 5.10.y-cip 00/69] i3c: Backport I3C support for
 Renesas RZ/G3S
To: nobuhiro.iwamatsu.x90@mail.toshiba, pavel@nabladev.com
Cc: cip-dev@lists.cip-project.org
References: <20261117114553.1484215-1-claudiu.beznea@tuxon.dev>
 <TY7PR01MB148181FCF588DAFADE5E80A90CD4B2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
 <19ec489c-567a-4ab3-a611-b462eb7212bc@tuxon.dev>
 <TY7PR01MB14818C6F5F88631B0345455ECCD4A2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <TY7PR01MB14818C6F5F88631B0345455ECCD4A2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 10:47:08 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25306
Content-Type: text/plain; charset="utf-8"; format="flowed"

Hi, Iwamatsu-san,

On 12/4/26 02:02, Nobuhiro Iwamatsu via cip-dev wrote:
> Hi Claudiu,
> 
>> -----Original Message-----
>> From: claudiu beznea <claudiu.beznea@tuxon.dev>
>> Sent: Thursday, December 3, 2026 11:10 PM
>> To: iwamatsu nobuhiro(岩松 信洋 □ＤＩＴＣ○ＣＰＴ)
>> <nobuhiro.iwamatsu.x90@mail.toshiba>; pavel@nabladev.com
>> Cc: cip-dev@lists.cip-project.org
>> Subject: Re: [cip-dev] [PATCH 5.10.y-cip 00/69] i3c: Backport I3C support for
>> Renesas RZ/G3S
> 
> [...]
> 
>>>> Frank Li (3):
>>>>     hwmon: (tmp108) Add NXP p3t1085 support
>>>>     hwmon: (tmp108) Add helper function tmp108_common_probe() to
>> prepare
>>>>       I3C support
>>>>     hwmon: (tmp108) Add support for I3C device
>>>
>>> Due to changes in the LTS, this patch cannot applied.
>>> Could you please rebase it and resubmit?
>>
>> I tried re-applying this series, as is, on top of the latest linux-5.10.y-cip [1]
>> branch but I see no failure. This is the git log I have after applying:
> 
> Thank you for checking.
> In my environment, this issue occurs when I apply this patch series retrieved from patchwork
> using `git am`.
> 
> Since I cannot attach the patch series to an email, I have placed it in the following gitLab snippet.
>    https://gitlab.com/-/snippets/6097998
> 
> ```
> zcat series.patch.gz | git am
> Applying: bitops: add generic parity calculation for u8
> Applying: i3c: Standardize defines for specification parameters
> Applying: i3c: Add more parameters for controllers to the header
> 
> [...]
> 
> Applying: hwmon: (tmp108) Add support for I3C device
> error: patch failed: drivers/hwmon/tmp108.c:13
> error: drivers/hwmon/tmp108.c: patch does not apply
> Patch failed at 0066 hwmon: (tmp108) Add support for I3C device
> hint: Use 'git am --show-current-patch=diff' to see the failed patch
> hint: When you have resolved this problem, run "git am --continue".
> hint: If you prefer to skip this patch, run "git am --skip" instead.
> hint: To restore the original branch and stop patching, run "git am --abort".
> hint: Disable this message with "git config set advice.mergeConflict false"
Thanks for sharing! I've managed to reproduce it on my side. I've posted a 
series with the patches that don't apply: 
https://lore.kernel.org/cip-dev/20261204104518.1192293-1-claudiu.beznea@tuxon.dev/T/#

Thank you for your patience,
Claudiu
