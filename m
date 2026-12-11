Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11783.1796995572916930456
 for <cip-dev@lists.cip-project.org>;
 Fri, 11 Dec 2026 05:26:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@tuxon.dev header.s=google header.b=fDXq3Ges;
 spf=pass (domain: tuxon.dev, ip: 209.85.128.44, mailfrom: claudiu.beznea@tuxon.dev)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6386695e9.1
        for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 05:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796995571; x=1797600371; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7T/CClslN8gZDXXYsAngBkQq1QyxnMATF9EWKHxG8eU=;
        b=fDXq3GesithO7tVyscxmMG+t+7nIUYf/PR/WOhgYwyK/7/lUZRo5KToBUc6CGppLjE
         3qN9vt4rhxKM/N5BCs4IWgyvMAl7Oc+Z7JJ8kPnDXyWU6rhMyNKf5lBnwToHdimB+VKl
         chXkM2M1vr/Wg9mw+Zt/Aum6m+HXbvLpyxvcP7fS6TumG1se/xR9XsxeNbrMVEkMSdT3
         ZZ5upFbjaK9MBPBqtF3tvpxpLWpZkEr7kmAAvSA/qVvxz/sBD3fz1TmU+cSQQ036bjOF
         59wyFW65kYY8EE2yswl9YFfqWY5qfVo3JTK2CPj90Ah/hWWWhYyTyU8ybsqcGt+XMCtQ
         Z4jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995571; x=1797600371;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7T/CClslN8gZDXXYsAngBkQq1QyxnMATF9EWKHxG8eU=;
        b=nJVg4mhLNOnW1IrJJnQBojxtGHAaVN6fRBb9cYkEQt/NQg9ttPBfDo0wb/lreCsIQ0
         PvPotOcZ+67VCy6/v8Ijx9HyVlSMOle36GWkiYSW3NaBio+agtvT92GAjLQPjez4E+PV
         PL0Hd6Yq4twExodLyHjS6Pf6T4dvczIe/0Xtp/+IGdDvsMFSS1kX8A1I/aZPgqoSXlsE
         LMmBOQIKZoh08emFWfHBDAK65jBWPPZaz+Yz6qRuEXqcfKHEd69GXGOKmYD0/P0cpiNa
         8UxgdHHKjftKz+pSv5XKluea/uzmNMAHfz1IcpzsCB2bTnivQDFYWNHP0SjXKscwVCdB
         4/RA==
X-Forwarded-Encrypted: i=1; AL+hErH3gQbljT3mPySbXxws/BGlpIDtM/3CC/KEvc6SEQGmzypbtlzmHXXu3kxPgjnru/+Uvo0JQSvF@lists.cip-project.org
X-Gm-Message-State: APuU4Z+rTC8CuIqd1rLg/ULE6+yoPQq0qhJs4bLy8KwNYRWinNyJHuFV
	ZjU/CauTq/+fpSg9yMVKn985aLC/b61S/Vwu6yeRSwhKCAd08Bfc7zEFii7N96GxTsE=
X-Gm-Gg: AZFdTZfwplPme289gQ8iDxN49wNJo3vmGxhbK+cQ/ZhwUgqcvs5JATWGet7xS26VXml
	Rr6D85RglNTmIXmOAXOOzzSjqcALVesqQuorLthD6lDtl2UICqe0g0WoAgZNI12FeumVn2Uv9jH
	uoJs6vkhjW4sWsAJCpSFTHcmMNAbFtYtKa1XMA0sF93gv9qE33m0QjY+J2NqKRgJ9rIt3JlglwA
	5eG3fW1NsHlGjIvsZdMGqboeUtm8YNyNg5DKZc7EbrTvGZNzGKGq/VVx/iRkfbXKpP1V7nbpqfs
	n61fwizw0pZw7uFdgKs01lQLaa9f+a21BjiWXEhQ9C+GQNuydIz5ANfqYhGpABR9x6NiPYYzDzo
	uGuhd5CThC8axxSNPF9wIjT0oPDU7XS0DJJXuTLInjVkxdwATCwAxCSq7B0EIpjZaQ7cPxxRQ1d
	TyJEectMh7v7SRoJO1aB0ViYgc8f4LAuS7IsDYVIah5rBikyD7MjKDH+sz+vibFwQcLYKLpIsN7
	GVPALQA/Yq7zfnTGGnESfY0E7t9QxnJif5KyAu0I7eAWg1MC0fCx+I7nFqDaF//LPi5GLewcJS/
	hgEvgb60hm/Ug7WKq728W5y4DARLXKiPqOYe
X-Received: by 2002:a05:600c:4f95:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc2c80de06mr29942665e9.3.1796995571184;
        Fri, 11 Dec 2026 05:26:11 -0800 (PST)
Return-Path: <claudiu.beznea@tuxon.dev>
Received: from [192.168.50.4] ([82.78.167.244])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm55421995e9.1.2026.12.11.05.26.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:26:10 -0800 (PST)
Message-ID: <d0b80c81-eac4-4372-9a1e-99e409f87f4b@tuxon.dev>
Date: Fri, 11 Dec 2026 15:26:09 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] [PATCH] net: ravb: re-add rtnl lock in resume path
 after merge
To: Dominique Martinet <asmadeus@codewreck.org>
Cc: dominique.martinet@atmark-techno.com, pavel@nabladev.com,
 jan.kiszka@siemens.com, cip-dev@lists.cip-project.org,
 Chris.Paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba,
 claudiu.beznea.uj@bp.renesas.com
References: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
 <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
 <ea46978b-5ba9-48b4-96db-7cf4f9f8247b@tuxon.dev>
 <axvHzjnLJ0_SFOtl@codewreck.org>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <axvHzjnLJ0_SFOtl@codewreck.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 13:26:13 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25356



On 12/11/26 11:52, Dominique Martinet wrote:
> claudiu beznea wrote on Fri, Dec 11, 2026 at 11:12:20AM +0200:
>> On 12/10/26 03:07, Dominique Martinet via cip-dev wrote:
>>> 5.10 stable commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock in
>>> suspend/resume path") added the rtnl lock in both suspend and resume
>>> path around wol enabled code and ravb_open/close
>>>
>>> OTOH cip merge 47dfbea3b237 ("Merge tag 'v5.10.276' into
>>> linux-5.10.y-cip") only added the suspend path locks,
>>> this adds the resume path lock.
>>
>> Suspend path need to be adjusted as well. However, I see the LTS patch
>> reached 5.10 CIP as commit f1ea5e4370ee ("net: ravb: Fix missing rtnl lock
>> in suspend/resume path") with the adjustments to ravb_resume() as well. All
>> should be good now.
> 
> No, unless 'now' would be after applying this patch (I don't see it
> applied anywhere), there is a misunderstanding.

My bad. Your diff is OK. I've tested it on Renesas RZ/G3S.

Tested-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>


> 
> I sent this as a reply to the merge commit because the merge commit
> removed the resume path (as described in the commit message of my
> patch)
> 
> See for example this diff-merge, it only adds the suspend case, so this
> patch adds the resume case that was dropped by the merge
> ----
> $ git show 47dfbea3b237ba72b874c5df3219d57f89d1bd20 --diff-merges=1 drivers/net/ethernet/renesas/ravb_main.c
> commit 47dfbea3b237ba72b874c5df3219d57f89d1bd20
> Merge: 7b0263d93448 07cb8213d114
> Author: Pavel Machek <pavel@ucw.cz>
> Date:   Tue Dec 8 23:25:12 2026 +0100
> 
>      Merge tag 'v5.10.276' into linux-5.10.y-cip
>      
>      This is the 5.10.276 stable release
> 
> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 9698adeac65f..681e4c4a5463 100644
> --- a/drivers/net/ethernet/renesas/ravb_main.c
> +++ b/drivers/net/ethernet/renesas/ravb_main.c
> @@ -3167,10 +3167,15 @@ static int __maybe_unused ravb_suspend(struct device *dev)
>   
>   	netif_device_detach(ndev);
>   
> -	if (priv->wol_enabled)
> -		return ravb_wol_setup(ndev);
> +	rtnl_lock();
> +	if (priv->wol_enabled) {
> +		ret = ravb_wol_setup(ndev);
> +		rtnl_unlock();
> +		return ret;
> +	}
>   
>   	ret = ravb_close(ndev);
> +	rtnl_unlock();
>   	if (ret)
>   		return ret;
> -----
> 
> OTOH I don't use this driver so I don't really care, I just reviewed
> this part of the merge as Pavel requested :-)

If this need to be posted as a patch to the CIP ML and you don't have the 
bandwidth for it, please let me know and I'll take care of it.

Thank you,
Claudiu
