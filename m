Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13870.1796876318392808785
 for <cip-dev@lists.cip-project.org>;
 Wed, 09 Dec 2026 20:18:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=txN07L/4;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.131, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1796876312;x=1798085912;bh=d8ofJLkih8c5+e0hLZcv8z2wTd0EFi27ctXNI
	dg3/4k=;b=txN07L/4XESaqN3RIn/kkYYcKWjNh2GIFP29lApdpLaTrruayDRDvg/6BZDj/9Z3YrV
	uv92c7LmNO+RZh50VYmKditM5OTrlOvhmulIFzCsWT9u24fCESaFmpvmRNAk82ztCOjGfsON3Wtez
	opNve+H1d4NirFsbmNu7cElcgQnaTWciqqvgdVZ8L1Rm3AbH1XQB/EaByj/bUQBumzpvdmJ305tgF
	v6HrN44cpCd6y3k5phSsIZJyCD2jhFIvtPQ2wSeWCRK0zc38o0W7Ebsd9MLuJO1bxQgQAXnvo0vBO
	8Z5A+5ay9smTmSJgs9EE5w2Wmw1pvu/GXMm33hbJ5akw==;
Received: by mo-csw.securemx.jp (mx-mo-csw1120) id 6BA4IVmC3803983; Thu, 10 Dec 2026 13:18:31 +0900
X-Iguazu-Qid: 2rWhqUWdpcoXR4fqM6
X-Iguazu-QSIG: v=2; s=1; t=1796876311; q=2rWhqUWdpcoXR4fqM6; m=bWUVzy/mtDO3/0YoghySAFu6FMhKwjdpS16Fm3ClEEA=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jlKFf46g1z4vyy; Thu, 10 Dec 2026 13:18:30 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wja8vfzXpKeTjOT44S0LGWkgKY3wsYoSNNBb8bZ/A/TZsW9qStZch8p6nyjZNo8MMF4R4USoyKVyJeQlaciisR5XO5HiaOsOX9bORumDzpOCn1d4nOvBS2Lr7pJd/590+WA6OPVRHVwXZbe2HN73fpqEfQoFlavQGdXhDjrjNVBeI9VO59nMwngYLCzCYNJ6/c0E+6r3zERuaoZd2iw7ElmYaoLBEPKjaOETW1PHYuYckGI8fOcTVMEOtHjE7JICi78DLvGfHNrcCgNltkdMqe2Qi3T69HMDEyGYeSHguwDD2BQ09mIDBxynbQT9caBQ115p5fwbMG3TgajymcI4yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d8ofJLkih8c5+e0hLZcv8z2wTd0EFi27ctXNIdg3/4k=;
 b=tzwh2bp/nPLPn14GTLlhYtlYighjJuPfBu+TPsfyU0HZW73ikdoO4wtZvUjsz5/2RrIunjSqA7LsqXIxUr9upzTTr8uaFDKUjE12fsr9ZqzRwCApZ+0nKQ7xUY6+EAQI+A2JRz1TUWyO3hDaGVjQAUQk0DNYcq1oEABvb7239Kz3AEyQQJYHHGsJWuA86NCiH24cB3zKMxtO6CghBddKQjimMQ6WUFCbKRzC++BvXbtwv2wNdKLOuT1M9BS3dauZ+k8isBlBMFn6ewRZne2v76UMuyP7o8quTuf0G8bFNPNG2hC+HTFyGBPumRyCzx/JHtACf9FHMHbnDNqhpskGAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <dominique.martinet@atmark-techno.com>, <pavel@nabladev.com>
CC: <jan.kiszka@siemens.com>, <cip-dev@lists.cip-project.org>,
        <Chris.Paterson2@renesas.com>, <claudiu.beznea.uj@bp.renesas.com>
Subject: RE: [PATCH] net: ravb: re-add rtnl lock in resume path after merge
Thread-Topic: [PATCH] net: ravb: re-add rtnl lock in resume path after merge
Thread-Index: AQHdiELbgAyEUde1rE2G77M6g0rOYbdVpgnA
Date: Thu, 10 Dec 2026 04:18:23 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB14818178FAB2DC15E58296055CD542@TY7PR01MB14818.jpnprd01.prod.outlook.com>
References: <axmvFN9g9bF3Dpxk@duo.ucw.cz>
 <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
In-Reply-To: <20261210010727.1929136-1-dominique.martinet@atmark-techno.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|OS3PR01MB9817:EE_
x-ms-office365-filtering-correlation-id: 74b5b2b6-0cfb-4da6-6314-08df5674a1a9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261022113327099003|56012099006|10067099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: hwDwd0fxdcwAksqLJbfRXzhLLxxoP66C3mcbSpuGfIrnjBTq6FsJzA3Ht1ABTKjCMrROq7+FzojiKJRXXEJODx2YiQ5hVHWLw6+WYLvoAdxqV4sg3T2Pfo2J+p/qoqlfb27eV9ZbDC2h+acCOnlbWaLb17tsE5DAYdxuMAKWMpdn/fuPumEV6OaajJzCMp1ekpRfpJ2WwhrxRRRYTQsBmi47bIgXnvm2S33Hifimula3OBra/KxgDPut2wbwc8MG6byTZAkRDR3sp8hDtllvfnKkHm9rWvjioulnmnbrBUlEhCY2ReL+MtnJdg8IBiPyHqtO2esZWmnpYwzCKeFZ0qo6/JbPGl+MTDujliDmgTvNrqZeHVvpow3J8Zb+n/OFyC9MIg23n+41hG32Zn41ZWohoWgaPqvafeHCU05Oehg+PlNdGdL9DzXFxW6p+S3o0HGMPmw0z2sub293Lr7S99Ryc2PXartnD271aRUnPxW2xl/dmAKHu12QNocI2kfzI/ODi/hreQv6HpU3CrJDca4XU1I2jvboAjOeY1T+89vefiapuMhh0xcLysfAb1AVjAMSbsKPBH2RrvJFzt3XGylTXiWjaFWn+qP210KFULUoNB1WX9AJN1LSBlVK+/x/4uUFRERXuYO6SvulKkl2XEQ7zw8k8GIz90C3gkRQhE1By80DQ79RRpdcMHHGEdiccVqDvRkEltSfeuTQ1vLefMpNRxAzjqzqTLhR1ebZLpQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261022113327099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NExLZlEvSlgyVU1tNlVEaWdHTC9ZUlB0OHB1cndPbjZJSmFqTU5OSEFUNVYv?=
 =?utf-8?B?enRTemFiT21JTDZRR3pteitXWWpVdXJXbFVDMU03T2E0bTJ2cjdWcldiR1Zq?=
 =?utf-8?B?SkFURUUyZUQwNUY2elgwdlhKdzJyUmF1Um5wYm1jWlJ3eWVoSzdhbTkwZFlt?=
 =?utf-8?B?VGgyRVFlb0U2eldGVG5QbmExWjROVmwyaUlIWHlveU1acStmRXAzUjlrUk9q?=
 =?utf-8?B?czJRNVE0QTI5U1RZMFV2QnptYXVKKyt5bHMxcXZjY2lyb1VnN3pSazluOStI?=
 =?utf-8?B?eUpVWkdKd1JIbURsUlRreFROZnZhTTdnSS96MmJuQTdhZVBtQjE5UDhiZWwz?=
 =?utf-8?B?ckM1Ym9uV2l2NEdtQUlKaXNXZ2IxeEl5RFBXTGl6NlVQYW9zSEdrS2t2cEYz?=
 =?utf-8?B?bUJEQ2xLWlZvYmpGSkxGTHM0SXpCSmp4U0tqTnpzRFp5dnJCdlhwZUdORU5G?=
 =?utf-8?B?TzRhajNkcjZ0YzUvaUREZngxUXN2TytCOVBBVUFYcDhMeHgwclNwRkRTazZU?=
 =?utf-8?B?MjA5a1huQzFlcktaTnVodzJMa3RmVndJVVVaTk53RlkrR0F0aWxHL1M3MXJC?=
 =?utf-8?B?Z0pMa3V5Nk93S1RPOVBmSTBFdjdSRExVQWhZOU15RHNWRlVmNTdiNVNDMzAy?=
 =?utf-8?B?eUM0dEJtWWM3bWZJcW1wMXUwTkd3VXlRNjUveHJxNUFzUG5UdEdKN010ajhI?=
 =?utf-8?B?eFp0dHRRM2R0eDZsdWt0UVJBVmNnbWtUdGI5eGpQZHU3M3BEcnZJK0FwZCtx?=
 =?utf-8?B?NGp6YTZjeW85OVJmek1QMjRYbktMMHdEd3k1VFVISCtrUUZRL2szRVNXc1hN?=
 =?utf-8?B?NnZpSjFTTzlZZHlBVnhUbVM2dUFHTmdUbGtmalY1UjJONDlrSTZ3MXJFczhh?=
 =?utf-8?B?K2tNMm1GdU1qL0UrZmpZcGxQLzdXelVLa29kRnhRbUh4SlZ5bWgyY2VKRldO?=
 =?utf-8?B?WEQ4SERmeFFVVFlDSU9UeEwwZWIvMmZnUks3cFZiOXk3OVljMzJFSVdmMnBH?=
 =?utf-8?B?azZyU05wU3YxUFEwbzhWbCtKS0JtTUg1SVNOQitnV3daaVo5b1h6ODd0SENn?=
 =?utf-8?B?ZUNZeFdVdktsa1NHYW5IY2hwa3daZHBoVFNUMjlIQWpEYWlMWmhCQnl6UGJ5?=
 =?utf-8?B?ZHlJVVdFd2ozMzdsUmVKR0w1bEs0Y3NXN0dOQUhZUXZwandON3lpU2JzeVQ4?=
 =?utf-8?B?cTV1UlV0OHZXOXNjT2wwRzdLSVJuWmVmS2lBMHpkTkt0TDdxSnBlR1VoSkpX?=
 =?utf-8?B?TjJJdFRoOStxaXBDT0FUcE4rWTRnamNCTVRiTUF0b3RPN3RKVzFRdHhiUkJp?=
 =?utf-8?B?Z3d1c0RtR1gvbHhxa0t3RW02UXZUV1h3S0o4bkJnaHJqa3JsSCt0b2dDU0c4?=
 =?utf-8?B?bGdsbXVkQXg2R2ZzNjBpaWM3cGE5Q3MyWlZjSzFwQVVNaWpzTFNFMXMzcHhs?=
 =?utf-8?B?akF6N1N0TS9OVW5CVkdyeGR5Y3h6VXVSeTVFN2k1L1ozaHJOVnQxZ200YTBH?=
 =?utf-8?B?bXBEVVNWWVMxcDF4dXgvcXlyYm43R3Y1QnROWWlzYlhxamp2VG5ZL0dqektp?=
 =?utf-8?B?Wm0yWUxOMUZwT3VWc3RyQVQ4MTJidVNNcW9mRUdjSzZpSzZ1N1hkZGpwcEZB?=
 =?utf-8?B?TFIxdlMvb0g4T01WQmowVmplOFJ6bXBZdmZ3TG1lY3h5U2IxWjB4T1pFajdN?=
 =?utf-8?B?eS8xR0pzUVRjWW5Qcyt6SEV4QUdwQ01lZWQ0YnRWRzNNT2VzaWpwY3dBdHJU?=
 =?utf-8?B?Z1JMQ3RTS1VHZFhzVE1pdEFEM1hwbkwrKzdmSkNoQlFodndOQnBMWHFwWEJy?=
 =?utf-8?B?MVpDUkFmbE5Pdk5ncktYRC95WUxseHU0cWtTckV3SEI1anliL2tZQXZ5TWcw?=
 =?utf-8?B?Z0xpZmRQZWFCY0dVYkxWdTcvdFJESlFkV0J2TExuZ3Iycys4UHppZ0RTRGR3?=
 =?utf-8?B?M21xUml2TVdmbmtKVFRpN2MyOHNiRm5sSEkwYlRDSWV0a2VQbGVHUlRHQ05i?=
 =?utf-8?B?K1NnT1dvRTcycUJMdGJHVU1jY2dwZ2EyNEhHVEF1RXBnUU1GSi9lT1NlN0ov?=
 =?utf-8?B?emVyZ1VpU1ZVTXdKMTdsS0ZjcDhxYlBLdVhRWEZjNmlITUovNW5qRDdRNHRs?=
 =?utf-8?B?YlhkQ2R5b1ZxeXU5RXV6VzZOWFJ1QmNvMnFReS9FVW5CRFVFNnRqTDdBZUpR?=
 =?utf-8?B?VWxGc2lMNzl6WXF0MHlPK2YyOHFGMHY2WmxTeUtDWjVkTEMzNkVsdEx3UUNL?=
 =?utf-8?B?M1RuK2h3SnQ4bHpiN3Y4cEhJclVXNkphcGJLQlR2SUx1YzRzbGZQMGFJYlpJ?=
 =?utf-8?B?Rng0ZG5uY3RFNGhSTU5DeTJMUVZTdEROZXZ5UEsyVkVYaEh5VWhHbEkxMlNY?=
 =?utf-8?Q?HfQpYjMlCbcEm9kc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: LQdF/f0b74e/EBxu0tWpyTqzOU67KC9PyX18GQXnhVo/lVz7sbhoalw7A1NRLr6z0RI4SH6mBFP/yJlwcnvdQF789gyQID8v4ST4hiW1xMDbuT+tuscUS32g32RTeTK0zyqTSyJuEqB2d5nGVlnwuu/Z5LiDMNl9T4met0j2OwumRM7zddHq/omlXccgNRML8p607X+NkJL74cArsfunV38wAVynio4Pb34uenXe8pg1g2ByNZQPfGu+RnRbNTybkCE3vOBatvPXuwKJp/xRG8iqE5OkR1LBh8/YdxiJTna5MeieuMj92F+W+2uRmHwK7SOAT3q5EIVMy8RIPqHwaQ==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74b5b2b6-0cfb-4da6-6314-08df5674a1a9
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 04:18:23.8127
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Dsyxj0TC1+Aa0aWxqCEQx9e7WT+PCGJ/mT27EyAbfEWtgwwWeP3bkG7Ehh0lOV9li1D4ql+FbuuZBm/ltAUMZnQ8/isFURFt8nNamJP/AZ85j5l4TdOjKg+NFIHgK+vK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9817
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 04:18:44 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25317

SGkgRG9taW5pcXVlLA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IERv
bWluaXF1ZSBNYXJ0aW5ldCA8ZG9taW5pcXVlLm1hcnRpbmV0QGF0bWFyay10ZWNobm8uY29tPg0K
PiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIgMTAsIDIwMjYgMTA6MDcgQU0NCj4gVG86IHBhdmVs
QG5hYmxhZGV2LmNvbQ0KPiBDYzogamFuLmtpc3prYUBzaWVtZW5zLmNvbTsgY2lwLWRldkBsaXN0
cy5jaXAtcHJvamVjdC5vcmc7DQo+IENocmlzLlBhdGVyc29uMkByZW5lc2FzLmNvbTsgaXdhbWF0
c3Ugbm9idWhpcm8o5bKp5p2+IOS/oea0iyDilqHvvKTvvKnvvLTvvKPil4sNCj4g77yj77yw77y0
KSA8bm9idWhpcm8uaXdhbWF0c3UueDkwQG1haWwudG9zaGliYT47DQo+IGNsYXVkaXUuYmV6bmVh
LnVqQGJwLnJlbmVzYXMuY29tOyBEb21pbmlxdWUgTWFydGluZXQNCj4gPGRvbWluaXF1ZS5tYXJ0
aW5ldEBhdG1hcmstdGVjaG5vLmNvbT4NCj4gU3ViamVjdDogW1BBVENIXSBuZXQ6IHJhdmI6IHJl
LWFkZCBydG5sIGxvY2sgaW4gcmVzdW1lIHBhdGggYWZ0ZXIgbWVyZ2UNCj4gDQo+IDUuMTAgc3Rh
YmxlIGNvbW1pdCBmMWVhNWU0MzcwZWUgKCJuZXQ6IHJhdmI6IEZpeCBtaXNzaW5nIHJ0bmwgbG9j
ayBpbg0KPiBzdXNwZW5kL3Jlc3VtZSBwYXRoIikgYWRkZWQgdGhlIHJ0bmwgbG9jayBpbiBib3Ro
IHN1c3BlbmQgYW5kIHJlc3VtZSBwYXRoDQo+IGFyb3VuZCB3b2wgZW5hYmxlZCBjb2RlIGFuZCBy
YXZiX29wZW4vY2xvc2UNCj4gDQo+IE9UT0ggY2lwIG1lcmdlIDQ3ZGZiZWEzYjIzNyAoIk1lcmdl
IHRhZyAndjUuMTAuMjc2JyBpbnRvDQo+IGxpbnV4LTUuMTAueS1jaXAiKSBvbmx5IGFkZGVkIHRo
ZSBzdXNwZW5kIHBhdGggbG9ja3MsIHRoaXMgYWRkcyB0aGUgcmVzdW1lDQo+IHBhdGggbG9jay4N
Cj4gDQo+IFNpZ25lZC1vZmYtYnk6IERvbWluaXF1ZSBNYXJ0aW5ldA0KPiA8ZG9taW5pcXVlLm1h
cnRpbmV0QGF0bWFyay10ZWNobm8uY29tPg0KPiAtLS0NCj4gSGkgUGF2ZWwsDQo+IA0KPiBQYXZl
bCBNYWNoZWsgdmlhIGNpcC1kZXYgd3JvdGUgb24gV2VkLCBEZWMgMDksIDIwMjYgYXQgMDg6NDI6
MTJQTSArMDEwMDoNCj4gPiBOb3RlIHRoYXQgdGhpcyBpcyBzdGFydCBvZiBzZWxmLW1haW50YWlu
YW5jZS4gVGhlcmUgd2VyZSByZWplY3RzIGluDQo+ID4gcmF2Yl9zdXNwZW5kL3JhdmJfcmVzdW1l
LiBJIGJlbGlldmUgSSBzb2x2ZWQgdGhlbSByaWdodCwgYnV0IHNvbWVvbmUNCj4gPiBzaG91bGQg
ZG91YmxlLWNoZWNrLg0KPiANCj4gSSBiZWxpZXZlIHdlIHNob3VsZCBhbHNvIGFkZCBydG5sX2xv
Y2sgaW4gcmF2Yl9yZXN1bWUoKSBhcyB3YXMgZG9uZSBpbg0KPiA1LjEwLjI3NiBjb21taXQgZjFl
YTVlNDM3MGVlICgibmV0OiByYXZiOiBGaXggbWlzc2luZyBydG5sIGxvY2sgaW4NCj4gc3VzcGVu
ZC9yZXN1bWUgcGF0aCIpDQoNCkkgc3VibWl0dGVkIHRoaXMgcGF0Y2ggdG8gTFRTIPCfmIoNCg0K
PiANCj4gU2luY2UgdGhlIHRhZyBpcyBhbHJlYWR5IG91dCBJIHNlbnQgYSBwYXRjaCwgSSdtIG5v
dCBzdXJlIHdoYXQncyBhcHByb3ByaWF0ZSBoZXJlPw0KPiAoSG93IGRvIHlvdSBjb29yZGluYXRl
IHJldmlld3MgZm9yIGNpcCBicmFuY2hlcywgdGhlcmUncyBubyAtcmM/KQ0KPiANCg0KV2UgZG8g
bm90IGhhdmUgLXJjIGJyYW5jaCBmb3IgZWFjaCBDSVAga2VybmVsLg0KQmVjYXVzZSBpbiBtb3N0
IGNhc2VzLCBwYXRjaGVzIGFyZSByZXZpZXdlZCBhbmQgaW5jb3Jwb3JhdGVkIGludG8gQ0lQIGtl
cm5lbCBicmFuY2hlcy4NCkluIHRoaXMgY2FzZSwgaXTigJlzIGEgbWVyZ2UgY29uZmxpY3QsIHNv
IEkgdGhpbmsgYSByZXZpZXcgbWlnaHQgaGF2ZSBiZWVuIG5lY2Vzc2FyeSBiZWZvcmVoYW5kLg0K
DQpTbywgeW91ciBwYXRjaCBsb29rcyBnb29kIHRvIG1lLg0KDQpSZXZpZXdlZC1ieTogTm9idWhp
cm8gSXdhbWF0c3UgPG5vYnVoaXJvLml3YW1hdHN1Lng5MEBtYWlsLnRvc2hpYmE+DQoNCkJlc3Qg
cmVnYXJkcywNCiAgTm9idWhpcm8NCg==

