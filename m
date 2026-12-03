Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9710.1796286483500599795
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 00:28:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@miraclelinux-com.20260707.gappssmtp.com header.s=20260707 header.b=KIRJ9DIk;
 spf=pass (domain: miraclelinux.com, ip: 74.125.224.54, mailfrom: masami.ichikawa@miraclelinux.com)
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-677d35fd1d2so14556462d50.1
        for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 00:28:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286482; cv=none;
        d=google.com; s=arc-20260327;
        b=d3rBb8Wl/UrOGg+zLsHJ82ohYEGZV8YD2RRZqW/iewCLJbXiIu7/JieKH8WPFlZytm
         nqrSJyZ+QWvbxr6XWS514a6ubjvWb4zeYBdO+H96t/Y9fE0WKZ2H1njonh0APtn9aw3I
         dCrZVKXpr1chq+Z27TlN3MaBAL9V14fSCX07pdFLt6r1dUnz+EQGWTHBPwwvK8TVxyj+
         YaGGHkS/Lw2ymoNCEkHBr4jmlcOOSQDdvNBde9841DInq66vbpAmcKYiZADw3mKlXSSD
         4+ULf76SIXke8aar6RJQ+z4sFgLCSPG5W5cEtGZSgQM5YIzOLUAP+5tMxQNVCZdFVE8I
         KtIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QLbb4hk8ai9E1Nk5uX6ia3zsCF06wxCiv9O9LMlXJBE=;
        fh=TKnUO5H0/SHOG5E2xt2hiOHSMeYkP2viblmO0veQLUg=;
        b=kcEui9va8sxsJA3vIeyiLFYp0RJ4Axh1ijyuENpNFGFX2KXWGkfq+2RPovW+emlWLx
         EEskyY1XBHhR9u0SnbGut3NHXEVUQSTQL39+bgS4k+64hzfhm7bx10xWLrzUylkdwK5H
         TNwrbV21jESjbMjuTT/P7mk9JtXO9V18908QHrd8B6u5skBadj1C7ZWSxjqkEFZsQsBR
         G3y4tTsb600hfEfXnqkBfT9cHO4zGfv3kHeLGDHdjlIfe4ZCfbZZK+gXhn8lGdAksM5S
         1BY7I8xfOgSFI//23y6l1MlwDNS4230CtNLqQ1IjTXhTNjSzDLVEgiEuPlaxF+NhPHyF
         3rYw==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=miraclelinux-com.20260707.gappssmtp.com; s=20260707; t=1796286482; x=1796891282; darn=lists.cip-project.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QLbb4hk8ai9E1Nk5uX6ia3zsCF06wxCiv9O9LMlXJBE=;
        b=KIRJ9DIkYEBsPLrrFdy21GJLZhzlx3GW5yurGVUSYxNeVlPSSJXCCsLmet1NtwwM+K
         1U7l+j25gzU1h4pm7Ty/K+bJbD/Uk6Gst3G5yHzC1uxLQxkZTAqdIuDYcLiiHIuSeuX0
         r3Mqk8uU+xw0+mAL0ZiUcDzeNuCRgFXutEuIONzsYRW2DbUk1LR+e9+xr/wHRSnz5uFA
         54X/8XFwGG/AKBJ5X8GRozKhpi9PRcUPdA4zK+oRnsZC+eU30qqhcY3Jsibb4Ml9jKy1
         nMPjeNN2SBCktd+bmYLwrpeEfGo1qtPo8o56OOHESgV7hHwIOU8vBBfm4TPIl0hUiy8x
         fEOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286482; x=1796891282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLbb4hk8ai9E1Nk5uX6ia3zsCF06wxCiv9O9LMlXJBE=;
        b=BPuKSd9xFhAJ2lV+zhdH1RQ8tKkBBC2BLSN291neW3pz9NrzaaX7CUuzAI+fg9TinV
         HHKMo+XbIZfSS1YcKZsjE3hEfqhs9Saj9lJmYN+u5gTJmLZ1b9m5XIfO6j+QBdYQjedo
         trINacuZqU0MDLUnVZAzMxS6PeEpFAPbjOu+RpHG+vmvVLT0A08cICZ2La7V2HLNCSbL
         sZhenOAlWzuJdbFBMtdxpsohrJg3rOMreaXSMCs/06OuleJXj6/qTVk30tqcUdGql4Cw
         YCRc1glRjemWtFPSswazINVg4Rlo5t1nwbsd8z28QBjZEDGQJbDuYTAvw6AxZqRFRIvt
         s0+Q==
X-Gm-Message-State: APuU4Z9kpEv08xHuQmyq851p1X/1yJFjHVXshkh8vialoYDHJeh5Wh+n
	zkka9o2xtd6kczD+vhQJwI1maDktPxYfxB24zWNgbDDAhO6bfG+xsvl4byFZwAmtKUuzFTi7gpu
	T8xYvyorBCIByqx98A41RnT/iGKIC8rclSfvqBIn7wQ==
X-Gm-Gg: AZFdTZckrae8acD95GnjboAeBiuf6cRg+09bbG/PYK3gd8D3nUtJR5TaWvIlcO6I8KL
	jjdWo1jib34zPeY+OYaY5IqvAqQHtOBX4xY75UQjFerU6TlPhES1rcxSas+uG3MG2rTr7ldLnJy
	gqsIPlSL9/ffDYa9BAdNcG0tX5Mfk1jNNCtxKNhZHHRhG3rafo4RwEjJdQ6bBaqG1ULT30nKvCc
	3RIOhknWsiTCUgi15Ss+LQe1fSSyzd0OjMFDmMTemkPY1qiJfPfADXBHXp5OxBxJvT3bOvrYwWL
	Dmg3nWaymtVetmbILVJL0kfKGDOiqrUpnlgEgj22p4sR6yLuELibPOCbCiCaooc1GqOzNMaQx5N
	TtCiHfSrnBAxn4T//kXtEJP713e3NEul4WPmMmooYuSjZH2whST9mXQ07nv5uou8ZhXLPRtn8t4
	eCqDcmvIpT0VRlo6XoNk36CWkHsw6SLWI=
X-Received: by 2002:a05:690e:168c:b0:67e:4934:63c3 with SMTP id
 956f58d0204a3-67e49347c38mr11743530d50.97.1796286482469; Thu, 03 Dec 2026
 00:28:02 -0800 (PST)
MIME-Version: 1.0
References: <25b015f1-5f6e-4793-a63f-e598f22b5c0d@siemens.com>
In-Reply-To: <25b015f1-5f6e-4793-a63f-e598f22b5c0d@siemens.com>
From: Masami Ichikawa <masami.ichikawa@miraclelinux.com>
Date: Thu, 3 Dec 2026 17:27:26 +0900
X-Gm-Features: Aa3M54pukJ5B1bzVFLFyxzcFxgTKpknbVa6YOmSc0utsEn3qsw72fE38Dh6yMiM
Message-ID: <CAODzB9r03qR=fHUnrrcttpwMD+ygJnwB5LXNE6=hBZMLD4=9tA@mail.gmail.com>
Subject: Re: [cip-dev] CIP IRC weekly meeting today on libera.chat
To: jan.kiszka@siemens.com
Cc: cip-dev <cip-dev@lists.cip-project.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 08:28:09 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25291

Hi,

Sorry, I'll be absent today.

2026=E5=B9=B412=E6=9C=883=E6=97=A5(=E6=9C=A8) 16:13 Jan Kiszka via cip-dev
<jan.kiszka=3Dsiemens.com@lists.cip-project.org>:
>
> Hi all,
>
> Kindly be reminded to attend the weekly meeting through IRC to discuss
> technical topics with CIP kernel today. Our channel is the following:
>
>     irc:irc.libera.chat:6697/cip
>
> The IRC meeting is scheduled to UTC (GMT) 12:00:
>
> https://www.timeanddate.com/worldclock/meetingdetails.html?year=3D2026&mo=
nth=3D12&day=3D3&hour=3D12&min=3D0&sec=3D0&p1=3D224&p2=3D179&p3=3D136&p4=3D=
37&p5=3D241&p6=3D248
>
> USWest    USEast    UK        DE        TW        JP
> 04:00     07:00     12:00     13:00     20:00     21:00
>
> Last meeting minutes:
> https://ircbot.wl.linuxfoundation.org/meetings/cip/2026/11/cip.2026-11-26=
-12.02.log.html
>
> * Action items
>    - feedback on / additions to https://lore.kernel.org/cip-dev/av7hL4LCG=
QKBZa52@duo.ucw.cz [all]
> * Kernel maintenance updates
> * Kernel release status [*]
> * Kernel testing
> * AOB
>    - feature backports to kernels < 6.12
>
> Jan
>
> [*]
> Date the data is created: Thu Dec  3 07:11:41 AM UTC 2026
> linux-4.4.y-cip: interval 30 day
>   latest version: v4.4.302-cip116
>   latest version release date: Tue Nov 17 02:52:16 PM UTC 2026
>   limit date: Thu Dec 17 02:52:16 PM UTC 2026
>   Status: On track
> linux-4.4.y-cip-rt: interval 60 day
>   latest version: v4.4.302-cip115-rt63
>   latest version release date: Mon Oct  5 07:16:38 PM UTC 2026
>   limit date: Fri Dec  4 07:16:38 PM UTC 2026
>   Status: On track
> linux-4.19.y-cip: interval 30 day
>   latest version: v4.19.325-cip137
>   latest version release date: Fri Nov 13 03:27:41 PM UTC 2026
>   limit date: Sun Dec 13 03:27:41 PM UTC 2026
>   Status: On track
> linux-4.19.y-cip-rt: interval 60 day
>   latest version: v4.19.325-cip137-rt51
>   latest version release date: Mon Nov 16 11:18:01 AM UTC 2026
>   limit date: Fri Jan 15 11:18:01 AM UTC 2027
>   Status: On track
> linux-5.10.y-cip: interval 30 day
>   latest version: v5.10.275-cip80
>   latest version release date: Wed Nov 25 05:29:13 PM UTC 2026
>   limit date: Fri Dec 25 05:29:13 PM UTC 2026
>   Status: On track
> linux-5.10.y-cip-rt: interval 60 day
>   latest version: v5.10.272-cip79-rt35
>   latest version release date: Wed Nov  4 02:13:46 PM UTC 2026
>   limit date: Sun Jan  3 02:13:46 PM UTC 2027
>   Status: On track
> linux-6.1.y-cip: interval 30 day
>   latest version: v6.1.190-cip62
>   latest version release date: Mon Nov  2 08:01:07 PM UTC 2026
>   limit date: Wed Dec  2 08:01:07 PM UTC 2026
>   Status: *Late*
> linux-6.1.y-cip-rt: interval 60 day
>   latest version: v6.1.189-cip61-rt32
>   latest version release date: Thu Oct 15 09:34:39 AM UTC 2026
>   limit date: Mon Dec 14 09:34:39 AM UTC 2026
>   Status: On track
> linux-6.12.y-cip: interval 15 day
>   latest version: v6.12.118-cip36
>   latest version release date: Thu Nov 19 10:57:54 AM UTC 2026
>   limit date: Fri Dec  4 10:57:54 AM UTC 2026
>   Status: On track
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#25290): https://lists.cip-project.org/g/cip-dev/messa=
ge/25290
> Mute This Topic: https://lists.cip-project.org/mt/122569637/4520416
> Group Owner: cip-dev+owner@lists.cip-project.org
> Unsubscribe: https://lists.cip-project.org/g/cip-dev/unsub [masami.ichika=
wa@miraclelinux.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>


--=20
Masami Ichikawa
Cybertrust Japan Co., Ltd.

Email :masami.ichikawa@cybertrust.co.jp
          :masami.ichikawa@miraclelinux.com
