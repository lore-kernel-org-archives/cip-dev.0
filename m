Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70566.1797234515535260710
 for <cip-dev@lists.cip-project.org>;
 Sun, 13 Dec 2026 23:48:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=Au+/Oqgf;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1797234512;x=1798444112;bh=204DTkdTe4AIK1o23lOSURyfPsr2u3L0Axz/m
	mokh1g=;b=Au+/Oqgfru6cfj0cW0+e2IBHeFRNa/Wvd2QOfszaZTH6OBys1vHev6mvhLWkTIpAuae
	y6bgu104yV4q0DUZ6HPJnltDHSIHMHyTF3URNqOn1kE0Q18pqVSw0y+FJds43vjhKbFYNP0bMujv+
	AIrzDWAwntda4zQrnVQ563V89Enmm4Tao3pGoIlqYMsZtf6+rX6e/4x9Y98RWIhBMAa6NM37FjVLk
	5rQewyMTxoUtJ2PHX4FyTeKAS60goC3TvRIWT9WZoeZ1Q6XJOaSDrFHkWknYW6tlf4JozhPVoxs+6
	DFPZuh6JFucmRjL3Ja1upMaJT0tvqL5ZCiGeRwFbsRQQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6BE7mVFl1159344; Mon, 14 Dec 2026 16:48:32 +0900
X-Iguazu-Qid: 2yAc0F2nhIzN7aYpZn
X-Iguazu-QSIG: v=2; s=1; t=1797234511; q=2yAc0F2nhIzN7aYpZn; m=L3lG+o5SskigGorZBEted0bGGZzNyz1N90ZpZT3Ej/E=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jnsk72G3Tz1xnk; Mon, 14 Dec 2026 16:48:30 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xl4niF/XEE5CFLQvebSyBxP+NPkXqaWdGhlIZyVLsZt8TMLtIvi0z1TBAwb91Du10hX7luk83/4XCKbJvTf5o9YtaOrgNpFfYHQ/Bond6ecoCSKzoUzSg3HAGOznbbJss+GvKbl5yszxDRsMLQgLCbOmaEdyi60ogUyj0qvvHcoHIIeLhFv2BH+/BnTPc1DyjFkSRETXDkcnnwkPpjN7JnUFdgoVOFWrJQWl74QbDvQU9DtGp+l29p2kJ1DpdtCdWCGkXPUbbUSNFBjPLh4pacCHTfe4kTfWWXhybNi5mxn/wnllVtw2Xcsfg77/+3RkEoj8CFppsqjSz39PeUKFCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jpUgDQttEpkiuEoSe5MtZPCvjJHb/6Q2LlB6zv4IoLo=;
 b=KU2oEFOOEu45EVxFRjd+E8y1VlGwVmgiA5828lOYsdJG7/VPNBCFtIITqjOWe1imPJJ+DYBv+x4BsKl795ZfcTNrqRjeau26qjWRv5EaoaHbolclxVz2jM6SiHARwJWTRgPZDH1HVH2NdJtz6i7gUV7KB2bHK8LI0EPcz0rtFfjh6yr6xfMVJj9u9z5cYyCWMbT4pwzVrlvJMLHnTIwOa0oqyTVNlcklNrCJuVb3TagIoHPSX7WX8Ystxx96qIsrOIkwOfaTeY0CWyzhHwFHVDFAcVFc0z9fJczEcrh4WywlWFaBnx+wJ9EY2ItFcHgoKTISWbOGilsmN2BhvjOgIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <pavel@nabladev.com>, <cip-dev@lists.cip-project.org>
Subject: RE: [cip-dev] Patch review improvements
Thread-Topic: [cip-dev] Patch review improvements
Thread-Index: AQHdeBt38d8evhOJBUKGzCoN6Q+GKbdcS3Lw
Date: Mon, 14 Dec 2026 07:48:28 +0000
X-TSB-HOP2: ON
Message-ID: <TY5PR01MB134997D9C0987860049DC35DAACD502@TY5PR01MB134997.jpnprd01.prod.outlook.com>
References: <av7hL4LCGQKBZa52@duo.ucw.cz>
In-Reply-To: <av7hL4LCGQKBZa52@duo.ucw.cz>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY5PR01MB134997:EE_|OSBPR01MB16290:EE_
x-ms-office365-filtering-correlation-id: 0e2198e1-1c1f-420f-dbcb-08df59b6a46b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|6133799003|3023799007|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: ITzxHpuSlrZ1L47GmBz7PMm87duQovNQNFh78jZRxsbwyixJF65F4+9Y3H9XPpI5jjCViwYPSglTJ5ygrJAWBvkSk0fWfGUbppaLo3diTfop9IJaXmovaJ/blWKz/W4peBpaWoWt0Atwn4p4A8P4ogsGQmk53kSR9r31Hp8ldWyg0/Sayccvh+IG+BHs7tswd3h6O9ZsTXTE7qACl1qN01SNM6R+v7EnRQ1nxKLqlawSsXxHVKIRTLR7+je+aWCHuCBEdds5XIIznLyOOVLB2L2133SQzuxhEK1e0V0krVqSQZjVDxywk0X0Z6rtA1RAIPKU2zc5X2LVLxSa0MmvdM/Gu6OYQTG1t7YOybztJXWI25uqaUislrkTyINzxhTaG7spEB4EzTDwSwQTB7miDoQ5+QattcXVvgAOcPpIZDxtMkBrRWJ8joweeLg7928iNzogN0Gqw2QSTM21rhAZEiTqlmntVuOHLaUT8hrx/N2igk58g2RTU2AW5gzsM2WEaiI26ZPgOr/dWAHhEIr+/2Ffds431wOdMc+4X7o7xkRXRGeJrhH8EsaBghX3YI8bvLg37jVipT2HI+cryeGb5dJsXz70vu8ZLOnOkinrUp4q138nYawqxJopeVPcvRjU+bWtjFC3rlqUY80frt66VmDUP0RqcWvayx65W+Fqr5T0BxIaAucr56ZcIhrzRmP/T/Boh/VmnaBqXrYfi7nhB6HFhPqajJh1rt2+jDV0jjQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5PR01MB134997.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?dStPd0ZiQUZYb2FPVjZoa2VRV2JVU3JlUUwxb0lOa0VoOFpTMW5wck1o?=
 =?iso-2022-jp?B?N09RYzNEZUtNNTcrZVJkY0tzZFo5aGVWRW14STVnYk9CK2FIWCtEeng5?=
 =?iso-2022-jp?B?ZVRLL2NCQ0NWMzd5THdUbisxRHN5U3FSS0F6SEJURmFrSG1yMjNBZEc5?=
 =?iso-2022-jp?B?aVArWHdCV2M2QmxLcHNVbmMxZ3hma3plTnJ2WEpVamh5OFVtb3czUWtv?=
 =?iso-2022-jp?B?cGtOMENoRDVZWkxEUGZQek81dlpScFhtSVQrbmpGS05KUGROcnJqVUR3?=
 =?iso-2022-jp?B?eTJTZWZNMXZncnBxa2hlQkN6R2wvMU5tUGxuM3JiaEhNcEdidU9Sb29I?=
 =?iso-2022-jp?B?VTBwMUpJVldvam9Td3ZBRkZBUGpROExyVmZwS04yKzk4c0daOXlDclYy?=
 =?iso-2022-jp?B?dWFUVnd4NlJBZVNya1BPVVdPVGloVTF3SVdSQ2F6N1lUVCtmTk9nZFBq?=
 =?iso-2022-jp?B?TjlSMkRweHV1SzhoS0hGR0dXMkNlNHFPOVpxeGpOb2NaQjdYWXhxa1Yw?=
 =?iso-2022-jp?B?UXZUeWF4V0svY0FUcWhyNllESWpobVI2VjBzUHYwNDJYd05SMnJza0hQ?=
 =?iso-2022-jp?B?ZG9KTjdmakNMYTlVeldpYzlmV01hZXR3ZXVKODR0NWhsaVZZbkt3bWx4?=
 =?iso-2022-jp?B?cVh2aklLWkRrNzdxWkc4S2NOWnhnNk9LdHJpNmJjNGRiZlRGSlR5RHJF?=
 =?iso-2022-jp?B?RmVHdGpCTVUvZ3V0Vmx3QVBTTlp4aXFjZFhQU1poaVRpZHpnWlp3Zy9I?=
 =?iso-2022-jp?B?UGFyaVNWc1FhbXEvRm9RM0dnZGd3TU9uVVNZY01kR0JHTklOWXlPb29N?=
 =?iso-2022-jp?B?YjlpYkk3Z2tCRFZTSmRMMFRocnVSUW5PRjNPbVpDS25tU2t1ZTJZdkpR?=
 =?iso-2022-jp?B?QUEzck5EdC9iMnpIc1FoaWpLNEpnS1NIRjkwNExKRzJKZHJFWktxaHNp?=
 =?iso-2022-jp?B?bHJJa1k1enJQWW5YWWhwTXIxQkowSHpGcDhZZEFVaFhSSVFkUW5lMmtl?=
 =?iso-2022-jp?B?Uy9lRjJjeFNob2ZuMkY2Zmc4VS8xMWFCRWFqelA2bTJlR3AvY2JoRUZS?=
 =?iso-2022-jp?B?M0VwY0tmM09CVVVWRWw2NDFYSk5qT01qdUhUSzdraDRFL1czRHVvZ1ho?=
 =?iso-2022-jp?B?ZXZGUDZWNmFwdUpLbzlOZ3N5VUR3OS9kblBEYVJQSXhNc0c4anY5ZVp5?=
 =?iso-2022-jp?B?M1dWWEZudmNlYko1M3U5dmJqalE3bEV4LzZMaFpSc04rcXhHQldHczd4?=
 =?iso-2022-jp?B?V1dpVVBXTXlmUXhnMDdjR20vbStHVXFPNUNnaStFZ05KaUVJMVU0UXMv?=
 =?iso-2022-jp?B?anVJRFhvSEdJbVhxUExYK1VaWm9hNjF0WFVVZEZLaWZYQlBaZEdRVVN0?=
 =?iso-2022-jp?B?V1RjSEZTTHJXVEtZY1JaZ2o2eFJOdFdmZVVOd1huSS9QcDJZT2ZXRGRM?=
 =?iso-2022-jp?B?eGEveG1TckdqWkNoMUlNTlp6UEcrZUI3WERZU3cwbmU0ZnlFOTJOWGlS?=
 =?iso-2022-jp?B?SkpFNjNwN25Ea2M1Sm53NjFzMHhXbzF4SDdkNmpQOGNPRWlXMGV4cE1R?=
 =?iso-2022-jp?B?QUV2SHptSFUzckY2VlNKV203eC96MHNzcWNDUHFkSnVTTDlNcWoyWFpJ?=
 =?iso-2022-jp?B?MmQvNy9oZk5OQkkvdHFCbnpoYlpuVzk5OHVTeEo4OVJHMy8ySHRMcXI1?=
 =?iso-2022-jp?B?QTVHa04zbmRNNVlZM0toSUo1Z2Z6K25Qemc4RGI4RGFvMk5ITCs5U09t?=
 =?iso-2022-jp?B?NGlNSnI3aFpnNndvdzM1QkFUM2tvaE5Bdm5TbEZDMklxVXByMUwrdk5h?=
 =?iso-2022-jp?B?TjJjVHRWTHVPRFZCOXYrMHBEUVlJT0ptcG5tb1orbUsxSGcyQ21QaUxn?=
 =?iso-2022-jp?B?UGZjUzZDQStxZmdra1BwOTJPaFo5bmdERktrZzMyRUljRFRIUkZjQUty?=
 =?iso-2022-jp?B?d3FRcW5iV2dxUzdwK3J3anJ3alMrcXplYjZqaVlEUHp6UzFJZmVkNG5I?=
 =?iso-2022-jp?B?QU0ydXBzaUdnR05Fa3dLNDBYRWhpTVMrQlFET2VCNnoxV1FNbXZ2a0Jo?=
 =?iso-2022-jp?B?QVp1ZlV4SWhPdWF1dDcyMzAwVjdTV0Z3Yjh6T1JIVFU2WTVRcks4SWlw?=
 =?iso-2022-jp?B?ek5KSEdoYWJuZEF0dHRaNFgzQTBFWVRhU3VFc0czWlIzTDFOQkl3QUF2?=
 =?iso-2022-jp?B?ZG1MdzNOaUlzZWRUOGhYS01uK1h5dS9ZTUF4Sm1JZGd5VjlKUUI1K1Rq?=
 =?iso-2022-jp?B?dS9HZ1NkcDlhNXlJcU56cE9DU0c5Um5rWkFObVB5NVFrc0pKZlpvZE4r?=
 =?iso-2022-jp?B?TE5JUEVVN0tBZWlXZDBSV2dNTGQvaWJRdG1ONHdHN0pvblhZRnhxTFlz?=
 =?iso-2022-jp?B?MEx4dHZnNEtzb0lHTzhvUTh2ZTVIWWU2NEpiZzNaWmF3RFdqaDVBSTFQ?=
 =?iso-2022-jp?B?U3RpeXNNU1ZsUWxnTVk2U3UrNCtXSTdUTUJwR1l0aU5rMVBQaWR5N3Uv?=
 =?iso-2022-jp?B?WWZXbkZ2WjdicHVrMXBrcGdaellVS1laUmVxRTRaaUpIRFArWWhGSEFF?=
 =?iso-2022-jp?B?cDRqb1Rjcz0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Wi4RJJBFggAFQzX+BlxBT+IPDHQu8j4lSsXvaBL50L7XRGz9Bn/W1zLKd6Lv2Q6zLbbFTWTjj4LphigcbdlWFft1InRnnfdfzLlWQO4bIK0o78dOxby1wOH1ZTbj2sGHz12GgdICrXYQ2N+AkJkST2w8vPzpm9UDvXHRTk87nHeR+/8RiY0PeFCoIPjBD9mY8Yb7QC372J12Fnxx8ItXM/GcT6RjBrj3mVXRHcexloGnArpJFlAgdQhaDHoUkK86uXRFIKRqVULxiZm0pM7kozRmQEV19vjlHoyWx9/0i8jTTKvDGti4yGGoGh/KfcGD8WEEEm5VYemEk2rgHqfVCA==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY5PR01MB134997.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e2198e1-1c1f-420f-dbcb-08df59b6a46b
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 07:48:28.7258
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DIf2LDidQkug0ngdG6DuV97rEaSY3Sqzexyzm6pEpE8/XKqPGvR0NErkM3DvXPGIqKZPmNv3GvFJ7aBFRds8U8A1cXH5Syf5VJCh4Q8SL9buYl2TqtNkAZDMFo5kbJS3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSBPR01MB16290
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 07:48:42 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25368

Hi Pavel,

Thank you for your suggestion for improvement.

> -----Original Message-----
> From: Pavel Machek via cip-dev <pavel=3Dnabladev.com@lists.cip-project.or=
g>
> Sent: Thursday, November 19, 2026 8:45 PM
> To: cip-dev@lists.cip-project.org
> Subject: [cip-dev] Patch review improvements
>=20
> Hi!
>=20
> Stable kernels work like this:
>=20
> There's upstream commit, and there are -stable commits. They reference th=
e
> upstream commit in the first line of changelog. If upstream commit is rev=
iewed
> in context of 5.10-stable (for example), and diff is same as in newer -st=
able
> kernels, it can be assumed commit is okay for those kernels, too.
>=20
> There are "bugfix" and "dependency" commits. Dependencies are often
> marked with "Stable-dep-of", and don't seem to follow stable-kernel-rules=
.
>=20
> Commits in -stable have order, and it is useful to review them in approxi=
mately
> that order, because similar commits are often grouped together (fixing sa=
me
> bug in 10 drives), and dependencies are often just before the commit (use=
ful
> when stable-dep-of is missing).
>=20
> In past, we could snapshot 5.10-stable, 6.1-stable and 6.12-stable stagin=
g
> trees in time of 6.12-stable release and get patches to review. In 2026, =
we see a
> patch hitting 6.12-stable, but hitting 5.10-stable after a delay, so that=
 we review
> 6.12-stable version of a patch, and only after that corresponding patch h=
its
> 5.10-stable tree, leading to repeated review.
>=20
> Current scripts I'm using produce output like this:
>=20
>  |e4ee79fcb 1bc953 .: 6.12| comedi: quatech_daqp_cs: Fix sanity check in
> interrupt handler  |65d5bd36a 1bc953 .:  6.1| comedi: quatech_daqp_cs: Fi=
x
> sanity check in interrupt handler  |6944f2bfc 1bc953  : 5.10| comedi:
> quatech_daqp_cs: Fix sanity check in interrupt handler
>  |d814c51d3 e90d05 .: 6.12| comedi: das6402: Add sanity check to interrup=
t
> handler
>  |0ee3cd2f4 e90d05 .:  6.1| comedi: das6402: Add sanity check to interrup=
t
> handler  |a866a62fb e90d05  : 5.10| comedi: das6402: Add sanity check to
> interrupt handler
>  |93e91cbf7 8dda63 .: 6.12| comedi: dt2811: Fix sanity check in interrupt
> handler  |8d212cb9b 8dda63 .:  6.1| comedi: dt2811: Fix sanity check in
> interrupt handler
>  |84d53d6f5 8dda63  : 5.10| comedi: dt2811: Fix sanity check in interrupt
> handler
>  |bdbd9d5c9 f876cb .: 6.12| comedi: pcm711: Fix sanity check in interrupt
> handler
>  |d7383c292 f876cb .:  6.1| comedi: pcm711: Fix sanity check in interrupt
> handler
>  |2b1485b47 f876cb  : 5.10| comedi: pcm711: Fix sanity check in interrupt
> handler
>=20
> ... that shows 4 upstream patches hitting 6.12, 6.1 and 5.10. Unfortunate=
ly, it is
> not easy to cooperate on review with system like that.
>=20
> Detecting differences in diffs in 5.10 / 6.1 / 6.12 patch is currently on=
ly done
> manually.
>=20
> What I'd like to see would be something like this:
>=20

I think that new tools would need to be created to accomplish these things.

> f876cb | comedi: pcm711: Fix sanity check in interrupt handler
> ...patch is queued for 5.10, 6.1, 6.12 stable

It=1B$B!G=1B(Bs not difficult, as it just involves searching for the specif=
ied branch.

> ...diff is same between 6.12 and mainline, and 5.10 and 6.1

We need to examine the commit comments or generate a diff.=20
Since the content must then be reviewed, I realized that a threshold would =
be necessary to handle this process automatically.

> ...it does / does not affect -cip kernel configs

I think the data from `cip-kernel-config` can be used.
It contains source code data related to the configuration.

> ...Pavel reviewed 5.10 version
> ...Ulrich backported patch to 4.19 with/without changes

I think these need to be managed.
In the past, we have tried managing them in separate files or repositories,=
 but those approaches eventually fell out of use.

I suggest using `git notes` for this purpose, what do you think?
It is a standard Git tool that can be operated via the command line.

This feature allows you to add notes to commit objects in a Git repository =
without altering the commit IDs or their contents.
I can create a simple demo if necessary.

>=20
> It is somehow important to be able to view patches in logical order (curr=
ent
> scripts do that only partly).  It is important that people can cooperate =
on
> reviews, perhaps by marking "I'll likely be working on these". I would pr=
efer
> git-based workflow to something requiring online web access.


Best regards,
  Nobuhiro

