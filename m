Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8466.1796855737859492521
 for <cip-dev@lists.cip-project.org>;
 Wed, 09 Dec 2026 14:35:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@miraclelinux-com.20260707.gappssmtp.com header.s=20260707 header.b=Qoc1fiTe;
 spf=pass (domain: miraclelinux.com, ip: 209.85.128.173, mailfrom: masami.ichikawa@miraclelinux.com)
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b502b9b702so18612297b3.3
        for <cip-dev@lists.cip-project.org>; Wed, 09 Dec 2026 14:35:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796855737; cv=none;
        d=google.com; s=arc-20260327;
        b=bnlHhnUk8T7pAGEq44usMmTcxPOE8+qKXDA7POBwJwOaDd3kzGtjTyJ0crTYPLmoFx
         KXWPQ8+1npvj9LSSQPvKU9wolU6fkBf0NikQSa0P5hi0N2RZhQ+PbDhKhGkFzYDeA/L9
         tMNgm3A2lonpWNmb+9zMuUepoFLVGnXkBKEZyqzR7tFNOTxMkXeib7Xpu8fMVJGOQJk8
         /8xhV4GQMnwkASl/2OXJq4N6DdcwTg0TdkLceZB46tEKL7iRdQ1sumuc5hDl0qhRyDIF
         Ye9viX2kEEFmzx0/6ktavsq9gwoFIgOrmXmtPTY6/0AErDpH75kg50lBww7O5iUTNnFD
         CqBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5EHm7RaOH2sYgd2DmexPWd0vEOjg5ICKNPTFCoNKvSQ=;
        fh=pMdhRv1kyG5MNR0BUSVIPLHum9zPZW2mYB9oYwYp5mc=;
        b=sGkOxD34rJlN86zljP2JwDCHXE7STXyeA0RE3x6gJrew+4efqTD8FryVqZvkU8RuCC
         1DaETCmMBLa8+BIvcvKzxUjp44DXlgK/M5iAtY8i9hCz+lYOUNP3E6g8m70Y39jPvoSa
         QBVrB8zh0WmtQPkOx2I23sJuI3iAaXXhP9elFdg9hIKKegYmiw3xfp+E8nKKHIIiJEck
         4KCvHxlWm8TiGARO10WHH/bZqJ510tGK9yizf1W4mxlN5uPrYicSy2wLjFkK9QW6UGY5
         pFCF8H08DD7Q2HEJ1SKD9oA5+u+ViBDiYjVJJXMV0Oxd1luPct2JYm3Kj8q6ss05mFin
         smsA==;
        darn=lists.cip-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=miraclelinux-com.20260707.gappssmtp.com; s=20260707; t=1796855737; x=1797460537; darn=lists.cip-project.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5EHm7RaOH2sYgd2DmexPWd0vEOjg5ICKNPTFCoNKvSQ=;
        b=Qoc1fiTexfWLnqDvjee1Ksf/pb+b6TkferMZu3zGNW+Zv07TmS+VDnXMYTLY/qYDNq
         v0CpiGTsA5xPFEYl6ix88UtS1rRVD1DToItupPMS/R6VDPs37X56MwN0pBMz1OfbLHmI
         4HutshacmC/4fz/cuACRIyfifBJSVAj6pdD9oIzRJOWp/Vqb+xHOb5mYJp/UQj/5KJk8
         FCS0yHIbdh+hgAY+fYvZfqjz4Ag6Sma+tJyZo9N7U0gQyA4h7D4/uCAp2ecOl5r4SYNh
         /gL7NvPNZVfU3CQjqLsiaPgqQuE9QqvYWpdyPiF2sjWggqO3pcYdCIiCVJM0gPwnBGfo
         Q0sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855737; x=1797460537;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EHm7RaOH2sYgd2DmexPWd0vEOjg5ICKNPTFCoNKvSQ=;
        b=N2aa+YM+300DV/DL4D3/VrKKTAznKirqkeSzI9aKxd8YyP04G6aXyr8h3yPuDHgnT7
         YH5E20ro1H/Fn5u1tM/nj+ma6udRV7OBRBT0T9AOP+Rd20T8hWLa3Sw4ezhvOKHqgIcU
         NmJTz1cT7N3Bq03iLAxNoHgHE/xhR7JO4nkr9PTr/YpiffxjHp4bt/UII2f8/eVrNOmD
         /fwSsrvpMHI5VTDqKupQSCTJz/rRprkUBLU+hgYJUEcFJjaAdGne5uGy/7+4tkpz7p0m
         gkYZvbLRUyjnXWPT00uo8azpn6L5f9ZGUWvi3wwtTvp1vSDjOaVRJP700hKdrN/Joqar
         tW4A==
X-Gm-Message-State: APuU4Z+WTAchsK2wYtCpNuX/kVKctsLp59bI3uygphcXQxP9T1LhOcza
	lGLivghqf/2SAZArsXeJrlSQ+7DBwPBVdeLvr1qvfWheP+5KQTOwbWON8twqXbfQeZaHLQvfqGt
	nco8n4S66C3iKCA/puUFESaaUOsY5/C/PRUBWlQ9dFadMSXfS89etRrbEiA==
X-Gm-Gg: AZFdTZdeADmVcad9fsMaXFVRwW8Yu2GVwRXlWZhGg/2qvmr1xwKIwZbFjpO0xdIs7wO
	Nh/KfaIb9KDkh47MJfMCU402lullwSQr1wWU8ORjDijZx7U3kikFwfwP1zirZnCcR3+k6UPKRne
	bYr0ZJbOmnhELqYW59DqTAbTHVBSXnZBk/mPa+v/9/p5npikMSvl8OdOfK3y0SRxb7RQ6TXR7NF
	VxdE3O+bFMU6cAeDe920Jb7daZc22OdBJOBP8H2QmT7qAKIy3ZkBHPIR6dFTWFJ/fgMjLxveZWF
	D9uTvw6fEOoLvwgo/NUO3thwA00qmeleargAnC+QWquTPh/M9KFEuYN2oZhazIYzIcMjb/VFl4i
	9WwQRps9VJ+zhEu14BSbd5m2mFEMfu50uqWoCbpwSExXSCERgBtQb9QV5zDCbnpwZQwJrET5Sa4
	FtlJrk18LGvQ==
X-Received: by 2002:a05:690e:1407:b0:680:1799:4875 with SMTP id
 956f58d0204a3-6802da8d0eemr1700573d50.39.1796855731830; Wed, 09 Dec 2026
 14:35:31 -0800 (PST)
MIME-Version: 1.0
From: Masami Ichikawa <masami.ichikawa@miraclelinux.com>
Date: Thu, 10 Dec 2026 07:34:54 +0900
X-Gm-Features: Aa3M54rzKibykbYNbgoi9vW5YC-2C7ixC2amyV-ZeK7-J-cJNhZarU5bY0khfDg
Message-ID: <CAODzB9q_guAq-CAKzg10XrALkSZfVqpRSbtf1vOtXgMsr8qSCA@mail.gmail.com>
Subject: [kernel-cve-report] New CVE entries this week
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Type: text/plain; charset="UTF-8"
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 09 Dec 2026 22:35:47 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25315

Hi!

It's this week's CVE report.

This week reported 1038 new CVEs and 181 updated CVEs.

* New CVEs
CVE-2026-139802: HID: roccat: savu: reject short special reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139802

Introduced by commit 6a2a639 ("HID: roccat: add support for Roccat
Savu") in v3.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [76c51fdc825a0486f8d88ff896d39acec8f377b4]
stable/6.1: [acde468ae65321bba0865eee6d5bd0c2114df1ec]
stable/6.12: [af1bb83d729215171e0286469a50205d89d9808e]
stable/6.18: [ae8c2228af6b7778c10b693bd6c5e103ef9c9451]
stable/6.6: [90dfa018cbbf24cb95bbf28e9083434654e218e0]
stable/7.3: [9d918eadad41fe956185f3e3974e15e426a12de4]

CVE-2026-139803: HID: roccat: ryos: reject short special reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139803

Introduced by commit 6f3a193 ("HID: roccat: add support for Ryos MK
keyboards") in v3.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [02f3607d0beb82e76481568bf631235e6a319b47]
stable/6.1: [bea7ade0d87dd9f473e8528da40b1384e5acf77a]
stable/6.12: [34d9bad4931e62c6c89d42fe443fff22ed8c8bcd]
stable/6.18: [c2e90164acb61217f2b9fdda05d83c80657c963c]
stable/6.6: [dbabfa6462f7580aa350148ad8eeac108f9816be]
stable/7.3: [977b08b4f7e2e2d156d98a99b75bc41002496695]

CVE-2026-139804: HID: roccat: pyra: reject short button reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139804

Introduced by commit cb7cf3d ("HID: roccat: add driver for Roccat Pyra
mouse") in v2.6.37-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [493268f459bb6aeeecbc77f2204c11ad74d05213]
stable/6.1: [d88711ae10676145268bb280d6ad07c8d714d2f9]
stable/6.12: [c40fc6d690a1dfcf7a53496b7d15110cbed242a9]
stable/6.18: [08a4c26838f185f42cb80e5c50826e57c1e18e88]
stable/6.6: [215ea32439ad7a8ebee1515929af90d09fa6d47a]
stable/7.3: [1e190aef086106e76c0e01cf9d9bbc2f0f32db7f]

CVE-2026-139805: HID: roccat: konepure: reject short button reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139805

Introduced by commit 8936aa3 ("HID: roccat: add support for Roccat
Kone Pure gaming mouse") in v3.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1590b7c9bea0abe7a5d25dbfe06287c48c238a6f]
stable/6.1: [e9752db7165dc59d7d822aded50047a8069e5c78]
stable/6.12: [cb5e06e5f29246f7decc076ae6ca4a17a7b55247]
stable/6.18: [49360ac9b47ff9852eed6ed047c8428b54b2de3a]
stable/6.6: [146aa43223e5feed45789ea98001b8d1930f149d]
stable/7.3: [ab7282fa4d956cba0da12bc12fdf3c38886939b2]

CVE-2026-139806: HID: roccat: koneplus: reject short button reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139806

Introduced by commit 47dbdbf ("HID: roccat: Add support for Roccat
Kone[+] v2") in v2.6.38-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d879e17a8b4c572c0b53b4e42a36849484e8f00c]
stable/6.1: [f697c4bd83ce63459ad62787d091415dbf79ce7e]
stable/6.12: [a54127de03ac111298bbd842902311408da8f03a]
stable/6.18: [6d1f22a55259462618c73284aa1de40c970b419b]
stable/6.6: [00ac54b00c0fd8c02cd8e3e971ecf15ea452b596]
stable/7.3: [2265963373b820d70de3c4397dda5495b70fae35]

CVE-2026-139807: HID: roccat: isku: reject short button reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139807

Introduced by commit d41c2a7 ("HID: roccat: Add support for Isku
keyboard") in v3.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [93e5f7f6189af76a2b2e2dfe647838a7b9f99d21]
stable/6.1: [f6832ebbdfaceb1ae410f2e71e5d5a500b4e13de]
stable/6.12: [783580550cb6da2fd19acf7d348dd21dbe7fb4b8]
stable/6.18: [664627e3be18faa067c9c8f6def684a76791c1f2]
stable/6.6: [de9fbc7bd39f6c8ceab8ed08ae6e82477fbcb816]
stable/7.3: [9933238906e53b932d2e71addd749adfbffa04f9]

CVE-2026-139808: HID: pxrc: reject short input reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139808

Introduced by commit acc3e34 ("HID: Add driver for PhoenixRC Flight
Controller") in v6.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0deb22da5a8c6663c3e071f55fd7d7e3189f5517]
stable/6.1: [9043e7c273307a55c46ff2192222a0e820dcc2f9]
stable/6.12: [59c3fc7d74b232fe1784cc305913b9de77fcd230]
stable/6.18: [d4cb80ade5f4c1494957d09d7227a8eb948eb590]
stable/6.6: [ce7b53c7d97c960e593eb07e10489247fe3cbeab]
stable/7.3: [9e1793d9db78d32d6db9cc224cfbf17a54691c80]

CVE-2026-139809: HID: prodikeys: validate fixed-format MIDI reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139809

Introduced by commit 3a370ca ("HID: Prodikeys PC-MIDI HID Driver") in
v2.6.35-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0ff37294c41bd925258893310398bc2b45fcd4a7]
stable/6.1: [6d19bb8dc855c7e25b1c38402c008bb682027c23]
stable/6.12: [2067a0ac60b665d879e8b4d487b12226200ac96f]
stable/6.18: [ac0e2a0fbe429e4529e54852264c59c0e3c838b5]
stable/6.6: [61790fb05f9b76cc3df9f2ed12cabe2819d6f414]
stable/7.3: [f8a96c52cf87efef7a5ab429a8f74193c9d728ea]

CVE-2026-139810: HID: mcp2221: validate response report length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139810

Introduced by commit 67a95c2 ("HID: mcp2221: add usb to i2c-smbus host
bridge") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ae40774d386b7a51e4799200106429a7e14e8ec]
stable/6.1: [7b281fbf70b46d4cdb088a84e332c611aead8577]
stable/6.12: [394a7a04c0915f86cde7c19de47f65ec3d3b6e54]
stable/6.18: [ee55408b95bdc28f1bd1eb4591185838037a1f98]
stable/6.6: [b090515bc812140d2c1316e92d9dc7de201d8c13]
stable/7.3: [54a9b3a72c669c841e4e6499b487e9ceec607f1b]

CVE-2026-139811: HID: elo: reject short touchscreen reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139811

Introduced by commit d23efc1 ("HID: add driver for ELO 4000/4500") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1cb92fcb2ac344d78737e3c5cb7b061dfb2850b1]
stable/6.1: [dda7cfcf05c2a3ababefd56e61ccb06ee8992936]
stable/6.12: [ef594cb02de0c7d4bea509d680eca738d0fdf8d6]
stable/6.18: [6a0a7d6418261e99e74ba7089b08889f1a93eafd]
stable/6.6: [ae61d1b2dff38bd563de142e1f8fbb05c31a3c4c]
stable/7.3: [f768b56558e8f327d595fe574afd0200e06d0a11]

CVE-2026-139812: HID: cougar: reject short special-key reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-139812

Introduced by commit b8e759b ("HID: cougar: Add support for the Cougar
500k Gaming Keyboard") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6c0df8a4b73a0d563c5e64de640ef5ff525fc82]
stable/6.1: [1997efaca90dbd6211cbd6a53878854ba3ec4cc4]
stable/6.12: [74b48b876150b09dbddce8dab5b250c19ddd0a59]
stable/6.18: [d618e93e9cf5611867b3a7546e09bedff4b65139]
stable/6.6: [5f45c746f5c104c8ad517c6f3342de750c4b1bcd]
stable/7.3: [b747cf83155509ef4009b6cf9ffbe45a0b0383ae]

CVE-2026-142789: HID: zydacron: validate key report length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142789

Introduced by commit d0742ab ("HID: add omitted hid-zydacron.c file")
in v2.6.35-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9932c9af185f8586e883d44ca562c12f4487c762]
stable/6.1: [88a840da879ef1c21d43b48a2c2740c514ee9828]
stable/6.12: [356f75af018250bea158b051ad0754fb80bb4c86]
stable/6.18: [30e55a93cdc6b24e9cef7b975376b925098aad2b]
stable/6.6: [65ffc1c6a6f6393957e99014cdf72e35d2344e8b]
stable/7.3: [e06f76c09e7cdb0851556ebf5939dd87550a387c]

CVE-2026-142790: smb: client: fix OOB read in the SMB_FIND_FILE_UNIX name scan

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142790

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa0c2f082946917c3f07d2475c8ce73a8c96d0e2]
stable/6.1: [318f8316852f3f0780aa14b0ec66d5fe06b19b15]
stable/6.12: [408054cbb7e43bb83e518d1c0278d8c8c7c06982]
stable/6.18: [b2817ed0d16c168aa5349f7e4b3af2b8f7ff39b6]
stable/6.6: [5bab3beacb28f13bb883aea30e489dd32557401a]
stable/7.3: [9615d78d537db9e7599f55b8ad1f061e29ed1f11]

CVE-2026-142791: xfs: fix buffer overflow in corrupt inline attr structure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142791

Introduced by commit ae0506e ("xfs: check used space of shortform
xattr structures") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [017dd7a84ff4cd2275eb62f4ee6d63c705bac107]
stable/6.12: [6f85707eee2f82b97f3a03cc758359891cdfad1e]
stable/6.18: [779f9d180b4b1fdf2d4b045a1acd763043ee83c3]
stable/6.6: [705d1ea0123db96d2c2484c26d5369013a5ce348]
stable/7.3: [65a65a295935045cb9084e4c96aadf4c369b20c4]

CVE-2026-142792: resource: report a devm_request_resource() conflict
under the lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142792

Introduced by commit 8d38821 ("resources: Add device-managed
request/release_resource()") in v3.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d2f7bdfdeac8137e942b32e0badc40e181127d7b]
stable/6.1: [995342b317b1ca8a2b55ef4d7849f6a2ba0200ed]
stable/6.12: [14ab6a4761d2e4a02cb6859aee19788f38a24056]
stable/6.18: [b3d771544f7d77bf191c7cc47c1f3f6feec1e05b]
stable/6.6: [4f071697d1b231c1059b771ef61d4335f1d20d6f]
stable/7.3: [6cfde28fca86aedb7084ba3dc669153f32ffda83]

CVE-2026-142793: mtd: virt-concat: unlink concat node before freeing it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142793

Introduced by commit 43db636 ("mtd: Add driver for concatenating
devices") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [532caaa2f445b22b74b88b4023a810426772db54]
stable/7.3: [6c3c09d54a4316ea9f3340cf960f962882d0bfa2]

CVE-2026-142794: mm: khugepaged: fix folio is used after pte_unmap_unlock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142794

Introduced by commit 7d2eba0 ("mm: add tracepoint for scanning pages")
in v4.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba2f1f92ddfabd340c9248fd2380104f717ee8b1]
stable/6.1: [f3d6df29b51d8210b1e0be7af8e760480f781afc]
stable/6.12: [6534f1867a63c8a40a27d96b50c9f0b4ffaf6d5f]
stable/6.18: [931c01918ebb75b589db1c68e07713eac2e0aabd]
stable/6.6: [c23553aec88db64f0775a9cb344eb6a7ff54c0ee]
stable/7.3: [6bfd20c1f7ef92417ff4efd878ca52f9ac51f9d0]

CVE-2026-142795: mm: khugepaged: fix folio is used after folio_put/unlock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142795

Introduced by commit 4c9473e ("mm/khugepaged: add tracepoint to
collapse_file()") in v6.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9010383e71e6ce75fcd3c8f87133c8ce6c0e6ab4]
stable/6.12: [c08e076cb1976942a4bfcbc1c4dff76addd51fc7]
stable/6.18: [325da0365ffa4f19ca50a9be2931a18bb252c07a]
stable/6.6: [967e196ee22611ebe5cd4436b71b577994ee7cb9]
stable/7.3: [0ff1c54374e97f6a1ebe240389e22fb44dbbeaf0]

CVE-2026-142796: mm/slab: sample slab_state once in kmem_cache_destroy()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142796

Introduced by commit 69cb8e6 ("slub: free slabs without holding
locks") in v3.2-rc1.
Introduced by commit 5413dfb ("slub: drop mutex before deleting sysfs
entry") in v3.8-rc1.
Introduced by commit 0495e33 ("mm/slab_common: Deleting kobject in
kmem_cache_destroy() without holding slab_mutex/cpu_hotplug_lock") in
v6.0-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [088bfdc0d7947d623f4899b9011c866e4445074d]
stable/6.12: [e92aeeb4c3704f036ad1563630882b39f4c6c801]
stable/6.18: [590f48b5644319437ad2bb8d64d5cfd4f5a5ed7b]
stable/7.3: [93c839762ea9fa7339722ec815b9e32597858ed5]

CVE-2026-142797: media: s5p-mfc: use timer_shutdown_sync() for the
self-rearming watchdog

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142797

Introduced by commit af93574 ("[media] MFC: Add MFC 5.1 V4L2 driver")
in v3.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [63069b5917cba2e15b1a78b3f4ff99e45102c56f]
stable/6.1: [a8b38867e2a25d82647716ded6a008dcc54869a3]
stable/6.12: [e95e9efdbe0d0da90f9582396aefed921d2133bb]
stable/6.18: [e848c0bd189bd41189f20249a4d71895ff884f40]
stable/6.6: [b465be8e5dd8ec8aa08658c8c43dcd80b20ed160]
stable/7.3: [b81d7da262d9c13b3997966536fa73b9a8252832]

CVE-2026-142798: iomap: don't resubmit an ioend after
->writeback_submit() failed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142798

Introduced by commit f4fa798 ("iomap: hide ioends from the generic
writeback code") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3f517370076f1fedaa38cd8c78ceb73616b79336]
stable/6.18: [35096f62ca37ef7d929c89c35938372f365aad25]
stable/7.3: [212557010f57ae2b2b376e09dc2de1880f56dbc9]

CVE-2026-142799: genirq: Move interrupt thread exit_work object to irqaction

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142799

Introduced by commit 2deb4be ("x86/dumpstack: When OOPSing, rewind the
stack before do_exit()") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [89a9e003a2ef73f67dff03dfd59e0a5474b56b0b]
stable/6.1: [601d7a4c5405972e71ad97e1086a88900d5f0b0d]
stable/6.12: [18d9bba2ae291657a87c85eb3a4f82b73147e55e]
stable/6.18: [e1b124226d55bc62b24b8f825b220d9b48b324bc]
stable/6.6: [5b2d1b76eec7c5798701a221ba4a6ec9cf5c6f13]
stable/7.3: [62fa0acd3bd87d6d9a59bbbef101c6fbf3db297d]

CVE-2026-142800: ALSA: control: Fix UAF in snd_ctl_elem_add() on card disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142800

According to the .vulnerable file, this bug was introduced by commit
bb00945 in v3.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d4febca239be3c91498762dd0535a87d4af1eabc]
stable/6.1: [d8421d0db7572cd4f3a2779584552bfb1575ad43]
stable/6.12: [d93d8307024eb141c8d1b127c01c6c33f1a2d6c4]
stable/6.18: [04d11c4db269e76ded488e650af9b70d523c6cee]
stable/6.6: [9c4530b09d7a0129557ed01208f1b9360d23fe11]
stable/7.3: [aa7e5d71f90cb0048c0143ccdb6199acc2a6f66d]

CVE-2026-142801: drm/msm: Fix vm_bo use-after-free in with_vm_locks()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142801

Introduced by commit fe4952b ("drm/msm: Convert vm locking") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81878aa1a2f551f51a3d3aef2a9509503ec34d8b]
stable/6.18: [3bcce6db59400fb643348179cd1f2a22a274b0e5]
stable/7.3: [a1fe31028ad6ddad4fa0ee086317fc1b00fbada1]

CVE-2026-142802: platform/x86/amd: hfi: Fix a use-after-free when
unloading the driver

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142802

Introduced by commit bb20421 ("platform/x86: hfi: Add online and
offline callback support") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [55d8406dfa2fa8ad8ac2f053c2a53a97d8b0ce48]
stable/6.18: [ff2c27583cf9f4e009e30ca27b04f69bbc9b9674]
stable/7.3: [02b63c0227a3694b89133e3f17342a4ed083a348]

CVE-2026-142803: backlight: qcom-wled: Fix unbalanced OVP IRQ enable at probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142803

Introduced by commit 8663c18 ("backlight: qcom-wled: Add auto string
detection logic") in v5.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5eda6b51461932f9fd835ef9e4574650c69c4fe8]
stable/6.1: [d3b5bebfa3cc646e72c5d060299cea76b13fdf69]
stable/6.12: [ef4a0e652e58cb00520ae7081c1e6eaf0da10e55]
stable/6.18: [e9bff555cc77ecb80c7fb7a816b1351ea4d5c738]
stable/6.6: [ea70832926599f8f427d6da71b414bb924347704]
stable/7.3: [6170378712385dc329bf70ea1da6e9cd87b46f32]

CVE-2026-142804: driver core: take parent lock in async device attach

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142804

Introduced by commit 765230b ("driver-core: add asynchronous probing
support for drivers") in v4.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [187a62f99da29b1a55602b0d401a783d8dc86161]
stable/6.1: [5972a003058c079c28d42be8fc12fc480ded87a4]
stable/6.12: [0efcfd3afbd7ac3737979732099f9e1efe378a58]
stable/6.18: [1f1a7cdcc7a9a73b5496a45390fb13b7bf7b088f]
stable/6.6: [027caf8870b8f1763cd804b2b6895aa4d3311579]
stable/7.3: [16da5d271322e0947ecce0edc54daa248cf8101e]

CVE-2026-142805: driver core: fix parent lock use-after-free on USB disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142805

Introduced by commit bf74ad5 ("[PATCH] Hold the device's parent's lock
during probe and remove") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f554506a3fc6a21e714adf38cc3eb0ffe1bb452]
stable/6.1: [cb00e496cda53de377d5dd5fc68210566b9643d5]
stable/6.12: [7bbef48f0b91095be567ea1dda5f9aead1d61a9d]
stable/6.18: [d4bded35edf8d9cd5133dd934a71c3268f89f501]
stable/6.6: [6d2b0763c98c0e09208bb4d75b12de6414b3ba20]
stable/7.3: [6ad5071fbef6e65beb33c099e282dc89f0e2f716]

CVE-2026-142806: net/sched: sch_teql: fix slaves_lock IRQ deadlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142806

Introduced by commit e5b811f ("net/sched: sch_teql: Introduce
slaves_lock to avoid race condition and UAF") in v7.2-rc2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [8b2043279dae25483fe1f2d926e76d41ab95c398]
stable/6.1: [08dd03651497288dfc5a4172c6d8367b81b7e5f9]
stable/6.12: [165711bea6f2938749031d9e3fb3a5ae7b74fede]
stable/6.18: [87d636b302886e9793bb51bf81f797b2c04197e0]
stable/6.6: [8b38b110e0d2eb107c87c5091e2054ec580485ea]
stable/7.3: [04bc5e44895eb83693e42b67b49bcb6707408fda]

CVE-2026-142807: ocfs2: publish the filecheck owner before adding
sysfs attributes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142807

Introduced by commit 5f483c4 ("ocfs2: add kobject for online file
check") in v4.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e062baf5680845705d21df415c8f0751c96b0792]
stable/6.1: [5f2ead17963c71d94d643d2a203bd6c0a33108fc]
stable/6.12: [6132073655e826052562f90f939f532aac6fbafe]
stable/6.18: [d764d3f28a38deafe2980f6671764968dcdb9bc5]
stable/6.6: [6d2fac4a7838bbb617982cbf3d8352e7f9eedd5c]
stable/7.3: [cb5303cfe9bc86237f84660994b503c1b9faffb0]

CVE-2026-142808: HID: logitech-dj: validate unnumbered keyboard reports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142808

Introduced by commit 74808f9 ("HID: logitech-dj: add support for non
unifying receivers") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c2deafcb4c8227771f768d77ed3c0a489250e9b2]
stable/6.1: [a588db7b31452e994408d67d14373b7048f057ff]
stable/6.12: [78d8c658721b1333549c4bce0fe3c33f8b542e35]
stable/6.18: [bf3e9e06e850c78673b373f3a6bb4baaf2949d66]
stable/6.6: [6e08d8d75a6023c8258ede089fdf922eb6333d78]
stable/7.3: [28d0c18328218cc1a5ea7341bd457c658aca0f73]

CVE-2026-142809: xfs: range-check bc_levels array access in scrub tracepoints

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142809

Introduced by commit 6ca444c ("xfs: prepare xfs_btree_cur for dynamic
cursor heights") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [73b7276b8a4b5eb272f3c3b36ea3042e786f4741]
stable/6.1: [9a5893fc941f426b2065a034fedb7954425eeec2]
stable/6.12: [01b7cf35894d4f6876ea9942929529660edd7b4c]
stable/6.18: [e6338cdc1003b8f3c5518bad6ed73b220c29c291]
stable/6.6: [9fc0e317b039864aac4b1160dd05798a953627f2]
stable/7.3: [2d3b089c3a61aff755e84947b3c1e166040c67a3]

CVE-2026-142810: ovl: check the casefold flag of directories only

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142810

Introduced by commit 16754d6 ("ovl: Support mounting case-insensitive
enabled layers") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1d27da7de3f74405b1de85ad26c5ea90f826114b]
stable/6.18: [6a49ab7c9a68ad9ace8c7fb6fdd7126f4f3411c8]
stable/7.3: [d3cd02c8c6917f36f635d82575a9b206531bbfea]

CVE-2026-142811: media: rc: Fix ABBA deadlock by making locks more fine grained

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142811

Introduced by commit 93cffff ("[media] media: rc: fix decoder module
unloading") in v4.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6d68866ad8aa1e957a3e5a6ede971148f1e3d59]
stable/6.1: [9237d565eebfc421e881a9850b5e8d933b8c920c]
stable/6.12: [6ed2a693e60d33514b4e4fa0bef267a01eca6b60]
stable/6.18: [f185fc81aee9ecf6011addacb077380958df5299]
stable/6.6: [89faf57b3f8554b12a9da06f71c2747c27101b17]
stable/7.3: [d2d69a681cf8b73bbfa7fc867d7bd937661df25b]

CVE-2026-142812: media: rc: fintek-cir: process a full RX buffer
instead of overflowing it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142812

Introduced by commit 9bdc79e ("[media] fintek-cir: new driver for
Fintek LPC SuperIO CIR function") in v3.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1febef1bcfa7bbc401729f994c375b91a833911]
stable/6.1: [e6cbaa1a56b686b9d3fad44dfbc4148760cdff94]
stable/6.12: [114c870480277554bf8242a14fa136347da81aef]
stable/6.18: [d5e446e0a0541bf76e6e157a310f370699731cfd]
stable/6.6: [9bf274b20b17ac76398052f62916f0c633c28307]
stable/7.3: [0b7c968ec9b9d53734cc102260cc211b55ae0d8c]

CVE-2026-142813: ksmbd: use the existing xattr name for a named stream

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142813

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a7d1d52748e0fe4d06fdb871fc9899904fbba93f]
stable/6.1: [5c0ebca054046093684bdb48ffcbe2eb2757fd0b]
stable/6.12: [60269faa92542140fc318783beddf27d6edfceda]
stable/6.18: [52a8eb87416e775c6af5018dc5fc04733abedafc]
stable/6.6: [211280b953194f3f7378de13597f9fce5e0cefc1]
stable/7.3: [ff7debe48426132a6851378c3e3b015b117a34a4]

CVE-2026-142814: ksmbd: retry break notifications on another connection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142814

According to the .vulnerable file, this bug was introduced by commit
f5a544e in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14ad1f21fbf05179116dd6ef4ab3b6556478fa50]
stable/7.3: [06b9fb5c9cee9620fdadb8a13eceac57f27e2907]

CVE-2026-142815: ksmbd: track delivery of queued TCP writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142815

According to the .vulnerable file, this bug was introduced by commit
0626e66 in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0632d2010ffc006eed9becc8d0d10d54f294bbd]
stable/7.3: [c814ae191f8ec88e2dc44cff76c8c44cd6b621f7]

CVE-2026-142816: HID: hid-lenovo-go-s: Use devm_kzalloc for drvdata

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142816

Introduced by commit a23f349 ("HID: hid-lenovo-go-s: Add Lenovo Legion
Go S Series HID Driver") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d3c157b4cdffd14604c2d8435e279761c511bac2]
stable/7.3: [72b1e2fc0c878a23b6cd520955686254e7a9e53f]

CVE-2026-142817: fork: move the coredump and exec checks into create_io_thread()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142817

According to the .vulnerable file, this bug was introduced by commit
dbe1bdb in v5.12-rc5.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e760200370e4de054b6b5f568a7faa911e2956bb]
stable/6.1: [eaa63cc350530b67b1f88c8f0ac24de08170aad8]
stable/6.12: [c7ee0f9de827d01080376eb8750d86fe65383aef]
stable/6.18: [c3b9c90f32c5d7034d8e4f5544b0b82933ff7c39]
stable/6.6: [a6b105726213d0366665e8d23572129c3f974bd8]
stable/7.3: [0e8cff375cd6fd12064547abaa868c8bc856f88c]

CVE-2026-142818: ns: don't add init_ipc_ns and init_net without
namespace support

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142818

Introduced by commit 74b24a5 ("ipc: support ns lookup") in v6.18-rc1.
Introduced by commit 195f742 ("net: support ns lookup") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82f1c815aaef1905c5c6c386c8a0d74f6ff70a54]
stable/6.18: [0b014c734f70d258bb1c112b2bd6598fdcbce7b0]
stable/7.3: [e0efb02fd551fe5e76e959a3112f55a612fa20e0]

CVE-2026-142819: kgdb: Fix buffer overflow in the qRcmd packet handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142819

Introduced by commit a0de055 ("kgdb: gdb "monitor" -> kdb
passthrough") in v2.6.35-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ca9e8c857b55a081d5a1f8039b27cbb4d646b49]
stable/6.1: [9b11cd179e854833089bc42e7cf57c7ddd1cca2b]
stable/6.12: [77f35ee4cf4e5981c3bd0fe403cc2b1db332aa4b]
stable/6.18: [61e7228c532950643d9ccaa2274d30c61a00d376]
stable/6.6: [5073e10eb2bdcb3fe614abbfdefe2e41320222d6]
stable/7.3: [3da6acf8387e699f142d0bb723e921f2cca529da]

CVE-2026-142820: kgdb: Fix buffer overflow in the 'm' packet handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142820

Introduced by commit dc7d552 ("kgdb: core") in v2.6.26-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ac0159129e2cb99a70c4b80cfbf58d03e092dc7b]
stable/6.1: [e4eb329621b594a18e53f40c4021a0e18492dadb]
stable/6.12: [1397005178f69365f94457f1a402835f5e498008]
stable/6.18: [129119bb1c3dba3c47bc620a831355dbd1451c7b]
stable/6.6: [17e89acda585072f5bce5852f16ddf5063c83819]
stable/7.3: [61485a6e004eaf84d5ee4d7eb27501247ce77524]

CVE-2026-142821: drm/amdkfd: validate SRAT subtables before parsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142821

Introduced by commit ddec8d3 ("drm/amdkfd: add ACPI SRAT parsing for
topology") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9866cb13ba4d39aa8fed34b765d4aecabe04f02e]
stable/6.1: [52c175823a937a4a7c1fd1ba45439d8bb1d5ebe3]
stable/6.12: [8f654fea546a16d794c46afd81cdca2ccb4e6cf9]
stable/6.18: [7f1ed723c19846fd176243acb68ecdccb22bfa72]
stable/6.6: [7f51881b0bb6ae781071e11cf327d851c8f3cc8a]
stable/7.3: [437fa225f646ee74eef462f592160e608b231d74]

CVE-2026-142822: ipmr: drop packets with unknown ingress VIF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142822

Introduced by commit 4eadb88 ("ipmr: do not acquire mrt_lock while
calling ip_mr_forward()") in v6.0-rc1.
Introduced by commit 9b1c21d ("ip6mr: do not acquire mrt_lock while
calling ip6_mr_forward()") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [09280680f2ea060514be2a39ea84209fb6d721d4]
stable/6.1: [6e4016fb09d233a8a486df1612ab239feb75e6fd]
stable/6.12: [950a6ea2530018118702a87ba165ea487864d13a]
stable/6.18: [53a6224414752ae55ee1f2b48faf1bf788635f0c]
stable/6.6: [fde3829d270cdcbcb7405e525cb6b777433616dc]
stable/7.3: [dd74203cbafaa693ac132d83b7cade4150bf2c8e]

CVE-2026-142823: bonding: fix out-of-bounds read of arp_ip_target

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142823

Introduced by commit 5a5c5fd ("bonding: arp_ip_count and arp_targets
can be wrong") in v3.10-rc3.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a81513bf5bdf29cf00c0a11f56be515c1ec260f4]
stable/6.1: [eae73af432d023765f2b899a83f9b09d06cebc0a]
stable/6.12: [727bda272a2f5d5db5f2bf2247938ab58a516233]
stable/6.18: [b124b5a2d82f894cda2b327f4b9fec28b7a590a3]
stable/6.6: [e7d2c477cffbf5de7e50e1d80638f14c607eb8c3]
stable/7.3: [46f1631f9ccbcabd0ea569897ecd5b47971caf7d]

CVE-2026-142824: ASoC: qcom: qdsp6: q6afe: fix clk vote response type mismatch

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142824

Introduced by commit 55e0753 ("ASoC: q6dsp: q6afe: add lpass hw voting
support") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f3c7bee984aa0ba2b48a44e16a6f3ec2c27f851e]
stable/6.1: [18cfafe23dc689cb692561b2f7994ad5959c8c2f]
stable/6.12: [520bb647f67e5a2535e981837606dee9b0da97fe]
stable/6.18: [a55460a33402c09a8733d5ddbcb6db9865de50be]
stable/6.6: [39be15d0c1463976ff7585e1e45cfe56ead60956]
stable/7.3: [4322459cc7a1e27abca472064ea44b8beaa04eef]

CVE-2026-142825: scsi: ufs: core: Clear stale UIC result byte before
peer DME retries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142825

Introduced by commit 64238fb ("scsi: ufs: add retries to dme_peer get
and set attribute") in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4a9b7640914b248eb7537d4507aa42db080586a]
stable/6.1: [18203c685171b5fa2026fe013d92ce03a229fa6a]
stable/6.12: [d1e7118d2d30355055ae484b3bd3aca11efefbcb]
stable/6.18: [657a3f18227d375fe34c565f511a268c63f20784]
stable/6.6: [cbe8f8d68a90729da79fe2a9d409ce6acd0a1d86]
stable/7.3: [c86ad7924cdba279e6d079aaf04048f3d237780e]

CVE-2026-142826: scsi: ufs: bsg: Reject UIC commands with a non-zero result byte

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142826

Introduced by commit e77044c ("scsi: ufs-bsg: Add support for uic
commands in ufs_bsg_request()") in v4.20-rc1.
Introduced by commit 9fb4c79 ("scsi: ufs: core: Complain if UIC
argument 2 is invalid") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ae42513205a38b811afedb6797f9f9c4de37b90]
stable/6.1: [a510df6b6c4836222b3dd783487ea47028a252a8]
stable/6.12: [d18cf19c92e2fafda2e581029f49f17a01244a02]
stable/6.18: [420e4a8f2a274effc4959b8bcfabed0d831bb7f1]
stable/6.6: [a59c6ed53ffcc50af065c4d0a973af3380753a20]
stable/7.3: [fab642b4b94e195052562ae21737acd6d4d303bf]

CVE-2026-142827: parisc: eisa_enumerator: Fix out-of-bounds reads of
the EEPROM buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142827

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0a3e153804f0c14f4159ddbd2b73483c9cb3577]
stable/6.1: [788d4ddd7ac9e86dac3e6bfe451b9b1bc658c1a6]
stable/6.12: [2ea8c5695c98d2bd3e20ad71bbd9dba22cf05584]
stable/6.18: [d9c558a9a047c6d768b7c915bdc978631c836f84]
stable/6.6: [da5b1f467e21b2e6f5e2e83685f920d9235a44d6]
stable/7.3: [ca12eac24875176507c99c937cd6e61180cc73bb]

CVE-2026-142828: net/rds: ib: don't enable IRQs in rds_ib_conn_free()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142828

Introduced by commit 745cbcc ("RDS: Rewrite connection cleanup, fixing
oops on rmmod") in v2.6.30-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f6fa1d60ec3ceb7e6c26aa91eadfef34f94014e1]
stable/6.1: [f88adc86694d00dc497d27f2e67cb5d23a1a8af3]
stable/6.12: [9a99127122a216e79073259baa32681f299f5b2f]
stable/6.18: [80ee045485b98533c5732f417df19229e3794928]
stable/6.6: [6a847c72dca79866fdcf8aed60458cd2abe1aeeb]
stable/7.3: [cae22ada1f145191866678c675eb511edc4ef4b5]

CVE-2026-142829: drm/amd/display: don't WARN when removing an
unallocated MST payload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142829

According to the .vulnerable file, this bug was introduced by commit
cb1e0b0 in v6.2-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [b18a7c6d75bcc883b39497863cc88c9ef4c6c85f]
stable/6.1: [fa4dbb65d5fafa60566860e2475cc4a67c428380]
stable/6.12: [df504bf02c92d3cdaee88aeac6d7c0eb0c0d6b15]
stable/6.18: [87a531b56f2b8992e6082c2e57ec034548bd11d4]
stable/6.6: [8f2d0b3610fb2e08333722cb489ecf1444f170a2]
stable/7.3: [bbfdf51b12908be615287a7fab5bead8cade346a]

CVE-2026-142830: ntfs: do not use a stale runlist pointer when undoing
$MFT extension

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142830

Introduced by commit 1e9ea7e ("Revert "fs: Remove NTFS classic"") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [258239e79b842e5246fb7f50758d9d15430f4102]
stable/7.3: [387a7e579d841ff45b3010edc91d8bc043f0ffd5]

CVE-2026-142831: sched_ext: Don't leave balance callbacks queued
across a pick retry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142831

Introduced by commit 4c95380 ("sched/ext: Fold balance_scx() into
pick_task_scx()") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ff0545e0c263727b200f60af47d0364e4d041bde]
stable/7.3: [35bf00f2356f4d5f5c26967c1581dbcecf10f40f]

CVE-2026-142832: cxl/events: Test CME counter expiry with equality,
not bitwise AND

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142832

Introduced by commit cd3b36c ("cxl/events: Add extra validity checks
for corrected memory error count in General Media Event Record") in
v6.17-rc1.
Introduced by commit d8145bb ("cxl/events: Add extra validity checks
for CVME count in DRAM Event Record") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b94ba9a1f2d5c57f2eec67d502bb8fdd1e53c87a]
stable/6.18: [d89452f33e825d01edb2e1128f683dfc0967d843]
stable/7.3: [f000f7c016e87e14700b552106c111da1167d42e]

CVE-2026-142833: irqchip/atmel-aic[5]: Disable interrupts in the
irq_pm_shutdown() callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142833

Introduced by commit b1479eb ("irqchip: atmel-aic: Add atmel AIC/AIC5
drivers") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0ca21fe111457c843624a835641bb490e704bb2f]
stable/6.1: [8d60c77380d6402ec8f652fa5edce3f559b9c32f]
stable/6.12: [18c6ab8ad60274bc6a8badeabc1ffbf0da4c6d97]
stable/6.18: [ce6abad3ea47d8a463f7f3f0de098b7c92f6c4a8]
stable/6.6: [c34c445cabf5aed5f92ccd7f781829cbd2e405ce]
stable/7.3: [508cb3b25e0d0ffa6075539954743e55a0befce8]

CVE-2026-142834: PCI: Set supported_speeds in set_pcie_port_type()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142834

Introduced by commit d2bd39c ("PCI: Store all PCIe Supported Link
Speeds") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [926767a9be8866d26cc27ca46c46c03d921e2193]
stable/6.12: [21d11290049549ab8f0fe93124d2067627d1069d]
stable/6.18: [8073652f5c220dca8bc07c94268a5e15cce921a4]
stable/7.3: [c0b372282f98d50ed63d692e557d2b18b68878a4]

CVE-2026-142835: ARM: 9520/1: cacheinfo: avoid out-of-bounds write in
populate_cache_leaves()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142835

Introduced by commit a9ff944 ("ARM: 9433/2: implement cacheinfo
support") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [41a3f4bc3e4ae4722fd24743bf3f286cea14e3dc]
stable/6.18: [e9eb621dc62b51f33539cb70c23ffd495e0eec8b]
stable/7.3: [5f30d03459766088a58fbfbb7a087fdcc2db63f0]

CVE-2026-142836: ALSA: cs46xx: fix unit mismatch in DSP code area bounds check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142836

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd65108f5001ffb416dc9bd37ec1893f55cff24a]
stable/6.1: [e2604712a9cbbdddeba1be02dcb86ff87972c52c]
stable/6.12: [183cc1c1c47d095513d1ab43aacba9771d8ab5e6]
stable/6.18: [15e36dc9be7b6050045de4b44ab518f3eec8ad3d]
stable/6.6: [579f615bd0f7e38b12a5de5615ca671aca030fc7]
stable/7.3: [7f0c621d6a94dcf65c9af9af37063f5235170714]

CVE-2026-142837: clk: qcom: ipq-cmn-pll: Assign .num before accessing .hws

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142837

Introduced by commit f81715a ("clk: qcom: Add CMN PLL clock controller
driver for IPQ SoC") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [231bbd135772390522be3656b34b49ea3039eccf]
stable/6.18: [29d810702de082a48d7afebd86c87d9a15b41ff1]
stable/7.3: [324cc3d6fafeebbad8892e25c23e018a98909ec5]

CVE-2026-142838: platform/x86/amd/pmf: Fix power_supply refcount leak
in amd_pmf_get_battery_prop()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142838

Introduced by commit f4627df ("platform/x86/amd/pmf: Add support to
get inputs from other subsystems") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f3eebbbd1033de0abcc2694ba4b455d30fe33f9]
stable/6.12: [f883de7f96c5748bd6f834c4afdedb7142315574]
stable/6.18: [3857d41c7d4db8ad2a6891e3a88ba6e8ef56e075]
stable/7.3: [7e24cff8bb8147ddc4ca401255e3bfa6bbf1dea4]

CVE-2026-142839: platform/x86: hp-wmi: fix heap OOB read and memory
corruption in hp_wmi_perform_query()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142839

Introduced by commit c3021ea ("hp-wmi: allow setting input and output
buffer sizes separately") in v2.6.39-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6dea092b261f04d632411c2be52d13190f5f67b1]
stable/6.1: [14954f322392d37c864188f095f1707f5c9a8e5d]
stable/6.12: [56b4fa4d435e1ec52257692289cef9bff1bc79ce]
stable/6.18: [d904db0a4d32bd49cff2476bf11cf0715c444804]
stable/6.6: [de1c1e4194f08b5f63df004e7172ea797b02a8df]
stable/7.3: [d2f87a7eb3de026deb7ddc859758a0ca27cc88ed]

CVE-2026-142840: mm/zswap: publish the initial pool with list_add_rcu()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142840

Introduced by commit 91cdcd8 ("mm: zswap: optimize zswap pool size
tracking") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1dd5e24a82d19bff8eef50ba8205d4776584aff]
stable/6.12: [1d69b96df396bb54e0ed6be9be7bff9bd7d9bb41]
stable/6.18: [18223e4783fe08229e489b766c13d5abbd648b2a]
stable/7.3: [be83045ebb7d2dbda4657e837d6c418d200ace39]

CVE-2026-142841: ext4: skip extra isize expansion while unmounting

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142841

Introduced by commit f31173c ("ext4: refuse to create ea block when
umounted") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt stable/6.1

Fixed status
mainline: [418adcde99032194416248168df810535a1a93f9]
stable/6.1: [f5031e378e50aed563489db41c54a65356aca9ff]
stable/6.12: [6d9c2843d61183c4a9573f77d675ccbf8eba3e1e]
stable/6.18: [2de6fe2980963a1b23676bff90e4def80646d162]
stable/6.6: [6ea4264d66b6bb22a6bf5a8dce3d70dfed85ec4c]
stable/7.3: [ec3c1b42566e6a66f643cadbfd14bdb250c4bf02]

CVE-2026-142842: ext4: fix fast commit replay failing on a read-only mount

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142842

Introduced by commit 8016e29 ("ext4: fast commit recovery path") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e1a881ea4674876721cab97680d1d8308f90e9a4]
stable/6.1: [70caf777b43f6272f88a41941b0c592a0fea9e04]
stable/6.12: [0772df264e36c86e4e293d2daef7cac1b7fc549b]
stable/6.18: [9e7b9a6cb744844559911a5c8ff6e627aa9de9c6]
stable/6.6: [8fa085f4bc32dfa420e2b54c197d5cb2d5ee830f]
stable/7.3: [33a29d9cdf7dd89ed61295ce32ee4fe8db023ec9]

CVE-2026-142843: spi: stm32: fix double free of SRAM buffer on MDMA fallback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142843

Introduced by commit d17dd2f ("spi: stm32: use STM32 DMA with STM32
MDMA to enhance DDR use") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0c5b0c3eb1d6daa1117dacd32589196f52109cab]
stable/6.18: [66cb7a60e0aa81c3426895ca1f98deb33411c47d]
stable/7.3: [fa00fa501717427bd4335ec7261f7e668bdbb4ff]

CVE-2026-142844: wifi: mt76: mt76x02: validate TX-status rate index
before mac80211 handoff

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142844

Introduced by commit 7c1f888 ("mt76: unify send_tx_status and related
helpers") in v4.20-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fbd12e8dabc8a9d2e81f427906749b4cff85d641]
stable/6.1: [7029520941cce29b729502b1de34bb079bbc4677]
stable/6.12: [2d8a354ab5c200a8e3ef50859eb3a22e2f0a9399]
stable/6.18: [ffbb00ff33fe7399362dbbb23f34ef0c3e7704e0]
stable/6.6: [5f489efeadc53cc61f6dc581bc8636c93fdc0654]
stable/7.3: [ba6e31ad27f0acad5e2433adfed0fafaad54bedb]

CVE-2026-142845: mm/list_lru: don't copy stale shrinker id from
non-memcg-aware shrinkers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142845

Introduced by commit fafaece ("mm: switch deferred split shrinker to
list_lru") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a100811c7c5fa39d452ff2e380bd14efbc0208e]
stable/7.3: [83584cc1f14d9102b612529fd26182f050f2cfad]

CVE-2026-142846: mm/page_table_check: skip zero pages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142846

Introduced by commit df4e817 ("mm: page table check") in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [33afd07412a1efe5b750a3fd5eb0272ebdd12761]
stable/6.1: [f7be6deb517cd72371c8078d2b21b0abe7078475]
stable/6.12: [40e721dd3c582b2f77871a6521fa8d309e26e81a]
stable/6.18: [5025b3035b74cba1bdd3a7d753338dc6cdaea47d]
stable/6.6: [325a2aeeaa0425378c958ddf12b4bdcd418a94eb]
stable/7.3: [85acfd8dba81887ad17ef32d4531b2c896843d50]

CVE-2026-142847: mm/page_isolation: fix UBSAN shift-out-of-bounds warning

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142847

Introduced by commit b2c9e2f ("mm: make alloc_contig_range work at
pageblock granularity") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eba0e6297edd60a85bc96ff5cfb734d066af62dd]
stable/6.1: [13d15873655030010b615b0e96675effcf621d4a]
stable/6.12: [252b493a49b0848c763aae0184155a95d52a6bec]
stable/6.18: [a793ea58f4a0f4797dabc8d57d92a143e02a9267]
stable/6.6: [85b18d50afca50166976362e822cde31d5f187e4]
stable/7.3: [ff51185900dd9accc8842a3f1bf85530ce501496]

CVE-2026-142848: floppy: don't store a stack buffer in timeout_message

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142848

Introduced by commit 73507e6 ("drivers/block/floppy.c: remove
unnecessary argument from [__]reschedule_timeout") in v2.6.34-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [66be62ee5d64b6ad1285978644798d8611add931]
stable/6.1: [fb8a22a7a16cf70cb2e43454852ad631067d8b8a]
stable/6.12: [619eaa2a3050c4ff5b645f091087823831f2a317]
stable/6.18: [79c9a5bb4b3c504ddf494f8dfaaeba86c7222464]
stable/6.6: [0e086dfdc426dbde6ecddccad572a81076471899]
stable/7.3: [74319a568e8e2dfe8ea029acce7c975de11f3412]

CVE-2026-142849: xfarray: don't crash when sorting if array element
crosses a folio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142849

Introduced by commit cf36f4f ("xfs: cache pages used for xfarray
quicksort convergence") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [329750292e9dfbb594b375d7b30cf5ddb58b7bb9]
stable/6.12: [a9be490d66302df78797ea8f0243851f09459815]
stable/6.18: [ee0798f0ec8149774acd78dc54ce3b928210dad3]
stable/7.3: [04123ffb185934183944befdc5cbbb67ec8bb5b1]

CVE-2026-142850: crypto: nx - validate 'ignore' before subtracting in decompress

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142850

According to the .vulnerable file, this bug was introduced by commit
ed70b47 in v4.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b5c2df42977390a71f1940def5be9bd5c69ac2e0]
stable/6.1: [a838c89ad33e40ebf802218551174dafe3ebefde]
stable/6.12: [51f478985b6466952635c9c6fd7531ebbfde8b54]
stable/6.18: [5ecd94581c322d6998f50c32e4fa00f935847059]
stable/6.6: [fa054bb88efeadd0aec875b0e6cb8fea961ddbf8]
stable/7.3: [043e094c5550a8b0d4073d4f531f5f403a423e2c]

CVE-2026-142851: media: em28xx: fix inverted tuner capability check
for VBI device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142851

Introduced by commit 8e53399 ("media: em28xx: Add support for Empia
em2828X bridge") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a8296bfabd1112e690aad9acc7de3c431f39d0e6]
stable/7.3: [d4855cfbaf1c41a35a5fc54d6245d7924934e14b]

CVE-2026-142852: media: mali-c55: Check the statistics buffer address
before filling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142852

Introduced by commit d5f281f ("media: mali-c55: Add Mali-C55 ISP
driver") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [907273d00dabc60494a691907cfb9bb9bb50ab2f]
stable/7.3: [fe430842befe6f995b3017aae71a417434b6af50]

CVE-2026-142853: clk: tenstorrent: Assign .num before accessing .hws

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142853

Introduced by commit 23c8ebc ("clk: tenstorrent: Add Atlantis clock
controller driver") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da9f1312b06e4c03d43d21494fb5beea7f9e096d]
stable/7.3: [46a0b522242d53852ec64b3c0875c9982bbf4fd0]

CVE-2026-142854: fs/ntfs3: reject an oversized resident attribute on
the inline iomap path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142854

Introduced by commit 099ef9a ("fs/ntfs3: implement iomap-based file
operations") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [456189f9c714dee6716c2a3aad908e63830cac66]
stable/7.3: [69945942b1221a15a468748046de93947596dee4]

CVE-2026-142855: ASoC: sdw_utils: clear stale RT711 device reference on exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142855

Introduced by commit 8116483 ("ASoC: Intel: sof_sdw: avoid oops in
error handling") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c7df141dcabaa5370b5e52a9d64e2c1ea13a338]
stable/6.1: [66d77d1f87e7a7945abcc7a6bd6cd8538f7c5c3c]
stable/6.12: [8aeec50673467d278a3e5c6f1552d0304da9df6f]
stable/6.18: [e2f717de9bf3673306a4a4ec36c3856bbf1ffbb1]
stable/6.6: [baf82cbdf90cef59525de67339d6e5474db5e845]
stable/7.3: [1a75ff14062d015305de5c2e85ccc01afe0adb49]

CVE-2026-142856: media: meson-ir-tx: Prevent divide by zero in
meson_irtx_prepare_pulse()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142856

Introduced by commit 49be1c7 ("media: rc: introduce Meson IR TX
driver") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [05d9c515cf13056875abbf73adb4a19dd7ba32eb]
stable/6.1: [f8cd860da74e9d378c5ac2f85904b0e76d256753]
stable/6.12: [1df745e85bb37bcea7e36ca0be1de599fc0490a5]
stable/6.18: [979378aa62727f97e0f42793fa822da14875a6ed]
stable/6.6: [5322d154afa3e5d85d85a86f9fbec1a0d63b511e]
stable/7.3: [474270892ac83e5595a7709a754d469a25c07921]

CVE-2026-142857: leds: ktd2692: Pass context to regulator cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142857

Introduced by commit ee78b93 ("leds: ktd2692: Fix an error handling
path") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt

Fixed status
mainline: [c73e9f04445f361d5f19ca2edfde742ce18348ef]
stable/6.1: [721a8d471d288febdb35536e1ff30478b0d392b0]
stable/6.12: [3b5ca1a674e9b0145201e4b2b8b47ea174c47d27]
stable/6.18: [63e6c760dab0a59772e55cd7268fdbf4b9025421]
stable/6.6: [2e47c7d093080463eb46fafce7278baf2db5bcd2]
stable/7.3: [ae1b1eb10dcf4be87f859a38d1ec06d691308232]

CVE-2026-142858: ata: libata-scsi: abort multi-sector pass-through
commands when multi_count is 0

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142858

Introduced by commit 1dce589 ("libata passthru: support PIO multi
commands") in v2.6.22-rc5.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3bab8c7e0c6ba187a47163a1f71477213a278c48]
stable/6.1: [c6e42762df7d50c9c33d807d6763ff45a375e859]
stable/6.12: [7e1052d3ab39fb144d46673cc69e5a377c3892d8]
stable/6.18: [2c4be2b6248f94e3163ce9634db8112d8b9a93fa]
stable/6.6: [30c40077827d8ceeda247579758cada74bc44a7b]
stable/7.3: [ce74798da24b35c68b5c2affc78ab3ccec5e0464]

CVE-2026-142859: media: vidtv: fix uaf in vidtv_bridge_on_new_pkts_avail

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142859

Introduced by commit f90cf60 ("media: vidtv: add a bridge driver") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2af02ccd048b77713695d7817cf645ca50bf349e]
stable/6.1: [9c264306365f1def8eb6a127f8ced65a8b43af5e]
stable/6.12: [476a2d3c0e4fb456aa3581842e4397c44cfe2ad0]
stable/6.18: [b60a01c63970755090eeac0ba4f8246efad77995]
stable/6.6: [f25bd546304c2b40e580450054400f957343ccf3]
stable/7.3: [7368f8cc360057f1ca10119eaa7c5ffac79045e3]

CVE-2026-142860: clk: mstar: msc313-mpll: fix off-by-one in clock
array allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142860

Introduced by commit bef7a78 ("clk: mstar: MStar/SigmaStar MPLL
driver") in v5.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [712b75152c00a8ab0c56dbfe34caf88e3870ddde]
stable/6.1: [b47c94d4e530c001efdc18070d4d8106e5752b90]
stable/6.12: [4352760accafc4767928e7292b1c90e0a0aedecb]
stable/6.18: [cfe382cbabf6d5be415009cad6c58a2cf4f6a8b8]
stable/6.6: [f9a13ce0de6039bd5336ebeadbe70d3d2ec3c58e]
stable/7.3: [698119b61439da00f6148b43fb96e76d6492ddd0]

CVE-2026-142861: memory: brcmstb_dpfe: Fix out-of-bounds access due to
DCPU offset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142861

Introduced by commit fee5f1e ("memory: brcmstb: dpfe: support new way
of passing data from the DCPU") in v4.16-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c0b82d087908765c6c7daeb06943e21b78d523e]
stable/6.1: [699fd680cd30a48915846b1ae9763ccef9d583ea]
stable/6.12: [1e5d89f835d55e59e2fcfb7e2407d74bc3983695]
stable/6.18: [5aca21d188570b8b86356a562c7a668a51b1d088]
stable/6.6: [6c1832ac2d8f143349e1b2597d3f43b9f7a2fc30]
stable/7.3: [d0e60dcada94dec8aa390974d47e39b3a14677a7]

CVE-2026-142862: soc: qcom: pmic_glink: Fix device access from worker
during suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142862

Introduced by commit 080b4e2 ("soc: qcom: pmic_glink: Introduce
altmode support") in v6.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d0767c5cd878707fd6711023731549c83563840]
stable/6.12: [2814932ceb5d8a9a56376a0bb7fced58b12e4cd7]
stable/6.18: [dbc6a106ad2dd8ffef5d6819d8f6dbebf043e822]
stable/6.6: [39e9208b062fcbf50fa3e717fb33d857e7ba4923]
stable/7.3: [608664dfb2a3ebef8caa5d15e9150fdb3c7c3399]

CVE-2026-142863: soc: qcom: geni-se: Fix fw_end computed before
round-up; propagate size to caller

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142863

Introduced by commit d4bf065 ("soc: qcom: geni-se: Add support to load
QUP SE Firmware via Linux subsystem") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1750c530e9b9b75c8d1b29d3c76e052a049f51f]
stable/6.18: [bb6277d4f59e2e91fb236cbece000dc0ba3c443c]
stable/7.3: [8337359748cc070e0c95bcc544b17762b066bd7e]

CVE-2026-142864: mptcp: fix MP_CAPABLE token migration when cloning reqsk

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142864

Introduced by commit c905dee ("tcp: Migrate TCP_NEW_SYN_RECV requests
at retransmitting SYN+ACKs.") in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2093bc7fa50056fef8620d2b82bcb2e9a0a5575d]
stable/6.1: [4a6f2332f42fa49b8e90ffa663eb285e697e1a22]
stable/6.12: [05a09cd6a5ef8df16dcfb041e05ae0bee71787b1]
stable/6.18: [6ee87cd8ff4b8b5b6d14837b9f9cf8b112082f73]
stable/6.6: [50de3e241b0ffcec04c1fc0220759e9e946fa582]
stable/7.3: [7f3ea4dc421718f51b9b123df8bffeeed1aab4b4]

CVE-2026-142865: init: fix early boot crash with bare hostname parameter

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142865

Introduced by commit 5a70462 ("init: add "hostname" kernel parameter")
in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b6bec5b63a5b812145e53aaad1e63661c7214f93]
stable/6.1: [c7132afc72f2e3bb76c5aba16caf0ca511f3068a]
stable/6.12: [86c6f9543665bf5fcbe4f16bae47239720a5b7d1]
stable/6.18: [46e0c9c62927b0dbef2d284d2aa770eab588ebb1]
stable/6.6: [1903e23b86ab993db5722f594aa0fa13ca370717]
stable/7.3: [4b935a9de79e18130add24cd324d0c16ea15bd0c]

CVE-2026-142866: md/raid5: fix NULL pointer dereference in raid5_free_percpu

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142866

Introduced by commit 29c6d1b ("md/raid5: Convert to hotplug state
machine") in v4.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [41742e35268d6a45161b187f51f42bc2ade14d0d]
stable/6.1: [febe0bf350cbf38bb75241234aea2948b7f2eb90]
stable/6.12: [9410f368f1b70a564950d714ba3b9b145eaa93dd]
stable/6.18: [45ceac48961d92e1d056457a5690cd95d2f25450]
stable/6.6: [b643d32dfd3cfeac237eb9795dc795f766181342]
stable/7.3: [8b8435630e45636664fb9bb0da7f0822be955464]

CVE-2026-142867: ACPI: SBS: Fix NULL pointer dereference on allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142867

Introduced by commit 9460eaa ("ACPI: SBS: Convert the driver to a
platform one") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2b30842e52d9a364428b598f5edd4b12fa772f5a]
stable/7.3: [95eb501ca34540176b8cc9d1ddf7cea1d62b172e]

CVE-2026-142868: aio: prevent eventfd/epoll recursion on poll

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142868

Introduced by commit e8693bc ("aio: allow direct aio poll comletions
for keyed wakeups") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [398e3fa789aa5ffddc8689d8cbc7b31e1824130c]
stable/6.1: [3452c46499c4e60087f907c91637eb325d541753]
stable/6.12: [17dd102dcaab51ea9323ede174978ab6fe4a62eb]
stable/6.18: [96540793dd7e55b81e0724e9efa024bbd26dbfaa]
stable/6.6: [3ab92a6d711792c3c86b428dfb658151e0ff7c5c]
stable/7.3: [75484c58a1b75518f405e61cd20bf67afc245a7d]

CVE-2026-142869: assoc_array: don't lose objects when a shortcut is
split on a word boundary

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142869

Introduced by commit 3cb9895 ("Add a generic associative array
implementation.") in v3.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a62c32760a8fbf464a7388853d19bc62c5cc423]
stable/6.1: [82e9025f6b7ee56dbdce7afa3fbc7d8bebb94bee]
stable/6.12: [d1cecb9eb3aefdbfb080dbbe25759cc88f156227]
stable/6.18: [ef21e27b5023cfca26a7b60fbdfd65580bee98ad]
stable/6.6: [268f2e407f0ce2283fb6499ecdb8d638fd7194df]
stable/7.3: [8eadc369b9dbd31ac8d4d8815f1cb671f355d29c]

CVE-2026-142870: fs/ntfs3: validate the EA value length in ntfs_read_ea()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142870

Introduced by commit be71b5c ("fs/ntfs3: Add attrib operations") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [351817226fbf0031c4c63d1f5d7f15c3172312eb]
stable/6.1: [365dbe4103d45ffae69c67dc792a2a9ad7db32cb]
stable/6.12: [4e430d82526c15a71286ba439185937c313da2d1]
stable/6.18: [8c384b0c832852aab6a8c8529360abff9d5f6d98]
stable/6.6: [612f7ce7898bdd03123ae899e31eb94247042ff2]
stable/7.3: [f63c866dba9ca7c79cc41443bdcefb04ac86e232]

CVE-2026-142871: iommu/amd: remove obsolete domain pointer warning on release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142871

Introduced by commit c21b347 ("iommu/amd: Set release_domain to
blocked_domain") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa77b023eb80cdb297ff32f6b13786e483a81ca8]
stable/7.3: [399c8fb1fafc9114877125bc5c8e3225d4f8222f]

CVE-2026-142872: net: count last skb of each sk_backlog pass in __release_sock()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142872

Introduced by commit 16c6101 ("net: call cond_resched() less often in
__release_sock()") in v6.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [c4e4056b21355356f6a95bcdf03a850edd9f49e7]
stable/6.1: [9e69fe5338cf1cd7e71ad63c72ab59b7d10ead4b]
stable/6.12: [e8fb61e46c860f9401f2862a15869c82444b4278]
stable/6.18: [f5130be000f0eb71a7359244d41b2ec3ffb08488]
stable/6.6: [449c7cb63175f4e14a8559ef8759f4a987afca1c]
stable/7.3: [55e4044c1bc87e69b127790d4e73d34dddb9afdf]

CVE-2026-142873: ALSA: usb-audio: qcom: Check the return value of
qmi_handle_init()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142873

Introduced by commit 326bbc3 ("ALSA: usb-audio: qcom: Introduce QC USB
SND offloading support") in v6.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a3cf5ebab5f1db9e6f751e2a08df05a84f37ea57]
stable/6.18: [a3eafb95da4a02ea656bf4d5ad735b953ae5626e]
stable/7.3: [bcb37b8abc6d4a1e2a6e7983d86a24e25f7ab53a]

CVE-2026-142874: drm/amd/display: Reset DET of HUBPs without a plane
before outstanding updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142874

Introduced by commit 7a1eb66 ("drm/amd/display: Perform outstanding
programming on full updates") in v6.12-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f3afbf7d832ab138655afc96bd42226775d03ce7]
stable/6.12: [4cfe68b2248cee0353579139fbb044967da81464]
stable/6.18: [f7426011a30947397fd49cf6ac482efc782640aa]
stable/7.3: [782b15f2d211ef36e6741a77a2f70ce6dccd9673]

CVE-2026-142875: drm/amdgpu: stop the schedulers before preparing the GPU reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142875

Introduced by commit 290f46c ("drm/amdgpu: Implement user queue reset
functionality") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b40c07c7ae9f80ec5277bc44c63f354ff581077]
stable/7.3: [eb0953398da65ca317e84a6a9607359f5699728e]

CVE-2026-142876: drm/amdgpu/userq: wait for GPU reset before mapping
or unmapping queues

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142876

According to the .vulnerable file, this bug was introduced by commit
6c42559 in v6.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [623507b8f4fe24851b2f1cb2c177f8ae3c8584b8]
stable/6.18: [901615891d4046d379bd579e536e2ccba395b84f]
stable/7.3: [946561d189340d04ea916971fb715aef5caebe92]

CVE-2026-142877: mm/huge_memory: set the mmu_gather page size in zap_huge_pud()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142877

Introduced by commit dbe5415 ("mm/huge_memory: add
vmf_insert_folio_pud()") in v6.15-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [466d6844c8f19fba16b668b49861bdb8d7ded282]
stable/6.18: [ac4c149cc0732a33e9d211d5ee9a49aac7878c57]
stable/7.3: [bfd0c1c711660dd5c090a57f1aced2af262a679c]

CVE-2026-142878: ocfs2: wait for filecheck kobject release after a failed add

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142878

Introduced by commit b9fba67 ("ocfs2: fix error path kobject memory
leak") in v5.2-rc3.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [a25c02af29c3e95128e4343fceb4bdace8e480a0]
stable/6.1: [087af0debe3b0d04f62ba0900e85b6f38e3403f8]
stable/6.12: [91e265cf533448a309ba0b481707c32e0e26aa37]
stable/6.18: [74fb1f927408bcf10d8ce3da7909ce686a07dd3d]
stable/6.6: [83ffb1dda5dc2e3920f856ed263582594a212b1e]
stable/7.3: [9c81fade880026ec85cc2b50b80fd30599473372]

CVE-2026-142879: mm/migrate: snapshot the source nid before the
misplaced migration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142879

Introduced by commit e39bb6b ("NUMA Balancing: add page promotion
counter") in v5.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fe623a81ad9eddf10059b4e44bca0440d9120613]
stable/6.1: [4a843e3d55d194fb1e49fb85b579028e80392cec]
stable/6.12: [f9a41150ec9720ea1b140f5fd0d8a3466560baae]
stable/6.18: [0dfdc739e124badfaeefa63dddde51ea7b6db214]
stable/6.6: [7643b5e6aabda50f5b3475b4917af157b4fe83d2]
stable/7.3: [632853f04454fd1f424996070f636856796a8efb]

CVE-2026-142880: mm/page_alloc: mark pages freed by
__free_pages_core() as not tagged

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142880

Introduced by commit dcfe378 ("lib: introduce support for page
allocation tagging") in v6.10-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b6732c6d43139ea56de8bc62e87ace8543ef784f]
stable/6.12: [d7f18d77ba2af6180279a44bea23f95616814ddf]
stable/6.18: [c9f177a1e17e546fc144f4da4699a8eb78fb717e]
stable/7.3: [1193e0a0ccd9bb3f32cae12b6ffa1f817985d28d]

CVE-2026-142881: 9p: fix caches_show() out-of-bounds write

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142881

Introduced by commit 86db0c3 ("9p: fix /sys/fs/9p/caches overwriting
itself") in v6.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [2acd800de8827b7cdce8cb5c2c63b8e8608ec8e3]
stable/6.1: [142f0f3fd42d526a623a94e69c99c4bc0a9f1c6e]
stable/6.12: [ca1f5490b88cbc5a8f8c5ca9468a139b172b0ca8]
stable/6.18: [daafe568c006de0364d317ada53fdd490305ea10]
stable/6.6: [20257ac733d8607c58358b0849c3c6a2928c4179]
stable/7.3: [7c93625e382b1198dcda6777ba95d70480fff848]

CVE-2026-142882: net/9p/usbg: clear stale request context after abort

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142882

Introduced by commit a3be076 ("net/9p/usbg: Add new usb gadget
function transport") in v6.12-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b58943dd690eb9b76c652e735789937a03f3d30c]
stable/6.12: [d6bc7edbd56c062fe5aa43b0043d8f71e629de4f]
stable/6.18: [b43db97bde49c73f05a33104ef879d87d9a2ec8c]
stable/7.3: [c005fd8368ab48f5eec0d0984f4a60de0729f30a]

CVE-2026-142883: io_uring/sqpoll: don't set IO_SQ_THREAD_SHOULD_STOP
on thread exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142883

Introduced by commit 22d9db9 ("io_uring/sqpoll: don't attach to a
thread that is canceling") in v7.4-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fca3ff9e2eee7d285585daf51942e0b5e2be354a]

CVE-2026-142884: NFSD: Complete a cld upcall when the daemon closes the pipe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142884

Introduced by commit f3f8014 ("nfsd: add the infrastructure to handle
the cld upcall") in v3.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a83fcb50f3c25c493cc4389619340fefe9d6ac4]
stable/6.1: [8a69b607434503c8c5a59d05fcd9e53f2d4fabf3]
stable/6.12: [5be823bedc67f9babb856d24c3370b23bc9b1f6b]
stable/6.18: [51ad0a04107f509cbc640564e0075cbed4ff9f71]
stable/6.6: [23961f907e16df5f0681979e03b2a266f8f741e9]
stable/7.3: [5c9944dc69356a8fa4dcad0254fa62e488e950b3]

CVE-2026-142885: xfs: check for buffer overruns when examining
local/remote xattr entries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142885

Introduced by commit 13791d3 ("xfs: scrub extended attribute leaf
space") in v4.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [91c41f9524906a8ebd2ae68c98a07b4bd5255ddb]
stable/6.1: [dd0d09f490aef8e261bd15d7e55f193226d8e8fc]
stable/6.12: [36761ed167bfe5e6fb7d8e8532582d3b17e6f251]
stable/6.18: [3b210a9042933f54e3b26878b6180c02162afb60]
stable/6.6: [d4a0973e1e3da24246e513bf34ab06cb2ceebe7f]
stable/7.3: [0cc08b2ea0908cb3b2bf227b9a4fec0cc96aad91]

CVE-2026-142886: media: ipu6: Fix firmware config leak on stream start

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142886

Introduced by commit f625e8d ("media: intel/ipu6: input system ABI
between firmware and driver") in v6.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d3d9bc694fe087c672c3ad5871984dc45cd9f425]
stable/6.12: [5bd3fc9175353b15594fb894bf342501fc0e6a47]
stable/6.18: [ae75dadf1fe6b9c2962778a7476bc48bba622e05]
stable/7.3: [0a91cc374314ad2edae8e86650e4bd6c43c1d27b]

CVE-2026-142887: PCI: cadence: Store the core controller in platform drvdata

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142887

Introduced by commit bd22885 ("PCI: cadence: Refactor driver to use as
a core library") in v5.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cfe96ce583c51bf6e034d4038c652a1e8227867c]
stable/6.1: [8d3c16ddee6452c8e9b4399c4193f0bff7c4cf80]
stable/6.12: [4967f334bccc790bcc06065b091998d345b4a16b]
stable/6.18: [4fc3d8dc30d7ea9b79c76c636196546fc04eb812]
stable/6.6: [7fb9d9bce94dae3061d16352d6492d044c10e5f7]
stable/7.3: [dc2b7bc1bf881f28546d3b6019f45a386f91c202]

CVE-2026-142888: eth: bnxt: resize Rx head buffers when rx-copybreak changes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142888

Introduced by commit 152f4da ("bnxt_en: add support for rx-copybreak
ethtool command") in v6.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [09f10efee6f93863ea71489ce84563f4d51787f6]
stable/6.18: [83cf50667da2c1e3af21c096beda98396bd8ca47]
stable/7.3: [25c6ce4d12bfc36a24d6fd9ba346eaf44acf21bc]

CVE-2026-142889: apparmor: remove unconfined_profile() check in inet
socket mediation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142889

Introduced by commit 89ac6aa ("apparmor: push inet mediation into
profile callbacks, and improve auditing") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1f5428b9f9bfb9dab6828015a5254dcd7c582a01]
stable/7.3: [fd51e06e345d1bdafcfb6d08c6b9eea6e0b66784]

CVE-2026-142890: namei: don't assert S_ISDIR on a stale rcu-walk inode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142890

Introduced by commit e631df8 ("fs: speed up path lookup with cheaper
handling of MAY_EXEC") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e227cdac03dffa896e02ed7260f9149c4c382715]
stable/7.3: [49b4791b48c1240084eb137ca2a2ea18de128461]

CVE-2026-142891: nvme-loop: don't BUG() if a scan runs beside a reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142891

Introduced by commit 3a85a5d ("nvme-loop: add a NVMe loopback host
driver") in v4.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [64e21d782020e267ca57765a30216c38b34f296d]
stable/6.1: [7eda07f7f8ccf7bf7a5e9514014eac99e8410dd0]
stable/6.12: [eca0cfe5eb4b7a6488476a862cb38edae951aa64]
stable/6.18: [586c80bd86228d759298aae3714f3a2dd39ed303]
stable/6.6: [9bd1ee9869deb35f962d93ec7b13a7c9f13bfc1d]
stable/7.3: [c93411299eb8c016588452d0af27dd47cba6df0f]

CVE-2026-142892: ntfs3: release ni_lock before dir_emit in
ntfs_readdir to fix deadlocks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142892

Introduced by commit d62cf68 ("fs/ntfs3: hold ni_lock across readdir
metadata walk") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a5aa6c45072b54c8d97c5d54bbdf18aabf0ee6d]
stable/7.3: [7298c7d60108c72400f4cdd028ae481265cd080a]

CVE-2026-142893: bpf: Fix out-of-bounds btf->types write for split BTF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142893

Introduced by commit 951bb64 ("bpf: Add in-kernel split BTF support")
in v5.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c476d2b73056ed151c3f8b884c627c75999ed7c]
stable/6.1: [a2f2f3b32dca430bffc033ac06cc97cba551c171]
stable/6.12: [e6583935e3bf07e2a75af622d675afc20e3ddb59]
stable/6.18: [2752532f5f9a292457a31090a62334f5ef40e0b4]
stable/6.6: [5dd99faf54c2b874b72f6c452c4da8e462b4f9f6]
stable/7.3: [edf4ae4ba4e7fabc1003c66aacaad2529769573f]

CVE-2026-142894: net/rds: do not fail init when CONFIG_SYSCTL=n

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142894

Introduced by commit 3e50484 ("RDS: sysctls") in v2.6.30-rc1.
Introduced by commit e6babe4 ("RDS/IB: Stats and sysctls") in v2.6.30-rc1.
Introduced by commit c6a58ff ("RDS: TCP: Add sysctl tunables for
sndbuf/rcvbuf on rds-tcp socket") in v4.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fbea154a86641d2543a871aa19f7c77a366de542]
stable/6.1: [e5f56b3202c33337a65ab4c4f019c6fed69eb6bb]
stable/6.12: [feed9ef31f2e10d24591896ffe67aca28c5b9bf9]
stable/6.18: [a44fb05720d1ce02c2c1e1731614595819db0202]
stable/6.6: [e797c9a33afe7ef07c9af1bd42f453e353b73467]
stable/7.3: [0dd3cabf0fc8c675ee550681e6b9bf8f4e11378d]

CVE-2026-142895: maple_tree: fix maple_range_64 crashes in RCU mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142895

Introduced by commit 54a611b ("Maple Tree: add new data structure") in v6.1-rc1.
Introduced by commit 2e5b492 ("maple_tree: fix freeing of nodes in rcu
mode") in v6.3-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [baed735a956f2a7badb5436bef6810303034f920]
stable/6.1: [3e281a44533b3bb5476d1fa7960b403b215e52ff]
stable/6.12: [644bd517701ddff603a263414f8fbc44d81bd179]
stable/6.18: [927794f131debefd81a1dbcb872008ebe345aeb2]
stable/6.6: [c0785cd8f98d92a49dd7a6ec40ee3c59ffb12bd1]
stable/7.3: [2ef14d46311a598b1473717708fef505401ec8ff]

CVE-2026-142896: tls: avoid field-spanning write when copying crypto info

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142896

Introduced by commit a7b75c5 ("net: pass a sockptr_t into
->setsockopt") in v5.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c43c1c24f3cdc0d2d3f59e5686573ac3129637aa]
stable/6.1: [b92cd530e692fceff6c40187c700e94033fe5f9c]
stable/6.12: [c72fbed869f9fc1048323d6b90c462c4e14d95c2]
stable/6.18: [7a55f31d959668bcc072e33b2e6ae3313f21d600]
stable/6.6: [202c9cb2130528f0ce9845b0f04879ee75d78a3c]
stable/7.3: [69bb302af0ee1b570a49689970367ccfee406b1c]

CVE-2026-142897: net: pse-pd: si3474: fix use-after-free in ancillary
client error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142897

Introduced by commit a231723 ("net: pse-pd: Add Si3474 PSE controller
driver") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [70c29b35fd87f87a7b8dad6eb8d55ce54a0d549a]
stable/6.18: [d0c804e8c72f373b2a8ef2b773fa50c55bf6c7b3]
stable/7.3: [c114b21a0a6d80af6b0473517efce35164f68990]

CVE-2026-142898: ibmveth: step past bad RX correlators instead of
spinning or oopsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142898

Introduced by commit 2c91e23 ("net: ibmveth: Reset the adapter when
unexpected states are detected") in v6.16-rc1.
Introduced by commit 860f242 ("[PATCH] ibmveth change buffer pools
dynamically") in v2.6.20.16.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c9b95adc755f2396307be676ce838161fb011986]
stable/6.18: [7bfec4697f3d3e74b4e81eaecd0bf6d08591d9a9]
stable/7.3: [7b6a6d2c1ac8b3bc15634cef9e313fffbd9d1c15]

CVE-2026-142899: fuse: validate folio state before
pipe_buf_try_steal() in fuse_try_move_folio()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142899

Introduced by commit 394244b ("fuse: support copying large folios") in
v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [15c20483d91589f868fe7a72aec4b97dc68b931b]
stable/6.18: [59f2123cc2988a5f76bbccb00d59be1b4be8ed16]
stable/7.3: [6a8856cb570db472e319682d981c054944f0ac18]

CVE-2026-142900: HID: wacom: fix wacom_intuos_irq NULL pen_input deref

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142900

Introduced by commit eb71d1b ("Input: wacom - use dev_xxx() instead of
naked printk()s and dbg()s") in v3.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f985de0afbe9366af9d322ea20589712c1dc8fe]
stable/6.1: [c4394669a41526cc5054a8a8ebb2bab0935fc5c8]
stable/6.12: [17907ee916dde97b42b183e26ccb7b8daff77c3a]
stable/6.18: [db45a3a1819717fea563572e30c1603543fe5a9c]
stable/6.6: [bf660aedd4aefe161f7e6c46742294c667a8436e]
stable/7.3: [c7420333023a3577f8541a0385155a256c8a3de9]

CVE-2026-142901: HID: logitech-hidpp: cancel reset_hi_res_work on probe failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142901

Introduced by commit ed80cc4 ("HID: logitech-hidpp: Add
HIDPP_QUIRK_RESET_HI_RES_SCROLL") in v6.18-rc2.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [0be03caba6c002385e74d60be934b961aa5e88dc]
stable/6.12: [be112ea29b4cd447c5ba05962fea7de5c0a6d521]
stable/6.18: [f0fe24c400d36dd3aa2527ebb9193cc19ab96957]
stable/7.3: [416b15ca5586a15d937952ea35fae53cae622825]

CVE-2026-142902: HID: asus: document and harden the worker teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142902

Introduced by commit 47669be ("HID: asus: refactor the two workqueues
and init sequence") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f2204e35a164cb593929918112bb3f217f7ae84]
stable/7.3: [dbd52e2e25ab875fb25439f9439796d717d05eab]

CVE-2026-142903: ALSA: vmaster: Protect follower lookup and setup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142903

Introduced by commit ae07eb9 ("ALSA: vmaster: Add
snd_ctl_add_followers() helper") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db2db2dec96e24d067cc5692ac5eec35830ee8d9]
stable/6.12: [1a78365a74e17dd2afe4c6ae187835879bd9aab5]
stable/6.18: [70d4219b6e80058d8cd723e5d250bcf9ba61d0b1]
stable/6.6: [2b045d1563e1f438198e1d484883c03f16fa5ec9]
stable/7.3: [2e797cd93185301b1f29c03b12b9943fda7a9b92]

CVE-2026-142904: veth: clear rx queue hint in veth_xmit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142904

Introduced by commit 76ff5cc ("rtnl: allow to specify number of rx and
tx queues on device creation") in v3.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1b1c0e87cfe78d731bbab99c9c018655980b6790]
stable/6.1: [07afb24a351930ed7f2a0322e55128bd9e29b96c]
stable/6.12: [539bf961c11392022fc581357a965d9b1330687e]
stable/6.18: [bdd3535781fb0508b3715fa04c930e5224d20407]
stable/6.6: [283d500cc93d1621719f75cffc522c6db6a922cc]
stable/7.3: [8277f6db255e1d4f51225d3e517902a80fe6727a]

CVE-2026-142905: net: stmmac: selftests: use skb_share_check() in the
loopback receive hook

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142905

Introduced by commit 091810d ("net: stmmac: Introduce selftests
support") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a7a89019bac0e8810bde7f1419f4adf9adc23d41]
stable/6.1: [8bfd56bb83534c7766d4caac38ddd08436d55906]
stable/6.12: [a3a128b207508945d0dd35d744f242170884a543]
stable/6.18: [9555a385062aa63a7add19e105c4fbcde5758c01]
stable/6.6: [2afdf145d40fdf3ebbfab2ffbecbd2d78ec2fde0]
stable/7.3: [19efa2f9a92d7a690f9e66d607e0603da1850284]

CVE-2026-142906: Bluetooth: MGMT: Reject quality report requests
during unregister

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142906

Introduced by commit ae7d925 ("Bluetooth: Support the quality report
events") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [213e7a99bea19e2f29f394321b86c792eec73a24]
stable/6.1: [1324c6162cd509cbb756b53e8a9f7180b091ec27]
stable/6.12: [aab51467d0f81808e0efaed0609c43d705c418c2]
stable/6.18: [98419431012ac1b91db75245a1a98f26db43ad16]
stable/6.6: [6f11e3ee73f273804ad334aaeded9988e58c2f2a]
stable/7.3: [dc3d003daef044bb2b40df7d69a7f84ab5e73e4d]

CVE-2026-142907: Bluetooth: L2CAP: hold chan in l2cap_ecred_conn_rsp()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142907

Introduced by commit 41c2713 ("Bluetooth: L2CAP: Fix possible crash on
l2cap_ecred_conn_rsp") in v7.1-rc6.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [b508a2a2d846ccc4c8f691e4e3dfca6f97dfe85a]
stable/6.1: [6a4945894e77d9d9a79c263ec732f94006db57dc]
stable/6.12: [c1bdb2ec71d1777ebb9f866ef77a86e4e10ce658]
stable/6.18: [f63c53051746bdf2167f3b960e59fff9cf6460ed]
stable/6.6: [bd817236f9ddce3d71cf4e7218e0ca00aed3f315]
stable/7.3: [6b5ec0f50f5fa24edf25d038d0463be0241700ee]

CVE-2026-142908: dma-debug: Skip cacheline tracking for MMIO mappings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142908

Introduced by commit 3aa31a8 ("dma-buf: provide phys_vec to
scatter-gather mapping routine") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4733f2966433b7f926f70c9dc461c33cd5c10835]
stable/7.3: [945ef8b8df06f72850bfa21800d2c2cc7bb3ce78]

CVE-2026-142909: ALSA: vmaster: Serialize hook registration with
control callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142909

Introduced by commit ee52e56 ("ALSA: hda - Fix mute-LED fixed mode")
in v4.1-rc2.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6215cf3ff5b0ff1ca5ab66b79021f9e28b02eae1]
stable/6.1: [af75e181711154fe92bf483210011a44bfc40161]
stable/6.12: [7bea850e0212042c35adb7f09dd9df139e621f1f]
stable/6.18: [7d67530f3bf01fa917f5d6effc86160c1140116c]
stable/6.6: [5027de87bee94e60652541720ddcb42c9d7affda]
stable/7.3: [b6564204d6ee1430735ffad8d4028554033649de]

CVE-2026-142910: ALSA: pcm: Protect delay DMA sync in forward and rewind, too

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142910

Introduced by commit a25684a ("ALSA: memalloc: Support for
non-contiguous page allocation") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d5096bb9beacb448091c1c9541432021dd5c1fcd]
stable/6.12: [2e9df503427770a3bba60b3e5df4467cbc77bbe3]
stable/6.18: [8b28ac0d33f65286c1a562b272cfad9640795a9b]
stable/6.6: [b8cb2328161ad6629c90eaadfe720c847ce7ef01]
stable/7.3: [d2bc9861672c7b145c27efb0b1b1cf013a416422]

CVE-2026-142911: iomap: follow the alignment requirement for
iomap_dio_hole_iter()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142911

Introduced by commit 001397f ("iomap: add IOMAP_DIO_FSBLOCK_ALIGNED
flag") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4025185cf953e3f52ab63cf5fec50c1485ee7bb7]
stable/7.3: [74ab376345a5221cbe5c6ada6cad20e46638bca1]

CVE-2026-142912: thermal/drivers/qcom-spmi-temp-alarm: Fix temp_map indexing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142912

Introduced by commit 703f132 ("thermal/drivers/qcom-spmi-temp-alarm:
Add temp alarm data struct based on HW subtype") in v6.17-rc1.
Introduced by commit 1f835c6 ("thermal/drivers/qcom-spmi-temp-alarm:
Prepare to support additional Temp Alarm subtypes") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [51c262cf2aa9dfd97591e570d4e82af493ad1689]
stable/6.18: [2f7014d80e238511b05cc7d4c92ef618a715cba1]
stable/7.3: [e5f18210c8e8ce233a23c59def1bf92ae142e8c8]

CVE-2026-142913: ALSA: pcm: Protect delay DMA sync against concurrent HW_FREE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142913

Introduced by commit a25684a ("ALSA: memalloc: Support for
non-contiguous page allocation") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50f413b83b31ea8d8ee4276165ab95ed5ab0e10f]
stable/6.12: [eb86ea542ca2cac9831dbed4dc8952adb1683302]
stable/6.18: [d34c692c6449f8db73c5b41edba70ecbab75c91f]
stable/6.6: [d6b01aeb26c3f9a6ac075e5de2761f687ac639d6]
stable/7.3: [f27800a99e825cb642f32d9690c3772830e47a4d]

CVE-2026-142914: btrfs: fix dangling nodes in tree-mod-log after error
in btrfs_tree_mod_log_insert_root()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142914

Introduced by commit 5de865e ("Btrfs: fix tree mod logging") in v3.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [057e3c350a9185df598c88b4081168ed047c9247]
stable/6.1: [38b9f8ad50bd12d3c3cdd8ef78203eafabc4dab6]
stable/6.12: [649887e68f913af415cd7a681f2c0c27073dea67]
stable/6.18: [cbbee43ed8aec90bdd8967b893fe3f33c991a485]
stable/6.6: [ece924917ba5d9b76fc27382d3cb958b7dcf24f3]
stable/7.3: [f5111f6f16696983595fb25b3e62fce06f6feb02]

CVE-2026-142915: ALSA: timer: Pin the module for userspace timer controllers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142915

Introduced by commit 3774591 ("ALSA: timer: Introduce virtual
userspace-driven timers") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f9e882ac8257bc55a8c99399e504e434d9e72eb9]
stable/6.12: [29227cae1f938195d15c972400dd6fff0bdb384f]
stable/6.18: [f778841f396c3cca0193641b1af973864efe9028]
stable/7.3: [c18c8a83b95435cc32d87f3b91fed1c18f785313]

CVE-2026-142916: powerpc: fix NMI exit ordering: restore soft masks
after irqentry_nmi_exit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142916

Introduced by commit bee25f9 ("powerpc: Enable GENERIC_ENTRY feature")
in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8fa763bc3ee9bd215476ab91ee480c649eaa4b29]
stable/7.3: [94bf70c51f3766222d83b86f911f04dd49897e61]

CVE-2026-142917: ALSA: hda: Use linked list for jack table

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142917

Introduced by commit 31ef225 ("ALSA: hda - Integrate input-jack stuff
into kctl-jack") in v3.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5676e013f16ac4b616d433af24647d0ce4b067aa]
stable/6.1: [f6e9ef9bc7ea2a4e7bab1b960e439fc096ac6cfb]
stable/6.12: [3eff04dc7ae5c967156eb04a54f3867dcb1d3c85]
stable/6.18: [9d23ace1496a79f0e875523daf500af97f2f0e07]
stable/6.6: [6c1accbb1c3eb858c8bd3932d5d6fd0065124ab5]
stable/7.3: [f9b97ececb0b5e1b40215a8d9759e5d2cced7ec9]

CVE-2026-142918: drm/msm/a6xx: fix use-after-free of OPP in a6xx_pm_resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142918

Introduced by commit 5a903a4 ("drm/msm/a6xx: Introduce GMU wrapper
support") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8128ae7af6b4dc95e486c5c0a80839a069df578e]
stable/6.12: [efcbc434273773e203aa7a674da2c2e3c434ef33]
stable/6.18: [e17881b8b9283a4f446d7a8d10922e8c4f544019]
stable/6.6: [1f0aa8ec63d2a9ee1d45412f5218114f956da75a]
stable/7.3: [6459d1895ca87a901e4e2abbec1a113845c7e908]

CVE-2026-142919: riscv: dts: spacemit: k3-com260: keep dldo4 enabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142919

Introduced by commit cfe5c91 ("riscv: dts: spacemit: k3: Initial
support for CoM260-IFX board") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f314c98807c12272a1902aeda9c648d81b39bad2]
stable/7.3: [7e53e3b6909cb1e695bbd6b7e00d8195566d6682]

CVE-2026-142920: rtc: ftrtc010: use devm clock APIs to fix
use-after-disable in remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142920

Introduced by commit 1d61d25 ("rtc: ftrtc010: Rename to Faraday
FTRTC010") in v4.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d41ee317c9907d714014d0d5e4726fbd6acf338e]
stable/6.1: [089bcf98dc081023c04c9dfeedd1d2eeb4211b56]
stable/6.12: [154f4dbaeffde4167f209256ee5c78d33ef39104]
stable/6.18: [0e46df19761547d5b01d10f54f154dd4d96b9a91]
stable/6.6: [0b24be19a7ad9d96bee4c0cdad93d414ae69623a]
stable/7.3: [78b42d66548c4f8de288875e0077e737fd6efaf2]

CVE-2026-142921: powerpc/interrupt: Use early_radix_enabled() in NMI
real-mode guard

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142921

Introduced by commit 8d0e210 ("powerpc/mce: Avoid nmi_enter/exit in
real mode on pseries hash") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [644ffb02746690c0ebfe143e066f81c9bde2975e]
stable/6.1: [03b108d0496d4d58a8bbf5bec3fb5b0883c245fc]
stable/6.12: [947919de64b6beedfac7534894f5d9ab651045a7]
stable/6.18: [9fb01e49101c3f4ad7a51f07630cd1fabd8353ef]
stable/6.6: [e9fde12b00f4df7c006306e2914151b4cd14809d]
stable/7.3: [09f52930042f5920264218197236f81e50336ad6]

CVE-2026-142922: sysctl: unregister tables before freeing bitmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142922

Introduced by commit 2ea622b
("tools/testing/selftests/sysctl/sysctl.sh: add proc_do_large_bitmap()
test case") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [238dfe02fb0a9f72d7fd275d74ce80f13923ef31]
stable/6.1: [112b6209ceffcbef9d5d4fc3a3ab51df150ccdce]
stable/6.12: [dc5a593dd369101aa31a0a060e29d005b5f2be2b]
stable/6.18: [1435e294d4b7e9b11cb9cd19ebf0ff718489ae7c]
stable/6.6: [0fe72fdd871165d77682fdf7ca665275e3c6edb9]
stable/7.3: [ff452703fa2c8b6b5aa7c2046d46bd19caaf7726]

CVE-2026-142923: NFS: use TCP for MOUNT when xprtsec= selects TLS

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142923

Introduced by commit c8407f2 ("NFS: Add an "xprtsec=" NFS mount
option") in v6.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [72233aabc78cd0415c850641bc2a6e4fea23173f]
stable/6.12: [75b2e8d57555d23c1ee34d00582f54b1acc26a5b]
stable/6.18: [5f3e822925b4ef55753bc5eda0bc0745caad66b7]
stable/6.6: [6bfa7e3b2a0f553ce0a8194ca9460236508361a0]
stable/7.3: [b3488a172a7647b9610644866818ca4cf101a0c5]

CVE-2026-142924: RDMA/siw: Fix qp use-after-free in siw_get_base_qp()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142924

Introduced by commit 6c52fdc ("rdma/siw: connection management") in v5.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ef15197f81ffedf29560edf2221199d92fd83dc2]
stable/6.1: [323c4aeea73a3365c642a70c638e85476eff54dd]
stable/6.12: [4ddc372c6176a8936366b1cd127da46867e6cafa]
stable/6.18: [e676b1bb9f3b3e5018fcb0dcb29e224aa05f652c]
stable/6.6: [8c4d2eea412e375a2cdb574c1b7540cc5a4ae8f7]
stable/7.3: [e781a287eb8841fb2d136b2da8e8392cd5d14a43]

CVE-2026-142925: RDMA/irdma: Use kvzalloc for lvl2 leafmem allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142925

Introduced by commit e8c4dbc ("RDMA/irdma: Add PBLE resource manager")
in v5.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9c40f13a63a4b87177de3e8c318af25068fc6ab4]
stable/6.1: [2c34bad69ccb25d6f299fa198048a73d23d73cc2]
stable/6.12: [06c5a668a40220614e22a4d332be50c4cb2a8810]
stable/6.18: [753760684706fcb37b3f26714fd1dc22b947a53c]
stable/6.6: [73515120c00f9b2d045cddd157bd4b52e302a8d2]
stable/7.3: [98c6b351fd8ac59bd304c02d1098b7ce27262791]

CVE-2026-142926: md/raid5: give the io_unit slab caches per-array names

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142926

Introduced by commit 3418d03 ("raid5-ppl: Partial Parity Log write
logging implementation") in v4.12-rc1.
Introduced by commit f6bed0e ("raid5: add basic stripe log") in v4.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [96858e2308431ff5678e0e6fab1a06e19f3d95da]
stable/6.12: [f3a61fafd0f785a98796fdc3af652a8b1f4432d5]
stable/6.18: [22144451431b8f8e507b66d4ddbd183ae0658620]
stable/7.3: [e1e94f812edfdd0fe05b21ce1737763d6e005b3e]

CVE-2026-142927: ACPI: glue: Carry out companion lookup under bus_type_sem

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142927

Introduced by commit 2ef5236 ("ACPI: glue: Look for ACPI bus type only
if ACPI companion is not known") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c94619c8a5b5d3b980433d247ac87a2d1c827cb6]
stable/6.1: [cc78777849cb307cb19bec80ae3e5a65ec3ddbba]
stable/6.12: [2bf75792e4177191ae919f072a9ce7fd5f9db2fb]
stable/6.18: [e8e6de4e7dfa28ccdb303061dcf5e0a4ac72a935]
stable/6.6: [107ab49604c7c40368cdc7f5e2adce6cb451bb87]
stable/7.3: [c2f751ac0a4b878c8869939e6a4d239c3de45786]

CVE-2026-142928: crypto: rsassa-pkcs1 - reject undersized keys when verifying

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142928

Introduced by commit 3d5b1ec ("crypto: rsa - RSA padding algorithm")
in v4.5-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [364e520095b26fa551a8e92f52119d0f38a4177b]
stable/6.18: [59d6120af151abbab94f674f8bfb0292ed822ff2]
stable/7.3: [9c35f7d27ef103ce8f3ec60bcfc39a138cca7ea7]

CVE-2026-142929: USB: usbmon: fix null-ptr-deref in mon_bus_remove()
when mon_bus_init() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142929

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0c6cae0f56239e3274b30dbe5b362cd297ccacc7]
stable/6.1: [5bd2b60e279c3d0652da836f62a68218a58478db]
stable/6.12: [6d6c598a50f120833311e9af177c40ea2991d1c1]
stable/6.18: [389b1a6cfe558fe8d6fd1a7821121cca1457b101]
stable/6.6: [29e530803b34759a97d86d1be5243abdfdde3c1c]
stable/7.3: [8286e4bb78bf302ba741c2a7ae95b4c1d6fb8a2f]

CVE-2026-142930: wifi: ath12k: fix stale skb pointers after aligned TX
payload shift

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142930

Introduced by commit 3805578 ("wifi: ath12k: use 128 bytes aligned
iova in transmit path for WCN7850") in v6.11-rc4.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c40719489c8d799798989b15bc07b0700c132f8]
stable/7.3: [77bb18fff9241f306f9d2950432900f2e35db28f]

CVE-2026-142931: irqchip/gic-v3-its: Don't WARN on LPI free allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142931

Introduced by commit 880cb3c ("irqchip/gic-v3-its: Refactor LPI
allocator") in v4.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [135d9e67f7ab4f261c2157ee2de1f93a4de39a41]
stable/6.1: [5b216a3a529b2c941d6ee63f4448ae6b3cdd7675]
stable/6.12: [91e432404401cbbb64277856325c7acd9ab37dc9]
stable/6.18: [03df2e1a5f9355dd8b49e9e01dbb173e4dfb30e8]
stable/6.6: [6c6985a97775849a1d0caf960e9c4b768822ade4]
stable/7.3: [aba40e988b10a0dc847894e62d6b9ab6929bdff3]

CVE-2026-142932: drivers/base/node: fix UAF on device_register() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142932

Introduced by commit 08d9dbe ("node: Link memory nodes to their
compute nodes") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6d7e9bc51d8f2d73b3403c759c769f880082f9ae]
stable/6.1: [146da0d4cf6eece2a6ca4e76c6943d0b9c226693]
stable/6.12: [108cb5438af7f24f7154255577310292b22025e5]
stable/6.18: [21a1519dd996f197cdd79312acbf066552fc6a4f]
stable/6.6: [722dbb4fbea67b58d8303301db34d212d1a6f027]
stable/7.3: [3fde0b4401e35cb0ba8ad423e987485b9a2f49af]

CVE-2026-142933: wifi: mac80211: don't seed an S1G sta's last_rate

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142933

Introduced by commit 12bf8fa ("mac80211: initialize last_rate for S1G
STAs") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [00f623647c331d31df8629af958f7582a7fc874c]
stable/6.12: [05619bc1e18708aa2cad4b451079380762949403]
stable/6.18: [d18336c3f893107ebe82e454b993b757494e1673]
stable/7.3: [da53e3cd7a4b09cd9846981bb12da0a52a84afc3]

CVE-2026-142934: PCI/pwrctrl: tc9563: Allow RESX reset assertion to sleep

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142934

Introduced by commit 4c9c7be ("PCI: pwrctrl: Add power control driver
for TC9563") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [028f86457e822ab9de5b0d6d23efddc1b8b54ae1]
stable/7.3: [b215d8cf036e39a2b3da5eba64299dc2256e0ad1]

CVE-2026-142935: wifi: rtw88: debugfs: don't vzalloc(0) when rsvd_page
is read unconfigured

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142935

Introduced by commit e303748 ("rtw88: new Realtek 802.11ac driver") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81510c3d6f2199889a4a936d8cf8b9e05911b10e]
stable/6.1: [0b6bc7441c85250b8b951d068a24bc680613378e]
stable/6.12: [6d015eed228faee0c6acc91da0a513cddb775f71]
stable/6.18: [63df353a24ea7b44517f242eda59b9753296d4f3]
stable/6.6: [ca49646be365b56ac22f180fee766a17965249ef]
stable/7.3: [9ea7bdefe05019a5c7e835ac19031b9ec056e351]

CVE-2026-142936: quota: initialize dquot cache before mounting rootfs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142936

Introduced by commit 278033a ("fs: Add 'initramfs_options' to set
initramfs mount options") in v6.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [e21a6f39aa6d0336ffbf5f34e5fa20ff8de36773]
stable/6.12: [3ebb52ce6aaf8b14fd301c84a0fdfd1919041c11]
stable/6.18: [fbf982faa11289cf258a5f786a4eadcb6c74159c]
stable/6.6: [53d92abd2be74e5475b853591044f2b97226fcad]
stable/7.3: [a62cd0e3741535b650ace9f96f82992d4e447956]

CVE-2026-142937: zloop: check that the zone backing file support
->{read,write}_iter

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142937

Introduced by commit eb0570c ("block: new zoned loop block device
driver") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0c10f8a1a7ae1502ea4ea7e13f222df89c28adf4]
stable/6.18: [ceb0bd80998ef9939c3cbb74bb2745899bb10025]
stable/7.3: [8a983154635ef75c6a548d399ece4d3071eaf87b]

CVE-2026-142938: virtio-net: fix frag overflow in big packets receive

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142938

Introduced by commit 9ab86bb ("virtio_net: Defer skb allocation in
receive path Date: Wed, 13 Jan 2010 12:53:38 -0800") in v2.6.34-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b0e4ea3a0cd42eccad9cc4153afcad555480b9e6]
stable/6.1: [726180980a0e4dae594576c94308db1ac60ff5c0]
stable/6.12: [a358121e340b4dae2729f01cb7b7139b8765eee3]
stable/6.18: [ec7785c8bb7d5f54eb7662c82c74092e0612487d]
stable/6.6: [5b5897c33d0f70a0bbba0390336a0b0b5ee34d5a]
stable/7.3: [e612e5e046bb5941f532a13ed18b662820736acb]

CVE-2026-142939: nvmet-fc: don't drop the last assoc reference in
nvmet_fc_delete_ctrl()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142939

Introduced by commit 4049dc9 ("nvmet-fc: defer cleanup using RCU
properly") in v6.8-rc3.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [165301b5e2fd765fa05ea1044bbca8ba79820197]
stable/6.1: [1d8ff6495673462f58b4b0352620fc6db89bd10f]
stable/6.12: [b5bfeef31d29972178726ad04721f75731a3284f]
stable/6.18: [01b4359d57b76c23c0762f8231e1676ed9f87f7b]
stable/6.6: [0b373291c7b56a2807c9260da163649728ccfb65]
stable/7.3: [c2cc01c130494e39e61775817d8053b31e471cb7]

CVE-2026-142940: wifi: mt76: mt7915: unregister thermal cooling device
on hwmon failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142940

Introduced by commit 0ae3ff5 ("mt76: mt7915: fix hwmon temp sensor mem
use-after-free") in v5.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8286bc7fe520e7117e7b6e1a1fd4c0df439aa3a]
stable/6.1: [ae635f34ef90504925057c8f56a9ab0d031caf15]
stable/6.12: [413572102edabef045201ba7ef60e0d3a15ae0b9]
stable/6.18: [6d42263899ef15506e097a52d0da19d280806e71]
stable/6.6: [d90e83f92cf1cfc56f0e18866b64ee9b9b5f725b]
stable/7.3: [7d4bc3acbbc3307c4b67de8b2a526fa57a933dfc]

CVE-2026-142941: ocfs2: fix deadlock in inline-data truncate transactions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142941

Introduced by commit 85db90e ("ocfs2/xattr: Merge xattr set
transaction.") in v2.6.29-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c204bf5ac3eeb66648904d0374d6f7b84d843aac]
stable/6.1: [4421c714ad802d8b899924968fd27e4e08af71a2]
stable/6.12: [1f6e76cd8ec05e45876da0851b5b8b4a01a33d49]
stable/6.18: [1974916a5336c2ae0eca2be35272b5f2c7dc5369]
stable/6.6: [1ad15ef839a9a4f34cd7614944064729b24ccff6]
stable/7.3: [7e76e1eae6d60c550f3b3bc949544ed7cc841e3d]

CVE-2026-142942: bpf: Destroy callee-local dynptrs on subprog return

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142942

Introduced by commit 308c7a0 ("bpf: Refactor object relationship
tracking and fix dynptr UAF bug") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b65cc81792eb07436879d9f0be8ebd18a78fffb4]
stable/7.3: [abf9f320f9d615358a768aa7b238dbedb79f566c]

CVE-2026-142943: ASoC: amd: acp3x-es83xx: Keep an owned codec device reference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142943

Introduced by commit 54fcd9d ("ASoC: amd: acp: Add machine driver that
enables sound for systems with a ES8336 codec") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [095025078dc3a1b4f0fcdc8b8d9dcb4d192a2a14]
stable/6.12: [107a5028b008c937e6347b1682691c180579beb3]
stable/6.18: [60263bba81e08d7b4c9d7d8f10699d0fec0cfec5]
stable/7.3: [cba4fbc02480f6ab797b45119bb1a05012bbe80e]

CVE-2026-142944: ASoC: amd: acp-es8336: Use an owned codec device reference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142944

Introduced by commit 02527c3 ("ASoC: amd: add Machine driver for
Jadeite platform") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c257e3bcb36f4597d6dbb6fbc546e466ef53e385]
stable/6.1: [90a3b2382fa03eea7a3b8a466c598429e6ab455f]
stable/6.12: [b50eae8904c7544c8150afa17efb81b6294b80e3]
stable/6.18: [00802651267b8d669e47650c5ad2387ae262c2fe]
stable/6.6: [40600faa6707cdc0f24070aeea4543916492dbc7]
stable/7.3: [ad073b81fd12ff0c64206f693db0f62f7fcaec35]

CVE-2026-142945: ASoC: amd: acp3x-es83xx: Switch to use
acpi_bus_get_primary_device()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142945

Introduced by commit 54fcd9d ("ASoC: amd: acp: Add machine driver that
enables sound for systems with a ES8336 codec") in v6.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aae5bd00ced5b7e42ef3b3aa46923ad72388c60b]
stable/6.12: [b67ec0f860cc6a3f77d971790e0dd7b34db6d381]
stable/6.18: [71793011235a50595acf5c007101e522934bd1a9]
stable/7.3: [66cb89aad2b12537369dd61bf1b234aaed37285b]

CVE-2026-142946: ASoC: amd: acp-es8336: Switch to use
acpi_bus_get_primary_device()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142946

Introduced by commit 02527c3 ("ASoC: amd: add Machine driver for
Jadeite platform") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f50ab7ab1f93e874fa75d18bf98bbca4ce0204f]
stable/6.1: [eb38d3e1b8c17c9f9d2e9c799ee06c61743060ae]
stable/6.12: [264d56151277e23a4749d4aac74d01e49857768b]
stable/6.18: [4ebebcdb72cffade1bef207f0682496cb2ac4e3a]
stable/6.6: [37ee806cbf33b336e12d39d3af9d0e779e1f4e25]
stable/7.3: [6ba02f330bedf95bc7d09b2453c48c159ddefd93]

CVE-2026-142947: cxl/core: Skip einj_inject creation when
devm_add_action_or_reset() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142947

Introduced commit is not determined.Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18 stable/7.3

Fixed status
mainline: [b25af6afd2f26b455108bab03dfeba52378e8dd2]
stable/6.18: [024bb06e2575088d58b782bd7892e13612c15d7b]
stable/7.3: [7259fcafd28c2c4b38978cda23241d4180ca20ad]

CVE-2026-142948: i2c: designware: queue only one read command for block reads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142948

Introduced by commit c3ae106 ("i2c: designware: Implement support for
SMBus block read and write") in v4.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [73dae605cad7921800677d982bfaeb81cc930dec]
stable/6.1: [3a97a6961a2711b7a3ef6c6a431ed2f60464c59e]
stable/6.12: [e73b545330ef7420f7e6269e9d8bcf7c88df29c7]
stable/6.18: [25a82a59738578a2ad4175b604e59a63ba8e6d32]
stable/6.6: [c4e5888e7962832d93498665395bc20a84fca8a1]
stable/7.3: [963db85cbe0aa9385d73a76aafda8869f39f015a]

CVE-2026-142949: tcp: fix NULL pointer dereference when restarting a
Fast Open listener

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142949

Introduced by commit 0536fcc ("tcp: prepare fastopen code for upcoming
listener changes") in v4.4-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aa40afa831ebfe45e40a23721711059f2ac584d4]
stable/6.1: [377b41573a63f429e6ea29dd6b4b7f9de0ffdd61]
stable/6.12: [f2e4b0ecb3971cff430bfdc46a9019cec658b342]
stable/6.18: [06776d859f7fce1318081cae7c6576931a194d18]
stable/6.6: [6f728db8dde7833c0343313a7cf1d402c85d06a1]
stable/7.3: [44f57efaebb0325230cce416204e1ce01e435d2a]

CVE-2026-142950: nvme: fix deadlock on nvme_subsystems_lock in
nvme_init_subsystem()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142950

Introduced by commit 32fd90c ("nvme: change locking for the
per-subsystem controller list") in v5.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba1213be15c613a1c03db69ea6480ca140a6ca00]
stable/6.1: [0f5ad82b714666a2dd44b75bee87224b1582f2dd]
stable/6.12: [8684fcb836ab3df327b3d59cca8e570aa6bf3e08]
stable/6.18: [4ef5a909c2bc166c971d3cc53374367a57e2c6e8]
stable/6.6: [8b020d84fea9ec65924a5a724a554fa35493af15]
stable/7.3: [766d91e46033b65931fe1c83c3e4ddf9dee89a5a]

CVE-2026-142951: sctp: fix skb_over_panic when adding addresses with a
pending delete of another family

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142951

Introduced by commit 8a07eb0 ("sctp: Add ASCONF operation on the
single-homed host") in v3.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ce09d8c13a15fe881d0a04c91979dcdf45ed9543]
stable/6.1: [c7d8a139f3d83b7a7bdc01dafc1f05add5bbd22e]
stable/6.12: [760f7504fc80f4ce2f19150042ce44fbf5beee3e]
stable/6.18: [c690f1e1e330e5f43506ce1cc16edba7bd5624e2]
stable/6.6: [2cc9588e105c3cebef920875c35f10df692a727c]
stable/7.3: [26844a6d62018b4e567d6201e6da2199d85cc2ac]

CVE-2026-142952: accel/ivpu: Defer recovery until probe completes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142952

Introduced by commit 852be13 ("accel/ivpu: Add PM support") in v6.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dc61b19db1f77deb4c15bb71e64f46071447837c]
stable/6.12: [02dd1e81c13c7445c249612a924ec087351127be]
stable/6.18: [528cda558eeaa390902f5c5e93ac911b2b756375]
stable/7.3: [ff49a17d02680910ab397dfbe94c37e1d4234fdb]

CVE-2026-142953: gpio: mpsse: reject bulk-in endpoints smaller than 3 bytes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142953

Introduced by commit c46a74f ("gpio: add support for FTDI's MPSSE as
GPIO") in v6.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f94f85f82e042c89a1e64ed3ff1d591a2bccfa7b]
stable/6.18: [61f99e5d24408f9fa12125b8f5b06549efeb7c91]
stable/7.3: [58c873e631498ea0d100b1505cbefe8c868d1a38]

CVE-2026-142954: blk-mq: take quiesce_lock when removing a queue from
the tag set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142954

Introduced by commit 59e25ef ("block: Use RCU in
blk_mq_[un]quiesce_tagset() instead of set->tag_list_lock") in
v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [495f22c5a99ac38e527294cdc4f3972718b9bee0]
stable/6.12: [c057b81a17edfc39a2128ef01fd31a77159626c6]
stable/6.18: [4dbab6c00d5e2a896d823f33f296835b2dad0377]
stable/6.6: [7565e4b3fb58106624e54a8ec19b734583e1cf8b]
stable/7.3: [5a549dbc2f4c81d8efbbda6e08c7199ce95a8160]

CVE-2026-142955: fou: reserve headroom before pushing the encap header

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142955

Introduced by commit 5632848 ("net: Changes to ip_tunnel to support
foo-over-udp encapsulation") in v3.18-rc1.
Introduced by commit ac931d4 ("ipip,ip_tunnel,sit: Add FOU support for
externally controlled ipip devices") in v6.4-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [bcb42672751a8786dce871a35bde363b041cb2f7]
stable/6.1: [29154512117b6e54b5bdc1852b33630a8744116e]
stable/6.12: [0b5b7546a7f5c0f8806d213dd3991fe4b358c97d]
stable/6.18: [f81bb46c2c053b7553f1efa9841d67dc52315c17]
stable/6.6: [11c0a08ab4dc325fb4194113da0216466259b830]
stable/7.3: [20401d3a2a551512c5bdc2cf02311ef1eec475af]

CVE-2026-142956: iio: trigger: Return an error when the trigger has no free irq

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142956

Introduced by commit 9954382 ("iio: Fix error handling in
iio_trigger_attach_poll_func") in v4.7-rc4.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [dff701806ab6252f6a0fccba880c47cd09602625]
stable/6.1: [59c7de12c02920778f63038cd1fc1f9145fd4d85]
stable/6.12: [0ee790d688606c5afae55afd083f5264e0d489d4]
stable/6.18: [c90eab7a4c252a0f3eafeb666dce0f4c93b9f88f]
stable/6.6: [a1b22d34806309b8e36e444fb79050ce59010707]
stable/7.3: [8622258bb57e2bbd987b4a84ec6a0efbe9585c67]

CVE-2026-142957: iio: temperature: hid-sensor-temperature: Use
per-instance callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142957

Introduced by commit 59d0f2d ("iio: hid: Add temperature sensor
support") in v4.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [36eeb26031e90eeb81bbac3d3acad61d23fcbdf3]
stable/6.1: [7a5d8d66a199838a499861b87cf61b657d8eef48]
stable/6.12: [4725d341cf284625414d925b6426fc1f9141a4f0]
stable/6.18: [81061ea8afdf5283b0198135714443d186446ebf]
stable/6.6: [977efe6d1d66e499a72f7b3f334aa162930479e4]
stable/7.3: [2ad1c3e70c826892fc3a19b6c9a26489ee1f14cf]

CVE-2026-142958: iio: proximity: sx9500: ignore event config writes
that don't change state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142958

Introduced by commit 4193c0f ("iio: driver for Semtech SX9500
proximity solution") in v4.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8ed9165906597b69a46fabf39ab41690721ebe8]
stable/6.1: [e2e9a91dfa47311c5b809ba7427d25f7d8fec62d]
stable/6.12: [8d4007054b3167c3d58e71aacc3a4a632553cebd]
stable/6.18: [22d087a71f1edb66c280a31da57d92c9b9f7b7be]
stable/6.6: [18b3b64e6a6c899cc71dc8af1b652621a1574259]
stable/7.3: [8ef4aa4afc4997d571305628e1d25c316cd332bc]

CVE-2026-142959: iio: light: tsl2591: don't divide by zero

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142959

Introduced by commit 2335f0d ("iio: light: Added AMS tsl2591 driver
implementation") in v5.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bd63c89aac5672f40cdc123a856493b628fc1abb]
stable/6.1: [c4e1b2c1d4636dd87683957cc868ed368e0b9533]
stable/6.12: [c08c19fcd24b9d02dcbcf5db54210ade1189b942]
stable/6.18: [654ab8f7d5448d3e25f628c89b5239a178d14d55]
stable/6.6: [0e03c19005d6e148d6a458349a786346361343a2]
stable/7.3: [3c8c2d9b88a38b92a38b3b4c74f15994cd23ce97]

CVE-2026-142960: iio: imu: kmx61: reject duplicate event disable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142960

Introduced by commit fd3ae7a ("iio: imu: kmx61: Add support for any
motion trigger") in v4.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9a60b35fe45801d45454e1efe90569c9cc6ea736]
stable/6.1: [c3b660f421de416b5cd4832affea5ce24a5b21c5]
stable/6.12: [e85635dbe0eda03588527543083c6b89c7904a6c]
stable/6.18: [d1bd1a38c727bcd444fc033eb909958d249bdf3a]
stable/6.6: [f03dc3dc9383f0eb40fb64cc074959216d23d596]
stable/7.3: [a96b69f730ff2145bc468e1a64c24290a3eb08e5]

CVE-2026-142961: iio: humidity: hid-sensor-humidity: Use per-instance callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142961

Introduced by commit d7ed89d ("iio: hid: Add humidity sensor support")
in v4.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bbe4f3f668babc9443fc1f075695e43e17ca7976]
stable/6.1: [e02a21460bc873ef09ae6ead7513b27e2f1b2529]
stable/6.12: [784255bc361b060506e0e670374499d95e78a497]
stable/6.18: [50fb72858003fcb70ea5cb1efc94b7264e6f5aec]
stable/6.6: [037674f68e36cefb6e440d002156e932bb0fe30c]
stable/7.3: [b7fbfe0c814b6c13f2d793765b08dc2ad64547d6]

CVE-2026-142962: iio: gyro: bmg160: reject duplicate event disable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142962

Introduced by commit 22b46c4 ("iio:gyro:bmg160 Gyro Sensor driver") in
v3.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d0c8bd5d18a492d64d05482f4b1700e14df7ff84]
stable/6.1: [f39bb110f9317611dbad27822a8f1f03b9fe24c9]
stable/6.12: [1b99242f0d00470363776a6eddf5606ae42308cf]
stable/6.18: [f898069c933259c7f4461a9bd380111e30239cbe]
stable/6.6: [36ab3582f0ff4dd5e8698c42be719888674d8860]
stable/7.3: [3b20ae4582d9b8aefe2c6aed94e40fe531c41e50]

CVE-2026-142963: iio: accel: kxsd9: Fix potential use-after-free on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142963

Introduced by commit 0427a10 ("iio: accel: kxsd9: Add triggered buffer
handling") in v4.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd7334314f63a3a2a4927f209b2ca0e33d111840]
stable/6.1: [e165dbf2cd16c5635f0601066a265998d1f506ea]
stable/6.12: [436a805cb13817a94390605cde25f1eefc6ae1e8]
stable/6.18: [f21d404b1f7ac52a0e98cc6557f74cab721a2e42]
stable/6.6: [d8f04a9756bad1fc1a3e1eb9c95662967e2d494c]
stable/7.3: [bffe72f91259b9500823780c1d1bfc04ce70bded]

CVE-2026-142964: USB: serial: io_edgeport: fix potential
use-after-free on disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142964

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [50613e6380db7a904ef15c60ed0c436baf308f0a]
stable/6.1: [9378d0a5782a02bab99cdd11667d54bc049fc2f4]
stable/6.12: [69ee765b58819ed7da678a7016dd771085e1b289]
stable/6.18: [9197f51f06e2578ec2a8bbd907084827fb278d0a]
stable/6.6: [ab77f46cafd4bad5ad9323e55ef2936012b047ac]
stable/7.3: [eccbee22bb481d734e4320a322111b4607d343cd]

CVE-2026-142965: USB: serial: io_edgeport: fix potential fifo corruption

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142965

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [270f76c3b88c9cc3d6ca58c5c0c0f34c2373b27c]
stable/6.1: [1000181505b1490edfb2f71e0ab51d2fa29d2e34]
stable/6.12: [79b1906a44b64f831e71650d813742259c3685e6]
stable/6.18: [db3e3f1c9a68db6614d5e7f483c62da21bd9c771]
stable/6.6: [f7cd36b9493e975cead8f7e2a4152fc6e777ce3d]
stable/7.3: [6921daf4bb75baafaae612ee3873b2ea4801bbd7]

CVE-2026-142966: USB: serial: io_edgeport: fix potential NULL-deref at open

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142966

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a0403880a0a638f189e5187068244d9fd5bc8d4d]
stable/6.1: [9c40acfd849965d3242cda2a610e9b72f923c1d3]
stable/6.12: [de1f07a808e3718b7bc9a95b374c3705ab8601dd]
stable/6.18: [2086dab5e1bc0cbd969b4cfb9dbf282bd9df3899]
stable/6.6: [91e13c2ba8c3219efb18808be313ca456c1e30a5]
stable/7.3: [a2a29e3f9bf91198d89e9705ef3c008635b1d729]

CVE-2026-142967: USB: serial: io_edgeport: fix potential close() use-after-free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142967

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [839ff5fa30995c40cd5fba15fd976ad63416738a]
stable/6.1: [d38f9595ee8eb60b53d459268d08852e5b551ae7]
stable/6.12: [4657a3bfeec45942f58392182c93289855c66198]
stable/6.18: [9e015d664b458e15a925641805b342884c32f9e5]
stable/6.6: [b396aaf41a4b36bc977a8ccde0e5db6b820b39f8]
stable/7.3: [4097ed4285d32c732650d328dfa5d1ba141e8703]

CVE-2026-142968: USB: serial: io_edgeport: fix NULL-deref on early status

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142968

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae22e9b6412e5dc99e1cf8bd13c6176d44c7d42e]
stable/6.1: [bb1c8d616d5dfb4d5e395c20cc62636bd9488b9a]
stable/6.12: [7f8c538ce08431996c94410c48b1d1c273d8981f]
stable/6.18: [3fb35324b57e6f46d8e6eefcfa9cfc4d22735b19]
stable/6.6: [50a3759f65fd328f8f5322a3290da802d7b639e1]
stable/7.3: [d2825ac981cc51d72e9ce65085aa1a2cda9b1570]

CVE-2026-142969: USB: serial: upd78f0730: fix NULL-deref on hangup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142969

Introduced by commit ea534e0 ("USB: serial: add uPD78F0730 USB to
Serial Adaptor Driver") in v4.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0e0b1fcfb80c0490bda7f7eb633ebb5e431c2e16]
stable/6.1: [902d4b574425d666a08ba5685f7128cf5f78a65d]
stable/6.12: [db47e4bce733f0dc6fb9ae0caaf24942fb2c05af]
stable/6.18: [0b151424054d8fe3cb4967337516ba38b1d1a329]
stable/6.6: [0cc2f37ecf4cd53eb26d9d9a45470cfc50900577]
stable/7.3: [6aacb6cbc27ac03379a5fb06be3ed723f2b325ba]

CVE-2026-142970: USB: serial: sierra: validate URB length in instat callback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142970

Introduced by commit 033a3fb ("USB: Sierra Wireless driver update") in
v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a3d43b39032cc5565a5693a10c581844342372cd]
stable/6.1: [0d30ebdd9939ec562275e4730b17f4baac4c5533]
stable/6.12: [8804ec0725821fda09c620f83fc6688f59c843cc]
stable/6.18: [0c170ace4a09f86ab6d03d0054f7b54f629c3891]
stable/6.6: [da9ddfdf5b23ee21daf473080485249ee2c00beb]
stable/7.3: [6f3ef3485a7df6fc3e6674cda2109ba4eccff919]

CVE-2026-142971: USB: serial: garmin_gps: validate packet data length
in nat_receive()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142971

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca783a2d55b3361493917ad4a3573715ba902503]
stable/6.1: [a9066d87b6a9272f594238851aa07d4520293217]
stable/6.12: [f4565811b80e8302eb3a25b01fa9d3dc803bbd16]
stable/6.18: [40d8518dd43dd0edcd83a347f1854058b123c7ba]
stable/6.6: [fa473020c6fb14b25b3013675bfae6e535528381]
stable/7.3: [c6e790c0b9166e91d1c5d638c14f24c7b6dcec9e]

CVE-2026-142972: drm/amdgpu: fix the error handling of amdgpu_vm_init_entities()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142972

Introduced by commit 55bf196 ("drm/amdgpu: reset VM when an error is
detected") in v6.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [de0f2a6eabd019a3129025862bffca934a5d7180]
stable/6.12: [e2304b6b42aca6e425818c8a0e5aae523ec6e105]
stable/6.18: [70fd726ff1da1dd42b3eeecf6bb077109c510d5e]
stable/6.6: [f947ada904134add60add145c9f9e0ee39f6a1ba]
stable/7.3: [749ecb1a854421631e188c35bfc6804533c1fe52]

CVE-2026-142973: drm/amdkfd: skip GPUs without a VM when checkpointing
the BO mappings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142973

Introduced by commit f9e292c ("drm/amdkfd: kfd_bo_mapped_dev support
partition") in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1a5ca15b558bf0e6621602c84e0a633d237dd052]
stable/6.12: [2b452abc7f6a1714834b414608a9490c9db44cf2]
stable/6.18: [38398012ed59d54cbf8dbb3b7645f1700960f3d0]
stable/7.3: [9506c575720ccb171a3f11e3d0c4519bdafb849a]

CVE-2026-142974: w1: w1_therm: leave the slaves of other families alone

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142974

Introduced by commit 57c7622 ("w1_therm: adding bulk read support to
trigger multiple conversion on bus") in v5.8-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0eadd2e06e52563cae2b80491e56eb9712eb727]
stable/6.1: [17feca2d66296e3e9e1341de478d31d20babff4d]
stable/6.12: [eb8f27edbd9b2a17883e6f0c73fac2fe83461a99]
stable/6.18: [4fd26ab4d6ce6b209922fcaa85c53e55e294c623]
stable/6.6: [dd5c1938caede86d271d796b5a4937808cc0a3b1]
stable/7.3: [56cae0c7efa27bdf3a242c16a6809edc585d746c]

CVE-2026-142975: w1: use the bus mutex for the "rw" file

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142975

Introduced by commit b02f8be ("W1: split master mutex to avoid
deadlocks.") in v3.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8599e08648c0b4913ea7b202511f1294d176e793]
stable/6.1: [0a924a3f17a1407a54e3bc75261526d4064d5fca]
stable/6.12: [e91eecae227be8febe053cb71437e7850ddcced2]
stable/6.18: [7109d4e308d6d7415b7e58866fdd294edd7f4385]
stable/6.6: [b3cabe48b9d2fd2d596b141bfcd681427a2c4faf]
stable/7.3: [715c04b8f07dda99e68f382e61ff31a4ae2edfb3]

CVE-2026-142976: w1: remove the master's files before taking its locks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142976

Introduced by commit c30c9b1 ("W1: fix deadlocks and remove
w1_control_thread") in v2.6.28-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dfc57752ec53c3cc6105656d3037fb2f5e80e9cc]
stable/6.1: [f0a46fcfb55805421548c12019828205d0f048e7]
stable/6.12: [c388ba89918ee0d33e4d30972051bd3ab30ae9c5]
stable/6.18: [ac2505e34311d46b4ff03eed67547499ee4450ca]
stable/6.6: [031d87c1dd93071a28be3233c564566cae71ce49]
stable/7.3: [a07b44d9a463f04928aa65b1d03dd42417c62ae6]

CVE-2026-142977: w1: netlink: drop the slave after the bus is unlocked

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142977

Introduced by commit d3a8a9d ("w1: hold bus_mutex in netlink and
search") in v3.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [847fa880a3e1b2fdbbf72d89e830566108457637]
stable/6.1: [3633c365d1f7f0664ef0e8cbe19b5191e412dd51]
stable/6.12: [61807c07ab2baec1e238d53b5bcf0f67cf1adec4]
stable/6.18: [016d555ff77ff6c82a4bbb31f4cde337bda46d31]
stable/6.6: [46fd3aafe62afe3f63aac52ffcd543556646eb80]
stable/7.3: [4187e08612650fbb597a998bc5889b46d887425c]

CVE-2026-142978: w1: ds28e04: use the bus mutex to talk on the bus

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142978

Introduced by commit fbf7f7b ("w1: Add 1-wire slave device driver for
DS28E04-100") in v3.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5bc51235d0ad4a4991e38f4e9dc3440738296850]
stable/6.1: [2c48a98abcf2f879b475296ea9f8ad3ccc86fcc2]
stable/6.12: [80cc9955c6cd67fa90761b6a2774e6716ddd5791]
stable/6.18: [afa720aeb9329b10f973ab396e5ad802f7650ccd]
stable/6.6: [d8e87c9245b059e09ba251536b9b28077730218e]
stable/7.3: [7b0171379709997b83f907b9554b96d007709cdd]

CVE-2026-142979: w1: ds2805: use the bus mutex to talk on the bus

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142979

Introduced by commit f688753 ("drivers: w1: Add 1w slave driver for
DS28E05 EEPROM") in v4.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2e52ccce044e13d2695bb1bbdc07942727f28dd]
stable/6.1: [08fa821753a4c5bd1bb8937243aad4104aa494ed]
stable/6.12: [aba7a61c9f5aa6da518e58d14722d6dc0ffc95f4]
stable/6.18: [5bda464ec9adfe60232f40f93e553534d2e54438]
stable/6.6: [ba04054999b4cdfc74fb651527ebaa4c2f493589]
stable/7.3: [b4ade43362a6634e0f84fe458dcf2a51f54227b6]

CVE-2026-142980: usb: dwc3: gadget: Track a timed out End Transfer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142980

Introduced by commit e192cc7 ("usb: dwc3: gadget: move cmd_endtransfer
to extra function") in v5.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [af91c6322e633504aa45de278f5d520f39d127be]
stable/6.1: [8a541eee911e63728eccd5eed9af398ef45915b2]
stable/6.12: [6fe7b2480fb5c6aad4ee669161db0aac05cdc6cc]
stable/6.18: [ce3dcf963822ce6aaccee34688909b6b797fff90]
stable/6.6: [a603fac532dfde9ccfd371af43c2aa16bd30b836]
stable/7.3: [751d7b8c64ae9c0f704bd3da38f28bee80a4ff11]

CVE-2026-142981: usb: dwc3: gadget: Reset endpoint flags on controller start

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142981

Introduced by commit 76bff31 ("usb: dwc3: gadget: Do not clear ep
delayed stop flag during ep disable") in v6.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c9bc134e5b3315e0456cda9e8e59c752309ea78]
stable/6.1: [9bf09433aea6206f5735e4041e14930f41dc5d80]
stable/6.12: [54c7ac6c3e5dfe6b774a960953bb5c006d2ebca2]
stable/6.18: [199e3e4d5bb523f0c17a7fc8866e5633ab2b3edd]
stable/6.6: [f957f075af672a85c31559ba6a7a645718fad463]
stable/7.3: [c8aafd2351a834df9f371219895505d9e7a20952]

CVE-2026-142982: usb: dwc3: gadget: Reject requests to a disabled endpoint

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142982

Introduced by commit 72246da ("usb: Introduce DesignWare USB3 DRD
Driver") in v3.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5eb11b1647b0534b3a61a21473d77ebf4ffbed7c]
stable/6.1: [62f74126408ec0dd5ed082565b8787cf4ebb5db5]
stable/6.12: [dbcecbb247d43bfcc9c3e1833879270a9145391c]
stable/6.18: [4841f7eecd4fd3cc3e2018932515bfecbc977c2b]
stable/6.6: [9aef3aebd8bf142efd7e29509ae5102b65eea12a]
stable/7.3: [538d83fcd3c1914c04b54b4c9e381d6b3c7a93c5]

CVE-2026-142983: usb: dwc3: gadget: Recover from End Transfer timeout

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142983

According to the .vulnerable file, this bug was introduced by commit
72246da in v3.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [61575534fb05d52d36979f38976ece74649f091a]
stable/6.1: [779d1f7cb9498066dc11e616f02806a46a079f03]
stable/6.12: [9a682d7e8131d5546466b75048044f6135a671df]
stable/6.18: [178318b25bc145a41ea9294e8c6b8bcdb233bb5d]
stable/6.6: [24fcc4d4c4a591952cc57399939b6b89fdb00351]
stable/7.3: [cb77cf17a170608517b3abea8bbd103313f20858]

CVE-2026-142984: usb: gadget: u_serial: pin ports while TTYs are installed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142984

Introduced by commit 19b10a8 ("usb: gadget: allocate & giveback serial
ports instead hard code them") in v3.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1981b53c2b52a00f0f4b9eb87183c9aedc8dac5d]
stable/6.1: [b4747208355a6d2b647c061d7b902af5d7bfd818]
stable/6.12: [f07b9d15d48ecec3a6d6a0b1d0af6f962e1cca0c]
stable/6.18: [c36bf20e3928fdd013098f61186338efc9c96a4a]
stable/6.6: [feb5e7e1f7043482033182cec91c2bc7f3d90efa]
stable/7.3: [e6a6b91739c1f81930457679d33d1f8be64aa81c]

CVE-2026-142985: usb: gadget: u_serial: fix NULL deref in gs_close()
after failed open

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142985

Introduced by commit c1dca56 ("usb gadget: split out serial core") in
v2.6.27-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ea6cf69ad03c8d85138830c0d2c3b946b5ae231d]
stable/6.1: [7b33b6bc7b824912ea3e01a6b936011071d5c292]
stable/6.12: [63b69946c0de838af7324a504766fa13ad947d3d]
stable/6.18: [ea6e4e3a7c8453674337c7773cf3b101f328c876]
stable/6.6: [def89e0f27b164bd1f9ca19441e60c8900d886ed]
stable/7.3: [d010585071193e268c4152df2b3281255280529b]

CVE-2026-142986: usb: gadget: f_midi: fix UAF race during IN request handling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142986

Introduced by commit e1e3d7e ("usb: gadget: f_midi: pre-allocate IN
requests") in v4.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [78a8d6537f1de34770e460edee360b556ef40427]
stable/6.1: [784308e9334453f62f9022be85c0276f816b0fb4]
stable/6.12: [bf132239a705c7d3672c3d7086ac911bac23ebf4]
stable/6.18: [41b3f72bc94c7701c322fe7c390edd7d2ec1ee38]
stable/6.6: [02024a4a53eb5ddf3e53bfc3a3edb8975c9a4caf]
stable/7.3: [dc15fd316ac860b6904689941bb14527554e8a96]

CVE-2026-142987: usb: gadget: f_mass_storage: take filesem in nofua
store to fix backing-file UAF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142987

According to the .vulnerable file, this bug was introduced by commit
a93917d in v2.6.36-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [450fa94d7ae9fc91c3df525f5d1322bf8fecf7b2]
stable/6.1: [f7885b5fab9e30272b646f910b8ad4d997e52d87]
stable/6.12: [2ef64b32ceb561e85d572ed2b7aaa45d36087f26]
stable/6.18: [5c0e66058314fc994feef9e1a1879146ea3698b6]
stable/6.6: [e4f56b3f1edf4db43cdab7ae1ccb318672f2757a]
stable/7.3: [efe2605be71f6f22dcdf08fa9a0b1669e41a68d2]

CVE-2026-142988: usb: xhci: disable the correct slot on alloc_dev failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142988

Introduced by commit 3ffbba9 ("USB: xhci: Allocate and address USB
devices") in v2.6.31-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f2fe3201029ffc215b46ac40a0a9587715bc43a]
stable/6.12: [ef4d7c299e7c4d1e93df929a880d89f1e4e48db1]
stable/6.18: [a9e44abc08f97c8239aa7145928954f4876353b8]
stable/6.6: [e2434cb70d19d35365bd47bb5cdad1ba14482eb5]
stable/7.3: [d60e92dbea2b4b963e3c4a889eb4352a2679ecd5]

CVE-2026-142989: usb: typec: ucsi: Set ucsi->connector before enabling
notifications

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142989

Introduced by commit 0482c34 ("usb: ucsi: Fix ucsi->connector race")
in v6.3-rc4.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [5b4b83c2ffe8740f6f3e54ea4d4962a62c063ef1]
stable/6.1: [330387b8dc2b7cadc5a25f4b0eca1fdb78057fff]
stable/6.12: [1b98a6b2a8e03d101cd80248eceba98d324378fe]
stable/6.18: [ceaee811c240dcff5d52c95be00fec82cf430436]
stable/6.6: [0049e585c18022065c4f2279cba1fb390f35cb57]
stable/7.3: [1955ce135090cfc323a584026c1727ebbcf56e95]

CVE-2026-142990: usb: usbtest: prevent divide by zero in simple_io()
with zero length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142990

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fdaca138694111153f96c7d76877734b9dbf0e01]
stable/6.1: [176df6fc99ea23db365f85b76064b609681c0d7f]
stable/6.12: [14acfeda31204c8e22d75707e543a21ec2a0573b]
stable/6.18: [2468252d9190ebbf2da8d81b0132d7f2a67d86ec]
stable/6.6: [08f8ee53333f61918bd202bb43cc3345f1dc108b]
stable/7.3: [e86108348f12dcd64d2cdaa8f59ea5f696d6f4a3]

CVE-2026-142991: usb: typec: nb7vpq904m: Set client data in probe to
avoid crash on remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142991

Introduced by commit 88d8f3a ("usb: typec: add support for the
nb7vpq904m Type-C Linear Redriver") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2022b10726be78849626ea3fa33038ee96a54e46]
stable/6.12: [fb553b483ddb49fee3918d8a7352b6c63a41e8ca]
stable/6.18: [95819b29c6f68978c963a1cfb689ce48fa432db3]
stable/6.6: [7fcd2f8b2004df8e200266268d921dc2c03958fe]
stable/7.3: [738258fcd7677e1807e6e33ae454ea5a6254a8c2]

CVE-2026-142992: USB: serial: oti6858: fix the teardown order in close

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142992

Introduced by commit 49cdee0 ("USB: oti6858 usb-serial driver (in
Nokia CA-42 cable)") in v2.6.23-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f184ae84a5d19554d980a918a9c8baaef87ac301]
stable/6.1: [6e6fe215d12b5b0b7cfbd7cdf29e16c11aec7b48]
stable/6.12: [b334404229260f3145e6e229c76289266985096e]
stable/6.18: [1991a62c2f6d1b5878ae33486b055c0d43d50b8d]
stable/6.6: [d8b7f9f180bd48b062785abe1d5cd2a6188f1a86]
stable/7.3: [00dafa5677fad18633320221fc6ae87e3007e925]

CVE-2026-142993: USB: serial: garmin_gps: fix deadlock on reset request

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142993

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ab89a9dab02d9553eb0cc27fd3e4a4998acbc8e9]
stable/6.1: [aa7ff7a7c9ca35ec4646c617cab67249e82f860e]
stable/6.12: [48cd1b9dc290c443bd3234b79e1e5b99aafea373]
stable/6.18: [d3f51974d4e74f08e7740db155e37518d19d8b6e]
stable/6.6: [d6d8ef5e3e15b18212c35015cd7d66091ef71625]
stable/7.3: [58a3212ce0a3ec89b214eb6a04610466e2522831]

CVE-2026-142994: thunderbolt: stream: Undo more if the start fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142994

Introduced by commit 6db21d8 ("thunderbolt: Add support for
USB4STREAM") in v7.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [03e3c33fe074ba57ae4457894fe5b6a90e3be6ee]
stable/7.3: [d48e1cef8158e3f221eac0d56761a6829221f1ce]

CVE-2026-142995: serial: samsung: put the previous baud clock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142995

Introduced by commit 5f5a7a5 ("serial: samsung: switch to clkdev based
clock lookup") in v3.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eedf2cf3505c1562a2fb24f8b997056f023d242b]
stable/6.1: [88926f25d42086a1e5e39becf2f9cffd0e7e2d29]
stable/6.12: [40ea55b20970ed2117b89efcb13f22ec4fe04a97]
stable/6.18: [1a8f4be899b6aa990dbcfd58a7ea9c3600e48592]
stable/6.6: [6b84b0af6d533ead280672cc29e426c98a6b9f9a]
stable/7.3: [290582b73e3ac10ac413b25f5a6275207bfd1fe7]

CVE-2026-142996: serial: samsung: don't leak the tty on an RX IRQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142996

Introduced by commit b543c30 ("serial: samsung: add DMA support for
RX") in v4.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7ada442f5ef77f8d53f608a0141a5e88a888ca9f]
stable/6.1: [afa544ed3507c3d6d7ee5ebcd70ab3eaabda956c]
stable/6.12: [bafc3f6fb37459e8a2aba7498c8c0d69997eb669]
stable/6.18: [b0cc11d8a36cb1246c4cbe4f4a852302aab233ad]
stable/6.6: [d9915e9bff9c70bc0ce1d18734e659b63bf93a48]
stable/7.3: [58499e9827d70b266e268b994d784507badd076b]

CVE-2026-142997: serial: imx: fix the tty reference of the wakeup event

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142997

Introduced by commit 0cfadf4 ("tty: serial: imx: Add missing wakeup
event reporting") in v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6d7fbd5a28d092ab61ec0092cf1e085d2bb9ed7e]
stable/7.3: [f0617addedb05c2e917508e26bbebc48c1fdfb9b]

CVE-2026-142998: serial: fsl_lpuart: fix tty ref of wakeup event

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142998

Introduced by commit 18bdfcc ("tty: serial: fsl_lpuart: Add missing
wakeup event reporting") in v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f0664a63efdfd70d1c555080781f4e8464445aa]
stable/7.3: [4f494aa9c549d7229c431781b0618c113fb612c8]

CVE-2026-142999: serial: core: respect runtime PM when sending x_char

Announce: https://www.cve.org/CVERecord?id=CVE-2026-142999

Introduced by commit 8700a7e ("serial: 8250_omap: Drop
pm_runtime_irq_safe()") in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [84da8238f7bd3025fc16da32c4cd9992c95a783b]
stable/6.12: [56691183b880e7d2ebd6b5e3dc7936922463b7d4]
stable/6.18: [230db52ccd19c86a17548cdc826dbf5341b125c1]
stable/7.3: [0c6a8aab5d69b330bcbdcaf670a93afcc185b0da]

CVE-2026-143000: serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143000

Introduced by commit 21947ba ("serial: 8250_pci: replace switch-case
by formula") in v4.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [08daebfd63e9054e097eb2653eff9381de43a422]
stable/6.1: [e482127293395c13930eae062f2dc7bca5ad156c]
stable/6.12: [7bcd1981107f084f6341ec38c5132329b8f12459]
stable/6.18: [3d6680bf46834eae8d943961192034bd562a18dc]
stable/6.6: [cbf3bcd96c7e87696ea8c0214f08134bc9687405]
stable/7.3: [7d7102b81406cf84a180699a07287eb093dce703]

CVE-2026-143001: serial: 8250_exar: check priv->gpio properly

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143001

Introduced by commit 1145d1a ("serial: 8250_exar: use
platform_device_register_full()") in v7.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0353b51965883cf70dad162908e07395f242000f]
stable/7.3: [07de184d9bf160efeb183e219172c39b99678c16]

CVE-2026-143002: misc: vmw_vmci: wait for callbacks in event unsubscribe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143002

Introduced by commit 6da3f33 ("misc: vmw_vmci: Switch to kvfree_rcu()
API") in v5.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [824a27d391cf934d3232e8e2dabee221fc4e18ae]
stable/6.1: [4cf2794f16f889967bb60ac20b54e9ce3299793a]
stable/6.12: [05ade3d4267180576cd515c0801268a89c708e3e]
stable/6.18: [29f37ec79e879964e6ad7fe37500362517c880bd]
stable/6.6: [92d1cb8bc2443a9b68e711ccefa26e845195b20a]
stable/7.3: [5ef59aa7e67cc1dfc8aa24ebea7128eb0b397ea3]

CVE-2026-143003: misc: bcm-vk: fix DMA allocation memory leak

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143003

Introduced by commit 111d746 ("misc: bcm-vk: add VK messaging
support") in v5.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a36b3db60466d44eefcc5c252ce927c043429922]
stable/6.1: [f4f5baaad88b51440fe9fdc0dc2516c1b3b05114]
stable/6.12: [f0250dee313c255a4157e5f611691c0dc76479f6]
stable/6.18: [16404c435fdf9a32cfb306b4a41244a485f16d35]
stable/6.6: [208d28cfa877546dbac727070c61602ab14bc2db]
stable/7.3: [279a7a7071214221858144fc097f3751ef9dbbe8]

CVE-2026-143004: mei: lb: read the MTU once

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143004

Introduced by commit 773a43b ("mei: lb: add late binding version 2")
in v7.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1115120f89f5c22bf49f7423cf158a04a474dd93]
stable/7.3: [c65d42535c55da7eda785e8fc703a28dc9412958]

CVE-2026-143005: iio: sx9310: use the data of the I2C table

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143005

Introduced by commit 21fd3b1 ("iio: proximity: sx9310: Convert
enum->pointer for match data table") in v6.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f3fc8718af9189aad13a2ad7f5b256475bb14b21]
stable/6.12: [24555050238e0fc5c0f1940d5615fab9d9ef0241]
stable/6.18: [ad748865961323995365369347f19f6968ea90a9]
stable/7.3: [522324d3dababe79bd254867588e81b176bb8ac7]

CVE-2026-143006: iio: hid-sensors: fix a division by zero

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143006

Introduced by commit 73c6768 ("iio: hid-sensors: Common attribute and
trigger") in v3.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd4c92bbd3a64556e81042ff8d30545b15a3b93a]
stable/6.1: [50f41c59e28b5dab535055c7c3aca7d10201308d]
stable/6.12: [8d032d2c07dc58bf748977b98e178157393ee215]
stable/6.18: [7ca1dd2fc9f896372b71323fd5197a595a44652f]
stable/6.6: [05f46a023d8be263e7a6e91602dc3868b03d43c8]
stable/7.3: [c2d74cae0186709767df39ce8ca1143c94ff109d]

CVE-2026-143007: comedi: ni_660x: don't poll without a DMA channel

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143007

Introduced by commit 894db11 ("Staging: Comedi: ni_600x: Added support
for comedi_poll.") in v2.6.31-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5a0c88567a5ebbe24ecb7828e200f63ed972718f]
stable/6.1: [a3d5c554fe1b9fea809afd8f259983879a90bf10]
stable/6.12: [e12810354c0955ea94ac2b6ad579a0768fe38d7a]
stable/6.18: [49b5388cc8b63c095f7a49c10a679368112f945c]
stable/6.6: [0fbc3e505923a4d6b77b153edd53933b5136931d]
stable/7.3: [caeb4970abc8f67aed5b64e8e71ce2d582301a95]

CVE-2026-143008: comedi: fix endless recursion in comedi_event()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143008

Introduced by commit 5149525 ("comedi: Use reference count for
asynchronous command functions") in v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d432e5d3dbd98589029905e898bfe7005be69b68]
stable/7.3: [311fb211ab60d64d2474457d1ee0fac719597776]

CVE-2026-143009: vt: serialise the producers of the flip buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143009

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d1d814408c1c8e797031eac8ddd40de1a9e8e93]
stable/6.1: [2ea513e81f89cf3a984141088a733a1c5b2ec019]
stable/6.12: [4aeaf5dcd8572b594a49729b5fe1236bf1f1aed7]
stable/6.18: [34aa97b7a23d05be25a040c5e0d74a4a153dac29]
stable/6.6: [52d776ec26fefa9a07e94b58e9f78f6665775b85]
stable/7.3: [75003fbe02202236df8b960bd2d915bbb6c4ef21]

CVE-2026-143010: dm-thin: fix data corruption if discard races with regular I/O

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143010

Introduced by commit e2dd8ac ("dm bio prison v1: improve concurrent IO
performance") in v6.4-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62ee9c09366cad69410330087d990e469dd92314]
stable/6.12: [f1341f858a055e7e2f512d1b1ddface0b3bd6898]
stable/6.18: [29398176771782e9217a4b0cdaac200560d65d00]
stable/6.6: [7810af34b5c140d1b2091c8ecbebacb17d3e3f20]
stable/7.3: [18bb782c7c10536360042eeba37da9e9268e82df]

CVE-2026-143011: dm-raid: fix use-after-free in raid_dtr()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143011

Introduced by commit db29d79 ("dm-raid: delay flushing event_work()
after reconfig_mutex is released") in v6.7-rc7.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46af2c975958119290ddcd984a98491966123a7b]
stable/6.12: [abcf294055516f8e494c04b8731e569ee623be38]
stable/6.18: [178d1d3260c97ab6eabc9b9c0e07ebec2c5c9936]
stable/7.3: [e8860e5773569fa297e1906747e770b7afe8bea4]

CVE-2026-143012: dm-raid: bound array_position before indexing failed_devices

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143012

According to the .vulnerable file, this bug was introduced by commit
33e53f0 in v4.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [11b5cd14c0eecae458cecbe53d21a3dbc10190f5]
stable/6.1: [f9c49a7bcd782fb6e98488e734855b16e63c0fa8]
stable/6.12: [3feb0cd0bb23a75d9ff5e727bbf7cf3841311444]
stable/6.18: [ba1f45e8624e62e32603c65bcf3eb31f77f5d9e0]
stable/6.6: [a3022863639bcb4890da952a73aba7f96e3e4e92]
stable/7.3: [727686c4e145b41594f064f0ed712ee778d9f892]

CVE-2026-143013: dm-integrity: don't recalculate with HMAC because of
a dirty bitmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143013

Introduced by commit 5c02406 ("dm integrity: conditionally disable
"recalculate" feature") in v5.11-rc5.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt

Fixed status
mainline: [875a7161fe1574205293c36f7bbd0815023e48a1]
stable/6.1: [1f03598e1a6f2f7252c80bd8877957e6b941fd09]
stable/6.12: [10366fea7e24e405874f68f3d9c3b72d4fb888fa]
stable/6.18: [81e5a4f56e2219958579d220bd387a563e7bf7a4]
stable/6.6: [7644a9a35ad947d35dbcfab8752a949dc4ec1418]
stable/7.3: [765077a40b93cb7f417a5fb7d393559ac9533590]

CVE-2026-143014: dm-crypt: defer async write submission to write thread

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143014

Introduced by commit 39d42fa ("dm crypt: add flags to optionally
bypass kcryptd workqueues") in v5.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6fed9e26810f0b466dbcebe35a73d1fd48793ff5]
stable/6.1: [76453c585a4d3e2fb5a55ab921e141bcac17d393]
stable/6.12: [6eef2b2b0f6f8ea5b2988f932ad7fe2c279a85de]
stable/6.18: [b21d25b0046d180095aecfa03b9805f38aae1d0a]
stable/6.6: [a81dcf322a99f0685b96b2b5add923be930ca9b3]
stable/7.3: [5d8858b8e0daf9323caa88e7093fdf97bad5673c]

CVE-2026-143015: dm-crypt: reject integrity_key_size with non-authenc
AEAD ciphers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143015

Introduced by commit 4441686 ("dm-crypt: Allow to specify the
integrity key size as option") in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bd93c4e59c5132282c01f142806e307c7380e7ea]
stable/6.12: [e754c0e6f609758d6c8bb3eef131d792b01641d0]
stable/6.18: [6ae0c2c9469571ec315902b3ecba64cba79501c7]
stable/7.3: [5e56ce2fc11793962012da290bf709d7da7d8371]

CVE-2026-143016: dm-cache: fix NULL pointer dereference on open failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143016

Introduced by commit 9b1cc9f ("dm cache: share cache-metadata object
across inactive and active DM tables") in v3.19-rc6.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d12afc2f9ed6e14019fed9c02a74ad699915dc85]
stable/6.1: [9947d6c98a0d110c273290240623a3c009d51c03]
stable/6.12: [dac89d0a94ef1630c5c942840bc79ecae9bccdb5]
stable/6.18: [341f197cfc0aaddfdeb97a82aa3289fa3a40adaf]
stable/6.6: [bd8bea4746cddbf633886d85c09a2f871b3522c0]
stable/7.3: [2380047e8fa5f9cee8204e0099ab620d5d446b03]

CVE-2026-143017: dm zoned: do not reclaim a random zone into another random zone

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143017

Introduced by commit c5c7885 ("dm zoned: start reclaim with sequential
zones") in v5.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dab527d83462a618d99bfc96370ce45ae3428706]
stable/6.1: [f2c0b6ea2e606b06656652f5fadada45bc15ce3d]
stable/6.12: [2d15a7484f36605d1d9e4519ddf2877de7f39d53]
stable/6.18: [bde66db4cb6acf7a5327896c6cca1d36e132ab5a]
stable/6.6: [da41ec2b3da68618e3c04b12bdb1de5c145073a4]
stable/7.3: [fb49cab7623693db1652f1dc9ba7a8321b414f5e]

CVE-2026-143018: dm zoned: back off when reclaim cannot make progress

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143018

Introduced by commit 3b1a94c ("dm zoned: drive-managed zoned block
device target") in v4.13-rc1.
Introduced by commit 90a9b86 ("dm zoned: reclaim random zones when
idle") in v5.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9bb1d14877f4929be17f7fdbeb4cfdf5025d464b]
stable/6.1: [e19b0d62ccefc3ba5a96e0d76c31737bd2ce0ebb]
stable/6.12: [f5f03db60648c5fcede3f280e6b108b47c049622]
stable/6.18: [39d3c5531e7bb3f59fbd658715d410b3d9c80fd6]
stable/6.6: [29ac1cc05a74030b9aa32283d6891a2278ebc591]
stable/7.3: [98fbb24bd625127dfc9a4476bd0b3577d202c4f5]

CVE-2026-143019: dm snapshot: fix discard writing into the next COW chunk

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143019

Introduced by commit 2e60238 ("dm snapshot: add optional discard
support features") in v5.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [73174b4bb6fcd0e6cf973c9402a0fae2e567ad9f]
stable/6.1: [06c5cd18dfc369e8e64ff44eb0be7592fecff012]
stable/6.12: [4a02cc97d87a3c2eb7c37ac6ea7e8ef8e8fc0344]
stable/6.18: [19ff998f1d27e1417b286ae0ec88fc19842d4f2f]
stable/6.6: [324d9deb8ed0fc43d537427941c52f8613fa0e63]
stable/7.3: [0c661d80fdbeea980d3e03b528ecb51e38f0d85e]

CVE-2026-143020: dm snapshot: split discards on chunk boundaries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143020

Introduced by commit 2e60238 ("dm snapshot: add optional discard
support features") in v5.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4fe2c2baad01da64d47f1a0c8fc093df994bcef5]
stable/6.12: [96d30f5f69cd04fd4279cc49eb70383e010a187f]
stable/6.18: [25d677bbd67a12d5057931b1fe3db70bf26a9f84]
stable/6.6: [bcaf6785e4848b6761266b5e3065f520cfc8d22f]
stable/7.3: [a41d5f0b410a0f7752e6050cadd8ee68ba4f5a31]

CVE-2026-143021: dm snapshot: fix discard_granularity unit in snapshot_io_hints

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143021

Introduced by commit 2e60238 ("dm snapshot: add optional discard
support features") in v5.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d7216d7be2bbfdf3312695b6e41a4fc7c5e22902]
stable/6.1: [635e0f8c67386ce3aa313e24c72e37eeefb9a4a1]
stable/6.12: [4e7d218bee0201216aab43823d9d010177e8e3ee]
stable/6.18: [d6fec458f06fd30d0cb3350ac772f161ca35866a]
stable/6.6: [8ff5340ed7674df429111ef5c5befe598964ae54]
stable/7.3: [7049ec6f8b4b8d1eabfceaf80fbf6be93075a910]

CVE-2026-143022: dm persistent data: don't leak bufio buffer if find_leaf fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143022

Introduced by commit 7d111c8 ("dm btree: introduce cursor api") in v4.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b27523a0781aae0b51ac13f29dc65373d14b8434]
stable/6.1: [1f8c50faadcf2798ae9af525c8bd557cd5c24dcb]
stable/6.12: [bfd2dd730629938245eee61c5d561cb740395f88]
stable/6.18: [67284a267a4bddcc8610b47aa5f1f93dc68c885d]
stable/6.6: [e2c1484bf51c4145a1b3c3a62c045caf001de150]
stable/7.3: [48d25ded6a78130e095f87f2fe094a9325eb6e81]

CVE-2026-143023: dm persistent data: don't ignore writeback errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143023

Introduced by commit 6b06dd5 ("dm space map disk: cache a small number
of index entries") in v5.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa887f2ebee7aff97eb87b3365939616ade09774]
stable/6.1: [a6cee82fe455d47ffc905bc2d442c31345371a89]
stable/6.12: [a7bc55e6b2dc8119749e2a360b3da73d50d8ab2d]
stable/6.18: [eb9fce219e5358b43d13383165e269c638783524]
stable/6.6: [0d2b70ec203cfb3e4598ab56ed695685bbbc4f93]
stable/7.3: [c8f0e981521f65817f8f73dc54f179f4f0120f22]

CVE-2026-143024: dm-sysfs: fix misbehavior if kobject_init_and_add fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143024

Introduced by commit 784aae7 ("dm: add name and uuid to sysfs") in v2.6.29-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [406d576cc457203cf86eac7f17839b2efec81db4]
stable/6.1: [fd785c0848c55a47d8891374087241105fe0cd81]
stable/6.12: [57b11b31d9a5453b87eac5c305b4c29e6047d80d]
stable/6.18: [ab8bfdfcbd88e757ab7fbe215fe7fdb2ef72ecba]
stable/6.6: [5785aaf23e77391c9a6a4fc1e024ae8e8b487618]
stable/7.3: [b1c8bb1867a9bfaf7c4dd3ad890a9ed621a96005]

CVE-2026-143025: dm-pcache: do not advance dirty_tail after backing
flush failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143025

Introduced by commit 1d57628 ("dm-pcache: add persistent cache target
in device-mapper") in v6.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b1310cb291935c788f34ed6eb1e7e9b42cfac045]
stable/6.18: [6c674eb2ba966d1db238cf2ab421b2b05724f28c]
stable/7.3: [4b18793197878a0744b8d2ae5ef4878967a8c1b8]

CVE-2026-143026: dm mpath: fix buffer overflow in parse_hw_handler()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143026

Introduced by commit 2bfd2e1 ("[SCSI] scsi_dh: Use
scsi_dh_set_params() in multipath.") in v2.6.32-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8f611fe94a781c6fb658488cc7eab4e4923e6df6]
stable/6.1: [dcda0a2d3d087fa77980ac670c1621cf72c00a07]
stable/6.12: [4bd198db209c70c4f89e9243df9b34db413e73de]
stable/6.18: [a375493b05df8ebaba1d1c8b0f3675f02f702516]
stable/6.6: [a37cf65374257d27c8a72e8ca19eed908cdb7c3d]
stable/7.3: [09661f71e3d7949a1de07703c44294e9bf31187c]

CVE-2026-143027: dm cache: reject kcopyd client destory if it setup failed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143027

Introduced by commit c6b4fcb ("dm: add cache target") in v3.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8b97b168eb4d3affcf23d2980a0c3f35ed9262e2]
stable/6.1: [f2ca16fb66f874dfed02cee1a2688ae268219dd9]
stable/6.12: [fff4550558441274d0d5fb5c5d2cd0e2f27ced40]
stable/6.18: [f98c4c79e505cef57d0f37e8f27a8a062914321f]
stable/6.6: [363aaa9d7f4f23df8ab1f224f01354fe31d954f5]
stable/7.3: [56e8c6075385425e1574c267a6872d382d7b4756]

CVE-2026-143028: dm: fix use-after-free when dm_get_device() widens
the open mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143028

Introduced by commit 86f1152 ("dm: allow active and inactive tables to
share dm_devs") in v3.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c834161ded1a141a58d5f03b24f6894291222c96]
stable/6.1: [8006c055d6e696e688455c5393e2dc2aa630ba7d]
stable/6.12: [32ca96f32e3a063a3fce3f5382eaa5c99f1dde67]
stable/6.18: [e83624c483748439740cbd14d0d17d80900397b9]
stable/6.6: [a72171b00b4bc607ff74bbc2b4183df607c08e50]
stable/7.3: [fc0e745c74a4344c330e38cde824ef611a15d219]

CVE-2026-143029: dm: fix infinite loop in dm_blk_do_report_zones()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143029

Introduced by commit d410035 ("block: rework zone reporting") in v5.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [648320de920b30ae1730bbf0e8b86c0df0fb490a]
stable/6.1: [c777e00f1d35222b9cc6189d831cb47d4944750e]
stable/6.12: [e761e2295f5b43c98700fb93cb3def244f42e342]
stable/6.18: [573320c29c87f019ac4d0caee9458b5006ee56ae]
stable/6.6: [f590f79959d99ac5c7ddb5450884ecd89d0f2c00]
stable/7.3: [71af77c3cbfcd61764e5d65d7fdb227d4e623ad6]

CVE-2026-143030: dm: avoid double-dropping the zone reset submission reference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143030

Introduced by commit 81e7706 ("dm: handle REQ_OP_ZONE_RESET_ALL") in v6.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4965effbe15f837a8089e79c0fc17ab19363cce]
stable/6.12: [46170cf6bf08a04ccea5ef1a869e1f41b487c29d]
stable/6.18: [2fb99690d4eb2895666b04a9537467c13679b5ad]
stable/7.3: [10da6a6f2e952462fb89bddb9803fd6866a9dd44]

CVE-2026-143031: dm log userspace: drop the device reference on error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143031

Introduced by commit 5066a4d ("dm log userspace: allow mark requests
to piggyback on flush requests") in v3.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0550d3b14e008b033b02cfce668008ec6addffe4]
stable/6.1: [177421d51f494f0d4b148af44614fee00575d6ac]
stable/6.12: [00954aa66791f1e40f3f877ef2b570df0c0fd988]
stable/6.18: [d8054c8c828d5a2e5731c7a5bd73b682c68b7fcc]
stable/6.6: [9373f7ab39b4f42a668a0c1298d36dde9354e391]
stable/7.3: [c4fb45611877818aab889006d88e9f87db7cac02]

CVE-2026-143032: smb: client: don't write back through O_DIRECT handles

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143032

Introduced by commit 1013e76 ("SMB3: Don't ignore O_SYNC/O_DSYNC and
O_DIRECT flags") in v4.14-rc2.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [0e85145af984f7cae2aadaa694cb8612009027ac]
stable/6.12: [4cf799972cf910967eefbcde8940dd80781b0d7a]
stable/6.18: [6ae0ff73bd269ba8d5b10adc74f75a9ab8b70abe]
stable/7.3: [0c17b9275fa515e9a3348fbedfe722f4c8e0fdc9]

CVE-2026-143033: smb: client: don't retry failed writes forever
regardless of mount options

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143033

Introduced by commit 2c1238a ("cifs: make retry logic in read/write
path consistent with other paths") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [bb203c9af62adb59d82e8ecb715e778329e3b771]
stable/6.18: [0d42ad3c875b4394c468e9cb7286abf637b92518]
stable/7.3: [22561146f810eee83f4447fe900a48923f85e3dc]

CVE-2026-143034: smb: client: don't give up writeback on the first
replayable error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143034

Introduced by commit 2c1238a ("cifs: make retry logic in read/write
path consistent with other paths") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [274dec866f0882ee5a0f3d58d4d5c31af0c02417]
stable/6.18: [b073fe3bfcc1d977a72894d2ea59f183d95d54aa]
stable/7.3: [e106a6e2f060f43d1ce12e943e42d8a6a02b2731]

CVE-2026-143035: smb: client: validate descriptor headers before query
result allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143035

Introduced by commit 9ee2afe ("cifs: prevent copying past input buffer
boundaries") in v6.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ffb59029c0d52bf76fdd2678f5d6fd13e26220dd]
stable/6.1: [da3ca91117e8ff1f65885cdf6f562075aa186898]
stable/6.12: [171b9e867e457d211075a3bb0c9fb4af402417f5]
stable/6.18: [63ac0e4293f03143f112fee06352aaca8396ae79]
stable/6.6: [9b32302f779c77e913057222a53503efbe82ab0d]
stable/7.3: [8814ab12de4868b137e9048f95ba5de23d99d42a]

CVE-2026-143036: smb: client: skip NULL channel in __cifs_put_smb_ses()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143036

Introduced by commit b54034a ("cifs: during reconnect, update
interface if necessary") in v5.19-rc4.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8deaf64a59a263161dfc5128f8398fb3dcba4fac]
stable/6.1: [39835b8c680d7ef9ecb335ffd32ac84fb41562da]
stable/6.12: [c3a6c0bc5340024997a84b7a438444bd63287ed1]
stable/6.18: [4496c1f86ec80f5956ce8b95672df95bf6ac46ba]
stable/6.6: [cac32b5b6e3e330bcf51f8df84ded42d655b68ba]
stable/7.3: [319ed39077dddcced202fc5f3aeda513a0e6ca05]

CVE-2026-143037: smb: client: retry writes that couldn't be issued due
to a reconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143037

Introduced by commit 82e8885 ("netfs: when subreq is marked for retry,
do not check if it faced an error") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [64db0dc1f3e689145e698bc1b20ee70b1724b945]
stable/6.18: [1337852095b6e7bc6fcb8c7122c30aed4440e358]
stable/7.3: [96cccc086e5874742fdbb37150507415944f1440]

CVE-2026-143038: smb: client: retry writeback on interrupts and
allocation failures

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143038

Introduced by commit 3ee1a1f ("cifs: Cut over to using netfslib") in v6.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb39fbd782bcd2dccd05f633bc6ac348209dc272]
stable/7.3: [9233d7c08a14bc05600f7175812035ea85d3a165]

CVE-2026-143039: smb: client: let umount -f abort retried reads and writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143039

Introduced by commit 2c1238a ("cifs: make retry logic in read/write
path consistent with other paths") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [adeb82ac455582eac1894d1ca1b0aba110a65cc3]
stable/6.18: [b3e34f0b8c89dafe68e61c21d310dca27ff40f7e]
stable/7.3: [bced8b4c8ed74dfdb46eebc596d49e50aa2292d8]

CVE-2026-143040: smb: client: issue writes from a worker if the task is dying

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143040

Introduced by commit 3ee1a1f ("cifs: Cut over to using netfslib") in v6.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1a747bacf250959703c68fed1bb643f888dd3ad2]
stable/6.12: [986e7f3ac1e7e4e904656b597c3b1a8b17b9e56f]
stable/6.18: [91d8dfbc7afea5ea091f96fa6667d1a4e029de17]
stable/7.3: [2562b6c137f6f4b4ef43d74e3a40f94ac5caee0f]

CVE-2026-143041: smb: client: hold the inode across cifs_oplock_break()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143041

Introduced by commit b98749c ("CIFS: keep FileInfo handle live during
oplock break") in v5.1-rc6.
Introduced by commit 23b26f4 ("smb: client: avoid leaking refcount
when cifs_sb_tlink() fails") in v7.3-rc3.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [fce78321f1b59531cf6fc94860550db1db8dec55]
stable/6.1: [b1c9cc9040ae0fa1ff4d3520a722568aab350faf]
stable/6.12: [f8df9baf35045c3189ae204310dcb2e3aab56ea2]
stable/6.18: [800f206086ad962450ccbfbe1de8c90bd29db70a]
stable/6.6: [7ae6dc570b8fd7183a3c857c080d88541c23453a]
stable/7.3: [fd56b0cb4d71e3679214dc28f7d70bf740279478]

CVE-2026-143042: smb: client: hold server ref while queueing reconnect work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143042

Introduced by commit f591062 ("cifs: handle servers that still
advertise multichannel after disabling") in v6.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [f02d249e9756b78990aaaa1635e47e06deb2cb51]
stable/6.12: [14c3644a5afb242d64b0635827121ca856750cd8]
stable/6.18: [61a38854e8c07850e5912a67ac98e6cde624d42d]
stable/6.6: [0485e5fb68c86dbf14fb6f4a2cda7728bfefd6e2]
stable/7.3: [6d57e23dff80a7bdf9d29ba4ea082804278bab92]

CVE-2026-143043: smb: client: fix out-of-bounds read in
dfs_parse_target_referral()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143043

According to the .vulnerable file, this bug was introduced by commit
2c55608 in v2.6.28-rc6.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86aacc2f3f6ba18e1d87feee24f37c94b3ce863a]
stable/6.12: [b24002ce03cf090c5155f8597fc8dae982c33a64]
stable/6.18: [3d6613f19f9d4308a63d3a5563badb9462bc0171]
stable/6.6: [037938b69e11e5ce112ab68641909c2e6bbd6510]
stable/7.3: [e35ae3edae0f72bf2135c37d7eaee48106f7a008]

CVE-2026-143044: smb: client: fix OOB write when compounding
SMB2_IOCTL with encryption

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143044

Introduced by commit 90f7c10 ("smb: client: fix compound alignment
with encryption") in v6.17-rc6.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [73a0060cb22a1d2bd8bff364c18a4259ec0cb528]
stable/6.12: [f8ea73388c9d928ec105a8c6bdadf91eaa0cd4bb]
stable/6.18: [59a1da069f151e921b667d4b273d273ab3d00638]
stable/7.3: [40b21789cf79281bbb5ae008bd6e0a53c98ac99a]

CVE-2026-143045: smb: client: don't block dying tasks waiting for
writeback on fsync

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143045

According to the .vulnerable file, this bug was introduced by commit
cb876f4 in v2.6.20.16.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0df0f24803061b6c2bef0d24de7c63c9cce46a49]
stable/6.12: [2ec8f2119be6b3d3deab9a12d7effaf420c3ef81]
stable/6.18: [70d921aded38c65f3d0413e068866678fa028404]
stable/6.6: [1edd651a1cc8171d1744fed3f86a225665d6d778]
stable/7.3: [a9434342c34ec6813c7d9beab597e99007b4b611]

CVE-2026-143046: smb: client: compare owner and group SIDs using their
encoded lengths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143046

Introduced by commit 0f22053 ("cifs: Fix unix perm bits to cifsacl
conversion for "other" bits.") in v5.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2dabe73ea05ad3b3f8e1cc08fb2e7c2ddc5564b]
stable/6.12: [b6b4c93e36ceb162e2b2bc04301b707257344422]
stable/6.18: [a7c4a5654e38386776c61b68238831b5c564271e]
stable/6.6: [8268876ceb18616f06d40ed81139bde69d2b3340]
stable/7.3: [2748602e8a0083766a791c0343db2cc25ca4a1d2]

CVE-2026-143047: smb: client: bound invalid NTLMSSP signature diagnostic

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143047

Introduced by commit 0b3cc85 ("[CIFS] NTLMSSP reenabled after move
from connect.c to sess.c") in v2.6.30-rc5.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0584b02669c3e76188097174b4f25ed13723e94c]
stable/6.1: [806e6eab44017bd18fb9ad48e312b289b4a77c25]
stable/6.12: [55d29e38044adeb844104dd5259e633016c2a9e6]
stable/6.18: [d9467d628aaa323af286e1e3c5c7f6b20fa2d5af]
stable/6.6: [9ac86d61b9783f8f3d6da62f83dcc911548bea38]
stable/7.3: [2f4f231b924a13b175e350e4858c49097800c738]

CVE-2026-143048: ovl: do not allow nfs_export with data-only layers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143048

Introduced by commit 5ef7bcd ("ovl: relax redirect/metacopy
requirements for lower -> data redirect") in v6.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fba955b070d13e2fdac097577ce3c6ffbeda4ea9]
stable/6.18: [5c45f045c866c5e036586312101137bc7e684660]
stable/7.3: [51567368603443a18fa5b575ccb5a91df0185dd4]

CVE-2026-143049: ovl: return EIO if the lowerdata is missing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143049

Introduced by commit 42dd69a ("ovl: implement lazy lookup of lowerdata
in data-only layers") in v6.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d5e729c515f4ae4eacc179dbcf350d9b499a161]
stable/6.12: [2a1c1e8264ffff29b66074852087889daa53af28]
stable/6.18: [04fac1d6ce16a81b37d8f544fe8199a110ebba7d]
stable/6.6: [02ed85297cc93799289fabe51567ff94e410bc2b]
stable/7.3: [93969ee3a994a11c5167986b39f8532a54e20be6]

CVE-2026-143050: ovl: reject different lower idmaps on the same fs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143050

Introduced by commit bc70682 ("ovl: support idmapped layers") in v5.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [720f40c05b2785406121da0151543751204f2953]
stable/6.1: [11ffb4b8005c95e200de2a002a33d91e4e2c40b9]
stable/6.12: [d0cd409c53bed0a6ef6f0ad5f94e199aa13f2374]
stable/6.18: [cd9883d69d7fa94e4ef8c590d097b92ebd7d6f1c]
stable/6.6: [f9098c7b41a21e3bcd5cbcbbdd0c6b6cc2f2948e]
stable/7.3: [1343a71798e37e14dde7b08aa9a4d49c8cf13bbd]

CVE-2026-143051: ovl: fix leak of lowerdata redirect on ovl_get_inode() failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143051

Introduced by commit 2b21da9 ("ovl: prepare to store lowerdata
redirect for lazy lowerdata lookup") in v6.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f1b7e5534854043077bb72afc8d87ad1e0b283e0]
stable/6.12: [dc9e890148e3fd64073e0f8f5fdc2d8b0e9d5ebc]
stable/6.18: [c025594f2e2826b55d66b99ab5776bcaafd16b09]
stable/6.6: [38867fdb17322927d12cd483c2f20040b199fc40]
stable/7.3: [6caff173ae6a704dfc56f92d60ffdf545d53b293]

CVE-2026-143052: ovl: do not read the flags of a put upper dentry in lookup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143052

Introduced by commit bccece1 ("ovl: allow remote upper") in v5.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7031366be218f291592a7ad38bc34a7cd1459737]
stable/6.1: [1c36cf19fc929900acc598441b716f57f5fc9369]
stable/6.12: [f925b58fe2f8f14fec1a6a7ac0323ddabad5fb0f]
stable/6.18: [74f752b76fb76a15dbbfd0000b9cd20d3d24c591]
stable/6.6: [3627ce071b2d36dc959926b4ceb65ea52390ac88]
stable/7.3: [baff898c8ad8b46ce1378559160eb00287ecf6cd]

CVE-2026-143053: gpiolib: synchronize updates of descriptor labels

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143053

Introduced by commit 1f2bcb8 ("gpio: protect the descriptor label with
SRCU") in v6.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82028344caeed2ea3536708906adee02e472633d]
stable/7.3: [d1c8e662cd14db2f3ae98fc224f64f3cc7adaa11]

CVE-2026-143054: gpio: virtuser: remove the debugfs files before
freeing the line data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143054

Introduced by commit 91581c4 ("gpio: virtuser: new virtual testing
driver for the GPIO API") in v6.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c2d0710318b8cd57d0ef6088d0ee4bbc1e827fd3]
stable/6.12: [3aad9f26babf4579ecb3d44b21305669e40fddf8]
stable/6.18: [37afe25c6e20b71d429feda8ae3ed0b57e4211c8]
stable/7.3: [c204a4c377bd43f68b6a3c1d25b455a1e89ed48e]

CVE-2026-143055: gpio: virtuser: fix interrupt leak and UAF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143055

Introduced by commit 91581c4 ("gpio: virtuser: new virtual testing
driver for the GPIO API") in v6.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [24cafd9580627f9f066296f4a6ce1b282a3f425d]
stable/6.12: [1d82149635177c4a87f603853d58c3105df25242]
stable/6.18: [e7c506ae22ca46ecadcf05d408977965c0ecdb90]
stable/7.3: [1e94d6b3c7c9bad8acfe9a1e9fe1f34ee4354fa5]

CVE-2026-143056: gpio: sodaville: fix use-after-free bug when
registering the irqchip

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143056

Introduced by commit 9381fc5 ("gpio: sodaville: Convert to use managed
functions pcim_* and devm_*") in v5.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ab9102375b7c77e0c4d33c7594e514454dc9f2b3]
stable/6.1: [13c96045644769985af8cb6d1985d06098eabfb6]
stable/6.12: [f40618d1ee7de714a975888985d0fdf63338276b]
stable/6.18: [029f8c28ad22c9d99c55341a30d34f323978eebc]
stable/6.6: [96bc38cb4c4d368ca2fd086532428cf64428238f]
stable/7.3: [364243e23da92e6bf9ad6e7d6580bfd92138ef2d]

CVE-2026-143057: gpio: shared: fix a race in shared desc release path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143057

Introduced by commit a060b8c ("gpiolib: implement low-level, shared
GPIO support") in v6.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [53043b9e83cc7f4e30e70161b67ae93c4c9fdb87]
stable/7.3: [00ffca4b5fdd99f72b5811dc5f954f3f49aaae31]

CVE-2026-143058: gpio: brcmstb: fix UAF after IRQ domain setup failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143058

Introduced by commit 0ba31dc ("gpio: brcmstb: consolidate interrupt
domains") in v4.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [baa14758afb3e2828de1f76511edc1de50216f39]
stable/6.1: [a65cd340539a26b6d32bc60214e175666d84cee3]
stable/6.12: [40a6f3ffed2051a88ae5eab772a43464e216f000]
stable/6.18: [2d175ac3b6e76ba5fdf18fedb54bf4f87cb33be8]
stable/6.6: [7e670ef05b8927c3adc37fe59970fbde7d479550]
stable/7.3: [1526045b4fa863a72b16bc2e3ac9350ca13a53c9]

CVE-2026-143059: gpio: aspeed: Clear only the acked line's G4 interrupt status

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143059

Introduced by commit 79fc9a2 ("gpio: aspeed: Create llops to handle
hardware access") in v6.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d362564bd2982def7e80d7f1e756a97440c7adb]
stable/6.18: [ca04ad88b50541505b1b199b65f69ed3fd4f7238]
stable/7.3: [9b474ceea9313c26b3c908c7ad154b5dcf252a09]

CVE-2026-143060: ksmbd: evaluate the DACL in order for explicit access requests

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143060

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Introduced by commit cc2f133 ("ksmbd: fix maximum allowed access
checks") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [20bed0d6ff62d985fe8222958825504b8aad4e88]
stable/7.3: [7524688d9f61b216b866f8761526b358313e7c35]

CVE-2026-143061: wifi: mac80211: bound pending OCB station allocations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143061

Introduced by commit 239281f ("mac80211: 802.11p OCB mode support") in
v3.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee1a5e92dba0a98cabe476c780e3af4f0ab88b27]
stable/6.1: [96244716f8ea42de51068abb99123fd25b6ea018]
stable/6.12: [1d5375761797194867b60d065a9a1220d8ffb7de]
stable/6.18: [94a21d4811f8a4b0f8f3eb8db22c2d9ef54db9a5]
stable/6.6: [ae17f2f38166321b67d9c7a9515a3d3d0211cc63]
stable/7.3: [ad32dc49cc9676b654d3bb31b9002c3914f3cc6e]

CVE-2026-143062: wifi: mac80211: bound pending IBSS station allocations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143062

Introduced by commit 8bf11d8 ("mac80211: delay IBSS station
insertion") in v3.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3029ca2112d7bee4d3e3eadd02decdb3eddb9485]
stable/6.1: [2c6b19019077415187bede55fe7dc621195e3995]
stable/6.12: [98e2cce4ed328f1e7d753d1d387c4dc1665cdbb5]
stable/6.18: [524924680ca32d8299ff3110919131f6c94fab61]
stable/6.6: [893935ac5b8b590c1cf8907892d03fcb2f9b1326]
stable/7.3: [8cc636e22fd5e9990041f0bdc19002eb37853606]

CVE-2026-143063: wifi: mac80211: fix use-after-free on TTLM disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143063

Introduced by commit 702e804 ("wifi: mac80211: support handling of
advertised TID-to-link mapping") in v6.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4af2b71495a3f12196cbea1c9a502c62ada867be]
stable/6.12: [494904ff3c5de85c30f72f4699cf77ee93ec1331]
stable/6.18: [dc0e48d8666409e044ccb186c78cfbbff94b8aee]
stable/7.3: [98fcb857e0f1568b3ea72816fb782c8d45f96fb2]

CVE-2026-143064: wifi: mac80211: reject invalid EHT guard intervals in
airtime estimates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143064

Introduced by commit 3702a33 ("wifi: mac80211: introduce EHT rate
support in AQL airtime") in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [582edbdbc5d288bd128b54935738fe38f15c8c29]
stable/6.12: [9b906ae453b82996fde78b6166a841df082ceab8]
stable/6.18: [0847c1727203703b8d8cba27dfd77b1d52cc715b]
stable/7.3: [bf62f2ee974dee68b5a8ee43bc622a08b59ba09b]

CVE-2026-143065: wifi: mac80211: recheck the OCB station limit before insertion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143065

Introduced by commit 239281f ("mac80211: 802.11p OCB mode support") in
v3.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [27e29a077b4887d0e0a813337f8b7e06bd020c81]
stable/6.1: [3035541a0d6670f6085ea3d134b49f0f536f8174]
stable/6.12: [60271b6a8dfead07437fe3484b8f58e744b7e78b]
stable/6.18: [ad4461c5290e948b2f7f07393aebb964b865ff9f]
stable/6.6: [91b9b46f9c3a9f58b1e4517a261f229845154285]
stable/7.3: [a78435626a427b46f2f88daeeef8e6fcf97bd896]

CVE-2026-143066: wifi: mac80211: recheck the IBSS station limit before insertion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143066

Introduced by commit 8bf11d8 ("mac80211: delay IBSS station
insertion") in v3.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f7670bcdf650b37551a9c5d084521f877d939f11]
stable/6.1: [ef0fe458e3e4ebb5b4d5ea950d641f48687d8480]
stable/6.12: [5a8e6d22d2dcde73df087cc42ae037e853d8348b]
stable/6.18: [fa4b73f981d275cecff024b7344b67cf8cef3785]
stable/6.6: [4c82d6876657994410306ddbe7dd8a974fdd8a92]
stable/7.3: [b3858ee8c83c2c395cc7c179edd949c5fb6e4387]

CVE-2026-143067: wifi: mac80211: recheck injected headers after removing FCS

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143067

Introduced by commit bddc0c4 ("mac80211: Fix NULL ptr deref for
injected rate info") in v5.13-rc7.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [339564c7ac50464695dfed847f89d118f4cc1dc5]
stable/6.1: [794ae634d68fa8dae32e2602698192628e94d7b1]
stable/6.12: [121f67f97753e64a2653b36735917e6009725eee]
stable/6.18: [635dcbd6c069c737428ca8b7ac2c3e627ec5c481]
stable/6.6: [b2d855fbbad4360f90a2d22bdabe7227d68d8387]
stable/7.3: [a9a914f2cdb88d81d0baf7a14e83965c1920afee]

CVE-2026-143068: wifi: mac80211: drain link readers before stopping
removed links

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143068

Introduced by commit efe9c2b ("wifi: mac80211: isolate driver from
inactive links") in v6.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [745f5d04395dfc4c311f443c7c04ccb00c436984]
stable/6.1: [1a3abb2c0bd065a5dc81089fc4cdd95c32bf9df5]
stable/6.12: [46a0993af290fb4eb74f61a25e1bbbb617c56fae]
stable/6.18: [84b92e0533a6b97b3c734dd0b145a2074da8ac67]
stable/6.6: [1585483c195905c399b1c38f37583dc688c155d2]
stable/7.3: [4c3b4edb0c962b5823f9d4131af464602b2cf68c]

CVE-2026-143069: wifi: mac80211: fix use-after-free when MLO link
setup is rolled back

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143069

Introduced by commit d3e2439 ("wifi: mac80211: fix link manipulation")
in v6.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a155ef2ef79531c139244289c5b8f15c05d16a0e]
stable/6.12: [7319a48487c09f473a868d5df596b711352cc9a9]
stable/6.18: [8154b50e8d2c2e9ced72e9d0e250966aa143c3ef]
stable/6.6: [57f8594ba74c4ddb9cf0c120fa2c39691d045278]
stable/7.3: [e96cb97a9fd6a213be25b119993ab931751d1f60]

CVE-2026-143070: wifi: cfg80211: preserve mesh A-MSDU lengths when
adding mesh headers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143070

Introduced by commit 6e4c0d0 ("wifi: mac80211: add a workaround for
receiving non-standard mesh A-MSDU") in v6.3-rc1.
Introduced by commit fe4a6d2 ("wifi: mac80211: implement support for
yet another mesh A-MSDU format") in v6.4-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9083da9dd3223068237395432323b407012aec1f]
stable/6.12: [aaba219ce3cc04208ae473d9c3747e1355f434a7]
stable/6.18: [62d8467ef206afcad1d7fa09f9e4c302dbc15531]
stable/6.6: [226c82b4388bc407fbea14a6be89d97f4e05334e]
stable/7.3: [d9f3d27e6fc1c699cc2aa2f2e84e15d666fc8df2]

CVE-2026-143071: wifi: cfg80211: release rejected nontransmitted BSS reference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143071

Introduced by commit 0b78088 ("wifi: cfg80211: fix BSS refcounting
bugs") in v6.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [f3c45d5b741a7d7586e639c2f55d2557029f2e1a]
stable/6.1: [e9010964fa11efd4ae74aa0caa1de688a7730971]
stable/6.12: [4d3bd838a5c1ea4d62d0ad43af2eea56b9814dfd]
stable/6.18: [92270d2baaa6f9dac253c4ba0866103a99c7a683]
stable/6.6: [4187d3972ae02cbd6f6a6fa87512b116fb019e18]
stable/7.3: [342e2daafbdad3016e730ed1979c000a66138635]

CVE-2026-143072: wifi: nxpwifi: validate scan response TLV sizes
before indexed access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143072

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcc5bbaa6de61a0ccaa57228ca233b4390eca27e]
stable/7.3: [c532cf12ce975387c6b41f0d31a058afb105c6de]

CVE-2026-143073: wifi: mac80211_hwsim: ignore non-generic netlink releases

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143073

Introduced by commit 7882513 ("mac80211_hwsim driver support userspace
frame tx/rx") in v3.1-rc1.
Introduced by commit e9ed49b ("mac80211-hwsim: Add support for
HWSIM_ATTR_DESTROY_RADIO_ON_CLOSE") in v3.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [989f47c56e48d442d79497a25ed946d029c4dc53]
stable/6.1: [0a88dffb1772a26ad9afb3f3f0b6a6944917454e]
stable/6.12: [7f7f3513421070cf474a15b2716bc814f0267324]
stable/6.18: [30be25303ded0c165e8cfcc8c9b97e93fc694d25]
stable/6.6: [666a3c9e71105b763329b408f68f897dcca29c41]
stable/7.3: [cbe0b78863a4b5ddff9aeb441798ca24e0dfe693]

CVE-2026-143074: wifi: ath9k_htc: do not start ANI before the first
channel is set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143074

Introduced by commit a236254 ("ath9k_htc: Add ANI for AP mode") in v2.6.39-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dda63dd136ba2bc3b297079b190ac81a0aea40ae]
stable/6.1: [ba63a65a0949ab7b47d9727e8cf43967d15da65c]
stable/6.12: [65da0380563c7479b0901aafebbe49e300c9ce2e]
stable/6.18: [8d69583f2d5145f9bae4780b19a64b65aa6862bf]
stable/6.6: [1b454859729470e96d347e6a1c1cdb665a22be19]
stable/7.3: [5833c82f123bd35e117e00e52135fe3dfd63007c]

CVE-2026-143075: tracing/probes: Fix BTF bitfield parsing and
out-of-bounds buffer write

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143075

Introduced by commit c440adf ("tracing/probes: Support BTF based data
structure field access") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b6e9d6a11090ac34516c45f48663b37ac94a9b1]
stable/6.12: [1d88e56b15f73c3c46710aad90ea96b3444cb304]
stable/6.18: [29322464480f710d038a9663358e67188b9ceaf9]
stable/6.6: [fe45ff407eaeae04b4b3ad6b95f3cf4991ff03b4]
stable/7.3: [75376ee10548e0767984205fccd98eb1108b2bf9]

CVE-2026-143076: tracing/probes: Check enabled and busy state before
unlinking sibling probes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143076

Introduced by commit ca89bc0 ("tracing/kprobe: Add multi-probe per
event support") in v5.4-rc1.
Introduced by commit 41af3cf ("tracing/uprobe: Add multi-probe per
uprobe event support") in v5.4-rc1.
Introduced by commit 7491e2c ("tracing: Add a probe that attaches to
trace events") in v5.15-rc1.
Introduced by commit 334e551 ("tracing/probes: Add fprobe events for
tracing function entry and exit.") in v6.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f1d9b7a3fe99b4228acdbab3c744c29f7ffe86ef]
stable/6.1: [23351b103b63f4c95b695af39fe8d22d729d4524]
stable/6.12: [eb3b55618b4d5cb18233f299ca611af0f07eb12a]
stable/6.18: [276a69d4308410e26f79cbde242b31a736190c18]
stable/6.6: [121f62008f21e4c0a7b45b4eee68967ef376759d]
stable/7.3: [138c77234bc14f6edfb7a373f81ddfaf9941a739]

CVE-2026-143077: LoongArch: KVM: Clear device pointer in irqchip
destroy callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143077

Introduced by commit c532de5 ("LoongArch: KVM: Add IPI device
support") in v6.13-rc1.
Introduced by commit 2e8b9df ("LoongArch: KVM: Add EIOINTC device
support") in v6.13-rc1.
Introduced by commit e785dfa ("LoongArch: KVM: Add PCHPIC device
support") in v6.13-rc1.
Introduced by commit 229132c ("LoongArch: KVM: Add DMSINTC device
support") in v7.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a9ce1a00afb0402668877d37c04ffd0e53d48832]
stable/7.3: [31fd58c1a228369d78fdb0f69d667a67d5a73d67]

CVE-2026-143078: LoongArch: kexec_file: Fix elf_headers memory leak in
retry loop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143078

Introduced by commit 55d990f ("LoongArch: Add EFI binary support for
kexec_file") in v6.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [065dd1636abef6b9962fd5af82accac69850bbe8]
stable/6.18: [907305030bbb4b5ddcc814d6bd37f1e121a82c91]
stable/7.3: [fe2eb6d0b0d07c0d2202c336808805e7940c4a2b]

CVE-2026-143079: LoongArch: kexec_file: Fix a modified cmdline leak

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143079

Introduced by commit d162fee ("LoongArch: Add preparatory
infrastructure for kexec_file") in v6.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b7000844b374a1ab75f0cc561f1d4d321cd6eeb0]
stable/6.18: [9b8a81d9212dc933b9ff3d92f808952ed0c3ca3a]
stable/7.3: [7d648013e06e0d18c4005ab591c19fde7e5f61fd]

CVE-2026-143080: ksmbd: refuse reauthentication of an expired session
as another user

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143080

Introduced by commit a47634c ("ksmbd: expire SMB sessions when
Kerberos tickets expire") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [265709f9dc271693d1a261a62242db652fcc471d]
stable/7.3: [600269bdd8ba81e105b8306b79251e8b0a624dbd]

CVE-2026-143081: sctp: reset stored flag for each association

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143081

Introduced by commit 8a07eb0 ("sctp: Add ASCONF operation on the
single-homed host") in v3.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [173712d868eb20628ad82deb07f6829a68a9e064]
stable/6.1: [0a21be03fe626a645840bc5d192b0b712ec0d619]
stable/6.12: [727d2573c40af46b992dfb16c5363a68d0c5ca58]
stable/6.18: [a45e798741ca5dd9ba8e45513e387f905d8830ca]
stable/6.6: [7d659162a379c444b84d6c784831887b3f0bf0a5]
stable/7.3: [dc2e83f9cf217bad996ecff04e7d742af825e12f]

CVE-2026-143082: sctp: fix I-FORWARD-TSN handling of fragments on other streams

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143082

Introduced by commit 47b20a8 ("sctp: implement report_ftsn for
sctp_stream_interleave") in v4.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b9cfc6491a6e32e7315dc222992c7dbd5baa3e9]
stable/6.1: [5192ea1184b67f543838197b13806aaf65f03397]
stable/6.12: [b44c185d339b1aadc9b53ed5fd58dd8412e5138a]
stable/6.18: [369cff97fb5497267c7984e178434d68feb0e419]
stable/6.6: [346618f85a1bebf41b999a3e35005e59bea9c078]
stable/7.3: [19dd36cab64a42c0136097a66df579bc75e1030a]

CVE-2026-143083: sctp: avoid requeueing pending control chunks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143083

Introduced by commit 2e3216c ("sctp: Follow security requirement of
responding with 1 packet") in v2.6.27-rc1.
Introduced by commit 7b9438d ("sctp: add stream reconf timer") in v4.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [665b4149e91b781a71bce8637c3a4d7d64dba05f]
stable/6.1: [89359bdeb96159ba9c9905fb9f328b901f8205fc]
stable/6.12: [04ef15a837c2a0413de666012e78373363b5ae33]
stable/6.18: [23c1b71f7778e1972fae3b16362289c011455a54]
stable/6.6: [da77318f424214e17248dc23c760da23a54d409e]
stable/7.3: [c313c69888e056928ceda19bc8000363e4172334]

CVE-2026-143084: sctp: abort unordered partial delivery when its
message is skipped

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143084

Introduced by commit de60fe9 ("sctp: implement handle_ftsn for
sctp_stream_interleave") in v4.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [05852c8b70f2291a50bb3f740a66ce9caf9cb98d]
stable/6.1: [0e82d3553ed8b65a70dd46b88f534730330389ef]
stable/6.12: [2ff7fae5dbe9062373fe59581014d979506d564f]
stable/6.18: [4f1a96a51e1cb30711b9d55c8db22c38bbb60cb6]
stable/6.6: [d243004d133ec18f4b0168853c7dbd292c54eacb]
stable/7.3: [3a8d8da414b34b1bdfa470fe83ab3d0cbba63cca]

CVE-2026-143085: sched_ext: Fix stale pick when the donor changes
during dispatch

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143085

Introduced by commit 7b0888b ("sched_ext: Implement core-sched
support") in v6.12-rc1.
Introduced by commit c6fe97c ("sched: Allow enabling proxy exec with
sched_ext") in v7.4-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ce6fca02867911ba79bc3664219effe8c7be8f4]
stable/7.3: [b88438530ee3978b1d3f24576c4f508be2b30b82]

CVE-2026-143086: sched/core: Fix cpuset_mutex double unlock in
__sched_setscheduler()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143086

Introduced by commit 111cd11 ("sched/cpuset: Bring back cpuset_mutex")
in v6.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [f7141257dd67d4936f906a6cfd1d0007721f6898]
stable/6.1: [7733adb79b9c9cde83265d5ade19c4a056d8d3c2]
stable/6.12: [1a681de657bddffbd43d88a592525362404c6e3d]
stable/6.18: [a87f48135265857af4ae9423963c873292310064]
stable/6.6: [aa274607237a0ac9f9bc5af105edffc4c70d4ddc]
stable/7.3: [cc587b7f9a44b46ba2d531642fb7c3dae72ebfc0]

CVE-2026-143087: sched/uclamp: Reject clamp values above SCHED_CAPACITY_SCALE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143087

Introduced by commit 480a6ca ("sched/uclamp: Allow to reset a task
uclamp constraint value") in v5.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8127ec8458df29bd702db602473042ccb9e619b9]
stable/6.1: [f2bd3a4ab1ac197a68246cdd7eff8ff36dc9564a]
stable/6.12: [013876a21ca0e36a2b877d9d44639d9b2e16e22d]
stable/6.18: [b4fd3e2f7cd854e3afa969b2bd851458452e5075]
stable/6.6: [86eadff7a08005c85893cca6ecee9fcae85ccc4a]
stable/7.3: [a5cb23398072e259872414091b05be17aec7c7e6]

CVE-2026-143088: hwmon: (scmi) Check channel config allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143088

Introduced by commit b23688a ("hwmon: add support for sensors exported
via ARM SCMI") in v4.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2996d892d0150d059d39c683d95d6fd7a37630a]
stable/6.1: [d67bcd68035818a86c42ca4eae47b5c6ceb1bf1f]
stable/6.12: [d03ccfac51c1ede0ed24ecbe74569d2bc78ff679]
stable/6.18: [71a49058037c3e136975e2802211f3541452e5ad]
stable/6.6: [e0e961a0db82b1b0b8ab746a4e86d47fefa0c666]
stable/7.3: [8b9614c6a337cbf5345b64f231d1b43b768c3480]

CVE-2026-143089: xen/pvcalls: destroy the per-socket workqueue on release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143089

Introduced by commit 5db4d28 ("xen/pvcalls: implement connect
command") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6b3feb6bfa9ac384f7a3ec25c40b9b4d3da96d25]
stable/6.1: [c0886057b3e83d0a08684cfae3ced46df1ff3828]
stable/6.12: [7893591b58a2bd9f9a9be55beccf4a558c4d3b8f]
stable/6.18: [99e1b9ddd5eeb209995e59a99825231ec47b178a]
stable/6.6: [33603538ab706bb4a2ce25072a3d00b1fb0749fd]
stable/7.3: [2b8684f416fa89c6818100f66602b3548d826ab7]

CVE-2026-143090: xen/pvcalls: unwind pvcalls_new_active_socket() step by step

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143090

Introduced by commit 5db4d28 ("xen/pvcalls: implement connect
command") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [702ba3c80a8736898813a2c7484d695278aa114d]
stable/6.1: [4ef1d0ce9b1ef9d9cf7eb097bc147a765e277f04]
stable/6.12: [270cd152d1dea5356f8c9a1a7c633965600632b3]
stable/6.18: [c9890f71bd693c50cf66b51dccd2bcfd06ea7164]
stable/6.6: [9a325fc133f7f0e9915a5a012056410808579c56]
stable/7.3: [8b7e3d38d9d81e9bda8df64ec039cb582bb09dcf]

CVE-2026-143091: xen/privcmd: fix double free when an irqfd is shut down twice

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143091

Introduced by commit f8941e6 ("xen: privcmd: Add support for irqfd")
in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [72a900c666adb97df77b05cf8540c4117f9c83ba]
stable/6.12: [c8dbf2b184aa82558fdcc1d58d4d2834b7743323]
stable/6.18: [de87d311d5a3a5752949acb41962a86f31ce2ef0]
stable/6.6: [0f427cffd243e38f6b4e07d2ba9063349eeb0f56]
stable/7.3: [bec55c715b27e1eec4471968802c9d10ff6fef4e]

CVE-2026-143092: xen/gntdev: fix deadlock between map ioctl and mmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143092

Introduced by commit 45ca1af ("xen/gntdev: fix error handling in
ioctl") in v7.2-rc2.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [7620a997e4854c94eacebf0c2d453fbd78ccdb46]
stable/6.1: [467d07f0551a4b0a1ac7e172f019384d5a270eb2]
stable/6.12: [df42e7afdb02f2adea17a6e2732502481bda73f5]
stable/6.18: [59b664d7553390a0ca5b7d78cfdb89086eec4933]
stable/6.6: [37161cd769feb2ac3958c145a34b68960ec8324e]
stable/7.3: [7b73a22b4a3055f96877c609d253711de32e106a]

CVE-2026-143093: x86/mm: Ensure write visibility during LDT installation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143093

According to the .vulnerable file, this bug was introduced by commit
37868fe in v4.2-rc5.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0dc2a4dac3d04e9e4479aeb0b46172feab1cca0a]
stable/6.1: [8114979e12c3b2d1a4ff651b3f1bdb34083fbde2]
stable/6.12: [0d433d87c351e30a9db9a9a5eeb54bccd5db2bdd]
stable/6.18: [cafda8fc0f7e67b8a77659f47f9593a302b1a133]
stable/6.6: [3141a15a82fa075c7a055d5dcbda8e1e5d1303bc]
stable/7.3: [43b1ef94852545d2e68531336e84afceb71c8efe]

CVE-2026-143094: spi: tegra210-quad: Unmap DMA buffers on transfer timeout

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143094

Introduced by commit 921fc18 ("spi: tegra210-quad: Add support for
Tegra210 QSPI controller") in v5.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d04ad85dd8015713b0b2531b5b934fe67828d741]
stable/6.18: [84df83a7e7c464b9851884f272c3e8211aff9f6e]
stable/7.3: [59158d24959ed826cb573a9c9c3d554be8d14fe5]

CVE-2026-143095: spi: tegra210-quad: Track DMA mapping state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143095

Introduced by commit 921fc18 ("spi: tegra210-quad: Add support for
Tegra210 QSPI controller") in v5.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7b9e6f7bc13c0259b192d0a964e802d4ad53b8b8]
stable/6.1: [98d09572b4f5d2af2e77da6ee63ce9ed7ae8b374]
stable/6.12: [914e8a6085b99f72f21292150a16d7ee9b0c6d47]
stable/6.18: [2bc91a930076ba9b2f2382b785de309f39f854f6]
stable/6.6: [b150ecb2f3a677e343bc7adfb953bd2fdf15b3f3]
stable/7.3: [606e6c6c7ca324473dad56a9dbaa9326c3076214]

CVE-2026-143096: spi: axi-spi-engine: Start the program length at zero

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143096

Introduced by commit 69050f8 ("treewide: Replace kmalloc with
kmalloc_obj for non-scalar types") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a490521d74ac76e5eb3c9a69d928a4c76dd3f78]
stable/7.3: [20e028e01d62557de76c8da648ae52e0ad487c27]

CVE-2026-143097: tpm: flush timeout work outside buffer_mutex to avoid deadlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143097

Introduced by commit 9488585 ("tpm: add support for partial reads") in v5.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c22052a012698ce56d599d75b669d55778521c7c]
stable/6.1: [5ce69bee089e0bf5a03b35950b71757d393311cf]
stable/6.12: [8af5330ce2be6f9ddd1243ebe72f83d94c95c150]
stable/6.18: [d40fe462791411c471021a29385868446f29f6b3]
stable/6.6: [fe8b6c219766f905ffbda715cfde5b4fa8a281e1]
stable/7.3: [3a1797aa79023d44c7c7a4d8c62264e4f1cda215]

CVE-2026-143098: tpm: eventlog: check the payload size before reading tag events

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143098

Introduced by commit 55a82ab ("[PATCH] tpm: add bios measurement log")
in v2.6.20.16.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0a385f668ba77d29ae167c1668fd452418ebc9d6]
stable/6.1: [9c1a2b07015475e973e81d64b675f21322dc8404]
stable/6.12: [4511db5dc463c3d955e9c795ea67e8635177ed0f]
stable/6.18: [53958ee9043b05f9460b17f8a063cc70fe08be57]
stable/6.6: [17082dc79b1791e1159901242c2d7ee9a76087fe]
stable/7.3: [0bc5d911512abfe6e074d987e2644ce623049520]

CVE-2026-143099: SUNRPC: Fix TCP-with-TLS transport class identification

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143099

Introduced by commit 75eb6af ("SUNRPC: Add a TCP-with-TLS RPC
transport class") in v6.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0502c7e7f171a8c9c892bdef89e6aa6f44d7b2a3]
stable/6.12: [04f8aa3c25be1b7529d6f975f4fdf690b5cfdca1]
stable/6.18: [871e96ff9240099066411f61a0d573602ead5fca]
stable/6.6: [d08a60c7f3c3d259fdfdecd33af3355827d8790d]
stable/7.3: [789c8189e85791bc1fafbc9af07a9ad60da3c561]

CVE-2026-143100: software node: only let the owner release a managed node

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143100

Introduced by commit 151f6ff ("software node: Provide replacement for
device_add_properties()") in v5.12-rc1.
Introduced by commit 0f485f8 ("drm/xe/i2c: use
device_create_managed_software_node()") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f8623ce596492d2e96ca57eeec992938d3d79f00]
stable/6.1: [0fe0e69f7aaa027d3af9cf4db6136719e71bf50f]
stable/6.12: [372911fb48a3052dea969b6bef64211f31b86bc5]
stable/6.18: [8130bccfc026882ea2316c7cfe6249af5b3a514c]
stable/6.6: [19073ba3c801e659e7d8c671c484695d4ec8b75f]
stable/7.3: [d328ac6af117174643390728b8a285feeec9bf68]

CVE-2026-143101: arm64: suspend: Save GCS state over suspend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143101

Introduced by commit 5d8b172 ("arm64: Add Kconfig for Guarded Control
Stack (GCS)") in v6.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7ca488055c69eed71219546deb805811854aca35]
stable/6.18: [1d9808f3020313998e59a9ca67206a2aa1d53a2b]
stable/7.3: [818beee4ba566d6f28eba9889bc98385197dfc4c]

CVE-2026-143102: arm64: kexec_file: Do not use CMA for images with a
non-zero text_offset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143102

Introduced by commit 07d2490 ("kexec: enable CMA based contiguous
allocation") in v6.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [18f2d01bfce99a885511c451cba95234eea190bc]
stable/6.18: [c4480730dd2c0555b4bd4845a1d5c98c70ced9ad]
stable/7.3: [055b78143cb8d2cd4132dc7f8fd2563495b6f55e]

CVE-2026-143103: arm64: hugetlb: Prevent write fault livelocks on
stale TLB entries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143103

Introduced by commit cb1fa2e ("arm64, tlbflush: don't TLBI broadcast
if page reused in write fault") in v6.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3c47ec82540ce89a6fdfd5e0e6d79f35892adfa4]
stable/7.3: [c397b00947566278202a26983497acdf3d9416d2]

CVE-2026-143104: arm64/gcs: Ignore attempts to change GCS mode during
signal return

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143104

Introduced by commit 16f47bb ("arm64/signal: Expose GCS state in
signal frames") in v6.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d395db3dcd4c590d26a2f3d581d8d5b7ddbfa478]
stable/6.18: [ce87a9bc0bdd3153b1c810e6fd5a87b16bbb3ca4]
stable/7.3: [3f5d73515faad7bf01b66aaa7c79f633ac1aab78]

CVE-2026-143105: fs: don't strand I_METADATA_WRITEBACK inodes outside the LRU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143105

Introduced by commit c474bc5 ("fs: Provide way for filesystem to wait
for metadata writeback") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b4b26d110f32008134750f82c98e621f2e4758f]
stable/7.3: [37774263930a2965b7d50b70746b441dee2821c3]

CVE-2026-143106: fs/splice: clamp an over-reported write_iter result

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143106

Introduced by commit 8d02076 ("->splice_write() via ->write_iter()")
in v3.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2d956723e82cddae8ff8e9da99a666217b02065f]
stable/6.1: [374cbd893baa318cbc5840496f68c53ba8ad1cf6]
stable/6.12: [4e410d2bd373d13d11d1827156f7b8ba9a246953]
stable/6.18: [e8a2c6fe88a825fef0ea6ac501309de90adef02f]
stable/6.6: [398dde24ef298e10226ad189c05c776967f76c6c]
stable/7.3: [730fb5d6fcd6062c3264cc782e5efd05688a91e6]

CVE-2026-143107: fs/proc: fix the write length returned by
proc_sys_call_handler()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143107

Introduced by commit 4e63acd ("bpf: Introduce
bpf_sysctl_{get,set}_new_value helpers") in v5.2-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fbdc020ee1b82079102e493aaa7200de5f497a38]
stable/6.1: [7e16a98064ab3fea328f60d6c3b5f5eed5dcf621]
stable/6.12: [d53648ba26a19a7b9941baeaf29e3ce5eccda467]
stable/6.18: [ff5b00fdf78b7bd95b651beb9ea704a0be8d5be7]
stable/6.6: [5e60eb6fbb1b7a297b3b1d6eb4fcc167a7910cd4]
stable/7.3: [c8384cc688e7c22ad955369dad56e98503b93f82]

CVE-2026-143108: fs/adfs: bound directory entry name length in
adfs_fplus_getnext()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143108

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ebf5025b0d989f95542fc9da899b7de2fec499f2]
stable/6.1: [e1fc78cb719dbb6fbd91c1bfa1322cd09e85224d]
stable/6.12: [86c9518ed8a21ca17c55e25dbd5ade6eb842517b]
stable/6.18: [d41c3c8f10b456aa3d75ea3107ce13f8b58f4598]
stable/6.6: [42e9d3fa500a1ee197ddb7041c859a4a188df676]
stable/7.3: [f8944a8761d291728e318358d13ac6c41078da51]

CVE-2026-143109: dcache: let umount find a disconnected ex-mountpoint

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143109

Introduced by commit 4edbe13 ("make struct mountpoint bear the dentry
reference to mountpoint, not struct mount") in v5.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [32e564e222b7ca3811b2acee404b73fcaf43f312]
stable/7.3: [427aa48d8c74d14846787fbf95141b3ab0d8b333]

CVE-2026-143110: dcache: wait for a racing eviction of a secondary root

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143110

Introduced by commit 78db939 ("dcache: keep shrink_dcache_for_umount()
making progress on busy roots") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [649918e04e0ead9bfc861aacdd2e5b39b5bdf869]
stable/7.3: [47f4eabefeea071d628969a072265dd4c9b55f73]

CVE-2026-143111: dcache: let d_invalidate() wait for a d_set_mounted() in flight

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143111

Introduced by commit 5e317d2 ("d_set_mounted(): we don't need to bump
seqcount component of rename_lock") in v6.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [20a6a9ec19e522ae85f87337886b3fb47efce5f3]
stable/6.18: [fcece836e3ff8e100db9f11bede3564422ca89df]
stable/7.3: [86a1ac57fa7fc93c229fe060dd42947631f9c82c]

CVE-2026-143112: crypto: essiv - fix use-after-free in AEAD path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143112

Introduced by commit be1eb7f ("crypto: essiv - create wrapper template
for ESSIV generation") in v5.4-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e9ce64dce975a14700e835003847415e29918474]
stable/6.1: [0cf56dd64f13d6ba1fc08bb3d9656e3cc5a246c7]
stable/6.12: [e46fad652d07a9dda4efda43b5be1344f8ef5bd9]
stable/6.18: [052a1969e83f7fbf263126a8939fc4ea48c1d835]
stable/6.6: [5eb609e808c09d1832b63dc22844ea9f2bd88883]
stable/7.3: [ef857caf7f0ec6380d927b37a1b5378d0ac01e29]

CVE-2026-143113: crypto: caam - reject overlong RSA CRT parameters

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143113

Introduced by commit 4a651b1 ("crypto: caam - add support for RSA key
form 3") in v4.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [828c3b265b6df877dced3dde56ea41daa2e6181e]
stable/6.1: [e37e77c1bbd7ef2d0d5bf05cc327a919a8f9c9bc]
stable/6.12: [433f6e7377f62a16287a2720a76e70f56b31b5ba]
stable/6.18: [c1bb0e19f4a96d26f3bc5033defd4934ef5c4521]
stable/6.6: [838e018db8fa9d3d62e852b061d4f4e8aeb9b8d8]
stable/7.3: [49915365ba3f6bb99f79bf81052166ea3b1e1cf6]

CVE-2026-143114: cgroup: arm the notify timer only while the file exists

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143114

Introduced by commit 4616120 ("cgroup: add lockless fast-path checks
to cgroup_file_notify()") in v7.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fffbdad76a57eed26cff1be19f4cbb407f0b6e7c]
stable/7.3: [e3a9c67da7ba491c8fa238aeffdb65becf846245]

CVE-2026-143115: cgroup/freezer: Fix exiting tasks left frozen forever
after rmdir

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143115

Introduced by commit 93618ed ("cgroup: Defer css percpu_ref kill on
rmdir until cgroup is depopulated") in v7.1-rc3.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e1aed52b68a361f6fc047b24a37d9ec4d928a158]
stable/7.3: [e045192f11a3e16624a61caefe1fc947084b5705]

CVE-2026-143116: cgroup/freezer: walk exiting tasks in the v1 freezer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143116

Introduced by commit a72f73c ("cgroup: Don't expose dead tasks in
cgroup") in v7.0-rc4.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ab6980c70076db5f8c0c66a5fac06472b254333]
stable/7.3: [d419862267975e376e43e158078c18729a389d66]

CVE-2026-143117: cgroup/cpuset: Don't revive invalid partition without
active CPU on hotplug

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143117

Introduced by commit 0c7f293 ("cgroup/cpuset: Add
cpuset.cpus.exclusive.effective for v2") in v6.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [acec9637e03ca54bd3c3a0c1a6ad5c6dfa07c0df]
stable/6.12: [7b24edc4296a0e0d26405b1bdafeb0ed8c566d2f]
stable/6.18: [ddca901b47d020e8cfa0029c841708d3ad8ebaab]
stable/7.3: [d51357affc3cfd485c14eb7f03cbe68366a51226]

CVE-2026-143118: Bluetooth: L2CAP: Keep recvmsg from resuming a closed channel

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143118

Introduced by commit 61aa4f5 ("Bluetooth: Use the transmit state
machine for busy state changes") in v3.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1f2ac56137c51be0601e18a163d817e02a15913f]
stable/6.1: [8c302db00da9fe315d64b0c4a21a79870284351b]
stable/6.12: [a9711cd9090b88b0309b825a7e1a8a414b1f841d]
stable/6.18: [87cc3e632eb9665d5257e9c9fbf2327639d8908d]
stable/6.6: [5778b8493082321b841da968c190274559dfb2fe]
stable/7.3: [08f9605b6b896be80bba555d32df54786c80d44d]

CVE-2026-143119: Bluetooth: hci_qca: fix use-after-free in ibs debugfs files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143119

Introduced by commit 0ff252c ("Bluetooth: hciuart: Add support QCA
chipset for UART") in v4.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eeca795cec6d9c6c193c2c1bd0cb26cde44f9fc3]
stable/6.1: [01ddcfd5c2c7f908ecca928833a447e70d816290]
stable/6.12: [f92211872631d6f8e6f0e58b895e2c907a30fc00]
stable/6.18: [9eff086093ba39e8060af8eafe5090985c3c6ce4]
stable/6.6: [d32f5e105d20e78c701612bccc0493efc8e0e281]
stable/7.3: [a545b76352dc02c3d3b85b3567f9bfd3abbca65a]

CVE-2026-143120: Bluetooth: btusb: fix use-after-free in force_poll_sync

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143120

Introduced by commit 800fe5e ("Bluetooth: btusb: Add support for
queuing during polling interval") in v5.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [868c886f45f7c10dc888b94c6993352702a84d04]
stable/6.1: [deaa16f3b6db34cf1931551208179a18eef98194]
stable/6.12: [974740ac60b974392f48f398eeed6f7f19d076e1]
stable/6.18: [11bcf4a54781de55b259fa7c5fe144033db9544a]
stable/6.6: [b44eb56e89b3576164cb7e30d59c24f9bf846cbb]
stable/7.3: [1c8374b58ecb1482b39b7ad05bc142a9ab9f80b6]

CVE-2026-143121: power: sequencing: pcie-m2: fix use-after-free in
pwrseq_pcie_m2_vregs_enable()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143121

Introduced by commit 3f736ae ("power: sequencing: pcie-m2: Create
serdev device for WCN7850 bluetooth") in v7.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd5f26ed96604b18e4235052525abe6b4ba505d6]
stable/7.3: [965765f5a9af841904e89f62e706ef5fc1eaa146]

CVE-2026-143122: perf/core: Do not resurrect cpuctx->cgrp after last
cgroup event exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143122

Introduced by commit e19cd0b ("perf/core: Always set cpuctx cgrp when
enable cgroup event") in v5.18-rc2.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [59f1398140869432c7171b9a2a279ca315467c4e]
stable/6.1: [d6a9d6ca1343249f1155b54992c4d695ecb90c69]
stable/6.12: [b06c73f3d18edbf3ca40fbbadc8740757465ee5c]
stable/6.18: [1c7567304c778e347c16a819cec83250118ebf17]
stable/6.6: [5a910978e9939f6eac8b792a2a4ea861e8087d0c]
stable/7.3: [84ef23287df05f2086af7a21eb6a6d44a095f119]

CVE-2026-143123: openvswitch: advance by the real header length in
get_ipv6_ext_hdrs()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143123

Introduced by commit 28a3f06 ("net: openvswitch: IPv6: Add IPv6
extension header support") in v5.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dbce972650ed6348e3d3856e49308aa5603e02a7]
stable/6.1: [afa339ecf94010f20eb2828a2e8037b70e9d5698]
stable/6.12: [dc87d875e6e91c9d45d8de99c8540a2c448f5fd6]
stable/6.18: [60694e0f8940ae0213a53074f7a3d8def55badc0]
stable/6.6: [ca43fcd2cb82ca230cb74953bf8431cdf95fb8c0]
stable/7.3: [f450bd834aa073debedc15bdc6505d935ae2a3c1]

CVE-2026-143124: ntfs: open the index allocation before reading or
writing an index block

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143124

Introduced by commit 0a8ac0c ("ntfs: update directory operations") in v7.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bada7bbb11aaa6feba8904cf38ff833453f5b5d9]
stable/7.3: [786519919170e10f54b3e8b0fca3c60b88fc4f4d]

CVE-2026-143125: ntfs: do not read an index block outside $INDEX_ALLOCATION

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143125

Introduced by commit d9e00c4 ("ntfs: serialize resident iomap reads
with mrec_lock") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0ea30dd6eeabc09235d5c2cdb98ca4e0d593963f]
stable/7.3: [6186ed82a82036a592b2f4415ed9d6445cfbbca1]

CVE-2026-143126: ntfs: check the file name against the key length of
an index entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143126

Introduced by commit 0a8ac0c ("ntfs: update directory operations") in v7.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e7143476219eac7cab7bdd341db68dab1649737]
stable/7.3: [6077c2da2f77b98fd55aa43f3510088fddaf9638]

CVE-2026-143127: NFSv4: Prevent indefinite waits for out-of-order OPEN stateids

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143127

Introduced by commit c9399f2 ("NFSv4: Fix OPEN / CLOSE race") in v4.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [151d95a1e696979a7d54b23c96338754be2fcc1f]
stable/6.1: [fa2432b63c404ba253d0acc899942735e6a701bc]
stable/6.12: [9a57195a80fd822470fecfa3d005fa0f08b5a79b]
stable/6.18: [fa5f4113912baf113fc851e005d25506fbed1961]
stable/6.6: [1c664fb50bd6a2984ff8f83974d61076b17e68d0]
stable/7.3: [1188e813f397866ebf557bf55ef9cfddd2025317]

CVE-2026-143128: net: wait for in-flight device unregistrations before
netns dismantle

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143128

Introduced by commit 8a4fc54 ("net: get rid of
rtnl_lock_unregistering()") in v5.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c164a431a646983275d0076ff5b0e4c326fbc10b]
stable/6.1: [642fa8c5433ad710772ef08f9626c3fc132f70c6]
stable/6.12: [8ba9d94e48fdd4951645e806af24d75ba9a7de7d]
stable/6.18: [65ed9badfcd9a01c7ed06bd750ee4635ecb70210]
stable/6.6: [1565386a900742aa52842c91d1df7f4de08db837]
stable/7.3: [a9535834de431aa37bb7fdc436ec570562226da5]

CVE-2026-143129: net/sched: act_ife: require a full Ethernet header on egress

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143129

Introduced by commit 295a6e0 ("net/sched: act_ife: Change to use ife
module") in v4.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [11dbce09083473249c3843ff31bf8d8fa01bdeef]
stable/6.1: [01251fd0f1cd7cd26035312935b17f814d64f0a7]
stable/6.12: [7d44d80e7b89a8ab083156036163cb7c340ea934]
stable/6.18: [a88dae565a7adfb8b3d5cfb31523c8fddbb503cc]
stable/6.6: [ad19153d3d29801bd9e1ab7f8923e1d25aafb7f5]
stable/7.3: [280ef33ca775a4507adf3fd120956e51b30ed585]

CVE-2026-143130: net/sched: act_ife: encode configured zero metadata values

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143130

Introduced by commit ef6980b ("introduce IFE action") in v4.6-rc1.
Introduced by commit 6a5d58b ("net sched ife action: add 16 bit
helpers") in v4.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d02c07c738bf5c4b9a7d7ef498fbf465c446853]
stable/6.1: [33eb6f180ceb8a6cc94c841b02a8e536f6f135ca]
stable/6.12: [289268b8ac0fc8b7a443b0a69c109533761de286]
stable/6.18: [b0f2e314b55d84c2f775843bcc3e625e6c5ba1bc]
stable/6.6: [5495aa5d807d1d893d028fcb79f82381880f7aba]
stable/7.3: [fbecb50e6e7ada17bf3896c541b36054e7e5302f]

CVE-2026-143131: net/sched: sch_teql: reject qdiscs from another
network namespace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143131

Introduced by commit 7316ae8 ("net_sched: make traffic control network
namespace aware") in v2.6.35-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ae84bdd736f8fab30180159996e1d193f8029ff]
stable/6.1: [fa03fec535f8634d11b480207e7aa7ef77212e77]
stable/6.12: [7e012cb327f654ab606e8db0c83bf5d3d4943d35]
stable/6.18: [c60b4e6002f08456a975e2c7c32bf2d6f484da56]
stable/6.6: [ca46887135ae9d551500f079eb430185a6c0e6b9]
stable/7.3: [fda4263f036ec4c4672e17d407a3070d95481dad]

CVE-2026-143132: netfs: don't hang a read whose retry is abandoned

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143132

Introduced by commit e2d46f2 ("netfs: Change the read result collector
to only use one work item") in v6.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1bb754ab9e775b0fbb2743d3df425c25a561114]
stable/6.18: [98fe784a273bf2ae56522b73588deadace2d92af]
stable/7.3: [cf8b4ac1598dc8d598d41193086ecc398402de9f]

CVE-2026-143133: netfs: preserve prepare_write errno on reissue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143133

Introduced by commit 82e8885 ("netfs: when subreq is marked for retry,
do not check if it faced an error") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [62869ecb3aeca670b86058387e7533a33524b95b]
stable/6.18: [9d5134f0bc665c99871884bda4c33aaa834d8f3a]
stable/7.3: [8727bed8bec46a1f41f6e4f8cbd2410ec8d2bf29]

CVE-2026-143134: netfilter: xt_recent: do not call remove_proc_entry()
under recent_lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143134

Introduced by commit 665e205 ("netfilter: xt_recent: fix namespace
destroy path") in v3.8-rc3.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [17c2e41736b62cfe444c64d67860b1fbc1e886ac]
stable/6.1: [79c51c6e91677a7fa99f9c5a1278f5c7534cfd59]
stable/6.12: [c76b5331ff0e4cf7e7fd174d705ae6b70d03daa8]
stable/6.18: [520977f1606b8de1d62ed0cf13e5195d13864b3e]
stable/6.6: [543a0b02db3d9a1387aeb348bd3e6c8a374fa824]
stable/7.3: [de330c35537af8c94398c0b2a0e835fc7b628eb8]

CVE-2026-143135: netfilter: nf_dup: preserve guard across NFQUEUE reinjection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143135

Introduced by commit cd58bcd ("netfilter: xt_TEE: have cloned packet
travel through Xtables too") in v2.6.35-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82052e5b5ec36504fe1b9c3c28a711a78fcacf37]
stable/6.1: [c7f4b2a73a29e5e5a76b6179c865cbd56b067feb]
stable/6.12: [ce171e301eb0af403e886b2dbb61f82810483345]
stable/6.18: [8af58634154e537b4cbeb82d56de0e9ff1d588ec]
stable/6.6: [f623a73781878c77b38db65ebd5bc7f529f66c59]
stable/7.3: [098c1cacf677a8c459b18cd6a137f99086617a09]

CVE-2026-143136: net: gro: invalidate frag0 after a pull

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143136

Introduced by commit bd56a29 ("net: gro: change
skb_gro_network_header()") in v6.9-rc1.
Introduced by commit 9fd1ff5 ("udp: Support UDP fraglist GRO/GSO.") in v5.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [98d949a15ff9d3fffaa6983223178374aab92db6]
stable/6.12: [b7cbb656d61eef9d302ff45b62ad49560a75085b]
stable/6.18: [cb5c7e185101448d0551890da3a3fde53bf3eb13]
stable/7.3: [e5da3b8cec34860146bf7049b9475a70d77457a4]

CVE-2026-143137: net: gro: do not undo remote checksum offload on merged packets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143137

Introduced by commit 26c4f7d ("net: Fix remcsum in GRO path to not
change packet") in v4.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c817ec1b06875b98460fbd19591be541bc3fa924]
stable/6.1: [33124110b4a2d0f65be51f3d93dcbb4e938b8d87]
stable/6.12: [c70723e4dafc4785a8874caec6acf4dbbd9650ca]
stable/6.18: [63bf164976eaa5d1fd5a54ce2e593c18151812a4]
stable/6.6: [b8e6893726d7aca1719524c6047a12cd318c2a61]
stable/7.3: [a309b402093c3b63a85412242651b1db6c3c67de]

CVE-2026-143138: net: gro: avoid parsing headers from shared fragments

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143138

Introduced by commit dff0b01 ("net: gro: parse ipv6 ext headers
without frag0 invalidation") in v6.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [44818c9a826d766dc0e21179dc76f229334f1dda]
stable/6.12: [60684312f40bc9ccbd442b27694895cccf7312d6]
stable/6.18: [6e5f08e089b690f1420b57daf03c7508b47a5a8d]
stable/7.3: [5e2e65e1fb673bb8106bfbf0c87d89598e16ab1d]

CVE-2026-143139: hv_sock: Report no unread data before a channel is available

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143139

Introduced by commit f7c7226 ("vsock: Add support for SIOCINQ ioctl")
in v6.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [71b06766b7c49ed5f489b8bd104f82ff164d67a3]
stable/6.18: [664e92a740fc61d651afe34c2e23552171c4f326]
stable/7.3: [71f395aa263fb30e92bb252eed50e1c8622d6586]

CVE-2026-143140: hv_netvsc: Stop PPI parsing on invalid metadata

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143140

Introduced by commit 4414418 ("hv_netvsc: Add validation for untrusted
Hyper-V values") in v5.9-rc7.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19a227903e65c7a9c179156485660a4e017575fe]
stable/6.1: [eed2c74e527e503215de890d063c58dda7b8e4f5]
stable/6.12: [8818f1e11580967bc558621ea22289a607a61d9e]
stable/6.18: [a1f6aa3db56711b897532eb15aa7b0c82787a590]
stable/6.6: [2e422d149ff23e34b44c4fc5b9462b6a104de1f2]
stable/7.3: [49d81d2d22eac1856c99be36378008618978c625]

CVE-2026-143141: gtp: free the skb after handling an echo response

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143141

Introduced by commit d33bd75 ("gtp: Implement GTP echo request") in v5.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f17b293d155f377e4cff582b8113991d2ad346d6]
stable/6.1: [0dad7e8ce5746596fb06e680d1e53573e7e46560]
stable/6.12: [b4674692b3affeb91975f171cc1373d4f19d590d]
stable/6.18: [d9f6e5e6a41fcdd984db5564743db0ca9328780c]
stable/6.6: [a542079dd5d4329a7e3aaf03498d2e10fbf58ac1]
stable/7.3: [2f3f3fd9e922b84a8801c39b1597a2a6986b9ef5]

CVE-2026-143142: ipvs: fix protocol data lifetime during namespace teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143142

Introduced by commit 9330419 ("IPVS: netns, use ip_vs_proto_data as
param.") in v2.6.39-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [832aa3e89e806bb2667fe4e656b705f4088b3c9d]
stable/6.1: [e7c6ce39717194db038746a68151d65ae6403684]
stable/6.12: [0e0ea09b4bb74f472fea3ab9c0ccb696729d9f39]
stable/6.18: [adcdf2952ba52e6c3b68dec270a78096a6cedc15]
stable/6.6: [740da20112a1b2d30c7c95451a9c6fa71aaa1a5e]
stable/7.3: [3d8230282abfadd000f919c1f6ab7ab9208b1577]

CVE-2026-143143: ipvs: Defer application parent freeing until after RCU readers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143143

Introduced by commit 363c97d ("ipvs: convert app locks") in v3.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e0808008e44d736e57a897a51d14fa995099010]
stable/6.1: [7585b45910c91968f4a4e54eac4daf9708dbb37d]
stable/6.12: [3c1283ffdbe1260a9b38434f665240e6c3dfcd88]
stable/6.18: [2d9837560e0eba4601a96751e8e3908ef0e17d83]
stable/6.6: [cc07e307ede648b7ca792b4f8e878e5a408461e0]
stable/7.3: [570ffcdb76a134f5f977ccf9f12a5db04f99fb32]

CVE-2026-143144: ipv6: reject routes without an inet6_dev

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143144

Introduced by commit 5b98324 ("ipv6: Allow routes to use nexthop
objects") in v5.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [08a1eb7a634f665718ebe74e0960e242f597135e]
stable/6.1: [ebcda48ec8292112b3d40ca545bd1659b0c6f392]
stable/6.12: [255bc679c64659764f9e67d04c82379d0fe8722f]
stable/6.18: [d0a692fce5408596ded6a4f40ce13844df72c62f]
stable/6.6: [9786acefdf74ae5f2a4ea06fc2086a24dcaf5aa3]
stable/7.3: [0f296ae8f4d69638b694ff69de1c868ce87942ac]

CVE-2026-143145: ipv6: fix cached route reuse for control messages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143145

Introduced by commit c6af0c2 ("ip: support SO_MARK cmsg") in v5.4-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f778e80b3daf5033fb996f45c2b5d0ce1e82c0a7]
stable/6.1: [b32ec719c4835b552c130d4ac3a2871e6a82e8e0]
stable/6.12: [d626c4ed3a39f57b51b1f8767799fff2975e28f1]
stable/6.18: [c3e7d0e8dfecf4c23ae2dc7832229c224fd08855]
stable/6.6: [1af25db693f0550e6460aa5ce395c1416bcc0597]
stable/7.3: [5eeb982f3e377477067ca087b12b24b6c77b129f]

CVE-2026-143146: ipv4: fib_trie: prevent speculative out-of-bounds child access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143146

Introduced by commit 9f9e636 ("fib_trie: Optimize fib_table_lookup to
avoid wasting time on loops/variables") in v4.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd3d73286662950656f54616d0b3fea29e2dc99a]
stable/6.1: [2fa24b8adb0543e5e17296a78ba967123ca22bf5]
stable/6.12: [83f0f87588afb9bf7ef92b8bc7d37131639d0c74]
stable/6.18: [142723bd3ac8c757a9564c42615433c7e76c6616]
stable/6.6: [59afafb6c86e68317e4693aeefd56804f5878e46]
stable/7.3: [056d0beca16b93a54f533f51bfd3190652e3d7a1]

CVE-2026-143147: ipv4: keep XFRM headers out of corked skb lengths

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143147

Introduced by commit 353e5c9 ("ipv4: Fix IPsec slowpath fragmentation
problem") in v3.0-rc6.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f47fce51a98d3d9f439c16861d519a7b833a176]
stable/6.1: [61d47b503e809f64ecdbe84e0dc24580ddd91344]
stable/6.12: [e56242c11080c2ba1f233b14c36ab3d76d6fff72]
stable/6.18: [9b9e9bf016ca6dd7552e5ed3169fedf40fcbe1a0]
stable/6.6: [1622d2f8a20edc9faebb1f6d070cb200dcbbbb10]
stable/7.3: [abe22654487724fe96bfaeacc502884d981adb06]

CVE-2026-143148: mptcp: reject DATA_ACKs against a reversed send interval

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143148

Introduced by commit 7439d68 ("mptcp: avoid a few atomic ops in the rx
path") in v5.11-rc1.
Introduced by commit 3f83d8a ("mptcp: fix more tx path fields
initialization") in v6.8-rc5.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [d75e5cd72995ec2fa77ec77a593cea28e2490ff1]
stable/6.1: [dc68194d12b6e1172cba91d94752b0fbca46b42c]
stable/6.12: [f0807a007264d349e3c16d1cbb6c78b471434430]
stable/6.18: [708599d7070f8274f36a6eabe16ce379413a552c]
stable/6.6: [bf0a807623a3c528cf3d22fead116873c53b8ebf]
stable/7.3: [21417a6a763bb2effde3fb319a11ef22253d8214]

CVE-2026-143149: seg6: validate state in netfilter continuations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143149

Introduced by commit 7a3f5b0 ("netfilter: add netfilter hooks to SRv6
data plane") in v5.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [549484dd3e80a721d51bd695f22a800d2e05bea1]
stable/6.1: [a78edc18fd2d5f5f80e3435f7f1565410caf2b23]
stable/6.12: [83c2bd5a40aa3770d06ef61070e1b6d9cf5669e1]
stable/6.18: [509fce20f6a5e880fe576eaf23f4a49075d72dc9]
stable/6.6: [76df1294df147318faae86bcabd8cecfb858b877]
stable/7.3: [8a85a717144087ecac0407b8459a78967e7ed4ea]

CVE-2026-143150: tcp: fix request_sock use-after-free during Fast Open accept()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143150

Introduced by commit e3d95ad ("inet: avoid fastopen lock for regular
accept()") in v4.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [62754aad50d0b30938bd8ce30b43474ce502a2af]
stable/6.12: [f9b04b09fdbf522455b6a75c2ee927266a9459d9]
stable/6.18: [b6410a98a09e1d910000dfb045920e94f782443d]
stable/7.3: [8a8043bb3b7093f92e776a8125be7bd4ad0214d4]

CVE-2026-143151: tcp: fix authentication bypass via unsupported TCP auth options

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143151

Introduced by commit 0a3a809 ("net/tcp: Verify inbound TCP-AO signed
segments") in v6.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7cc235fb1251fec1183e3158c60d2e504c2a8e8b]
stable/6.12: [dd74ade551508a19f3c3ab5e92beded5f97e9510]
stable/6.18: [61002aa895d50414adfb835db81827fb00275679]
stable/7.3: [9761df82ee9e68fd5cbe3bab578476992939353a]

CVE-2026-143152: tcp: do not coalesce segments after FIN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143152

Introduced by commit e93a043 ("tcp: allow segment with FIN in
tcp_try_coalesce()") in v3.18-rc1.
Introduced by commit 4f693b5 ("tcp: implement coalescing on backlog
queue") in v5.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1c46780dec48893b8c25fd5e33a3127e8dc39dd4]
stable/6.1: [b56599dde0a51288d2d06b614493b38326062320]
stable/6.12: [9d3b50c1ae0837d657de694d8a899d9ef77794de]
stable/6.18: [0fad9b99568afaf017a545302abca2b4b36b319b]
stable/6.6: [897fc9de565494ee25f0c5e780885fe1bafb6c01]
stable/7.3: [c9484616ef9b00343bb880b1f11100822b877b3e]

CVE-2026-143153: tcp: free saved_syn after an RCU grace period

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143153

Introduced by commit 0813a84 ("bpf: tcp: Allow bpf prog to write and
parse TCP header option") in v5.10-rc1.
Introduced by commit c905dee ("tcp: Migrate TCP_NEW_SYN_RECV requests
at retransmitting SYN+ACKs.") in v5.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2b9fd1a0abf0c1c7200be7a33cfeeca1c68089b6]
stable/6.1: [44ddd6fc22b1ca583ef61ff6898346e70d38fe98]
stable/6.12: [b43d203f163fd4484464375264d3a5c3fcfeddec]
stable/6.18: [da47802157c91e063851ea17fe9ac97d5e3576ef]
stable/6.6: [5a4216fff1813027840814ec44749e04e997a1e3]
stable/7.3: [d5e87d39681a48250e40fcd24e780a981a32adbc]

CVE-2026-143154: tls: only install push_pending_record for a TX context

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143154

Introduced by commit e8f6979 ("net/tls: Add generic NIC offload
infrastructure") in v4.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c47e766c5307c06a78304582b2b5b5ab01ee1358]
stable/6.1: [aa0c9944146cc28447967ef8d6264d8995635212]
stable/6.12: [ef01c2770c81966221753a6c1c8b70b9efd80486]
stable/6.18: [2325edb8908f06b956acb8e45869ff465f9819ad]
stable/6.6: [f97ded97a8cd99a1369406866b2428cb8fb91683]
stable/7.3: [18f4e9564c974f71fd542110accead449452e746]

CVE-2026-143155: vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143155

Introduced by commit bd50c5d ("vsock/virtio: add support for device
suspend/resume") in v5.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a24ba1694f14299fbde3fa107e5d56629f2f8b6]
stable/6.1: [83ce2d0eeccb33123b65ee31d41f54348d4dd300]
stable/6.12: [d2d266c25e302678417d87e06d4dccb9b7694d68]
stable/6.18: [4e37ef5254588f0263e980da944da106c178a969]
stable/6.6: [32c750f003d2cdb936ea225e8c66485b20614fd7]
stable/7.3: [6c0f02fb47cc5c6471d99623f625e3fa146b07ad]

CVE-2026-143156: xprtrdma: serialize unmap_sync with xprt_disconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143156

Introduced by commit e28ce90 ("xprtrdma: kmalloc rpcrdma_ep separate
from rpcrdma_xprt") in v5.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1fa415883c37b02ff17acdd7977ed591d3d389ee]
stable/6.1: [3476b373b8e1dc490fec5572095c94b72fc09df7]
stable/6.12: [95ad4843183d7565a7bc949e129df98b6148e6fc]
stable/6.18: [84bef2015e4d77e93eb4f66cde55198f93199024]
stable/6.6: [78ad20cba52bd47ecc00873680f0cfcf45e77f5c]
stable/7.3: [e18dac856ce469655ad93fb40a08b6bd8230eb25]

CVE-2026-143157: net: netns: fix INT_MAX nsid cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143157

Introduced by commit 7acee67 ("netns: optimize netns cleaning by
batching unhash_nsid calls") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dd6f1e7582f0f7f12c2d620cf50446aa987d7327]
stable/7.3: [25de7edc0c032bc0b8fc9a6061e4092c2140a20f]

CVE-2026-143158: net: bridge: use one headroom snapshot for ND replies

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143158

Introduced by commit ed842fa ("bridge: suppress nd pkts on
BR_NEIGH_SUPPRESS ports") in v4.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e573df093ef849bb7c763aed591cb6556b110671]
stable/6.1: [859cbf7c4b85ce279dd53afdadc5c694a852cdfc]
stable/6.12: [5f4417f795aacf62c04418ca4622edc8c2b91ca0]
stable/6.18: [b90dae083ffe9795893008ef071154a5fdec0a2d]
stable/6.6: [a7c23c1b9575fa9beb538f56159267c4aa545f63]
stable/7.3: [17a2022d2d1425ef4d6620bcff0acbad2a7522f2]

CVE-2026-143159: net/smc: fix link group ownership in handshake abort

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143159

Introduced by commit 2a0674f ("net/smc: improve abnormal termination
of link groups") in v5.5-rc1.
Introduced by commit f9aab6f ("net/smc: immediate freeing in
smc_lgr_cleanup_early()") in v5.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e227b511582828c5a6513f70fc6a71211e5efbf0]
stable/6.12: [7f599ef564ae910a4f785a8dfff501debca9fa45]
stable/6.18: [420319c0f4236686cc5e1541636f03535d18146d]
stable/6.6: [f43d40cc56659cb6c296ac3be3d175e1c07f4288]
stable/7.3: [1e1ccba5ecef761de3138d485563b06f57b32011]

CVE-2026-143160: net/smc: fix lgr/lnk lifetime vs diag reader race

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143160

Introduced by commit f16a7dd ("smc: netlink interface for SMC
sockets") in v4.11-rc1.
Introduced by commit 2a0674f ("net/smc: improve abnormal termination
of link groups") in v5.5-rc1.
Introduced by commit 46c28db ("net/smc: no socket state changes in
tasklet context") in v4.12-rc1.
Introduced by commit 9dbe086 ("net/smc: fix invalid link access in
dumping SMC-R connections") in v6.7.
Introduced by commit ae2be35 ("net/smc: {at|de}tach sndbuf to peer DMB
if supported") in v6.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [d7900fa51642fbc2a5a03354238e71050a7d391d]
stable/6.12: [16d19661c3dc49c70d9941e29ee267328d2dbd27]
stable/6.18: [f57659ad6fe30d130cb27a09e61f3ac9c80c99a4]
stable/6.6: [cf6ad65412481d5c418f3480554b5795d9c72547]
stable/7.3: [3871bd1cc528b3f9c13eec6d7f8de4a33461c1af]

CVE-2026-143161: net/rds: Do not unpin a page after a failed atomic pin

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143161

Introduced by commit 15133f6 ("RDS: Implement atomic operations") in
v2.6.37-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8d5ce4751fad9499ea408163af7f410f18a85782]
stable/6.1: [31ca11be35d6d6ede71df235debe25588ddc6f51]
stable/6.12: [97128fda4c0799c43e8550c38e05c82c15ddc872]
stable/6.18: [445b7f155136e7281b7d6113d6f47e3e684ec9e5]
stable/6.6: [b204c1bfbf0039f6e19d7c4e36d37e1a0bce53e2]
stable/7.3: [f4475b415a930fc820f7af62d0e68b2dc1f1a385]

CVE-2026-143162: net/mlx5e: SHAMPO, Disable end padding when relaxed
ordering is supported

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143162

Introduced by commit e5ca8fb ("net/mlx5e: Add control path for SHAMPO
feature") in v5.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [68c183619f24982a635930697bf8e148f2d78f71]
stable/6.1: [36fc2fea958d50dcd26067fa7b0e4e1918fd718f]
stable/6.12: [774412f79d2e0a2f6cf90581d64514b3d9490489]
stable/6.18: [d08780661836f1156dd715c39c4aa590508d3583]
stable/6.6: [3469bf02f5f11d32fea0ba91616d78332e3d2271]
stable/7.3: [8b5412c9ed33e4f7c6ce54905e42ddb2c3d525cc]

CVE-2026-143163: net/mlx5e: Fix queue stats access to queues without stats

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143163

Introduced by commit 7b66ae5 ("net/mlx5e: Add per queue netdev-genl
stats") in v6.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9a24799e219b1699bb1c144248c8c500b9504db5]
stable/6.12: [4646f0d1420426bef8779dd73f305033d1e79b08]
stable/6.18: [5722c41774b1c4d6d0ecd43d494ff5fdffd0a0c8]
stable/7.3: [bae3442c750ffe5aaca0cf1e03dc541742376403]

CVE-2026-143164: macsec: reject frames that decapsulate into runt
Ethernet frames

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143164

Introduced by commit c09440f ("macsec: introduce IEEE 802.1AE driver")
in v4.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1d5e2c57e9ffc134e14b3f837c8d7c53b508bd22]
stable/6.1: [0fbf531485e1efef631f03c97e15ef5c1dfde8d3]
stable/6.12: [2edba845227b628e0da5930160f83ad0dce4a6cf]
stable/6.18: [92b5b6a909653128b74753dff6be369e11ea2fd4]
stable/6.6: [47e083c1ae2fedf26604336df9bfd7814dedcc5a]
stable/7.3: [8a66dd77c4344b729f9ea5986d7c6eacc1147586]

CVE-2026-143165: net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143165

Introduced by commit 3fcece1 ("net: store port/representator id in
metadata_dst") in v4.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [74a7db839308dd7d1c3f72dd1e3299784df3affb]
stable/6.1: [9e3890b9dfc1aaf99e0c1713e19d75eb0ec74ec6]
stable/6.12: [c65956645893984760cec2890966cc5693844a0a]
stable/6.18: [b44e03bc44547970d86fad298e4fb78ee52bbc06]
stable/6.6: [2e7cb79d4d8422acbbecaff2015a9e58bf798cc1]
stable/7.3: [f007c10d88e145804e6442ec3b550415b59f28c4]

CVE-2026-143166: btrfs: fix bio counter and bioc leak when async
checksumming fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143166

Introduced by commit f8a53bb ("btrfs: handle checksum generation in
the storage layer") in v6.3-rc1.
Introduced by commit c7c97ce ("btrfs: handle bio_split() errors") in v6.13-rc3.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [d27d0039bc1334be8a72c769e14c0b0c3efc317d]
stable/6.18: [b252abcdaf20a365a03a360356c9fe336116c228]
stable/7.3: [d72253b60d43901c873f0ada101ff4474774eecc]

CVE-2026-143167: mm/page_alloc: clear ->private of deferred free pages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143167

Introduced by commit 8c57b68 ("mm, bpf: Introduce
free_pages_nolock()") in v6.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aae6b83fe47ed8bff9195efbe1d191ec52e5436e]
stable/6.18: [39feec0f1dd6132652755debecf3087be212aa87]
stable/7.3: [04f8feced6059c267c35cce715921beb4cc07021]

CVE-2026-143168: mm/page_alloc: snapshot the preferred zone against
shrink rebuilds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143168

Introduced by commit 11cd863 ("mm, page_alloc: remove stop_machine
from build_all_zonelists") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3e3a760eb68449e2794ef68ab212173d9c3e8c7]
stable/6.1: [37cef5b041195cc266a3869157dde25de2d4aadd]
stable/6.12: [0ef291e9629a7c48078c534fc745c1859fbb1cc6]
stable/6.18: [9712d8a83ed5d0b5f82a54a507e6c3edbb7f31de]
stable/6.6: [161ebf5bbbeb3bd56df3722ca4ab4a63ad19c225]
stable/7.3: [bb9ead495018bd31ae8d42b6a284e5f4dedcccba]

CVE-2026-143169: mm/page_alloc: keep the pagesets of an empty zone

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143169

Introduced by commit 340175b ("mm/hotplug: free zone->pageset when a
zone becomes empty") in v3.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7bfcf81b1cb469bc016fa8e07939c0924b9ff8db]
stable/6.1: [1ca96ae6f7ed57f63c17429583ffc9d049d0a656]
stable/6.12: [2be9a0b3daed689f328de80019fc125af4ca27c0]
stable/6.18: [f6ebb3ee0ac9abb01e628238e2d5369b2de00ad3]
stable/6.6: [9a541d826c5df186b166d4a0f3018c32eecf76f6]
stable/7.3: [dc7501fe9cc9053b9ed24d9f299e6a6af297e4ca]

CVE-2026-143170: mm/page_alloc: don't undo another isolation in
alloc_contig_range

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143170

Introduced by commit b2c9e2f ("mm: make alloc_contig_range work at
pageblock granularity") in v5.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d9c29ed8feec8bfbe5e5f673ba2b5926da11375]
stable/6.1: [99afb0b28a23fab9f4c05b88e587b47e94b8af27]
stable/6.12: [ff62f86fba659abc179b21fc9f9a8416177287e0]
stable/6.18: [74ac6e544d5e967ca8ab7d92e707310e57745f36]
stable/6.6: [c3e16982367f325ab5a5052f95666275efca3882]
stable/7.3: [535d63d7595bf2d85f7730026392881bd9b2014c]

CVE-2026-143171: mm/mempolicy: read the zoneref slot once in
mempolicy_slab_node()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143171

Introduced by commit 11cd863 ("mm, page_alloc: remove stop_machine
from build_all_zonelists") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4cc1bcdf2e4ebcd319005ce2ea132489f6155139]
stable/6.1: [03890de3cb2096d45f99c2114db9dd498132de3d]
stable/6.12: [d707147654f6c4194729212c467b938886d586be]
stable/6.18: [996065285783f30ea7e2f7edeebe660126c44ad6]
stable/6.6: [cb07369d009a8ccc82f0636b460c1d94d7862af0]
stable/7.3: [dceaac38481028e5649189e50a87321b9aefb94b]

CVE-2026-143172: mm/mmzone: read the zoneref slot once in zonelist_zone()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143172

Introduced by commit 11cd863 ("mm, page_alloc: remove stop_machine
from build_all_zonelists") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9c52ebe9c89d41c56fcb5d94efe9e539414175a9]
stable/6.1: [4e1238872fd34ee8abc881cd85c7eb32f8218715]
stable/6.12: [03568df8fcac0c2a9dda78fcf00766c968a4f062]
stable/6.18: [36677752d17ca2f8f37f51fedf7a0b7793441b30]
stable/6.6: [955a01f5d46d7d94f29aa77dc32bf0391e41f9bb]
stable/7.3: [e3f7bb9c121eb5601639dc15790f152d5a628f74]

CVE-2026-143173: aio: don't let exit_aio() return before complete() is done

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143173

Introduced by commit dc48e56 ("aio: fix serial draining in
exit_aio()") in v4.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ac4b449b39e605123c12ea10042cafc9b6f39603]
stable/6.1: [6ef8f8029976038ab295e76dd1d672d2fdb833b4]
stable/6.12: [16bcb0f363328d80e03b0c93ffbda548a17a1fe1]
stable/6.18: [eac29989106057e848dfd435e9a20a907436adba]
stable/6.6: [d550d1cc2ba12cb927725b2676cdecec6f1a5934]
stable/7.3: [12710a697096e51c66b988bb47b3c5aef2d7349c]

CVE-2026-143174: eventpoll: wake the next waiter when a woken waiter is killed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143174

Introduced by commit c257a34 ("fs, epoll: short circuit fetching
events if thread has been killed") in v4.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f4413e522faed76f4cf610098b2369eb3ba1f1c]
stable/6.1: [8013ee6baa4e12ef5786cde8ae5be0982e728acf]
stable/6.12: [9e8c5e1620a93a5eadc6670b5d3a68bb6c935ce2]
stable/6.18: [ca1471c8b310bfa069ce6235a74d554bbc5c7829]
stable/6.6: [e19018e8ecbd81d1b411e3cd076537c4c7426e54]
stable/7.3: [2f7d8187f8f08c37a18397275b32422faa5ded82]

CVE-2026-143175: pidfd: restrict task access ioctls to the caller's
pid namespace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143175

Introduced by commit 5b08bd4 ("pidfs: allow retrieval of namespace
file descriptors") in v6.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee8323fdc827c580425644db605a4be776cace57]
stable/6.12: [0c5ebe840bc2733daec238c44fba4d975bf1ddf7]
stable/6.18: [2cdaf4f2b12be9801ab29d2002e227db13f9cc44]
stable/7.3: [22d32eff150b45dbf46913967209f45fd64378ea]

CVE-2026-143176: errseq: don't let errseq_check_and_advance() hide later errors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143176

Introduced by commit 84cbada ("lib: add errseq_t type and
infrastructure for handling it") in v4.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94defd41d80f10bbe883c0c8d1b28d1665b6b153]
stable/6.1: [c8d92b33906a54b37e02d605b1a33ee0bf96f6bb]
stable/6.12: [38252a71d72f7abc46fdbffd1255b4ddac85882e]
stable/6.18: [2b049d0432dc33de4ae72548cf4dea4c594ca595]
stable/6.6: [6fbb53b6e50c720f205069ebffec754051a830fd]
stable/7.3: [a06aca98fb2d0deb3a5be25e1482d07c7267c15a]

CVE-2026-143177: memstick: core: don't clear dev->driver in
memstick_device_remove()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143177

Introduced by commit a995fe1 ("rust: driver: drop device private data
post unbind") in v6.19-rc7.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6f2b998a52746892968741cbf8fc226985cbf286]
stable/7.3: [8365c5aca9f43441968e6cd9d64afc6506619176]

CVE-2026-143178: mmc: meson-gx: report busy from DAT0 alone

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143178

Introduced by commit 186cd8b ("mmc: meson-gx: implement card_busy
callback") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [318fdb75f4dc9d18ae621b9fb25eb11160c95649]
stable/6.1: [7e68da5d889f559f6a9b4161e110efd010fe061a]
stable/6.12: [ca80740539c43a3cef24af0b4f4b8f5c0a8bf115]
stable/6.18: [88ca99ac475f74e37ffb43704a954f5fc721617b]
stable/6.6: [1a24e39626c798924b610921bed8301e7606f590]
stable/7.3: [40e2a3b7b7cf838c3c39ad62bef6a5753621b26c]

CVE-2026-143179: mmc: omap: synchronize clock timer before disabling fclk

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143179

Introduced by commit 0807a9b ("MMC: OMAP: Lazy clock shutdown") in v2.6.26-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c931c51681e33b24bc8d65c6df35b70e1827daa2]
stable/6.1: [52e4f2ec9d6282c8703d775b7fa21472166e1ea9]
stable/6.12: [d70df5a1f49b1f0bd5635c0fb09388abd58c8996]
stable/6.18: [c5b789647be1b494757fffed349ca2347b9f7b3a]
stable/6.6: [fe51be07ddb38170c7013418a647cca03909c8e0]
stable/7.3: [af50c1d3644142250c4de40edd67663697813587]

CVE-2026-143180: ALSA: usb-audio: Drop capture packets with bogus actual_length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143180

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eed0e9583a290e6adbe3a8480bdae911f31e1ed9]
stable/6.1: [d9fec72a5267add90e0b42b4ea0f80185ffe47fd]
stable/6.12: [e4e81d0612acc7c1a1d4a744d0cdfba1308c1b16]
stable/6.18: [63bf066480ffd6f6eb5910736ff5c1b54cceb99a]
stable/6.6: [7e55116f3c25c86cdc2a1692063534e6dc0907f7]
stable/7.3: [df8865d0e977fe72497280aebdec66857d533a08]

CVE-2026-143181: ALSA: caiaq: Kill EP1 URB before unregistering the input device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143181

Introduced by commit b04dcbb ("ALSA: caiaq: Use
snd_card_free_when_closed() at disconnection") in v6.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.6

Fixed status
mainline: [5d325345185015024a86abca4cc5fa6a3f75294e]
stable/6.1: [6e1f2a0adcafe5b04e6de09f8d1a5dc2dfdc89bf]
stable/6.12: [a122ce217a3e3ef607da8de8cc7df0a4f8e5c533]
stable/6.18: [052168fce0dc3449984ddd7e284ec0cc9c421880]
stable/6.6: [329eef464612fc33e964a997f4e78251f3975f7a]
stable/7.3: [e6d9a5376b40dfcb6c9d1dc09146e0b95bebc043]

CVE-2026-143182: KEYS: Verify the key identity in __key_unlink_begin

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143182

Introduced by commit b2a4df2 ("KEYS: Expand the capacity of a
keyring") in v3.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a7f70ff7b26519c98b339a3e0cd9ee3c8d17f77]
stable/6.1: [940a5cc087dab4148a50b1969dfa4f3ee5c1df76]
stable/6.12: [c8079f8e39360057798c1a569027d5cf15c66162]
stable/6.18: [3a7532a40fd25163a63f0bb3257118aaba6190b1]
stable/6.6: [102c4bc025226e43741ba6653d4d19226eeaf45e]
stable/7.3: [f880f9e8f65a1df621dbf43eb552e37bf2ee27e1]

CVE-2026-143183: KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143183

Introduced by commit f771fde ("keys: Simplify key description
management") in v5.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [094c53d2994975e36d4cab7cf5d9f34c1b0f1916]
stable/6.1: [34d620b361a2dfdd642ee64692f2f33a60a24747]
stable/6.12: [812b5a3e77f86be25d8bc778b37a93e77aa8c20f]
stable/6.18: [e2e9a6f81ec8cc64a4a97c508eb24cd2d4742679]
stable/6.6: [4993c0c3e5ce43aad80805330ddc42308b10469c]
stable/7.3: [08d250b1afb24098824bf815e1c8ee84c58c5593]

CVE-2026-143184: tracing/eprobe: Install the trigger for every
instance that enables the eprobe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143184

Introduced by commit 7491e2c ("tracing: Add a probe that attaches to
trace events") in v5.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [be94710b1f6ba1bea33e73129c110af80e999b2d]
stable/6.1: [c38735346988c36075c9a4b328822b7c5d707546]
stable/6.12: [a6beefb5a0b0bb9d6e2c4f0d9ea04062bf031393]
stable/6.18: [47635bc2b38c31e60fc471cce2996ac43fb779ca]
stable/6.6: [7c5373522eef42da6dbd634fad8c4c177a263ac8]
stable/7.3: [3e21eded63a5b9a2a9ce5c06ae2b8318d5450458]

CVE-2026-143185: Xen/gnttab: improve error handling in
gnttab_dma_{alloc,free}_pages()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143185

Introduced by commit 9bdc730 ("xen/grant-table: Allow allocating
buffers suitable for DMA") in v4.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2b66f2cc753243a6adb3e9a5c038b0fc59ba7ec9]
stable/6.1: [251db1055bbf87560aad1695ecdaff8ff8f6c67b]
stable/6.12: [4e2ce0ed4032aeb7b6f8c6b75b48bca537ed8205]
stable/6.18: [fa60c9c122aafc06dff48f451ad550630587a0bb]
stable/6.6: [f6b75104b72525a88f0bee6b394f25ed443fb9d0]
stable/7.3: [8cf0bde5988c8a5550dbfaf2959cf60ddd4a2220]

CVE-2026-143186: nsh: limit recursion in nsh_gso_segment()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143186

Introduced by commit c411ed8 ("nsh: add GSO support") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3921fb102d78a6d7aa61b8d273e097a1a8026b90]
stable/6.12: [fd8822212fc3dbbf96531fcbc3979e2c7f456948]
stable/6.18: [74f9a73053cc3cf6e6177d3c5ea9736adf1bdaf6]
stable/6.6: [11efd5b53c1a546e77d910cae4f6c041f6ad2aea]
stable/7.3: [766d400fa553a8cef0670e1cb0664d8b78fd3101]

CVE-2026-143187: tls: Consume empty data records in tls_sw_splice_read()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143187

Introduced by commit c46234e ("tls: RX path for ktls") in v4.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db6a6c6863bd22b2543e313cb8e4807fdd33778b]
stable/7.3: [f2b0dd5b71952777fde1f63dbf1ee16764b492ba]

CVE-2026-143188: tls: Break the connection after a burst of empty data records

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143188

Introduced by commit c46234e ("tls: RX path for ktls") in v4.17-rc1.
Introduced by commit 3be28e2 ("net/tls: Consume empty data records in
tls_sw_read_sock()") in v7.2-rc3.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [201f0531e413d6cdd9673a77bea340839e1713ae]
stable/7.3: [aeba2ad3ea054c28e6d5e4e3497aae10fb4b9234]

CVE-2026-143189: net/mlx5e: IPsec, don't match upper proto selectors
in crypto offload TX

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143189

Introduced by commit a738518 ("net/mlx5e: IPsec, support upper
protocol selector field offload") in v6.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ed47bd79cebee8429d06c6640aac7ac7c4805ca]
stable/6.12: [1f222a0aced840ff17206c6da6317b3a3f139f2a]
stable/6.18: [27e7ca2d0ab65a9e19e98cc721fe1a0c958b6b8a]
stable/6.6: [2432e8c41babaf98d1f0c77f429f7c1fef9cb31d]
stable/7.3: [4460b0649112b59c320b790eb2d00343c99b29a0]

CVE-2026-143190: net: usb: cdc_ncm: don't underflow the NDP room check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143190

Introduced by commit c78b7c5 ("net: cdc_ncm: refactoring for tx
multiplexing") in v3.8-rc1.
Introduced by commit 0fa81b3 ("cdc_ncm: Implement the 32-bit version
of NCM Transfer Block") in v5.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [b507828c7b6135ff7a4b69eba6e33502b4839fb9]
stable/6.1: [20486e0ce3ab41c48fdd1e31d73d4ce4b171d7b7]
stable/6.12: [d7e4cdb84466e40e9b7db0dc2f8316e152f3c43e]
stable/6.18: [953612cb0115c9ba505fed7ae1621b527f65588f]
stable/6.6: [3d2654aab25d9fd22fdb6b54c486fdb5010e36f2]
stable/7.3: [ea4a70ff13b0f53e674807fc24cafe3ec5d868e1]

CVE-2026-143191: tcp: Pass req->rsk_listener to
inet_csk_reqsk_queue_drop() in tcp_check_req().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143191

Introduced by commit d4f2c86 ("tcp: Migrate TCP_NEW_SYN_RECV requests
at receiving the final ACK.") in v5.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a9782a6f2bbd0c444689725a710d8b21eab61bc5]
stable/6.1: [1bc5119d10181f6706784c8c91f5bd80c3d39bea]
stable/6.12: [933ffb8335159bdfbb21ca2806d62108a8354984]
stable/6.18: [afd469adbf80445cc5ebd8bd6b283bdf43cbc7af]
stable/6.6: [9bdff69ca8ac8651b8071e948657e517eb433ac3]
stable/7.3: [5ec3654c9192e5f5f568e9dea2bb050f0ca284a9]

CVE-2026-143192: udp_tunnel: don't treat IPv4 sockets bound to an
address as wildcard

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143192

Introduced by commit a36283e ("udp_tunnel: create a fastpath GRO
lookup.") in v6.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [612b8376e8112a6f9caaedc25fa48ac42e02826d]
stable/6.18: [1cb48bbdf2c8f20182411ae2ce3708490655c98c]
stable/7.3: [dbec64c3aac399e4c39a165007a423c7489311f3]

CVE-2026-143193: net/mlx5e: kTLS, Fix missing error unwind when
enabling RX offload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143193

Introduced by commit abed42f ("net/mlx5e: Conditionally create async
ICOSQ") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [343672bad64153e895d201ff6d3dfaf15c22682e]
stable/7.3: [968d316185ea83598cdff7bf7c6d3b9a90e1d508]

CVE-2026-143194: sched_ext: Reject DSQ iterator kfuncs in tracing programs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143194

Introduced by commit 650ba21 ("sched_ext: Implement DSQ iterator") in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [700a332c3fe33014bbd5ae852d71ba679fc29e0a]
stable/7.3: [5a55ec80c7696d694c49f3e189293bee6e8a0395]

CVE-2026-143195: igmp: use the joined device when leaving a multicast group

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143195

Introduced by commit 4eba7bb ("ipv4: igmp: Allow removing groups from
a removed interface") in v4.4-rc4.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19ec8416a76c08326fe5f814410a1b43046e63be]
stable/6.1: [5c2b89ae0871581f74273399ea0f828fe3f6baeb]
stable/6.12: [d0fbeb0e5582642f81ef832852845201464d7c83]
stable/6.18: [08279f193686cf50c0060e318a5f54e1b752e98e]
stable/6.6: [7cca0ca57f0fd1046435dda566508366cc3d69de]
stable/7.3: [da4a7cdfdcc9aae0ace97178a8a7993bdac99ee5]

CVE-2026-143196: net/mlx5: HWS, fix flow meter release on FTE update

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143196

Introduced by commit 82d3639 ("net/mlx5: fs, add support for flow
meters HWS action") in v6.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [145480b28ca82e9fae789427cc4569e596515a32]
stable/6.18: [087f9763557bad13d5de65e3dbf1a018ba6164c2]
stable/7.3: [f534116da01c1dac9a5484df439b6ffabb02ae90]

CVE-2026-143197: tun: disallow setting IEEE 802.15.4 and 6LoWPAN link
types via TUNSETLINK

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143197

Introduced by commit ff4cc3a ("[TUNTAP]: Allow setting the linktype of
the tap device from userspace") in v2.6.20.16.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [968f2b94a5964b75d9c0da84523e42530c1891f0]
stable/6.1: [b8745d8bc728b3cf8392cabbd084fca3f275670d]
stable/6.12: [f85bd794ec1216f949e69d94e81ff6badb8458a7]
stable/6.18: [39b3b79e44b7c6b46afc396d1dd369795ce14f13]
stable/6.6: [b164fc265b98a3c4e3d18f48cd51cba610732e18]
stable/7.3: [ff1b1793e879b5f91ffceb575346f5a4bac88118]

CVE-2026-143198: net: ena: Keep the RX buffer mapped if skb allocation fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143198

Introduced by commit 9e5269a ("net: ena: use build_skb() in RX path")
in v5.14-rc1.
Introduced by commit f7d625a ("net: ena: Add dynamic recycling
mechanism for rx buffers") in v6.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [3e8e22a1007a6337ba2400b3ea87077947005c20]
stable/6.1: [4a204b2483c3cd0b0ef109cccf9e023651d4254c]
stable/6.12: [8c7a0768a9465fe056e16ea36b76b7ef8b59ed84]
stable/6.18: [f5d148ebbd4f548760dde16d85b0634449f86abf]
stable/6.6: [71f656cf0b63f2e3169dc35f8cc2946a0dd82a2f]
stable/7.3: [2601df068c0d845ea22d1ca98863dc4ce94e0621]

CVE-2026-143199: tcp: Drop any segments if DEFER_CONNECT is set.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143199

Introduced by commit 19f6d3f ("net/tcp-fastopen: Add new API support")
in v4.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [44809e49177992b15708a150437d9aebc5beea9c]
stable/6.12: [e2b5c5a848d8f29f5c7bd32aefa5d1f533bcdaea]
stable/6.18: [3b07ffb280cf172e9185334c15d91b0c2c96f372]
stable/6.6: [672ef3cebc6a8840ec915c5f61194d13222d6e15]
stable/7.3: [ff1dfbb8fd2ba5bdbed637947c52adc5e7208421]

CVE-2026-143200: erofs: reset buf->off in erofs_init_metabuf()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143200

Introduced by commit 4140913 ("erofs: implement metadata compression")
in v6.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8b4ddd28ec5bdec14cefc57f8bf792cb4764d724]
stable/7.3: [fb69f73f5897a95bde6a0a67c7c99ed5a5e2303b]

CVE-2026-143201: net: gro: compare skb->protocol in gro_list_prepare()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143201

Introduced by commit 60769a5 ("ipv4: gre: add GRO capability") in v3.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [511582022bfd07475d0daa209e6e6aa5a940740d]
stable/6.1: [dc52d03dc21d01befac8c3be9b291800d0c533d8]
stable/6.12: [31612541338b2d910fd408cdbec1ff3a5a761db5]
stable/6.18: [dbc786eeb4d0177e229acc47f120ed5cad632e32]
stable/6.6: [811dd8045a614581a097af71fd88fad83aa8f417]
stable/7.3: [7e2659b28af6b6b644cc2d861fb89e662c6cf8dd]

CVE-2026-143202: udp: do not use a cross-family sk_rx_dst in early demux

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143202

Introduced by commit 5425077 ("net: ipv6: Add early demux handler for
UDP unicast") in v4.12-rc1.
Introduced by commit c9f2c1a ("udp6: fix socket leak on early demux")
in v4.13-rc4.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5636e67320563be743d47706ef4914078c27edb2]
stable/6.1: [1fa34b05ae50f091eda0f51a4120cb0ddef83a9a]
stable/6.12: [5e8fc192a32a6efc32e671ba9ee7de47ee7e1f24]
stable/6.18: [5f348bea3aade4b87133b297c5a0ba82fffaa218]
stable/6.6: [d7732bfbd49ce3e25224410f80b9ff7b3e2809a0]
stable/7.3: [62c831858402dca6db4da78e1afc6e507cfdcdcb]

CVE-2026-143203: tcp: do not resurrect a former listener with
SO_ATTACH_REUSEPORT_[CE]BPF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143203

Introduced by commit 333bb73 ("tcp: Keep TCP_CLOSE sockets in the
reuseport group.") in v5.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c011697f76abf3b2302718a7a1c50e36d849f28]
stable/6.12: [c00971ee9ddbdb73db7b0919c10e60a6526b1723]
stable/6.18: [a7953fe27e521a1031de6b92c09229f2e92af9fb]
stable/7.3: [040f915bd4e4d6f328eae4ea80ebac7c19ea25fd]

CVE-2026-143204: tcp: Do not allow buggy transitions between ehash and lhash2.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143204

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8cc3aef0cb198049805ecc061a2cc7b79b0ae43e]
stable/6.1: [7ec192d753a5f0dbe36f4f16b3dbcccef49db3fc]
stable/6.12: [79dbec9552ea23ac4429626fa608aff520246d1d]
stable/6.18: [7d1bb706ffa4c1ef7e06858c91fe9c35b1892be4]
stable/6.6: [e2d53d290e07dd23844adf9f542ea7464ec8058b]
stable/7.3: [0b29f696c06a21f8bce84345d57ffbe82a11e11b]

CVE-2026-143205: fou: gue: check IP version of held packets for direct
IP encapsulation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143205

Introduced by commit c1e48af ("gue: Implement direction IP
encapsulation") in v4.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c59f004734a2a7c0e427011db13aca524e781498]
stable/6.1: [0e8ff499c04b18a7f3137d9208ea1b81d6931735]
stable/6.12: [c6edb5412b6236f7e835a51301241cc5028eeda6]
stable/6.18: [c64346392e20825d60a332c642b329d1ef495bd5]
stable/6.6: [332aa70def21d505a6cae00188cafc9f6f45a3c1]
stable/7.3: [e8791eb5afb40edd31dc79eb934ed650e79b25c0]

CVE-2026-143206: net/mlx5e: Block E-Switch mode changes during IPsec
state creation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143206

Introduced by commit 7a9fb35 ("net/mlx5e: Do not reload ethernet ports
when changing eswitch mode") in v5.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d09de8e4f11391e8468219dbbc7af027e39e9b8]
stable/7.3: [fc72f3fd9d15a083330c626562201ab9a504c470]

CVE-2026-143207: net/mlx5e: Block E-Switch mode changes during IPsec
policy creation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143207

Introduced by commit a5b8ca9 ("net/mlx5e: Add XFRM policy offload
logic") in v6.2-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d9e4ac08ea892da54c5aa7ae4a368f2d09db589c]
stable/7.3: [36a2ab7fe7622f3411c5aa376e868a0e03b9b805]

CVE-2026-143208: net/mlx5e: Fix ipsec core device access during profile changes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143208

Introduced by commit 7a9fb35 ("net/mlx5e: Do not reload ethernet ports
when changing eswitch mode") in v5.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b310ae1eff7531030b123bfcb192b0176d73075]
stable/6.18: [09dfaacbb50f4d11a547ea49c49e934bfe90de5c]
stable/7.3: [6e7d7afe3bed503f92d6f0ed87ce1fe0ae63a38b]

CVE-2026-143209: net/mlx5e: Fix E-Switch races in uplink unbind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143209

Introduced by commit 2ae8c7e ("net/mlx5: Fix Unbinding uplink-netdev
in switchdev mode") in v6.19-rc8.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5eaf9931c8af41b1f0de6dc0589efa698784157c]
stable/7.3: [a73906f469f85a1147d5b5d31ca57e2d8443327f]

CVE-2026-143210: net: skbuff: uncharge trimmed zerocopy frags on error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143210

Introduced by commit 5226779 ("sock: add MSG_ZEROCOPY") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8b67debdfbf6b370312ebec5c9e0a1c39b5c7733]
stable/6.12: [b6472e8db25035f727390d3afcd45b38b02e30d1]
stable/6.18: [cabaf2c3c942880d3850f29d76414e7007f4c985]
stable/7.3: [bf6e0dc4b9774b586ab250b75cc16308421a1def]

CVE-2026-143211: ptp: kvm: x86: Leak clock_pair page if changing its
encryption fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143211

Introduced by commit 6365ba6 ("ptp: kvm: Use decrypted memory in
confidential guest on x86") in v6.4-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [6a01fb125ba6474cb97f14b68fe5435d3cdd08e5]
stable/6.1: [ca60d2a03965ad55d38b66f9c178f0eb05f4b8ec]
stable/6.12: [2219a9aef37cbdf8fcb853d7d76c8749fb49658e]
stable/6.18: [836710f7981b3c4acb137613973b57f97942962d]
stable/6.6: [df65ecc7326890b9a53de5f3d7d35d84d6cd287f]
stable/7.3: [d6cf2ad9172ced724bfcf12ff965573f60e43ecb]

CVE-2026-143212: net/mlx5: macsec: Don't remove fs_id when adding a rule fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143212

Introduced by commit d4ece08 ("net/mlx5: Maintain fs_id xarray per
MACsec device inside macsec steering") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5175da73dd128520ad6d704d7fe54926ee5f658b]
stable/6.12: [5d352f7730271ec8f28826579826129a7e244711]
stable/6.18: [cdab372f827b8933816aba50199bcb914ce3ff2c]
stable/6.6: [e9d148768bae26c47a1ea79a76649f78bde07314]
stable/7.3: [c9270b5b9b2a1958aa1049c3a9f4ba52b88aa3b0]

CVE-2026-143213: fbnic: Wait for the outbound flush to complete on
mailbox teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143213

Introduced by commit 3b12f00 ("fbnic: Gate AXI read/write enabling on
FW mailbox") in v6.15-rc6.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [c5820a8cf59b03d59f2f5f9b3754ad27a6014a41]
stable/6.12: [b0e2898fedb0c693eed6cdd1b07e797564138028]
stable/6.18: [503b7430030ac1d73d52b44f60a168ded4becfc0]
stable/7.3: [6afaa0a688d5af3497dcee6096472bf095f405a5]

CVE-2026-143214: net: mana: fix XDP_REDIRECT of pre-allocated RX buffers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143214

Introduced by commit b1d13f7 ("net: mana: Add page pool for RX
buffers") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [67869597fab06abaa5b977cb7004532269fc960b]
stable/7.3: [720f35b64fc736c70343407e00318874f32ef0e3]

CVE-2026-143215: net: fix mac_len of skbs copied by generic XDP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143215

Introduced by commit e6d5dbd ("xdp: add multi-buff support for xdp
running in generic mode") in v6.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [71578e43b8a6723025579a08a707f4975a3cd567]
stable/6.12: [24982032f1d9849adb22ffe570d1cbfb381a378f]
stable/6.18: [e56eefcd48eafb8b65690a6bd226b5c1f55b60c1]
stable/7.3: [98ef41482363a4be954ebfa3df0c9268a4556461]

CVE-2026-143216: wifi: mac80211: mesh: don't linearize SKBs unnecessarily

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143216

Introduced by commit 8b0f5cb ("wifi: mac80211: use mesh header cache
to speed up mesh forwarding") in v6.4-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a6db144d96352967623f38692dfc4b4fb814518]
stable/6.12: [154d87a068dbbdf8ee1d83ac88c6fdf4c8a125c2]
stable/6.18: [8d37f8e49548fefc74de1b2a677036c263a24c14]
stable/6.6: [6308bdc2c6e420671c556fbc2a0039ad1e6d5447]
stable/7.3: [40bc4b25f779ae13e2dd681a93c1861c3a559a38]

CVE-2026-143217: ipvlan: make outbound skb headers writable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143217

Introduced by commit 2ad7bf3 ("ipvlan: Initial check-in of the IPVLAN
driver.") in v3.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a45dbf182137275f44ad7c8bc8acd23f7af6b2cf]
stable/6.1: [458472719f388a4424e2b7cc46604fddeec5076f]
stable/6.12: [f9e9fe4d592fa01769305a5cf5695fabf14c54b5]
stable/6.18: [2ce3e2f1ae9c31dbff747428f03aa78ee6876dfe]
stable/6.6: [b042ddb3c158a15aa144061e036a3b3750800a91]
stable/7.3: [53abd5697ec283cfb108ccbbdc9cbea4cdef004b]

CVE-2026-143218: net: require a full socket in sock_confirm_neigh()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143218

Introduced by commit 4ff0620 ("net: add dst_pending_confirm flag to
skbuff") in v4.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c78b47704934e44442f4e48bfdcc99039e3b85a5]
stable/6.1: [12352ccfdaabc9ae4e4a46cf4164124b3d9c9019]
stable/6.12: [7d6df3e17c07d919c073dcdab57335e2589424c4]
stable/6.18: [0b71b1991b0e2e2f48fa0e6d1226c9d66f551509]
stable/6.6: [aa7540564eb658942e829482833565253ae15676]
stable/7.3: [54a0b6c82bc5e01565f14de0add0bababb57e449]

CVE-2026-143219: net: protect negative destination advice with RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143219

Introduced by commit a87cb3e ("net: Facility to report route quality
of connected sockets") in v4.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4b77d2792c3e482afa108c08f224ea6fa396d80b]
stable/6.1: [40dc0aa325abed1375a989fa87056b12485bb4b6]
stable/6.12: [a83215575e38e057d52dd3cdfc3ac8307bcaf544]
stable/6.18: [c3fd11f2bb0b0f32acdd633ef7bc6773c66229cb]
stable/6.6: [94319944b8d908df31cfc946f5fecb22fd75f353]
stable/7.3: [3181e2e6f7c586cd000683511490eec867a406b0]

CVE-2026-143220: net/mlx5: Use only loaded devices for PTP clock operations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143220

Introduced by commit 8fc3e29 ("net/mlx5: Fix crash upon
suspend/resume") in v5.7.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [908561cc4b4db4510465f02f5323e98f2dc00fad]
stable/6.18: [64060642d78f239b6231c3d5be85059d6c1695cf]
stable/7.3: [6f92d58bd65564a83c87721eb2873234eb49ad17]

CVE-2026-143221: team: fix promisc/allmulti leak in team_port_add error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143221

Introduced by commit 0ae9cfc ("team: Move team device type change at
the end of team_port_add") in v6.18.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [ff618cb00a645f1e3f89068c5fbda3f3a7f4ae63]
stable/6.1: [9264b09307ddb34f0f6a7a441a9e6489d2885cb0]
stable/6.12: [a857fba068ea580c239b0882c71da4d00638b33a]
stable/6.18: [a5e2848d744a8bd9968578a9c309ea600559d654]
stable/6.6: [65e0300955dad9f451b0d1fb39f590de1c682d8e]
stable/7.3: [de93ba920905460596d2c10fb808dfdc6784cdcd]

CVE-2026-143222: af_unix: Remove gc_in_progress check in unix_peek_fpl().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143222

Introduced by commit e5b31d9 ("af_unix: Give up GC if MSG_PEEK
intervened.") in v7.0-rc5.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [0edbc945eb9edd0086f25b151a79cfe4adc0dfa8]
stable/6.1: [00f7552e08b6b30d8aabbebf828ade422856c5fa]
stable/6.12: [48ce9d1536007b25b757e764f4aab9df8b84bf5f]
stable/6.18: [330ca878e73609861c190d73854de0f81b26e938]
stable/6.6: [788897f26172613af60b425aaccf778753ceed3a]
stable/7.3: [6f91634cb38a76be8464bb3ebdf16b0a7b496706]

CVE-2026-143223: af_unix: Convert unsigned long to u64 for GC.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143223

Introduced by commit 4090fa3 ("af_unix: Replace garbage collection
algorithm.") in v6.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [d5f898d4c47217ce42506698a3a98741393217b7]
stable/6.18: [f431faaff8f316d7e19eee5930cccb29d415718a]
stable/7.3: [a7ae91388510d6e3bedda522a4c695740c3dd73b]

CVE-2026-143224: spi: virtio: move teardown to .remove()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143224

Introduced by commit f98cabe ("SPI: Add virtio SPI driver") in v6.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9060f5ba658c9b0a7332be55b3d8abfc2b08618b]
stable/6.18: [feaaed040262e1a74c9e3cff91fd9d27849a4661]
stable/7.3: [0f453d221d53bbe5ce00c2f80c9948f5570cb55d]

CVE-2026-143225: net: raw: fix ICMP unreachable sent when receive queue is full

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143225

Introduced by commit d721812 ("ipv4: raw: check sk->sk_rcvbuf
earlier") in v6.9-rc1.
Introduced by commit 026763e ("ipv6: raw: check sk->sk_rcvbuf
earlier") in v6.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45441a94d50200f1478c52857725e6df624bf2ad]
stable/6.18: [3c375c11b9b1ec1d539d80632652e835aa6ec36e]
stable/7.3: [943450de8fc7679859dbdaa201b46b2f7ebfb019]

CVE-2026-143226: idpf: free stashed XSk Rx frame when releasing the queue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143226

Introduced by commit 9705d65 ("idpf: implement Rx path for AF_XDP") in
v6.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3cbee39da8251098e2631a106fafcaebc7c8e66b]
stable/6.18: [638d6c68bcfabe708c128522dfe733b776c64764]
stable/7.3: [97202111a509c4db521b79710c386b730b4b3d6c]

CVE-2026-143227: ice: xsk: free stashed Rx frame when cleaning the ring

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143227

Introduced by commit 1bbc04d ("ice: xsk: add RX multi-buffer support")
in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d5e7a86b7cd6c38a628635baace7eb2fdce14a43]
stable/6.18: [816bb1819892fa400a652b46940eda6d02d0a295]
stable/7.3: [63140d3a351079f6dc2b257f89a0fe68c8b9626d]

CVE-2026-143228: i40e: xsk: fix multi-buffer XDP_PASS skb construction

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143228

Introduced by commit 1c9ba9c ("i40e: xsk: add RX multi-buffer
support") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [76b41e83e69ae4ab23cc3535e36b780ea17e76c2]
stable/6.12: [20c33b7e9f605e56e1e313c4f50ac4ee3df25626]
stable/6.18: [0494c2cc34bc0f4415090c937690b0278952afe8]
stable/6.6: [83c6e80c8d7bf4faccc6214f4b87de9be78231c7]
stable/7.3: [d954e0713731d71bdec8fec416bcf2e27ef98038]

CVE-2026-143229: libeth: xsk: do not free in-flight frags on XDP_TX completion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143229

Introduced by commit b3ad845 ("libeth: xsk: add XSk XDP_TX sending
helpers") in v6.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90e5d84086d95ac45197028b98ad9059b245fc1c]
stable/6.18: [0c04072d3c7d0c9c7a82aa538dbe16854b4366cb]
stable/7.3: [b3849806c7975e3d8c064674607719ca6b21f181]

CVE-2026-143230: ice: xsk: do not free in-flight frags on XDP_TX completion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143230

Introduced by commit eeb2b53 ("ice: xsk: Tx multi-buffer support") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5a9b5e315e101dfa02af5d8d3b27d893ba3e5566]
stable/6.18: [0061c4ad01ace9ff4334553780ae3be4a8a8f2b5]
stable/7.3: [d6ab1051176da32103a61a444788bb3c175ee9ca]

CVE-2026-143231: ice: xsk: fix leaking Rx buffers in multi-buffer path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143231

Introduced by commit 1bbc04d ("ice: xsk: add RX multi-buffer support")
in v6.6-rc1.
Introduced by commit 93f53db ("ice: switch to Page Pool") in v6.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [8b7bd01b9c56c0d1f65d0e2ad304b775e0d709e3]
stable/6.18: [edd05899dcb27c7d884c4fb5164472f6cc5ae740]
stable/7.3: [d28040c946d5d976759edbb9bc332fa903f46590]

CVE-2026-143232: i40e: xsk: fix xsk_buff_add_frag() error handling in Rx

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143232

Introduced by commit 1c9ba9c ("i40e: xsk: add RX multi-buffer
support") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a259b7ec09efec032d5521dc2eb751a959c11d15]
stable/6.18: [6f0f00249de0a4b370b965c02adb51d1e097d8b1]
stable/7.3: [8156557a45183a47309b6606d07c5aad5df4a0a1]

CVE-2026-143233: xsk: fix list corruption in xsk_buff_add_frag()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143233

Introduced by commit 24ea501 ("xsk: support mbuf on ZC RX") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94ae1259175f566ed5a33f37b09b6f32a1b2d8af]
stable/6.18: [53e8c5e077a113954c27b89f9663add10ed95fb8]
stable/7.3: [084974e4c6b226b772758eff64b06e4e99f7e8d3]

CVE-2026-143234: net: skbuff: preserve fclone lifetime when freeing stolen heads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143234

Introduced by commit f450d53 ("skbuff: introduce {,__}napi_build_skb()
which reuses NAPI cache heads") in v5.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86706ffa990ecd46a4326f8eecbccbbd60a6cb8d]
stable/6.12: [ca4a732d6a6f825c15b7df3cd52400471b88c70e]
stable/6.18: [80abb36be1ad8952d8ee64f1f54427f2b5da4d09]
stable/7.3: [48b5f549f30d8769f3db7c976d9c4a65d3a39357]

CVE-2026-143235: ublk: publish a new device by its id only once it is set up

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143235

Introduced by commit 71f28f3 ("ublk_drv: add io_uring based userspace
block driver") in v6.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e5c463e5074a940c644d54d8fc29aba06709aab0]
stable/6.12: [452b083495cea3546d8b1b5413ec56443ff08505]
stable/6.18: [6b3a2e0f8843b233a98ebdd82099bb34d474cf5d]
stable/6.6: [14c7b4925ce2ec416501b068882fc5d69c9469a8]
stable/7.3: [6c96e3284dfcfbc64fdd8ff37fe0c7bfb1060261]

CVE-2026-143236: NFS/localio: hold the client across an asynchronous
LOCALIO probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143236

Introduced by commit 76d4cb6 ("nfs: probe for LOCALIO when v4 client
reconnects to server") in v6.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [000a87910213562ff09f5bc38cd366ce34fccf71]
stable/6.18: [c28535f6a738c961d41a5f21313771305bcf306d]
stable/7.3: [b0bc2e54c58b6497fe0c678bb4919adf8af7f659]

CVE-2026-143237: sunrpc: instantiate rpc_pipefs dentry before publishing it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143237

Introduced by commit 946e225 ("convert rpc_pipefs") in v6.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0cd6e563938a5b2f88ce0008eda32f9617c9d81f]
stable/7.3: [54a81bb9f4eaa117cde62031e58b770d08104930]

CVE-2026-143238: NFS: Fix inverted cross-directory rename check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143238

Introduced by commit dcd21b6 ("NFS: Avoid flushing data while holding
directory locks in nfs_rename()") in v6.15-rc7.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [b9d518902ff1969f93d2b4787951d98e50ab0181]
stable/6.1: [348ad1fce1d017a31a462a6b3bd1660b162db02d]
stable/6.12: [5cd89cef54c0fc5d7e7b204dac77ea50df879b87]
stable/6.18: [6ad1f6fb958f5e846c09347721ca7d1ca9e6385f]
stable/6.6: [8b7a299ce1f49e9ba22bae0130cc3aa4cf00df02]
stable/7.3: [cc7329a3a542356c10e4fe28fbb68b4f4de1e792]

CVE-2026-143239: NFS: update ctime for atime-only UTIME_NOW requests

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143239

Introduced by commit e12912d ("NFSv4: Add support for delegated atime
and mtime attributes") in v6.11-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a38d7cc8c90f0d093550487c2905b51db0be1522]
stable/6.12: [e61cfa34c0e9b8d7242f969838766fc17f550b1e]
stable/6.18: [7ea0eb5e60b37d0e277bfc4546cea4f647ef2e5d]
stable/7.3: [80b1402861c667d8c28297aedd5dd343fde36530]

CVE-2026-143240: tcp: rate limit receive queue collapsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143240

Introduced by commit b0e0125 ("tcp: refine tcp_prune_ofo_queue()
logic") in v6.2-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c2213d9b61c1d6e99645a636630ee767c7542f78]
stable/6.18: [56874f7cc8f1157a35ba5376125a4fc8874a1eb0]
stable/7.3: [b286ee1cfb2d6a0cb4b9564d15508ce33d8a0506]

CVE-2026-143241: btrfs: zoned: don't wait for ordered extents in
do_zone_finish()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143241

Introduced by commit 393f646 ("btrfs: zoned: finish least available
block group on data bg allocation") in v6.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcad7df05237382237ad1517411721d839174009]
stable/6.12: [d87f8bd1c92559fbd945ba7a202d0013c6436372]
stable/6.18: [b9d98dbc30312db7eeb77f4ed46af9573f17bc93]
stable/7.3: [bd1e6c8aacf49c9198ebe0664cc292052e597a43]

CVE-2026-143242: btrfs: zoned: fix possible UAF in wait_eb_writebacks()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143242

Introduced by commit 2dd7e7b ("btrfs: zoned: wait for extent buffer
IOs before finishing a zone") in v6.0-rc7.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ca411c7ad2c02ae65ae208a3f7483d6e0159c4f]
stable/6.18: [c5c4e275a5f95f016cd9a0e3cfda63f44b7a9234]
stable/7.3: [03b6dadd0fcb77b7ebcaf3a007f0880acb4844f5]

CVE-2026-143243: btrfs: zoned: only change active zone counter on
successful (de)activation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143243

Introduced by commit a7e1ac7 ("btrfs: zoned: reserve zones for an
active metadata/system block group") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e79f39fbeea78703ac389c67a810406fa09bc94]
stable/6.12: [aba46638426ee1739e86db61e4cc94559b5fb312]
stable/6.18: [a5639ba463867ad47bfab44e36c74cff0510d024]
stable/7.3: [46a94be3ce1600b7dca4be4eee32aaa0d8ea17e3]

CVE-2026-143244: ASoC: SOF: amd: guard adata->sdw dereferences with
NULL check in IRQ handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143244

Introduced by commit 96eb818 ("ASoC: SOF: amd: add interrupt handling
for SoundWire manager devices") in v6.9-rc1.
Introduced by commit 1f41bf6 ("ASoC: SOF: amd: add soundwire wake irq
handling") in v6.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [34ea81a7f284a13d825279fdede36b7f793f9936]
stable/6.12: [b0641053416dbe5f3589a3c64bb268592b898b4e]
stable/6.18: [22954ad665a1de71012fc5a37e3078ed44efb051]
stable/7.3: [c6b7786081211e49f62e553a01083f080a0907a6]

CVE-2026-143245: ASoC: qcom: x1e80100: recreate the headset jack on card rebind

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143245

Introduced by commit 6b9dc2d ("ASoC: qcom: Add x1e80100 sound machine
driver") in v6.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [704251f9dad3cb5f93ef64ff2d547868d42de319]
stable/6.18: [93e891850ce9ee92e788106341c18fc26591043e]
stable/7.3: [288b16c18650b715a48a5c7f2fbea8cbc9669887]

CVE-2026-143246: gpiolib: fix GPIO descriptor leak in gpiod_get_array()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143246

Introduced by commit bf9346f ("gpiolib: Identify arrays matching GPIO
hardware") in v4.20-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b2a161687acdc297aa91fec7fa0966b5aecf0d16]
stable/6.18: [5e22a760a23ee3298b525b1bc6b0647272d6bf4b]
stable/7.3: [233b889db63c316ec558db34ae15dcb4784dc39f]

CVE-2026-143247: drm/xe/svm: Preserve default PAT index when resetting
VMA attributes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143247

Introduced by commit 4a938d3 ("drm/xe: Merge adjacent
default-attribute VMAs during garbage collection") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e800602296e8668b4cf143fc12d7cee4b31e64aa]
stable/7.3: [2680ef1aca7d9d556dbacfbac0bb1f1087ad21e0]

CVE-2026-143248: drm/xe: Rebind BOs evicted before the first LR queue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143248

Introduced by commit dd08ebf ("drm/xe: Introduce a new DRM driver for
Intel GPUs") in v6.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b52dcc698250e08eabdc4554a6fdb4d6f909133f]
stable/6.12: [eccbc888a5e140dda2e1edbf2bf39dcb3e3d9ccb]
stable/6.18: [570da59019c13ddb780ab23ba784c079eb5373b1]
stable/7.3: [6f87a6fb3e8d10c956508c8d6c7caee45358ee56]

CVE-2026-143249: drm/xe/gt: Disable GT reset worker before engine teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143249

Introduced by commit 09c452d ("drm/xe/gt: Synchronize GT reset with
device unbind") in v6.19-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [31ac48502b2d2d953249c1cd1bf3d38667049a00]
stable/7.3: [9e50a0b90c3e9aa78226b66e3e3387133be704aa]

CVE-2026-143250: drm/xe/guc: Protect timeout handling from device unplug

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143250

Introduced by commit 6eb2aad ("drm/xe: Move hw_engine_fini to devm
managed") in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [78945c8c44bb2cfd6e5d2f762535efce0cefb086]
stable/7.3: [ae46556995d2c14397927e05310f9cbecdbaf9bf]

CVE-2026-143251: drm/xe: Prevent VF memory IRQ from accessing a torn-down engine

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143251

Introduced by commit 6eb2aad ("drm/xe: Move hw_engine_fini to devm
managed") in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [db58638d5d0531beafafa498cffa516779876ee5]
stable/6.18: [42c5a5fd254bc9c2b4ac62d06d5927b57fdfadeb]
stable/7.3: [44ec37a307ba1ae2505a239d5766daa95e58a7bf]

CVE-2026-143252: tracing/probes: bound symstr stores to reserved length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143252

Introduced by commit b26a124 ("tracing/probes: Add symstr type for
dynamic events") in v6.2-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [2fc0b3070d6d5dcecfed43cd0e62aa0fd4b4315c]
stable/6.1: [6baca9aac92dc31867551e452dc37b23b68bb1cc]
stable/6.12: [379aebf3249fe01ab2986fdf0eddf59bd814362f]
stable/6.18: [70f7db5d01498b73569e7bf2c4799557832e3b28]
stable/6.6: [ace82c940ef833bd2e713586286a133e76965039]
stable/7.3: [864eed53e970e9a46c4f315d7924bf1f987caba8]

CVE-2026-143253: ipv6: Check the Home Address option again before its
address is used

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143253

Introduced by commit 7938323 ("[IPV6] MIP6: Revert address to send
ICMPv6 error.") in v2.6.20.16.
Introduced by commit 70182ed ("[IPV6] MIP6: Report to user-space when
home address option is rejected.") in v2.6.20.16.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [30c71476d842b094651bd7712f6c8ee8716147d0]
stable/6.1: [b117aeff79acd0299d368c6fca1b78dd7b9984d4]
stable/6.12: [daf64f41011974ba76728684af72a7262f1ac2db]
stable/6.18: [e518f21c6299a5f356721c63cff88e19795e0b72]
stable/6.6: [fad291378e23f85781500897df58b8bee8a9a01a]
stable/7.3: [49bd10deaa055068caba14b21bebe2ca7fdc06b5]

CVE-2026-143254: calipso: do not charge request socket options to the listener

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143254

Introduced by commit e1adea9 ("calipso: Allow request sockets to be
relabelled by the lsm.") in v4.8-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b4a2cc6d748d3056a25812dcf5f5377a59afd02f]
stable/6.1: [fa716b516b0af3e211c3cd9d8a60939951ae74e2]
stable/6.12: [2c1dce211361249e311eaf8ed703e680fed3b7ba]
stable/6.18: [cd155dea914ce071014c5e84c216f2e971cf692f]
stable/6.6: [995b3e5443d30023e4fde2c75f0593832af04add]
stable/7.3: [36d5a01be1059c6038c8e0e177d94028ada9ae6a]

CVE-2026-143255: netlink: Do not call the unbind callback with the table locked

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143255

Introduced by commit 3de21a8 ("genetlink: Add per family bind/unbind
callbacks") in v6.9-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a36b9e205cb3c452ab96cc783e63465d466fe615]
stable/6.12: [8613af37b2c284d7fb87f491b39538990c732885]
stable/6.18: [ddcfde0e8ac1e2aeca46686328ee6c9a267794bd]
stable/7.3: [746ec3f31d9e182108418153ddc14a47a9cc4b85]

CVE-2026-143256: net/mlx5e: IPoIB, Fix QPN lookup race

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143256

Introduced by commit 7e7f478 ("net/mlx5e: IPoIB, Use hash-table to map
between QPN to child netdev") in v4.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [29066b0fc046a2965129a74325b98d9abb4647a9]
stable/6.1: [b3f07c8778ed2de4d7de2446ad2acccaec446787]
stable/6.12: [a51761221c8b0ddaf3b9978e9b40eff4d453b5e7]
stable/6.18: [c9e7401182593b3bb4942774c72a9bfa391eae04]
stable/6.6: [69583e1f66edf46d9e5db7eddf82ad8b94bc5ea8]
stable/7.3: [81baca189fc8455f025027d70cc6e412f2712f7d]

CVE-2026-143257: locking/osq: Fix unlink queue corruption

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143257

Introduced by commit 50972fe ("locking/osq_lock: Fix osq_lock queue
corruption") in v4.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [408b129aac48b574c0c9d11137a89eefba825d5d]
stable/6.1: [09ccc3c0359b9b2ce0a48fdbcfbd58f6b672a00a]
stable/6.12: [08348da38d630993de71315d29ba23485b2d3de0]
stable/6.18: [6f2ddd70c025d0972bb22671a8b1bf9a8017ab95]
stable/6.6: [5562ac44356e5177345e3f2cdf995064758423ea]
stable/7.3: [6dd9300aef781a17143b9dd17dcce92a2d7b194d]

CVE-2026-143258: net/mlx5e: TC, Fix double free of branch in failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143258

Introduced by commit f86488c ("net/mlx5e: TC, initialize branch flow
attributes") in v6.2-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [31f9b43a3bb3d2201eadd147440252d0912dab21]
stable/6.12: [4dfba871c220c3581dada988f6ba57104163111c]
stable/6.18: [46296baedd20ca100cdc2260415d02a65596e76d]
stable/6.6: [2e85950ab91efc1d2eee2058bdd581bc5220dcc7]
stable/7.3: [014272105371b140affcee740039cb5f6dc63baa]

CVE-2026-143259: sched/deadline: Fix this_bw on class change of a dying task

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143259

Introduced by commit 8fd2723 ("sched/deadline: Track the "total rq
utilization" too") in v4.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0c93e25ef11a9dee43f6076bd1f09771dc2b167e]
stable/7.3: [40e644b33189a8a592e6f3cb6518867a53099b29]

CVE-2026-143260: perf/amd/ibs: Fix kernel address leak via REGS_USER
and REGS_INTR

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143260

Introduced by commit d29e744 ("perf/x86: Relax privilege filter
restriction on AMD IBS") in v6.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b61c12527223423ab66891b2e8131da0d66537c4]
stable/6.18: [56c7ad9f9713d5a512523459d2538a872bcb18cb]
stable/7.3: [9194665da11308f62c184f5f3d0cc2c644b28e01]

CVE-2026-143261: libfs: walk offset directories in offset order

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143261

Introduced by commit b9b588f ("libfs: Use d_children list to iterate
simple_offset directories") in v6.14-rc1.
Introduced by commit f70681e ("libfs: Fix duplicate directory entry in
offset_dir_lookup") in v6.14.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [309f7a5585aeaf77d3d7c27304ac97e515447dac]
stable/7.3: [8f9c57090ef86832fc754602755e4467554d600f]

CVE-2026-143262: tcp: ipv6: free ireq->ipv6_opt after an RCU grace period

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143262

Introduced by commit c905dee ("tcp: Migrate TCP_NEW_SYN_RECV requests
at retransmitting SYN+ACKs.") in v5.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fafbc4051123d5459ea6950899cec08ed946e278]
stable/6.1: [25a6488645645a7730a4cc2035bd1bb081cf8a62]
stable/6.12: [929a2b016ba9ba9c859a65038e212d2ce0ceee36]
stable/6.18: [14f121b0dcd845b50bfc3baa98443f39c08b91af]
stable/6.6: [26ead4342b380b454b540b1eed78ef0b5d1dba11]
stable/7.3: [82378cf642bd722d552c200e40aca1596b12d132]

CVE-2026-143263: netfilter: nat: zero newrange before filling it in

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143263

Introduced by commit 2eb0f62 ("netfilter: add NAT support for shifted
portmap ranges") in v4.18-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1bb235aa409a4e5aeba6c748d953d948625b1e9]
stable/6.1: [7f8766ffa70fe3a1c844f468408c21e1db0c625f]
stable/6.12: [dcc24d3d97c99c9130f62553ef7a8aa32ec32f47]
stable/6.18: [c4488133c577485e0f3a0f3fdf61e944ca42c178]
stable/6.6: [351365a2d33f590ac8079f38353889d9b808508b]
stable/7.3: [3aee04b4d58cbe6b5e0a9c6d527a936b46f1348a]

CVE-2026-143264: netfilter: nf_tables: fix memleak when rule deletion
fails with hardware offload

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143264

Introduced by commit 63b48c7 ("netfilter: nf_tables_offload: undo
updates if transaction fails") in v5.5-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e95b3be75ae0652d40a48a210f0cf5197b3b3783]
stable/6.1: [10f0107db078d9fbfa32e5304d6aeed0a3e52555]
stable/6.12: [15e5fbfe4ed3150816895bf6309f2c7009f8464b]
stable/6.18: [27003b068c80a5c3887d0b615cecda8b454d0973]
stable/6.6: [1233f65821c4ae33c9eef0153c41c7c33fed4a41]
stable/7.3: [20fd0512514a3333395e52f1168e94b4a248a3d3]

CVE-2026-143265: netfilter: nf_conntrack_sip: fix OOB read in
ct_sip_parse_transport()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143265

Introduced by commit ea45f12 ("[NETFILTER]: nf_conntrack_sip: parse
SIP headers properly") in v2.6.26-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7af52bda65c0bbbf40894aa3df36ac1bb5697984]
stable/6.1: [c7ffd2352e386863ae68171574d6e4d7634384b5]
stable/6.12: [6b6e3d8f12ffb634984db9ed789f42732c5a534c]
stable/6.18: [aebdc62c364279d6c4e4adfcdd4501997e4c4c7f]
stable/6.6: [4675eaf033c62168c8672853340a2df5499e0a84]
stable/7.3: [4e8db7acf9431d6e16f33445a65c50c13ae04158]

CVE-2026-143266: netfilter: x_tables: check target name before accessing verdict

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143266

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [364b200285bb2cc518e3c5efe6591951c05b8e01]
stable/6.1: [8343c337122a60890de381494ee97674cc83e3ad]
stable/6.12: [f430dfe58e8c2d3eb26763f0b6147319e5f3387f]
stable/6.18: [bf18b0ec873c80e921d7955dc9ebcfa463264cfb]
stable/6.6: [feed7b89e674e81fc4b788d94cee28b4852a6d3f]
stable/7.3: [f865566da51a39ff4ead49ded3f79c03f32376a5]

CVE-2026-143267: netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in
nf_ct_bridge_refrag()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143267

Introduced by commit 3c171f4 ("netfilter: bridge: add connection
tracking system") in v5.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [683ff28ab18accb25268741a724645eee839d41a]
stable/6.1: [a4fadedb18f9d7205069ae2c6ad7c998554ef09e]
stable/6.12: [2b97b2a6caccfc73d09c3c567a58256e154ee857]
stable/6.18: [4566c74013490dd498dc6cd66e15d2ca20146a11]
stable/6.6: [c987cfe1e5afd75768f6c23faea9f82a2e1a9243]
stable/7.3: [a05186f106a42681539552edbda85c4c238b9618]

CVE-2026-143268: netfilter: nft_set_rbtree: check catchall_sync return
before queue_done

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143268

Introduced by commit 7d259f0 ("netfilter: nft_set_rbtree: prefer sync
gc to async worker") in v6.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [1cec19d70bc282a8e7f7c42697d44046f60dc506]
stable/6.18: [2fbe0697b5ac389c1ecb6ae0203d740a3ae0b073]
stable/7.3: [9c5fa02bd32b97ed9cda14601a0cc8e497822685]

CVE-2026-143269: tcp: initialize send sequence numbers before deferring TFO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143269

Introduced by commit 19f6d3f ("net/tcp-fastopen: Add new API support")
in v4.11-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [57889a8f6d49fc153aa0017d13086ab736567f8a]
stable/6.12: [916558a87f1bd163562cad85af1e75f088306abf]
stable/6.18: [271bf19715a67762ff16b27d58b0a42d0e99f231]
stable/6.6: [a43bb30dabe23cfa9d3c9704a0bb79369626be11]
stable/7.3: [7a66771cf858dc547518cf3bda60c0bf8e90f39f]

CVE-2026-143270: net: bridge: disable MRP ports before the FDB flush
in del_nbp()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143270

Introduced by commit 6536993 ("bridge: mrp: Integrate MRP into the
bridge") in v5.8-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [37dfd0efbfffc20a57e41c2eb349ac49b1ca1ff8]
stable/6.1: [e415b41e137bfceddd3605292d883e0a735c7187]
stable/6.12: [55dde2d87b03dc30f983c6966dcc100ff5d992d6]
stable/6.18: [2aebcdfe5fe8c35baa9f32014093c848cfafffce]
stable/6.6: [366f28b0e22029cba685cc9080c79881d152c7ab]
stable/7.3: [df3390c2f9ef17a5916905df2abe9a1f236e483f]

CVE-2026-143271: bonding: fix missing down path on speed/duplex
failure after FAIL->UP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143271

Introduced by commit 1899bb3 ("bonding: fix state transition issue in
link monitoring") in v5.4-rc7.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [a76ab5e733b41dede6f238a691eefb4374f99f79]
stable/6.18: [8d18da495c8ba945e774327bacbb33aef12bbd7f]
stable/7.3: [9852b6b0e681277c47dfd18ed0dc65c1ccb7d0db]

CVE-2026-143272: ip6mr: Serialize multicast router socket ownership

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143272

Introduced by commit d1db275 ("ipv6: ip6mr: support multiple tables")
in v2.6.35-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6b41de4dd9f2d6856d8d8d292348f7961034152]
stable/6.1: [97c8519c8ae70d25f0c2ff5ad3ac50fef939f83a]
stable/6.12: [3ebf0303d121825f2cff9d050b6e4f8a6b85214d]
stable/6.18: [0978e904f7e1470f793a6d095a5413a47b31a7df]
stable/6.6: [f61edf0ae96e74bfbc8eb28a5505f79dd93463ce]
stable/7.3: [f9ca379fec83686acc41e97ee714c99544abbc16]

CVE-2026-143273: net: 8139cp: keep Rx masked while NAPI is scheduled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143273

Introduced by commit ab1e7e1 ("8139cp: use napi_complete_done()") in v4.11-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [547b1ae5ec50b7d81b05b4219e0db7e56279d65f]
stable/6.1: [370c3e8fcdf77e313e316b6469221d3878d209dc]
stable/6.12: [4f7cde5c0328462940c5b6a8f9b27f1d589bb0b7]
stable/6.18: [e6fdd6e2cb7c0f42dd11b5b90947eb006742b6c2]
stable/6.6: [7902e691255219a08f5a55bfd526355ca98c1a30]
stable/7.3: [2396429ea7c1f9c0a6c2d2c5adb19f66d025eff9]

CVE-2026-143274: Bluetooth: L2CAP: Clear request identifiers on
incoming LE connections

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143274

Introduced by commit 27e2d4c ("Bluetooth: Add basic LE L2CAP connect
request receiving support") in v3.14-rc1.
Introduced by commit 15f02b9 ("Bluetooth: L2CAP: Add initial code for
Enhanced Credit Based Mode") in v5.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [15a80cc8263abd50132a05d1b06824de8e28abcb]
stable/6.1: [ab5a7dab8a0be65899a47f57594366feb9eb7698]
stable/6.12: [4fb1d399e2f4fb7d134a967b065db5ee214a8623]
stable/6.18: [dab5b55deec1cdbb874dac3ef6dd80f5f1ce111d]
stable/6.6: [6c1f14fd0b259d1b604a3b94fe8bcfcd45bf742e]
stable/7.3: [2b050a1a00737e83f50893be0b33b9062c942626]

CVE-2026-143275: firmware: cs_dsp: Fix memory leak on
cs_dsp_power_up() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143275

Introduced by commit f6bc909 ("firmware: cs_dsp: add driver to support
firmware loading on Cirrus Logic DSPs") in v5.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [39d31f76ad1b12f1b5e6ef4c15f89e6b3c3f603a]
stable/6.1: [2799295acbe481c8e4c000ce6410ca7e50392035]
stable/6.12: [659a3915ef934959948f5a8c04201cffddd82e8a]
stable/6.18: [dbd74a69f1d0cbd7737cb928d806e6f5c3ff4e73]
stable/6.6: [b6540078731fd4d70c38175db6f4b2ee91e2077b]
stable/7.3: [ea5b9ec37ad52c358a7c8ebfcd04e8fdd8a2a365]

CVE-2026-143276: tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143276

Introduced by commit e994b2f ("tcp: do not lock listener to process
SYN packets") in v4.4-rc1.
Introduced by commit 079096f ("tcp/dccp: install syn_recv requests
into ehash table") in v4.4-rc1.
Introduced by commit c905dee ("tcp: Migrate TCP_NEW_SYN_RECV requests
at retransmitting SYN+ACKs.") in v5.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8e069fd3fd396b89af417e50b359bc9892dd41cd]
stable/6.12: [dd1d465e520dbe4c9dab2b3bac145e17ca3f3f9a]
stable/6.18: [3526fa03ae1e5a8f3107af2df4b1dbf9d035c560]
stable/7.3: [e417824c090f3e6aaa9379092b92a79830218166]

CVE-2026-143277: ipv4: Call rt_add_uncached_list() if !do_cache in
ip_route_input_slow().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143277

Introduced by commit f5a0aab ("net: ipv4: dst for local input routes
should use l3mdev if relevant") in v4.10-rc3.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4019af3afd72864ec6abbfde2d76e416a64456c2]
stable/6.1: [ce359fab26d4f1cd2a68e73b7e970c0627930765]
stable/6.12: [820cb0f091d167401c615db0c4ce7ec8e71cbaa4]
stable/6.18: [d3b2fe088593787020faf7c9f34b0755a5a29e16]
stable/6.6: [758f8b65e4bf02ec41ced5f4213bc35f9d7119b2]
stable/7.3: [5103f07ded158f10f85b61f144a78314a7a51994]

CVE-2026-143278: ipv6: Flush rt->from in rt6_uncached_list_flush_dev().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143278

Introduced by commit 93531c6 ("net/ipv6: separate handling of FIB
entries from dst based routes") in v4.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a0fe1a3f390a75152c7395fdf63fc39da77d7838]
stable/7.3: [20c6a7d4a4c9fe019f065d546d01b8d6c72df000]

CVE-2026-143279: cpufreq: Hold the policy write lock when changing boost state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143279

Introduced by commit 218a06a ("cpufreq: Support per-policy performance
boost") in v6.6-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e6f50e602e373583423654ec000cad8b8d08f7bc]
stable/6.18: [181aee5f26ecc8d5654c2ca43862ef669b044302]
stable/7.3: [5a4d0d190f210073e3fed6e876ffcb7cbd677b72]

CVE-2026-143280: erofs: treat files shared by inode_share as stacked

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143280

Introduced by commit 34096ba ("erofs: support unencoded inodes for
page cache share") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7c26dc33ea7bb677db294bfb4e58d4207477c9e3]
stable/7.3: [601a36d10b39329b7dedf4f9d362db2d9584cc65]

CVE-2026-143281: nvmet-rdma: disconnect a queue on device removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143281

Introduced by commit f1d4ef7 ("nvmet-rdma: register ib_client to not
deadlock in device removal") in v4.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a4387799d4228866dc1746b466cd17e1c638d050]
stable/6.1: [59295e31be968834537301f01a9682d80c74a8ef]
stable/6.12: [214fbe97702b258d19f16768b9f9c41dec3e52a3]
stable/6.18: [3e048e411f2c638adfac1291775be3becd90222a]
stable/6.6: [800f5aef12c80d9f43e2a1595b07f46e22baaef7]
stable/7.3: [157964fe20203b4f0b88afdd3a83c278143728f5]

CVE-2026-143282: nvmet-rdma: queue the release work under the mutex

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143282

Introduced by commit f1d4ef7 ("nvmet-rdma: register ib_client to not
deadlock in device removal") in v4.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [80095787f776967361cca76357f19e5445e0cd75]
stable/6.1: [3ce33d028299b7a565139f51dd0c1b29285f58f4]
stable/6.12: [82aef3f6b2b452493fb492d8fd26dfd5f0e4a983]
stable/6.18: [84afc77892aa3913176e16dfca971ac9acc81252]
stable/6.6: [e5761f57c03d21aec5cd2ab971caf060c2b6946a]
stable/7.3: [2b8b2393dc2cb5288a73151554482af824b9c6e7]

CVE-2026-143283: nvmet-rdma: take a device off the list last

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143283

Introduced by commit a3dd7d0 ("nvmet-rdma: Don't flush system_wq by
default during remove_one") in v4.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86ae3841aea4e29d7ac08d5614ca3823dc8dfbc9]
stable/6.1: [50804ea5490dca267065fe2d6a5a81abd3c0f3ce]
stable/6.12: [a8da043f51148150525917dacd82a1144a0f566d]
stable/6.18: [936416dc7788c3772aaeaa740bdd1d575f60a696]
stable/6.6: [a60d8f957c0ff55ac7f3034b61fc8fed967df237]
stable/7.3: [4260713a910c2a1b6b048ed22571fcf3b9cbe410]

CVE-2026-143284: nvmet-tcp: limit the connections accepted per work run

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143284

Introduced by commit 872d26a ("nvmet-tcp: add NVMe over TCP target
driver") in v5.0-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a029f1b2fb13e6ac6e1c2f27fba1d80b6e7cac51]
stable/6.1: [132bdddc21383e2005f547a30cd4d3bca1d6c934]
stable/6.12: [4dda165b2d464b705d55db0c661b4f8d39fe4031]
stable/6.18: [01d715f6eec645265751d6174b0c6344a85b9ae8]
stable/6.6: [ca613748fcaa868e88099f54eb769119c307332c]
stable/7.3: [1f9b5f3a4c149a0075e7aa047ffbdbf1a14ba91f]

CVE-2026-143285: nvmet-rdma: disconnect only established queues

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143285

Introduced by commit f1d4ef7 ("nvmet-rdma: register ib_client to not
deadlock in device removal") in v4.13-rc1.
Introduced by commit fcf73a8 ("nvmet-rdma: fix use-after-free when a
port is removed") in v5.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [000a9f4492abad6008682b55571ddc31941963e3]
stable/6.1: [eaae64be24072faf4bf12cecc4b5e289a5f1886f]
stable/6.12: [054422b7a4be8876d030dc268af59c3c2ee6e732]
stable/6.18: [374e2091897e4026e0d8e5681cfe2edd6c00885c]
stable/6.6: [38e5324b72852ddff521b4b864447cc222024de7]
stable/7.3: [5742b12229f3a1e7a48e8028a54c339cc5b8b638]

CVE-2026-143286: nvmet-auth: keep the old keys if the new ones fail

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143286

Introduced by commit db1312d ("nvmet: implement basic In-Band
Authentication") in v6.0-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [41ad4af45ac90259c652135b24539a08a92a7491]
stable/6.18: [2ed9986acc34ff5c4ad1233f594e178e86d523fd]
stable/7.3: [2c418b63b23b8c3c9fa55591814a31673556d0da]

CVE-2026-143287: nvmet-tcp: ask for the TLS record type on every receive

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143287

Introduced by commit a1c5dd8 ("nvmet-tcp: control messages for
recvmsg()") in v6.7-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [77f72de389e3774dc95d7cd03a98a73e47013abd]
stable/6.12: [5da2134d6d82518a68d8682d697cf00a021afc05]
stable/6.18: [d1dc307c7e98a0111bf26c947319e32a9e8cb146]
stable/7.3: [31bc1461961ceb4a3df33a7560cf4a2c77e9d1ff]

CVE-2026-143288: nvme-loop: delete the controller if a reset fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143288

Introduced by commit d09f2b4 ("nvme: split nvme_uninit_ctrl into stop
and uninit") in v4.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bc2170d365861d29dce20f982093873baad09804]
stable/6.18: [632b266fed6f3075aeb3d12758aaac6e89dcafa1]
stable/7.3: [5a58596dddf0872e66646c0f8be95f0e6ea283a9]

CVE-2026-143289: ipmr, ip6mr: queue netlink route queries out of band

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143289

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Introduced by commit 7bc570c ("[IPV6] MROUTE: Support multicast
forwarding.") in v2.6.26-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [787268686c64be60023743b527645a907e38ccca]
stable/7.3: [ea7c82feb7a5365c35e2b0ac1bcb78e312410426]

CVE-2026-143290: net: ethernet: mediatek: preserve sibling PPE bindings

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143290

Introduced by commit c4f033d ("net: ethernet: mtk_eth_soc: rework
hardware flow table management") in v5.19-rc1.
Introduced by commit 33fc42d ("net: ethernet: mtk_eth_soc: support
creating mac address based offload entries") in v5.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [34cc22a9ce6ae0228dcd09a57df23aea62e22b04]
stable/6.1: [886032ef801224f8d9fd987dac1b6b57e0cd0310]
stable/6.12: [c8b73a23591ca175d6cb088d4bfa608fc64e58e7]
stable/6.18: [7b6bebc2465224023289abb268b32651c49c6b2f]
stable/6.6: [6bcef1f17b5ff3ced3f3022867b0a83342bfa639]
stable/7.3: [5e6438c362d527bfe10b4a472f0ca0bd6435857e]

CVE-2026-143291: can: dev: can_tdc_fill_info(): don't read automatic
TDCV if interface is down

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143291

Introduced by commit e8060f0 ("can: netlink: add
can_priv::do_get_auto_tdcv() to retrieve tdcv from device") in
v5.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f5128a76726105f398d7ee70ee523dd4f68d62f4]
stable/7.3: [6a64bb3dc5284db14a5603156a919a48c732c3f9]

CVE-2026-143292: tcp: wait for TIME_WAIT teardown before freeing per-netns ehash

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143292

Introduced by commit d1e5e64 ("tcp: Introduce optional per-netns
ehash.") in v6.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [647b81ddefc6364290e67bf33c89d54971f8995e]
stable/6.1: [440316165e193843d93b5dfa2724b8a0a6b35d26]
stable/6.12: [068877fbd13041f01b9c20687a82c0773158b200]
stable/6.18: [3f4e42618b5c2cbeb4e36a7b7fb1047cced39bce]
stable/6.6: [3549a8e635fb6374bae74df61aaed6468214c861]
stable/7.3: [0a987038ea68d3c14ea905c817855b2e58ace158]

CVE-2026-143293: virtio_blk: freeze the virtqueue layout at probe time

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143293

Introduced by commit 0989c41 ("virtio-blk: add num_request_queues
module parameter") in v5.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d53c1a12ff1cfdb12770ddcfdf5603915d0ba0d8]
stable/7.3: [7efa36da3a581ab93fe4f20333e4c5f44f518e43]

CVE-2026-143294: zloop: reject mismatched conventional zone files on restore

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143294

Introduced by commit eb0570c ("block: new zoned loop block device
driver") in v6.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [09c2e203e0ea8b68e7c9500401fa0ab60baf1a9d]
stable/6.18: [802c1a8b503708aca86ba1e180d407ef530dc45e]
stable/7.3: [e8cf9ee52705642317184804acff781c9fd0727e]

CVE-2026-143295: block: partitions: reject GPT entries with
starting_lba > ending_lba

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143295

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7e3801d12ebabaa3db6e2685ccc80b6e6f6d1ff7]
stable/6.1: [b596919e3a25afbe5d78ee6987e12a5f8c980a6f]
stable/6.12: [4e8faf6e16e77854ff6c594565387d5ed1ff3fb2]
stable/6.18: [01a81e1de660c69e8ec699c5cce16984ce8bc940]
stable/6.6: [ef6ab986dbaf18941fa12a8ecb44a8c216bc4593]
stable/7.3: [c48b839c32a3f45e1cdfe86ab21be2585f3420bd]

CVE-2026-143296: virtio-blk: Fix zone append sector reporting in
batched completion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143296

Introduced by commit 95bfec4 ("virtio-blk: add support for zoned block
devices") in v6.3-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [08a6572441a4e646c96c2b8d8ead9eea0e458332]
stable/6.12: [ac7b89b0f158bb5a594163fdfddb34f22354f2df]
stable/6.18: [a49d928ff0ff5f9aed7f04344af02d9fac732fb7]
stable/6.6: [b22f364d856469afbc73664de83293865d5a4431]
stable/7.3: [f593b1e6e6a556bc769f8d1b82952bd953eb2233]

CVE-2026-143297: blk-mq: reset queue state on scheduler teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143297

Introduced by commit 4d337ce ("blk-mq: avoid to touch q->elevator
without any protection") in v5.19-rc3.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3a9892bca4dd0182db61702e131cad569b1d71e6]
stable/6.18: [c1680f84fff9a0d4ca4ba8c459b3e14c46f1b016]
stable/7.3: [98bf8743f89b64e90cf57f41339b704ce7196ccd]

CVE-2026-143298: vhost-scsi: fix page reference leak in misaligned I/O fallback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143298

Introduced by commit bca939d ("vhost-scsi: Dynamically allocate
scatterlists") in v6.15-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [058fc59326af3350c6e830858e56d2aeecabe0a2]
stable/6.18: [44ad9732ef903b64caf87e79ce07bd26f49b4dc6]
stable/7.3: [7738c87c414ed16c8e5daf6d3b96cf2f9e613dbc]

CVE-2026-143299: virtio_ring: use shadow flags when detaching split descriptors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143299

Introduced by commit 72b5e89 ("virtio-ring: store DMA metadata in
desc_extra for split virtqueue") in v5.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e498eb93f961db1a1dfdabd373500f0d4019c9a4]
stable/7.3: [015e69a1d74eefffdb9badbed7c922cb57cd9592]

CVE-2026-143300: vhost-scsi: validate event queue descriptor direction

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143300

Introduced by commit a6c9af8 ("tcm_vhost: Add hotplug/hotunplug
support") in v3.10-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3d8c5b714c186d08c8fe8c8cfd1f9b89525ab067]
stable/6.1: [0f2fa2e17e9a2adee170c4aa200aef4b0cdba92a]
stable/6.12: [60d68a71b95b86c68b52a6eb2cabd9cf946160a7]
stable/6.18: [ae92ca09a20cde6404c231d9790c3db8a5d4b7cb]
stable/6.6: [f384a8d01ddc3afaf6beb99bf72d713e4d404e05]
stable/7.3: [1b5fe4af3f29146eec764f5c40175056d69f8bbd]

CVE-2026-143301: xfrm: iptfs: fix skb leak on error in __input_process_payload()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143301

Introduced by commit 6c82d24 ("xfrm: iptfs: add basic receive packet
(tunnel egress) handling") in v6.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [64e45ed926cdd017c9816c8006d9117a7194c7e9]
stable/6.18: [ca89b6165034e1e935cdf465a78b22e42cb91b74]
stable/7.3: [0a6ee97ea602e4983229ba3295c088163136b8d3]

CVE-2026-143302: vhost-scsi: do not count PI bytes in the data length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143302

Introduced by commit 9f977ef ("vhost-scsi: Include prot_bytes into
expected data transfer length") in v3.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1f5bc40e33d8b3e5e3b89047956099b0c19f1d3d]
stable/6.18: [54d08cd013c1777bccb43c1c27a81c51f39b3ef5]
stable/7.3: [c4e6a85413f76a2152679567c59aef5168ea9d09]

CVE-2026-143303: mctp i3c: Fix locking in an error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143303

Introduced by commit 2d2d4f6 ("mctp i3c: fix MCTP I3C driver
multi-thread issue") in v6.13-rc7.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [750eb5ab457e62e221a9c8521e2274f14c85b387]
stable/6.12: [052137494752eb5281a38030250c8b989c62099f]
stable/6.18: [f3e4b795f381979f8805321ef30a0dd389518529]
stable/7.3: [d3d8e7e445634f324c6597908075ca98bf0af033]

CVE-2026-143304: wifi: nxpwifi: bound the TLV lengths in the 11AX_CFG response

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143304

Introduced by commit 73b01e5 ("wifi: nxp: add nxpwifi driver for
IW61x") in v7.3-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f17e2eda1630ab375ac71a91252694a485addef7]
stable/7.3: [be44e671393848ef95c720e553e7698c738f5117]

CVE-2026-143305: bpf: Propagate scalar precision through stack arguments

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143305

Introduced by commit 0f6bd5e ("bpf: Support stack arguments for bpf
functions") in v7.2-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d537252cc8a53b6ed6a3e7d0d895cb1cdd3ba42c]
stable/7.3: [6648daa69c802b096a22922c87cbd6dca4bb766f]

CVE-2026-143306: bpf: Emit timed may_goto for JITed progs only

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143306

Introduced by commit e723608 ("bpf: Add verifier support for timed
may_goto") in v6.15-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ddffb57b36239e84b8224b12e34b87f6031b29c]
stable/7.3: [4373cf52166e170c8e4f24919240fbc6d8d346ab]

CVE-2026-143307: Bluetooth: validate retained LE Set CIG Parameters
command length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143307

Introduced by commit 71e9588 ("Bluetooth: ISO: use correct CIS order
in Set CIG Parameters event") in v6.4-rc6.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [ed4d302af778b9e2ead28134a2196c09a4ad248a]
stable/6.12: [82625cebeac8a58d72e39dee80d5656c36d49cb3]
stable/6.18: [5e46649ea03af491739905bc7a3102ee523a434a]
stable/6.6: [0d9518ff32c61aec8aa139154d87e0ccab1ea52f]
stable/7.3: [3ecf360ec91ddc6c924d48b8b6e9fed35a2c9d20]

CVE-2026-143308: Bluetooth: validate retained LE Create CIS command length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143308

Introduced by commit 26afbd8 ("Bluetooth: Add initial implementation
of CIS connections") in v6.0-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1eb52f35fc8fb06ab7f2973fff29cba81f96b947]
stable/6.12: [3448d02cd2ed08f2c42356a435ebfcd7e8313264]
stable/6.18: [8b9301941835e5415942ab3c666b9d09d9ccfbfc]
stable/6.6: [0c88eb367e640dbc373d716082b8c576811504e0]
stable/7.3: [fd56be1b68e9811f710cb0e23989c2bcb352570b]

CVE-2026-143309: Bluetooth: hci_core: Initialize advertising RPA work only once

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143309

Introduced by commit a73c046 ("Bluetooth: Implement Set ADV set random
address") in v4.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a7c5c18b7cc30dcd2a9ae5a0fb38378d3998417e]
stable/6.1: [d305789802a792374f50ffdbd6499bc4368c6ef5]
stable/6.12: [08e223aa36d5f5d5f9c36c2546ccdc116d9c99d8]
stable/6.18: [7aed583791682e03db1e0f1e6eb0a1c968330d0b]
stable/6.6: [5a7b608abd7196458dfc727a5777f4429af49bac]
stable/7.3: [1b8a7dcd921603b1aa206be54cec42e2a45b31e8]

CVE-2026-143310: Bluetooth: hci_sync: Copy the resolving-list IRK under RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143310

Introduced by commit e8907f7 ("Bluetooth: hci_sync: Make use of
hci_cmd_sync_queue set 3") in v5.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9ff737119177a6c1ce6083ef8c0fc06355f11869]
stable/6.1: [231c8013bfaf6867faf89f254b6caf74270abeb3]
stable/6.12: [08ffd6579dea0c2f182a06b228dac87f49705771]
stable/6.18: [ce34273031603fb755fb352c134ce9c0a621b3f1]
stable/6.6: [14e19844d97c2ba35e2953dfbb925ed9491123a9]
stable/7.3: [3107440d0fd075c6a12292421cd970454ab95dd7]

CVE-2026-143311: Bluetooth: SMP: Protect LTK encryption with RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143311

Introduced by commit 988c599 ("Bluetooth: Use the LTK after receiving
a LE Security Request") in v3.2-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [add463a65802bb117e4a17b8c00d747fa70399fc]
stable/7.3: [82e4991c747bf17247795d579a768e29b9d623f0]

CVE-2026-143312: Bluetooth: SMP: Protect link keys during LTK derivation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143312

Introduced by commit b5ae344 ("Bluetooth: Add full SMP BR/EDR
support") in v3.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ebc4f217c1fbe8364b5ef2ad8e3a8e9a1b2701a7]
stable/7.3: [d4c257ffbad059e17eed623bf84708793fe0fc55]

CVE-2026-143313: Bluetooth: hci_core: Keep link-key filtering inside RCU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143313

Introduced by commit 600a874 ("Bluetooth: Implementation of
MGMT_OP_SET_BLOCKED_KEYS.") in v5.6-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [281ddc4e01ab54cab07995f2a1b72cf81bf90eb5]
stable/6.1: [d8d4310e4c7e1a146056d703fd14cab326f3ce8f]
stable/6.12: [3bda129d475b42d36bfc872d2b607b52057fe184]
stable/6.18: [7ba681875c88166cdf83020750aaed771fde39e3]
stable/6.6: [b73341e6e074a34cda3168ef3d7eea4fcd3889c4]
stable/7.3: [f30f763d43ffa614e431d8733bb6f8460f14cab0]

CVE-2026-143314: Bluetooth: hci_sync: Protect resolving-list lookups

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143314

Introduced by commit e8907f7 ("Bluetooth: hci_sync: Make use of
hci_cmd_sync_queue set 3") in v5.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f05bd61a3213613de7848c8df2865492d5225023]
stable/6.1: [929f34e72d90397bae15c3c38de7bcda9e3c232f]
stable/6.12: [82faac4f3a4a21c1d452a72a1d9f7895982b20ba]
stable/6.18: [f3d4347def6bf2196b2d01ae8ae1ff8d7e8381c5]
stable/6.6: [00ed567dc32581692a9fccc74ae93d73ec188a32]
stable/7.3: [553700d685448f63f2d50622b68f1dff81e0bdf8]

CVE-2026-143315: Bluetooth: hci_sync: Copy the LE accept list under hdev->lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143315

Introduced by commit e8907f7 ("Bluetooth: hci_sync: Make use of
hci_cmd_sync_queue set 3") in v5.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [674006912777747170ad70d7727804ad4f2d047f]
stable/6.12: [f08480cad352f560781dfd26194150deec3d6039]
stable/6.18: [d2c150bd9460f0df9359174fe89f68f36692f8c7]
stable/7.3: [f18a5502805a29ce6a0d314031a83a4d3869483d]

CVE-2026-143316: Bluetooth: L2CAP: Hold incoming data until encryption
key size is known

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143316

Introduced by commit e3f6a25 ("Bluetooth: Use actual encryption key
size for SMP over BR/EDR") in v4.2-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d005ded2cb14531c4d4ab5d02383407c75dbee6]
stable/7.3: [798e4ba5822dfe707527c0050c8f55db332355cf]

CVE-2026-143317: Bluetooth: hci_event: Clear explicit connect state on
LE connection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143317

Introduced by commit 6cd29ec ("Bluetooth: hci_sync: Wait for proper
events when connecting LE") in v5.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f5cd268af1c6f87fb3847e98274e22b8c6324aa4]
stable/6.1: [408acda0453a426d78074c5dcb74192d4f786a0e]
stable/6.12: [ef83bcc30255bdf387bb494aeb319f42b2465160]
stable/6.18: [1a32036f4e0d490fb39ad800a0e825e9f7c131a7]
stable/6.6: [4ed9cf7e5d8398371d74417595c0c551a4766b48]
stable/7.3: [bc0f66fb717ef24ac0de2259ce2b01321d7368cf]

CVE-2026-143318: Bluetooth: hci_core: Fix queuing rx_work while
workqueue is drained

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143318

Introduced by commit 76727c0 ("Bluetooth: Call drain_workqueue()
before resetting state") in v3.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19b4e5701712f74d005cc66a36374559e8dfd281]
stable/6.12: [87ef531152846149fc869a271fe57ff67de42ecd]
stable/6.18: [f71ca96adc16bedb27f110291edbf2dc75bcf848]
stable/6.6: [c2ecd8b534bea3bce35abaddfe56a0311b6bd459]
stable/7.3: [400485e80568b395bcf4ec94e6d85aad9aa7d162]

CVE-2026-143319: Bluetooth: hci_core: Initialize IRK before publication

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143319

Introduced by commit adae20c ("Bluetooth: Convert IRK list to RCU") in
v3.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0cf5a24cefeb629876bd15d668ff062c8655e28]
stable/6.1: [f9ac624c7d314ec88dd8cf93aade2fb588b46caf]
stable/6.12: [af00aff64601baa15f40474b827487d547623a20]
stable/6.18: [04ecec80d34454fedbb6c0e53a2611523c6f0b76]
stable/6.6: [547572e6c356da3bbd73a69e8bfd84e87d9ad13e]
stable/7.3: [2c1eff1ee9d3f6ff3f063952429993edbf2bc97e]

CVE-2026-143320: regulator: mt6363: Use 8-bit register values

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143320

Introduced by commit 3c36965 ("regulator: Add support for MediaTek
MT6363 SPMI PMIC Regulators") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7318d3833067e4edb7c2a9bc244e8818b1597ff2]
stable/7.3: [cf13b22ab76265e3db21b77fa689542b6d5a82e5]

CVE-2026-143321: bpf: Don't trust pointers spilled in slots that a
callee can write

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143321

Introduced by commit bf0c571 ("bpf: introduce forward arg-tracking
dataflow analysis") in v7.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cdefba74b53fb9b482355ebde1654800aea45dae]
stable/7.3: [6420b2a5fc52ed075bf9ac3841ba4a073a2be1b9]

CVE-2026-143322: ASoC: meson: axg-fifo: request the irq with the clock enabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143322

Introduced by commit 6dc4fa1 ("ASoC: meson: add axg fifo base driver")
in v4.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82fa7bfab6b961a03d6575348334e0ec15fdc712]
stable/6.1: [749ecaa43cbbd61c4293f2682305289bb895a555]
stable/6.12: [b3305778691445740101a0e75643714789370739]
stable/6.18: [982f98d4c6581e32ff05f3c9b2586231318e6cf3]
stable/6.6: [b581cf6a819ea1ebf7b6d655478459d9c2057ca3]
stable/7.3: [e3a26e033d352c085f02949f200f98274f37f847]

CVE-2026-143323: sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143323

Introduced by commit f0e1a06 ("sched_ext: Implement BPF extensible
scheduler class") in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4c2e0751d5e6d181a5b9b2a8ada869b5bee66a83]
stable/7.3: [d4d807353bf3760122340065bad5a2d0a86c06a9]

CVE-2026-143324: bpf: Don't move a MAP_FIXED address in
arena_get_unmapped_area()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143324

Introduced by commit 3174603 ("bpf: Introduce bpf_arena.") in v6.9-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [92b5ce3ca5b7c641e2678f92419aa7833951bc9d]
stable/7.3: [c6850945f8da9bc4940b2b1079cc130c0225b31d]

CVE-2026-143325: gpio: mpc8xxx: Fix potential use-after-free of IRQ domain

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143325

Introduced by commit 257e107 ("gpio: mpc8xxx: Use
of_mm_gpiochip_remove") in v4.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9e4b35c95fede87bad36f68b7ff1eae94ea6b910]
stable/6.1: [350a1ace5f2394ffc0ab3e53ad18419ae5063048]
stable/6.12: [6d4d163ac20c4382d9b7997d20eb72412554acad]
stable/6.18: [8c036eff499654a4f109b1a64fc0c1687c81842d]
stable/6.6: [aca9b9c857d292ec09f05cc5abbb423c33b215d3]
stable/7.3: [e1618627070c70b3f7f1380d0dd4c8007c75702f]

CVE-2026-143326: net: sparx5/lan969x: release the in-flight slot of a
stale TX skb

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143326

Introduced by commit 70dfe25 ("net: sparx5: Update
extraction/injection for timestamping") in v5.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [873363ac591a1774aa3ced84f7ea3d93a3eb9b07]
stable/6.1: [457f57119eb4778bba0aea5688ca33aa53f6a4f7]
stable/6.12: [ee798a8e98c6b462f0fd1887f4595867cd6ce260]
stable/6.18: [6e80e4d9439d05652b732ccd780c4504790bd51a]
stable/6.6: [b7934bd2aaab716ca1e1ac27a6d678a762ac0a4d]
stable/7.3: [9ac888dbe7f134760dd3d9206ee0ae3d41b83fd2]

CVE-2026-143327: regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143327

Introduced by commit 0caecaa ("regulator: qcom_spmi: Add support for
SAW") in v4.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [053c50a7052549aab0d310ad505947db3e211592]
stable/6.1: [6589e39724ad7918d884a6380b220972be7e7ab1]
stable/6.12: [4f5efee8617f190ff060bbcf9eab17c3e8ab60fb]
stable/6.18: [0f4c94dc92957cc60d39c806bba051b52124aa86]
stable/6.6: [1d1a9ae5c8a9cb4e2cb3bcdedc919b42159ae5e5]
stable/7.3: [7d5c860fa783c09139c47b597926b5eb165a9920]

CVE-2026-143328: virtio_blk: Reset device on probe error paths after DRIVER_OK

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143328

Introduced by commit dbb301f ("virtio_blk: add error handling support
for add_disk()") in v5.15-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f4f6e9a9cb349003d333f0776de94f12ac95b8d2]
stable/6.1: [967d8e8b6916418c5465d82abcffabd2ac9f1fcf]
stable/6.12: [475d310202fdb0f73dccfc1dd7a5d6a02b3377e9]
stable/6.18: [8cd9a096158f21d21e2e9cdc4f92bc93b6a5c0b8]
stable/6.6: [6c641b7c646be81dcf6c165f47919d204887f3c2]
stable/7.3: [fc9fa365deac82a40fbc44863e62366f25af5f96]

CVE-2026-143329: vduse: avoid infinite loop when no affinity CPU is online

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143329

Introduced by commit 28f6288 ("vduse: Support set_vq_affinity
callback") in v6.4-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cf0a5805d43236e308f14188f9737ddcf83fb53a]
stable/6.18: [373185bdfb886a01b404ac10c4d2d5a92f3c04cb]
stable/7.3: [9a323a3ef0bcbae72bf2593058c029ba09dccbba]

CVE-2026-143330: vhost-vdpa: drop the parent's vq callback before the
call fd is released

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143330

Introduced by commit 5e68470 ("vdpa: Add eventfd for the vdpa
callback") in v6.4-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [c9c1c1b7b31fc8b9a5d6c04f5f0ae647d081a39d]
stable/6.12: [d858ed79baa30067df6fafcbc794da9afedbe9b6]
stable/6.18: [c906bc29f4caf64546b042a563e9853b2d9f6b0e]
stable/6.6: [20ac43088b446a4c20e6ea4db265ce62fa821375]
stable/7.3: [3cb11ec94e2476feee0ce108091b44954da74ace]

CVE-2026-143331: vhost: reject invalid IOTLB update permissions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143331

Introduced by commit 4c8cf31 ("vhost: introduce vDPA-based backend")
in v5.7-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b179f21d2d8a60ede29a00472bffdefb0284ef39]
stable/6.1: [90537fcb43da2c116b9941d1708bc1d63a93873f]
stable/6.12: [c2a73d5a4ced9d714591c2f7dfeaa28efbb122ed]
stable/6.18: [a042fbd163243f58845e24d872d4d245bf7d1039]
stable/6.6: [f236ba3e8520e06e199c8757b09e6b5d5ee23a65]
stable/7.3: [746f654a560e6bc059aab2ce9aea4369bae6fe43]

CVE-2026-143332: vdpa: fix double free of the reply skb in
vdpa_nl_cmd_dev_config_get_doit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143332

Introduced by commit ad69dd0 ("vdpa: Introduce query of device config
layout") in v5.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1f8824fe7f6eaaf2355404db08d3cd05a28aa576]
stable/6.1: [55fbca6832edad82c99f702ccac35ed2c4ee175d]
stable/6.12: [9b5291de9a872cc68666a51caa89a6df541bd2c3]
stable/6.18: [f89c137a5dc0e5eca910f045c3d1d0c40b7d6c00]
stable/6.6: [5be2fa585ba19662d5b92a55cab53185e337ba5d]
stable/7.3: [64607e57eb66ec37ffa69d28ec3463e5ab4a0050]

CVE-2026-143333: vhost: fix dirty logging for in-order used ring entries

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143333

Introduced by commit 67a873d ("vhost: basic in order support") in v6.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bfcde6b64769bc168037b8bd882de4def4b2b3f4]
stable/6.18: [b4087898db0c27d632414cd3270f27164715f19c]
stable/7.3: [5bdb6364085ca00854439fa75ff44204bd7bb537]

CVE-2026-143334: vhost-scsi: do not relock event vq mutex on send_evt fallback

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143334

Introduced by commit b1b2ce5 ("vhost-scsi: Handle vhost_vq_work_queue
failures for events") in v6.10-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
stable/6.6

Fixed status
mainline: [a016d03a9cfe29aeeba438f32f8e8f63291e3275]
stable/6.12: [c4e66c4c89e6a780cb568c0a324fa2b2cba8ab24]
stable/6.18: [e336baab22c956dcd53c038481d1ae47e6b9262c]
stable/6.6: [44981b84668d006bf78662a3c011641862ab9d1b]
stable/7.3: [890a41575b8f51096ca096f495f3273002b9b309]

CVE-2026-143335: vdpa: invalidate DMA mappings before releasing memory

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143335

Introduced by commit 4c8cf31 ("vhost: introduce vDPA-based backend")
in v5.7-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [acbf36deb53d9e14e4768bf58883795a8232aa5b]
stable/6.12: [3ede1291addc698a179da7d30f146aeaf6a6df60]
stable/6.18: [791c9635116680961cfd0d5a59c68e75018ebc8b]
stable/7.3: [f4ef474a111791116534703e1def811841aa8d88]

CVE-2026-143336: vdpa_sim: serialize IOTLB updates with dataplane access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143336

Introduced by commit 2c53d0f ("vdpasim: vDPA device simulator") in v5.7-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8517ed4429a2eefd002dce00ea46e23e6714350b]
stable/6.12: [41f27ed9ecf5c552a7ecacac3b878aaa51150447]
stable/6.18: [57b7e461d4dda2cb26e8fc5a0fe76dce6db0bf3d]
stable/6.6: [3bcc8f5e0c41f8acc96c099143a284bbe070fb47]
stable/7.3: [1f2cc552643f5b5d20e506b6651c8a552bf09f4c]

CVE-2026-143337: virtio_ring: reset IN_ORDER state in virtqueue_init()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143337

Introduced by commit f6a15d8 ("virtio_ring: add in order support") in v7.0-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d7825623a9d4452f97da7ea0d84b2967d507ccf9]
stable/7.3: [848351773b705947be7cafbc8642975a7c05421e]

CVE-2026-143338: ntfs: don't allow resident values to overlap the
attribute header

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143338

Introduced by commit 495e90f ("ntfs: update attrib operations") in v7.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [99afbf38a5c571157526b7b1c6d8dd7ad1a234d5]
stable/7.3: [f7545f38a529914a047830c2c28d7d7d27fa20b6]

CVE-2026-143339: erofs: apply the stacked fs check to extra file-backed devices

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143339

Introduced by commit fb17675 ("erofs: add file-backed mount support")
in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e9aeaa63fd94b0d2bb9b303be5774b33ca9c01cf]
stable/7.3: [7eae9defb3cc8726cff48c3c1f87741a0f239087]

CVE-2026-143340: net: lan966x: don't free XDP buffers in fdma tx clear
with budget 0

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143340

Introduced by commit 19c6f53 ("net: lan966x: Add support for XDP_TX")
in v6.2-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [263a5514cb9535380734b5e300b298f82570eb57]
stable/6.12: [7e86d6a8aba86ed6adbf2c54ee16dba52df14fcb]
stable/6.18: [c04d9b1cbf2ae04eeb25e4ad1ff6fe018e28cbfd]
stable/6.6: [a1a93df90ee692699e99fe5eefb609aeea350dc2]
stable/7.3: [137d068cc7d8a95270d96b90addba9ff0f938dfe]

CVE-2026-143341: net: stmmac: fix XDP RX buffer DMA sync length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143341

Introduced by commit be8b38a ("net: stmmac: Add support for XDP_TX
action") in v5.13-rc1.
Introduced by commit 8809572 ("net: stmmac: fix rx Scatter-Gather
support") in v7.3-rc6.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [363ff816277d4c7064514b160e655bed1dfb3ed8]
stable/6.18: [387f9d83dba3404c010500beb8e9555ad7d812bb]
stable/7.3: [7cc35170975c30596dd52a97db0d3c1db21403e6]

CVE-2026-143342: net: stmmac: fix VLAN tag stripping on short and
non-linear RX frames

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143342

Introduced by commit 5fabb01 ("net: stmmac: Add initial XDP support")
in v5.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [68bdbffcae08699af5c16f7a2ec61a5489b78dbe]
stable/6.18: [8a116ce0c21449b742d5eb1e80f3f0cc64dca14f]
stable/7.3: [bd007ea5aeda66d5c3033bea99cc3864c3f37102]

CVE-2026-143343: net: stmmac: copy XDP metadata in AF_XDP zero-copy RX

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143343

Introduced by commit bba2556 ("net: stmmac: Enable RX via AF_XDP
zero-copy") in v5.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [41d78e9ac0984f0e9577e5312e62400b5a6760c8]
stable/6.1: [5fa1a30769674c0b558b08fed8823f99d12ab77f]
stable/6.12: [c2ba6a602e4a57d43f9026f4100c5c9aac44eaa0]
stable/6.18: [92a4801fdebf726719f561e08cc20fc04e3fddba]
stable/6.6: [ded7f558459ea376595d33bc916116da5d31b268]
stable/7.3: [e04314bb574107b98d0eae6617e8a5af2ff4b453]

CVE-2026-143344: net: stmmac: drop multi-buffer frames in XDP mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143344

Introduced by commit 5fabb01 ("net: stmmac: Add initial XDP support")
in v5.13-rc1.
Introduced by commit 8809572 ("net: stmmac: fix rx Scatter-Gather
support") in v7.3-rc6.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [52ffd771e0029c5ad0504b1b4a8b7f932b65eea3]
stable/6.18: [ffa7563878f8a52390ea50a3994df0d2a588ae0b]
stable/7.3: [10f01285eb9db4a92ecb927273dd332e217265ac]

CVE-2026-143345: net: stmmac: drop split frames on AF_XDP zero-copy RX

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143345

Introduced by commit bba2556 ("net: stmmac: Enable RX via AF_XDP
zero-copy") in v5.13-rc1.
Introduced by commit 644b843 ("net: stmmac: dwmac4: report Rx checksum
errors in status") in v6.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [834ec95308320cbd8c162d86788ab95cc3fd6bf8]
stable/6.1: [c2c854d47c43066b0cf84ae52b657084a2f9d3f1]
stable/6.12: [1819eabaf788afeab39b59f8eaef6e6456ad3cb7]
stable/6.18: [8a38519a185099eee65cad26be89d38ed5a7d38d]
stable/6.6: [8133a522205402c8e8212c03171b11f57520a30c]
stable/7.3: [9c9f4840f79ac076199347197cf75f0736f20a39]

CVE-2026-143346: net: stmmac: take ownership of saved RX state at poll entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143346

Introduced by commit ec22200 ("net: stmmac: Prepare to add Split
Header support") in v5.4-rc1.
Introduced by commit bba2556 ("net: stmmac: Enable RX via AF_XDP
zero-copy") in v5.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [26219e9402c22181f021034f127a8e278d40545f]
stable/6.18: [f28cacf31e8a344b2f451a48bb1d21be94c435bd]
stable/7.3: [e0abe47f4db994354d5b8d54fc20540cdd13258c]

CVE-2026-143347: tcp: do not let tcp_collapse() drive sk_forward_alloc negative

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143347

Introduced by commit 4890b68 ("net: keep sk->sk_forward_alloc as small
as possible") in v6.0-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [031c403d13e5046750e2abebd4e770631e7c4627]
stable/6.1: [d22aa99e78e2fe8f44fe648b7a8c05d9ada96e40]
stable/6.12: [1ff7405bdd58ec6bcac5035425266d1aecf224c3]
stable/6.18: [48f12694acfcc4bf32dc077ee5c6e06770c51f6e]
stable/6.6: [98f8a0efbb38eebad1bec1cb892b3f91138928b0]
stable/7.3: [22418c15c09362f66294bb97a59b78546d46c052]

CVE-2026-143348: ipv6: fix fib6 walker UAF on NLM_F_REPLACE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143348

Introduced by commit 4a287eb ("IPv6 routing, NLM_F_* flag support:
REPLACE and EXCL flags support, warn about missing CREATE flag") in
v3.3-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [23fec4bd76904e9df7a8cc0a81ceb14c36971da4]
stable/6.12: [860aa5be8b976cc206c32d06c6d02923fc8b566d]
stable/6.18: [bcde09a8e2b9cd2a6b867e2c1061a62fd8448cfe]
stable/7.3: [d901082ed3a244ab087a2a2829dd89e3cbb595a4]

CVE-2026-143349: net/mlx5: macsec: free struct mlx5_fs_id after an RCU
grace period

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143349

Introduced by commit d4ece08 ("net/mlx5: Maintain fs_id xarray per
MACsec device inside macsec steering") in v6.6-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [902407bc588575af0ceae5de4f635fe1e024f258]
stable/6.12: [898a1815ed0be1b3a8996170dbe32ae791621100]
stable/6.18: [035e45b333c90606ecbbe4b47c1d5d473541ea88]
stable/6.6: [7efb41dc897b91d7e23edb7f44436a22b710e0db]
stable/7.3: [b02eb2580484d027f34d4c8ec060d9c6d922de0c]

CVE-2026-143350: bpf: lwt: Free the skb when bpf_xmit() fails to
expand the headroom

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143350

Introduced by commit 3a0af8f ("bpf: BPF for lightweight tunnel
infrastructure") in v4.10-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e96760b25fdedbbf9312827f1f237d6b18b03e8]
stable/6.1: [eed067a356173d38e6f2f28ae8ff8dc804622e8c]
stable/6.12: [02315d8352c9dc80075a6cfa493f62369324ec4c]
stable/6.18: [5fe7b2bdf2784d5b3614208d4f9d0c37a5137f9a]
stable/6.6: [1a0cc60e1219b7b23376c3867de621c362a5291e]
stable/7.3: [eeb76b21f13aea28d9123feaeaf03cde7db681c0]

CVE-2026-143351: bpf: Check the offset in bpf_skb_generic_{push,pop}()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143351

Introduced by commit 6578171 ("bpf: add bpf_skb_change_proto helper")
in v4.8-rc1.
Introduced by commit 2be7e21 ("bpf: add bpf_skb_adjust_room helper")
in v4.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee36c9aa44ef300cd651074bd97552b229337f85]
stable/6.1: [ab853d9e4af5a411329c13e76add0f53cb7fae8d]
stable/6.12: [71b7211ea168c19fdc8871a886cf6b738a6c9764]
stable/6.18: [b6e295b06d6ebe0d5459661b55627fdb9c238fd4]
stable/6.6: [961f58e10e14740c0633c191c6af0c8fc3ed7ab0]
stable/7.3: [280c120c9dac35f7a22589303cc90b8a00e6fde8]

CVE-2026-143352: bpf: Move the transport header with the moved headers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143352

Introduced by commit fe94cc2 ("bpf: Add IPv6 Segment Routing helpers")
in v4.18-rc1.
Introduced by commit 868d523 ("bpf: add bpf_skb_adjust_room encap
flags") in v5.2-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a9d08fe60fa728ce0e3a99085241e8e790fb14c6]
stable/6.1: [6775529a28a8e701c76cf8aac322889d9c2e7ea4]
stable/6.12: [adcc9f8e68e6d7172cab2b3358aba1668fab07ee]
stable/6.18: [d1c921433fd533dd4d512aa2b158405d860567e0]
stable/6.6: [c99f21e0bebc38d9b31444831ebe1071b7b3c469]
stable/7.3: [e5d26cdbbce358235f3cd12f6c0112dc6937bcca]

CVE-2026-143353: bpf: Don't let lwt_in progs call into IPv6 when it is disabled

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143353

Introduced by commit fe94cc2 ("bpf: Add IPv6 Segment Routing helpers")
in v4.18-rc1.
Introduced by commit ad84b1e ("bpf: remove ipv6_bpf_stub completely
and use direct function calls") in v7.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [95f1d5e4abb79fe85a54f7a46b41f297ce533c31]
stable/7.3: [ef5073375e48ae95b00788e7b32edfb92204f66a]

CVE-2026-143354: bpf: Require BPF_LWT_REROUTE when an lwt_in prog
changes the protocol

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143354

Introduced by commit 52f2787 ("bpf: implement BPF_LWT_ENCAP_IP mode in
bpf_lwt_push_encap") in v5.1-rc1.
Introduced by commit 3bd0b15 ("bpf: add handling of BPF_LWT_REROUTE to
lwt_bpf.c") in v5.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d9618a6196953718f7470de5d2e84121bed063f7]
stable/6.1: [0fa9faf31a2094a36003c5296ab29fe537055b4d]
stable/6.12: [35d3016d6b0528bb65cee90b4b34879bdbeabef2]
stable/6.18: [6f18041922b04300d751956eb9ac805aff02514b]
stable/6.6: [3f4e856aebcab44722ef9c807100c925fcef8527]
stable/7.3: [3e08bbd4772e503bb7f7fe6f9cab95ad414dee16]

CVE-2026-143355: bpf: Reset skb->cb after an lwt prog pushes an IP header

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143355

Introduced by commit 52f2787 ("bpf: implement BPF_LWT_ENCAP_IP mode in
bpf_lwt_push_encap") in v5.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3ad42f6183286ab376389a5d26edf7ee3bdba27]
stable/6.1: [1983b374cd7ffadaa37c09c87ad89553da250ffc]
stable/6.12: [f8faab33bf6fada08fea4941d8781a7205345c99]
stable/6.18: [5f8aed23c1b0c839d5f428844b25aafab09b667e]
stable/6.6: [6786f1367c7c96230597aa0dc24b1cb77cacf048]
stable/7.3: [f1d695ec88d088ce107a3a0b588631e3c02c4184]

CVE-2026-143356: bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143356

Introduced by commit fe94cc2 ("bpf: Add IPv6 Segment Routing helpers")
in v4.18-rc1.
Introduced by commit 20a081b ("seg6: add VRF support for SRv6 End.DT6
behavior") in v5.11-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0fcb3f11a93d740e7f9ae1aeb48fe4d25838be18]
stable/6.1: [28bff786a5eda89bc0e712ad6770687d70921ceb]
stable/6.12: [5679431a57d75040a41292666fb4f1bd7187cba8]
stable/6.18: [50791fe37754db0ccfcdf8391ae7d5b8c69a2734]
stable/6.6: [03448b1df98f67a82f320ad6dae188801f17d5d0]
stable/7.3: [cd03b01e40a650d61f5fbadd48927d82037a5050]

CVE-2026-143357: bpf: Don't look for the SRH again in the End.BPF helpers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143357

Introduced by commit fbbc5bc ("seg6: ignore routing header with
segments left equal to 0") in v5.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45bcc58d576705d2c001332766e10313f1c55bad]
stable/6.1: [086f5e724ee0f43cbdf09777cfcb400f79695cf0]
stable/6.12: [13424e35d033fb49b0d0f832eb668356ba9b5b27]
stable/6.18: [7c9fcfda8679ef648e07ba27da10c8439bebc065]
stable/6.6: [0895d29abb17a74235e736acf23cea4b70bc0964]
stable/7.3: [77593d4d83780deae9a3cc788ca88404f2949e12]

CVE-2026-143358: bpf: Set a dst for test runs of lwt_in progs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143358

Introduced by commit fe94cc2 ("bpf: Add IPv6 Segment Routing helpers")
in v4.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1ca06e48e8848743fd876a1dc6b0f57bc76d23e]
stable/7.3: [add5f647f128182fcce2a515de25724031ea5cf4]

CVE-2026-143359: bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143359

Introduced by commit fe94cc2 ("bpf: Add IPv6 Segment Routing helpers")
in v4.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [58e39f8d58b141b96c030008a20dde9d625ec997]
stable/6.1: [faae2c4ccef5373657ec5214b05732adfc7a40d7]
stable/6.12: [ad3d6fe9772e06b50082d91e5906aa21ed2cb4ac]
stable/6.18: [d29c91e8c031bc9b5a78dc199235893c040877db]
stable/6.6: [8e8b7fcb698fdb524ac31b711f822ae87d6517b9]
stable/7.3: [d7106132b69e6916762bbbfd95fbcb60be4b8d9b]

CVE-2026-143360: bpf: Don't let bpf_skb_adjust_room() raise gso_size
to GSO_BY_FRAGS

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143360

Introduced by commit 2be7e21 ("bpf: add bpf_skb_adjust_room helper")
in v4.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6d8118937ba477e03fa2e94e9bd9abac7291a2a2]
stable/6.1: [a58641fe867294901c8bbe323396951b7a335153]
stable/6.12: [d2f87ad5b7b7bdf1dab6ecc2853f0357e070733e]
stable/6.18: [8ff854b515dfd559e14bc9898cb84543fcc6a3da]
stable/6.6: [323f90576c54021d37d87986db3cc4da82263331]
stable/7.3: [e4384414432b98e93e6413856064b7c165be1a56]

CVE-2026-143361: bpf, cgroup: Keep the skb network offset signed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143361

Introduced by commit 3007098 ("cgroup: add support for eBPF programs")
in v4.10-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3f9780d62dd1112ca15b5ae73568d29d42ccc950]
stable/6.12: [eff346af4d523d5b8ed3a2c173c26f163c754b36]
stable/6.18: [08432133abe0db4b0a964114d22afaf69da19748]
stable/6.6: [54c811d7895236143fb9e4800d5dfdee11dd7711]
stable/7.3: [3b2a42af183a7da44ae7d64bede143f31130c9e9]

CVE-2026-143362: bpf: Require prog fd or capability for cgroup detach

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143362

Introduced by commit 2c78ee8 ("bpf: Implement CAP_BPF") in v5.8-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2962329f7c86fc51c177d4049c0f15a95ebd270c]
stable/6.12: [ee7978b00584e4479d52b640d7bc000c3aa21701]
stable/6.18: [aa92a579ea27b5ff255bc4ef96b1fc7ff1421bfb]
stable/6.6: [cfa5b0c47354f7e64fc4d25b75a6ac38e43fd459]
stable/7.3: [655b2a6215815fdbf164f4fdb09e8b7619e6c505]

CVE-2026-143363: bpf: Don't let bpf_arena_free_pages() see a half-set user range

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143363

Introduced by commit 3174603 ("bpf: Introduce bpf_arena.") in v6.9-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [52498f14c2d26d67a9bf06998b797900827a06ad]
stable/7.3: [49153a811e95ccaf45b0c0e516f6e20783de8ef1]

CVE-2026-143364: bpf: Clamp the trace length before the skip test in
stackid_init()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143364

Introduced by commit 23f852d ("bpf: Fix stackmap overflow check in
__bpf_get_stackid()") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [a08ba2ab79dffd92c32d3f2dadfc7eba03625a2b]
stable/6.12: [7203b3225a0533d1cfd89dd4695ff80947ad16a7]
stable/6.18: [a18b920a21163cfcef67d3913c87ce53894dc19c]
stable/7.3: [f624585522f6fe93823a3feea28ce3b4ace9e77a]

CVE-2026-143365: bpf: Clamp the trace length in __bpf_get_stack() again

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143365

Introduced by commit e17d62f ("bpf: Refactor stack map trace depth
calculation into helper function") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.18

Fixed status
mainline: [007fd460798be9af7d4874734f934afa47742f29]
stable/6.12: [7735e81c34d7aed929b4a3864941f675f34ea07f]
stable/6.18: [5e0ae0ed5db60a22aca6ef1f8aeed677bed323f9]
stable/7.3: [f9045c09e95923b91d99916f0c821a4efbff4be4]

CVE-2026-143366: spi: pic32-sqi: fail transfer when the BD ring is exhausted

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143366

Introduced by commit 3270ac2 ("spi: pic32-sqi: add SPI driver for
PIC32 SQI controller.") in v4.7-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2066970324a1439e5a2e08c4599098367f8f82cc]
stable/6.1: [e587192e0eb8163a688f3970964b96a7e3296f45]
stable/6.12: [bc358f616b6693f16250703c515bb33fb6dfff49]
stable/6.18: [7f9fdb562e28a9383d9f0b7d50e7059c6a4e7897]
stable/6.6: [7e281fe598ca452eea779908d5446363209589c8]
stable/7.3: [4f27739c460f05f1e15e2f4d20002830d7cfb818]

CVE-2026-143367: bpf, x86: Fix bpf_throw() in a prog with a private stack

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143367

Introduced by commit 7d1cd70 ("bpf, x86: Support private stack in
jit") in v6.13-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [91068ed2d3ee0713d7566c7977b995f8a0936bea]
stable/7.3: [66b2255211e67e4c7a4fc625566f90763fb6b966]

CVE-2026-143368: netfilter: nft_reject: prevent unbounded recursion in
output hooks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143368

Introduced by commit bee11dc ("netfilter: nft_reject: support for IPv6
and TCP reset") in v3.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d6c18cadfc6c7a88e9e07e0a1b5ead37c0ddf866]
stable/6.12: [380edcd3213277c566a82c822b6c97fadeacb45f]
stable/6.18: [f5802700d0764d44be8a805e882c518c18138005]
stable/7.3: [de55924b1ed4225331131ace2ece42da8a58ff34]

CVE-2026-143369: ALSA: hda/core: Fix double free on stream page
allocation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143369

Introduced by commit f16eaa3 ("ALSA: hda/core: add cleanup in
snd_hdac_bus_alloc_stream_pages()") in v7.3-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1886b8132cd37edbc28b55f30a885011aa0bbe8a]
stable/7.3: [ad35828e66b7bc6b3621056691333799d8a38ba4]

CVE-2026-143370: ALSA: memalloc: Free the new pages when WC DMA mapping fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143370

Introduced by commit c880a51 ("ALSA: memalloc: Use proper DMA mapping
API for x86 WC buffer allocations") in v6.12-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [016fe9695e6dc1322ddfe8c7dbc7b973483b4a24]
stable/6.12: [21c0f420ded667ee644f78b901fc739fe0f12810]
stable/6.18: [ca2477af20443184f685b747f38a05b27ccb0b68]
stable/7.3: [f733176cb4c68ca03297f47f1a5acc7a9501b0b6]

CVE-2026-143371: net: ipa: Fix double free of the interrupt structure
on config error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143371

Introduced by commit ad1be80 ("net: ipa: introduce
ipa_interrupt_init()") in v6.9-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cb284914e749388eef402938bdb3115fe1f6d337]
stable/6.12: [d5ab0ec59d4bd9c1265d4977b332d40968aa4bf9]
stable/6.18: [e756faaa266cb22cbe7cf8d9b42eb8c8a77e54be]
stable/7.3: [3e8c7e6ac840c2e7fc7ae97f2492e0ea1ba8958e]

CVE-2026-143372: tipc: reject attaching bearer of different media to
the same occupied device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143372

Introduced by commit cb30a63 ("tipc: refactor function
tipc_enable_bearer()") in v4.17-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0a0257228be902ff09608bcaf19ae7c6d58b028f]
stable/6.1: [e2cacc693fba67a06b99e1f757ffe09e9f5e398b]
stable/6.12: [d551b2ddeca2659f6af4e58fb1af59c8d9916b90]
stable/6.18: [3119e2ba4a2ad756acef14110031c9fc89726a0c]
stable/6.6: [c55bd6621bced9e06a8488e7cd77c9fb6019cb7b]
stable/7.3: [8487516030fdd039eba0d8b5401bcf3bb036e8d7]

CVE-2026-143373: scsi: target: Validate REGISTER AND MOVE TransportID length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143373

Introduced by commit c66ac9d ("[SCSI] target: Add LIO target core
v4.0.0-rc6") in v2.6.38-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d5913710c81eed6fa275b6a24773059d9dbfdfa]
stable/6.1: [54b8a321aa0ee2e7704bc06f741aede401b00f71]
stable/6.12: [db25547cfbea4b67b416a3e6d84370e8075d7036]
stable/6.18: [e56e50ad4f0043fe10c7ee1d6a5fe84950a3ce74]
stable/6.6: [6d399bf4ba1b8809b6351b9947b541ffad3e7aa5]
stable/7.3: [f8534ae433ab76c94a13b15467f0b36f8b27a81c]

CVE-2026-143374: ptp: unwind partially completed virtual clock creation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143374

Introduced by commit 73f3706 ("ptp: support ptp physical/virtual
clocks conversion") in v5.14-rc2.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3dea778260e3dddf30651a6913d87a42861346a2]
stable/6.1: [0903f91a69f6b7acf81bc47f3f4589e5fd2d0d3f]
stable/6.12: [0c465f41ccb158e7afe52df37256488071b997cb]
stable/6.18: [adf81653ab2407769c49490c58d9ebec84e4a279]
stable/6.6: [c49e66d00844d5273e30f3fbc5b0eddb6806bd21]
stable/7.3: [1e8b0d578dacb89064394b842894580d6eff470a]

CVE-2026-143375: ptp: drain virtual clock sysfs operations before
unregistering children

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143375

Introduced by commit bfcbb76 ("ptp: unregister virtual clocks when
unregistering physical clock.") in v5.18-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0e4a135aebc7686286d87e286499ce55e5bd5aad]
stable/6.1: [e786249c1790bab9acaef33b81563c02923c6828]
stable/6.12: [db6ce2f5ed107da301237b0d5cb7647ad3d6040f]
stable/6.18: [36231d7dfb5204991d72731b49687db2b5968c79]
stable/6.6: [fe594a83f76fbe5b7b4ed94a0aeb4a932a31125b]
stable/7.3: [33a0670e85b57ea1331ab5fe183b93725c821826]

CVE-2026-143376: net: ethernet: mtk_wed: free up rings during detach

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143376

Introduced by commit 4c5de09 ("net: ethernet: mtk_wed: add configure
wed wo support") in v6.2-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b8d12512cbd3495dbd8c38e8047bb5d716f0f3f]
stable/6.12: [5d555ae6a0193f64594bc47a121cc288ce956377]
stable/6.18: [99975f7225c0f07e9d83c5dcde0402e491378fa9]
stable/6.6: [9ccc279dde6a77bb56c5c4789aa48b3c4e82ac13]
stable/7.3: [675f37b4fa4f4c417ab73edb93198fd72d54d686]

CVE-2026-143377: bpf: Drop percpu_counter from the htab element count

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143377

Introduced by commit 86fe28f ("bpf: Optimize element count in
non-preallocated hash map.") in v6.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1cd28b5354ab77c727ed87255bf289a87178b415]
stable/6.18: [6ddc16d58b40bc3276dcd3f4027df5e9e846d26a]
stable/7.3: [d7c38cf0acd70e1d6fe99a59b0b2afc235a9f7de]

CVE-2026-143378: btrfs: zoned: fix double free of bitmaps on clone failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143378

Introduced by commit 21e61ec ("btrfs: zoned: clone zoned device info
when cloning a device") in v6.1-rc5.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c66a6aa59a5df1d672d72b7cd379d897ff73200]
stable/6.1: [730b806b11115cbb924cfe391ac5dd53136fe298]
stable/6.12: [d327f5adaf1af9cb399f988570f57e784481863d]
stable/6.18: [1c1b485bf2a79180e41204ac93b73f4731bb3557]
stable/6.6: [ef4bc10e148e94820ada5bcb6e1cec1218198e47]
stable/7.3: [c8b32df27f50d28e3ef2601e0ef578e47dc72e12]

CVE-2026-143379: btrfs: scrub: fix lost wakeup and hang when
cancelling a scrub that is finishing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143379

Introduced by commit a2de733 ("btrfs: scrub") in v3.0-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bda65e5115fe66ee0d8cf4ade11807f9fca4f0e1]
stable/6.1: [d21ec76c78b7948655df291e558fbf8cc7810d29]
stable/6.12: [d2b84032dddadbfcaf6818bfc890e7064c2ba692]
stable/6.18: [93099408648282c4e0bc4f8b7311215a15e7e3b4]
stable/6.6: [5b76329e2e3d69c23f734d40d0bfc89b76119d72]
stable/7.3: [679600b3b1460aa715ffbe0c7570bdd5f7b4fde9]

CVE-2026-143380: btrfs: scrub: fix lost error return value when
scrubbing raid56 parity stripe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143380

Introduced by commit fab0c0f ("btrfs: introduce
BTRFS_PATH_AUTO_RELEASE() helper") in v7.0-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [387d5be169e6644a41dd5865e6a01c9489e996e2]
stable/7.3: [958a89357504c44171a32866288269df938778c3]

CVE-2026-143381: x86/ftrace: Mark jmp mode by clearing bit 63 of
trampoline address

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143381

Introduced by commit 0c3772a ("x86/ftrace: Implement
DYNAMIC_FTRACE_WITH_JMP") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [31ac959c915cc7f379d84cf9dadf3664cbcace02]
stable/7.3: [feb129f10538dfac80b9ab298fd9455d51f2e4d9]

CVE-2026-143382: seg6: fix transport header for inner IPv4 with IP options

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143382

Introduced by commit 891ef8d ("ipv6: sr: implement additional
seg6local actions") in v4.14-rc1.
Introduced by commit 664d6f8 ("seg6: add support for the SRv6 End.DT4
behavior") in v5.11-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5838f10563d58afca6711edb5e4eda968ca181d9]
stable/6.1: [7bc41497f66bcef6fab5c9e25562ed9a238f4dfc]
stable/6.12: [496e64f7f5209cf9275ac376501d030d1931cb33]
stable/6.18: [60a2c4e10cad6625627a05dd4ce8901d41d541b9]
stable/6.6: [938038b0577a0ecf0476d6c94dbcd17e5a150ff2]
stable/7.3: [b3517d64bf2d8468758afffb6d0417565f9602f5]

CVE-2026-143383: wifi: ath12k: set MSDU payload correctly

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143383

Introduced by commit 1cf514f ("wifi: ath12k: use different packet
offset for WCN7850") in v6.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fe74d991f3387febfd57b65c7383d2d49e14e19a]
stable/7.3: [0cd07f0d106edfda24f92c437aeb916451e54573]

CVE-2026-143384: wifi: ath12k: fix IRQ disable imbalance in AHB ext
interrupt handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143384

Introduced by commit 6cee30f ("wifi: ath12k: add AHB driver support
for IPQ5332") in v6.16-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [216dd4fc57435726506e250ba2483f31ddc3c01b]
stable/6.18: [b342b6609fece24ebaacb5032f403c4d03aa0b7c]
stable/7.3: [1188e36809750306fe0f9cd6e439b6a987d81553]

CVE-2026-143385: 9p: fall back to the normal open path for non-regular files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143385

Introduced by commit be12af3 ("getting rid of 'opened' argument of
->atomic_open() - part 1") in v4.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ff1baa01a6e1f24741f7428119e6f3a61b995604]
stable/6.12: [72ab1bd143aad722b52425f26a64eeba4072de70]
stable/6.18: [74234c84243d3b67648193364c2f22c47082f067]
stable/6.6: [56df68067b4f101c82c0b1bc56a479cf84078e37]
stable/7.3: [c4df44124ece4f0dc92b3c18598add65b4abf5b4]

CVE-2026-143386: scsi: core: Balance the pseudo target reap reference

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143386

Introduced by commit d630fbf ("scsi: core: Support allocating a pseudo
SCSI device") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [8a832fb632da303cdf0704e0d56722ec47799f19]
stable/6.18: [a468be14ecee522eec351c24039718ed5280953a]
stable/7.3: [9bee8b729f1b28bc9d66e216d7d95546c3cee5ed]

CVE-2026-143387: scsi: scsi_debug: Drain target cleanup before module exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143387

Introduced by commit b402a0d ("scsi: scsi_debug: Fix create target
debugfs failure") in v6.10-rc7.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [34c99ce2993971712d89010a948d2f650687b796]
stable/6.12: [9461ea6b8a001a02c8741be44120d2a18cf82a41]
stable/6.18: [de6cfacc4686e9cd6f15ab9a3a9d51c485728298]
stable/7.3: [a1029efa9b9bb264331bd90fc5236e855ba0ab2d]

CVE-2026-143388: dma-buf: Restore the scatterlist entry count before freeing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143388

Introduced by commit 3aa31a8 ("dma-buf: provide phys_vec to
scatter-gather mapping routine") in v6.19-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [052947a3b5e7402eaad53379dfec2ecab27a2d80]
stable/7.3: [49698d8985e029879a3b3df60d5d6b5e92aa4c45]

CVE-2026-143389: ntfs: Fix error handling in __ntfs_create()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143389

Introduced by commit af0db57 ("ntfs: update inode operations") in v7.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5210eadc44ccdd9632b1ee66205742610a486989]
stable/7.3: [590345c250df8469bc27d4e7094f57021071ed00]

CVE-2026-143390: wifi: ath12k: Fix failure to create ath12k_dp_peer on
MLO reconnect

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143390

Introduced by commit 0cd46d1 ("wifi: ath12k: identify assoc link vif
in station mode") in v6.16-rc1.
Introduced by commit ee16dcf ("wifi: ath12k: Define ath12k_dp_peer
structure & APIs for create & delete") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [843a011534b007a609ae25a91581c5c535e78741]
stable/7.3: [b06b1fc78c33c3ce4a543a9325dec5972d068d36]

CVE-2026-143391: fsnotify: preserve 64-bit pre-content ranges

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143391

Introduced by commit 9740d17 ("fsnotify: pass optional file access
range in pre-content event") in v6.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1dcf2be94b9be2d366a0d2b70c2b1c7ebccf1443]
stable/6.18: [1eec43b76ce4ba351b5cd0ce5b74a8f934d61193]
stable/7.3: [b0a876de69f8d9c7398ef8eb2b833c63f4d29133]

CVE-2026-143392: xfrm: fix hw offload state leak on
xfrm_do_migrate_state() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143392

Introduced by commit a9d155e ("xfrm: add XFRM_MSG_MIGRATE_STATE for
single SA migration") in v7.2-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [da94223774ea012188ef76f89e0bd642b39ba517]
stable/7.3: [8081ad916bb7662c96728023614e4c522e40cb39]

CVE-2026-143393: xfrm: fix use-after-free of migrated state in
xfrm_do_migrate_state()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143393

Introduced by commit a9d155e ("xfrm: add XFRM_MSG_MIGRATE_STATE for
single SA migration") in v7.2-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3eb841b771e81e0692b3ebfc75fdb774022cc4f6]
stable/7.3: [54373e43af790a0adfade92a2aa8f1c7afb8251c]

CVE-2026-143394: xfrm: zero-initialise km_event in the replay-notify path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143394

Introduced by commit f8cd548 ("[IPSEC]: Sync series - core changes")
in v2.6.20.16.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e35a12dffd5da67b6ca12bd23eebdd0570592205]
stable/6.1: [afa1f47a8aded7626f4950c97615fec91d6b4d0c]
stable/6.12: [58c474af3879aab539ac179dd3e891827cb482d4]
stable/6.18: [5e14088d45ca7a07d6be4912f8f7a0635d4a3fc7]
stable/6.6: [b75c03a86bb8df77af9bce4fa8cce61cb2c4725a]
stable/7.3: [9b2a11a479514b977ac8902603cc7e956188d0cd]

CVE-2026-143395: net/9p/usbg: Fix use-after-free on usb9pfs_clear_tx

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143395

Introduced by commit a3be076 ("net/9p/usbg: Add new usb gadget
function transport") in v6.12-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5c69297356bf6d04d8222f52717c6c4aa73e5d2c]
stable/6.12: [e9c79d83affb05663925d81c83e334bf8d230191]
stable/6.18: [6c7901b8667af551f5efe90d67a6f3f6add0c27b]
stable/7.3: [840ae53432e569266879dddcaf06993ec2276ec8]

CVE-2026-143396: net/9p/usbg: fix descriptor cleanup use-after-free

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143396

Introduced by commit a3be076 ("net/9p/usbg: Add new usb gadget
function transport") in v6.12-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0955472fff1e9f9e410a0300136924ebc8bd7a16]
stable/6.12: [86f0c26e4263ffc1667694e4f3920d1b46e73e9d]
stable/6.18: [54b98356b92082c59766205d600a273f434c94e4]
stable/7.3: [c1495c9ae0601cd0f31cf7705a2e8f2beeca8f8c]

CVE-2026-143397: 9p: use fc->net_ns for network namespace in RDMA and
socket transports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143397

Introduced by commit fa20105 ("IB/cma: Add support for network
namespaces") in v4.4-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [37dce65a0b4356d7ec289a5d09cece5db241c302]
stable/6.12: [5b0a1c15ffcb9aedabaf75f086134d6b2a99148b]
stable/6.18: [c75a54f46694c16867a81ddde07a376ffe94f545]
stable/7.3: [f20d28cc1e9ac9da0a63bbfe048e3ce4d501d182]

CVE-2026-143398: Input: destroy force-feedback device on input unregistration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143398

Introduced by commit 509ca1a ("Input: implement new force feedback
interface") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2ae35f090d029d2d8491b0a7f98a04c5c05d0a44]
stable/6.1: [0d83551b2a82ad8453df5f4284e9029f5d8e331b]
stable/6.12: [99d14d228e47d6c63832b52aef210ba372234c7a]
stable/6.18: [b3f2d3771b712a49fbd4cea760480f39e06404ca]
stable/6.6: [12abeda01a69cc4471fe8149a3c925e2da081df0]
stable/7.3: [37e81f10ece145cb0e9b6c98a3addef95d227f1c]

CVE-2026-143399: udf: validate vat20->lengthHeader and VAT inode size
in udf_load_vat()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143399

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [49f771d14578733a350c45e34e1bc6ad14f56952]
stable/6.1: [edae06ee9576e22720e3310a960d16c0d1f014ef]
stable/6.12: [68c94f66d1a4b58a0ee614de1ea2adb81c70a1e7]
stable/6.18: [3408c4a43214d9d4ac707585b90ce89f870b9d8a]
stable/6.6: [244e9be1933286109e3f42f80cd7cc4f972e8d4b]
stable/7.3: [e2f8cdae8924e985db48a6bd012b5cbde0cb9ae4]

CVE-2026-143400: virtio_net: check RX buffer length before DMA sync

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143400

Introduced by commit 295525e ("virtio_net: merge dma operations when
filling mergeable buffers") in v6.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [29dfa436bc488056a84ee423ba82336db453e2a6]
stable/6.18: [fae39d56c607075624a1be08c94cdac059f79889]
stable/6.6: [e9ef4f544aa181bb6eadb083cc99d6faf835ccf5]
stable/7.3: [a1d50a6bff4a593977478202119f2f544e8e2eae]

CVE-2026-143401: net: virtio: validate outer protocol of UDP tunnel GSO packets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143401

Introduced by commit a2fb4bc ("net: implement virtio helpers to handle
UDP GSO tunneling.") in v6.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [73e08d50eb139e7329032c89a4cb105cf43ef278]
stable/6.18: [87c69cfa32b8483cb9f05adff7603c32928302b8]
stable/7.3: [c1771e1bacae3a727408ad01d8fcf40474e19565]

CVE-2026-143402: erofs: hold real inodes for shared files

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143402

Introduced by commit 5ef3208 ("erofs: introduce the page cache share
feature") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7259fb011c14977661b7a4680886b466a3089ea7]
stable/7.3: [6d522543220915cbe36948730d006c88d993fa45]

CVE-2026-143403: ntfs: fail the mount when $MFT's data size exceeds
its allocation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143403

Introduced by commit b041ca5 ("ntfs: update iomap and address space
operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82a5e003ef09113c10b791d687297ef455bb1552]
stable/7.3: [6aa650510f6607b6df8b0626f6370ca47da68eee]

CVE-2026-143404: mfd: tps65217: Fix NULL pointer dereference on IRQ init failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143404

Introduced by commit 6556bda ("mfd: tps65217: Add support for IRQs")
in v4.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0473a5b0663663b75573bf284beb77459e07c461]
stable/6.1: [39be48ca2c2cee1b45783d8936aaa64c3fca1c78]
stable/6.12: [d7de4e8da81f6185e45bd318aa20fa0037debba4]
stable/6.18: [c4ac68d07c812bf59a62d399a79e8fa4ca3fdf58]
stable/6.6: [731621d9e660cc9ba949ae5535f9f8a94d2c7f69]
stable/7.3: [63d3cd4810577cb5c84816c3a1397a9acbf4e6fe]

CVE-2026-143405: spi: npcm-fiu: limit UMA data_size to the 16-byte
staging buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143405

Introduced by commit ace55c4 ("spi: npcm-fiu: add NPCM FIU controller
driver") in v5.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0be928a41384ea93c876364f360779f70359249]
stable/6.1: [9eca0f33f7f6a35d1507cfde6b73a611fa6f2692]
stable/6.12: [5475d9ec0ad89d69356a7084dad612c4d61480be]
stable/6.18: [4a8f333446c10d361782aa4dcb7833d30cf5c154]
stable/6.6: [320a86166cf323a982255b6af5c86325f5be2f1c]
stable/7.3: [07b9c1c9c9cac5e80725e1822631091d2a31681f]

CVE-2026-143406: spi: jcore: fix divide-by-zero when speed_hz is zero

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143406

Introduced by commit 2cb1b3b ("spi: add driver for J-Core SPI
controller") in v4.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7db773075501248893c22b11bedc6745d6d0be45]
stable/6.1: [da62913b94dbd804426c420ec9305e3d13da86fd]
stable/6.12: [fd745ddad8f94cc9b28c4ac3a86ec9b803ec2996]
stable/6.18: [9c9bbb6a878056447dac471bbe73b4aa93085b01]
stable/6.6: [d1e2ec9dc7f7ef3a6beedcdc150537423c717a49]
stable/7.3: [1b8f9d14d2961f894035e3246307cf32fca52c30]

CVE-2026-143407: crypto: qat - fix use of destroyed vf2pf_lock on VF restart

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143407

Introduced by commit 6f1b523 ("crypto: qat - fix recovery flow for
VFs") in v6.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4921634ac0a9a65aaa5e41308aabda3d3f562ee3]
stable/6.12: [3377a6a9ebb921829767524bf801b720c822b51d]
stable/6.18: [335a0eaaa0d72197c52ba7230c869ef587904109]
stable/7.3: [0ef0d14f1b2641e274599c82e639f50facac2d8d]

CVE-2026-143408: crypto: qat - initialise state_lock on every path in
adf_devmgr_add_dev()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143408

Introduced by commit 1bdc855 ("crypto: qat - fix concurrency issue
when device state changes") in v6.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [4ad7c1bd5f3dcd3fd6efbb068d6ee2a68dddfece]
stable/6.1: [2bd1bac960fae5d723dc8e8ae4b86035530879bd]
stable/6.12: [c8bb6220a64bc19451412190f48da637f8000562]
stable/6.18: [741ac7c9673e65e5b2c02249ca9cf9c133ff21d6]
stable/6.6: [c3c7372d7bafdce29d0bdc46c9eab9818824df55]
stable/7.3: [486ed582d83aa64c4f7c25823944ea761c5d0036]

CVE-2026-143409: sh: intc: Sort the prio and sense lists after filling them

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143409

Introduced by commit b59f9f9 ("sh: intc: optimize intc IRQ lookup") in v3.4-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94a219eda3b5fb1d1753a5ecf28b171c8f308a27]
stable/6.1: [6ef3f2107651f4bcdae90aecea3f85badf7ccd44]
stable/6.12: [32f64839b58d2b0e846204eca3934f9d9719116a]
stable/6.18: [35acdbaaddd2e69882edea445122e484b59a2c1e]
stable/6.6: [16d83a039d03eccd0d26e84975fd504b2a073cb6]
stable/7.3: [b46e228b2a1096fcae61bbf4eedffe1349cee788]

CVE-2026-143410: fbdev: ssd1307fb: check for fb_deferred_io_init() error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143410

Introduced by commit 56c134f ("fbdev: Track deferred-I/O pages in
pageref struct") in v5.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81ae1f9a6c850efab3e5dec6b7c9aa5c587f92b7]
stable/6.1: [e770fe853ab7d705cf2c70a51e220d3e7dc4c7d3]
stable/6.12: [50511d21a6c539f517fcbe061782632a0bb47118]
stable/6.18: [51d8437aff718696241a8ba7aaa67a2d0bab2a38]
stable/6.6: [a217c339bca19c55ab416f731e22fa040962e0d7]
stable/7.3: [a760b504abf3d82e4698c89865194f8fc2f863d5]

CVE-2026-143411: platform/x86/amd/pmf: Validate the APTS state index

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143411

Introduced by commit 8362e86 ("platform/x86/amd/pmf: Update sps power
thermals according to the platform-profiles") in v6.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [192dddd5aa45166450820cef16521bdf23976a73]
stable/6.12: [ea8565604e89a0637ea233af3d97e62c746c97c8]
stable/6.18: [0beb6ba8c6b5b50be88a037392eb4693dd6e44ba]
stable/7.3: [c83b7320a4a35697847cc1fd11a24986d4061628]

CVE-2026-143412: mailbox: bcm74110: Cap rx_svc_init_list growth to
prevent PMC-induced OOM

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143412

Introduced by commit 5243600 ("mailbox: Add support for bcm74110") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eb2ee504757674450a5e03e36e6b9340f064e599]
stable/6.18: [9db206e80d084988ff5c58ebd74a26b98335fc85]
stable/7.3: [a0fff512d8fceed8274d526837eda2e2e90aa271]

CVE-2026-143413: crypto: zynqmp-sha - fix NULL pointer dereference in init_tfm

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143413

Introduced by commit c1dd353 ("crypto: zynqmp-sha - Make descsize an
algorithm attribute") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [016f22d2268e02df705868110fe4e402b51bfffc]
stable/6.18: [27c110a6bed20c95eca16ddc7857e3002a58e68f]
stable/7.3: [1f0575f4fc4f3b0c5da42bcbc87ca70ed545ef13]

CVE-2026-143414: ntfs3: bound index head insertions by buffer capacity

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143414

Introduced by commit 82cae26 ("fs/ntfs3: Add initialization of super
block") in v5.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2f497d23652ff23da07b08cfb4b4a1c2a87f1892]
stable/6.1: [dc3924f2a56a2231c172f64febec1d4c7c78ec9a]
stable/6.12: [65d266218efdb5224fa11182b4d15df503999175]
stable/6.18: [c51c7e46b98c083ca7651c18e4e56357e5fb5c5a]
stable/6.6: [9618243b22092d7f2dd580cb6f3f7a8b196a9d3c]
stable/7.3: [5b57b7aaddd9cfb81ae011c69757457d1b9d11ed]

CVE-2026-143415: genirq/kexec: Do not take the bus lock of an
interrupt chip on the crash path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143415

Introduced by commit 78fd584 ("arm64: kdump: implement
machine_crash_shutdown()") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [717862eac6eff0eea8ac30a0c0de0bed84922aab]
stable/6.1: [bbf1422a1fada0c772fa2b5be988634bd7920ea4]
stable/6.12: [e39631a78350fd516066c5aad13bdb3d5d9b5560]
stable/6.18: [57492dac0edfdc29d0c6a5b931456f2a5545e964]
stable/6.6: [b1c5d64a0f668ab9104459759482071ee32003ed]
stable/7.3: [11ea17b41670badb30f1acb937f2bb1f957a4ca9]

CVE-2026-143416: exfat: make valid_size and zeroed_size atomic

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143416

Introduced by commit 82a81a7 ("exfat: add iomap buffered I/O support")
in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6bb112f5d90a78461648e3bd89093ea299196be5]
stable/7.3: [6192bc0a98ecd97723f3985f71ad3cf6ba0e67c5]

CVE-2026-143417: ntfs: write MFT folios through mapped I/O units

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143417

Introduced by commit 115380f ("ntfs: update mft operations") in v7.1-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1df655bcddc212fc1e38b44c3172b6172c11b77a]
stable/7.3: [1581461a0b4fa2f02ccfdb90c87c42102c792648]

CVE-2026-143418: crypto: omap-sham - fix crypto engine cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143418

Introduced by commit 133c3d4 ("crypto: omap-sham - convert to use
crypto engine") in v5.10-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [be51ea091c6563158531e8c74e040552fdb1e28c]
stable/6.1: [996ab22a257d1a9fb88c59412151ea6fe86df179]
stable/6.12: [12a3c8240901205a9e17e2ddad367cc3363b25a6]
stable/6.18: [2457568ea699304a2b6538f6888ebfb3213efe70]
stable/6.6: [2b9798d740570d7f0b2cc0079aa6eb9a1748a2a9]
stable/7.3: [0e791eeb12dfc8b9802c40c3191bc7fc42eb5233]

CVE-2026-143419: crypto: omap-des - fix crypto engine cleanup

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143419

Introduced by commit f1b77aa ("crypto: omap-des - Integrate with the
crypto engine framework") in v4.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5d69ed4cd4f9c68ff9a6ebb2e8a1079223a4ec6e]
stable/6.1: [a4f10885f5c6f996f547b78cddca4d9c36ef2283]
stable/6.12: [692027943ae975a388a2a59fce3e3b056b890269]
stable/6.18: [dc6d28fd849c984a8e96a3f7a27a63a090be06f6]
stable/6.6: [2d6f756a44eb1684b430c9852a4e10ca2de475af]
stable/7.3: [05f3200e0b4bd4282124719b41eda014f769aca4]

CVE-2026-143420: iommu/arm-smmu-v3-iommufd: Reject unsupported bits in
invalidation commands

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143420

Introduced by commit d68beb2 ("iommu/arm-smmu-v3: Support
IOMMU_HWPT_INVALIDATE using a VIOMMU object") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [26564d25cd814dfd72a21a2c52b81e678cf02bae]
stable/7.3: [27c2ecf6c2e3411c6e6fcdaabcbb303e6da0d752]

CVE-2026-143421: perf powerpc-vpadtl: Fix off-by-one in auxtrace_info
minimum size check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143421

Introduced by commit c4bbd4e ("perf powerpc: Process auxtrace events
and display in 'perf report -D'") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d9c7e2ede92ce258a5d4a6cbc55f75acd379c97d]
stable/6.18: [d1dbcb4346875598c6ee1652d3fc522c25bd1043]
stable/7.3: [2930780b2fa594497a7f5fc4dac387a1f7c37a2d]

CVE-2026-143422: media: saa7146: Initialize interrupt lock before requesting IRQ

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143422

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e07c75a6bc4adf1ed09ede31756261e2c6bdede5]
stable/6.1: [ef69f34b97108c6450d7b62a057c4b37811737e5]
stable/6.12: [ebf9f25c8c425e1fd3039eeedf7a9b6cb6b519f3]
stable/6.18: [0b0fbacea9a0e9f26bbf997a91b2a9814e5123bb]
stable/6.6: [3974d00403071810de5520e80425d3fd0f5e10f6]
stable/7.3: [a711436838b4b8a409a6f6353bac4ce5e6a43495]

CVE-2026-143423: arm64: sdei: Run the event handler on the kernel vectors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143423

Introduced by commit 79e9aa5 ("arm64: sdei: Add trampoline code for
remapping the kernel") in v4.16-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9bf6ee7952c7ee151c30e0fffcfc61b58127c899]
stable/6.1: [b5e4d81dc0b3f2bd4d38c7de0733e790d5b04a27]
stable/6.12: [0abc6e950b572bfde8981adb67de6238c66336bc]
stable/6.18: [e337cf35ef29f3970b22bb0a5a14eb7815335245]
stable/6.6: [5514b9e5743adbd11aa33b79bd544aa8d1a2ca88]
stable/7.3: [b63d0a1425b96b4a484932a3466f2a84d3bdc2dd]

CVE-2026-143424: can: isotp: check the frame type, not just the length

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143424

Introduced by commit fb08cba ("can: canxl: update CAN infrastructure
for CAN XL frames") in v6.1-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [933bf0fcb325e67b19c86c9c4da7f029878d5170]
stable/6.1: [7825c21014783207b39047605bd8b63c00284a60]
stable/6.12: [0773b8e560c37daf96c06c2f24c24a8c46c2ce74]
stable/6.18: [1086ebb591827a9747411049ce77e33f5ee75f50]
stable/6.6: [fd694b29503e91883fe212ea0850819c5a47ad57]
stable/7.3: [25173665a0481087bb07eac4781ddbc54322324c]

CVE-2026-143425: hwmon: (aquacomputer_d5next) Check maxcollection when
probing AQUAERO devices

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143425

Introduced by commit 2c55211 ("hwmon: (aquacomputer_d5next) Support
sensors for Aquacomputer Aquaero") in v6.3-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b7743c6dbe3ab94045164ef298f65cfb9b0b450a]
stable/6.12: [813a39787bd65812e51ef0cb58fc9e3db92e3ad8]
stable/6.18: [8ce8a5fcfa04ac4327a04ddedbb9df8f94b02b6b]
stable/6.6: [b92cd68fb2e1fcbd6abca33c16f58c282ecfb6f3]
stable/7.3: [e0f4a2fb3a5e3a8c375613192bb503b559b474e1]

CVE-2026-143426: vringh: reject empty / undersized indirect descriptor tables

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143426

Introduced by commit f87d0fb ("vringh: host-side implementation of
virtio rings.") in v3.10-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [60a792b97933a686316737838cd007d27963011e]
stable/6.1: [0c2fe8de090991bd134cc52e9c322aece13cbbe1]
stable/6.12: [ea7bd59b82a02e9ec56d0e86b84b9993c53088e9]
stable/6.18: [0807ddf927b726fb053fb1286c37a0d262701a62]
stable/6.6: [30dd49251ec497f93f93979b7f394a032921b4c2]
stable/7.3: [4a7fbfa4c3d175d1198cc47193bc159f3461c9f1]

CVE-2026-143427: ksmbd: do not read past the DACL in the access denied
debug message

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143427

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8296a64df5448548f410fb246c1d88a93609602b]
stable/6.1: [97681e33ec605e5dfabfed7df58e1a879365523e]
stable/6.12: [63e00a23557bdd5da71eb5cd7eac79ee976fc362]
stable/6.18: [f4fbf803c2575e22e2573544308e1e29c80ee4ee]
stable/6.6: [8e332d59d71200487156332a6a1f8138d0588fb0]
stable/7.3: [8f3be5f54a9447ec10346e28835e7368e40b5e9d]

CVE-2026-143428: wifi: rsi: Skip TX aggregation setup for non-QoS frames

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143428

Introduced by commit 19844c0 ("rsi: data and managemet path changes
for AP mode") in v4.14-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [71f756a4c064b0312f46617c20893ecc17c332e4]
stable/6.1: [3ae8aa12e8648a9a8dc8c44a0b8384c201800c79]
stable/6.12: [f5c3c96c2d736299383c3d162f4e5f71f5acb31b]
stable/6.18: [fe21e3acd4ba27e33d0d14eab902d5aca0867484]
stable/6.6: [e4deeded5cd41bc16ac258ebf4c626953bc893a8]
stable/7.3: [a2afdca7efb24989122771f94cccf2312d0f2720]

CVE-2026-143429: dmaengine: qcom: bam_dma: free interrupt before the
clock in error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143429

Introduced by commit e7c0fe2 ("dmaengine: add Qualcomm BAM dma
driver") in v3.15-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82eed160cfa7a296ae4eb5acb8dd8f493323eea7]
stable/6.1: [b665e7fd3397bc85443ce4dc8a69f1ce796cc40a]
stable/6.12: [690ac3d6b408e723cce9cb5816e7185622acacef]
stable/6.18: [7e303ef054e70d74de5cad6e3f209326e06a979b]
stable/6.6: [29f85073013a7013576ddd2e7d3158226b165a11]
stable/7.3: [a05dcd38b4d158f7325ae1831f9b516e71351bd8]

CVE-2026-143430: assoc_array: don't lose objects when a root shortcut
is split at level 4

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143430

Introduced by commit 3cb9895 ("Add a generic associative array
implementation.") in v3.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [20b436c1ae8d37032f888c725915729830dc52f2]
stable/6.1: [ae89c62ddd211e4b179660a91b58f801e35c30bc]
stable/6.12: [f4bd73f6c2d41cf80828ecbceaae76a95528e8f4]
stable/6.18: [aadaf6c7af2e5709e1ae4f19684403a541b3a54c]
stable/6.6: [ec1eace9490083e495c6f0e7738dcdcfe38d7adb]
stable/7.3: [eb7793e6bb05627e1259d85b7910988c5540b074]

CVE-2026-143431: net: lan966x: do not warn on MAC entries that are not
port destined

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143431

Introduced by commit 5ccd66e ("net: lan966x: add support for
interrupts from analyzer") in v5.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2cffcf1aeabb187e4f08fe4f5363128a3c45d786]
stable/6.1: [3f3fdfbbc053d4837161ce106d3b1434c18d1abd]
stable/6.12: [c21a9a1d17bd4dc61bc508c34f7bce8fb3b89169]
stable/6.18: [2c2017222291f83d83b2540de473402741d74311]
stable/6.6: [395854c19d84d04dcd536ff39d1cf6f328ec90cd]
stable/7.3: [d671999250049a2a551e2d03e56829ffcb52d705]

CVE-2026-143432: pppoe: drop discovery frames with no MAC header

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143432

Introduced by commit 8540827 ("pppoe: fix reception of frames with no
mac header") in v4.19-rc5.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [406bf2dc8d6d3e93fdae0b66d2ae99b6b62e479c]
stable/6.1: [415b2dc9bceaffa6e631ed09789721804f8f90d3]
stable/6.12: [c22199cc98f760729cd8d618eb3dd7b79c2b5141]
stable/6.18: [d299ec8dd1a79f1aed7967404fff79f0606c67fc]
stable/6.6: [0dfaa6748ee695f1389dff54d6b338d25d1ce6fc]
stable/7.3: [096c263e91e324d46c2c0cc6789081015819eaaa]

CVE-2026-143433: ibmveth: wait for the RX poll to return before
freeing the RX queue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143433

Introduced by commit bea3348 ("[NET]: Make NAPI polling independent of
struct net_device objects.") in v2.6.24-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3f872b34368c7c1d2a8900950e0fee4cb4dd9a34]
stable/6.1: [3ac536b1897f40e8077259f030d2a204f88f0842]
stable/6.12: [cae35642acea824a55107a8433ba0774931718c8]
stable/6.18: [9e32c90c14aa1d3b4d956c3d8cec6992b7238e86]
stable/6.6: [44897b0912a00119639bf75b0bdbcd6a2b76095b]
stable/7.3: [f06e26d0970f71b60e7244446a0fc601a57377f0]

CVE-2026-143434: net: bcmasp: validate minimum RX packet size in
bcmasp_rx_poll()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143434

Introduced by commit 490cb41 ("net: bcmasp: Add support for ASP2.0
Ethernet controller") in v6.6-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [07b624d2f5a4517d7d0022fbd4aef17e884b5686]
stable/6.12: [85cef2c7dff5086ed30a1e275ae8764f8ef8299d]
stable/6.18: [d3d8e29f3ecc6413e7cb61d1e776728e8c194852]
stable/6.6: [57c32d7640b26e494f9d8f5ff4ec3d82d09c52b1]
stable/7.3: [c13103e247cbfbb0a39bddadbb69efaa441092a6]

CVE-2026-143435: ALSA: pcm: Protect channel-map reads against runtime detach

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143435

Introduced by commit 2d3391e ("ALSA: PCM: channel mapping API
implementation") in v3.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bb4834d5242c4829c0d8467ee68eb25a9bafc38d]
stable/6.1: [f65e2c6c159b8d8a3235b7573d4bc176e5ee0d18]
stable/6.12: [9b06541e4c36ee67cf909965e40ed654fd8d7ddf]
stable/6.18: [639fa18439ad62566c5f34230a91c4802b1fa26f]
stable/6.6: [69518e80c154952ce30b19c57c9a89754c4eee6a]
stable/7.3: [2762cb36378cf162521cb6fcd073d1c39b3ffecd]

CVE-2026-143436: netfilter: conntrack: fix unlikely UaF in gc worker

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143436

Introduced by commit c6dd940 ("netfilter: allow early drop of assured
conntracks") in v4.12-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9836164821a46af07428bb2a5e14137bf0c7bd6e]
stable/6.1: [ef38f9f49f33b16f1e5c3d024c5ce08d76e2b5b4]
stable/6.12: [121ffd619f0fc9b6b381d1cc10debd30b7554cdf]
stable/6.18: [c711be46cea5ff8cb405497b794b43afe0736a1c]
stable/6.6: [3a2494170b4f21e4e76ded3ec6fdd961720c9c15]
stable/7.3: [e71b7f7760d9d612d4a65c0080c219f20433f645]

CVE-2026-143437: thermal/drivers/sprd: validate the sensor id from the
device tree

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143437

Introduced by commit 554fdba ("thermal: sprd: Add Spreadtrum thermal
driver support") in v5.7-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b17d799ce49bfaad68be5ff3df995b3bd021a9d7]
stable/6.1: [5e3325fa3ad3bdd703b94f27ea45768681d2881c]
stable/6.12: [a6e7f7cc84b3ac0d3891d22f6014431d62442953]
stable/6.18: [77e55f779c81495f66aa267f304429aaf2a56d45]
stable/6.6: [d21e20b3a2537affafaa4e9e0f69cf0a11857955]
stable/7.3: [92d81fb62050a7da1c2bfb998ab6319aec1fdb3e]

CVE-2026-143438: mailbox: pcc: Free the channel before unmapping the
shared memory

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143438

Introduced by commit 7f9e19f ("mailbox: pcc: Check before sending MCTP
PCC response ACK") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [4ac21f3fac3e8584fd395c59044a8e99ac618572]
stable/6.1: [4c0413dedc2f3b625c1e38322652bbcc1e319232]
stable/6.12: [0a4bff7d04987cbe7e83f53a93581540ebab2624]
stable/6.18: [6e76b5ad75e38fdc6f4c7f0b7b50b19c18a1b827]
stable/6.6: [15e85e98f4e8ecd179fb1d8281c13ee475dcb6d1]
stable/7.3: [8825d6836bfc56ef8651829cc2eb1255c7b33f1a]

CVE-2026-143439: wifi: mac80211: init radiotap iter after length checks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143439

Introduced by commit cb17ed2 ("mac80211: parse radiotap header when
selecting Tx queue") in v5.9-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e3cf8da7e0c560db67ac5ee8c9197514bb298ea7]
stable/6.1: [7b984d3e0593d39c0ebb15a8123bbeca984e3250]
stable/6.12: [e957bf70a0baa433c886921f1891b8a321f24b82]
stable/6.18: [f61fad975ced681821052b4d33abe388ff45bf27]
stable/6.6: [3549ab93f995d4991965a26445956bb35d80a676]
stable/7.3: [a9da56f46b23d1a152c8b9347db09a9d835b5b5a]

CVE-2026-143440: wifi: mt76: mt76x02: validate RX padding before use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143440

Introduced by commit 30ce7f4 ("mt76: validate rx CCMP PN") in v4.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [baf375ca58eaa24503f9febac75c056852694c3a]
stable/6.1: [d0d37ebd6be8a7375fe9be1c6f12915edb93e1b0]
stable/6.12: [46203e95bcf506033e54191251db2cfe7a8701ff]
stable/6.18: [0e4aaee954253e539fa99bb7f76fe69b5893f35a]
stable/6.6: [0690351e2cd3a4a26b29472ee87f46576f08c642]
stable/7.3: [9ad5277a9b5339ad72385b0351c53319596f4679]

CVE-2026-143441: wifi: mt76: mt7915: publish wcid before MCU add commands

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143441

Introduced by commit 8e3e756 ("mt76: mt7915: add sta_rec with
EXTRA_INFO_NEW for the first time only") in v6.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a2d1c02c59f84e982179751bced5fb2fd5bb4212]
stable/6.12: [c22341288d8cddd2c9b61c1ae3685b736d0bc74a]
stable/6.18: [9e44db2b0d5c930e42c1e5e642e83ef63e9b45d4]
stable/7.3: [a514f9a45cc7501fa6edfb7ce20b58b537731afc]

CVE-2026-143442: dmaengine: ste_dma40: Fix event group bounds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143442

Introduced by commit 26955c0 ("dmaengine: ste_dma40: Amalgamate DMA
source and destination channel numbers") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e66a9dbe04c71249cfb2a544c9c25d1b3b761fba]
stable/6.1: [dddd4811b3075f98d9560aaf657142b02d7171a4]
stable/6.12: [5d66d9e6b480198a371f4d0fa3747be174908a43]
stable/6.18: [6f957cd8c66c850845c6cd359a752e772ff10628]
stable/6.6: [fbd2eef9cb6621be692f5ab05ef5dd41b5d7c39a]
stable/7.3: [e9d08e45b12e815484886e4d0e6f11168e9437db]

CVE-2026-143443: dmaengine: ste_dma40: Fix logical channel bounds check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143443

Introduced by commit 26955c0 ("dmaengine: ste_dma40: Amalgamate DMA
source and destination channel numbers") in v3.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [57938e0c2a24f9f792fe9f611391ef6b58d1aa21]
stable/6.1: [29db0686abc81bc2412c77db74b1aada5acb6f32]
stable/6.12: [a0a885ded032ccddee9288230c56c800ea12ed10]
stable/6.18: [3bdc1c521ecb24713ae31cecc550658b1b19e3fb]
stable/6.6: [7db984d67028b356693385cdde07cda9fa9a5bf2]
stable/7.3: [3943d389093a64151e187682e075d8fff356b169]

CVE-2026-143444: SUNRPC: reject a client-side TLS alert record that is
not two octets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143444

Introduced by commit cc5d590 ("sunrpc: fix client side handling of tls
alerts") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [1e87497aac8d2d4aee9b288ba43f58d1690b9a89]
stable/6.12: [01f748ad343bccd38eff8cfcd225ed27bfe4c7a8]
stable/6.18: [0ad4ee432dbd3ae49685b5ed6ae8687714a3c042]
stable/6.6: [7443282c69c79d7aa665e047a51de7385639f7b0]
stable/7.3: [78628c745a47c409b072a716f491e73104706388]

CVE-2026-143445: soc: qcom: pmic_pdcharger_ulog: prevent work requeue
during remove

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143445

Introduced by commit 086fdb4 ("soc: qcom: add ADSP PDCharger ULOG
driver") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [66894a1c51366cc2d5c498178105dfe3bcccc1e4]
stable/6.12: [a26d6a9a7f300e688eada25d0b9385abb2b006d0]
stable/6.18: [cab9eebb29859acdc2869084b5a7ab24c2e276ed]
stable/7.3: [b093c10c2617fa2c0e09bc32d9768a1eb6beb6b4]

CVE-2026-143446: scsi: scsi_debug: Take the zone metadata lock before
the data lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143446

Introduced by commit 84f3a3c ("scsi: scsi_debug: Atomic write
support") in v6.11-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c9aedbcbff0fe31fabdea09600609eb30e05441d]
stable/6.12: [8accbdee95c2b0423eea568990e20fee07a15400]
stable/6.18: [4eba94e6c42a9f0d2a64be82d933de640ec9da0f]
stable/7.3: [326123fcbda92a1e1abd61da524e2b9bd4b58259]

CVE-2026-143447: media: iris: guard against a NULL hfi_sys_ops in the
interrupt handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143447

Introduced by commit d8a6a63 ("media: qcom: iris: merge
hfi_response_ops and hfi_command_ops") in v7.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [95f9e9fc9336ca4e8fb4ff0a76ddbde2f60bdb09]
stable/7.3: [b6cf7ae685cb3bee215de5b9cc226c1b04febf31]

CVE-2026-143448: RDMA/bnxt_re: Validate SRQ max_sge at create time

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143448

Introduced by commit 37cb11a ("RDMA/bnxt_re: Add SRQ support for
Broadcom adapters") in v4.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1894ed9a664d19c190ce1bd2146759efbae77e4b]
stable/6.12: [5f3703d392709db88a6001275d727548008f3e19]
stable/6.18: [53c20bf28da4dc13146f69640833c3c53e17a0b5]
stable/6.6: [a82077712572af127f71ea5606fed8b8b1c33001]
stable/7.3: [25fd9e64d73b0b5e8bebc05803a389324b6d1ee9]

CVE-2026-143449: bpf: Clear insn array jitted pointers on map reuse

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143449

Introduced by commit b4ce592 ("bpf, x86: add new map type:
instructions array") in v6.19-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9aa11c4656b7bd8a32869296603f117a49eadd6e]
stable/7.3: [b590245a755d0fd0abdbd7924f79080db4e9862c]

CVE-2026-143450: wifi: ath12k: fix out-of-bounds access on TX stats arrays

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143450

Introduced by commit c5c6228 ("wifi: ath12k: Add device dp stats
support") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c8f83d3389d1d1b318ac3bd2ae3d60c2862c90b4]
stable/6.18: [1649dbcdfb1b7e16ec863d45349295d397c62451]
stable/7.3: [c01db9560b6109e8d202ea72bddb0c58c341698d]

CVE-2026-143451: PCI/TPH: Validate the firmware Steering Tag response

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143451

Introduced by commit d2e8a34 ("PCI/TPH: Add Steering Tag support") in v6.13-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5c382ef425c875bf854d411fb0a45909878a233a]
stable/6.18: [8a3019bcd8e6e9adc07b5c532b3f9345e36ba31f]
stable/7.3: [7a1cbdcf274ebcefc9448a7ab61aa6c1896d0545]

CVE-2026-143452: drm/amd/display: Fix null deref of link_enc in
dce110_enable_tmds_link_output

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143452

Introduced by commit 992694a ("drm/amd/display: Enable DCN6 sources
compilation") in v7.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b51576a5d53eaf53e07b07c4841f6981e542b63c]
stable/7.3: [f76834e550a9d937ed5d9089d0eba4f5f89a29c5]

CVE-2026-143453: serial: sifive: fix off-by-one in console port bounds check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143453

Introduced by commit 45c054d ("tty: serial: add driver for the SiFive
UART") in v5.2-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bf961847813d9edcb5a9c089714069428d141fa9]
stable/6.1: [8190354ecb49c643e31265f0aef8cc0b9f869f77]
stable/6.12: [5ab93776d4d7b9a4cfcbc63e3a249439deac45b6]
stable/6.18: [4f23351fbbc90a1f0a299074f8b0dbf2d5ad94e4]
stable/6.6: [d3156724b2f2ded36ab8af9a6dc9cd6ee1e3fa7b]
stable/7.3: [5c455251ccab8abc7f66f9b54c0491a63fb8b94f]

CVE-2026-143454: RDMA/mlx5: Use DEFINE_RAW_FLEX for leftovers flow attributes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143454

Introduced by commit e91fb8b ("RDMA/mlx5: Avoid flexible array
warning") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e43913aabd35eef837edef29e93f15e15bdeeacd]
stable/6.18: [2398e9e726cca24b2535ba2bb30ec088487602d7]
stable/7.3: [4a8216314e864d94cbda0c5212aab3fa2020e64c]

CVE-2026-143455: thermal: gov_power_allocator: Fix NULL pointer
dereference in update_tz()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143455

Introduced by commit 912e97c ("thermal: gov_power_allocator: Move
memory allocation out of throttle()") in v6.8-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d3515092f1bff9cfb4d99ea82dcd4ac66f32f50d]
stable/6.12: [92bbe16fa31693144e199b2843fc46e0959a6712]
stable/6.18: [a51779512fd1a8555f17a59f662de6b1a7db0692]
stable/7.3: [fc28db21ba3f6d449fa93fe1ededa3ca90310f28]

CVE-2026-143456: crypto: qat - avoid OOB read when stripping RSA leading zeros

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143456

Introduced by commit a990532 ("crypto: qat - Add support for RSA
algorithm") in v4.3-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ac508238898058f0b09b18a7891fb31279617781]
stable/6.1: [e27e3ede7a65e1a5e58e7a46b3e85d9cfb066c23]
stable/6.12: [a18c2bdb4686de91b24020e1590ee5e7d7886e2a]
stable/6.18: [ae9ea939ad52e5f4dca93f49e5f62a1b88bf7cb5]
stable/6.6: [e4f4ed956733a562a77a515201d737eda14dbb52]
stable/7.3: [39634fe8cee9833891290cf5174cf06472ecef83]

CVE-2026-143457: pwm: lp3943: fix NULL pointer dereference for an
unconfigured channel

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143457

Introduced by commit af66b3c ("pwm: Add LP3943 PWM driver") in v3.14-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [17dbb6938d3ab444cd6be1c95506450595a8800d]
stable/6.1: [df4397c973a347a5e956bc8687d0995330455a4d]
stable/6.12: [a586dc64158bffc879656f1da4f679185e961c48]
stable/6.18: [bd766beb93b552fb365f9e3961ce8a63f867d0a5]
stable/6.6: [a84360e2866e629955e5d7871a3daf6866c89686]
stable/7.3: [3c5cc1ac12dc62fc3007b04aaec4ea9c0fffeda3]

CVE-2026-143458: efi/cper: Read only validated fields in cper_mem_err_pack()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143458

Introduced by commit 2dfb7d5 ("trace, RAS: Add eMCA trace event
interface") in v3.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [92480a2b00a15b0add512b6fc474151ec5340a8e]
stable/6.1: [c8b1759e49003a5d0209aa5059d30d7ed6261c99]
stable/6.12: [94a9bffd88863dbb1572b03fe9675b1a9c785067]
stable/6.18: [cb567ce5e4c776d9b0f06821f3b84ed5c55f6018]
stable/6.6: [74cf6dfe833a10d60e1cbd1fe46f741a55e75f57]
stable/7.3: [b824024d2c8a2dcb3fca591c671153ad1e931691]

CVE-2026-143459: ACPI: extlog: Validate PCIe error section length
before payload access

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143459

Introduced by commit e778ffe ("ACPI: extlog: Trace CPER PCI Express
Error Section") in v7.0-rc1.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [5eefd849e26506170552e614496d094230650e78]
stable/6.18: [4cd50b8bce63eb71f4fe648bee5e5e2276e90ecf]
stable/7.3: [37133859331b67bea6cf23c8b6bf55968d8c9f85]

CVE-2026-143460: zloop: fput file after failed zone init

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143460

Introduced by commit eb0570c ("block: new zoned loop block device
driver") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [134ffb0755626c91af82fc7debc8b6f75f1f777e]
stable/6.18: [4a8c81177e75ff43daaab0634a4a744dcfbbdd2a]
stable/7.3: [6369ee8c5c4dc0a5b3823204b9b39b17e5af003b]

CVE-2026-143461: net: fix frag_list leak in skb_segment_list() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143461

Introduced by commit 53475c5 ("net: fix use-after-free when UDP GRO
with shared fraglist") in v5.11-rc4.
Fixed in v7.4-rc1.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [546daf344420b5dce27eded3ad15be12628dd185]
stable/6.1: [0cec606065876b770f81bff1506706956afbf954]
stable/6.12: [2942c8bcfa5615d4b6e36d40035c3d96cc47d2e6]
stable/6.18: [05d3740bc91a3d0e3d68eb68881969d437f41e0d]
stable/6.6: [90fddb8d4d0602d00c9747f6bc48dd1c58ca6693]
stable/7.3: [ed887c24ea5aca455dfd61498e3a771a3ddd95e7]

CVE-2026-143462: arm64: dts: ti: k3-am62p5-sk: Fix wkup R5F memory region size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143462

Introduced by commit b05a6c1 ("arm64: dts: ti: k3-am62p5-sk: Enable
IPC with remote processors") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [93cfb76923603ccaec3720dec065a7874458e67d]
stable/6.18: [921b0c58af2069983df149e6a2f2fa0b68005d84]
stable/7.3: [b1ed1158d4dbc898f88166733c6d960bf88b6c9b]

CVE-2026-143463: arm64: dts: ti: k3-am62a7-sk: Fix wkup R5F memory region size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143463

Introduced by commit 77c29eb ("arm64: dts: ti: k3-am62a7-sk: Enable
IPC with remote processors") in v6.16-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8d36eb58c06b867f29a8df2f39f7fe6718c726af]
stable/6.18: [4e227dcfc5193033adc03c3f370c982f35941c2b]
stable/7.3: [29c6f2df73d6a5cfd1a514edae1b20a48a86bd3c]

CVE-2026-143464: arm64: dts: ti: k3-am62d2-evm: Fix wkup R5F memory region size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143464

Introduced by commit 1544bca ("arm64: dts: ti: Add support for
AM62D2-EVM") in v6.17-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5dd0e5b9d5f67276ff291f30da9bf5a17a46c48e]
stable/6.18: [cfc806c63d591aa0cfa01849ab96ccaf77ea18ba]
stable/7.3: [f0b01d789c4ed8c2f24da7fd54105c0bf04481c7]

CVE-2026-143465: arm64: dts: mediatek: mt8188-geralt: Enlarge SCP
core0 memory region

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143465

Introduced by commit e36be19 ("arm64: dts: mediatek: mt8188-geralt:
Enable first SCP core") in v6.18-rc1.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [868297e3ebcc5c9b0e7cada19c82b11068faf4bf]
stable/6.18: [f1162e55f23bb9a287dd5cc70cff411fb0480ccc]
stable/7.3: [2645033a40fdd4e89a8444e9305c8074e2d4b42c]

CVE-2026-143466: ipv6: Remove IPV6_ADDRFORM.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143466

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc1.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [31c5ea8a3296e1486ac34bccea452bfe8c0bb1f9]
stable/6.1: [f26c1129ba1fbfb6317519f88b9968186faac72c]
stable/6.12: [cb723852b70eb2c62029bdcc8bd38f403ae693c9]
stable/6.18: [a7f41d9ea7250eb269b65a3692ea382eb0c6d0d2]
stable/6.6: [4856bd8d32c2a0344014e89a39739bb66045f1d1]
stable/7.3: [a4f8aa1c6107954e29cf400ef94a7faec82149a7]

CVE-2026-143467: vhost: split out-of-order used ring batches at every wrap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143467

Introduced by commit 4afb52c ("vhost_net: batch update used ring for
datacopy TX") in v4.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5570a998b884c988dbe105430d7e2d8e9411e37e]
stable/6.18: [9772f33db33cc4535756cfb73a08b3ca0fe934c1]
stable/7.3: [13226cacd346efcb8b8c5b1fd4898f793b9a6882]

CVE-2026-143468: net: usb: lan78xx: let unregister_netdev() stop phylink

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143468

Introduced by commit e110bc8 ("net: usb: lan78xx: Convert to PHYLINK
for improved PHY and MAC management") in v6.17-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9280128245612b30ca4a238daa6a777b0f4e583e]
stable/6.18: [fbaa4b7774bb079f004dd5d7cefb8ae946b69db9]
stable/7.3: [804e9f713633e25d903690fa712d7dc995d370bf]

CVE-2026-143469: mm/shmem: don't drop a folio whose swap write failed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143469

Introduced by commit fc2c196 ("mm/shmem: fix swapin livelock on a
mismatched large swap cache folio") in v7.4-rc4.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
stable/7.3

Fixed status
mainline: [e3464357e282d164ce873bfb4e259996cea3a564]
stable/7.3: [1fd43cb096f3f9ce1e3e5e25ff2c991f3f2c7c17]

CVE-2026-143470: ipvs: avoid stack overflow from recursive connection expiration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143470

Introduced by commit f9200a5 ("ipvs: avoid expiring many connections
from timer") in v5.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d4e4cd04de2c47ed05f837a26edd20c56be3f097]
stable/7.3: [3fdd20c047683c46683163b7b5af0d4177a2918c]

CVE-2026-143471: ipvs: fix problems during connection deletion

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143471

Introduced by commit f9200a5 ("ipvs: avoid expiring many connections
from timer") in v5.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ae07c10854f7ac38da02e8313a59dfcfeb44a61]
stable/7.3: [485c027641e45ab1aecee9ec55d1b09950aacb77]

CVE-2026-143472: i40e: avoid resetting BQL state when freeing
temporary Tx rings in set_ringparam

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143472

Introduced by commit 9f65e15 ("i40e: Move rings from pointer to array
to array of pointers") in v3.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e3916fa03f4d300be91468a7b7a608d38b6b3277]
stable/6.18: [2a4cdc0bf6229fe87b601d6812682e68c94a2e0e]
stable/7.3: [a7cd7650d10dae35d4aeace96caaeddfb037effe]

CVE-2026-143473: gpiolib: free the label of lines released after their
chip was removed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143473

Introduced by commit 35b5453 ("gpio: remove gpio_lock") in v6.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4bc5e234e10866ebaad01ce11ed08f64333dcac0]
stable/6.12: [ac2946fe50c0aa4d211ec1157da7c0335b12cc57]
stable/6.18: [ece1c07224681779462b338928da2b41133a4f02]
stable/7.3: [1b5732ac09f41966b2599d908778f8d843f510b3]

CVE-2026-143474: gpiolib: don't overwrite the entire flags field in
gpiod_free_commit()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143474

Introduced by commit 35b5453 ("gpio: remove gpio_lock") in v6.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [63d7aedf6add8a24415af4c010588f63fa7296ab]
stable/6.12: [9a53fd19aef07d061c3de24460d0f478ee426539]
stable/6.18: [7a50ca796e49173a0f9c2b19f34dfc67de8a4d62]
stable/7.3: [b7436e71f7ccdef4a74f8d3ac1fcb3ea817fd879]

CVE-2026-143475: accel/rocket: Fix drm_mm UAF on close vs in-flight job

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143475

Introduced by commit 658ebea ("accel/rocket: Add IOCTL for BO
creation") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c3fe8795ecd844d0bf76102217bec01cce01b715]
stable/6.18: [b06f7929cfc7da77eac093b7079afde864ac40e3]
stable/7.3: [d3fb99546e1c7032a60b07ef43a628daa8d72017]

CVE-2026-143476: accel/rocket: put IOMMU domain on BO creation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143476

Introduced by commit 658ebea ("accel/rocket: Add IOCTL for BO
creation") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90035d3f26e011e16fcf9c5071571f0d956b5219]
stable/6.18: [cbe5124f218e0eda0a558d384d07fb58ea776773]
stable/7.3: [0495a29d896562d73094c0235fbb4446c4292ce7]

CVE-2026-143477: ext4: fix OOB memmove in ext4_xattr_set_entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143477

Introduced by commit 67cf5b0 ("ext4: add the basic function for inline
data support") in v3.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e290c77088e6f829f7d1d88c915f2a2fb22241e6]
stable/6.1: [acf9d854b914544967879982873b0285199a9ac6]
stable/6.12: [ed897f2b392cd8025fa4a474eff2575f255bb09f]
stable/6.18: [0af876c2d5fa29764981823a9f52d78ee56ec1bb]
stable/6.6: [c728831812d81a842c7a928ecb80be9865e1ae28]
stable/7.3: [0edea1dd1df77b9d63237de7d6d7b8add3d569b8]

CVE-2026-143478: KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143478

Introduced by commit 00d60fd ("KEYS: Provide keyctls to drive the new
key type ops for asymmetric keys [ver #2]") in v4.20-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f779bd424bf27e17cee57c94f068328be29f3662]
stable/6.1: [42340d2b4170e5bf9d9b08148891a45376eaecdf]
stable/6.12: [5b224119b10c9651399b1ce4c02e9d8dee8de832]
stable/6.18: [89271202db7b08179c0f38973cd74f2126d3036f]
stable/6.6: [62d7974b55568c38b6f9701fedc4b5656cf83e8c]
stable/7.3: [85c4453d2a5b99af6d3bf892b69cf478a5db2066]

CVE-2026-143479: KEYS: serialise key instantiation against keyctl_chown_key()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143479

Introduced by commit 5801649 ("[PATCH] keys: let keyctl_chown() change
a key's owner") in v2.6.20.16.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [899af9ffd2671351e5402d572934dd59b5e91ae5]
stable/6.1: [4614acbf50187d93e34297c0be6eac42f942427f]
stable/6.12: [da7f66d03956e2033748966043d053c73a63f5a0]
stable/6.18: [5d584c198740d58c64c82ea8a4870d718ee78570]
stable/6.6: [dfe8003510f50efacce545fabb13651c471807d4]
stable/7.3: [f484f069d2f4ba862991050f595fe89e5a99dba3]

CVE-2026-143480: KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143480

Introduced by commit cb481e5 ("KEYS: fix overflow in
keyctl_pkey_params_get_2()") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt cip/6.1 cip/6.1-rt cip/6.12 stable/6.1
stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [484dc27f031229b374446cf038fa9c7a84d0f725]
stable/6.1: [06fa1f0ae34a1ad0fc4cfd7a6c27cc50f3c5b0d7]
stable/6.12: [690f41183b6f185c7b13addc12ecd55467e1f659]
stable/6.18: [783438ec8e6f374b4501627031f2ea6829856aed]
stable/6.6: [bfbe12182d991393b3cd3c04ab990a9197deefa2]
stable/7.3: [5ee4a727f1b7446590ae8e91687f012881625cf0]

CVE-2026-143481: KEYS: Fix crash on big_key read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143481

Introduced by commit b6f61c3 ("keys: Implement update for the big_key
type") in v5.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1bcff832c48d83c5132662bec83bda37f566d8a2]
stable/6.1: [66a31a40eb296450a40bf2e8a8fc7241acafec8e]
stable/6.12: [a5ba384bb19d1788e62feaa6c422312c6f68318f]
stable/6.18: [1359cff96b6d8a597f024d3e83423304380eff79]
stable/6.6: [f9c2d92f10f727f64a7cf9e0e748f349213ae2d7]
stable/7.3: [86e4352fc9162def475deb054b021fffba3638a0]

CVE-2026-143482: ALSA: hda/tas2781-spi: Set tas_hda->dev in probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143482

Introduced by commit 28a09d9 ("ALSA: hda/tas2781: Create an
independent lib to save the shared parts for both SPI and I2C driver")
in v6.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1458f8c2282975f2bd7467cd3c3cf4c0c58c1ca]
stable/6.18: [cb22158b9bfb31a4d330353c4d122df05678c60d]
stable/7.3: [a93182bfa319f2ba8e6dc945409dae180e13e498]

CVE-2026-143483: ALSA: timer: Protect the slave instance flags with
the timer lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143483

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8e324d767bdc5ab38b0e1e921e786ff9ea514188]
stable/7.3: [8bf8384e53772a1d101989d416a80c8ba01c7266]

CVE-2026-143484: ALSA: usb-audio: Don't queue playback URBs after stop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143484

According to the .vulnerable file, this bug was introduced by commit
8fdff6a in v3.5-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5a6fcabe156e91c6ef2435a74f2d16e6dd39f7c7]
stable/7.3: [31eb351d94f8cdaa1d5ef3c844f1da3fc5957b57]

CVE-2026-143485: ALSA: oss: Fix deadlock at unregistering (again)

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143485

Introduced by commit 742ecf3 ("ALSA: core: Use guard() for locking")
in v6.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [dda2d9cd1fcd9ea1e4a93657e7386fde37d7e2ba]
stable/6.1: [79c289ebca9abdc2f8e1c46b452f6b971f4e18d5]
stable/6.12: [fecfa33d539e4efdb6eeb8aafc4260d10727dffa]
stable/6.18: [c2893268c48ac3a8a5ee7d3d5654b95677275b5c]
stable/6.6: [b542951f567d5271564f2c55958421bfdc4c78e0]
stable/7.3: [9565121f334838a6dd25dbec5b09afd3a46acf95]

CVE-2026-143486: ALSA: fireworks: Abort the transaction on a bus reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143486

Introduced by commit bde8a8f ("ALSA: fireworks: Add transaction and
some commands") in v3.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [890eff85e8a01012e1d3b6c54cba787416331381]
stable/6.1: [86a0c7f5bc7f9580ae944d7120e6e05c9db7e473]
stable/6.12: [c23d3eb0bf9ebaed04042843e4f47280eb4c8a7f]
stable/6.18: [c498fa8eaf2f4e2bbae6b8b4016b6e7b1d42e518]
stable/6.6: [8419b1f64d4d3d65556c89161112174503d61a4c]
stable/7.3: [7119ffe26734a620d97572d4540c8a5f26048721]

CVE-2026-143487: ALSA: firewire-lib: Abort the FCP transaction on a bus reset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143487

Introduced by commit 31ef913 ("ALSA: add LaCie FireWire
Speakers/Griffin FireWave Surround driver") in v2.6.39-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5e8802bf480da76634a8ac929c29af7b7acde615]
stable/6.1: [f7ab621496a2115743ca6befe9973e37ad522f1f]
stable/6.12: [e83c681656f8aa773d091e67adfa5c79e09ad5f3]
stable/6.18: [67b2ad77221ae90a3cc32a333ca20dda7435ee46]
stable/6.6: [4f6e46570d2354dc7157d9741f3b8b88dd46b1f7]
stable/7.3: [8c11a0ce6f579d36628459f0b4dd2c91fc104731]

CVE-2026-143488: usb: gadget: f_uac1_legacy: fix double close of the
ALSA devices

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143488

Introduced by commit f3a3406 ("usb: gadget: f_uac1: convert to new
function interface with backward compatibility") in v3.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ba4bbac98e65c6998cac4ea2b63baf2159d00a8c]
stable/6.1: [abbf6d9e62ce4f414e146e9913ab7cbd09927bd7]
stable/6.12: [19cf6085961e4a5e219c9c29898c64f8adc5e581]
stable/6.18: [5356bf71c5a19e5ad717549a6681af11ff8a57a0]
stable/6.6: [7d2f4c1b2dd96e23063de7dad6adebb755922d19]
stable/7.3: [ee5b425c8a0f3a3e347efbb05c252e02ef5fffae]

CVE-2026-143489: i915/vma: use kfree_rcu to make sure vma are freed
after a rcu grace period

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143489

According to the .vulnerable file, this bug was introduced by commit
93159e1 in v5.8-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4cd3c5bdf16789fc8c8736ed1a1a645b8cecb3b6]
stable/6.1: [cde9b2033979d736049271305994eecbb318ec63]
stable/6.12: [216cbf3c75f888a65998983c989807f917687566]
stable/6.18: [4034f5cba48c66ee303bb14477bcd114992d8fc0]
stable/6.6: [aeeff09016b9b44559f78948cfc622358115dad6]
stable/7.3: [1514be318a2c3b63503925f375b9b8e74b9ec4c2]

CVE-2026-143490: vhost: reject used ring batches larger than the ring

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143490

Introduced by commit e2b3b35 ("vhost_net: batch used ring update in
rx") in v4.16-rc1.
Introduced by commit 4afb52c ("vhost_net: batch update used ring for
datacopy TX") in v4.19-rc1.
Introduced by commit bfcde6b ("vhost: fix dirty logging for in-order
used ring entries") in v7.4-rc2.
Fixed in v7.4-rc6.

Bug introduced commit was backported to following branches.
stable/6.18 stable/7.3

Fixed status
mainline: [700737df3b825a1b9d0724acfc62b177f1e723df]
stable/6.18: [a35c0271da1fd93d94cc43ce8541ec305e0afcd8]
stable/7.3: [4f17151d63232ebc5c873fd3438c1356e28309fc]

CVE-2026-143491: vhost: Run TIF_NOTIFY_RESUME work in the vhost_task loop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143491

Introduced by commit e1fad12 ("sched/fair: Switch to task based
throttle model") in v6.18-rc1.
Fixed in v7.4-rc6.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f20d30ff369de1f995546d11888d2b70b089afa4]
stable/6.18: [82141e2bf67dd23cfbb5c7beea0027d673ba96b4]
stable/7.3: [3aeb92f46cc66ccc1decb0cc774cb896e8710acc]

CVE-2026-143492: ipv6: Flush exception route while replacing nexthop.

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143492

Introduced by commit 7bf4796 ("nexthops: add support for replace") in v5.3-rc1.
Fixed in v7.4-rc2.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9401b428b5d4dfe1fd5752973fd02b4e9cd05536]
stable/6.1: [20f3af442310439fa85b6a9b438e4b8dc50d2453]
stable/6.12: [b273728f0928071e775786f39af521522d33d1f5]
stable/6.18: [fe78bd07cd182cdd261baecb93d61d341bf2fdd7]
stable/6.6: [ae5bce65c68ec3db1cff0de1983acccb6fd391c2]
stable/7.3: [52550818564aaa5b60b3cf7dfa281ac5117c08ac]

CVE-2026-143493: tracing: Take trace_access_lock() in tracing_buffers_ioctl()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143493

Introduced by commit cf9f0f7 ("tracing: Allow user-space mapping of
the ring-buffer") in v6.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2891516d90b4dc9d41aa55fde08882e40c7c0336]
stable/6.12: [334481e7027f66892a4d2f12c8a5d1476a2637d2]
stable/6.18: [363b93ded11c04bac5b92eee041f6ded0a18966c]
stable/7.3: [c4e0e701ecdd4fdfd4205ff54221cb8727aea175]

CVE-2026-143494: tracing: Ignore .function on the function trace event

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143494

Introduced by commit cfb58e2 ("tracing/filters: Dynamically allocate
filter_pred.regex") in v6.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [56ce4ed6316cae9536ea891d6686b92f1d930c00]
stable/6.12: [898ae86caa016a60ac6a2b854dae3d8bd794e034]
stable/6.18: [2b17c05fdf166f465549ac2cd74b6d007477b720]
stable/6.6: [d5056f6de1e528c912650b5da5f1daadf15548bc]
stable/7.3: [56ca039905c288dee8142ee1e86e6064a71903dd]

CVE-2026-143495: tracing: Free tracer resources on instance creation failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143495

Introduced by commit 428add5 ("tracing: Have tracer option be instance
specific") in v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a20691808762d48ae38191cf856878e4c901b553]
stable/7.3: [de11ccef343fbab2d03d1f5cba0fa10b011ced24]

CVE-2026-143496: tracing: Drop the synthetic event ref when clearing
hist triggers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143496

Introduced by commit 4b14793 ("tracing: Add support for 'synthetic'
events") in v4.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2b3bed9617bb71c9b1893d9f54ef8df59a239224]
stable/6.12: [8b43b1bf26622dd82a85117ea9693dcdbe99d184]
stable/6.18: [ca9193a55c67f39bf46c18abcd0d716546af9cfe]
stable/7.3: [fc6ded4ee9795bc84af4452c553f72e80293b2c7]

CVE-2026-143497: tracing/filters: Treat zero-length dynamic strings as empty

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143497

Introduced by commit 10f20e9 ("tracing: Have zero size length in
filter logic be full string") in v4.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [97adb02064c6e3f378523b35563848cedbc23ec7]
stable/6.12: [1caced182b84ad7d5424a3d0f6a65baca7ce7451]
stable/6.18: [19af5a266750b76631bb79978cda07c179189334]
stable/6.6: [183ce32e4df8128d2474488ffcff861341d3110a]
stable/7.3: [127d3772a68ee3254931d13386bdbfc5c97eb740]

CVE-2026-143498: tracing/filters: Check for missing operand after
operator in parse_pred()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143498

Introduced by commit 8076559 ("tracing: Rewrite filter logic to be
simpler and faster") in v4.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [42647658bdd8434a90c1b63391081396f36820ba]
stable/6.1: [ecc4125e3980c3c70d9bf2d2637052da753d6088]
stable/6.12: [8d10edae4a4ecdac925abf3e7e27a89dc53bd0fa]
stable/6.18: [957038d215cc3f935b6e050c0f7beb318c69be3e]
stable/6.6: [bb17f6a4f70a37b76c5626ccff50378c7921277e]
stable/7.3: [fe907b4ab4afdb2e09671964204ca923db872025]

CVE-2026-143499: tracing/user_events: Don't free an event that a
dynamic event still references

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143499

Introduced by commit 7f5a08c ("user_events: Add minimal support for
trace_event into ftrace") in v5.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0fbdc293697a5d72dc985e533eef5155a1b264cc]
stable/6.12: [84dd413db690096a021ec71b8ffdad02e5c15455]
stable/6.18: [43b5cc736680301e8185ced351dda991db198752]
stable/6.6: [6cd1d1ac8a8364bc2fa6a1226bbe53ab3c21403b]
stable/7.3: [727af8c940884d73c55892edcdc08d5230125cd8]

CVE-2026-143500: tracing/osnoise: Don't start a kthread in timerlat
user-space mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143500

Introduced by commit e88ed22 ("tracing/timerlat: Add user-space
interface") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5f855410554564ca05903979e6dab96e754d8773]
stable/6.12: [a043dfe9886c88a4422873b63a737be5b7665e4f]
stable/6.18: [3763a1d900ad2c2efe3c1dc3f9e64bddf8795571]
stable/6.6: [862d51dee9854a2002e6e84acfc2770c7c727ef9]
stable/7.3: [45c44537d86ff335a853a109c88500ccd3388957]

CVE-2026-143501: smb: client: fix times assignments in cifs_posix_to_fattr()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143501

Introduced by commit 3d519bd ("cifs: plumb smb2 POSIX dir
enumeration") in v5.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8b456f136a76a29fee8d36934740cb7f7fb5c837]
stable/6.1: [b8f3d46a094a7073eb1ba8ec6213d5a99e962e6a]
stable/6.12: [9bab98e3cd472e74d913226213c8d495b2ee4b5a]
stable/6.18: [6ecc1dfa993d791616f10f0538502aa26facb126]
stable/6.6: [6490a07e070669e9ca248bd0630c38c44fd056a1]
stable/7.3: [3d8621ab0ea41939169f2a899b033e288fd7296d]

CVE-2026-143502: smb: client: fix busy dentry on unmount from
persistent handle reopen

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143502

Introduced by commit 340cea8 ("cifs: open files should not hold ref on
superblock") in v7.0-rc3.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [340ca61e9d31c31403013dc9190550d615844828]
stable/6.18: [fd2b7dbc4726d21bc705921c9b814bf2eaf0ad46]
stable/7.3: [182cb05e7d0b1dd3c2e93dbcb3b9ceb2d2ae0c1a]

CVE-2026-143503: smb: client: fix busy dentry and inode on unmount
from late oplock break

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143503

Introduced by commit 340cea8 ("cifs: open files should not hold ref on
superblock") in v7.0-rc3.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [a10ec8dba77799a0460a4b3dfcac040ac452a325]
stable/6.18: [2cdde4edb301dc4e8dfd3e6b4ebb15ecb6c85f12]
stable/7.3: [58441721c22999829ef24a43185d7d8008adc85e]

CVE-2026-143504: smb: client: fail SMB2 responses with a bad signature

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143504

Introduced by commit 3c1bf7e ("CIFS: Enable signing in SMB2") in v3.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a5bd7a2bbb787483cd69ecf099e2b591e3633b2]
stable/6.18: [bd6f419526b52b2bb5509181877e9cb2269975ae]
stable/7.3: [1b0ad6a7629630dc37815b655522d833ae5a728f]

CVE-2026-143505: smb: client: don't use read data that failed
signature verification

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143505

Introduced by commit 1da29f2 ("netfs, cifs: Fix handling of short DIO
read") in v6.11-rc6.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a1a0ef3ba8e802060bfc2b0ebf131a2cf98c3b71]
stable/7.3: [80e80d00b40687245f8de67476b6de44cfd089c3]

CVE-2026-143506: smb: client: do not let the server grow a write subrequest

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143506

Introduced by commit 3ee1a1f ("cifs: Cut over to using netfslib") in v6.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f834c81f108f8bdb0e3aa8375a536fb6dda56c70]
stable/6.18: [583484a3f8fe709e41f77bfc1542bf45b0245c11]
stable/7.3: [669c028ac8c5d430ca15f53c96dd9ca6399bf7ae]

CVE-2026-143507: scsi: target: iscsi: Check for existing sessions only
after authentication

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143507

Introduced by commit e48354c ("iscsi-target: Add iSCSI fabric support
for target v4.1") in v3.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [48d3b732e5ad3fffe74e033d9a3cf47ebaa314b0]
stable/6.1: [3ba55540ce15d6a7810a8820204f7fbbecfa872c]
stable/6.12: [be1064825b714218a7f1069fc87a8bab16e3f227]
stable/6.18: [0de8dc44cf5f0cb6f76e0d512397a7684c90a243]
stable/6.6: [ce1411700946fee25d55d706bf01c288b7bb1313]
stable/7.3: [17738e8bb3cc40f2197bf8857f78a2e0016c6145]

CVE-2026-143508: scsi: target: Fix NULL pointer dereference in
target_dev_alua_lu_gp_store()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143508

Introduced by commit c66ac9d ("[SCSI] target: Add LIO target core
v4.0.0-rc6") in v2.6.38-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fe5988e8708e1d42cb844bd9ac8f0a51388061fc]
stable/6.1: [0d602d97200c8dd20a69a3aed523c701ae10ff8e]
stable/6.12: [4b42e27e18db33308d455bf8926b99ac01961583]
stable/6.18: [24b9a33b11cfdbd832cf9e55cc8e4a00618cce8b]
stable/6.6: [52517c20ec2250572a750ec9874305405679068d]
stable/7.3: [7332323b0a8478a71a855f1034ed09a5deec2e5a]

CVE-2026-143509: scsi: target: Fix NULL pointer dereference in
core_alua_do_port_transition()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143509

Introduced by commit c66ac9d ("[SCSI] target: Add LIO target core
v4.0.0-rc6") in v2.6.38-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0bb6614132c64205a3c40c32dc1494c1bfeffe1]
stable/6.1: [a60373cff7a4865d4ab5aa126d58dafbc6ce6957]
stable/6.12: [caee4911d1a7b613f91387a1c774c19bffcd6402]
stable/6.18: [33f3e7edbf2f70727f55cb7b334bbfda4666daac]
stable/6.6: [266f98ff818bb1ebfafb1b64e691973b6cf60739]
stable/7.3: [ee12e6f0ca4e01ad9c8dcbd05ab5cf8d71a4fe00]

CVE-2026-143510: nvmet: zero the entire Get Log Page transfer buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143510

Introduced by commit 11ad507 ("nvmet: add error log page cmd handler")
in v5.0-rc1.
Introduced by commit 83acb24 ("nvmet: implement supported log pages")
in v6.13-rc1.
Introduced by commit 0866bf0 ("nvmet: add commands supported and
effects log page") in v4.19-rc1.
Introduced by commit e973c91 ("nvmet: implement supported features
log") in v6.13-rc1.
Introduced by commit 266b652 ("nvmet: implement endurance groups") in v6.13-rc1.
Introduced by commit 5fd075c ("nvmet: implement rotational media
information log") in v6.13-rc1.
Introduced by commit 5a47c20 ("nvmet: support reservation feature") in
v6.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad606ae5635b68e324005aaa06421be752619dab]
stable/6.18: [61a535bf04c9be6995fd56c865a8c47327407236]
stable/7.3: [7b51a8248888b3821c33b7ca71c0e63b492abc41]

CVE-2026-143511: nvmet: use overflow-safe range checks in the file backend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143511

Introduced by commit 9c891c1 ("nvmet: check fileio lba range access
boundaries") in v4.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcd5316e708d418f03707c183571549ad878cfff]
stable/6.1: [fa0d45bcce5126932e75100d616c14cbfc4ada23]
stable/6.12: [c4de4a3e2c4c609f8edb937862964f69603ed5ae]
stable/6.18: [5f25062741d231370ea9ad7dfb88a529f8751046]
stable/6.6: [1d52322340c5defa53353b0d2c22709c61e0996b]
stable/7.3: [e170b3bc2a0517a1ba42405d32cb37a234e39ebd]

CVE-2026-143512: nvmet: roll back queue bindings on connection failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143512

Introduced by commit bb78836 ("nvmet: fabrics: add CQ init and
destroy") in v6.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3f82752e089283eb8204b9d2ebd8246077031173]
stable/6.18: [9a12669e2c0858031848111ead44581d4825a30d]
stable/7.3: [f5fb082e505ca602640deb4242dafccfba14152c]

CVE-2026-143513: nvmet: handle short reads and writes in the file backend

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143513

Introduced by commit d5eff33 ("nvmet: add simple file backed ns
support") in v4.18-rc1.
Introduced by commit c6aa354 ("nvmet: add error log support for file
backend") in v5.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1738de07a79b9abdcffe03571c442033b80e7fed]
stable/6.1: [648baf721d55c91726f66c9012ca2ae701a3ecd8]
stable/6.12: [8c2a58146c5d039444de79f9d31b511537a4213d]
stable/6.18: [fc0ed3dd66df8b152b12f097fd812e396626dafd]
stable/6.6: [16fcd0acb393a8ef6fff2f995d5f4a3eba0ef759]
stable/7.3: [b033f8e91355c6dd5e0d25c4b52f813868b09766]

CVE-2026-143514: nvmet-tcp: only wait for in-capsule data for inline SGLs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143514

Introduced by commit bdaf132 ("nvmet-tcp: fix a segmentation fault
during io parsing error") in v5.13-rc1.
Introduced by commit 872d26a ("nvmet-tcp: add NVMe over TCP target
driver") in v5.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [9dac3b1aa2a99e126a5504b7f5bc781c8b2771e0]
stable/6.1: [21991b190a2f65d902e23af4fbcac91e8c535b49]
stable/6.12: [02a0d692572f94220673dad6e8adabb73b176bd7]
stable/6.18: [8362a79c8f1b591f5156bc4d5c55df3ce6f3b148]
stable/6.6: [dc91da78087df2ee3bcfdc9ff81e2eb1c6550b60]
stable/7.3: [e5293314b07fd3831f2bb3c66dee243e0a261289]

CVE-2026-143515: nvmet-fcloop: free the LS request when delivery fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143515

Introduced by commit 772042d ("nvmet-fcloop: allocate/free
fcloop_lsreq directly") in v6.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c1f99419b6cc51892e259497c8e10a5d079621a]
stable/6.18: [33362ab247c497a049cd3e9375681cfa2f77b8c5]
stable/7.3: [b01c139d9f8244904f39b3d34fad80d56f7caa4b]

CVE-2026-143516: nvmet-fc: reject duplicate queue IDs on Create Connection

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143516

Introduced by commit c534320 ("nvme-fabrics: Add target support for FC
transport") in v4.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [153eac284ebf68be74993643e9b2fe2f9b2b1d88]
stable/6.1: [1c823a719233bd742debf3ba64e1088a27c610b3]
stable/6.12: [5b673da4aca152e95a6c11d47de20f40496a6d46]
stable/6.18: [9233dbf9e7d646f86a58cf9d4770f9436ab667cd]
stable/6.6: [bf8973c51a0a91a25881ec000fc0cbea0bf7d0bf]
stable/7.3: [3235b1dcb7990aeb4494d4f19a9ca11939962b36]

CVE-2026-143517: nvme: stop asynchronous event work before ANA teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143517

Introduced by commit 0d0b660 ("nvme: add ANA support") in v4.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9b657c565984f28976b1e471e3ce2f81cc269238]
stable/6.1: [8157d244962fdd7ad2b4903b440d0d4dae911985]
stable/6.12: [d6bd0fa31b6064d6ea3f99813703af1b629b9b10]
stable/6.18: [dc8cce854f5ddd3b55ce8d9f12d2bf80a352507f]
stable/6.6: [042903c6f291498a9f5d693ba7989a978993c154]
stable/7.3: [d94074446ad4873fb0f992d855a915a7d7f6bd50]

CVE-2026-143518: nvme-loop: release the target request when SG setup fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143518

Introduced by commit 3a85a5d ("nvme-loop: add a NVMe loopback host
driver") in v4.8-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f2937481c28033e10e8a29b8742a767e73c696df]
stable/6.1: [09c4cfa7cbcc9b45a7ef77285ed464a02ff67c0c]
stable/6.12: [f424a7b33035cff06065c6546b7bd69f2e0fb67f]
stable/6.18: [9090e4b1b5f787ab5292381e07c2eca5eef5edbf]
stable/6.6: [b0e4ad172dd3eae3235fc976b2e8240a0b10c5ac]
stable/7.3: [99e98ff2550b54416deb1b7e16c48878707e4b98]

CVE-2026-143519: net: usb: smsc75xx: reject frames without a full header and FCS

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143519

Introduced by commit 1b3b2d9 ("net: usb: smsc75xx: stop lying about
skb->truesize") in v6.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1b02f90976d4bdf8c67d19dadf31b4bba05eb66f]
stable/6.12: [22274159f0c8202438b62c83d6a59c2e7dcc421b]
stable/6.18: [dfe60c1039fd812e75b6c21131e901bde11879d3]
stable/7.3: [1adfb36bb0399e1e68c8c9018d127be299ad6b8b]

CVE-2026-143520: net: stmmac: honour Rx checksum errors in the AF_XDP
zero-copy path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143520

Introduced by commit bba2556 ("net: stmmac: Enable RX via AF_XDP
zero-copy") in v5.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fcfc52fcf89a3076c3a9afbbc70c0fecd2b5fc8d]
stable/6.1: [6b1a30f4772beb369a32ad08d96d0465aa75cd29]
stable/6.12: [7e8a741b8e6c5902aae0d0e27573b27e38e4eed0]
stable/6.18: [4055feeb2bb920aff6e4eba10509bbeaf73a9d5e]
stable/6.6: [4bcdea8c56232a08a7cd316c644cb69b5840af67]
stable/7.3: [0dd5c4d5c32ab1f3f256f56ebf6eb5c316e08a8a]

CVE-2026-143521: net: stmmac: drop the rest of the frame when
napi_build_skb() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143521

Introduced by commit ec22200 ("net: stmmac: Prepare to add Split
Header support") in v5.4-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ece404eac250fc4be7aa4cec82e8c248cca83c28]
stable/6.18: [edbbb228e04bb8fd1c800d809ae1101a48c5c7a7]
stable/7.3: [fa13bfecfb4b254ee7d0bf1b342399356b3f63a4]

CVE-2026-143522: net: prevent receive header offset overflow during
decapsulation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143522

Introduced by commit 1a37e41 ("net: Use 16bits for *_headers fields of
struct skbuff") in v3.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b10c986f1769287270de248548476f6dc2275d59]
stable/6.1: [de0c4883934faafed8f6e3bcf70dcc3b25d0b736]
stable/6.12: [b9a3f7f7e5968c790fa6f18879d1bdedc0f74592]
stable/6.18: [ba32c1eb980074198d4eb217611729b4cda47745]
stable/6.6: [24c33bbd11c6f0a6d10a445d91d8e38051224610]
stable/7.3: [28393c7f1c07d4877312572234b2b9f7a82c7fe7]

CVE-2026-143523: net: openvswitch: use
skb_set_transport_header_careful() in parse_ipv6hdr()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143523

Introduced by commit 1a37e41 ("net: Use 16bits for *_headers fields of
struct skbuff") in v3.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9b77e2430032c21cc82b7da3a0bc0d8e74e6c26]
stable/6.12: [1c62a631ace5b1496b4195c17c74be731e8e9925]
stable/6.18: [2da545b73f3530b88703b223740f808d273fc6f3]
stable/7.3: [17a2ac3259f5714231c10d0efa1bf6a96a6fd916]

CVE-2026-143524: net: gianfar: clear the pending Rx skb when freeing the Rx ring

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143524

Introduced by commit 7535414 ("gianfar: Add paged allocation and Rx
S/G") in v4.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c35761f43c582460b45429f51be5c2a0f07ed9af]
stable/6.1: [05937a0c18079cf7752cf7344a3d40cce0d2dca5]
stable/6.12: [dc2cac0c7d1956206099fae56061824324cfe86b]
stable/6.18: [0e2aec986ad3ce65d9ec6abcf48ac929c96603d5]
stable/6.6: [64404b65a5ffa4c462c53c53bf970ebd1b2b3308]
stable/7.3: [4eeee54b4e4cf8fc2a3ad9c2b5a614cd765a1858]

CVE-2026-143525: net: bridge: fix skb leak of reinjected link-local frames

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143525

Introduced by commit 3b2e290 ("net: bridge: fix per-port af_packet
sockets") in v5.1-rc6.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [98382d41f92f048cf3cbb7af415f48a722b19ebc]
stable/6.1: [152de147b24c40b57fd398d9f700a37123cb7566]
stable/6.12: [43b33e3b8299bc284527199c7941f410aa4079bc]
stable/6.18: [adbca35db96beda20d0682d0b206502d814b8a19]
stable/6.6: [af5154b735d38f1b077fc129ffa74fed0456c4d9]
stable/7.3: [118bd0dce280a6b6cdc3b531a5a5c443c89fc8ae]

CVE-2026-143526: xfs: wait for direct I/O before swapping extents

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143526

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [844bc1167f1b2d19d9495a556599af24dc4468bd]
stable/6.1: [f5ae4335ecce5af2d7048bc6386a41840a6d4761]
stable/6.12: [a49ef60008e07c5550f0fcec415ef6993fb7dd71]
stable/6.18: [db1b0cfb5c8c3821058e5d4146f705238418f9da]
stable/6.6: [b23c3f2a3c54177b074aaa2481a3671dac211934]
stable/7.3: [0cef7451219aca028c27eb00fcb5ac0fb129bbf9]

CVE-2026-143527: xfs: break layouts before swapping extents

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143527

Introduced by commit 781355c ("xfs: recall pNFS layouts on conflicting
access") in v4.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0d8026c7ac0c79a8ebe2942a3c3114c06aced734]
stable/6.1: [53b639d98cd6f77a8c40cfb1cbecd6aac14751b9]
stable/6.12: [df5bcf221d03157b1c772021c728857a7723ae74]
stable/6.18: [e3d3e96eae149b738743edbeddea2c2e97f94a27]
stable/6.6: [97fdde935029a67eed0ddb1ec337ed50b11fe84b]
stable/7.3: [87e3897a271d29263c903ac4e0263c9b0002b5c9]

CVE-2026-143528: xarray: fix index jumping backwards in xas_find()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143528

Introduced by commit b803b42 ("xarray: Add XArray iterators") in v4.20-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a4e667346a8d91e629a2ca9affc70dc28978f4a1]
stable/6.1: [71a7d3598fb27bc7880b3c602da3bc3679383d70]
stable/6.12: [d9e434d3481573ec0a64e298284cd4e1bdee66cb]
stable/6.18: [8a58f3c431944641a9bd4e36fa0f9c6b25c8e3ca]
stable/6.6: [090bf8f8d8a9a57cdd54b2581e12be454f50a5fa]
stable/7.3: [9d89ac8d10b097bb4a1360b5f310e45b91b95e69]

CVE-2026-143529: virtiofs: fix use-after-free of fs->tag on device removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143529

Introduced by commit a62a8ef ("virtio-fs: add virtiofs filesystem") in v5.4-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6df984631391616dafd9b989a3505d93ca4fd235]
stable/6.12: [aee676a2599c406697f88745215e577df3e0db60]
stable/6.18: [b4ba6c70edc869e11709df1e66019254a140b91c]
stable/7.3: [c467652f687e5be0ef4140c6f9d0ddd6209299ab]

CVE-2026-143530: userfaultfd: clear uffd state in child PTEs if uffd
is released during fork

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143530

Introduced by commit f369b07 ("mm/uffd: reset write protection when
unregister with wp-mode") in v6.0-rc3.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [111894c595a078d8481db34f3355e8531990668e]
stable/6.18: [06238a31afe6543887e57ba5bb0febc89ec00538]
stable/7.3: [3c2b6af5d0b596807fb498d11dc6ce7089e34f0b]

CVE-2026-143531: ublk: dispatch the next fetch after a batch failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143531

Introduced by commit a4d8837 ("ublk: add UBLK_U_IO_FETCH_IO_CMDS for
batch I/O processing") in v7.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a6f37fb3f5747bb7cca5cd6630dfeea4435022a1]
stable/7.3: [611cd5f81ff15d8bf9d634c800ad0dfa5c6d209b]

CVE-2026-143532: tcp: Fix the SO_REUSEPORT bind cache admitting a
conflicting socket

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143532

Introduced by commit 637bc8b ("inet: reset tb->fastreuseport when
adding a reuseport sk") in v4.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f675070191f202010b010160b509a543dd232ae6]
stable/6.1: [19db021238269aa5114408582544c90baa0e3b96]
stable/6.12: [633461cccef418e791f80c0e5b475437265f5052]
stable/6.18: [982572c066bc345c5c2d3ea509d8202cc700f619]
stable/6.6: [584d33cbb5e973b76255b66dc5ab17d7e1024e1b]
stable/7.3: [73ff5ef507e68550c04a85df3b21d6cc3dd03e77]

CVE-2026-143533: selinux: check MAP_SHARED_VALIDATE mappings as shared

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143533

Introduced by commit 1c97259 ("mm: introduce MAP_SHARED_VALIDATE, a
mechanism to safely define new mmap flags") in v4.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [beb0ae6bcd7505e2e61babe5d98a8dd3b3f03c7f]
stable/6.12: [aa9781ec005244c6207de7f2608d7dfa1e912f4b]
stable/6.18: [429a4e3e0770c0bbf94962b801868614c6af3c81]
stable/6.6: [ab3d2732e653c3af99f6c4202c2b152df39edbe5]
stable/7.3: [c0e849198c41cb5875bc85074fd5660ff65f2adf]

CVE-2026-143534: sctp: do not free a new asoc peeled off while sendmsg slept

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143534

Introduced by commit a0ff660 ("sctp: return error if the asoc has been
peeled off in sctp_wait_for_sndbuf") in v4.15-rc9.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/4.4 cip/4.4-rt cip/4.4-st

Fixed status
mainline: [f2540da93a113d3f0a70fd0961e00eb849ce8342]
stable/6.1: [c709cb025a7bc6f05e88e3c6a051b3e43876eefa]
stable/6.12: [a9bb320fd3496370b1101245a5f3e98d12f07f7d]
stable/6.18: [56d07dbcb6e60ef42f917f6c4e104380e8146a30]
stable/6.6: [818d588609e29941a85b6539ddcdedd542552ca2]
stable/7.3: [26a474ee173efb90a7cd42878ad1dd24a920b56e]

CVE-2026-143535: ocfs2: serialize inode journal access with shutdown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143535

Introduced by commit da5e7c8 ("ocfs2: cleanup journal init and
shutdown") in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f277230d002d03ed98b814b735f9d3d01b42020a]
stable/6.1: [33debab82be70a7938cce804aea4c3ccdda8fc6a]
stable/6.12: [031c8e4c75d7b7ec6a3106c611cf19c3ed80883b]
stable/6.18: [6de341f3330582dc5139511924ed812983bb96dc]
stable/6.6: [35e7976be6c1219be18001282d2cb89dc7fa61f0]
stable/7.3: [ebc67db17ae2e576688e02e68ea55b6c50509d46]

CVE-2026-143536: ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when
write_end fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143536

Introduced by commit 7f27ec9 ("ocfs2: call ocfs2_journal_access_di()
before ocfs2_journal_dirty() in ocfs2_write_end_nolock()") in
v4.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5158f371faceb185235ba42882e67a840cfd7f48]
stable/6.12: [3a9cd2280c1020568de721e0a20603b969aab15c]
stable/6.18: [7c0a13b0354015023abc998fa391707f1fb44dbf]
stable/7.3: [7e97cf72ca313a169dc271c9841ef45c1adba634]

CVE-2026-143537: ocfs2: advance locking_state through the live cursor

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143537

Introduced by commit ccd979b ("[PATCH] OCFS2: The Second Oracle
Cluster Filesystem") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fffc86cbe3ebfd7fea3937f8698e4322b3137984]
stable/6.1: [940752bfa9b86c7c7399a40a1b3e5be1768ee97c]
stable/6.12: [77febc9305075a62f1969079aa0afc6340ea6e96]
stable/6.18: [2422497bb5a8ad2e387afa55fb77b08031663124]
stable/6.6: [7bf1802ec5f9a1677141656de3314a763216a7c9]
stable/7.3: [ac3146bad3bb17aedc9cfb1504ead9aa33a8321b]

CVE-2026-143538: ocfs2/dlmfs: keep the superblock alive during lock work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143538

Introduced by commit 8df08c8 ("[PATCH] OCFS2: The Second Oracle
Cluster Filesystem") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e9e66aa5ef1a76ec92fe41c5eb16fda7a39db279]
stable/6.1: [7ce15375989a2a9a5d716967d53e4486bd101061]
stable/6.12: [c08d959594577abe153b64a363345e25723e5b42]
stable/6.18: [73a13edcb6586190b8550be05ca0435c2359a7a8]
stable/6.6: [fc950ac7ed9c27361b43582852f2adcda22f8b2b]
stable/7.3: [3804f5bc5c159c257ca111b36bdc18d22f75b1b8]

CVE-2026-143539: parisc: Fix register corruption in 32-bit dynamic ftrace

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143539

Introduced by commit 6ca6366 ("parisc: add dynamic ftrace") in v5.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e9c14351f84f2ddf4aae2914979c0378bc14460a]
stable/6.1: [e1e3ce23203a285c9c364bb429dfcef687739392]
stable/6.12: [1e1fd7899132a6851ee9d9a53a0e4ae7e1f6322d]
stable/6.18: [2854ef291c778103f927d01883ec57a5f525cf4b]
stable/6.6: [c32d7d070c9a6fe459b5690a7aca2e9c51263922]
stable/7.3: [c3048fb555d6970676a1042e70b87180944e8e2d]

CVE-2026-143540: scsi: sd_zbc: Cap zone report count by buffer size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143540

Introduced by commit d410035 ("block: rework zone reporting") in v5.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [612293fb469c81408829e6325bae25725968986f]
stable/6.1: [c3bd61d5f6e84478290dd10ac79f140757388e31]
stable/6.12: [57d435a9bbed487ff86d4870239c8289ddfa7332]
stable/6.18: [b7b5bd69d5ee9d6ebb8716825ee304423dcc623a]
stable/6.6: [8f6e01d65fc5405d6a0f034c006cf4e4b453112d]
stable/7.3: [68010fb03ea081e5ae9a2af20b0516668154e946]

CVE-2026-143541: scsi: rdac: Keep the error status when controller lookup fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143541

Introduced by commit 3278255 ("scsi_dh_rdac: switch to
scsi_execute_req_flags()") in v4.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [46846939d5f33c9333612662c52475f92e753407]
stable/6.1: [6134577066f61c60a1ecfee668c9659e4ccfc127]
stable/6.12: [88ccb3056e866de9ea302381bf019d44d2eb843e]
stable/6.18: [27beaa36fe35e5fd69b25725430450862e28638b]
stable/6.6: [dd7fa8444974713469d751f337ebd27d5feda9f0]
stable/7.3: [40c52902934290d862c405ef82a54e50c324fc9a]

CVE-2026-143542: scsi: mpi3mr: Validate reply frame size bounds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143542

Introduced by commit 824a156 ("scsi: mpi3mr: Base driver code") in v5.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e550f2b2b4aab4c5f12db89d04d8978ce4ed7b4e]
stable/6.1: [a0f912ded83c1009e9eb917c9d5ee5e17bca1be0]
stable/6.12: [32871279ba7daa3a448ef0a2903116d4b14b4a40]
stable/6.18: [7767fa17d25523f95454674fec6265b243ef3ab8]
stable/6.6: [21482ac7a787dafd20d49880e3ed5e93d1d4ebc1]
stable/7.3: [045c3ec50e0e830b756c48f364b0387696284992]

CVE-2026-143543: s390/dcssblk: Initialize device semaphore before
sysfs registration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143543

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [64ee7f863655e67f26947420516daba4e232675d]
stable/6.1: [18f8d3f2745bf1cf6260eaebf5662485879efa19]
stable/6.12: [40c3fff049d835f4f25c368b467031aed0ffe525]
stable/6.18: [b45cf0b40ebebcf635c1f0313d2bf3e62b0aa7c3]
stable/6.6: [60ec88dca07e9ea21d74c66190a89fe344651aaa]
stable/7.3: [73df3b6c11815b196c091a3abc4c4cedfb4963d2]

CVE-2026-143544: s390/appldata: Fix error handling in appldata_generic_handler()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143544

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0f01f3156f260a5fbce3b4017e1f1ff93cb29465]
stable/6.1: [b2bad67b463b34ac8dfdd3198d5d291286369db3]
stable/6.12: [8112b8c7e1afa33856fc838fcfb2abe87b27adc3]
stable/6.18: [d04ce488a34e7e5de2e6dbd4737d684abc4d30e3]
stable/6.6: [2bc32dddf763da3f1f1f9432663f4909d62661c4]
stable/7.3: [71d24fd877bc55ce1cd1a60eff11e6685c6fec82]

CVE-2026-143545: riscv: signal: protect regs->status RMW from
concurrent preemption

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143545

According to the .vulnerable file, this bug was introduced by commit
7df56cb in v6.8-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [018fe0700c569b50465b27d68deee7e9157e8e5f]
stable/6.18: [f80542af3e1a57b4ce60c80ebbc7394d06e4c55e]
stable/7.3: [893dcade95f99e0b777d4cf787307636f2a735d6]

CVE-2026-143546: riscv: mm: reserve the DTB before scanning reserved memory

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143546

Introduced by commit ef69d25 ("riscv: Move early dtb mapping into the
fixmap region") in v6.3-rc7.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1

Fixed status
mainline: [fc91dacd0c2b4f9ca7e0ce30016f5aee6256cba5]
stable/6.18: [e846646f400ad0abac4232cca5c8812db8d020f6]
stable/7.3: [7ef9a99128e820bfb525e94109d6bdb785d9506c]

CVE-2026-143547: riscv: Fix SR_SUM leakage across context switches

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143547

Introduced by commit 788aa64 ("riscv: save the SR_SUM status over
switches") in v6.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [807b09be9c8f234ce758bcf43101f34e0a036b83]
stable/6.12: [cdd84de374d5c0221ab69a2b62a98aab0d5b9d90]
stable/6.18: [430e38219f07d10039fcc0c6bdeae1c67120a32f]
stable/7.3: [0eb9192a7e6a139702bac35d6857ccf1f626629c]

CVE-2026-143548: ring-buffer: Skip remote reader page swap when on tail

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143548

Introduced by commit 2e67fab ("ring-buffer: Introduce ring-buffer
remotes") in v7.1-rc1.
Introduced by commit 34e5b95 ("tracing: Introduce simple_ring_buffer")
in v7.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a6d7231c79ecb0e6a1d4e6549302e0c47175d22]
stable/7.3: [7ad2c25d3c7d430d3e2001faf08af1a2f6451188]

CVE-2026-143549: powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143549

Introduced by commit 7dfbfb8 ("powerpc/ftrace: Activate
HAVE_DYNAMIC_FTRACE_WITH_REGS on PPC32") in v5.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [dc6eb6f08be536223e8289c7a8b1f515b1355721]
stable/6.1: [b0c50515df65512fef734f9c2922ee88303d2b74]
stable/6.12: [1ad5e394cdd7b8256dd151b545547e075b99b01f]
stable/6.18: [b3a9af0df621a447246e63cfcfb107f8f48191b8]
stable/6.6: [3f5d63473c4f3d13a91b1e734de75fb444988994]
stable/7.3: [3a5ffd5e9c4626e3e81ee81b20bf18ba5fc3e2c8]

CVE-2026-143550: powerpc/eeh: NUL-terminate force recovery input

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143550

Introduced by commit 954bd99 ("powerpc/eeh: Add eeh_force_recover to
debugfs") in v5.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f294ebd827e7a2b831b1eef4aaf437f07b2c235e]
stable/6.1: [128c82c82ae9515657941589c5a826f9262407a6]
stable/6.12: [a2e9050f5163603290e95a774c7b2f38297c9406]
stable/6.18: [6c489396c82f0fa0fe22eaa33e092e20b2beaa5a]
stable/6.6: [340fcf4256162d67625710d0797e3ae1788f6cf8]
stable/7.3: [45c59e0290434bdb4a44f11c8999cfca80c7f7e5]

CVE-2026-143551: RDMA/srpt: widen the indirect RDMA context counters

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143551

Introduced by commit b99f8e4 ("IB/srpt: convert to the generic RDMA
READ/WRITE API") in v4.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [013eb66a8ef25ef531bf41d79815948ab4938571]
stable/6.1: [543dcbf914a681abd984f5bf8aea9f087f8bcc4e]
stable/6.12: [71dd4f0bc1732c9b58379b9b5827e10bc7c6859a]
stable/6.18: [cec10eab37a9a76c125a18821f4deae0d12c22c5]
stable/6.6: [61b96700ecbbcd44cd7036c759df7cd12e684d86]
stable/7.3: [eafafeb2f9cf99f044729ea5747771fd614a1ef8]

CVE-2026-143552: RDMA/srpt: reject zero-length buffer descriptors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143552

Introduced by commit b99f8e4 ("IB/srpt: convert to the generic RDMA
READ/WRITE API") in v4.7-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [252fc17ff4fbc2c6ead5e2f9404c9d0c490f0965]
stable/6.1: [7199a0502c7818a56193ac24d05397bc99eb150c]
stable/6.12: [a38e41b2e4c7fc091d3730931fd65314de7867c1]
stable/6.18: [2f08d9f3b177e4edfc2b68379d2ff8156b619d61]
stable/6.6: [bda7eb4891c6069a574dda0ceac350c219bb5305]
stable/7.3: [7b15d76fa2374df54724817d215b0f4919926379]

CVE-2026-143553: RDMA/srpt: bound the indirect descriptor table to the IU

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143553

Introduced by commit a42d985 ("ib_srpt: Initial SRP Target merge for
v3.3-rc1") in v3.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [82d46dedf750addfad5480f79165cacb81c89650]
stable/6.1: [a20c5f46aa905da04a8e8d51724a0a19b205d9d7]
stable/6.12: [866439aead6ac38967e6ec49959c0ff1e2d4d48b]
stable/6.18: [5c7843abfe0d2e74cf2870192597271730de388f]
stable/6.6: [dd931bbc8a5bb429a1428b04e1ee9da8e3c41074]
stable/7.3: [652909a0ac32214b51718482b73676da27e280be]

CVE-2026-143554: RDMA/siw: Fix use-after-free in siw_mem_id2obj()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143554

Introduced by commit 2251334 ("rdma/siw: application buffer
management") in v5.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a70672b9b3ac7d8945f67cd199c1bb680d5d5f64]
stable/6.1: [e90e990d7bd8bc61368c9b7dfcc973af5a46daea]
stable/6.12: [c08bef6987987fa20e652963709675943f657552]
stable/6.18: [f2661bf43133a82c03fae4fa214620a1cbbd3c8d]
stable/6.6: [98b50482fa3fd810da7cc7185cc311cf625d803f]
stable/7.3: [a9dea1b18aba2fef64de55ba7459c70da71c209e]

CVE-2026-143555: RDMA/rtrs: Register client event handler after capability check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143555

Introduced by commit 667db86 ("RDMA/rtrs: Register ib event handler")
in v6.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [90d95fbc1bcc8464f6d8c6891c62bad4c0dc2d58]
stable/6.12: [ef8cd29fdfbd3bd9d08413accf15d08198421f88]
stable/6.18: [fd8205dabd4139969e0e13a548c81081d484b982]
stable/7.3: [7821168324a800ca9f728b4a7b308b043296889b]

CVE-2026-143556: mm/mmu_gather: flush pending references early before
the folio limit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143556

Introduced by commit 800d8c6 ("shmem: add huge pages support") in v4.8-rc1.
Introduced by commit 99cb0db ("mm,thp: add read-only THP support for
(non-shmem) FS") in v5.4-rc1.
Introduced by commit 793917d ("mm/readahead: Add large folio
readahead") in v5.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [317bd7d28b248fd4d4e14614d7c30b17a36ef4d7]
stable/6.12: [ba22d2f7959dc26cf9f8063bc16b557b32a552b6]
stable/6.18: [84e1b13832a5b501ac5699f238fbcdf29090716d]
stable/7.3: [857f77fbcc101bafda32d7c66c6e36c2ca1aa674]

CVE-2026-143557: mm/gup: limit pagecache folio refcount when grabbing references

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143557

Introduced by commit 800d8c6 ("shmem: add huge pages support") in v4.8-rc1.
Introduced by commit 99cb0db ("mm,thp: add read-only THP support for
(non-shmem) FS") in v5.4-rc1.
Introduced by commit 793917d ("mm/readahead: Add large folio
readahead") in v5.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2d9bcd380585abc436f055fbb618b34f98882004]
stable/6.12: [322a32c7077e68120e093cba57bf82d76eda285d]
stable/6.18: [dccd7fc8df96f61960b3b5588c497331c303d35e]
stable/7.3: [423b36750eabe1403f4782cb6d6a9dd5a7c83b86]

CVE-2026-143558: mm: limit pagecache folio refcount when splicing into pipes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143558

Introduced by commit 800d8c6 ("shmem: add huge pages support") in v4.8-rc1.
Introduced by commit 99cb0db ("mm,thp: add read-only THP support for
(non-shmem) FS") in v5.4-rc1.
Introduced by commit 793917d ("mm/readahead: Add large folio
readahead") in v5.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6c9a4c1c9a1669693330205cb9d86fafd3cf235]
stable/6.12: [1c10155fa2da6da43eefc383f0217e84943cc39c]
stable/6.18: [d7c80777257153f548025a80b01ca15fb80718d3]
stable/7.3: [4a5ea8b18be1aa2dd2ad5ea51d5023d320397265]

CVE-2026-143559: mm: limit pagecache folio refcount when mapping pages

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143559

Introduced by commit 800d8c6 ("shmem: add huge pages support") in v4.8-rc1.
Introduced by commit 99cb0db ("mm,thp: add read-only THP support for
(non-shmem) FS") in v5.4-rc1.
Introduced by commit 793917d ("mm/readahead: Add large folio
readahead") in v5.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [26b8f029ce5224dd5c5f45a4bc964a209c259914]
stable/6.12: [a7785ea6e9fc029b14a27ce5e0cbe225c20077ec]
stable/6.18: [5cb5dac29f4bda259862e88338ef7e144af7d5fb]
stable/7.3: [33bd8d2b188eae1684334c09bf1342b3001243e7]

CVE-2026-143560: mm/vma: undo userfaultfd unmap preparation when unmapping fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143560

Introduced by commit 65ac132 ("userfaultfd: fix regression in
userfaultfd_unmap_prep()") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f987d9f38a46216d45326b7a61c619c574b45837]
stable/6.18: [82ee55fb5b64616bea273ed37fbedd2c76b05484]
stable/7.3: [61284656569e002abd5105d72f84ae491a4198cd]

CVE-2026-143561: mm/userfaultfd: fix PTE table overruns in UFFDIO_MOVE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143561

Introduced by commit 5094469 ("userfaultfd: opportunistic TLB-flush
batching for present pages in MOVE") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [169169e26ab498e4a3ee07313e986176f4bc52f0]
stable/6.18: [56750a273f987bae8f4193cabe2f537fa723b6a0]
stable/7.3: [5336ba67fe2be6a01fd0282a9c42c763d28665e6]

CVE-2026-143562: mm/shmem: fix swapin livelock on a mismatched large
swap cache folio

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143562

Introduced by commit c246d23 ("mm/shmem: never bypass the swap cache
for SWP_SYNCHRONOUS_IO") in v7.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fc2c19648d681cc5fb00efa938b78460c2e5b44d]
stable/7.3: [5b5a235ff8dd7064761982bfe41b4bea85e6b78e]

CVE-2026-143563: mm/rmap: fix PTE table overruns during batched unmap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143563

Introduced by commit 354dffd ("mm: support batched unmap for lazyfree
large folios during reclamation") in v6.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d8bbf585893c7868234b71d7e7f32484ed0d8458]
stable/6.18: [a00053e804a5e6f0e97a499cc0b3124ed056342f]
stable/7.3: [35a9e6a2336756a0e3adf926c63fba78ad8ef6bb]

CVE-2026-143564: mm/rmap: fix PTE table overruns during batched reference checks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143564

Introduced by commit 52e054f ("mm: rmap: support batched checks of the
references for large folios") in v7.0-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2d9b9352ef885837f246225e9b814a05e9ed2a4a]
stable/7.3: [cd0a9095b21144dfc2db9697f662607b09e44d75]

CVE-2026-143565: mm/memory-failure: fix folio refcount leak and
min_order_for_split() locking

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143565

Introduced by commit 689b898 ("mm/memory-failure: improve large block
size folio handling") in v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cd5f5bf781b4ead6a6571818d5613ea2ed0145f3]
stable/7.3: [1c069765216eb7894cf7227c8ab55366575d37bf]

CVE-2026-143566: mm/memfd: handle GUP pins more reliably when write-sealing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143566

Introduced by commit 05f65b5 ("shm: wait for pins to be released when
sealing") in v3.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d369ba5a46c65c54b94c94713ca1fb4ad6a87ebf]
stable/6.18: [83531720dc848f51e734d8069dd5f0229c958a33]
stable/7.3: [d99ba78ef66cb478e5049ff12a1f8eb124973d96]

CVE-2026-143567: mm/khugepaged: don't map folios that are not uptodate
in MADV_COLLAPSE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143567

Introduced by commit 3448839 ("mm/madvise: add file and shmem support
to MADV_COLLAPSE") in v6.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [043a2260b96ffc13121a1dd65282e67eb2e1d8a8]
stable/6.12: [6a7212fa653eb692644ad7d85526d4e627cfee8e]
stable/6.18: [e1ed29af64aef4a570eac5ab690a195bc0131677]
stable/7.3: [cd9d1c7195796c22ae549ba2e53e7983167f4cd9]

CVE-2026-143568: mm/filemap: stop fault-around when the walk steps back

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143568

Introduced by commit 6b24ca4 ("mm: Use multi-index entries in the page
cache") in v5.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cf5518aa1832d82b391ac2492863ae6a7315827c]
stable/6.1: [02f21fa5697e185b9128e177ec15720b16a7b454]
stable/6.12: [aa524b07c9846f36e9dc2846143ca5a375fc2cbd]
stable/6.18: [e2205802df0a1f26ab13202a2b674c389c4ec5a2]
stable/6.6: [0e232fc482aec83ff437cbbce7ea5e50963eee61]
stable/7.3: [1daab7958a994dcc007012205a864c2c655ac926]

CVE-2026-143569: mm, swap: stop cluster list scans once swapoff clears
SWP_WRITEOK

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143569

Introduced by commit 07adc4c ("mm, swap: implement dynamic allocation
of swap table") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [53a6f71c147a445a6c305513acaa25f2e01a44e9]
stable/6.18: [9d986dfa082ffcab38f74a43573bdd3c349dd5c6]
stable/7.3: [5c7aa51492a8ff59af19d3b2c95c638eeeeb1b7c]

CVE-2026-143570: KVM: PPC: Book3S HV: XICS: Update irq_type for cleanup to work

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143570

Introduced by commit 5af5099 ("KVM: PPC: Book3S HV: Native usage of
the XIVE interrupt controller") in v4.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9d9a8741752c5b42c65b1c8dffba867889b74e5]
stable/6.1: [6824a653ce056396554b7d3f2ddd0e24a6bce3cd]
stable/6.12: [f1217d76ce369cbe79a1c0ae58861847f8574993]
stable/6.18: [4bf20691b05d2f17bc072e9f17881527b5c08597]
stable/6.6: [43f167f79010923c35d6301d32702d3a5965b465]
stable/7.3: [21b36da4a06288a8939a8cd45a5941e6b289b744]

CVE-2026-143571: KVM: PPC: Book3S HV: Take SRCU read lock around
kvmppc_h_page_init() call

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143571

Introduced by commit 2d34d1c ("KVM: PPC: Book3S HV: Implement virtual
mode H_PAGE_INIT handler") in v5.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b04be22bf6ea06b92bff7850328a8057b8d964ae]
stable/6.1: [679977d5de9695b6573cd66bc9c515931add78c8]
stable/6.12: [e9080fde9a94605ed9102b6a42a915baf536a61e]
stable/6.18: [b4330e8abfad2f16934f5e4a612485bfda8e27b1]
stable/6.6: [88ea7944327322f23fdc307c71ac140357e9b34a]
stable/7.3: [0604ef30f356502d351d32b3d033547bc5621ad5]

CVE-2026-143572: KVM: PPC: Book3S HV: Ensure that calls to idr_alloc
are synchronized

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143572

Introduced by commit c0f00a1 ("KVM: PPC: Book3S HV Nested: Change
nested guest lookup to use idr") in v5.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d8c6ab0aeeca7cc2adfcf0ce1f796c6a86314ec0]
stable/6.1: [16146e495a07ce436c09ce8bea2a903cc22d96a2]
stable/6.12: [459bd638f1bcc07959648bc04bf1bdf66b4de642]
stable/6.18: [9f059fcd27d56f18f1ef440274d9ea313eb91cbe]
stable/6.6: [744527bcb637f2d587dfae58558dce223eb8334d]
stable/7.3: [e10943e18823d286e09f3fa7857c87fef60627bd]

CVE-2026-143573: KVM: PPC: Book3S HV: Disable preemption around
host-side HPT lock users

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143573

Introduced by commit 6165d5d ("KVM: PPC: Book3S HV: add virtual mode
handlers for HPT hcalls and page faults") in v5.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e6e66ecf62185828f731914000a6b0baff355db]
stable/6.1: [7181bdf7cd1cbb5e2203d138d8a819a5e78e4119]
stable/6.12: [9d7c55ae79bc0c67ba58a0aa66a48e6c1bf4af36]
stable/6.18: [001aee500a47336db507019842330e63edfd75c2]
stable/6.6: [71498dc5074fbc0846140be69e0cf967644a3e05]
stable/7.3: [3d988e0161c769e328f54077bc8d3a48c3c8fb5c]

CVE-2026-143574: ipvs: wait grace period before reusing destinations

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143574

Introduced by commit bcbde4c ("ipvs: make the service replacement more
robust") in v3.12-rc4.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5367e14e92bbb0779612d36cce7c6e95d3bc5e68]
stable/7.3: [23113263dce2fc08724ba19666c1fad0dfdbd291]

CVE-2026-143575: ipvs: validate cport in received sync records

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143575

Introduced by commit 87375ab ("[IPVS]: ip_vs_ftp breaks connections
using persistence") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1d1e8bc81f790a48cd643b1b1762de43334d4f14]
stable/6.1: [d94c14081dcf1d7e4197e8b9acf269cfd9b81197]
stable/6.12: [c6269f9102bbd8a390b13ed8e8d7c9f91eb7ee02]
stable/6.18: [5cec635c76b2ec72a831c979ac4eb5fd78d84ec8]
stable/6.6: [88c2055bbd88a1907a63a9cf58fab2229c2ed737]
stable/7.3: [2a9112bcae65ef1238a377f8af03e153643161d8]

CVE-2026-143576: ipvs: skip cport 0 connections in ip_vs_conn_out_get()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143576

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5c8d6e2596e0935e2ace0b94e86ffb99e8434cd9]
stable/6.18: [bf8e5fbc5d73fb5899b7eaae2383135dad1eb998]
stable/7.3: [1576ce977aec384a19815402e1985f22d62d9aac]

CVE-2026-143577: ipvs: reject FTP control ports as data ports

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143577

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a107e150e105836bb5349cdee14541d4995009ea]
stable/6.1: [954fac7b8edf111103ba7d9f4f8034a756987b02]
stable/6.12: [bff457732948fb7762146715e0ba1167883dd493]
stable/6.18: [47099b3e525b639ac6c1cd8c868fe5ac22b2765f]
stable/6.6: [dd32ac24c91b36d5b2afee88d92bc5cad451ccb7]
stable/7.3: [be95d81f0d73e65a66ac4e866128714322893a94]

CVE-2026-143578: ipvs: ftp: skip conntrack templates in ip_vs_ftp_out

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143578

Introduced by commit f4bc17c ("ipvs: netfilter connection tracking
changes") in v2.6.37-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4656934d460da68382cf91766a1ff2d0610554ae]
stable/6.1: [7dc2917a7e7c3cac7f4233371192eac0f4315653]
stable/6.12: [b16e25c8628070b1bc60512f5fe3215493117af9]
stable/6.18: [db41da20247105bdd0b06ca9d615a665850da57f]
stable/6.6: [8cb23a852e66f43927556702280ccda9e2e71e2f]
stable/7.3: [6151ea8582873cf540e9b52802056ab15a432e40]

CVE-2026-143579: ipv6: gro: limit the number of extension headers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143579

Introduced by commit 4b0ebbc ("net: gro: move L3 flush checks to
tcp_gro_receive and udp_gro_receive_segment") in v6.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [050f2adb60434a2b4dee2cf3350269379a32cf72]
stable/6.18: [41191f9ad4ca8710cc51f63ca25315e1eabb2958]
stable/7.3: [d69944e2b34d34e623b0d1b8d33815788c7bdc1e]

CVE-2026-143580: net/tls: serialize context removal in tls_device_down()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143580

Introduced by commit f633672 ("net/tls: Remove the context from the
list in tls_device_down") in v5.19.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [81c8333141b9aa465d98bb4c035284556e699701]
stable/6.1: [52430a699ceb8fa272e2cd00edffb2f876b152f9]
stable/6.12: [1ad9d6ea5cddae5a6ca78985248f9054cd3f7eb0]
stable/6.18: [4fb77280d8b863bd70ed8284bf8ad0d0daf2f81a]
stable/6.6: [f888d4fc094445802bbd58cc257576120c5f0af5]
stable/7.3: [5c44e08a99ec75c3c8639a1f098b3fbde79eec77]

CVE-2026-143581: maple_tree: fix rcu reader NULL dereference after the
tree is emptied

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143581

Introduced by commit 54a611b ("Maple Tree: add new data structure") in v6.1-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e8a71f284ba7eeddd9475bb0b65200e95428b497]
stable/6.12: [a99889cb1c9a315fe061a935349a7afbac9ad8d6]
stable/6.18: [fc6d5daeb05eda7b8e31fa5fcbca4f6861572615]
stable/7.3: [40e12f0c34b5b109e79be700a016f662b252cb7f]

CVE-2026-143582: mac802154: llsec: reject secured frames with security level 0

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143582

Introduced by commit 4c14a2f ("mac802154: add llsec decryption
method") in v3.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3e8c853c959e9637ed66ae1e55e0d3bb97372cc5]
stable/6.1: [4f94346d92e89a033174bc3bcbbeefabca305079]
stable/6.12: [93a1cd7778ed37ca97ea8fbd0b59df93474cac71]
stable/6.18: [d2e0cf9e1867be76bf918eb8775edebcf9e17247]
stable/6.6: [6c906835d3d10421f3d210dd95d9a8de8a748ddd]
stable/7.3: [77c0a8d869888dc134c9e73b3f6e291ad3c686ce]

CVE-2026-143583: ip6mr: prevent info-leak in ip6mr_cache_report()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143583

Introduced by commit 7bc570c ("[IPV6] MROUTE: Support multicast
forwarding.") in v2.6.26-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ea538b5790eed4f042ea787ea761cb1a695f8138]
stable/6.1: [834c792bc900ad5f2d5e3d347654b157c0851251]
stable/6.12: [692cd1a07c369bdf7cfbb25af6ee3cc385e2b15c]
stable/6.18: [1557feeb36c2bad014963f61ae66bb70199f3736]
stable/6.6: [718d614ffd319bfe4ad77ee342b0a7f543a2e1b6]
stable/7.3: [90ba03fb8268c31d8e28dc2eb9889f3d51f5cb1b]

CVE-2026-143584: iommufd: fix cleanup when adding memfd folio pins fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143584

Introduced by commit 92687c7 ("iommufd: pfn_reader for file mappings")
in v6.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8ba6cc9943222676d46ac77d3d3de2685a55bf8]
stable/6.18: [c4383576e580e6f8f7d8134a3d4efb9d39117bdd]
stable/7.3: [4dc1bf0097e3f6530facf62dfe8d3ff19a962592]

CVE-2026-143585: Input: goodix - reject a bak_ref length that cannot
hold the checksum

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143585

Introduced by commit 09182ed ("Input: goodix - add support for
controllers without flash") in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3249e446d47c65dc09611705ad4d0a7587405ac]
stable/6.1: [b8832e2fb4f2f05d0308fe7d15ef137edc4be076]
stable/6.12: [c67038a20834f8f7450401228d1cba8f3a374767]
stable/6.18: [74122108a9c39f95783346c58b44bdb881edff89]
stable/6.6: [87a8c7bf20628498a97904b4a1781213d39a9728]
stable/7.3: [64d9d755027570b41df8723cfbf25c1792531902]

CVE-2026-143586: Input: da7280 - do not advertise FF_GAIN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143586

Introduced by commit cd3f609 ("Input: new da7280 haptic driver") in v5.11-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1f4db7e869ce7dafd1811a75b392740985e1199]
stable/6.1: [d40fb170d4328a8f8ce0c2c320ff6a1aade55610]
stable/6.12: [4b4f32d3ba428de81edbcd705dae536fb1db44d5]
stable/6.18: [84c20dd391d7db57976a62a8d3c3b90a70f76404]
stable/6.6: [c57f4a4698c65afcea3c51e05bcf6fe38994da0c]
stable/7.3: [f042751d07c06ac17dc7480f8a32b9ba3decac8d]

CVE-2026-143587: hwmon: (w83792d) Fix incorrect struct cast in
show_temp1() and store_temp1()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143587

Introduced by commit 1f8dae3 ("[PATCH] hwmon: w83792d use arrays of
attributes") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d4f7d626cc1a966dca930a5ba07e8c4739adceb0]
stable/6.1: [6fbc72e81cdb82a9142cb0ac89104c1ee7cc5908]
stable/6.12: [9aab977f66528997323eff554bd2c8e8b693fc2e]
stable/6.18: [1642d4bf6a4a02063b9c4a2fb5d98f80f5e749ec]
stable/6.6: [ef677b306e27e729c81de312b852651925b3a667]
stable/7.3: [e439fd7cbd38765d5e840532469e8c749eca51c5]

CVE-2026-143588: hwmon: (w83791d) Fix incorrect struct cast in
show_temp1() and store_temp1()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143588

Introduced by commit 9873964 ("[PATCH] HWMON: w83791d: New hardware
monitoring driver for the Winbond W83791D") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fb47eb0528d275362b01423ceb956e3ce1f9d715]
stable/6.1: [5c94ec21e3b3fa3c9cf6c496d86859845024fec6]
stable/6.12: [f4ffdcd1e649832f5cdd0f93a24f9b1e9f7c9139]
stable/6.18: [4f0e143a1688e91201dfc6de1d7f4719d3d0f17d]
stable/6.6: [f8e80535dd2298fcf0c8da4acd39c5b267714a9d]
stable/7.3: [a1d5e8ff3c8350804f1d6715fd71b45366903015]

CVE-2026-143589: iavf: fix QoS capabilities memory leak

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143589

Introduced by commit 4c1a457 ("iavf: add support to exchange qos
capabilities") in v6.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [65f6ffb9001bf539aebd478798460477980b60c4]
stable/6.18: [f461d76b7cc1c44a71b5232ff7e3f07aa658e5c1]
stable/7.3: [9467a00cc8bbcde2717680669ac20c41b8e37ef1]

CVE-2026-143590: iavf: fix ASQ command buffer leak on init failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143590

Introduced by commit d358aa9 ("i40evf: init code and hardware
support") in v3.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2a1f106379a90ce7ac63f96a57c241a4cf20a983]
stable/6.1: [bcc39def3a5464567dc28a5078aa3fa24e4c8f81]
stable/6.12: [11a7fbc6385d11959d47fe57f2e9ed9cf1a2f3e9]
stable/6.18: [e4648d0b914d8be86c70cb34a572c7a4de51962f]
stable/6.6: [85322fcaff7e76df4799e31501d5dc9e58394eb4]
stable/7.3: [578fee1ca7cc7b7fae261e2549f9c3ff7e22e56c]

CVE-2026-143591: iavf: add missing PTP adjustment callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143591

Introduced by commit d734223 ("iavf: add initial framework for
registering PTP clock") in v6.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [adbc4d0fff640541d7071421ac59dbd70da33b18]
stable/6.18: [31d0c0993db37fac0409b401d6afdcc70c233668]
stable/7.3: [52d10148488eceab332de7602bd5f31c0ac8afff]

CVE-2026-143592: ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143592

Introduced by commit 9ec7671 ("net: add IEEE 802.15.4 socket family
implementation") in v2.6.31-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a0abc1e4c9d5b8b846abe4293b7bca578736da8a]
stable/6.1: [26b6c2f9253ca09a9de2d4f095d8d4eefed8b8c0]
stable/6.12: [81daab8bfebdb372190416a2d679dc2a943b1364]
stable/6.18: [933ba737cbf8660b8bc403a6aec65ac0f0e98759]
stable/6.6: [30fbec9f417536fa3b8bb92e92664353aa8d54c0]
stable/7.3: [9d9949b5fce77ef428f6507627ce953839b2a31e]

CVE-2026-143593: gve: refuse XDP on queue formats without XDP support

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143593

Introduced by commit d8a8ca1 ("gve: add XDP_TX and XDP_REDIRECT
support for DQ RDA") in v6.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [92c569c28b63067da0276f67f711a3ac20a62aca]
stable/6.18: [e021bd12907d6893891a1a757f06de40f5331b2a]
stable/7.3: [1adbc20273a6462ef4eee4e8a5f093d01519324d]

CVE-2026-143594: gve: fix RX page refcount overflow from INT_MAX pagecnt_bias

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143594

Introduced by commit 9b8dd5e ("gve: DQO: Add RX path") in v5.14-rc1.
Introduced by commit 58401b2 ("gve: Add rx buffer pagecnt bias") in v5.16-rc1.
Introduced by commit 82fd151 ("gve: Reduce alloc and copy costs in the
GQ rx path") in v6.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3946899dbeac2397fdd1727d74a3547d2b13caf3]
stable/6.18: [e980700076e8cbc49860dceb7a3522215b9b27c3]
stable/7.3: [4a10fd3d87fb7da767a761bd6031166cac6f97ce]

CVE-2026-143595: gpiolib: don't overwrite the entire flags field in
gpiod_get_direction()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143595

Introduced by commit 2559f2e ("gpio: reinforce desc->flags handling")
in v6.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8ed87a9adf48703b5729f9d020eb15fa79ffb099]
stable/6.12: [0f985755f5e374ed7a5d0db96012ed6c8e4b4974]
stable/6.18: [c8691759378cebfb18a26620d20539e1972c0416]
stable/7.3: [f942471febd82ad5400aefa938d9bc8a0796a833]

CVE-2026-143596: gpiolib: keep the line state workqueue alive until
device release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143596

Introduced by commit 07c61d4 ("gpiolib: notify user-space about
in-kernel line state changes") in v6.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2e002a1d05b1979006f3c46eb6cb5cc36e5630ac]
stable/6.18: [7eb73caaa898d78090324b5a609a90292f5d5802]
stable/7.3: [9ff0d7f9880559379633e2bc1608fa11158e42ea]

CVE-2026-143597: gpio: virtio: compute the line names size in a size_t

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143597

Introduced by commit 3a29355 ("gpio: Add virtio-gpio driver") in v5.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9e3032dc4d92e6214ae687b4c474de9270ce74a2]
stable/6.1: [c4f84c6d6e2c19c5b1e051a7cef4243157991925]
stable/6.12: [79d5299b2d2914630ed83f2febb74fa75bbdb710]
stable/6.18: [545839a66d58a790eafd1a0950692e1d09c8146e]
stable/6.6: [57f01e2af49015cf9b41f8bb4401c64bfa781a47]
stable/7.3: [709519b50bd9c11b1dbec7e81b26881131faf8ef]

CVE-2026-143598: gpio: virtio: bound the line names block by its configured size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143598

Introduced by commit 3a29355 ("gpio: Add virtio-gpio driver") in v5.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [74aee8e06277df39ec10ed043bae0ed5b7a83864]
stable/6.1: [e24d27a916b93612ac786e77a5937bf17517be2a]
stable/6.12: [e6853085f9fc0318663cfd638eaa1c0f39fd390d]
stable/6.18: [35d989343d0e22de19ac004855c40854a49979d6]
stable/6.6: [ffa1ccb668bfa3b26a282bed00aff900c7f2682c]
stable/7.3: [408ae5857fd399c09ff39e169263cbb39a5716f4]

CVE-2026-143599: gpio: mlxbf2: Disable interrupts around the chip lock
in direction ops

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143599

Introduced by commit 2b72526 ("gpio: mlxbf2: Introduce IRQ support")
in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f95bdff1d53471159e3c7112c5de4f6240772521]
stable/6.18: [dd9ff867ccc3929d8c155ec3a28277143da77d22]
stable/7.3: [9dcd5cdcd1ab696006a135ccbf95b8349527a4aa]

CVE-2026-143600: gpio: ljca: Validate the pin index of interrupt events

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143600

Introduced by commit 4c4e6ea ("gpio: ljca: Fix duplicated IRQ
mapping") in v6.18-rc3.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [e6e2181c6920ff59ded349a100f80cf85d074601]
stable/6.12: [bdd25c52917055eebc2d8770d939c045be94471f]
stable/6.18: [811cec6cfe2bee6eba330e2cfbc45ea74a31fc62]
stable/6.6: [82b37e3629c879aecd04fe5f0bc85a0e0924a59d]
stable/7.3: [61fa9e1ca084f2b3ecaf3b51d0d5e8768f081e39]

CVE-2026-143601: gpio: cdev: don't overwrite the whole flags field
when configuring lines

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143601

Introduced by commit b7adfb6 ("gpio: cdev: update flags at once when
reconfiguring from user-space") in v6.13-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa8bc4aa06674e78a4ee702966419aa4fdd8dc94]
stable/6.18: [7a75347c0c4d9de6adeabbe412a7b8db5de526de]
stable/7.3: [d486575d9c44ac8abcf43283cf97ceb98f8803e4]

CVE-2026-143602: fuse: skip dcache instantiation for readdirplus names
with embedded NUL

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143602

Introduced by commit 0b05b18 ("fuse: implement NFS-like readdirplus
support") in v3.9-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ae932b1f5727004f585d603e0cbab7e0725c04cf]
stable/6.1: [ab97c72ebe84ecce22f64dd8d46080409bf1bce5]
stable/6.12: [5907613b72006c805048367fe3e4333baab5b361]
stable/6.18: [a07bbb23c28070debea711b5434dc2ca06e43087]
stable/6.6: [7e7b5ba62758d5c947fefbd5a7512a32190bb712]
stable/7.3: [aeb5671e6a2f4045400f2a7c465909f44be5b7d1]

CVE-2026-143603: fuse: limit name size in listxattr

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143603

Introduced by commit 92a8780 ("[PATCH] FUSE - extended attribute
operations") in v2.6.20.16.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7f7b822d09c5590defcc61a37ffbd5a3533ed518]
stable/6.1: [13b2829b9312c0353f994a7691cfaa1e3d0718c4]
stable/6.12: [547aef94c56d6b41301fb6b470c4ec7566b8045d]
stable/6.18: [4a9c8dad49af526a8c97876e8748568de2201fe9]
stable/6.6: [cab0e6fdd4d6f59129c636664f900d1e6e1317ca]
stable/7.3: [6483ed325599f42a101704e1446a01741e796903]

CVE-2026-143604: fuse: fix possible UAF in fuse_direntplus_link()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143604

Introduced by commit b8bd342 ("fuse: nlookup missing decrement in
fuse_direntplus_link") in v6.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt stable/6.1

Fixed status
mainline: [9191c2c1a76a759ac97be72481fdd4f9e920c902]
stable/6.12: [7c3ceff79a9f927415a14ef06958eb3526c19714]
stable/6.18: [460f141e39db3aca5e2f626aa11c798c02f1729c]
stable/6.6: [ac9bf7f0a618127e42cce5da062d791be81216f8]
stable/7.3: [f605929a6cba99c71c5f2da575f084f99e8f51c5]

CVE-2026-143605: fuse: clear the old EOF tail before writeback-cache writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143605

Introduced by commit 4d99ff8 ("fuse: Turn writeback cache on") in v3.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d9013d15b9379b323f1bcdfff7e7d96df537268a]
stable/6.18: [b6336e770893e9f5b1c11f645770a86c8a2fe6ed]
stable/7.3: [281021e4805f7d7dd1c54b1e2cb84a9738642719]

CVE-2026-143606: fbdev: vfb: Validate framebuffer geometry and memory size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143606

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b438bb88f65a8b464ad08057873db9605cdae945]
stable/6.1: [40667cc04a4ddb1c68c9506c9878a5683587d42b]
stable/6.12: [1c9ce48a93fbb9e08572984aada6a05adc94d3bd]
stable/6.18: [34d5e2e8271b4ed97a9114170fcf072c4ada9bf0]
stable/6.6: [f8de0251c8ffc2493c76924a5809f478e23cb430]
stable/7.3: [b5d211945d930fb8457ea10b2ce3256b9e16372b]

CVE-2026-143607: fbdev: sstfb: Error out if pixclock equals zero

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143607

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f37d206e145d25607c6a8e920d7bb643d203a1f7]
stable/6.1: [bd72f3d4cf897d9b49839b52ffc306d8107e22b7]
stable/6.12: [dde58cb8179b22212743270159e959bfeb5d556f]
stable/6.18: [e8080079c9d7f4774b613e559f138b884bcece22]
stable/6.6: [fe475b74f2d2e21f5aef20bcaa0663ec0d4597c2]
stable/7.3: [e4f25ecf9018bdbc2b5f028a147804270efbb01c]

CVE-2026-143608: fbdev: smscufx: keep the usb_device alive while
ufx_data is in use

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143608

Introduced by commit 3c8a63e ("Add support for SMSC UFX6000/7000 USB
display adapters") in v3.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e8645fe7419828fd95a90171149c565c1bb72911]
stable/6.1: [012df810c5f1416948e710da56614ad4478e5dfb]
stable/6.12: [12214cebc3829780bfd235ff4fead03334ffcc81]
stable/6.18: [795a11d3063918747e51044d1d085689997c27a8]
stable/6.6: [ba111912ee06377d5ad901298c0c041b4aaa8f18]
stable/7.3: [ad5748202d3035b1aa8a46932d5592b7412d9330]

CVE-2026-143609: fbdev: smscufx: don't free registered framebuffer on
probe error

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143609

Introduced by commit 3c8a63e ("Add support for SMSC UFX6000/7000 USB
display adapters") in v3.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ed52e47133f72195f246a9f70c98e47431bb566d]
stable/6.1: [5dceb673c7a19238999c1a8503c7859caccb768e]
stable/6.12: [447c50bed0bf305fb4b556b63ed08a54153b782a]
stable/6.18: [8a9bbb11cdafd369f2b031e6fbcf694796fd3905]
stable/6.6: [5f96fb9eecd9a5caa36a76aaf210b57cf18313d1]
stable/7.3: [9b475df6ac3a4c23bf5b44adf2ac2f3962d20702]

CVE-2026-143610: fbdev: radeonfb: reject a zero pixclock in radeonfb_check_var()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143610

According to the .vulnerable file, this bug was introduced by commit
1da177e in v2.6.12.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3f1631d362539cfe14571ccfd7db919ffbc08c7]
stable/6.1: [f421c245e03e730dbf80d6cf4427345d623c1f09]
stable/6.12: [55fc4143885393898dd22005d8c336befa1836fc]
stable/6.18: [caa82929708852d7164f483f8452c6c5051b9259]
stable/6.6: [2287773d387f1fc76d81a6700f84edc7dec79255]
stable/7.3: [de5e817f13620cd4e6454e3eb971c02dc9af972f]

CVE-2026-143611: fscrypt: Initialize ->ci_master_key before publication

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143611

Introduced by commit b1c0ec3 ("fscrypt: add
FS_IOC_REMOVE_ENCRYPTION_KEY ioctl") in v5.4-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2de253924266eeedb798fb662173726c90b0cf04]
stable/6.1: [b65ecc37d07ab4cd3da9dd2f518b05e55cd419b7]
stable/6.12: [b20dfeb558f1b2a293d6841aed3222f926eb70d8]
stable/6.18: [cc5e5d91bceacd7314de68fdbd8ee786d546e944]
stable/6.6: [e21d39103d28c81ac51f206760766d52e2752670]
stable/7.3: [014cf2bd31612766ac42169d8151d627e3e517ab]

CVE-2026-143612: fgraph: Allocate shadow stacks inline with GFP_NOWAIT

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143612

Introduced by commit f201ae2 ("tracing/function-return-tracer: store
return stack into task_struct and allocate it dynamically") in
v2.6.29-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [700e5c063fd765fd09c1007ec8a927bddd82798b]
stable/6.18: [131c18f0d98a3cb337309037144dfac54c0c94df]
stable/7.3: [358c5740958729b69687b14ff2106962f429009d]

CVE-2026-143613: dma: swiotlb: Serialize restricted DMA pool initialization

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143613

Introduced by commit 0b84e4f ("swiotlb: Add restricted DMA pool
initialization") in v5.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7ad92b81b415de806957b19828fc4777a9cf2216]
stable/6.1: [2dfd2be72ae98718f3cb80f5b9ed9adeb6e53af1]
stable/6.12: [cd38910378214a1139c81c0a5cba102ae94ebade]
stable/6.18: [fafd0ed8a77c31ed2863ea41bd9a43b07b7063e1]
stable/6.6: [439f0efe29fd57cc8eac69cb1de9c97dfd16dd27]
stable/7.3: [90b0f1f09b3e95c1148c2d9ac7f7135454df7e25]

CVE-2026-143614: dma: swiotlb: Round restricted DMA pool size down to
IO_TLB_SEGSIZE

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143614

Introduced by commit 0b84e4f ("swiotlb: Add restricted DMA pool
initialization") in v5.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5b4b87935bf9c6c81b603558c2e167fc27c22a1b]
stable/6.18: [bfc6a656a0cd93852e6036d28cce3122625bb46a]
stable/7.3: [a3e4f06c394bc7a4dc7b004ae5b79d674c6a220f]

CVE-2026-143615: dma: swiotlb: Properly tear down the default pool on exit

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143615

Introduced by commit 158dbe9 ("swiotlb: separate memory pool data from
other allocator data") in v6.6-rc1.
Introduced by commit 62708b2 ("swiotlb: add a flag whether SWIOTLB is
allowed to grow") in v6.6-rc1.
Introduced by commit 1aaa736 ("swiotlb: allocate a new memory pool
when existing pools are full") in v6.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7d4a177d0d9bc0ca04caec9293ccb902a853cc47]
stable/6.12: [3b748490490ea813a1544b907be7c01a8a855644]
stable/6.18: [e06f2f919e34100e280fd0f97b30645b8532dc48]
stable/6.6: [5484fb8735563c4cb8e9fd8a9c62578d73645f51]
stable/7.3: [9893f37b4b71b68663ca67d781761a2567cfc54f]

CVE-2026-143616: dma-pool: release CMA pages on atomic_pool_expand() error path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143616

Introduced by commit d7e673e ("dma-pool: Only allocate from CMA when
in same memory zone") in v5.9-rc2.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca010d38da7bf05a4572a54c2c16d6d64a758c3a]
stable/6.18: [6cf6073ac5199253b5386f23974ef3c21edf4309]
stable/7.3: [557636864f6adc6f96c0123fb0614a2598d13390]

CVE-2026-143617: dma-coherent: serialize reserved memory pool initialization

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143617

Introduced by commit 7bfa5ab ("drivers: dma-coherent: add
initialization from device tree") in v3.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [494f40ffabcdc8d9fa4012b2c972690f25a0a40f]
stable/6.1: [d9d789269285e3fb55b835a47be38f8ac4d829f0]
stable/6.12: [0076c0089ec855f2d203c73204f8eb8bfc60d64d]
stable/6.18: [4aec653bcdf0cf183daa417bb8d292c56876efba]
stable/6.6: [1397eaf029481a6278eeb846b0681f13b2f95c81]
stable/7.3: [e84bc6b9436ad91d6c620242d62290328009d733]

CVE-2026-143618: cpufreq: Skip inactive policies in cpufreq_driver_target()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143618

Introduced by commit 2372784 ("cpufreq: Drop 'freq_table' argument of
__target_index()") in v4.8-rc1.
Introduced by commit c210063 ("cpufreq: mediatek: Add opp notification
support") in v5.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c5bdb87573726d3a10c58bb3ae09daf017be2297]
stable/6.18: [845d275eb3cf467a116ac336bc386fb41ee742ed]
stable/7.3: [1bc5784162e5ed7c94f3ce1ca0efb41ab34ddc2d]

CVE-2026-143619: bpf: Restrict uprobe ctx writes to the registers ptrace can set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143619

Introduced by commit 7384893 ("bpf: Allow uprobe program to change
context registers") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ca44731a7009da1dbcdf1979438d1985d93331d1]
stable/6.18: [7953214d0b7a73fd421e12030659004df0768407]
stable/7.3: [d4fef96cc2e0ec721ee72727044c38fb0fa0be11]

CVE-2026-143620: Bluetooth: hci_qca: clear qca_memdump when discarding
dump packets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143620

Introduced by commit 06d3fdf ("Bluetooth: hci_qca: Add qcom
devcoredump support") in v6.6-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [45a25a1bfd267d9e420119a48e5291d7882395df]
stable/6.1: [f6aaa9b39ee53ce60933e76340300ba0a52f99dd]
stable/6.12: [fda5d41d0d666551459e95e06ca32f67596a6672]
stable/6.18: [0c29ef2e4adb71a608500ffe053cf2c892d88755]
stable/6.6: [109b77e82171fc4c6fd9e7e398c4a9de3acc4550]
stable/7.3: [6decdb985a21d16cd69e70c4a816b003f2249f58]

CVE-2026-143621: block: Keep RPM_ACTIVE in blk_pre_runtime_resume()
when already active

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143621

Introduced by commit eef1d74 ("PM: runtime: Only set runtime_error on
suspend callback failures") in v7.3-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [657d7c48b84f2ef0bf885b47cf2318823bc72970]
stable/7.3: [54f9b9e1bdd042c4a1391c3252cc2411a55b8471]

CVE-2026-143622: blk-iocost: Fix overflow in donation weight calculation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143622

Introduced by commit f1de243 ("blk-iocost: revamp donation amount
determination") in v5.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a56d5a485be4a9d52f0d7b3ed0dc3521367cb986]
stable/6.1: [aade2ed4e559cb8ffb784cce2093b10bd58bb0c7]
stable/6.12: [9d441e9356c495b53f91a979d422f380c715b58e]
stable/6.18: [7a3921f9c0bd2bf2984aa79c64d20cc252abc5a3]
stable/6.6: [217c549a61cb45b045ba00586d11fa4fe3eb31db]
stable/7.3: [457f968d71e4102442b5303278ca53cdc15a15e5]

CVE-2026-143623: ASoC: qcom: q6dsp-lpass-clocks: Set driver data
before registering clocks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143623

Introduced by commit 9ab71ac ("ASoC: qdsp6: q6afe-clocks: move
audio-clocks to common file") in v5.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bd6e011c8121c909daf51c78b56bb3bf7f467889]
stable/6.1: [493110cb7eaec85013d06b5683a64eb3d555652e]
stable/6.12: [9fa3c6856025197003871e09cd29517228c8a03c]
stable/6.18: [e639c646ec13b710780a8d97bc52525b2ca59f33]
stable/6.6: [d4ce2a90cc8d684d21664587b21fe37f6c083954]
stable/7.3: [1826067b4664fffc63f3f0d1db72d52a88d67301]

CVE-2026-143624: ASoC: qcom: q6asm-dai: reject compress rings larger
than the DMA buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143624

Introduced by commit a08cd56 ("ASoC: q6asm-dai: add support to copy
callback") in v5.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4c15e549b7ad03183d10826da91e9ddc207a02cd]
stable/6.1: [b1bd1a281dc123c8ecec45eadba25a04addb3174]
stable/6.12: [598a6d0848fa82025c8b5614349dc11e0698153e]
stable/6.18: [58a7cbcafd012ff0cc249daa993be52cf835e466]
stable/6.6: [fb1959f1456f34c4422d8b640b5e38c072c177c7]
stable/7.3: [a64452374a4befaf563b33eaa0cbc7b1a043a7e5]

CVE-2026-143625: ASoC: qcom: q6apm-dai: reject compress rings larger
than the DMA buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143625

Introduced by commit c317d14 ("ASoC: q6dsp: q6apm-dai: Add mmap and
copy compress DAI callbacks") in v6.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3857bc06e5a40c5ebb62917147375a811f010aa0]
stable/6.12: [5a3a997d9422643661d6af119b7ae501daccaad6]
stable/6.18: [4be418e330f9f7ea1c2f2719e25fe454912abeca]
stable/6.6: [572339d7134cb9b483fc1123337d03289116d973]
stable/7.3: [bab14fc465c699bf1ba8be571478a7c2a2002fd9]

CVE-2026-143626: ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143626

Introduced by commit f6f7d25 ("ASoC: amd: acp: Add pte configuration
for ACP7.0 platform") in v6.12-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a3d8527ed469a31aeeb02c5e52ed89de410e46e6]
stable/6.18: [b949b620609e73c861860db58bf37156b4134b10]
stable/7.3: [9434b1bcfa63a09dbc32a6c08840bd422022d038]

CVE-2026-143627: arm64: cpufeature: Remove Cortex-X4 from the BBML3 allow list

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143627

Introduced by commit 5aa4b62 ("arm64: Add BBM Level 2 cpu feature") in
v6.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6ba16d8157b05e0a05b773422f5d3c5941e22de]
stable/7.3: [27efd000980472129b1152f0105249fbd3d4eced]

CVE-2026-143628: arm64: cpufeature: Remove Neoverse-V3/AE from the
BBML3 allow list

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143628

Introduced by commit 5aa4b62 ("arm64: Add BBM Level 2 cpu feature") in
v6.17-rc1.
Introduced by commit 8fca385 ("arm64: cpufeature: add Neoverse-V3AE to
BBML2 allow list") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4f9280c8db69bc807c6c6c616f1b9853ca9144c7]
stable/6.18: [cb9136be1ccb2491d90f527199b0b3c027948ad6]
stable/7.3: [0495be6a43a88d26125326e49cf7e9370d6c8f29]

CVE-2026-143629: ALSA: pcm: oss: Restore params flag after failed
reconfiguration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143629

Introduced by commit 47c27c9 ("ALSA: pcm: Improve the fix for race of
buffer access at PCM OSS layer") in v6.19-rc6.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt cip/6.1
cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [bc3d6817c5325e76578cdd75e9c08bdadc5f73c4]
stable/6.1: [c2e8c9421a29793dd9e39bb05eb5853413c6fc35]
stable/6.12: [7b0c8a04b5cfd13ca008f808328880beb1df5bc8]
stable/6.18: [0a742b5dc56210f289f88e61d7ae10206fb55089]
stable/6.6: [ae529bda97babcccad04c0262a1e0993a16d87a0]
stable/7.3: [9339c85835a020076ca034836f7fece66ec89e0c]

CVE-2026-143630: drm/vmwgfx: close TOCTOU on guest_memory_bo in
surface reference ioctl

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143630

Introduced by commit a97e219 ("drm/vmwgfx: Hook up guest-backed
surfaces") in v3.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [30131b82b062180183a09a97183a944fadab72ee]
stable/6.12: [a27fc815ad13f39a2b14f84f78e47cb5dfa58f47]
stable/6.18: [488a162df6babb6ec9cfcf0c34ab030878109019]
stable/6.6: [275be8edf9a8b40b0b155ea6af17df81f85ff5dc]
stable/7.3: [c8218d55dd3b3674820e809afe9bc914ca7dd90e]

CVE-2026-143631: drm/vmwgfx: validate the framebuffer selected for
cursor updates

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143631

Introduced by commit 9655441 ("drm/vmwgfx: Refactor cursor handling")
in v6.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d6263d9bfa931dfc7e0dd922a6ee52b5535caa74]
stable/6.18: [b12124421dbdc0ac019fd129ba3083bfd30d1d19]
stable/7.3: [32c83739ab0746985ce6fed3a6e6054fbf5f5d48]

CVE-2026-143632: drm/vmwgfx: validate command body sizes before parsing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143632

Introduced by commit fb1d973 ("drm/vmwgfx: Add DRM driver for VMware
Virtual GPU") in v2.6.33-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06069d6d650dbef746eb933e2f4fbfc686b6d330]
stable/6.1: [2920b46fd2a7b672b9ace7f4cf0415c30bec3da0]
stable/6.12: [ed9b2fef7d9009add6c2c0c3fb9b34d26d6a1b44]
stable/6.18: [ac9769dfe88e8d9a9591a47aa7b27697fa0da174]
stable/6.6: [aaa1261097030f1a16dd9e1a67d98ffdcdb3bbac]
stable/7.3: [beea53d7329f742a90c14efbede674f2aadf4c2a]

CVE-2026-143633: drm/vmwgfx: validate backup buffer size in command
buffer processing

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143633

Introduced by commit a97e219 ("drm/vmwgfx: Hook up guest-backed
surfaces") in v3.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1e6267b9dd3e04f9dc29e500414cc4fc237dec1]
stable/6.18: [4968e6ac515caeab2ae94f2b818a51228ac81ba8]
stable/7.3: [e757563f50deffbf1ec2a4e54b54f17359ac68ef]

CVE-2026-143634: drm/vmwgfx: return an error when a shared GB surface
has no backup buffer

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143634

Introduced by commit 14b1c33 ("drm/vmwgfx: Add new ioctl for GB
surface create and reference") in v4.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3a2f97af36754b64083d463a4cee0af26826bec8]
stable/6.1: [2eaae6bc320840736a13bbd172bc76530e929c11]
stable/6.12: [47760f73deb608b1a272c90aac8e5ef454faec08]
stable/6.18: [9990aeaab0b1d2ef9988bcf71732e485428be12a]
stable/6.6: [959b208b3144138d8ebaae6d2d33258c62bf60c6]
stable/7.3: [d3e631b19734c342400f818f6d68e1ecefd11225]

CVE-2026-143635: drm/vmwgfx: log MOB limits outside the manager spinlock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143635

Introduced by commit cfdc345 ("drm/vmwgfx: Be a lot more flexible with
MOB limits") in v5.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [eee4285a8c3c918bbd21791e17f2bb261a709792]
stable/6.12: [7a2041424dc6f46a0e511f34e95e7c53724e7d99]
stable/6.18: [d0038c11d9f2282684cd9b23d869a2b27bb92ff3]
stable/7.3: [15978fcadd559d83be8ddedab87a34ef3740459c]

CVE-2026-143636: drm/vmwgfx: keep cursor mappings and pins with each plane state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143636

Introduced by commit 9655441 ("drm/vmwgfx: Refactor cursor handling")
in v6.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [556271f0ade9d3f1ed0a386f29d3363be294c1fc]
stable/6.18: [85fd18d90777bd5fe28f4e1fde2abe1d1ead8b35]
stable/7.3: [b1cf62e367349ea5be71b04a76c79aceead40555]

CVE-2026-143637: drm/vmwgfx: fix NULL pointer dereference in
vmw_validation_bo_fence()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143637

Introduced by commit 038ecc5 ("drm/vmwgfx: Add a validation module
v2") in v4.20-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [06f8a6708a98dff199ef7ea553b092efc38b4eab]
stable/6.1: [427054337c9942f02bcb0e576846ec57be9e3c13]
stable/6.12: [96a15dfb00316b076398aece172f835d86b7539e]
stable/6.18: [19260fd01b96ca2758bf44961fe676fc5c1f3037]
stable/6.6: [a8e6d34c093022685b4612b67e6b557df3380181]
stable/7.3: [9ab129648f1c81d7a0f214bee2cd942fcf5cd714]

CVE-2026-143638: drm/vmwgfx: Erase the detached resource entry on
resource release

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143638

Introduced by commit d6667f0 ("drm/vmwgfx: Fix handling of dumb
buffers") in v6.11-rc2.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c4b134969ce350cdd4e726b5102b85b8a2d6fad5]
stable/6.12: [38389654db4c130f32dc24178f8d2794767c7599]
stable/6.18: [4567769e41d64260dcb5f7e3b3c6c2ded904d7a2]
stable/7.3: [6964343538868869d603b2387af79b3bbd5de28f]

CVE-2026-143639: drm/vmwgfx: do not hand the embedded sg_table to the PRIME core

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143639

Introduced by commit 8afa13a ("drm/vmwgfx: Implement DRIVER_GEM") in v5.17-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [030e6d11d3e5eb7328f7a3e8177737a4b1c30654]
stable/6.1: [72f5f3bd8e41b83a7856bec86dcd62e29cf51b04]
stable/6.12: [316329b5f3497339b8c3e9238ab12aa4e464cd92]
stable/6.18: [59b991e87da676ed514826135b867e84b65bffa6]
stable/6.6: [3826768897dacd3501bfa42dc800f13d7701bac5]
stable/7.3: [48401cbf1a6a5c77d09d4e053a4980731372d4e1]

CVE-2026-143640: drm/vc4: Look up the async page flip fence before
committing the flip

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143640

Introduced by commit d19e00e ("drm/vc4: crtc: Fix out of order frames
during asynchronous page flips") in v5.19-rc4.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f9fc6da01a290609428d308033143f1d96ab658f]
stable/6.18: [293348e3554e08e5f023babf0a4a0d2a1a393741]
stable/7.3: [955a2a1789aea24d0d987a71fb12aac10636d9f5]

CVE-2026-143641: drm/vc4: Complete async page flips from an ordered workqueue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143641

Introduced by commit d19e00e ("drm/vc4: crtc: Fix out of order frames
during asynchronous page flips") in v5.19-rc4.
Introduced by commit e8941ac ("drm/vc4: Remove BOs seqnos") in v6.15-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [12a321af56c436e299414d8c276457dcf387e0cf]
stable/6.18: [830db1b219cdb725340f26452fe76a0d3822c127]
stable/7.3: [5ca01d871e60682240e20f42b935557fbffc9908]

CVE-2026-143642: drm/vc4: Fix off-by-one in the shader record BO handle check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143642

Introduced by commit d5b1a78 ("drm/vc4: Add support for drawing 3D
frames.") in v4.5-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1fbbd14add401c70c178f0fa13016a3a53ef0de5]
stable/6.1: [60efd7dffca49618fb52823830f02f25661702ee]
stable/6.12: [d9d38400c31fd3a75374fed30255bb0b8d661cca]
stable/6.18: [3f2d04ed5c8704c1bfb042f7d760001a622b51ff]
stable/6.6: [e0ad47e4ae41168ddf8b6dd4d2ce8405477d30f1]
stable/7.3: [61d03864ad2727e8b6e1d4049aaa75dc02efcf03]

CVE-2026-143643: drm/vc4: Drop BO usecnt before releasing the old FB

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143643

Introduced by commit 4d12c36 ("drm/vc4: crtc: Move the BO handling out
of common page-flip callback") in v5.19-rc4.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [43b85636ea0d33152bf16816b7601e785723596d]
stable/6.18: [23ba6d680a859efee18d64b375edac9a018bf8db]
stable/7.3: [0fa0cd6b06150858a093c8cbc5feb0a20024bd6d]

CVE-2026-143644: drm/vc4: Check for a validated shader before reading
its thread mode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143644

Introduced by commit c778cc5 ("drm/vc4: Add fragment shader threading
support") in v4.10-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [15da41dff1f66a389d238db60a1c19fa83582d07]
stable/6.1: [d73a640c3b27077b43f433485753f51e3890e10d]
stable/6.12: [f2a3a9ba419fa68aa33eb0203a9eab6a801de31b]
stable/6.18: [e03053dfe5a5dd41447aab53b52678be8d60a51d]
stable/6.6: [e63814116e0b9d3039eefbcebfcb6c3f12c4e438]
stable/7.3: [5c527b509856e9ebcac7dae30ff93a7ea5a82b68]

CVE-2026-143645: drm/amdkfd: wait for the queue quiesce in concurrent
SVM evictions

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143645

Introduced by commit 8a7c184 ("drm/amdkfd: svm range eviction and
restore") in v5.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8c417209754a9d2cd8dc1e78c0dfadefd0ad0e82]
stable/6.12: [37167b2b62de47700f848eba2893ff1894c36be3]
stable/6.18: [e180d51f2165aaba9b2461ef1139c86196767ec4]
stable/7.3: [1ccd377376d705ab2a0c84d9b0113695e0acdc00]

CVE-2026-143646: drm/amdkfd: keep the DMA addresses of a range intact
if splitting fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143646

Introduced by commit f80fe9d ("drm/amdkfd: map svm range to GPUs") in v5.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [63b42ad2fdd371ae4a86658295943d60a86a519b]
stable/6.12: [0709d2b09bb372022731320e4e48a5dd2224db55]
stable/6.18: [e3e98b37d2d16bb8df80d390d8403626cb638546]
stable/7.3: [243660e5e967b8c0499970ff6db8d01a78c5c3e2]

CVE-2026-143647: drm/amdkfd: Don't reuse a VRAM page that is still referenced

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143647

According to the .vulnerable file, this bug was introduced by commit
0b0e518 in v5.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8cd5429d429eced2441173b3306f7e137a4dc31f]
stable/6.12: [16b4979b346545d9531072a897df64f6437b7c64]
stable/6.18: [0ca316d0f9ed79ed44a01c6422c44c7f76c26b5a]
stable/7.3: [c7f095ca9a985d7c0ce01736842ede5b4cadfbdf]

CVE-2026-143648: drm/amdkfd: don't check the HMM range when getting
its pages failed

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143648

Introduced by commit c0de552 ("drm/amdkfd: clean up the code to free
hmm_range") in v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [264b67a79010cd3ffa85603d85e594867a45a01d]
stable/7.3: [a844e2c087711e36475f3ac4f39d44ee23fa793a]

CVE-2026-143649: drm/amdkfd: Acquire cwsr buffer during CRIU resume

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143649

According to the .vulnerable file, this bug was introduced by commit
b049504 in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [86aa8332ab2b2296cda98cde189e2ec539c4e1b3]
stable/6.12: [28567b6aade25ac6c89a794a816d966002085f22]
stable/6.18: [52521f6e7592d207c9d9f483a0b5f2749ebd50ee]
stable/7.3: [d50a10d1ec1d235e0965b0eeeca7fe4e5baf510a]

CVE-2026-143650: drm/amdkfd: Acquire buffers in CRIU queue restore (again)

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143650

According to the .vulnerable file, this bug was introduced by commit
fb91065 in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [37820a7c716636b6ea499cc73875617886f4377f]
stable/7.3: [5a56f10d99d03a2d90da54f578caa609a8517aaf]

CVE-2026-143651: drm/amdgpu: wait for tlb flush before freeing BO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143651

Introduced by commit a1d201e ("drm/amdgpu: enable GFX-V11 userqueue
support") in v6.16-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [11f1080ba1bd3df2b2539dab878b3e2a0a89681f]
stable/7.3: [51c384728e5a598e3261bf1187a500717e34b436]

CVE-2026-143652: drm/amdgpu: unwind module init on failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143652

Introduced by commit 4259a25 ("amdkfd: Only ignore -ENOENT for KFD
init failuires") in v7.2-rc1.
Introduced by commit d38ceaf ("drm/amdgpu: add core driver (v4)") in v4.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [be94997dd5558a0e53bee97306d659e9327dcab9]
stable/7.3: [736bec7c41bc5bd1993e4682362a09a003ee5f09]

CVE-2026-143653: drm/amdgpu: release the IMU firmware with the other
GFX microcode

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143653

Introduced by commit 289bcff ("drm/amdgpu: support imu for gfx11") in v5.19-rc1.
Introduced by commit 32d1637 ("drm/amd/amdgpu: imu fw loading
support") in v6.11-rc1.
Introduced by commit a0f8297 ("drm/amdgpu: add imu support for gc
12_1") in v7.0-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [85bea8c788852be6fd262381006dabd90946bda4]
stable/7.3: [8cd112dabf9ea0591a52e5da821ae6e173466681]

CVE-2026-143654: drm/amdgpu: Fix VCE buffer size check for DPB and input surface

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143654

According to the .vulnerable file, this bug was introduced by commit
f1689ec in v4.2-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [87a841d8c0b711519fb76e2412bb293743f602bd]
stable/6.1: [bb5be56959937d0c97b91bbb152372dadeb20d09]
stable/6.12: [3e635fdfc4cd39c0630f4a0e3186e2776beaa9a8]
stable/6.18: [5938bc6537048ef3b88213067ffb860d09d6429c]
stable/6.6: [8eeaee8af39b8e8ac5e7f241db464bfd2163ce4a]
stable/7.3: [f0013739987c65425a49a9715fc9b0f686eb7fa3]

CVE-2026-143655: drm/amdgpu: fix TLB invalidation fence handling v4

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143655

According to the .vulnerable file, this bug was introduced by commit
d8a3f0a in v6.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [566ed98e48be75a76eea34745815a51ba36687a8]
stable/7.3: [317dab6ac8d0dfd2e1c99f6b565a44713f10d8fb]

CVE-2026-143656: drm/amd/display: Take every stream out of
self-refresh before a modeset

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143656

Introduced by commit 3c10804 ("drm/amd/display: Add power module on
Linux") in v7.2-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [09b6bf1a04cc6bbcbb8bb29fa1e38fa8a9f8d1dc]
stable/7.3: [ceb420eaa0d97ee8a96e0332db0ea98244ee2969]

CVE-2026-143657: drm/xe: Don't abort the shrinker walk on -EBUSY

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143657

Introduced by commit 00c8efc ("drm/xe: Add a shrinker for xe bos") in v6.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9de430b6fbbdfeee1a5eec33edf53f52c13c869b]
stable/6.18: [f89d353bbac1b873d9d7a3529cb450b648e8046a]
stable/7.3: [7afe08917db543e5f16aa0ce90c3557876592249]

CVE-2026-143658: drm/xe/dma-buf: Validate BOs on export to charge the exporter

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143658

Introduced by commit 91494de ("xe: populate buffers before exporting
them.") in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [22e05ee854e1bdacebcfa36ecd3f33ec80cf897a]
stable/6.18: [4919b85baaa9e07007e50b769161b0e494d0b11b]
stable/7.3: [c4d20650fc69015052c207818e2ee52f8738fd50]

CVE-2026-143659: drm/vblank: timer: Do not block within critical section

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143659

Introduced by commit 74afeb8 ("drm/vblank: Add vblank timer") in v6.19-rc1.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
stable/6.18

Fixed status
mainline: [f02d1f70d361c42d09569e51612d6be5ffceb7d6]
stable/6.18: [76f237a181252f9fdc1f0322701d60bc3e2006bb]
stable/7.3: [e5bf059ad88a45de729b8aad8cf5df36b0146c36]

CVE-2026-143660: drm/syncobj: Limit the number of handles and use
kvmalloc for user-sized arrays

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143660

Introduced by commit 3e6fb72 ("drm/syncobj: Add a syncobj_array_find
helper") in v4.14-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6ca87397aeebcfae3057653c3e7c008ccb0bb926]
stable/6.18: [d76da1c972cdcd313388d416de7f5279aa8be4e2]
stable/7.3: [3a03c2ad2e7c2b151b3ce08e70bcc33e52a6a143]

CVE-2026-143661: drm/sched: Ensure stopped entity cannot be re-added
to the run-queue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143661

Introduced by commit 08fb97d ("drm/sched: Add FIFO sched policy to run
queue") in v6.2-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7e2645d5c05ac03f240685fe76a2c04733d36a1a]
stable/6.18: [b84bd340106a240800fbc5b1ca4fa2eeed107cfc]
stable/7.3: [38880ddda2d8b6bd62c63cd753f730b063980fa1]

CVE-2026-143662: drm/radeon: only unregister the ATPX handler if we
registered it

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143662

Introduced by commit 6a9ee8a ("vga_switcheroo: initial implementation
(v15)") in v2.6.34-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [83876755d089321e426a58f365a31b27b2c77f3b]
stable/6.1: [45f55dc74b1c8d79517acde92f17a6ddba93b9d1]
stable/6.12: [5ee4ae362f4e9b5cb0aa44bc828243a473d9e11d]
stable/6.18: [fa48845f93e3c3f8ced8b4e687f07a30af3914b1]
stable/6.6: [d5a8c954327274199a01b587259d838b1de7aa19]
stable/7.3: [664cdeef30529e968fb2fdc6599a483716ca5949]

CVE-2026-143663: drm/radeon: Bound GPIO I2C table entry count from VBIOS

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143663

Introduced by commit f376b94 ("drm/radeon/kms: unify i2c handling") in
v2.6.36-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7345797c8652c976d18dc4be4bae632557c3bc38]
stable/6.1: [d566544fb1c43782e7b7b52ded680d28cd528512]
stable/6.12: [18fb85ebfa6118d356494f0ef41f8a4a6a9fd812]
stable/6.18: [5081b64bf72f2be6203043575769834f5f499b29]
stable/6.6: [0744067b9fb6f5ec89b3dbcec110b12660853572]
stable/7.3: [ded9c39dd26bea0d47285242349c0cfe2ed73974]

CVE-2026-143664: sched/core: Rank DL server picks as deadline in the
core-wide pick

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143664

Introduced by commit bd9bbc9 ("sched: Rework dl_server") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [edf8ee40167473828c1ae20ab9c6442f2e66dded]
stable/7.3: [e3ae87106078ff21cecdb51d9388d3ba14c876c9]

CVE-2026-143665: block: fix BLKSECDISCARD zero-length range causing
page cache invalidation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143665

Introduced by commit 0bd1ed4 ("block: pass inclusive 'lend' parameter
to truncate_inode_pages_range") in v4.16-rc4.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [aea1c2ec03b399434ff1bafbb2f0d5076f74ce03]
stable/6.12: [7c3f93b9670a20f3fc515a832240ec8f30c157e1]
stable/6.18: [2ec1becad38600f0263b3d7eb507c84719d0bae9]
stable/7.3: [d31d17df54f254b9f1303306524bf4f86f04f053]

CVE-2026-143666: iommu/vsi: Don't leak a runtime PM reference in the TLB flush

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143666

Introduced by commit 917ace8 ("iommu: Add verisilicon IOMMU driver")
in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4ec193a567bf7f09a7a4b3eae4087ab1571f304e]
stable/7.3: [ed00c15eeea9c7bb69caa3e2172de80f3c877c90]

CVE-2026-143667: iommu/vsi: keep the runtime PM callbacks without PM_SLEEP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143667

Introduced by commit 917ace8 ("iommu: Add verisilicon IOMMU driver")
in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0008c5d5030c4bddad186be9c5c3959f21012a66]
stable/7.3: [e6943abdc1f3d83cd4e1c86c2cb6764b5a099472]

CVE-2026-143668: bpf, sockmap: Clear the redirect target after the
stream parser runs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143668

Introduced by commit e3526bb ("skmsg: Move sk_redir from TCP_SKB_CB to
skb") in v5.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [14f6b10422d640695803c621687f790f6f3d2401]
stable/6.1: [ba8aad8068036eb5cf335ca9f8cc3a398e657253]
stable/6.12: [1c334c1ac7b4f3a81429a651373399f4f0dae8c7]
stable/6.18: [7c6d03896e349c417453484368b0111efecc4fcd]
stable/6.6: [4975d13a348719e7237a924fb19a4a1f448ab0e1]
stable/7.3: [23d0d382b4f9b6c666a555d5479850b53ff0acc1]

CVE-2026-143669: bpf: Reject kernel threads in bpf_task_work_schedule()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143669

Introduced by commit 38aa700 ("bpf: task work scheduling kfuncs") in v6.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3c625090b46b0d683112465a07d95bf5ff71174f]
stable/6.18: [32a49b6067e09f8f013e1d9d50332cebd84711ea]
stable/7.3: [29907ceae7d5babfe47dc4018e8bb04f27ee6198]

CVE-2026-143670: bpf: Emit nospec after calls and atomics that write
to the stack

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143670

Introduced by commit d6f1c85 ("bpf: Fall back to nospec for Spectre
v1") in v6.17-rc1.
Introduced by commit 8804423 ("bpf: Introduce load-acquire and
store-release instructions") in v6.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1879b5e505de97e250bb2d7e6914fbdf4032e15b]
stable/7.3: [cf6f0ae67972250a8776873e881b4567ad3eb034]

CVE-2026-143671: bpf: Treat NOT_INIT as a pointer in __is_pointer_value()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143671

Introduced by commit 1f737e4 ("bpf: Remove artificial limitations on
pointer types eligible for spilling") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bbe2012ece4a72d4917dcc9b3461f7573a66c418]
stable/7.3: [ea6d84a862269b4c8ac04c8fae82a76d0529bc9b]

CVE-2026-143672: sched/topology: Don't claim sched_domain_shared twice
on the same domain

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143672

Introduced by commit 9e005ed ("sched/topology: Allow multiple domains
to claim sched_domain_shared") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [40fddc398878c2cf661b7f16d783bfc5b0000642]
stable/7.3: [5671c3e1dfbd66ea0ed7243180f051f99b43ca2b]

CVE-2026-143673: perf: Fix sigtrap for software events

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143673

Introduced by commit ca6c213 ("perf: Fix missing SIGTRAPs") in v6.1-rc2.
Introduced by commit c5d93d2 ("perf: Enqueue SIGTRAP always via
task_work.") in v6.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [38606d2911f7f2fe80388315da0c4a7fc98af0f8]
stable/6.12: [13afa931b329e3fd3a9103b82db3991faf13a070]
stable/6.18: [f339fe0f594c4636c7f1f52eab0635904c81c59b]
stable/7.3: [5a0463734a6be9dbc039cf5c052278e9a5641383]

CVE-2026-143674: perf: Prevent duplicate sigtrap task work enqueue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143674

Introduced by commit c5d93d2 ("perf: Enqueue SIGTRAP always via
task_work.") in v6.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e4c5112f01816b0ac6d74724545eca1195788c38]
stable/6.12: [dd933f4d07d99ae53432b300bd229952a84ccc1d]
stable/6.18: [fdd9379a1301951a8ffb8951b5335b4295b975c5]
stable/7.3: [198c0d563279b2aaef2de60ad2ed5cc0632528f5]

CVE-2026-143675: tg3: Fix heap overflow in unbuffered NVRAM write path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143675

Introduced by commit 1da177e ("Linux-2.6.12-rc2") in v2.6.12.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0323a427052447e2c41c650fc98a6c04bf417e5d]
stable/6.1: [ee2899140668fd63ba6905c94b52bd4890018dcd]
stable/6.12: [65d25c375c2259964a9942550f03887b26acfc98]
stable/6.18: [45539a18455656205db619a258e04789ef2e7c9c]
stable/6.6: [918547469ddd77920665af84d41c024cb28ccad6]
stable/7.3: [ce7bbf8e3b2cc6b7c07021c4a3b9b6ac467594f7]

CVE-2026-143676: tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143676

Introduced by commit 849b425 ("tcp: fix possible freeze in tx path
under memory pressure") in v6.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e50436deae925d1b95b01936e2499428c4782a6a]
stable/6.18: [b9e4b9b8e1ac956bfc4025d12c5c3b2ec0c46fe6]
stable/7.3: [26e4ae717c76aa147e1c3e28bbab089133f6f169]

CVE-2026-143677: bpf: Check the type of R0 at the exit of a struct_ops program

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143677

Introduced by commit 8d9f547 ("bpf: Allow struct_ops prog to return
referenced kptr") in v6.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [65e362827a6edf078ef8f5d34fbaea2ccb6b7879]
stable/7.3: [46a1798eee461c7d8839b35e3409a157eb10a645]

CVE-2026-143678: bpf, sockmap: Hold the psock of the work in sk_psock_backlog()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143678

Introduced by commit 8259eb0 ("bpf, sockmap: Avoid using sk_socket
after free when sending") in v6.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.6

Fixed status
mainline: [9abfa0ad4f7606619586187152a0479efd306b13]
stable/6.1: [0e4d42997eea18157d313d61310ae05619522e9b]
stable/6.12: [3e70c80a19be651e3035c11b0aefa52392de9872]
stable/6.18: [9100ddb8bec38b6197e544327c6eb0c0c5c144fe]
stable/6.6: [a77a82a8a559423ffcf4b2777aff0c11ae29cfd3]
stable/7.3: [7bb07f4f1cd5778c5aae3bbf241f75013b87a207]

CVE-2026-143679: bpf, sockmap: Keep the parser and sk_data_ready in sync

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143679

Introduced by commit 0126240 ("bpf: sockmap: Allow update from BPF")
in v5.10-rc1.
Introduced by commit ef56592 ("bpf, sockmap: Allow skipping sk_skb
parser program") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3a433f20f0a247cb2c4664b6e1400253287da63]
stable/7.3: [384507f328d2768bcab57b5c3b4fe47bec4d718e]

CVE-2026-143680: bpf: Keep the MAC header in bpf_skb_change_tail()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143680

Introduced by commit 5293efe ("bpf: add bpf_skb_change_tail helper")
in v4.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [28ffeb9cb9722f39854f11e5f0511a4a8c12d9fb]
stable/6.1: [41d90fbc9b4e925714f45d5ec8b6c361af361903]
stable/6.12: [6db8a0017b5d33f2d40369028ede12a13973d7f9]
stable/6.18: [609ca37717f4e58633aaa3833c459c43fd353f1d]
stable/6.6: [ba5cffbc2b1172b222c9d4795719ca055bff144a]
stable/7.3: [5a7d628db1b1a51b89a4198d54eade6de082cb47]

CVE-2026-143681: bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143681

Introduced by commit ba452c9 ("bpf: Fix bpf_redirect_neigh helper api
to support supplying nexthop") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c1b5decc73149f69db0b8d28ebcea204249e3b0b]
stable/6.12: [8391b4c270cc74e6f7d4f179f0de7448cfba0338]
stable/6.18: [725a153d2d6aea63662ce0ffdba8c0b4ee431b7e]
stable/7.3: [39e7a6cae51aa797873e78876647055b815459ba]

CVE-2026-143682: bpf: Clear family and port of a short address for
cgroup sockaddr hooks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143682

Introduced by commit 859051d ("bpf: Implement cgroup sockaddr hooks
for unix sockets") in v6.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2abc088aae543fa97350df8b2dd5eedf622e380d]
stable/6.12: [c993704f057bc889adfbc2cfd58fc53423bac4dc]
stable/6.18: [d0fa21b275d0f0a40334dc39fd11d915411201d1]
stable/7.3: [905c8b36242644c3abb8953d4568b9c54abf7401]

CVE-2026-143683: bpf: Fix slices behind the end of an XDP packet

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143683

Introduced by commit 66e3a13 ("bpf: Add bpf_dynptr_slice and
bpf_dynptr_slice_rdwr") in v6.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2fc7a1733992e28d4c89f57e2c237b85b236d83c]
stable/7.3: [1eaf3bad5655d959355fe240e760cfafc377c49b]

CVE-2026-143684: bpf: Fail loads from a network header that was not set

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143684

Introduced by commit 2e07fa9 ("[SK_BUFF]: Use offsets for
skb->{mac,network,transport}_header on 64bit architectures") in
v2.6.22-rc1.
Introduced by commit 0f5d82f ("net/filter: Permit reading NET in
load_bytes_relative when MAC not set") in v5.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st

Fixed status
mainline: [766907cdaeefb57faddc5d09a49bdd4ce20a6272]
stable/6.1: [32265910f17a6556f741a3cc63b6b8949adba813]
stable/6.12: [f3c23f9e5f8cfdc3dc586974c2befcf8cf24aa84]
stable/6.18: [d5937d9b4013a89d6fe72d6ed52e30462d900ee0]
stable/6.6: [0bf982d428a8b31555a46ba26ab82886c36fd416]
stable/7.3: [49eed2bea7b43616b5d2d444d2aa290656da1d60]

CVE-2026-143685: bpf: Clear the data that bpf_msg_push_data() adds

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143685

Introduced by commit 6fff607 ("bpf: sk_msg program helper
bpf_msg_push_data") in v4.20-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [401fce9f48b1d684b92dbc08389d7c20bd036280]
stable/6.1: [568e158461962522d2877cae5a02b03c52639a70]
stable/6.12: [00c4e7e53fbe3c341f5ca24c8f9b54d2bff0d30b]
stable/6.18: [f6e608fda90d013999aa27f23e45c2ee988db0b7]
stable/6.6: [66e95cf1b206eaa9260bf4067aa845cfcc79b56e]
stable/7.3: [0594eb59dea3dc99bab6d0a842a0a609431e500a]

CVE-2026-143686: bpf, arm64: Restore the shadow call stack pointer
after an exception

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143686

Introduced by commit 22fc0e8 ("bpf, arm64: support exceptions") in v6.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [918bea2c6b682405b20cde0f44e76b0161dde912]
stable/7.3: [6f98784fa15afa1479f07a6a86fdd687d0e2b5be]

CVE-2026-143687: bpf: Require CAP_PERFMON for the dump of all storages
of sockets

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143687

Introduced by commit 2c78ee8 ("bpf: Implement CAP_BPF") in v5.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f9e4fda5eb350f4a310eb266cad83d55c14b3e1c]
stable/7.3: [490fa98ce6bdb2ca85503eec2d2b5dee9ff88fda]

CVE-2026-143688: bpf: Require CAP_PERFMON to pass values of insn_array as memory

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143688

Introduced by commit 493d9e0 ("bpf, x86: add support for indirect
jumps") in v6.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5fec973f49daeb6f21993d9ea94f1231c975191b]
stable/7.3: [675c8c95ce0de6528ba9dbdf525956cbbcecc30b]

CVE-2026-143689: bpf: Require CAP_PERFMON to read pinned maps with
special fields

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143689

Introduced by commit b00628b ("bpf: Introduce bpf timers.") in v5.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [398557b30b9cd673a762d284c714b5c6b2769fbe]
stable/6.18: [b278a427a5423aee008a4f9d8316d9f2ef78541d]
stable/7.3: [d58a00b7f34eca48a9b7fbc986fb230a1aa9075f]

CVE-2026-143690: bpf: Zero bpf_list_head in copies of map values

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143690

Introduced by commit 3e81740 ("bpf: Centralize btf_field-specific
initialization logic") in v6.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8252c3517f95f02a8569480563a773e0462dce52]
stable/6.12: [5f1b55edebaebd5f67bc3f58045fc45e3cf21e97]
stable/6.18: [b7387bfafbfba7e43e81d845444a3bc85c2dfde5]
stable/6.6: [670b074e5a6c8c389d36ac3bda51bf70ae96ea6b]
stable/7.3: [3ac5186649c67c675e903ff50dde4314ab0a725b]

CVE-2026-143691: bpf: Require CAP_PERFMON for dumps of xlated insns

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143691

Introduced by commit 2c78ee8 ("bpf: Implement CAP_BPF") in v5.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b8aa487429d46a72881933c026a6ca2a8e72d6d2]
stable/6.1: [63e6053c1e5787f4036cd08bcba3e6b491b124a5]
stable/6.12: [74b8a6ec686780112dd85b3f8088a27328e9a08f]
stable/6.18: [c2e04d746e63833a2c6b45a1b2fef80d16a3b844]
stable/6.6: [d788f4201562e5bd86ea1634d3a06b0413081762]
stable/7.3: [d105cb4dbc7a3e68b3200d8fde638deeb697d2e2]

CVE-2026-143692: bpf: Limit reads of variables of the kernel

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143692

Introduced by commit eaa6bcb ("bpf: Introduce bpf_per_cpu_ptr()") in v5.10-rc1.
Introduced by commit 541c3ba ("bpf: Support BPF ksym variables in
kernel modules") in v5.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [419c69483a62c9b91654e9fa32e3782efea5dc7c]
stable/6.18: [cac3147586394379d596cd558d9ad5b923ebc2f3]
stable/7.3: [09b77547cceaa4a4d56edd4d0f53d62ee022eb86]

CVE-2026-143693: bpf: Give syscall programs without CAP_PERFMON the
base helpers only

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143693

Introduced by commit 79a7f8b ("bpf: Introduce bpf_sys_bpf() helper and
program type.") in v5.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2ff55b023f637d61a56a893b0a3eb534acfb2ffd]
stable/6.12: [2db121b19fc616a7a057b55b95d19ac4483d3e31]
stable/6.18: [9786080408e03f32a8e1296c01079655403ea1fa]
stable/7.3: [9d1d0f6d89daa43e26cc3da68108601258a2141a]

CVE-2026-143694: bpf: Fix reads past an enum in prints of BTF data

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143694

Introduced by commit 9eea984 ("bpf: fix BTF verification of enums") in v5.4-rc1.
Introduced by commit 6089fb3 ("bpf: Add btf enum64 support") in v6.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6c8d5a113c2341a9fc12a6550c0645d5cda0d56d]
stable/6.1: [d8fe49fe7a2f9af7ec1e18ff42ff3c6be5a5d547]
stable/6.12: [cc0720c269dde9ae64e957c646c81b50a9b6cf3f]
stable/6.18: [96602569ba26d841a3ec4d1d917521f20a23761d]
stable/6.6: [15cea999a6110a507ac1f7204dbb8ee8197db4b8]
stable/7.3: [1994d653fc4e9680d1f4f3600fd0dfdc799c8d69]

CVE-2026-143695: bpf: Refuse mmap() of a part of an arena

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143695

Introduced by commit b795379 ("bpf: Introduce range_tree data
structure and use it in bpf arena") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0cd1f2029b1b9fd7ceb52e3dfec181452cf20be0]
stable/6.18: [d084a20557995f39f233c4f3aa817aba0a89f514]
stable/7.3: [3ce70b4c03ed72306b4a87212fa1b394efaddc5e]

CVE-2026-143696: bpf: Refuse metadata maps of signed programs that can
be mapped writable

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143696

Introduced by commit b707068 ("bpf: Verify signed loader metadata at
load time") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c66c8adf3226e02b74a33728d1fa1e911c3f0d21]
stable/7.3: [295c04fb54d2dc63145e76eb3b9c0a7c7dc3c65e]

CVE-2026-143697: bpf: Check the attach type when a cgroup link gets
another program

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143697

Introduced by commit 0c991eb ("bpf: Implement bpf_prog replacement for
an active bpf_cgroup_link") in v5.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [a5e757f6cb34e1be0700359a02567722bcbbf6e3]
stable/6.18: [e7b3527430ee60f13d2dfc8b8d055da68ab950db]
stable/7.3: [85a497313badffbe306b0aa600e7b09b3aba46b3]

CVE-2026-143698: bpf: Fix NULL dereference in XDP redirect from async callbacks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143698

Introduced by commit 401cb7d ("net: Reference bpf_redirect_info via
task_struct on PREEMPT_RT.") in v6.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f28ed533106bc01aedba6ba47c0e1a1098c92092]
stable/6.12: [4a166538dea468c34fda34971ee297f372bf3bca]
stable/6.18: [670afa0fad621343861a9c09862ba67196d75c45]
stable/7.3: [b08c2e051f488f06d15bbc1fa79fb8dee0bb4fa3]

CVE-2026-143699: bpf: Do not trust the neighbour of tp_btf/neigh_create

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143699

Introduced by commit 838a10b ("bpf: Augment raw_tp arguments with
PTR_MAYBE_NULL") in v6.13-rc3.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [2c517088d2ef5f9b17fcb2e44a296e36c5a91843]
stable/6.18: [2261f8a7f8af5f00ad846f25f9e88d326b8f728b]
stable/7.3: [b9ed0b69ed847d948991e97e426a763f800fb9b4]

CVE-2026-143700: bpf: Check that a program and a struct_ops map are
for the same struct

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143700

Introduced by commit f6be98d ("bpf, net: switch to dynamic
registration") in v6.9-rc1.
Introduced by commit b5709f6 ("bpf: Support associating BPF program
with struct_ops") in v7.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [80184a7381c11eae0103f0c432e2adf6a5fd476f]
stable/7.3: [adb6ff0017bc4d89c124f373e70bb3e288c0f914]

CVE-2026-143701: bpf: Reserve cookie and ip in the trampoline for tail calls

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143701

Introduced by commit 9b99edc ("bpf: Add bpf_get_func_ip helper for
tracing programs") in v5.15-rc1.
Introduced by commit eeee423 ("bpf: support fsession for
bpf_session_cookie") in v7.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bf675c92165500367509fc126338ef3dea4611ed]
stable/7.3: [b5af6856e317ce94b3097125b374372a7c427203]

CVE-2026-143702: bpf: Compare what a hook tells next to its prototype
at tail calls

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143702

Introduced by commit 28ead3e ("bpf: Prevent tail call between progs
attached to different hooks") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [98ff9cff0b94050d0404e1c5bee717ab3423a2d4]
stable/7.3: [f68ee590c849cf18c03e69695d9cf41d60a08e60]

CVE-2026-143703: bpf: Check that an extension fits the hook of its target

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143703

Introduced by commit be8704f ("bpf: Introduce dynamic program
extensions") in v5.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f44d0e6a1d684167d4fc58d313077ba21ad6f301]
stable/7.3: [8b61c76664a0223a0e68d12585216dcbb419485b]

CVE-2026-143704: bpf: Do not allow bpf_d_path() by an id of another BTF

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143704

Introduced by commit 6e22ab9 ("bpf: Add d_path helper") in v5.10-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1139c7d8ffcd941d4860a75ef37eb1ffd15b4f87]
stable/6.1: [32769e1559e129eda83eba7fbfb07eef27808f9b]
stable/6.12: [bd010dca58f33b570386823804e561ca6faaf545]
stable/6.18: [65992e17ddcaffa70f29155dd8fafabacf98a760]
stable/6.6: [55c4157736d28d0ded56203adb79d63febd7763d]
stable/7.3: [b5dbfc77095682dae3e87de9894876d95adcba3b]

CVE-2026-143705: tcp: Don't clear saddr before ->put_port().

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143705

Introduced by commit 28044fc ("net: Add a bhash2 table hashed by port
and address") in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1ab3fb564f20b78615a6d88b8c90da292f29e227]
stable/6.1: [dd4a51fb8f22144d31336756212bc55578ed0082]
stable/6.12: [567294c852bf6e6aabf85dd7b66402d1b07acaec]
stable/6.18: [9b87509dc2cb4b005322a3ff591c58766b7451b4]
stable/6.6: [4c53d1b89644b20949b282bbcc684bf4f2e4c703]
stable/7.3: [697d4e6150de78bd0f3a56bbc55f19296a57a3d3]

CVE-2026-143706: ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143706

Introduced by commit 1767bb2 ("ipv6: mcast: Don't hold RTNL for
IPV6_ADD_MEMBERSHIP and MCAST_JOIN_GROUP.") in v6.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [58f419bfa4c3a6797246a7c4e53a535ee34372ae]
stable/6.12: [10b97ea052ec95d27f3f33067f68f792942235e3]
stable/6.18: [635478d4b4a1a712960fa114ec92e27c49d26fa0]
stable/6.6: [22d4aa2b850efb66e1854adf547e55d926d5fa1e]
stable/7.3: [e66fa4789b25d5a81670b6c02d3402b1cf653a50]

CVE-2026-143707: net: dsa: felix: fix NULL pointer dereference in
felix_port_enable()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143707

Introduced by commit eca7010 ("net: dsa: felix: add support for
changing DSA master") in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [469b61e4be88bc671dabe802e11f706b1ea7aa15]
stable/6.12: [eb82455d4e9fd565e3c5fd6ca4ca03c116ed9b5b]
stable/6.18: [7ed4b0ae0b2345a1bcbadcd806c685ef586a4a39]
stable/7.3: [bef8a579cfb341477b2eb594033cf91f4367fe1c]

CVE-2026-143708: ipv6: Honor suppress_prefixlength in fib6_lookup()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143708

Introduced by commit 1c32b24 ("netfilter: nft_fib_ipv6: switch to
fib6_lookup") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [94df5595e31bf4502fe5195748ca55164ac763f0]
stable/7.3: [d2ce7f0b08d3af55513312f7ad238bab81918ee8]

CVE-2026-143709: bpf: Save irq flags on the stack when freeing a list
head or rb root

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143709

Introduced by commit d2dcc67 ("bpf: Migrate bpf_rbtree_add and
bpf_list_push_{front,back} to possibly fail") in v6.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81c6c8c608b6075846d3bd5b6f57958300a56eda]
stable/6.12: [f1c11cf5954c0d753f78df65c1dfa57d79ee7e01]
stable/6.18: [1e550044a79421fc73733aa1f8fffba05cf6beec]
stable/7.3: [2654124951e8acf54f131e4da5a0939f80ea3075]

CVE-2026-143710: bpf: net_sched: Defer bpf_kfree_skb() to irq_work with irqs off

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143710

Introduced by commit 870c285 ("bpf: net_sched: Add basic bpf qdisc
kfuncs") in v6.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [73f17a98ea707b505b75c45f1ad7535f8d060195]
stable/6.18: [f70ff46b59175715df29ab3de311c78250263d76]
stable/7.3: [b6aafd8fde5eefe5da2b46cb8411301c9ae8cb18]

CVE-2026-143711: tun: bound the NAPI receive queue

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143711

Introduced by commit 9431709 ("tun: enable NAPI for TUN/TAP driver")
in v4.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cc7fe6e741730fef549e484379281736d32746f0]
stable/6.12: [b473f0155374409b18ab730960796471c0f56180]
stable/6.18: [b6d8d8120932d53ea828fd40b86a67e16f2b136e]
stable/7.3: [78f7ea24bc0ecc0c94508e74237b68f68ce7af64]

CVE-2026-143712: net: systemport: restart DIM from the default profile on start

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143712

Introduced by commit b6e0e87 ("net: systemport: Implement adaptive
interrupt coalescing") in v4.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8e428e263fa4fd3a752db8d9e1e584307f446aae]
stable/6.1: [3951cade6faac886afe41f9f57f906caeb91f7b7]
stable/6.12: [8197b3e3d51bc04d0d359bc8a5105ca0d548f206]
stable/6.18: [e478fd03c987974cdbdee67730e66ae3745f2af0]
stable/6.6: [4edcbf74b9350c3a205e41f0df3d777a3133bbb8]
stable/7.3: [64eeb829b6c4778eb49f7f3ff8522ab4348384e5]

CVE-2026-143713: net: bcmasp: avoid refcount drain on probe

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143713

Introduced by commit 490cb41 ("net: bcmasp: Add support for ASP2.0
Ethernet controller") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [846a6d0982be30aaba5268aac14a0c557d70cc23]
stable/6.12: [8c5b1b2e91adbb90250054cbbd59712c6f1a6ff2]
stable/6.18: [c5f7b819431090b0e012e8abac75feabb9037c04]
stable/7.3: [082d5aa74c5a82e4c75f3fc8fd12c8d1364a94dd]

CVE-2026-143714: net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143714

Introduced by commit ed3af5f ("net: dsa: b53: Add support for port
mirroring") in v4.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [000d468855945953c491810f97fb0bd4166b0b07]
stable/6.1: [10f4d9a8842801b841a5ac0bce652fca5a5f22b8]
stable/6.12: [6f7a46d6149335a18b19c2578c1b7696dda7504a]
stable/6.18: [f0c231b2464e91a1782faf8f1a4d0222489e8eaa]
stable/6.6: [89f250b521bacb73ac654fed634e41b916bd67dc]
stable/7.3: [babc6b5d37a55cb7c07341369d0b43fa4ed4559c]

CVE-2026-143715: net: dsa: b53: clear stale state when creating an ARL entry

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143715

Introduced by commit 5d65b64 ("net: dsa: b53: Add support for MDB") in v5.5-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c6f0992ff6c2c138ffb1b64f406a66d42615770b]
stable/6.18: [1d5cd090059e6c5de1127f00f557603aa08eead7]
stable/7.3: [5e02d49c3fbd5f40196bfeabe0e821fa7afc0765]

CVE-2026-143716: x86/efi: Disregard the INITRD and MEMATTR config
tables after kexec

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143716

Introduced by commit f4dc7ff ("efi: libstub: unify initrd loading
between architectures") in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6863183e8b65e833f8140e20d526282a725e040e]
stable/6.18: [0489bacb05eaa7316b8d230e2b7bb477a411f497]
stable/7.3: [193177868f4784b1cba38cd242ebbc17f530bff5]

CVE-2026-143717: net: sock_reuseport: Check program type on the migration path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143717

Introduced by commit d5e4dda ("bpf: Support socket migration by
eBPF.") in v5.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cbaaeff649b7aa09170cb31db001e5468c2726c0]
stable/6.1: [68265f0c85277092ced0e1d65590f462a16fcedf]
stable/6.12: [58fd7ee1f5663bec1c0af84c1013761861880e74]
stable/6.18: [e76edf82dcbc2e243533c49fb232438bd13647a8]
stable/6.6: [22107a5f717aa02e424e82bde060d6545045cf0b]
stable/7.3: [565c365a7aa88f3a92042c3e8d03b0fd91aa0007]

CVE-2026-143718: bpf: Let the bpf_fastcall boundary cover the longest pattern

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143718

Introduced by commit 5b5f51b ("bpf: no_caller_saved_registers
attribute for helper calls") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [95d366cb57752fb8821488676f607ebd0050fa9e]
stable/6.12: [eed58a506a1c7390d8073166d84943339cdcc10f]
stable/6.18: [43790e429388a70f16a5b552562f3be37a62b21b]
stable/7.3: [1885197a1d1aead3fa71e2c1df3cd46cbe33c41e]

CVE-2026-143719: btrfs: abort transaction on failure to update inode
after hole punching

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143719

Introduced by commit 2aaa665 ("Btrfs: add hole punching") in v3.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6cd72166183bfc290fd853470232020c4b807aa2]
stable/6.12: [b0830e9695e4f4567953ee3247cf9c631a408692]
stable/6.18: [a3217b6b74bedcc5d3f319fdbc3b3bb332fc0d63]
stable/6.6: [5a45810bf6ea3d63eb393e997fb3f890724836e6]
stable/7.3: [591bf0b3cb8dfa8f709b50c448cb90ef26837a91]

CVE-2026-143720: btrfs: fix double release of space when cloning
compressed inline extent

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143720

Introduced by commit 05a5a76 ("Btrfs: implement full reflink support
for inline extents") in v5.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ee020b5f0eb81a86533a16dcaafcee2b97a0f74d]
stable/6.18: [ecfc41bdf0df835dfbfd7bdcfe57df659bf5a046]
stable/7.3: [305c3152318658294447802cab5589a676c9ada1]

CVE-2026-143721: btrfs: zstd: fix UAF due to race between putting
workspace and reclaim

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143721

Introduced by commit 3f93aef ("btrfs: add zstd compression level
support") in v5.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2d8b3d9b210a388129e41757372d70c66ae20a5b]
stable/6.18: [b30980efa96d94fbca2d906749e6ec0300afa49d]
stable/7.3: [44aa26a1bef2a7f9e559bf16c3ab5ec654fec0c8]

CVE-2026-143722: btrfs: fix race between concurrent sync direct IO writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143722

Introduced by commit 939b656 ("btrfs: fix corruption after buffer
fault in during direct IO append write") in v6.11-rc2.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt stable/6.1 stable/6.6

Fixed status
mainline: [ad4bb983915d8588dc9dd3aeb60cf58aff574e3b]
stable/6.12: [e3b19758a2d7d3583d4499e6ae810993772c1dfb]
stable/6.18: [1feda6ca80ce11e37dd0bb4c977c5cf220ce1ce1]
stable/7.3: [397c4d9d026803485f2250c3e8e1ce718114df65]

CVE-2026-143723: btrfs: remove devid kobject when deleting a missing device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143723

Introduced by commit 668e48a ("btrfs: sysfs, add devid/dev_state
kobject and device attributes") in v5.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9383a7fdcb27142d97e65fc76f28475018980b35]
stable/6.12: [d8ae4e95c5f40a0a989fb7f3bf4030fb7a5c53df]
stable/6.18: [4cdf5d4b5c1267ec42c258338e3fc544e93ae7b5]
stable/7.3: [e17b70f44e01810e39ed3fe759a45bfd2da4599b]

CVE-2026-143724: ASoC: fsl_asrc_m2m: allow only one task at a time per stream

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143724

Introduced by commit 24a0171 ("ASoC: fsl_asrc_m2m: Add memory to
memory function") in v6.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f0277994dbd09cc45d600c2f86cbfde9c17c6fcf]
stable/6.18: [f7f82fa586a96085ef09e21e29953af4187171ac]
stable/7.3: [8cc9483dba79589e618735281afd3fcd1d552b63]

CVE-2026-143725: ASoC: fsl_easrc: fix context ownership on repeated hw_params

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143725

Introduced by commit 955ac62 ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI
drivers") in v5.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f50dfefe6d4dd8cf5e826353de21228b9f073e68]
stable/6.1: [e8b3bab439cf07c1ef69b2d253f09afe6f0c06e9]
stable/6.12: [f1d951e88699825a4ed490484c00979641cb2f10]
stable/6.18: [fb6030d008033437e55fe442b5ea359a817a18cb]
stable/6.6: [a8da2b929a209bd9cd25bbc308b09c5450e714e4]
stable/7.3: [0a42f3fcfc8f1051739c2c4f88cd9b026946e182]

CVE-2026-143726: ASoC: fsl_asrc: fix pair ownership on repeated or
failed hw_params

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143726

Introduced by commit 3117bb3 ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI
and platform drivers") in v3.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fbeac9352de6584bd5eb7c23d2f224339772c992]
stable/6.1: [294c7ef97b2633a198a9aec15a7d2669a2748d70]
stable/6.12: [7aa52274138ecca6c9bc5ada97b6239dd7f5f2ca]
stable/6.18: [bafd7f07f398dda0ab4ae2ab8d265cabf0b9cc25]
stable/6.6: [d2f41139f27cfdee726b368d57c38107f6db0611]
stable/7.3: [0d1491d2b85330435623ad14be83d2d2f8c5662b]

CVE-2026-143727: ASoC: fsl_asrc_m2m: fix out-of-bounds write when
draining the output FIFO

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143727

Introduced by commit 24a0171 ("ASoC: fsl_asrc_m2m: Add memory to
memory function") in v6.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6b3f779dcac4ea16e232019b68650395ad55f5a2]
stable/6.18: [7d48c7f9455d9132ea8032f632cd8994982bb6ef]
stable/7.3: [81dc34a2b0fd2b56b16af05493908ad7ff872781]

CVE-2026-143728: btrfs: fix a race between reflink and compressed writes

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143728

Introduced by commit 1d2fbb7 ("btrfs: allow compression even if the
range is not page aligned") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3b112e8542862db4a92978385e0b9d3fb8064e7a]
stable/7.3: [b4d85de01c693db484a94407dbbb27df9b6ce4c1]

CVE-2026-143729: btrfs: wait for a grace period before freeing a new device

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143729

Introduced by commit 1f78160 ("Btrfs: using rcu lock in the reader
side of devices list") in v3.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [38c94b99f8743a5b9aab864a12ecf9a06d36aeb4]
stable/6.1: [369337be7fcd22ac896ee807081c75033884c8e4]
stable/6.12: [7b1219d81dc4f37e2c61ebc5e9b9cd169a6f5ac5]
stable/6.18: [178d7afd1a9d366eb1fb3df38fb684e9c7839a78]
stable/6.6: [524417ed73424bf963cb90950cdfdf19519a4f50]
stable/7.3: [4d85c99cbc8f15a8499eab745b31477bb728d50d]

CVE-2026-143730: btrfs: send: fix invalid access to inline extents in
clone_range()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143730

Introduced by commit 040ee61 ("Btrfs: send, improve clone range") in v5.2-rc1.
Introduced by commit d906d49 ("Btrfs: send, fix file corruption due to
incorrect cloning operations") in v4.4-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [beed53bd3cb5f0b0a0aad453aa6f0b49060ff2dc]
stable/6.1: [a38eb4622b25c263d6b2a571f94ec9fcdc416dbc]
stable/6.12: [ee0b0f99dd980087f698b0d4bfcdf4e340f404f4]
stable/6.18: [fa3cac265db9ffa49a8a0ed98bb73a537a0cfd79]
stable/6.6: [47c3f206020e7d39fb62de136ed7917f28220c32]
stable/7.3: [0d8ee20072fd0cf2241107d61d09b01968eb921b]

CVE-2026-143731: tun: flush uc and mc addresses in TUNSETLINK

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143731

Introduced by commit cca8ea3 ("net: tun: set tun->dev->addr_len during
TUNSETLINK processing") in v5.12-rc7.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/4.4 cip/4.4-rt cip/4.4-st
cip/5.10 cip/5.10-rt

Fixed status
mainline: [5677cf0e039b3cabf79d5aa10facbdb54aea93c6]
stable/6.1: [1c1ff4b6148bad0c4fc4e44d78f7d3f11b5a2a05]
stable/6.12: [591c91ba753240cbc669beec6bd00d561c2a8b2e]
stable/6.18: [d4620cc4780a94e00420c88db852ff38a8a52a92]
stable/6.6: [af0d3ce314a3e2069f10236ad3f524d14b6c3f08]
stable/7.3: [5084b9044bcf0f97091757a2d08ae01c6dcf8812]

CVE-2026-143732: s390/cert_store: Only allow the kernel to create
cert_store_key keys

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143732

Introduced by commit 8cf57d7 ("s390: add support for user-defined
certificates") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [23a04cb4f2bdbfc87fc4e1c15450e7f8cfc9842a]
stable/6.12: [55122892afe0263ae4bc488cd1a704fac3433716]
stable/6.18: [036f7b9d25443e93590cf072674004be5fbd2c92]
stable/6.6: [0495640d7ffd924c8e63cb6b9315346af5339076]
stable/7.3: [a099957389549f6594ec221eb6a50a76b5aaf696]

CVE-2026-143733: s390/cert_store: Allocate keyring with link restriction

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143733

Introduced by commit 8cf57d7 ("s390: add support for user-defined
certificates") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [602af7b1c19309330a36ffe787336cb95e040ab1]
stable/6.12: [0de51f8d1a31467bada2c09e05fbef0bbbfdc72d]
stable/6.18: [01fd08f02a1ea75e70ca46c783aa3e9ddd2636a8]
stable/7.3: [045edec272606ddde9d96dec47bc04c74656aa30]

CVE-2026-143734: tun: complete the zerocopy buffer of packets consumed by XDP

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143734

Introduced by commit 761876c ("tap: XDP support") in v4.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3896ae4adf5ffc11ffd0f7f42c3923e8dc195e75]
stable/6.12: [6fc81e879a013af1fd9582ac6a57e6cd0be10fb2]
stable/6.18: [dbcf1412edfe3dec46f11fbea3a92558f18c0416]
stable/7.3: [e82dd6bd9250beb5fe8454720722997a0cddec13]

CVE-2026-143735: ttm/pool: Don't leak LRU list on shutdown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143735

Introduced by commit 444e2a1 ("ttm/pool: port to list_lru. (v2)") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ffdc8f8361387a1b11553e5c95cd589c67a51f2]
stable/7.3: [ee5f9ff00f711db73f0167b5fb8b0e9403bfac3c]

CVE-2026-143736: net: do not run out of frags in alloc_skb_with_frags()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143736

Introduced by commit 09c2c90 ("net: allow alloc_skb_with_frags() to
allocate bigger packets") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5924465bb4e986eae6809c899ddaf38d3897f55d]
stable/6.12: [56b72592d9a34d3d6e4fd7c7bddbe3de18c27921]
stable/6.18: [7330b8df32e1447147b8743bcec20790f8083c8e]
stable/6.6: [956b26fda7814fd5268576fdde476f4de13d94a6]
stable/7.3: [d9781566753615a51e42972d91cff8feef1c5a5a]

CVE-2026-143737: net: qrtr: ns: keep notifying local servers after a failed send

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143737

Introduced by commit 0c2204a ("net: qrtr: Migrate nameservice to
kernel from userspace") in v5.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d5b89d55a322b632e2b465b392a4c1d9d338db9c]
stable/6.1: [e6aa15a26111fd81d07e665e6bdbdac3a8a9ea39]
stable/6.12: [0619b8c6bb5fca0c43b0718f42e6f56aff8660d3]
stable/6.18: [619f12cdbabc569128fbcd7a42c5ad6ffeb9d1a3]
stable/6.6: [cb92c7b7fac3394ef7106339d1949912e54758c8]
stable/7.3: [2e9231bd772fdf78d50b10261d6eb6fbdb1918e3]

CVE-2026-143738: scsi: ufs-mediatek: Use devm_regulator_get() for the
va09 regulator

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143738

Introduced by commit cf137b3 ("scsi: ufs-mediatek: Support VA09
regulator operations") in v5.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [def1745a6a8bc44b39e8670c737c27fd38b3595c]
stable/7.3: [69127b93bbd5f835892c8709c6863a3f0af0d7d4]

CVE-2026-143739: eth: fbnic: skip freed Tx rings in fbnic_get_ts_stats()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143739

Introduced by commit 96f358f ("eth: fbnic: add ethtool timestamping
statistics") in v6.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [729f807b58f6ed646b81cf7fd7939b2271daa33f]
stable/6.18: [f4bdc09c7aadf6420fb26c6d7e471b55d59b4738]
stable/7.3: [ea450c46164160a5d68ed024fac05cdcb6a9a3af]

CVE-2026-143740: eth: fbnic: wait on the correct queues in fbnic_queue_stop()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143740

Introduced by commit da43127 ("eth: fbnic: support queue ops /
zero-copy Rx") in v6.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7bc16d84facd37b44ff508d4970bac6636329eb9]
stable/7.3: [d0c7adb9c9e66f1c50df690ea16b9e2f4f4a8cf4]

CVE-2026-143741: net/mlx5: DR, Fix out-of-bounds write when sync to HW fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143741

Introduced by commit 4519fc4 ("net/mlx5: DR, Keep track of hot ICM
chunks in an array instead of list") in v6.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0e56ff4441eea333bfbfeff86ef39038f6e8c378]
stable/6.12: [9a4e7d30ecfca8ae88b4062be68013ad7bdbbeae]
stable/6.18: [d45d96f91cfec6cf60baaa855f3b70c522a24a2b]
stable/6.6: [ded75446814faf71094423d3d7c62ce13cdad2fc]
stable/7.3: [181579d9b29ceb4e1b79bc3511b1970ffa3b9d22]

CVE-2026-143742: net/mlx5: HWS, Handle NULL in vport destination action creation

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143742

Introduced by commit 8e2e08a ("net/mlx5: fs, add support for dest
vport HWS action") in v6.14-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c0ec15a586556c11583d8e336c3963c231c379c3]
stable/6.18: [65a910172e0c267d91ec7a6de9fbfc75d58d7ee5]
stable/7.3: [373eb2e4ad67f34cd974b6b2659b0def241623ac]

CVE-2026-143743: net: clear skb->mac_len in skb_unset_mac_header()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143743

Introduced by commit 664d6f8 ("seg6: add support for the SRv6 End.DT4
behavior") in v5.11-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7a505bb0168a132c2a3ab4efff4c6d6474ca3aa1]
stable/6.12: [18b09ab6fc22c63fee8836768062a6621e522eeb]
stable/6.18: [20562e9947ec7521b5ed76d4cb3271c6faed7394]
stable/7.3: [4007f8292918eeb1e909437903746102167136d5]

CVE-2026-143744: net/mlx5e: Release FIB event work flows before dropping RTNL

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143744

Introduced by commit 8914add ("net/mlx5e: Handle FIB events to update
tunnel endpoint device") in v5.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bfccb4e44e4725270ccef366078d7b6063920ff3]
stable/6.1: [e4a07c2da82e0a051d76f7c909d5baa2db31da76]
stable/6.12: [14f5c73a90ea560f33e5371066c1ce685d9c60ab]
stable/6.18: [0bcd58878ddeccdb58afca8ee83ff6264c879189]
stable/6.6: [cded972e7264a28fe85043ee9f1700639eeb4df2]
stable/7.3: [d24ba3abc9c0aef6e9c4225b3ba743b284621403]

CVE-2026-143745: af_packet: avoid waiting for TPACKET_V3 copies at retirement

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143745

Introduced by commit 632ca50 ("af_packet: TPACKET_V3: replace
busy-wait loop") in v5.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d7f2d9b6c7d0ff0af7d19d889810d35dfe07da90]
stable/6.18: [1aee0b2ea56873dae091aea39cc8bc78821ec64c]
stable/7.3: [98f9cc31ce4224ef7b3e9cbfb703456d75274ca8]

CVE-2026-143746: ALSA: pcm: Fix potential ABBA deadlock at
snd_pcm_action_nonatomic()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143746

Introduced by commit 3c3201f ("ALSA: pcm: Fix races among concurrent
prepare and hw_params/hw_free calls") in v5.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/4.19 cip/4.19-rt cip/4.19-st cip/5.10 cip/5.10-rt

Fixed status
mainline: [bedefcbb8a0827e2758d6fc4a0601756eba7c248]
stable/6.1: [f41af1a5f6a98fe06e05580d4e7e4bef63730a03]
stable/6.12: [3d68a8fa138f8899c859d6677c6a9384f2b15f24]
stable/6.18: [d1b2479a239fc00ac23e7cef26fd6fc6d2efc77b]
stable/6.6: [f8f9bba14f0ccbf8638b7f773b33205941b071eb]
stable/7.3: [63a09baf3c68844f78a17712e60f873182aacefa]

CVE-2026-143747: HID: sensor: custom: Serialize misc device reads

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143747

Introduced by commit 4a7de05 ("HID: sensor: Custom and Generic sensor
support") in v4.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fecb7895fbb1b7891e81a033f0dd1f5f7876dc07]
stable/6.1: [d8e6d4360f48c56ca2a50b998945e9b792b40da5]
stable/6.12: [29442929fdb284d9962510a38ef249c2f7ee9bd5]
stable/6.18: [969e3999c428fc4a628f0fb8e4a779a2409dff17]
stable/6.6: [9a329b0d81f77e4e0037e3b52e24d5bdafd5d1c5]
stable/7.3: [5b28cd6c5218cc4fef00a74c2e144343be5b7e5c]

CVE-2026-143748: HID: sensor: custom: Fix state lifetime during removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143748

Introduced by commit 4a7de05 ("HID: sensor: Custom and Generic sensor
support") in v4.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ac6c19392c7996ac8135dba6907c391a4be5beaf]
stable/6.1: [61a09bb397ff87eccd74bb5c7e2288e28ee4de6a]
stable/6.12: [3abd41828fb29d8646a2a2df3a072fe02ffe64af]
stable/6.18: [c821952dc810d88989bb4c92b1bb94b397eb38fd]
stable/6.6: [79399a654b9e2bfa8c2f526a4f3bc46565fcdf56]
stable/7.3: [6bc583ef1b9f387a190d157607e99639d5f821c4]

CVE-2026-143749: usb: gadget: f_hid: fix get_req leak when
usb_gstrings_attach() fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143749

Introduced by commit a139c98 ("USB: gadget: f_hid: Add GET_REPORT via
userspace IOCTL") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f11175ece1250557ec595ea7a2854f0391cab53d]
stable/6.12: [efbe2e91d22f5f077d602098bdccaed0fbc69f29]
stable/6.18: [fb0d8ea789940c781dc8e166b1d85d64e9c9426a]
stable/7.3: [4c0c5ca695d33208913a4a24464d36c2c48b864b]

CVE-2026-143750: usb: gadget: f_hid: fix report_list entries leak

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143750

Introduced by commit a139c98 ("USB: gadget: f_hid: Add GET_REPORT via
userspace IOCTL") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [19e8981057fb5947697f99a3c6a3f6ff4a2d85a1]
stable/6.12: [7058b27f1e4896deeb06596e28389199e369c0b1]
stable/6.18: [0e15e8430a91587046bd4cbb834140572692c456]
stable/7.3: [c4d52b75560ce300bf70a45f3363590b37eecf59]

CVE-2026-143751: dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143751

Introduced by commit 87244fe ("dmaengine: rcar-dmac: Add Renesas R-Car
Gen2 DMA Controller (DMAC) driver") in v4.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0ca154b10168d8874b871edf5510640c51b326c3]
stable/6.1: [bb2227c0ece04eef6840a4c6ef5761c259a8240f]
stable/6.12: [22631c0d3b18fe4f3b101aabdff58c20e0cfb19b]
stable/6.18: [833059d6884d5f728df5592ec522d8a847703c31]
stable/6.6: [3c00070067b044d52b0cf99ac2c99615cfe0d499]
stable/7.3: [642469abef3a264511d69ea005daf32feb0baf12]

CVE-2026-143752: tcp: initialize ir_rmt_addr and ir_loc_addr in
cookie_v6_check()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143752

Introduced by commit a3a128f ("inet: consolidate
inet_csk_clone_lock()") in v6.15-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [7411fb1929075884648e9db0b9ec7e424c095185]
stable/6.18: [e9eb0dc43bfef81bea9ac2c89f09547145d2df32]
stable/7.3: [36cee16fbb9f608b11d3e1d1f57b5181588d227f]

CVE-2026-143753: net/mlx5e: SHAMPO: Do not merge packets with
different kTLS RX state

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143753

Introduced by commit 92552d3 ("net/mlx5e: HW_GRO cqe handler
implementation") in v5.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e421df3c838692c0c3503768ec3c9183f6df77aa]
stable/6.18: [ab1db28c775bfbc3817a3230ef439cb9d658a694]
stable/7.3: [d84d791f29570b04d858493e8f425405506038b7]

CVE-2026-143754: net: bcm4908_enet: order the TX ring index accesses

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143754

Introduced by commit 12bb508 ("net: broadcom: bcm4908_enet: support TX
interrupt") in v5.13-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ebe31472ad0a08e19a31a6647b99c6b51f90026c]
stable/6.1: [a99f2a510387c5b761330eba33bab0d415d02d0b]
stable/6.12: [8d3e24a0dda4e3469eed7db4c31deae0276eedba]
stable/6.18: [0cc52e5ddb0ef728526fb474946cca65e37611f9]
stable/6.6: [be7676f0afe95da317af229f83ad3de5ba6d679f]
stable/7.3: [c13f71581a0b6125a53598a2b103d3ba22938487]

CVE-2026-143755: net: bcm4908_enet: publish the buffer address before OWN

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143755

Introduced by commit 4feffea ("net: broadcom: bcm4908enet: add BCM4908
controller driver") in v5.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4d47e6c2f3ceb638d4ea5c21e304b20f526255bd]
stable/6.1: [9d17158118891921416ca3b7e53d7f04cd12ed36]
stable/6.12: [42c1b3464145b5addb796a7bd73e8e4c936e1438]
stable/6.18: [f52e118b6b94c8e13c6f2b446571eb3e36a3c10a]
stable/6.6: [e196bf4a580e4073721d4a4e7e46d43384646332]
stable/7.3: [3f554c50c6d635966c9ddbe02d1993d5699e9cfc]

CVE-2026-143756: net: bcm4908_enet: release the TX ring on stop

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143756

Introduced by commit 4feffea ("net: broadcom: bcm4908enet: add BCM4908
controller driver") in v5.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e2785f0ff0a210158933221e86ea5bd066992870]
stable/6.1: [ad77278379c944f0b11423e81a3cf7527b6fdbea]
stable/6.12: [1c167aff2f180e2e14235ff311f31502d5eda3e2]
stable/6.18: [9c1781380c493b2f88849b49b85f4a5b26d288bb]
stable/6.6: [e6efb3e4b2f17a5c0a770dd87a1b3bc29959c4c2]
stable/7.3: [249e331927912344aa6d7a7637be1109e453204a]

CVE-2026-143757: net: bcm4908_enet: fix the TX ring wrap

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143757

Introduced by commit 4feffea ("net: broadcom: bcm4908enet: add BCM4908
controller driver") in v5.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4f8b1a7cf7548ebefae959486c3acc33799d1116]
stable/6.1: [f335e5c937ea18a3e338094402800c51223cc928]
stable/6.12: [77cb56083cabc36de9bb95d7f90695b1784f77cb]
stable/6.18: [3fa7056ce19efcd9a1b73d7bb529c1b0843cfd7f]
stable/6.6: [54b83e34b4b56466bcadb609d76fa9f1e50162ac]
stable/7.3: [f698fb18903947a2927de829bc5c6397d99261a2]

CVE-2026-143758: cxgb4: allocate the full ethtool filter location array

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143758

Introduced by commit d915c29 ("cxgb4: add skeleton for ethtool n-tuple
filters") in v5.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ad2c7240a3981fd5f0142b61ca913b02ab476ede]
stable/6.1: [d38e9354d3c0f9c383d71223ddcac4d442528ee7]
stable/6.12: [19f305231d38ce1c67feb9e94e450a6b6ccb6c68]
stable/6.18: [b5e790ffca88982f57be247161653f32052e7647]
stable/6.6: [b17256e344e101cf805b2b5182118d15b6517a0f]
stable/7.3: [7c5da4679ea6ff4bcb8913301f8d914622132ae6]

CVE-2026-143759: xsk: reject TX checksum requests that overflow skb->csum_start

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143759

Introduced by commit 48eb03d ("xsk: Add TX timestamp and TX checksum
offload support") in v6.8-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4fdfed6d0990c82ce3c268814ba1b2c6ad0ce49d]
stable/6.18: [0ecc50fd9c69f22f2a7cf18ad860e173cfe1e3d7]
stable/7.3: [c2fdf0a4f865e31c732dec197ae6450f0ae0edf2]

CVE-2026-143760: HID: sensor-hub: Synchronize callback removal with raw events

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143760

Introduced by commit 401ca24 ("HID: sensors: introduce sensor
framework") in v3.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [abe10ad9c5fd868553b1262df403d5aaea3eff64]
stable/6.1: [7a967b22839978ac5ee9b8e46ac22f1803714052]
stable/6.12: [24b2ec2a4f839e513919b55c3d2a6870b1b644ca]
stable/6.18: [7280333233ee5fbac77de988bd23a6003186bba6]
stable/6.6: [85b0387437e1af5d614de993ae6ee863f98b9a05]
stable/7.3: [a26dccc642b6f527e57e3bb01260d1d9d35bb10d]

CVE-2026-143761: HID: magicmouse: disable the multitouch work on removal

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143761

Introduced by commit 4253fe2 ("HID: magicmouse: re-enable multitouch
after reset-resume") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18 stable/6.6

Fixed status
mainline: [348597b22005a8f20d267cdcc503a41dcc658acf]
stable/6.12: [270bb8c3f413ef1aee3cee268583569a6d59491f]
stable/6.18: [fb69065c3ad3699cded500f51b1d60954107aca9]
stable/7.3: [20267b6492234ce3557a0bc4db6b25d3cc888b23]

CVE-2026-143762: HID: corsair: use disable_work_sync() to tear down
the LED workers

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143762

Introduced by commit eb51c9f ("HID: corsair: cancel worker before
unregistering LED to fix use-after-free") in v7.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cc8d022e8679e34b4892fa6c0a3fa2db917a6283]
stable/7.3: [3fed86e396f32a6b9b195e865b757ccfaceee862]

CVE-2026-143763: Bluetooth: hci_sync: Fix remaining advertising instance UAFs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143763

Introduced by commit cba6b75 ("Bluetooth: hci_sync: Make use of
hci_cmd_sync_queue set 2") in v5.17-rc1.
Introduced by commit eca0ae4 ("Bluetooth: Add initial implementation
of BIS connections") in v6.0-rc1.
Introduced by commit c249ea9 ("Bluetooth: Move Adv Instance timer to
hci_sync") in v6.1-rc1.
Introduced by commit b338d91 ("Bluetooth: Implement support for Mesh")
in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d7e77168da348d8ac0fdb3b3aa7ce1ccc83208a7]
stable/7.3: [0510125ce9b7828dabbf4dc5b1c84281cf8d99df]

CVE-2026-143764: Bluetooth: MSFT: Free the response of the monitor commands

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143764

Introduced by commit b747a83 ("Bluetooth: hci_sync: Refactor add Adv
Monitor") in v6.0-rc1.
Introduced by commit 7cf5c29 ("Bluetooth: hci_sync: Refactor remove
Adv Monitor") in v6.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [775eca0c3df2f0272f21ebc8c812ad010fd47243]
stable/6.1: [f0350e837d96b98e2a51f2e524d82ae645788b51]
stable/6.12: [208a40f2260370f9f96fd5ec1a5ce7f9a7dc5c3f]
stable/6.18: [b0ac33670e5311460b911d2256ac2a52bf3de1f0]
stable/6.6: [fed007aab019134b8b934a20b739e38440b5bc13]
stable/7.3: [3479d901d27bd7b904f243880f625f3a224001ee]

CVE-2026-143765: Bluetooth: hci_core: Hold hdev->lock when removing
advertisement monitors

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143765

Introduced by commit 7cf5c29 ("Bluetooth: hci_sync: Refactor remove
Adv Monitor") in v6.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7f08b6ef44fa17f1a5ad3926663ddb5abe6ff68a]
stable/6.1: [bdedb8cd973f156cbd662c183ad53fe871083b60]
stable/6.12: [92f8fc4250779d531c96abd37f9313156cb601d3]
stable/6.18: [cd2804cab146600a9e62b9b2c864a44a16962fd1]
stable/6.6: [a2bb892b246afc0b3c4912efca721033fcd7e214]
stable/7.3: [b10c6de3c663849e1c88ca555fdee4cc622b1c22]

CVE-2026-143766: Bluetooth: hci_debugfs: Fix racy toggling of debugfs
controlled flags

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143766

Introduced by commit 4b4148e ("Bluetooth: Add support for setting DUT
mode") in v3.13-rc1.
Introduced by commit b55d1ab ("Bluetooth: Expose quirks through
debugfs") in v4.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b49abf5f92ea0e03ebc0fe41ce4af87b094fe9b5]
stable/6.18: [1f55ba4a5811ab154ba4460bf615b4f0a4280dc5]
stable/7.3: [c7eb853dcbea30b52c3db7c60dc8f15fcd0cf4c5]

CVE-2026-143767: Bluetooth: MSFT: Protect the event prefix with hdev->lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143767

Introduced by commit 5031ffc ("Bluetooth: Keep MSFT ext info
throughout a hci_dev's life cycle") in v5.16-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0434cd10518c1b58ca3f5366341f0b1c469afbca]
stable/6.1: [7a44402fdef0098c3d908d4a4c8f2e86a2a3f464]
stable/6.12: [7531c36080c017b3b1f78e4e9c3825f9afac70e5]
stable/6.18: [330625b2be69055e44c92166571eaae39573781f]
stable/6.6: [a56546fd4706cfb65341af75d49a72e433c7d42a]
stable/7.3: [c8e7ac952f2b2d92e71412b26c4e84a250cfcade]

CVE-2026-143768: Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143768

Introduced by commit 302a1f6 ("Bluetooth: MGMT: Fix possible UAFs") in v6.17.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12 stable/6.6

Fixed status
mainline: [7c8dcf322b0d978c80001632c1206d5fe1ee9ba7]
stable/6.12: [1c3edca0f860b00c22cc030fee6a88926f76fbb8]
stable/6.18: [7d86b2955334051af06761c7bf00675016b639b9]
stable/7.3: [845ab50b2197c37b7a21c1190eb00a6f5c16e2f1]

CVE-2026-143769: Bluetooth: mgmt: Fix mesh transmission locking and lifetime

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143769

Introduced by commit b338d91 ("Bluetooth: Implement support for Mesh")
in v6.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1d7a527788584e4a88ccc532ed73bfdacd0b1e74]
stable/6.1: [d7968fb541943067f7ba783246bd76f3c01d9aa8]
stable/6.12: [b0fbe8a9fc8fb9479c24ac6a9a89dd4005779ad5]
stable/6.18: [1a305ce38e0d20cc16a74bb524c1fa5edd3aa0d8]
stable/6.6: [6a8c5585a4bbd936e3f1c80175e4665f082e2ef6]
stable/7.3: [b8f345727e4a2267cf3dc7bd537077ab5874eadc]

CVE-2026-143770: Bluetooth: L2CAP: Don't use uninitialized EFS in
l2cap_parse_conf_rsp()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143770

Introduced by commit 66af7aa ("Bluetooth: EFS: parse L2CAP config
response") in v3.3-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cb3251457da29ac1118f130bf45ac696421594a8]
stable/6.1: [4ac90610cc4aa220074b44178745175937480167]
stable/6.12: [0647a2f3edb473a5ebaecbdffa98e627ec776283]
stable/6.18: [e017ef554479f136709456bb275df82f3d2ed6aa]
stable/6.6: [8107d506e7d79664fc49536f00c5d1cd82ef03ac]
stable/7.3: [de5d12135c939f7c264edaf2cb3a982adc289d87]

CVE-2026-143771: Bluetooth: mgmt: Reject zero multi advertising
rotation duration

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143771

Introduced by commit 1789640 ("Bluetooth: implement read/set default
system parameters mgmt") in v5.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e0dc0523bd98adbd45ce1c66dd1a96d4f6a3ec9]
stable/6.1: [75d9905bb7ff030575d11833f0ea572e3fa12c3f]
stable/6.12: [4bf3df9a346b757ccf2a68a2265110e1317037e9]
stable/6.18: [8353980d4f9254eccb644eea5d48d42dca38a782]
stable/6.6: [9a63dbec0ac22ba1ec00f9f757c7eb643ba477a9]
stable/7.3: [091c64e0766e0aea89d05bfe6d7f4c119a540902]

CVE-2026-143772: s390/cert_store: Do not search the process keyrings
for the cert_store keyring

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143772

Introduced by commit 8cf57d7 ("s390: add support for user-defined
certificates") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [5ac71bb84e34337d7be280d2c06ff9cae77b7bcf]
stable/6.12: [bfc909a39a523edddf591c6df8bbf1dda44ddea5]
stable/6.18: [5228651b1c9c3a9e9ca17937da86b79f84ab4aa8]
stable/6.6: [8f1d1aa4a0e975df583d81939df3a9674832c439]
stable/7.3: [3beed17c6f3b3208b6d86dda40a140358cd00abe]

CVE-2026-143773: s390/cert_store: Fix error handling of
get_user_session_keyring()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143773

Introduced by commit 8cf57d7 ("s390: add support for user-defined
certificates") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8256791b74e701361398a8d0e43c55bdabadc5ca]
stable/6.12: [886e79f59a9546c257d4588be3a0d44d9e243506]
stable/6.18: [f759e30fd4f06a2584d34f1fff1d437056eb74bd]
stable/6.6: [ad099c7334ec68090ab14ebb02d4faa2b0e9da42]
stable/7.3: [7d98855b36ae974343dda303cc99a86af05e4bd2]

CVE-2026-143774: s390/cert_store: Fix potential use-after-free caused
by find_cs_keyring()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143774

Introduced by commit 8cf57d7 ("s390: add support for user-defined
certificates") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [92d377a611766f6ab7b9a63a530aa7bbd434abbb]
stable/6.12: [8b875d4137702fec9f5c60eee63f67dcd8cc085b]
stable/6.18: [a74f987ae1d05abf01e1ab03edef391c08f27815]
stable/6.6: [4fdc863c0093a73af8dfe19fa21b3c6d30475f89]
stable/7.3: [360fa6a8ca69560c642ed53684ed266dc35d6370]

CVE-2026-143775: s390/cert_store: Fix potential use-after-free in
invalidate_keyring_keys()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143775

Introduced by commit 8cf57d7 ("s390: add support for user-defined
certificates") in v6.6-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [69e0c49331475082e0b92cbf320e3e5a1deb889e]
stable/7.3: [6a53766a23b0892681d7dbc2f557c65dde46cafd]

CVE-2026-143776: Bluetooth: SMP: Don't create the BR/EDR channel while
unregistered

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143776

Introduced by commit 300acfd ("Bluetooth: Introduce force_bredr_smp
debugfs option for testing") in v4.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8a119ba64f33dd9ab265d3b978f7811a80b7fe8a]
stable/6.1: [3238a71ff37bb2405b0be4945167799c1a951bc2]
stable/6.12: [b0fc8a8f620a77044254eb9aa697d2f55df09f48]
stable/6.18: [12100e010d38aba0d9ebc3c724f4b1edac27e1da]
stable/6.6: [cdd5d8481e0b72d0f1c515d4b7fef3852dceb249]
stable/7.3: [bb79ee35726111ae7d234935d68f84ca4ecad44f]

CVE-2026-143777: Bluetooth: SMP: Serialize link key updates from
smp_notify_keys()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143777

Introduced by commit 6a77083 ("Bluetooth: Add support for LE SC key
generation") in v3.19-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [e428ab70fb3398e835e5d70ba4839e7c06583b83]
stable/6.12: [f9d9cefb615425b5267da071ae33d821b92ee183]
stable/6.18: [dbb781f88b567079dd6bb838623cb2df95b63632]
stable/6.6: [8cc94f3e103bee58e4aabd3e2f53ddf8657e911f]
stable/7.3: [bd5b45b9b8f09f057f97639165e1782bfb137535]

CVE-2026-143778: Bluetooth: hci_sync: Hold hdev->lock in
hci_schedule_adv_instance_sync()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143778

Introduced by commit cba6b75 ("Bluetooth: hci_sync: Make use of
hci_cmd_sync_queue set 2") in v5.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c592dfe9637c65eeaff4c9f6fd869f39ad7ae472]
stable/6.1: [f0d48b9f2f2243b9d62966c1e5673eaf3fa62737]
stable/6.12: [0dd5ff953160af01cae14b58c6861fe2a8e742b8]
stable/6.18: [0ce401d045f18d0d270580beb5657ba0eb8e576e]
stable/6.6: [aff36b8ca70bec3c616b471560ff9acbc5640680]
stable/7.3: [1ad172f68924246d53a1e56826ac279e6e981cc2]

CVE-2026-143779: Bluetooth: hci_sync: Lock the lookup in
hci_disable_ext_adv_instance_sync()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143779

Introduced by commit cba6b75 ("Bluetooth: hci_sync: Make use of
hci_cmd_sync_queue set 2") in v5.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [8984b72f9508b2d03c58a82d73881b5e1e5f5bc4]
stable/6.1: [ef473d98b1c067ba805f86cf48ed2997ef12b10b]
stable/6.12: [95dbeca6e96d7492ee670d57d91fd6bdedff1f6b]
stable/6.18: [015ccd4dc8f620c23619e172f661a5e9591c88c3]
stable/7.3: [b28c752b3493cf05cb2b6e455cd4794fb6120710]

CVE-2026-143780: Bluetooth: hci_core: Take req_sync lock in hci_power_on()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143780

Introduced by commit cf75ad8 ("Bluetooth: hci_sync: Convert
MGMT_SET_POWERED") in v5.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [6a296a4658124490d7dddd2b751e5f9ae5c5aec7]
stable/6.1: [6c2af2482a10c6ea65f7058842b1e9502b8c6de9]
stable/6.12: [70c362aef38bf0b81f2595d07104cfa7887bc092]
stable/6.18: [304aed221fbb315e22592ab138bd04dab1f2d22c]
stable/6.6: [1bfe139b4d7b32c15b6671412b1745893f7ea093]
stable/7.3: [f64a8323db05aac1c82c8a13fbd1c055098cf1c4]

CVE-2026-143781: Bluetooth: mgmt: Fix read_index_list() buffer overflow

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143781

Introduced by commit 73d1df2 ("Bluetooth: Add support for Read
Unconfigured Index List command") in v3.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [cfdd650c5dabbd2f59a0e916aa8ef3f1965a3b4b]
stable/6.1: [64dcedf5e762680ee7969d10ffb2b5cf6197cf3c]
stable/6.12: [13d205724de6115e6c1d394e8f5014817317b99f]
stable/6.18: [fcf4ba88fdc5b339a7ec00cb35de586f72e8975c]
stable/6.6: [8716ac963e83670774dcc53b5f26eb0fb5c68af8]
stable/7.3: [8102925478a4b4920afe006350f0c073a1d4af07]

CVE-2026-143782: kho: do not expose incoming sub-blob contents in debugfs

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143782

Introduced by commit d376e4b ("liveupdate: centralize state management
into struct luo_ser") in v7.2-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fa1c0f103fd68558613d3df76e222463c6e4fc37]
stable/7.3: [c3b10664c70ae0f6f4c3f0222d48409a62cbba01]

CVE-2026-143783: Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_CREDITS

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143783

Introduced by commit 6e1930e ("Bluetooth: L2CAP: fix tx ident leak for
commands without a response") in v7.2-rc3.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18

Fixed status
mainline: [06b6fbe05f5c81654815ec8d864d792a226cbdac]
stable/7.3: [85906694db7c8f3891cd61169be22df381d78abd]

CVE-2026-143784: Bluetooth: L2CAP: return LE credits from recvmsg
under the conn lock

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143784

Introduced by commit 6e1930e ("Bluetooth: L2CAP: fix tx ident leak for
commands without a response") in v7.2-rc3.
Fixed in v7.4-rc4.

Bug introduced commit was backported to following branches.
cip/6.1 cip/6.1-rt cip/6.12 stable/6.1 stable/6.12 stable/6.18

Fixed status
mainline: [5beb86f98c3d45f6d64be5b6d6c77480487b41b4]
stable/7.3: [06a8fef41e099165402fb592b0890b68ac03a46d]

CVE-2026-143785: scsi: ch: Remove the minor from ch_index_idr after
device_destroy()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143785

Introduced by commit da707c5 ("[SCSI] ch: fix device minor number
management bug") in v2.6.25-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9f9e0b1e5399045982788a954d3461de894e40c7]
stable/6.12: [fe21922bb8f38681770e41f4db4048cf87f6f9d0]
stable/6.18: [b2150cb389e389a120507b8aff10efa86b87e3f0]
stable/6.6: [7ee10974db84039b4e7851f9f89d0f962398bb18]
stable/7.3: [9a13e7f4eff72f904e63bb06b74c890c7dfcdbbf]

CVE-2026-143786: scsi: lpfc: Fix race conditions in ELS retry handling

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143786

Introduced by commit e47c909 ("[SCSI] lpfc 8.2.5 : Correct ndlp
referencing issues") in v2.6.25-rc2.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7470a1f2a84d68d177560b78388e640771b6b94a]
stable/6.12: [512335145052a9b2e264666ba045d7d5a110ca5e]
stable/6.18: [5d3121d7218b49b4861c95353ff37d1ef1deb868]
stable/7.3: [a85a3621b9e7a0ca276a87ff943ffdd56a195485]

CVE-2026-143787: wifi: ath9k: make sure we stop the wmi tasklet on init fail

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143787

Introduced by commit 1af8dc9 ("wifi: ath9k: Clean up device
initialisation guards") in v7.3-rc6.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ec95877e2ea1c655e914c34fa23fd51e32315fec]
stable/7.3: [54102b64b4dd4bba66e324ff510c3387de6182af]

CVE-2026-143788: drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-143788

Introduced by commit 1c8c354 ("drm/msm: Add error handling for
krealloc in metadata setup") in v6.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [1e59855738454b14021b64115f0090eafc7526ae]
stable/6.12: [bb4376862d1cb4b50a9de76f50fb9aa467797e05]
stable/6.18: [c3e132d163a17b684bd0cc111ea4fe92809ae530]
stable/7.3: [6a710c8a83e2907ed7f02bd8881a7ed4d23d913b]

CVE-2026-145896: drm/msm/gem: Clear nr_ops in lookup_ops() failure path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145896

Introduced by commit 2e6a8a1 ("drm/msm: Add VM_BIND ioctl") in v6.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b22f5d783eadbebe90481db0c48cecf719e71dad]
stable/6.18: [aa610f5ed315e069805febb772dc595003a44976]
stable/7.3: [8e77af45ad8b0ef6710ac6a84a6f984849910b9f]

CVE-2026-145897: drm/msm/gem: Decrement loop idx if handle lookup fails

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145897

Introduced by commit 2e6a8a1 ("drm/msm: Add VM_BIND ioctl") in v6.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [31708945d3647ad29f91def9d40dafa149ac66f1]
stable/6.18: [30914d7025f87d24ea240858f108efe43f8f9647]
stable/7.3: [3d352d89ead9b0d1b14a7444edbc3fc824cd2215]

CVE-2026-145898: drm/msm/gem: Disallow nr_bos for VM_BIND contexts

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145898

Introduced by commit 2e6a8a1 ("drm/msm: Add VM_BIND ioctl") in v6.17-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b3b44f7508c7f01273ba773595b7787883ceb4e0]
stable/6.18: [dcd87dc05d097b7f7392998936c0422a9e4b1a3a]
stable/7.3: [02f598dcae1eda8840b87308629ca248385f3806]

CVE-2026-145899: drm/msm/gem: Fix VM_BIND range check

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145899

Introduced by commit 3a3bef6 ("drm/msm: Fix missing VM_BIND
offset/range validation") in v6.18-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4f0af27c3aef5a9480712cbac4bee14f7509ae5f]
stable/6.18: [135eb0f960f164af24fc133faf2ad38f3cd89de7]
stable/7.3: [73c339d47be3c048043a8305ead6a98d8c96cf42]

CVE-2026-145900: reset: Fix circular locking dependency in
reset_controller_unregister()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145900

Introduced by commit 44a0acb ("reset: protect struct
reset_controller_dev with its own mutex") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [d1f583c1eab5e4432c7ad48a8abd27cffbc8a549]
stable/7.3: [166fbb01e43536050db2d6113a4a8f32803007c4]

CVE-2026-145901: reset: Fix reset_control leak when put after
controller unregister

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145901

Introduced by commit 8c91302 ("reset: protect struct reset_control
with its own mutex") in v7.1-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f06482ceb314c8dc19f3d084b29c27af237556b5]
stable/7.3: [409dc015c8e5ecff9d9fb5b19c289ca2792b6b17]

CVE-2026-145902: irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs()
allocated on failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145902

Introduced by commit 6d31b6f ("irqchip/gic-v4.1: Add VSGI
allocation/teardown") in v5.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fd86d69c951765e24e89a162c53dfe33a8aba976]
stable/6.1: [7c3fc5dae2b6a112b376cc018b123c43c5a68cb6]
stable/6.12: [bc6ada40e4742be533039dd2cd7bd8f9cae7a7f4]
stable/6.18: [b83afe1065213d9d49e99d876b68172f7413d66f]
stable/6.6: [3e7ec6653afc6e7f166c20459260e670aa452b6e]
stable/7.3: [648c086473f0db4a40b4a584b1f55e818a32b733]

CVE-2026-145903: irqchip/gic-v4: Clear the domain and fwnode pointers
after freeing them

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145903

Introduced by commit 7de5c0a ("irqchip/gic-v4: Add per-VM VPE domain
creation") in v4.14-rc1.
Introduced by commit 6d31b6f ("irqchip/gic-v4.1: Add VSGI
allocation/teardown") in v5.7-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [861bebd1fac5f5a25c11e40aec3c3291542045d1]
stable/6.1: [7010546a0e01389cde36de4a3269b9e9e378c9c7]
stable/6.12: [a317bbbbe7ed0e1a19e6f098f6fbd363d9c89499]
stable/6.18: [85185ae837f42ae6a51918f0998c5ee45b14a8c9]
stable/6.6: [f09ae23fa156695cc862066b4464798349225e23]
stable/7.3: [99b16eb7d51cfc554b8e3aee16d17772873edcae]

CVE-2026-145904: memory: tegra: Shut down Tegra210 EMC timers before teardown

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145904

Introduced by commit 10de211 ("memory: tegra: Add EMC scaling support
code for Tegra210") in v5.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [c5f343c189aa30285e7c73dbf2f185720467794b]
stable/6.1: [c866053d8a3e54e06b699db641d6cd1df78ed73e]
stable/6.12: [879c896a3cd4be06ce4eb9d633f3232cbcf6fe2a]
stable/6.18: [55ce22abc84d8197aa6ad833e8081a95ba5e79ec]
stable/6.6: [bf5b69414a3f0076665e8074fc5f7a5eaec69ad3]
stable/7.3: [b029c29e550a4790a835cb7ec0bd22af1bd0e1fd]

CVE-2026-145905: firmware: arm_scmi: Unregister notifier on enable failure

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145905

Introduced by commit e7c215f ("firmware: arm_scmi: Add notification
callbacks-registration") in v5.9-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [b9bb2eb88037a3823e7abd096b54d0a07d428f90]
stable/6.1: [58e31afb0647a4dd983db25c2197d947b94eaab0]
stable/6.12: [68fa323600e5df8fdd5a7f2e8a9219d4c643b6e0]
stable/6.18: [b8aed2820d9c0090b04f5750371ad96dbfea65e4]
stable/6.6: [3a1758cb75109d14f399cb18743f314593a0dc87]
stable/7.3: [e3869a66a7db1f7b95cf1501bb8ea04675e60c75]

CVE-2026-145906: firmware: arm_scmi: imx: Validate MISC control response size

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145906

Introduced by commit 61c9f03 ("firmware: arm_scmi: Add initial support
for i.MX MISC protocol") in v6.12-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [4e3652a0ac715ba7387b072b72eaff76e761aaf9]
stable/6.12: [1cc0bdb01b4b3603f3f44c445c987be6b1ab9a00]
stable/6.18: [ef2b84a191778ac4db5afbe5115c35faba36ab9d]
stable/7.3: [3ce9522a96df1e18adda21a300045cfff682347e]

CVE-2026-145907: firmware: arm_scmi: imx: Track copied syslog words

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145907

Introduced by commit 4fa62e8 ("firmware: arm_scmi: imx: Support
getting syslog of MISC protocol") in v7.0-rc1.
Fixed in v7.4-rc5.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [3baf579ba76613f65b03f43a2f2642340e5fb717]
stable/7.3: [8ae943719f4c697db76689335286d7911e58af74]

CVE-2026-145908: w1: w1_therm: lock the list of slaves for the bulk read

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145908

Introduced by commit 57c7622 ("w1_therm: adding bulk read support to
trigger multiple conversion on bus") in v5.8-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [1e46334d38e0217f5d255dc6fd63243593052f8e]
stable/6.1: [4b9bcda28b2b2c7657a5e6f5d488429bd7ed0f21]
stable/6.12: [e804f0f7157eeb84f1da1f95b5207e3f70512c9f]
stable/6.18: [029a6a3324d2f99f9a971ed782540d55167fc9ac]
stable/6.6: [d059c682164ced44a9f36e2575e59e01afac88c3]
stable/7.3: [2032a1f0dfb9a9c6efca636298a06d49067e75e2]

CVE-2026-145909: smb: client: don't replay handle reopens inside SMB2_open()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145909

Introduced by commit 69c3c02 ("cifs: Implement netfslib hooks") in v6.10-rc1.
Introduced by commit 4f1fffa ("cifs: commands that are retried should
have replay flag set") in v6.8-rc2.
Introduced by commit 7952058 ("cifs: update the same create_guid on
replay") in v6.8-rc5.
Introduced by commit e255612 ("cifs: Add fallback for SMB2 CREATE
without FILE_READ_ATTRIBUTES") in v6.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/6.12 stable/6.12

Fixed status
mainline: [9bd8ee0c16146a3d0a401b39dc4cb1a84144c956]
stable/7.3: [c9489b31f2138e6b288d53c140239cbc65907ba7]

CVE-2026-145910: ext4: don't track metadata buffers on an inode during
fast commit replay

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145910

Introduced by commit d4fdde3 ("fs: set I_METADATA_WRITEBACK in
mmb_mark_buffer_dirty()") in v7.4-rc3.
Fixed in v7.4-rc5.

Bug introduced commit was backported to following branches.
stable/7.3

Fixed status
mainline: [aceadbccd428fb8e6593b27a3091d961f80225d1]
stable/7.3: [012df0a5272d57045c9351c31337dcc8e3e02a1b]

CVE-2026-145911: gpio: mvebu: fix sleeping-while-atomic in
mvebu_gpio_level_irq_mask()

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145911

Introduced by commit 2233bf7 ("gpio: mvebu: switch to regmap for
register access") in v4.13-rc1.
Introduced by commit 4d305c2 ("gpio: mvebu: name regmaps to fix
debugfs collisions") in v7.4-rc1.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
stable/6.1 stable/6.12 stable/6.18 stable/6.6 stable/7.3

Fixed status
mainline: [42269cdb3d3b46ba6e80f31d0e00d0bdcff1d8d4]
stable/6.1: [b8abe88dfc7db049da852b4b7ce27c66daae5cb0]
stable/6.12: [90eb7f3f5a8484380c28c49782d5678e0faf5177]
stable/6.18: [dc61b9b86281ed07d0a61ebfe4292f74ed341422]
stable/6.6: [1d93fd9973b8519db664129e9e0883b43e26640f]
stable/7.3: [b267e6dc9dc4a85abec2cf3f5f3d3fad59bbe8cd]

CVE-2026-145912: ksmbd: skip metadata-only opens in sharing checks

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145912

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [81fefb6c635489e71e286d1465b6dd1d0a27ceec]
stable/6.1: [386b4a33300a718be03eb442295ef4c5169c9387]
stable/6.12: [ded88a384b1a72729017016402af2e26c17cdded]
stable/6.18: [a765e62e7b401a85b810ff3a66d5c39cd7be4c01]
stable/6.6: [d64ced33849a8c763e35a1484e25dd2b23dd1ea4]
stable/7.3: [659edcc3e1d484696c1db68700e882b43db79e2f]

CVE-2026-145913: pNFS: avoid repeatedly cancelling I/O for the same lseg

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145913

Introduced by commit b739a5b ("NFSv4/flexfiles: Cancel I/O if the
layout is recalled or revoked") in v6.1-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [9e28836b480c66cca4c3d391177f5b3a50927f7d]
stable/6.1: [2f9d0250e7bbfec96e82b863bc92ca73e1cf52fd]
stable/6.12: [6e4619d07814c628af6cb8f7c5e4ad8f73a1d5f1]
stable/6.18: [4835e20b9eeb2698d6eab8dbb1de5e53907a59d2]
stable/6.6: [c2a24afd9ab8fbf19f416696d53e60faf7d1f344]
stable/7.3: [5ab4fd00004941205d388e324adf95d45b68d368]

CVE-2026-145914: kprobes: Switch ftrace ops when adding probe with post_handler

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145914

Introduced by commit 5dd7caf ("kprobes: Skip clearing aggrprobe's
post_handler in kprobe-on-ftrace case") in v6.1-rc6.
Fixed in v7.4-rc3.

Bug introduced commit was backported to following branches.
cip/5.10 cip/5.10-rt

Fixed status
mainline: [f60f98881b54b0cf36b61f41c91fbd93b76a2d9c]
stable/6.1: [c91355e9f0574c2def16df32ed0834646d51acfc]
stable/6.12: [b2c3b6b59a7ae3134c516563856d1115f5a89a55]
stable/6.18: [6ce4bb8b6fbc7a3497a4118e66ec41e3bd93ee5f]
stable/6.6: [6c98cbb217ffceb623a4b7448af52814612607df]
stable/7.3: [acc9640b869d581a30d9a101dcc6592aa6168076]

CVE-2026-145915: sched_ext: make DSQ iterator stay drained after NULL

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145915

Introduced by commit 650ba21 ("sched_ext: Implement DSQ iterator") in v6.12-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [fcbff7b56a881bbe041b6c5ba12831a3c1ac1bb4]
stable/7.3: [5903f0a87c941e0ad5deff873d06c6c7f5d07cd3]

CVE-2026-145916: rust_binder: push BR_TRANSACTION_COMPLETE before
BR_FAILED_REPLY

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145916

Introduced by commit eafedbc ("rust_binder: add Rust Binder driver")
in v6.18-rc1.
Fixed in v7.4-rc4.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [ff9de8571f05e8f62f9cbe29f38e0aedda9389cf]
stable/6.18: [c8407690b1aac45b16265c622df7e4e0b10a7631]
stable/7.3: [f2922378bde1f20798691e6c9c4806e8a91f82b7]

CVE-2026-145917: ksmbd: refuse to read a handle that is not open for reading

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145917

Introduced by commit f441584 ("cifsd: add file operations") in v5.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [2fd145f8865bb1a6c38a3dc68fa44290008789d8]
stable/6.1: [89a06d0866b4affd308b7ce1d561d825d4d287d8]
stable/6.12: [5d404ee87a160797b940ab526efa12d82bd1e603]
stable/6.18: [0eea2f5d203b75d974c235e6eeca0980d9ff3c5e]
stable/6.6: [a8605870f4150684e1e102292d50c27ea99caa2c]
stable/7.3: [ca33bcc927e29f141d35723709005c01d6cb2bb2]

CVE-2026-145918: ksmbd: pin parent dentries in SMB2 CREATE ACL path

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145918

Introduced by commit e2f3448 ("cifsd: add server-side procedures for
SMB3") in v5.15-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [0383a66dabd7aa06237b9b24713c03656abeffe4]
stable/6.1: [72cf184a64efa1fc79613e33c3a7be642ed7a2bf]
stable/6.12: [6a81299878ff576ea819f248523774b434f59df2]
stable/6.18: [0856b6cecd650eb1bceb293df1636c1aca72ac9e]
stable/6.6: [19dd3461ee0ee4f2cefe345394bb495b02b3efdc]
stable/7.3: [5422dc4869b1fc71984708e87155c448242a1802]

CVE-2026-145919: Bluetooth: L2CAP: Only accept LE responses to
outstanding requests

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145919

Introduced by commit f1496de ("Bluetooth: Add initial code for LE
L2CAP Connect Request") in v3.14-rc1.
Introduced by commit 71fb419 ("Bluetooth: Fix handling of L2CAP
Command Reject over LE") in v3.14-rc1.
Introduced by commit 15f02b9 ("Bluetooth: L2CAP: Add initial code for
Enhanced Credit Based Mode") in v5.7-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [f50b32aa233d4687af2d241ddcb572da969e8989]
stable/6.1: [d3dd648666301880247539535cb076308553ccf8]
stable/6.12: [c3660448b1e65e0723e5e927dbd1e786285cebad]
stable/6.18: [4e05fb6e746d2e609e8ac8759115acc83a35607b]
stable/6.6: [4a25e753d0037dcb544253481752f5bba315bc86]
stable/7.3: [63e2d6162c41fa36216e7eeff91cdb40c4a2bfae]

CVE-2026-145920: gve: Block invalid ring sizes when device options are 0

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145920

Introduced by commit ed4fb32 ("gve: add support to read ring size
ranges from the device") in v6.10-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [edc9a730ad3c98662047a76db2d7f26ea4350b2e]
stable/6.12: [d01859a9a2b85bbc8fe05dc3e6df280668bbfa4d]
stable/6.18: [b44d06ccd5cf07aa66110421484c96e934893ae8]
stable/7.3: [4e6d6243043ec93975fd43aa704d99e252e31f4a]

CVE-2026-145921: gve: Fix race between stats query and queue reconfig

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145921

Introduced by commit f5cedc8 ("gve: Add transmit and receive support")
in v5.3-rc1.
Introduced by commit 2e5e093 ("gve: add support for basic queue
stats") in v6.13-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [7de69da15088ac2add08eb2b5f5c0a79fd461c1e]
stable/6.12: [a03da0e0608d0e0e05a45475efd39d2f8238ecb9]
stable/6.18: [667196088d56b86b759e863bb8d32ff6d0e0a4fc]
stable/7.3: [50451feaff9b172d49113dcbde82837c2f8ee383]

CVE-2026-145922: mm/page_alloc: retry allocations that raced with a
zonelist rebuild

Announce: https://www.cve.org/CVERecord?id=CVE-2026-145922

Introduced by commit 11cd863 ("mm, page_alloc: remove stop_machine
from build_all_zonelists") in v4.14-rc1.
Fixed in v7.4-rc3.

Bug introduced commit is not backported to older stable kernels.

Fixed status
mainline: [bcfc8286f0cd5a74c827d502f9f1ad408d7eff30]
stable/6.1: [d1e7c8cdcad01c0a34aa4ab4f2db2db518c7b8e0]
stable/6.12: [0187938be2cd8801bbb42e659c319e6072175a00]
stable/6.18: [a0fab8d7957549f7c719c1fe3646d759394dae97]
stable/6.6: [0940bccbca83c4326ef6246f32ddd34e677a7585]
stable/7.3: [8ba4df62fc32446ccfa8fd1ea6f1fd0888ef9ece]


* Updated CVEs

CVE-2026-53246: sctp: validate cached peer INIT chunk length in
COOKIE_ECHO processing

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [b1ca7dcfb335caa2c73d2d1bb5710e6dea2c11e0]
stable/6.12: [29ab56e7660b6f849c10c46e87e085649df751eb]
stable/6.6: [dd75066882ecc4ec8df3f5384b4b9fa9579be8f0]

CVE-2024-26890: Bluetooth: btrtl: fix out of bounds memory access

stable/6.1 was fixed.

Fixed status
stable/6.1: [8b56fa3e86dfa6ed5d11da60006ae4845a6965b5]

CVE-2024-43888: mm: list_lru: fix UAF for memory cgroup

stable/6.6 was fixed.

Fixed status
stable/6.6: [bbaa666421652d8b04ebbcda5d2f53a88b52c152]

CVE-2024-50043: nfsd: fix possible badness in FREE_STATEID

stable/6.6 was fixed.

Fixed status
stable/6.6: [9e9ae6210433895cca704ce76fb04056f07b85fa]

CVE-2025-38207: mm: fix uprobe pte be overwritten when expanding vma

stable/6.6 was fixed.

Fixed status
stable/6.6: [7d37b740a314f5edd8ec4e12a1941af532457afd]

CVE-2025-38264: nvme-tcp: sanitize request list handling

stable/6.1 was fixed.

Fixed status
stable/6.1: [e11a343b8d8a6d55e536a29542c93f009bf4aabb]

CVE-2025-71117: block: Remove queue freezing from several sysfs store callbacks

stable/6.12 was fixed.

Fixed status
stable/6.12: [abdad52fd8b1fae8eae94b297ebd5fe0add1b8b4]

CVE-2026-100073: ext4: fix transaction overflow during writeback

stable/6.18 was fixed.

Fixed status
stable/6.18: [e54ca778adda0d5a29367e67d586f72ba9f0e0de]

CVE-2026-138864: mm/page_counter: avoid integer overflow in
effective_protection()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [f84476d9bb3198e2dad65757925ab110607dfc41]
stable/6.6: [cadf767755767e672a3908f22b3e4abd9ccc140d]

CVE-2026-139038: media: microchip-isc: disable histogram and flush AWB
work on teardown

stable/6.1 was fixed.

Fixed status
stable/6.1: [c55e42a7db72f0bbb6e56a93e426a973b3a05057]

CVE-2026-139051: fs: make sure to call fsnotify_inoderemove() only
once when inode is dead

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [bd2f23299d16233c68ea942165276afe1a1af30d]
stable/6.6: [a57ede27ce519523dc0fc3768b4ef64b9df9b4ee]

CVE-2026-139097: apparmor: fix check SCTP bind, and connect permission checks

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [a0814e55e24b641d68e3c0552f58dd3838c7ee1d]
stable/6.6: [b73b136cd4529a106a872e0e51449b8287e58d25]

CVE-2026-139098: tcp: avoid double destroy in tcp_abort() of an unaccepted child

stable/6.1 was fixed.

Fixed status
stable/6.1: [76c8e15be0dded08b7772b64bfbfc964bfe38146]

CVE-2026-139103: eth: bnxt: don't leak buffers when XDP agg buffer
allocation fails

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [9ebb67633b1d1286b7fbfc0348ae0670c6b54286]
stable/6.6: [b8d9b9a41e55889f48e9b093cbed465e8d377681]

CVE-2026-139105: netdev-genl: ignore NETDEV_UNREGISTER rebroadcasts

stable/6.6 was fixed.

Fixed status
stable/6.6: [e37ffc435b0dba9eb69413a79c9d17dfe251b16e]

CVE-2026-139106: apparmor: check connect permission for SCTP

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [00e9d0e1600e236b5fe51f69ece12228fdb38151]
stable/6.6: [69e83b404854ce5ff5121667378e2c0526360aba]

CVE-2026-139107: apparmor: convert duplicated dfa transitions to match_char()

stable/6.1 was fixed.

Fixed status
stable/6.1: [e5c13a037178d419fa555745422d1879434285f0]

CVE-2026-139108: apparmor: fix table_size() integer overflow on 32 bit

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [fc50d2d502e398206067e68827fb589f42c1860f]
stable/6.6: [376bb8fc7ae8ca2a139184b9e40f44524b4b03ff]

CVE-2026-139111: blk-iocost: publish hweights as one atomic value

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [c5c4621ddeaac9da141a901ad6a8c696cde140a6]
stable/6.6: [669c967f476c827c401c5127c4ec33538cd2832b]

CVE-2026-139117: drbd: stop the start_resync timer of a dying device

stable/6.1 was fixed.

Fixed status
stable/6.1: [d32a40bb9560259377253b95300f9a4227eaf0f2]

CVE-2026-139121: blk-mq: exit the hctxs of a queue under tag_list_lock

stable/6.1 was fixed.

Fixed status
stable/6.1: [31b2fb0b2e1f96cf9ab969f0b505907f55ad981e]

CVE-2026-139126: blk-mq: don't trust the cookie in blk_mq_poll()

stable/6.6 was fixed.

Fixed status
stable/6.6: [de41d89cae22e07ddb8f611641615f4dd281efca]

CVE-2026-139129: xattr: always invoke cap_convert_nscap() for
security.capability writes

stable/6.1 was fixed.

Fixed status
stable/6.1: [a5c709e090a1c3b74754c9cff5142523575fd765]

CVE-2026-139143: block: don't enter reclaim under rq_qos_mutex

stable/6.6 was fixed.

Fixed status
stable/6.6: [7ab5db4fa630e1a23ca52101d3c64a1239598c8e]

CVE-2026-139144: blk-iolatency: flush enable_work after going offline

stable/6.1 was fixed.

Fixed status
stable/6.1: [1f0f1be5a413a670cdff8402322dbcb148c74fac]

CVE-2026-139145: blk-cgroup: don't free a blkg with its punt work queued

stable/6.1 was fixed.

Fixed status
stable/6.1: [38082e36f05ae6ae79ab1800b2db087a2fa3d51d]

CVE-2026-139160: nfp: flower: fix use-after-free in neighbour update work

stable/6.6 was fixed.

Fixed status
stable/6.6: [367ac32b742128bf2ed21706fc14fa217466602c]

CVE-2026-139161: tls: keep TX and RX hardware offload on the same device

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [a755c6ea12b844ab3d09ffe8bcd84a08f78b08d2]
stable/6.6: [2df3fdfd428295320c8bb128e27c246bbf20db17]

CVE-2026-139166: devlink: region: fix snapshot id leak on kernel-allocated ids

stable/6.1 was fixed.

Fixed status
stable/6.1: [26372aa452ca727603da81af83f14523c719fee7]

CVE-2026-139186: gtp: hold RCU in gtp_genl_send_echo_req()

stable/6.1 was fixed.

Fixed status
stable/6.1: [18603fb4cf6cae4904e577b5bdaa47d51f2e7c0d]

CVE-2026-139188: net: harden qdisc_pkt_len_segs_init() against
malicious GSO packets

stable/6.18 was fixed.

Fixed status
stable/6.18: [1023b7dc8a94f2c1402d42bc30937a0cb4459496]

CVE-2026-139197: ceph: fix writeback_count leak when a bounce page
allocation fails

stable/6.6 was fixed.

Fixed status
stable/6.6: [50c6e595a53c132b004aab614859734120f95616]

CVE-2026-139198: ceph: wait for pending fscache write in write_folio_nounlock()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [850226ae87280649d4bb91f0c23c477df952a9c2]
stable/6.6: [76092760d5ffbee39f3251f46debd3467a47d796]

CVE-2026-139203: ALSA: ump: Drain sequencer callbacks before freeing
their client

stable/6.6 was fixed.

Fixed status
stable/6.6: [46903d7386cb68ad1c5c88ecb269ea7804af96c3]

CVE-2026-139207: net/mlx5e: IPsec, Fix out-of-bounds comparison of
neighbour keys

stable/6.6 was fixed.

Fixed status
stable/6.6: [9cdadbc13bfe3f9e9ac998f17f789dbb7d7c00ef]

CVE-2026-139211: sctp: reject forged cookie peer_addr with unknown
address family

stable/6.6 was fixed.

Fixed status
stable/6.6: [56ce00adc5e5108713444568e249435b43e8253c]

CVE-2026-139230: ksmbd: fix fd_limit accounting across durable reconnects

stable/6.6 was fixed.

Fixed status
stable/6.6: [321407e00f238b6dcdb5cc26bd2437eb834ea923]

CVE-2026-139233: ksmbd: fix iface_list use-after-free during server reset

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [70a74dd1bbc65d03527d07417648de9da8068cf6]
stable/6.6: [43bf0c8ec44fdbaf57df4846c9725507c9723677]

CVE-2026-139234: exfat: fix used_clusters accounting during cluster allocation

stable/6.6 was fixed.

Fixed status
stable/6.6: [4288a24bb4a8d2bf7ef2ccdc5d068a5151e24196]

CVE-2026-139255: xsk: freeze deferred pool teardown without blocking unregister

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [72fd498cb332311ab22c323ac363d29c02c23bb7]
stable/6.6: [8c2d54b73d07357eb592c7938052c6832f9ea029]

CVE-2026-139267: RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [83d85b0eb5f4c6341f3146a2fc704977c7932b9e]
stable/6.6: [7132a01fa67fdcde58bad68433b1c384eb697285]

CVE-2026-139273: ALSA: aloop: Keep shared timer callbacks alive through close

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [0b91163180fc8144930303a6e6042736697bc62a]
stable/6.6: [b1cbbfce2b97bd5d1c529f00ebc5c55c0b63b08b]

CVE-2026-139275: pNFS/flexfiles: make pg_init retry loops killable

stable/6.1 was fixed.

Fixed status
stable/6.1: [ec054a6c0f82e4217dee335db0de65279eb36385]

CVE-2026-139286: bpf: Zero-extend the index in inlined bpf_get_func_arg()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [8b43bc2fc0752dd23e8a771a96f5b4dbd87c5b18]
stable/6.6: [f984b3c61be1156fbda54b5853afeadc048353f6]

CVE-2026-139290: bpf: Follow the head if an skb is written from a slice

stable/6.6 was fixed.

Fixed status
stable/6.6: [70be0d7feab30e6dab7978bc32cb50069c03ab6c]

CVE-2026-139292: bpf: Let bpf_dynptr_write() mark a global function

stable/6.6 was fixed.

Fixed status
stable/6.6: [305c3e38bc52bc14d67b670b2c2e42d11ef49bf8]

CVE-2026-139293: bpf, cpumap: Hold the device of frames in the queue

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [782ce27a0acd9b97bfbcd14da1185b407ae6a036]
stable/6.6: [dab7b56291017690136d28a0ab9b1897152837c5]

CVE-2026-139295: bpf: Keep the symbols of a program until it has ended

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [ddb453853282c5e6341a6fb36858a8ff43ab7792]
stable/6.6: [59ac1962f58e5a13a87de32570889ea727ec4f27]

CVE-2026-139297: bpf: Don't let an extension reach further into the
context than its target

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [a927d50b16385f0c7d5f15a9c19ab7142f977f3e]
stable/6.6: [797b82f67b3467e17643b2ec76784c0967b4dedb]

CVE-2026-139300: bpf: Don't take an extension for a writable raw
tracepoint program

stable/6.1 was fixed.

Fixed status
stable/6.1: [5a938b9398170588841a546f2f2cc8acfec4bacf]

CVE-2026-139301: bpf: Assume no bounds for a writable tp with tail calls

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [e2b79a4e928c30f2a0c9a3c8dd3899c48661ffd0]
stable/6.6: [c3ee973861f931d9e1c62c122aa144f4523898f7]

CVE-2026-139303: bpf: Assume no bounds for buffers behind a tail call

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [db32e74589e9b3785fe3fa9d7a3d863d97ea6ec5]
stable/6.6: [46cea00cf17af4b2572bea9f32c2cbf50a986cef]

CVE-2026-139318: bpf: Read the probe of a perf event under event_mutex

stable/6.1 was fixed.

Fixed status
stable/6.1: [7faa8575003a8cc461e789fc09c6f97d0cfdb860]

CVE-2026-139320: bpf: Look at all 64 bits of a BPF_JSET mask on 32-bit

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [9fd367cca903a9f832025f51aa4bffdba31e40c5]
stable/6.6: [801075caff12d79a0d4e229bacfe3917f9716e66]

CVE-2026-139322: bpf: Reject sleepable programs for task_vma iterator

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [ceee9968168444345e7ffcf454383de6aba4060e]
stable/6.6: [40ebd81edbe9f3e99db8a0d81800518e2ffb6938]

CVE-2026-139326: bpf: Use the frame mem type in devmap egress XDP

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [c4a88a0c086ce724d48ee655eed35bc111581eec]
stable/6.6: [07dd884ca00c8cf56e91e61876a5637ab43aeb37]

CVE-2026-139332: bpf: Claim the per-CPU send_signal irq_work before filling it

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [1069a6af6a566b61ecb005a09c30dd1288c7eda6]
stable/6.6: [2e65e40f5ac805dc7263ee00b395546f88df33a4]

CVE-2026-139333: btrfs: update the inode item when removing a free space inode

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [d14feba9fb6efe9754ffa40abe7b01c5a02e1136]
stable/6.6: [3255317d7cf29554e046080bed6afcc04e2d30c3]

CVE-2026-139334: btrfs: drop the extent maps of the written part of a
failed ordered extent

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [9aaac3e6ddfaac197a98957bf79652ef2717ac3e]
stable/6.6: [810c45c62f93c047758b4867b14223a217891e91]

CVE-2026-139342: net: use the full socket in sk_mc_loop()

stable/6.1 was fixed.

Fixed status
stable/6.1: [ca0e73c75a335ae56a41b4976d78f89a1e118286]

CVE-2026-139347: ublk: use global index for reported zones

stable/6.6 was fixed.

Fixed status
stable/6.6: [594a323eb87a3227bebc4eecc167df36bbd0d107]

CVE-2026-139353: ASoC: rt5645: Shut down the button timer on removal

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7ba5350240bdb04e6d6a1683d2e34102ebc198c4]
stable/6.6: [6d31664952c4b3f3fe3227bc0e248face857462a]

CVE-2026-139360: spi: omap2-mcspi: handle DMA setup failures

stable/6.1 was fixed.

Fixed status
stable/6.1: [4e195bf11b23d00a2751ea9c503a353f0439a2c0]

CVE-2026-139364: irqchip/mst-intc: Validate the DT interrupt range

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [d5fb99104a80b4699fdfc768feeb38c9dd590f45]
stable/6.6: [de22ea0874f329683c7ebb185a1820a4a1864dba]

CVE-2026-139381: Bluetooth: L2CAP: hold l2cap_conn::lock in l2cap_connect_cfm()

stable/6.1 was fixed.

Fixed status
stable/6.1: [a34ed218f4256bc1c5af96420cf89c7c489b3ee8]

CVE-2026-139414: RDMA/efa: Fix race between admin command timeout and completion

stable/6.1 was fixed.

Fixed status
stable/6.1: [3c8f235389f616bc14bda84bcd9df26c3ab4c5e9]

CVE-2026-139416: ALSA: rawmidi: Drain input work before freeing the runtime

stable/6.1 was fixed.

Fixed status
stable/6.1: [6c2d5e25509232ad64aee273bb06493195f5eb33]

CVE-2026-139417: platform/x86/amd/pmc: clear devm-managed pointers on
remove to prevent stale reuse

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [aaf068a2c7b47158e3bfa791b27b708a0c4543b1]
stable/6.6: [3adce69cc57ee7657767043ca9f0a142b6d326f0]

CVE-2026-139420: ALSA: hda: intel: Don't free card in the probe work

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [b381fa55c0c36b8a9348b7fe5c6a8f1373be9573]
stable/6.6: [0fe5e5da2d077cfd3e5b4472daf361ae13fc77be]

CVE-2026-139423: wifi: ath12k: avoid IDR mutation during pending mgmt TX cleanup

stable/6.6 was fixed.

Fixed status
stable/6.6: [b6630c3749db10f06b6bbc5445c39946a6cd17c8]

CVE-2026-139433: btrfs: roll back sprout setup after device add failure

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [2d11a4d00d031bdfd2e19c9a4ac98f3ee8b25023]
stable/6.6: [3a89935e44cfbaf5f2f94c4270993b34d0a47074]

CVE-2026-139442: ALSA: control_led: Fix deadlock between sysfs writes
and card disconnect

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [e55b37d249764a0aa1419d47ac28bb096b7b48fb]
stable/6.6: [85b3df9fba753e518495f8789135d7981780a96c]

CVE-2026-139448: RDMA/core: Clear driver_udata before destroying
objects in rdma_core

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [f13d37e62078784c5945608e0c6fb9636adad2a1]
stable/6.6: [8eef2b58340e207aae26234145da08e8c99f62c3]

CVE-2026-139449: RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_rq

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [34488ea71e3841448634cbf7dc92367f6d6c5ab4]
stable/6.6: [43e91e18f748c7dcc349bd3470c50622615cc1b2]

CVE-2026-139460: PCI/P2PDMA: Do not tear down the allocate attribute
on registration failure

stable/6.6 was fixed.

Fixed status
stable/6.6: [b06db69fbae327a02f1970bda782145c565a11d0]

CVE-2026-139463: wifi: mac80211: fix mbssid/rnr allocation in beacon data

stable/6.1 was fixed.

Fixed status
stable/6.1: [6f705b2476f29275a591c951fa42dba4021da557]

CVE-2026-139464: wifi: mac80211: limit injected HT/VHT MCSes

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [6272a255d93e8e66339f5c2ee5305f546c1c0610]
stable/6.6: [5890aacebeb017dd5592730267e0a05afa6037eb]

CVE-2026-139476: ALSA: hda: Don't free card at probe error in
vga_switcheroo handler

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [c12c5e57a4fa6e24db0b550bbe6d0acb18588572]
stable/6.6: [acbd278f398076b63dbfe36e514dda456e3deb79]

CVE-2026-139481: net: stmmac: fix TX coalesce race and div-by-zero in
XDP/legacy path

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [077ee58d951d3dc6ed4a7099db7d50de2d549c21]
stable/6.6: [dfd8793f0ce24f78548313ca653b979865b6fab0]

CVE-2026-139482: fs/ntfs3: check return values in indx_delete_entry()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [50730dfed620ed680b536b4074a3e0c55c2ee47d]
stable/6.6: [653f14944a409e272d57bdd38bb3e6a70a34e4d0]

CVE-2026-139485: wifi: mt76: mt7996: disable the RX NAPIs before the DMA cleanup

stable/6.6 was fixed.

Fixed status
stable/6.6: [b4f623e4d1794074dfda7603b611f092e22a896e]

CVE-2026-139493: wifi: mt76: fix wcid->pktid corruption in mt76_wcid_cleanup()

stable/6.1 was fixed.

Fixed status
stable/6.1: [8a707f85c3c072ad8f4b7e6042182511adbdd8af]

CVE-2026-139513: ipv4: reserve one IP ID per segment for UDP GSO packets

stable/6.1 was fixed.

Fixed status
stable/6.1: [ed6decf732b50a95d151394ae3a7d4f5a070804f]

CVE-2026-139519: dlm: validate node weights before building member array

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [c49a348d94cf52d2ac566902d2f134e0d4220c14]
stable/6.6: [844becb6f7713ca3c6a3ce31ec2d76b4e97cdec4]

CVE-2026-139527: drm/msm/a5xx: don't read the GPMU registers on GPUs
without a GPMU

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [4fc7298a83e0c4f1011178009a5f8694f641a290]
stable/6.6: [11e41ee1083eb37a8d8700cf5fb54aec36dd6f6d]

CVE-2026-139538: iommu/arm-smmu-v3: Don't rb_erase() a never-inserted
stream node

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [0a5811ca2c3cfbea4681b65875962781c3f36d1e]
stable/6.6: [9f4355d05824a6e1b2ec025869e4ca0751f80f09]

CVE-2026-139543: scsi: scsi_debug: Avoid 32-bit overflow in WRITE
SCATTERED offsets

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [f94e75275d613ce4d55f0c5320f89273c63369b7]
stable/6.6: [b5f66e51712cc6265dc331024f21817f0b2beba6]

CVE-2026-139546: iommu/arm-smmu-v3: Ensure L2 tables are visible before L1 ptrs

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [c7ca0e0d3a0434bdfc687a960e2b7818da7bda6c]
stable/6.6: [d1e85049d5d31e3f52f9bcec9ee08f5232d103d2]

CVE-2026-139553: mm/memory_hotplug: fix missing rollback in __add_pages()

stable/6.6 was fixed.

Fixed status
stable/6.6: [9188293d1f20eebf78814a0b3ff505e837bb60c3]

CVE-2026-139559: seg6: fix HMAC validation when an extension header
precedes the SRH

stable/6.1 was fixed.

Fixed status
stable/6.1: [cc408ea8fc8d19b245068f839a64bbc902b23ab2]

CVE-2026-139564: s390/ism: Zerorize dmb at allocation

stable/6.6 was fixed.

Fixed status
stable/6.6: [bc519d9522696cb66d6532c7cec0744c3377c972]

CVE-2026-139576: RDMA/mlx4: Do not allow the user to write to the clock page

stable/6.1 was fixed.

Fixed status
stable/6.1: [85062cf6186576df6fd6d24539a7c13b5ece18c7]

CVE-2026-139593: RDMA/mlx5: Set QP event handler before firmware QPC insertion

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [239334ffcc9ac80d2f4b4f63360d7183f1400267]
stable/6.6: [26abecae3cd28728039f023ffc4e8f5c2059d8a7]

CVE-2026-139597: RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to
match device DMA write access

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [92670f7cd003b186b916e5c68d413f4dac379a15]
stable/6.6: [a3974eca15e331e169bc3e7f0c8f245b5063071e]

CVE-2026-139618: bpf: Fix uninit read for helper mem args on partially
spilled slots

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7b57ef008c3ce614cc6834409144d792867b723d]
stable/6.6: [9fcabd8290fce204e64eaee33ccc99858433e82b]

CVE-2026-139619: powerpc/ftrace: Don't restore r13 during ftrace_regs_caller

stable/6.1 was fixed.

Fixed status
stable/6.1: [25bee589917b0de23a444a6542c2757e40cb5600]

CVE-2026-139620: bpf: Fix uninit read for non-fetch atomics on
partially spilled slots

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [3bec15272ffd21658436c32d7afae8ddc03a6476]
stable/6.6: [5a44b2cf31f370965905702613aa922cac2ed749]

CVE-2026-139621: bpf: Don't converge a loop on an iterator that was created anew

stable/6.6 was fixed.

Fixed status
stable/6.6: [bf70598853c0f3ab691cecf36c4197ee040b2b52]

CVE-2026-139635: bpf: Keep target extended until its last freplace link detaches

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7cfa9dffd250840395f88af843ff085664be3f5e]
stable/6.6: [601a5749fe416a406afdfdcbc37eeaa70b8be284]

CVE-2026-139637: serial: sh-sci: Unregister UART on sysfs setup failure

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [dd31dd4005a6e0f91600d9fce5fe7a3d97b9d09e]
stable/6.6: [200ae6a996e8a034cadfb5541f72c513ae31cf24]

CVE-2026-139647: crypto: qat - hold cfg->lock when accessing config sections

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [9f36d13f1fd4940fb4acf8340772a55dba9ead22]
stable/6.6: [fe51ffbd53850b58fed39f635180d8d50fe96e0d]

CVE-2026-139653: wifi: rtl8xxxu: unwind incomplete receive startup

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [9ba56547293501920a6b683e67c33220c89edcc2]
stable/6.6: [5621ad4100d5ddcc1175c52ff9b398f8fb7205a6]

CVE-2026-139657: mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_locked()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7b1a78d09f139dcc52590929e291ea08ffd52c1d]
stable/6.6: [7ebef5c55f20ab2736e2458d1b2a1ae285dedd41]

CVE-2026-139668: crypto: qat - fix active_devs leak on crypto alg
registration failure

stable/6.1 was fixed.

Fixed status
stable/6.1: [ea0f1c2cc1ae6fd6c72ff5a4489038dfd79e0dbc]

CVE-2026-139669: cxl/region: Unregister the pmem region when the
bridge is unbound

stable/6.6 was fixed.

Fixed status
stable/6.6: [399a196433d04f560d937087bb811214ebb96f2a]

CVE-2026-139679: md/raid5: reject a per-device size smaller than one chunk

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [606ac312efd708264f2fce31a4aa849549cd7d62]
stable/6.6: [2abc3d0e5df87fac0fd229dd7d50caf6d669393f]

CVE-2026-139687: cxl/hdm: Reject switch decoder interleave ways that
overflow targets

stable/6.1 was fixed.

Fixed status
stable/6.1: [3741419986003f4bb6775698d23bfb54d3e52cfb]

CVE-2026-139705: crypto: mxs-dcp - handle zero-length skcipher requests

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [a9340b8ed543893d4cfa38cf50063278e89fec63]
stable/6.6: [fd9ae5bee2555809608ca3f05fc5eadafedece3a]

CVE-2026-139708: crypto: inside-secure - Zeroize temporary arrays on
stack with sensitive data

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [aae7aa9e9c3d8dd3304602746144e83713c7d42f]
stable/6.6: [2521ec2e248d39d5c088ac195ba2ec98f94bcfdb]

CVE-2026-139709: sit: charge ip_tunnel_prl_entry allocations to memcg

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7190bb661d796b1eec04169678b8a2b69b2a4540]
stable/6.6: [b9e281e07335a1189bfa881f47c6284c8454f54a]

CVE-2026-139715: firmware: arm_scmi: Protect xfer->async_done with xfer->lock

stable/6.1 was fixed.

Fixed status
stable/6.1: [e6033f26ae258026a90c975ca81519816bf877f0]

CVE-2026-139747: remoteproc: imx_rproc: Allow mappings ending at region boundary

stable/6.1 was fixed.

Fixed status
stable/6.1: [bf46bb019cb5dc6ae9a1a75298c918957374ecd8]

CVE-2026-139749: ACPI: APEI: GHES: Validate memory error section
length before payload access

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [81ea9ce4cf69bf5925c3822c904bb7b8eb9edaac]
stable/6.6: [b73b2edcb94ed61f4e1d20697d76c0a3a7d2b983]

CVE-2026-139762: wifi: ath11k: fix NULL dereference in ahb remove when
QMI init incomplete

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [472e4e23d334fb41ec52b7a6ebee65913fb30dc5]
stable/6.6: [b39d77ade014c65bf0dc6481af13c11ec74eb8ee]

CVE-2026-139765: RDMA/hns: Fix missing CQE when UD QP use different SL

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [69d90590a35a384108ae1f0c627e639818a9b2be]
stable/6.6: [e49511495c0d05c137ac2144163720361130f10e]

CVE-2026-139793: inet: frags: bound the wmem charge of the socket
completing a reassembly

stable/6.1 was fixed.

Fixed status
stable/6.1: [e7bd918655f18b93f14e0dc37086ca14924d9a4e]

CVE-2026-139797: ocfs2/cluster: hold a reference on the heartbeat thread

stable/6.1 was fixed.

Fixed status
stable/6.1: [aa11df5f649f081067a2103cac00a88c585554a4]

CVE-2026-23461: Bluetooth: L2CAP: Fix use-after-free in l2cap_unregister_user

stable/6.1 was fixed.

Fixed status
stable/6.1: [2579fc4bff8a68033e7d387ea9e9f429be9d4a02]

CVE-2026-31573: media: verisilicon: Fix kernel panic due to __initconst misuse

stable/6.6 was fixed.

Fixed status
stable/6.6: [a8a3df1923eba54ca9dd5cd174e2cd31381d4687]

CVE-2026-43042: mpls: add seqcount to protect the platform_label{,s} pair

stable/6.18 was fixed.

Fixed status
stable/6.18: [59107ae378c2682c818462ea42deeb0be9e8e61a]

CVE-2026-43500: rxrpc: Also unshare DATA/RESPONSE packets when paged
frags are present

stable/6.1 was fixed.

Fixed status
stable/6.1: [f385dd9eeaca32ec618f0b881e44dcecfb97c507]

CVE-2026-45903: bpf: Fix memory access flags in helper prototypes

stable/6.6 was fixed.

Fixed status
stable/6.6: [6772f2d842d65f876a6d021c5c04bfb53643cb30]

CVE-2026-46153: 8021q: delete cleared egress QoS mappings

stable/6.18 was fixed.

Fixed status
stable/6.18: [a7b2798ad0f6bdbcdcc99d70bd3c931a62e2022b]

CVE-2026-46282: iio: frequency: admv1013: fix NULL pointer dereference on str

stable/6.1 was fixed.

Fixed status
stable/6.1: [3d43fa6ea30c607ae84c9f5a22acd0e49c4b6a3e]

CVE-2026-53091: net: pull headers in qdisc_pkt_len_segs_init()

stable/6.18 was fixed.

Fixed status
stable/6.18: [7004a99dc62641a1a3567332625ac23eb9595cdf]

CVE-2026-53178: staging: rtl8723bs: rtw_mlme: add bounds checks before
ie_length subtraction

stable/6.1 was fixed.

Fixed status
stable/6.1: [432fe027a9da6c704e84c80fc91dbc5f36492293]

CVE-2026-63805: crypto: nx - fix nx_crypto_ctx_exit argument

stable/6.12 was fixed.

Fixed status
stable/6.12: [256bcb6bb0fb0fce128a069b414bf78a3b239e4c]

CVE-2026-64424: netpoll: fix a use-after-free on shutdown path

stable/6.6 was fixed.

Fixed status
stable/6.6: [d785d79a1a197ac0cf0a2aa130acc3f1575ce44e]

CVE-2026-68107: drm/amdgpu/vcn4: avoid rereading IB param length

stable/6.1 was fixed.

Fixed status
stable/6.1: [b4e4e89df28572b1f1021838a115d08c4fcb7d1e]

CVE-2026-68290: rds: tcp: unregister sysctl before tearing down listen socket

stable/6.6 was fixed.

Fixed status
stable/6.6: [fa4bcf678db502494394d242335da5df21873076]

CVE-2026-68470: wifi: mac80211: validate extension-frame layout before RX

stable/6.6 was fixed.

Fixed status
stable/6.6: [f09053527a05434f0f9d29d5c3e4ccf2f7f6daf3]

CVE-2026-74752: sctp: validate cookie AUTH state before use

stable/6.18 was fixed.

Fixed status
stable/6.18: [7f2d730c8c353b78415a1ec10b2c9504da13721a]

CVE-2026-80862: nvme-tcp: fix usage of page_frag_cache

stable/6.6 was fixed.

Fixed status
stable/6.6: [825293d1b8602912919b0d250a08c08b8871684f]

CVE-2026-89739: usb: dwc3: gadget: Fix use-after-free in
dwc3_gadget_free_endpoints due to race condition

stable/6.1 was fixed.

Fixed status
stable/6.1: [6a0b07d34762e897a9f021af800f9c31f6257068]

CVE-2026-89899: media: cec: disable delayed work before freeing an
interrupted transmit

stable/6.6 was fixed.

Fixed status
stable/6.6: [37c32a91cd0966546e463297ae0f32503041c72f]

CVE-2026-89935: iio: light: apds9306: fix PM reference leak in
apds9306_read_data()

stable/6.12 was fixed.

Fixed status
stable/6.12: [170cab04b01c3dbd072259e367b7ba6ad5c97ca3]

CVE-2026-90027: usb: typec: qcom-pmic-typec: disable cc_debounce_dwork on stop

stable/6.6 was fixed.

Fixed status
stable/6.6: [dbdcb2e6cb5f48ffa369a62925acb86f94ffd030]

CVE-2026-90030: usb: dwc3: clear forceRM when issuing EndTransfer

stable/6.1 was fixed.

Fixed status
stable/6.1: [65800788b7674489617375a24664acabf8941614]

CVE-2026-90129: virtio_balloon: quiesce balloon work before device shutdown

stable/6.12 was fixed.

Fixed status
stable/6.12: [bf10a77a03a022f6eaecf568aa8d6c2ede889bf0]

CVE-2026-90220: ALSA: seq: Don't leak the extension cell pointer in
the bounce payload

stable/6.6 was fixed.

Fixed status
stable/6.6: [6ab135d9948c9a861c7dbf59ef61748f5e711fcc]

CVE-2026-90237: netfilter: nft_ct: move custom expectation support to helper

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7191bc4054fb197669a6081103f85e340c5e4c22]
stable/6.6: [1b586e4c5aeb0590711cafe9e83aacdaf1b6a0ef]

CVE-2026-90373: wifi: mt76: mt7915: clear wcid mask under mutex after
RCU pointer clear

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [4533d61913132a3df65225e7070fc0b5ca8cee53]
stable/6.6: [65ba1c83e4afae0bb1dce7f5c74df3732eb84548]

CVE-2026-93044: bpf: Disallow interpreter fallback for arena-related insns

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [8914fe6db35d47af045797289817ce870d047194]
stable/6.18: [ec1aacde17be82f933f67fc6c806433b54f579b3]

CVE-2026-93135: bpf: Reject programs with inlined helpers if JIT is
not available

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [80ba4e88d4f1d1b360ef419ed67e4003e39e115a]
stable/6.18: [2bc71210f6350fed57774d5df2f698a10f323943]

CVE-2026-93270: bpf: Disallow interpreter fallback for BPF_ADDR_PERCPU insn

stable/6.12, stable/6.18 were fixed.

Fixed status
stable/6.12: [87d068da500d7002c85ec0e59cc3334f518f026c]
stable/6.18: [9c2ac1462dca17c3de3a65d4396d5c8698ad8203]

CVE-2026-97975: Bluetooth: hci_sysfs: Fix NULL pointer dereference in
device_del()

stable/6.1 was fixed.

Fixed status
stable/6.1: [deaa87f909e40ef5231f6ded39cf01ff9e89d69b]

CVE-2026-98284: netlink: do not free nlk->groups while lockless
readers can use it

stable/6.18 was fixed.

Fixed status
stable/6.18: [8be91d7073f079fe083e975116122e94f5ec4e5f]

CVE-2026-98310: drm/xe/shrinker: Take a runtime PM ref before
shrinking non-system memory

stable/6.18 was fixed.

Fixed status
stable/6.18: [eeae65c18e1888e4ef8ce40534fd010071c2f39b]

CVE-2026-98353: RDMA/erdma: Use IRQ-safe XArray helpers for QP and CQ tables

stable/6.1 was fixed.

Fixed status
stable/6.1: [8f1619c8c4c8a0b527d214be094321f0e4864f83]

CVE-2026-98427: net/sched: codel: bound the dropping loop per dequeue call

stable/6.1, stable/6.12, stable/6.18, stable/6.6 were fixed.

Fixed status
stable/6.1: [6c827d04ba5948a0f80fc25f668e9ab9253c84e9]
stable/6.12: [03020043996a0ad47c4d0710707c79f9fff9df92]
stable/6.18: [ed745a8f0c8a4bacf67d6ba4eb0b5212463fee9c]
stable/6.6: [ca0c7381bd8cccae45621bf3a880a772963bd9b1]

CVE-2026-98558: net: flush skb_defer_nodes in dev_cpu_dead()

stable/6.18 was fixed.

Fixed status
stable/6.18: [7993d9d10fba2b3e50eb22bc7bb2b4c9d4f5697a]

CVE-2026-98570: net: ipv6: keep room for the mac header in dst_dev_overhead()

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [3496b4a54d85cb7abbb0bd2affaba1bf7063ff3f]
stable/6.12: [f1f29cabfed4f4e1f2f54b5417b687d7be4f10d6]
stable/6.6: [bd22cf656d220aeaaff94e461f8eee42daca7b76]

CVE-2026-98598: ipv6: Prevent rt6_insert_exception() for dying fib6_info.

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [2ac94a62ccf6477e6d26da75721f3cf799168231]
stable/6.12: [4678c9d4ecd139028a3f7a8ba3ae59997bcd05da]
stable/6.6: [5b3542c6ff498a1cdf940b346c82e624e7f32554]

CVE-2026-98788: futex: Fix private hash use-after-free on resize

stable/6.18 was fixed.

Fixed status
stable/6.18: [f4446ad7a5caeafda1830481470e23b8698a2856]

CVE-2026-98834: mtd: core: avoid double-free of OTP NVMEM device

stable/6.1, stable/6.12, stable/6.6 were fixed.

Fixed status
stable/6.1: [1ef9c422977834cf31b6c13e0dc5e25a45487003]
stable/6.12: [c6d5bd17843ce8b9b473800b64f4d76ea3f5f534]
stable/6.6: [0f21b82b9730296aa0d47ed7f51071d6f5d774f2]

CVE-2026-98959: btrfs: fix xattr replace when multiple xattrs are
packed in the same item

stable/6.1 was fixed.

Fixed status
stable/6.1: [1910fe264cd4ad0ea2e1b5fae7e109a6195f8512]

CVE-2026-98996: fs: don't silently unmount busy mounts

stable/6.6 was fixed.

Fixed status
stable/6.6: [3c849a7a313d8df26c0daacc5d3cec6cf12346f5]

CVE-2026-99275: smb: client: reject short SESSION_SETUP responses

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [ec1d86a69a992d82db8800fa52b963bc79078b01]
stable/6.6: [7f9e7f36bfe7b71998c88fa5ff36b55607e1cfed]

CVE-2026-99342: KVM: x86/xen: Enforce 4-byte alignment of vcpu_info registration

stable/6.6 was fixed.

Fixed status
stable/6.6: [69d12ae0e4fc74bbac8e0c3d352124855a8ede0a]

CVE-2026-99349: rxrpc: Fix lack of short-send handling in
rxrpc_kernel_send_data()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [e3b121e4ac88fae44ec6efe87ad8244dd11e97d1]
stable/6.6: [97a8b396ad6a10f7c7bd985d5374b2c1246228a5]

CVE-2026-99382: smb: client: reject FIND data areas that run past the
received response

stable/6.1 was fixed.

Fixed status
stable/6.1: [fc362fe6ee51d7d3fd23dce3c0d31e54915d3b20]

CVE-2026-99383: smb: client: reclaim credits for decrypted reads with
no matching mid

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [aa22c13ac2ccca0f91ea34bd2178c4dd3b89d526]
stable/6.6: [7860255af9cb6b0747acfd6ed9a8f32e48b89ca8]

CVE-2026-99467: media: marvell: mcam: stop DMA and cancel s_bh_work
before freeing DMA buffers

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [2699d77b6c1e26b4ff9a928e51019417423a170b]
stable/6.6: [b78e0f8de31812612ab6a83ec24dba8e727756cd]

CVE-2026-99506: mm/hugetlb: fix use-after-free of a new anon folio

stable/6.1 was fixed.

Fixed status
stable/6.1: [eeba4a93b183fbdd6eccc629fedfe8df5ef7f71c]

CVE-2026-99542: ksmbd: deny access for an empty DACL instead of
granting the request

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [348962314abcfb95aac6bd1c5ee5c890bf341604]
stable/6.6: [d6e6d717b92b96010c9843ceb3c99157a9ec904c]

CVE-2026-99545: driver core: take parent lock on deferred probe

stable/6.1 was fixed.

Fixed status
stable/6.1: [5ba805c33ae0893efbdd329ad06131a0062c868f]

CVE-2026-99573: KVM: arm64: vgic: Stop the target vcpu when disabling LPIs

stable/6.1 was fixed.

Fixed status
stable/6.1: [8824385bbc5ed3ff78d8c874324e126c119b9934]

CVE-2026-99601: udf: check the unallocated space table when it is loaded

stable/6.1 was fixed.

Fixed status
stable/6.1: [0c9d1e763cf2b696693c3d9e1fa6c8f25eb6c263]

CVE-2026-99634: mptcp: do not use Fast Open on MP_JOIN subflows

stable/6.1 was fixed.

Fixed status
stable/6.1: [38c1bbe1821eecfc40ae72a9379fcc4af8197d1f]

CVE-2026-99636: net: reject a negative TCP header offset in
qdisc_pkt_len_segs_init()

stable/6.18 was fixed.

Fixed status
stable/6.18: [de11b2421dbce0f1045a80a620cb6c56bb0978e9]

CVE-2026-99643: khugepaged: fix readahead lock inversion in collapse_file()

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [1e3832ff4bfa248f345c006ddbec2c66102a6a5b]
stable/6.6: [ab88e683705ef55f4b72c8084b2a38fcd99fac2e]

CVE-2026-99665: mm/khugepaged: preserve dirty bits when collapsing
PTE-mapped THPs

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [7744131d5e33e994bd101304acc272b7583d297a]
stable/6.6: [d2d432ebf4fe7e0d316be6946f906f830096f740]

CVE-2026-99679: xfs: refuse a pNFS LAYOUTCOMMIT of a range without blocks

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [e60cce7474869e778b0a805a594fe4093d4eb239]
stable/6.6: [2a7387e8a6bb76d3ba8417495ba7d4700c11024d]

CVE-2026-99701: mm/ksm: fix userfaultfd protection during merge and unmerge

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [eacdf038ba20034236d7e597fd62dbdba09838b0]
stable/6.6: [6231451bff59a5944616b53309ec11999e48781b]

CVE-2026-99809: vfio/platform: prevent read-only region mappings from
becoming writable

stable/6.1 was fixed.

Fixed status
stable/6.1: [decaec1e0cf10fc3484e8ce3bc36cc7cef96940d]

CVE-2026-99810: vfio/fsl-mc: prevent read-only region mappings from
becoming writable

stable/6.1 was fixed.

Fixed status
stable/6.1: [1a1a44d4da6c936421b849a84a42eaedbbe85b84]

CVE-2026-99818: fs/ntfs3: do not mark frame pages uptodate on read error

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [3cdb780cddb811a9e70983bb502b9f68a363c899]
stable/6.6: [6104b7c12a99cb32ace364e25867a488f7e2dbe8]

CVE-2026-99831: apparmor: fix profile leak when a policy load fails

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [0d9f58ac13c92723cd3907deb0acc357ee4a3317]
stable/6.6: [6ccc653c7e95f02e1e271f26c6d3bc80f264ab6d]

CVE-2026-99881: ALSA: ua101: Bound packet copies by the PCM buffer size

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [f10fca7eb4f06e3192fffd127e3f71a2b5d02294]
stable/6.6: [34b31a7e1c6a52a7e6d6bae21fb0f85ae3a30af2]

CVE-2026-99928: mm/hugetlb: don't clear the resv_map of a VMA whose lock is held

stable/6.1, stable/6.6 were fixed.

Fixed status
stable/6.1: [16481e77deb2f6ee0e275c1b6e359f86911caf4a]
stable/6.6: [fe4a5332c9310fa813e87a6d3eb0d60d9e6e8f19]

CVE-2026-99939: scsi: ufs: bsg: Complete the job on error

stable/6.1 was fixed.

Fixed status
stable/6.1: [91a5c0131cc0235308994c4fd9fcd051ca3b61a4]

Regards,
-- 
Masami Ichikawa
Cybertrust Japan Co., Ltd.

Email :masami.ichikawa@cybertrust.co.jp
          :masami.ichikawa@miraclelinux.com
