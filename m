Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4656.1796262493607848757
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 17:48:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=MhKTqKc0;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.131, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1796262490;x=1797472090;bh=fuY6bWjYteYeoaz7icaDOm7DHYK7M2pR46bL8
	vhyljc=;b=MhKTqKc0OPWoTHEdoyyl/E2AN7CRNsON5IPQJiqdz3RpbOJUcAOEtNkdX83y/rH+UQl
	Sk2IYIS+GE2+LGattUeXce8+xD1rzsvSz3vvwvv81tuOJdHkhM61ptFziZySRhGpYr8uIT58qW6Kg
	N01hIWgo9V4u2IbOMI4NiYMyeZPJEscH9WEys5ZEdARGFN8T+CEtdiFOiAHaIiHIBM8DMT/ccNlQf
	Fbrn3PzB6WREw6K04HqUKYl7LnkOMut/bd5hMT+iXS5C5uSqzV6pScB63vCzr2s99mpy0d+M4Vlm/
	93WHt9sysCnTztVfVmjbZnQ7O0v9dh7FDmSxgD0z4hMA==;
Received: by mo-csw.securemx.jp (mx-mo-csw1120) id 6B31m9kF169968; Thu, 3 Dec 2026 10:48:10 +0900
X-Iguazu-Qid: 2rWhZY3xQJu590JHse
X-Iguazu-QSIG: v=2; s=1; t=1796262489; q=2rWhZY3xQJu590JHse; m=MzzSddVHd3v0uT9eaaXgAu3w9BnFzbmHW8jfidI26uY=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jfyFP18yTz4vys; Thu,  3 Dec 2026 10:48:08 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D2N7z6gWHAUHt/zXaZ8F7X5wEIdBaJjYPpznk1QY7/iDjGQ+1D+RMQKK0RbwuGMjlnCdqWhm4WkmI3mTCjaIs5KbZEfIh9G/fywPTD3nckA64NlKqyTokx6qQCoqyr2Yl4X5NZvsKjxPXyZT9MZRrO/L593LGraSKz6G3YBpxABKNcFx9zOvcHpShA9u3j9+fX0H/Wmko3wbqR2MNNDHgE9sFghtM0I1Xt58o3bxSrjOb+m8Nd8cCuKWJNIR6wRZzvCGLUEwjmf+qoyLGLQ13yAGoz2Cdd+HyN+3JDl2rE+kZsq9Mg09WygYc/yNOdA9AnJI6yhZlahrnhT4ltJ9ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fuY6bWjYteYeoaz7icaDOm7DHYK7M2pR46bL8vhyljc=;
 b=EDgq39K6Gc7uBZqoZ+1uCN2TNQYnOoGyTv3+GsYhypFmiPUyOzesvJy9obyCjGqxfeM24IdLBufzGTxgsCxsDNkR44Hfwp9q276Ee/JNwD6ooaxHVYcrVXyFiWRou5WSQlsWJsXBXHyiZHGRMWmh8J4Xp3mPu11MpblGT7P1hVl0cOa9z9EfE4PSIw+ub3WD3qFuyggM66wh79YicCGLR12xhuXx2eTZet/qHii4Ow4H4Amp2WkXDYoTmPbNClRbLFI2kQJNJ2+Unrh6m6QmWD+LAlyL40b404BSj8f+x5jDecCA0XGc6NJcaFz+g+fJ4ZgiPlQ1LcYYu16RQi3/Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <claudiu.beznea@tuxon.dev>, <pavel@nabladev.com>
CC: <cip-dev@lists.cip-project.org>
Subject: RE: [PATCH 5.10.y-cip 00/69] i3c: Backport I3C support for Renesas
 RZ/G3S
Thread-Topic: [PATCH 5.10.y-cip 00/69] i3c: Backport I3C support for Renesas
 RZ/G3S
Thread-Index: AQHddok9jnhS2BPEv0mDi2aejVq0vLdKoVaA
Date: Thu, 3 Dec 2026 01:48:06 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB148181FCF588DAFADE5E80A90CD4B2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
References: <20261117114553.1484215-1-claudiu.beznea@tuxon.dev>
In-Reply-To: <20261117114553.1484215-1-claudiu.beznea@tuxon.dev>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|OS9PR01MB479528:EE_
x-ms-office365-filtering-correlation-id: 52edf05a-d1c2-42ac-4d97-08df50df79ee
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
x-microsoft-antispam-message-info: 3e8j16khFLkIdmxQIKfoiyu8hMIQy6dqsYO7Ah261msWGu6SJVa6ULYYsE0s61bFS2iMoh/jzmOArTTxG+tZ+f9YtU/Qm9jOpY88nd3q6b21AAYdrKtBEEmzocPx0bJhgaXjEXtkhajxpDkOY0lA6idLBRK2okrAdZ5Oo/oPeZ8BgP7DRNvokLdiQgLR5zFAfbNA/8Rqx1YJ/SFK4K0iPAYTuvzbijDXqYPkSbPnXhedSykcrIU+u5JmNs+HJL1jPssb5Cyciwh33TbgtBf8UIaQs8vDkolJal/v7M6JylKoZmD3Lg15k+fcdi+GpuQaHbfriWfy/xDEgjvfjjOIEGPmEPPmXy36LmoE0NWDj/+PcWVue7dlMzRUticdiD8FMPKgJr60pHR3sIqv4xbjenFNGEU9Hh/c7n3XH6nW08LsSCNklml9bDUWrBkIkeT/cTa5zey6HQ0YOPOeb1EwQQ52b+qYAv5K7jb/pdQhvn3jFCE5NlVDsHHRj16Utll6mbywfSoY2qXnBpo3idOURS86MokxJRzQf/hEAUukYKG7pRQnxfa62gGFy3CQp91Ui/SUcU8KfA+TP/44M+SfG0l1/6vAdpfNkDeriTZCmqvlnIUc3fGjoL7wDm7Hp764H+ugF6tr0NcB7BGxXpEK28dZtGtomB3Lk9KgPqkAhDU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WWRXR1pPbkRCZVNYTThzU3NNNlkvSVdZeVJ6Q0hnL0FUd0Z2WlF3cXpkYi84?=
 =?utf-8?B?OGtnOUdqaTZTNm5jcmpKelZ5VHNoL1BKREhBRm9HbGlNS2hzVHQzVUIvWGRC?=
 =?utf-8?B?UFFIQWIyUWwvclUrRjdQSURzL0pheVZUR3Q5a1dhak45NHdTZVFtZDMwVS9z?=
 =?utf-8?B?bjFxTUZRMmZqNERBdEMxWDBPUFRLWkNyRnkrSjZHLzNUTnVEclo0TDlPUTAz?=
 =?utf-8?B?Y0ZMWEE1U0lQMDlwSkJManJ4aC82Q3I3S3luS3FFRzJ4V1ZSd3QrMHVkOHha?=
 =?utf-8?B?U1BnVmJ3aCtFeGxyM0NGM2Q3WUtLNHBGRWtpY0pKUzE5RXZPbStML0NTZVFx?=
 =?utf-8?B?c3QvUi8zT2taTU9oN2tHU2N1UWpLN0dNRUgzNzZ2ZUpzcXl2NjlOeVUvdzlx?=
 =?utf-8?B?NkU3WUFGbGorL1FaUk0xV2o4S2k0WkRqOHJqbHdkYjRkdUJuVjl2QkhueGts?=
 =?utf-8?B?MGZWNUc1YWlYdVlRdjdLYkRzS25TT3VFbFFySURrSWNmWGdMc2VQM1ZsUE5M?=
 =?utf-8?B?ZitCQXdLTnJRTkVvMFJTQ1EyNERDVUxLNUFBRHpDVTdBblVEQ0FJQytqcWpu?=
 =?utf-8?B?ZVJXaVUvZXZTTktQdUhiYnFWekpTeDB0eHBDV0xiL2ZmN2pRUmE4N2pwMy9u?=
 =?utf-8?B?by9DaGducnRTMGtMNHprQ2pGUXVsQ3NEYmU3MUdFc3kzN3Zad3lmRzJ1bU5M?=
 =?utf-8?B?V3pZNGZXRVQweE1rTDlQWXo3MS9ONk5vRXBCc0FqTlVNdld5QlNTQTh5VkE0?=
 =?utf-8?B?V3gvOEFpdS9qWWpzaEtHT2txSFUxUzU5N0FraDRaTXlXd1lCZ2tGaDBaUU1s?=
 =?utf-8?B?OXh6ZTJsdEJ4bzBOWXBxcTNPNG5CMVV3OVU1WC9BTFZaMWpqWk9sV3Exemdi?=
 =?utf-8?B?eVpVL3UwdlFEZmZZYjk5a2R5WmxuUWFybE9SOWJoQis2RElRK0NLaFcxb2xG?=
 =?utf-8?B?OEsydC92NTRSZEQwNkl0TXRrRjBDajllMkdNNW00MitLTG9HUlVtYzdyc3lO?=
 =?utf-8?B?UjJBL1lEV2VxRGs1UjlmbzZKRk5seXhOeWpCQnJUTnFKNDNnL25WYjBnaEp1?=
 =?utf-8?B?U3JBWDF6YjVWWjBvWDhGSXZFR1ByNzhFaTcxSVEyVmNiazB6NHVnVzc0VnVX?=
 =?utf-8?B?R3Vuc3Y1d2ljaTJxMHVqQXNyU2xlTVVCaWVnTEEzUVFuSDRacEdyNXZpZjAx?=
 =?utf-8?B?bkZVTzUzcC9QaXBlWXJ1QTR2MUpSNzZFbTRJNlRMUUd5ZHhrZDR6ZlBnVFVW?=
 =?utf-8?B?Ni8rY0J5TEJ1TjFncmNNcUFZcWpsdGdnN2UyaitEYVgvQThpYW9iQlNtTFZI?=
 =?utf-8?B?alZIK3BvUUVkRXVtdjJFMHVKVWkwUnkvU1RIUngwUG5ua21keGxoV3p0NWJ1?=
 =?utf-8?B?NjN6c3MvWU9nNjZmY0FjNndNUy9aTGF0OHVuc0RTdjZWRUhkbTJvQ0o3QTlo?=
 =?utf-8?B?U2xhZWxGdm1WNTloOHZpTm5oZ1c1Wk9IUFNMRDNKU2FlSHJDTHpJdEF0SUZV?=
 =?utf-8?B?WWVrWFdwOERsdkM5YkJKVHROb1lvUTZidWdwMnZ5dU5xTStRbjVPLzJQVkZp?=
 =?utf-8?B?OHpVOHJHOGV1WG5kQWh2YXQzV1c1Nlo5SjJwdWlsemlNRDN4Wm1KVzF6M2M4?=
 =?utf-8?B?a0N1dUg0MFRQV3M2OFQrZ1dueXUxUityWE9Ga1puZG1aSlZ4djg3UUVONzFj?=
 =?utf-8?B?bXdDVWRSMVdYNTNHRHU2dldhd2xRdFJQTVJsUEtoUmh5ZWs0ZjZpWDNsYmZ4?=
 =?utf-8?B?S1JHek5LMUhIbHZUT3BrTlpoeDJJWVZwN0JtVUZNemFDdkxYeURrUjJldktP?=
 =?utf-8?B?ekIycTM0RHVrK2w1WitjTGc1V3Y2bU9wMXdEK0kwOU9xUmx2cUtmUGQ0RHB2?=
 =?utf-8?B?bWxwOGlxL0wrWWJKdUp5NG10L010MGVvSzZ1aFBNVWNlWG1NbmxYSXZTdG1Y?=
 =?utf-8?B?ZCs3RnpWMXFzWldoTkZ4aEdJcjc0V1pZeGlpRy96bGxJaEQwZHVVL0E4dVQr?=
 =?utf-8?B?WG1GNGdsekF3dUlwZE8vU2kwcHQ0c0hoUUZLZ1ZXMWQ3aXpiOXJTMWlYcUxS?=
 =?utf-8?B?QVBhMUtuM0RjUE1qMDFyT0t5Rk9ZQ1pEVm8vRzd0TTlGU0drZ013ZzRuT3RP?=
 =?utf-8?B?dmxHMWNyZ0VSMDlPMFQwMUtXdGo4cDhyTFdLOXc5OGNkQ093c0gyS1R1N1NT?=
 =?utf-8?B?SXFzd3cwOE5ZZmJrWTRaKzVROU5PUWdUZ05xd21qcG04UUZvQWxSMS8xdytK?=
 =?utf-8?B?Yk1VNS9tc2U5S1VsdzI3ekI1UlpHOFRkaEZvd0JvbEM0b0d6OXNFYXhMZjNC?=
 =?utf-8?B?VWc3TUxhSVlqKzgyT1REVy9saG9VMlUxTmhiZ2I1L2pCaVNzK1oxOUpQY2Q3?=
 =?utf-8?Q?s+G1otCzXl0yjlE0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Q+Onn2Ex+h+pjbSBMyiIcSm3toidvwG4rXWg+q6lFHlas82cxno0ll9iuDd3CsIcqUcxGaADr3pVRXIJ+Lzf6EhRTpym30byE64XbaNRTHUGFffKkT7bNHz24Ps4YHwUsAMfeV/3IuSLaK/dDObIbX/rw4dc8tT313diUigIi3Dx1MZAYiuXnt0C+8ufukuemy1czTS+L0vjKOO7y/mza4cSO9zB3eLtqavTop8hN2UeFK3MpBNiMbq7YSEXUP4BdXu92zRGKakWU2uul0ap3yWx1cIjih7Ke1tH+GMvd8FEzNfITjSOhXfb4XBEGlf19gCf0Sh481LmY1NtA7exCQ==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52edf05a-d1c2-42ac-4d97-08df50df79ee
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 01:48:06.3135
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 79jZjPj9LC3/SDGCWpWMTCXT2BiE9lTTgUYjCOEPmzCIIb2jpVH/aZ/94iDZv1OaPhAtSFc3LIGxSRLFWxaTc9dvhBTUgQzCjuikaqdpG37RXWVq4AIaJ2pP8ozjDRJE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB479528
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 01:48:19 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25287

SGkgQ2xhdWRpdSwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBDbGF1
ZGl1IEJlem5lYSA8Y2xhdWRpdS5iZXpuZWFAdHV4b24uZGV2Pg0KPiBTZW50OiBUdWVzZGF5LCBO
b3ZlbWJlciAxNywgMjAyNiA4OjQ1IFBNDQo+IFRvOiBpd2FtYXRzdSBub2J1aGlybyjlsqnmnb4g
5L+h5rSLIOKWoe+8pO+8qe+8tO+8o+KXi++8o++8sO+8tCkNCj4gPG5vYnVoaXJvLml3YW1hdHN1
Lng5MEBtYWlsLnRvc2hpYmE+OyBwYXZlbEBuYWJsYWRldi5jb20NCj4gQ2M6IGNsYXVkaXUuYmV6
bmVhQHR1eG9uLmRldjsgY2lwLWRldkBsaXN0cy5jaXAtcHJvamVjdC5vcmcNCj4gU3ViamVjdDog
W1BBVENIIDUuMTAueS1jaXAgMDAvNjldIGkzYzogQmFja3BvcnQgSTNDIHN1cHBvcnQgZm9yIFJl
bmVzYXMNCj4gUlovRzNTDQo+IA0KPiBGcm9tOiBDbGF1ZGl1IEJlem5lYSA8Y2xhdWRpdS5iZXpu
ZWEudWpAYnAucmVuZXNhcy5jb20+DQo+IA0KPiBIaSwNCj4gDQo+IFNlcmllcyBiYWNrcG9ydHMg
dGhlIEkzQyBzdXBwb3J0IGZvciB0aGUgUmVuZXNhcyBSWi9HM1MuIEFsb25nIHdpdGggaXQgMiBj
bGllbnQNCj4gZHJpdmVycyB3ZXJlIGJhY2twb3J0ZWQsIHRtcDEwOCBhbmQgbG03NSwgaW4gYSBz
aW1pbGFyIHdheSBpdCB3YXMgZG9uZSBmb3INCj4gdjYuMSBbMV0gYW5kIHY2LjEyIENJUHMgWzJd
Lg0KPiANCj4gUGxlYXNlIHByb3ZpZGUgeW91ciBmZWVkYmFjay4NCj4gDQo+IFRoYW5rIHlvdSwN
Cj4gQ2xhdWRpdQ0KPiANCj4gWzFdDQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2NpcC1kZXYv
MjAyNjA3MTcxMzEyNDEuMjIzMzc4OC0xLXRvbW1hc28ubWVyY2lhaS4NCj4geHJAYnAucmVuZXNh
cy5jb20vDQo+IFsyXQ0KPiBodHRwczovL2xvcmUua2VybmVsLm9yZy9jaXAtZGV2LzIwMjYwNzE3
MTMxNTAyLjIyMzQwMjAtMS10b21tYXNvLm1lcmNpYWkuDQo+IHhyQGJwLnJlbmVzYXMuY29tLw0K
PiANCj4gDQo+IEFiZGVsIEFsa3VvciAoMik6DQo+ICAgaHdtb246IChsbTc1KSBBZGQgQU1TIEFT
NjIwMCB0ZW1wZXJhdHVyZSBzZW5zb3INCj4gICBod21vbjogKGxtNzUpIEZpeCB0bXAxMTIgZGVm
YXVsdCBjb25maWcNCj4gDQo+IEFkcmlhbiBIdW50ZXIgKDEpOg0KPiAgIGkzYzogbWFzdGVyOiBB
ZGQgaTNjX21hc3Rlcl9kb19kYWFfZXh0KCkgZm9yIHBvc3QtaGliZXJuYXRpb24gYWRkcmVzcw0K
PiAgICAgcmVjb3ZlcnkNCj4gDQo+IEFuZHJldyBEYXZpcyAoMSk6DQo+ICAgaHdtb246IChsbTc1
KSBSZW1vdmUgdXNlIG9mIGkyY19tYXRjaF9pZCgpDQo+IA0KPiBBcm5kIEJlcmdtYW5uICgxKToN
Cj4gICBpM2M6IGZpeCBiaWctZW5kaWFuIEZJRk8gdHJhbnNmZXJzDQo+IA0KPiBCaWp1IERhcyAo
Mik6DQo+ICAgcGluY3RybDogcmVuZXNhczogcnpnMmw6IE1ha2UgUVNQSSByZWdpc3RlciBoYW5k
bGluZyBjb25kaXRpb25hbA0KPiAgIGFybTY0OiBkdHM6IHJlbmVzYXM6IHI5YTA4ZzA0NTogTW92
ZSBtYXgtZnJlcXVlbmN5IHRvIFNvQyBkdHNpDQo+IA0KPiBDbGF1ZGl1IEJlem5lYSAoMjIpOg0K
PiAgIGkzYzogcmVuZXNhczogQ2hlY2sgdGhhdCB0aGUgdHJhbnNmZXIgaXMgdmFsaWQgYmVmb3Jl
IGFjY2Vzc2luZyBpdA0KPiAgIGkzYzogcmVuZXNhczogUmVzdG9yZSBTVERCUiBhbmQgRVhUQlIg
cmVnaXN0ZXJzIG9uIHJlc3VtZQ0KPiAgIGkzYzogcmVuZXNhczogUmVjb25maWd1cmUgdGhlIERB
VEJBUyByZWdpc3RlciBvbiByZS1hdHRhY2gNCj4gICBpM2M6IHJlbmVzYXM6IFJlc2V0IHRoZSBj
b250cm9sbGVyIG9uIHJlc3VtZQ0KPiAgIGkzYzogcmVuZXNhczogUGVyZm9ybSBEeW5hbWljIEFk
ZHJlc3MgQXNzaWdubWVudCBvbiByZXN1bWUNCj4gICBpM2M6IHJlbmVzYXM6IENsZWFuIERBVEJB
UyByZWdpc3RlciBvbiBkZXRhY2gNCj4gICBpM2M6IHJlbmVzYXM6IEZpeCBvdXQtb2YtYm91bmRz
IGFjY2VzcyBmb3IgbmV3ZGV2cyBtYXNrDQo+ICAgaTNjOiByZW5lc2FzOiBVc2UgcmVzZXRfY29u
dHJvbF9idWxrX3thc3NlcnQsIGRlYXNzZXJ0fSgpDQo+ICAgaTNjOiByZW5lc2FzOiBGb2xsb3cg
YSB1bmlmaWVkIHBhdHRlcm4gZm9yIHRyYW5zZmVyIGFuZCBjb21tYW5kDQo+ICAgICBpbml0aWFs
aXphdGlvbg0KPiAgIGkzYzogcmVuZXNhczogRHJvcCB0aGUgZXhwbGljaXQgbWVtc2V0KCkgY2Fs
bA0KPiAgIGkzYzogcmVuZXNhczogVXBkYXRlIEhXIHJlZ2lzdGVycyBhZnRlciBTVyBjb21wdXRh
dGlvbnMgYXJlIGRvbmUNCj4gICBpM2M6IHJlbmVzYXM6IE9yZ2FuaXplIHN0cnVjdHVyZXMgdG8g
YXZvaWQgdW5uZWNlc3NhcnkgcGFkZGluZw0KPiAgIGkzYzogcmVuZXNhczogVXNlIHRoZSAiZGV2
X25hbWU6aXJxX25hbWUiIGZvcm1hdCBmb3IgdGhlIGludGVycnVwdA0KPiAgICAgbmFtZQ0KPiAg
IGkzYzogcmVuZXNhczogRHJvcCB1bm5lY2Vzc2FyeSB0YWINCj4gICBpM2M6IHJlbmVzYXM6IEFk
ZCBydW50aW1lIFBNIHN1cHBvcnQNCj4gICBpM2M6IHJlbmVzYXM6IERyb3AgdW51c2VkIHN0cnVj
dHVyZSBtZW1iZXIgJ3Jlc3VtaW5nJw0KPiAgIHBpbmN0cmw6IHJlbmVzYXM6IHJ6ZzJsOiBLZWVw
IG1lbWJlciBkb2N1bWVudGF0aW9uIGFsaWduZWQNCj4gICBwaW5jdHJsOiByZW5lc2FzOiByemcy
bDogRHJvcCBkZWZpbmVzIHByZXNlbnQgaW4gc3RydWN0IHJ6ZzJsX2h3Y2ZnDQo+ICAgcGluY3Ry
bDogcmVuZXNhczogcnpnMmw6IEdlbmVyYWxpemUgcG93ZXIgc291cmNlIGNvZGUNCj4gICBwaW5j
dHJsOiByZW5lc2FzOiByemcybDogVW5pZnkgcG93ZXIgc291cmNlIGhhbmRsaW5nDQo+ICAgcGlu
Y3RybDogcmVuZXNhczogcnpnMmw6IEFkZCBSWi9HM1Mgc3VwcG9ydCBmb3Igc2VsZWN0aW5nIEkz
QyBwb3dlcg0KPiAgICAgc291cmNlDQo+ICAgYXJtNjQ6IGR0czogcmVuZXNhczogcnpnM3Mtc21h
cmMtc29tOiBFbmFibGUgSTNDDQo+IA0KPiBDcmlzdGlhbiBDaW9jYWx0ZWEgKDEpOg0KPiAgIGNs
azogUHJvdmlkZSBkZXZtX2Nsa19idWxrX2dldF9hbGxfZW5hYmxlZCgpIGhlbHBlcg0KPiANCj4g
RmVsaXggR3UgKDIpOg0KPiAgIGkzYzogbWFzdGVyOiByZW5lc2FzOiBGaXggbWVtb3J5IGxlYWsg
aW4gcmVuZXNhc19pM2NfaTNjX3hmZXJzKCkNCj4gICBpM2M6IG1hc3RlcjogcmVuZXNhczogVXNl
IF9fZnJlZShrZnJlZSkgZm9yIHhmZXIgY2xlYW51cCBpbg0KPiAgICAgcmVuZXNhc19pM2Nfc2Vu
ZF9jY2NfY21kKCkNCj4gDQo+IEZyYW5rIExpICgzKToNCj4gICBod21vbjogKHRtcDEwOCkgQWRk
IE5YUCBwM3QxMDg1IHN1cHBvcnQNCj4gICBod21vbjogKHRtcDEwOCkgQWRkIGhlbHBlciBmdW5j
dGlvbiB0bXAxMDhfY29tbW9uX3Byb2JlKCkgdG8gcHJlcGFyZQ0KPiAgICAgSTNDIHN1cHBvcnQN
Cj4gICBod21vbjogKHRtcDEwOCkgQWRkIHN1cHBvcnQgZm9yIEkzQyBkZXZpY2UNCg0KRHVlIHRv
IGNoYW5nZXMgaW4gdGhlIExUUywgdGhpcyBwYXRjaCBjYW5ub3QgYXBwbGllZC4NCkNvdWxkIHlv
dSBwbGVhc2UgcmViYXNlIGl0IGFuZCByZXN1Ym1pdD8NCkNvbW1pdDogY2M5N2JmYWM1YTUzICgi
aHdtb246ICh0bXAxMDgpIEZpeCBpbml0aWFsIGNvbnZlcnNpb24gZGVsYXkgYW5kIHdhaXQgdW50
aWwgcmVhZHkiKQ0KDQpJIGRvbuKAmXQgdGhpbmsgdGhlcmUgYXJlIGFueSBpc3N1ZXMgd2l0aCB0
aGlzIHBhdGNoIHNlcmllcy4NCg0KUmV2aWV3ZWQtYnk6IE5vYnVoaXJvIEl3YW1hdHN1IDxub2J1
aGlyby5pd2FtYXRzdS54OTBAbWFpbC50b3NoaWJhPg0KDQpCZXN0IHJlZ2FyZHMsDQogIE5vYnVo
aXJvDQoNCg==

