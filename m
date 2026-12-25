Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21633.1798171916253636706
 for <cip-dev@lists.cip-project.org>;
 Thu, 24 Dec 2026 20:11:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BPf7EKM0;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: suryanshss1011@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so133820eec.1
        for <cip-dev@lists.cip-project.org>; Thu, 24 Dec 2026 20:11:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171915; cv=none;
        d=google.com; s=arc-20260327;
        b=Rt38HuRXhOm7pxkdESMEDHDcJ+Zy7W3Iro9FV8X37vlY5y+NjR5qq6Ig3fRZAS214i
         rMw8e5UY3e1SzSg6NPPVIbDWxwIkO6m/WVeBCIJbPrfXtvEPmB57VQe/dtfYfd0EkZ2v
         5TtJSL/gKHlpoAsLfnCn0WusWV6poW/pr7URtczpL4MdT3jaZ6n4OKFtKy4JEwU/koUI
         ORJoWfLCcgYdAq6zER1rWoMAzXa2ILwVHStGOe7ui+i0ZSkzxk9eIk3lD8A3syma+W2S
         JSGNGEG6jfYwVB8IF0KKoTxawIcxzAlf5EK7ib9sShcQ/cgseEKbLptfFfS5jM4m9z3X
         YVJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=beClXYGWMyUQ/f00wyrbL1JfFc9v9ygnBsB52dupeiI=;
        fh=YLwyFWSvO2fHjtj55P9ShSBP5YeiRDddjX7yXliL7qw=;
        b=PEc7yfp9ViHataDzHIWT47x2nMEhYp1+2T6OQzbcOFbDFyuFxVYJ+vMyajXTi8Czza
         YlLxq0ztQxskbGICepH7Fx4cSYJhodq+YiST6/hjq1UZ0vSqiTzasvzKjjVVuShAzxmW
         MEnpqy2NWEvErFtZn5C535pVoEREteSnVsI5H11ExMKJlDLnyPkKkr1IoyvfCA7L4XLR
         aP/fTw3Wynq+wyg2GRxeaUV23G3+cGKLTL3lhZlr72kRThnTOyJDtocDmWJr7hgJ5XUA
         RzXXXeqj+TT1plbB+qaCLGa0wLdy3XCuOVF1SGoSpthVg5hcFguFuIXiU6RC4YLKphC1
         2D2A==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171915; x=1798776715; darn=lists.cip-project.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beClXYGWMyUQ/f00wyrbL1JfFc9v9ygnBsB52dupeiI=;
        b=BPf7EKM0Mkurncq3D3Ltfz1DmoVmHWqqPB/d/44zPBUqq6PGanl04KUzvtTyETalft
         OYYZmjefEz7HvIEVcUBFrKqnGG9wyCjsgBawk9WZB2EIT96X5ndPKnuykMZ+1lVo7076
         svRvGjN0y8KuKU+LB+KcJAombFPARy1+M4YhpURA1gVgoEWbRZAvOOi1ZIZB2BhHvf3V
         ECVgc35HcleM3TOPiszWBVc/tu8SrrLqpp5DNrMsmm2QilSBfZSNCW5osuQH9pxulPJ2
         CDzSJ1w6Hq1BJNNVyTifvSgwawNp7A1JyyMzMZ1Mc6GTqmccJN5h5gl4rdj1AAhizfUX
         dRXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171915; x=1798776715;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=beClXYGWMyUQ/f00wyrbL1JfFc9v9ygnBsB52dupeiI=;
        b=dy7UC8g97kUISJdXJgSIOmH466M3bTW27GNeoH04pz5RS7nNl0nT2LL3yzRAWoKrIt
         /nXc8z5uhfgIQrZfg9O4cCCWw9nxK4yKlcTJMSAVxkhWv46KsYdj741o1jtrxJrb5SAf
         XZRHreePDivk0l8tAOfbfqGykFtBxcZUDljH7AnfUU4GzO8On2bkPcodk1aANFg/gqUv
         u+bFcvzTTneelMk1nQC3LTGnVz8sRTi5tAMdXax7/7aIFdy2IRtoQ4Zc8tRGfDZIXIwI
         LYzqnvmr08Ikj10NXcF8QASfDBbAU4+AsIwqLrodJC669Z8U9zLtlZvx1Ojpwcvod5Zi
         /J3A==
X-Gm-Message-State: AB4q+uG8D1S1higQK7dA7rK6LDC17Svn+i4L/BhLXmb0YOftFGgaIPMP
	DAj1Y1m2MN1CrlFXXoMSPtTZ3VFK9qYQUiNCeVyIeKjf0QTxDaxod4F49/qJeZCCaNzmg0OdgF2
	JkNFrm07Mt8bhLvonD2qqewNEWXAZzFdwDdhZMRo=
X-Gm-Gg: AZFdTZfZpw1FT4vE6rvp38+eTd9D8Gh8Xhu8j5SGxi6JK43fcMqp0v9q4+wcE7cHGNi
	muWvhjwhOaL3HN1seEH6x78khRUOgBQS74hix9AjoXtFLezNG05ztNpgd1LBkzJcrjDVsamUCGA
	w783t7NPSBuh6KrHaRxsWdQ+o2Bz1ovmuJrsSpxjQHNMXLjhFa8MmYIi4MbMKzKYZc+PyvyPkeI
	HdLfQDoc0p35DSqIrUXfQDnu/pnjjPpRuSEdPqgBQI/Qt7pUqCD0lgQzjao2N3mrLy6J86FLcR7
	dKUs+U/eEKPQkh4xgKKJ3wuXoZaMv42SU6K32E51SeEFGgBig0PdC8JCoPyX5fSAnkmOHhDJMIY
	9E4bQrPZyUoRBov5yME8S86Jsrbu993kTZTnR1JJj3spj/Sf9ebZsrxtp8GK4qKnvxHvAq/5lTw
	vX8BMVeJJB6eagXleH
X-Received: by 2002:a05:690e:4507:20b0:680:c48f:aa8a with SMTP id
 956f58d0204a3-6820e996834mr2599398d50.2.1798171497698; Thu, 24 Dec 2026
 20:04:57 -0800 (PST)
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Thu, 24 Dec 2026 23:04:47 -0500
X-Gm-Features: Aa3M54pOobJzJ8ldSUxmSD4J1_Y-4SASmZ8whK75cQO5llayjPBWicrtfoyHMYE
Message-ID: <CADM8ODaWvtGamgomaLem0Sw5_Rgn2NPBg7zd84Fg2pCG3xDg=Q@mail.gmail.com>
Subject: [5.10.y-cip] md/raid5: failing one disk too many returns success while the array breaks
To: cip-dev@lists.cip-project.org
Cc: pavel@nabladev.com, nobuhiro.iwamatsu.x90@mail.toshiba, 
	linux-raid@vger.kernel.org, song@kernel.org, yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 25 Dec 2026 09:09:25 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25495

Hi,

On linux-5.10.y-cip (tested at e9ad9589299e, after v5.10.276-cip81),
failing one more disk than a RAID5/6 array can lose, through sysfs or
SET_DISK_FAULTY, returns success although the array is now broken. The
caller should get -EBUSY.

5.10.y took 57668f0a4cc4 ("raid5: introduce MD_BROKEN", 0f03885059c1
in 5.10) without the patch before it in the series, 9631abdbf406 ("md:
Set MD_BROKEN for RAID1 and RAID10"). That one makes state_store() and
set_disk_faulty() return -EBUSY when MD_BROKEN is set. 5.10.y still
checks the Faulty flag, which raid5 now always sets.

QEMU, x86_64, 3-disk RAID5 on RAM disks, second disk failed with "echo
faulty > /sys/block/md0/md/dev-ram1/state":

  before 57668f0a4cc4     -EBUSY, array still works (degraded)
                          (tested as 5.10.276 with it reverted)
  5.10.y-cip              success, array_state "broken", I/O errors
  with the small fix      -EBUSY, array_state "broken", I/O errors

RAID6 (third disk) through sysfs and RAID5 through the ioctl behave
the same way.

The impact is limited: it needs root, and mdadm 4.3 refuses such a
request itself. Other tools that use sysfs or the ioctl can get the
wrong answer.

The small fix is in drivers/md/md.c only: state_store() and
set_disk_faulty() return -EBUSY if Faulty is not set or MD_BROKEN is
set. RAID1 behaves as before in my test. This is the same condition
that Kenta Akagi's pending series uses:
https://lore.kernel.org/linux-raid/20260105144025.12478-2-k@mgml.me/

Taking 9631abdbf406 itself also gives the right answer, and it
cherry-picks cleanly. But it makes RAID1 stop writes when its last
disk is asked to fail, and that series reports that it broke failfast
on RAID1 and RAID10, which I did not find fixed in mainline yet.

I am sending this to CIP because 5.10.y itself has ended. Would you
accept the small fix, although it is not a mainline commit, or do you
prefer 9631abdbf406? I can send either as a patch.

I found this while studying stable backports that miss a prerequisite
patch. Claude Opus 5.6 (an AI model) assisted with finding and testing
it.

If this leads to a fix, I would appreciate being credited in the commit:

Reported-by: Suryansh Sijwali <suryanshss1011@gmail.com>

Thanks,
Suryansh Sijwali
