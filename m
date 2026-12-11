Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8076.1796980344736507919
 for <cip-dev@lists.cip-project.org>;
 Fri, 11 Dec 2026 01:12:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=lcUn5Zmm;
 spf=pass (domain: tuxon.dev, ip: 209.85.128.43, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so2476905e9.1
        for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 01:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796980343; x=1797585143; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tILUsnsTQ1ootZEbq1zQF0CyAbEG6lur/hju60V7BEc=;
        b=lcUn5ZmmD0rkCEo3atejDr6mux/58c6drFFpHVbel+CGf9of3/49eYtlqLEQouvVyy
         x++NfLtTUmddDNBO3T0HXoGsk2soRHRphrunRUEpG1RwxLxW+eUH7G1JLxfaI3m4PnHR
         +MWtVpaj7iFDkWD69AQgltznBp/bG+Idg6tVdj5d167E23+ZuELox/mDh/qja+4t21h3
         71UKubHbhoJVPPnsMfjFp3rio2N5gLpVzAtnJJ3SEp2cqN3gBq4ChFLWhMDiHyFlbaAq
         Jv0TpR/RQ2C6P8vuTM/ts5xyiXg+N+ak/4bN3q79RKm4fwTI+VapoRw/S/95T4eL9u5G
         daww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980343; x=1797585143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tILUsnsTQ1ootZEbq1zQF0CyAbEG6lur/hju60V7BEc=;
        b=xRyQt7kdASK1oC5CT+09CSypHyd8VwwtRkG60p+w9IBKhXOLzoso5dnyRy7MJVtzo2
         r7q3q373txlRn+OHoqsL1UnDY+l1Y/F40juqsU/URZqqPWiMa8r3o8SfGhLehe++7C7c
         yQI/4JwQGXDYIxwCSvnbfAFnDJqdPR+LAQchh5hKb1oOhvCTz8iQPBZTa+u6Qg6nYbcT
         vkaUbk5KiYOmT3NRegi6MbWiLWOp8rDSMTos/vRGnvypQ1SrdOCr7sB+wC6nGNrIdLUm
         9lUAJjwpij7xRdYPBzw1h42gk7WHIz73nJZkkzMDYm/BRr1QzlMEO7HDGXt/wvX5/Oe7
         xMIw==
X-Forwarded-Encrypted: i=1; AL+hErFq2IwUU5IJi8e9s7uOpTgL5gYc2uDH4zw0GZD/0jLhOpPfqXxWo99ofWr038hiF+SY58PSyXVV@lists.cip-project.org
X-Gm-Message-State: APuU4Z+YkOfkRPKcdVCxNIvEiG7P49szWPQZrhqerSKZTTASvpyhfLoo
	dozyHxdpX2DcN6shw4aeO/BhAXivpCrcUVSmE9aNsUsTz+g6GBaH1MKx5DksctFtL4A=
X-Gm-Gg: AZFdTZeJaLQq9rvqPAwjiT94QXyFYXhad9Ao1sP/efWARgGn06w6LYt4IMaIyFpc7UV
	tfEYDF+XeyJfTtu9fEthHx30zj6fglubdGFx/7PAqKSmXbrCDkkr3EnBnQOys5A4P6d7LaC3ZLb
	IQsVddMB0YCItTWWh8U9c48RxzIqA0Q1yMEsYpMmUGotxT5/m5qWhGAhHK6Pw755upSodopTEsj
	q9wxuzSawEQSPW2ksCg+LNnRGWoja9EdoD8IMtHhs6rrLyt+S0zmKRJHI905ypR8owIZikOk0vu
	Q3IBrUes8GxQ4Bu540qpP/ZZ/lNAOHXNqAgbdaagELblFX0gUlvJblex8K8cPdxMQc9WrOw7t2J
	hFnwzVfUbsEguerL1Ac9Xb/y5zlNngalzu2wuxPTWl1e1iBi1nvJrIPCFEIJx7HEEXI95iGG4K/
	X1uiIVed5AVGQj41tn35g/e9Yuf8dWgZGnuUKjEphi+aPAaQ+JVRqXJHIlJk4I23FoMcabO0Ayg
	LV42o1mzDlQUeDOpu5Ya1aKmiYhSxQ5efBUgsJSi9BbQgN4AxHNSPPt1APxvT0j+bWQO/v424/R
	0ZUXS6njOKkvMOi2XxVwh1NFvjZbYiptuzr7
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr16465245e9.15.1796980343043;
        Fri, 11 Dec 2026 01:12:23 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.35])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b85sm3913489f8f.2.2026.12.11.01.12.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:12:21 -0800 (PST)
Message-ID: <ea46978b-5ba9-48b4-96db-7cf4f9f8247b@tuxon.dev>
Date: Fri, 11 Dec 2026 11:12:20 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] [PATCH] net: ravb: re-add rtnl lock in resume path
 after merge
To: dominique.martinet@atmark-techno.com, pavel@nabladev.com
Cc: jan.kiszka@siemens.com, cip-dev@lists.cip-project.org,
 Chris.Paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba,
 claudiu.beznea.uj@bp.renesas.com
References: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
 <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 09:12:27 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25352

Hi, Dominique,

On 12/10/26 03:07, Dominique Martinet via cip-dev wrote:
> 5.10 stable commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in
> suspend/resume path") added the rtnl lock in both suspend and resume
> path around wol enabled code and ravb_open/close
> 
> OTOH cip merge 47dfbea3b237 ("Merge tag 'v5.10.276' into
> linux-5.10.y-cip") only added the suspend path locks,
> this adds the resume path lock.
> 
> Signed-off-by: Dominique Martinet <dominique.martinet@atmark-techno.com>
> ---
> Hi Pavel,
> 
> Pavel Machek via cip-dev wrote on Wed, Dec 09, 2026 at 08:42:12PM +0100:
>> Note that this is start of self-maintainance. There were rejects in
>> ravb_suspend/ravb_resume. I believe I solved them right, but someone
>> should double-check.
> 
> I believe we should also add rtnl_lock in ravb_resume() as was done in
> 5.10.276 commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in
> suspend/resume path")
> 
> Since the tag is already out I sent a patch, I'm not sure what's
> appropriate here?
> (How do you coordinate reviews for cip branches, there's no -rc?)
> 
> (I don't use this driver so this is absolutely not tested, but I did
> check it builds with COMPILE_TEST=y)
> 
>   drivers/net/ethernet/renesas/ravb_main.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 681e4c4a5463..5ba7f294d257 100644
> --- a/drivers/net/ethernet/renesas/ravb_main.c
> +++ b/drivers/net/ethernet/renesas/ravb_main.c
> @@ -3201,18 +3201,24 @@ static int __maybe_unused ravb_resume(struct device *dev)

Suspend path need to be adjusted as well. However, I see the LTS patch reached 
5.10 CIP as commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in 
suspend/resume path") with the adjustments to ravb_resume() as well. All should 
be good now.

Thank you,
Claudiu
