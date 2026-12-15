Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98892.1797338335674962018
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 04:38:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fy/l9ZDE;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: pojiro.jp@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso1274782eec.0
        for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 04:38:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797338335; cv=none;
        d=google.com; s=arc-20260327;
        b=h41sRE1mhlSwH2Rptkn/klEHJYTcc+rsM4yCypTBpqL6lIARG0CVBdrDYYVqSmG0zn
         q+eQhIH1zsSx7KERXB0PdI5zjzYgshaZPMM6zfHGjzhA/qWkLfE+dBW3m+37ewTqD4h8
         tVGPPSGySZReKRhBjdr8aGlZmGQgdVjx+htUYZ64NOeyEyPn7fZeBMEBpzwiQKhww7wB
         dJfTJmtyqtpvTw36HXozEbzE5gKMvQJPnS5r9fV1/Ri0OPcO6JlF8Pi030KcGp/HY4qW
         HgS9m4+g0svX4urx9dxSsoCCaIrBwPGzMIVqHHkdHm6zji8gcczAnwCjEpsFgK9IZWp5
         abDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ftOmD7WHux0p3znU4i8Jvt3hBm+1W4oyCUhPaVEJDxI=;
        fh=y86WD46h2+AwigwnRrpZZgvTzLZg61klDEZq6yiz544=;
        b=hm1XtFIBwLYBuLonDeM3cYwrBbYPOWM7UvxEv6zHMRxb1xt4l/G4qLw5KBVSMZ29K5
         yh08KjKEZGNud/20bvxeBC6fq7YPYiy5nIfRJef6QKM1E64kYSCQ/lwNA7PQMb/p0SfI
         jxOHWNjNfTPMu/k88pjM1Gxh2HvhToOo2g+Cfx/3VvQKjqxKlxyjNl+myyjzTQ+N/NeO
         KH3Kg3TKIrV41n0B1n1yr9X8G/itVe1UaWUApSCUrKg6zVU69/vVLwFAQQaM1c8bBX0K
         OZhNYxWhCTnlabVnxsCdNE8PMi+qgegIRuqqDY49aunQuHy2lIv3N7ONLSHwZq/DoVQP
         I8iQ==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338335; x=1797943135; darn=lists.cip-project.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ftOmD7WHux0p3znU4i8Jvt3hBm+1W4oyCUhPaVEJDxI=;
        b=fy/l9ZDE5F9XRrwjghprPugHoJqtMtpICGWySW6Y/o+8d4CkDHDXguCx9VIs+zcd8Z
         bMRZqInHv1neW62xfKN1kHYvSCNJdSXepZXvVyGYlD4VvRvQN2OsSRx09As02dPsWugf
         +wU/xM8WEigbEFekMeORWrN3EPSNdGJrjf/J6+WQ6GnLhSmWmSQjE0e7o5UkWW/uv6eO
         /yCST+MbX0PyqYkh68trG6qtVlMG0P4fxoAVsFQImRLtjzqK9Nn/qWQxpdRNjBYiFLqu
         0alZuWFDKKP5LZfctSeBLaweI9FtyN3MFbSVsyA5z4oIEVjZliT/2fMInpi2srJwnu89
         paLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338335; x=1797943135;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ftOmD7WHux0p3znU4i8Jvt3hBm+1W4oyCUhPaVEJDxI=;
        b=BR8nzmrIGeCAQTX33CaMLvlaFHM1fHQDgA7kDk9izmjUjq6J22GQ3ZbRqLEI2hK4Jr
         zW9+ceEI4RN4yuZoLHWxPFLOO/ybS9H+fgewVVmyPHppqooeHAEf8//mJDnLpif/n9dj
         Ri+Yv7ci2UeSvfYa/1JltmPAtgBAwznjtyJKD7c7KXu1bGk3oG1mACrOK2gd5HLefNRp
         rrZlGW5j7rcc4aTrY3yniz6MpKNycx42qI3nmqOIGOANAM6MM1rVkY09rsBz/2g4tl4p
         +SuNwyrwt6IzLustPcpRyEw2c5s1/C1NXhjqS//jzLu+BHWy+TavbW8fnaRnkJm5GtJB
         6KbQ==
X-Gm-Message-State: AB4q+uHChpXZrL97/nbva2W0GKGlOXZBXkbx37GXd66F15ifNBs8iQtI
	niIZZF14ITWoawtxXXbOScFuaSZNaVZoq61NYwol0ERoAXuf5pQc2ONL6goypqTUgGSjIxt9UJR
	+3MV8LSXMXRrLmBOaCp0+cuP0xj6kQf+ZfU0=
X-Gm-Gg: AZFdTZfSH6TofA05RzlFWuvphgWzjbeGXDq+WlNg7MNXSKLHWoMy/5r1OtuHFpkxWpM
	geX+wO72A4vQuLyYKFA20YtkVAqINpTxCfcyhYiprwMC+x55+wC07WqUyy6Cim9mfnoSKCpw4aa
	CUPkd1v41LP1H9AAO2O+WmUVJcSvksr2n5YcqnGH32NKKOSyKhJJY4X7xSqRbMMv2Jc2ewxiByf
	kZmHz7CnzWaLmUkBYgi0iWvcpZrOtkZOzRCEJqLJW2czZYr/PQmDY6zDB/py1Wvt8+iB0uEFg9B
	n92AjTPfFMIJzmQDc5Zi6wH1XWkvdjTSC5q6eldeWk9R78A173KAc7XZlyhz5gqymR17phX3/gK
	pjIIf+moDAxQq1kxJMSjbSXSt3YB/ZOCIfRZjPO9N9QOe8nW7NPACOgQZu6jhVRbA1ECWZ4WujA
	PF9rVLRQM0kK4LYkqUzokDoyiH/InusCdazRnbEPXM+w==
X-Received: by 2002:a05:7300:1803:b0:386:b494:864e with SMTP id
 5a478bee46e88-38a40b346demr2856994eec.15.1797338334642; Tue, 15 Dec 2026
 04:38:54 -0800 (PST)
MIME-Version: 1.0
From: Ryota Kinukawa <pojiro.jp@gmail.com>
Date: Tue, 15 Dec 2026 21:38:38 +0900
X-Gm-Features: Aa3M54qXzYpQvucd9Luau6fFGSs0uBEY30ZdHOQNVF3mKdEfxI_9s1xQNNYyc04
Message-ID: <CAALxPJ1APC3voPhFn1L0N-VWu_0gVd4CnZKRz=O2EqVDXgp79g@mail.gmail.com>
Subject: linux-6.12.y-cip: Missing ARM: 9483/1 (CVE-2026-90305)
To: cip-dev@lists.cip-project.org
Cc: Pavel Machek <pavel@nabladev.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Content-Type: multipart/alternative; boundary="000000000000fa44b20662ab7041"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 12:38:58 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25405

--000000000000fa44b20662ab7041
Content-Type: text/plain; charset="UTF-8"

Thanks for backporting ARM32 PREEMPT_RT support to linux-6.12.y-cip.

In v6.12.120-cip37 (89e4cf8b99ed), commit dd0482df34d4 ("ARM: 9463/1:
Allow to enable RT", upstream c6e61c06d606) is included, but its
CVE-2026-90305 fix is still missing:

  8a58a41100ea ("ARM: 9483/1: select HAVE_POSIX_CPU_TIMERS_TASK_WORK")

Could this commit be backported to linux-6.12.y-cip?

Separately, while looking at moving from patch-6.12.x-rt to plain
linux-6.12.y-cip with PREEMPT_RT: is there any plan to revisit
backporting the ktimers thread series (49a17639508c and prerequisites)
to 6.12 / linux-6.12.y-cip [1]? That would also be very helpful for
PREEMPT_RT users on 6.12.

[1] https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutronix.de/

Best regards,
Ryota Kinukawa

--000000000000fa44b20662ab7041
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thanks for backporting ARM32 PREEMPT_RT support to li=
nux-6.12.y-cip.<br><br>In v6.12.120-cip37 (89e4cf8b99ed), commit dd0482df34=
d4 (&quot;ARM: 9463/1:<br>Allow to enable RT&quot;, upstream c6e61c06d606) =
is included, but its<br>CVE-2026-90305 fix is still missing:<br><br>=C2=A0 =
8a58a41100ea (&quot;ARM: 9483/1: select HAVE_POSIX_CPU_TIMERS_TASK_WORK&quo=
t;)<br><br>Could this commit be backported to linux-6.12.y-cip?<br><br>Sepa=
rately, while looking at moving from patch-6.12.x-rt to plain<br>linux-6.12=
.y-cip with PREEMPT_RT: is there any plan to revisit<br>backporting the kti=
mers thread series (49a17639508c and prerequisites)<br>to 6.12 / linux-6.12=
.y-cip [1]? That would also be very helpful for<br>PREEMPT_RT users on 6.12=
.<br><br>[1] <a href=3D"https://lore.kernel.org/all/20251202132212.uxWTkFJd=
@linutronix.de/">https://lore.kernel.org/all/20251202132212.uxWTkFJd@linutr=
onix.de/</a><br><br>Best regards,<br></div>Ryota Kinukawa</div>

--000000000000fa44b20662ab7041--
