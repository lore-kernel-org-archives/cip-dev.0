Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.220])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10266.1796289635223227370
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 01:20:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0002 header.b=o9kpUU3x;
 dkim=pass header.i=@fpond.eu header.s=strato-dkim-0003 header.b=aVE+pcu1;
 spf=none, err=permanent DNS error (domain: fpond.eu, ip: 81.169.146.220, mailfrom: uli@fpond.eu)
ARC-Seal: i=1; a=rsa-sha256; t=1796289633; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=WvW/jDzb6eNT+0uDj8czGilZMv9FdRRVHaliPyz6Sb3xOLzmqoiqqtz8jDe+4zMC0j
    CvgML2tBV+8ZL/9eeKEUH/QSa+QU2NEA14Umk9YhNVb6HqeaZcVnT3/yTzKAqZ2Ua4qN
    45kjsxRTEX9ocHIFfUJuyqijh7l0MvOI4mQKYgQCqvRaDAS0ocqejUy7HRCrOuEGD/ID
    2pgSSs9AWT6geVGfesfbAwOs5Xj9PEzppYjoL3wUK9jLU4FcA6ZcpSjctsTpjGm3q9Om
    yPqa7I0vW+vnfFBRXatXI3Ti7HGnMZl9/1dTOXKFZxPB25hMwp2rUZxy/wJFwQ1pl/tP
    uyDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796289633;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=Q5wRpA/zJOsB4ekMX3E+lfTbAXL9hxi5QYCl/8pDvm4=;
    b=VeRnrI5pevNit3Hzb+H8fiel7IZAltRDqAiqMIcEGnLqs3VwxK6rE+T43dBI5oRaAO
    wkyS4F9e70iOCHqOOCDeZjHbf8US398q6WuW7heq1Ree5toJYKScbIYbSZF9AdfqDtHN
    8FMsSuywJjkOHsCtDMAcAgPyYWK5eUWB9cPN/vWZ7hUzJX6zFKRykEn0px6LLmJsInPs
    igTHXjWmk96eG+oFGsbd95JwKal0JEErzachNIxs5w9KTVp9JhrKB2Xjmk52Gpeeup+O
    bkCuoyZTa0RRhnwwhiBbV0Z8NIa5IxL8pMzY1MvJR0hPB0z5acfB2LLCtCShASnhVAPV
    xfBg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796289633;
    s=strato-dkim-0002; d=fpond.eu;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=Q5wRpA/zJOsB4ekMX3E+lfTbAXL9hxi5QYCl/8pDvm4=;
    b=o9kpUU3xO1M6kvY0KIKj3ATROk4YtrBofRK72yaotJyNBgg/ivYhvOie4myhompbb4
    w6iWGgJbQxJrz0wgwyWX5GaVt+ahdM9YwyxCE5HjUXDA311qK1jx3K6oKiSfneheN33e
    yIom+ZGc1mZESoDLgal1CBfC2TqMMwlIwpj0Wut2rfFb2ZdLxO/TMUNIkehKVTvCdcui
    b8JEqmztMJ9pRBdWTnDNrxvPCHEs9iqsMaBQXtaHnopplG45J2ImoqLxvTAnlUS4d6Wu
    cxr7p7+isOTJqk/7byTD5QUtoJ1olAKgBpX7M8liy/+j/fmvgt7pebmEZ03ziZ7LVZVS
    T7qQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796289633;
    s=strato-dkim-0003; d=fpond.eu;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=Q5wRpA/zJOsB4ekMX3E+lfTbAXL9hxi5QYCl/8pDvm4=;
    b=aVE+pcu1s1khugSFFOG5prihpoRrN3rjGPzMcgauwGCyps8kEZHpiJ47ZEz0VOPiDp
    R2wsdJDX4KuRDDnR5ZDA==
X-RZG-AUTH: ":OWANVUa4dPFUgKR/3dpvnYP0Np73amq+g13rqGzvtHhj3fsqaRNGvj/OPg=="
Received: from open-xchange-core-mw-gw-21.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.3 AUTH)
    with ESMTPSA id z81ed22B39KXTib
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 10:20:33 +0100 (CET)
Date: Thu, 3 Dec 2026 10:20:33 +0100 (CET)
From: Ulrich Hecht <uli@fpond.eu>
To: jan.kiszka@siemens.com
Cc: cip-dev <cip-dev@lists.cip-project.org>
Message-ID: <2110889743.172785.1796289633420@webmail.strato.de>
In-Reply-To: <CAODzB9r03qR=fHUnrrcttpwMD+ygJnwB5LXNE6=hBZMLD4=9tA@mail.gmail.com>
References: <25b015f1-5f6e-4793-a63f-e598f22b5c0d@siemens.com>
 <CAODzB9r03qR=fHUnrrcttpwMD+ygJnwB5LXNE6=hBZMLD4=9tA@mail.gmail.com>
Subject: Re: [cip-dev] CIP IRC weekly meeting today on libera.chat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 35668
X-Originating-Client: open-xchange-appsuite
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 09:20:39 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25293


> On 12/03/2026 9:27 AM CET Masami Ichikawa via cip-dev <masami.ichikawa=miraclelinux.com@lists.cip-project.org> wrote:
> Sorry, I'll be absent today.

I won't be able to attend either.

One question I would have wanted to ask is when the last 4.4 is supposed to be released. Is it this month, i.e. the one I'm working on ATM?

CU
Uli
