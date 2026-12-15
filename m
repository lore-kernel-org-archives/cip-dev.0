Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.152])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.93941.1797312802090686833
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 21:33:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=shivanand.kunijadar.v45@mail.toshiba header.s=key2.smx header.b=BliHSrP6;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.152, mailfrom: shivanand.kunijadar.v45@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=shivanand.kunijadar.v45@mail.toshiba
	;s=key2.smx;t=1797312799;x=1798522399;bh=gmu/ZPRAUUyyjnxFDmt5lpmqn4RrdbNjKMc4
	J8IRfwc=;b=BliHSrP6Rzlrpg2cRjiHujO6qz4y/Ae+xNR9elS1bhoJUvJbvdnPFmYrZRNN9ZBM7z
	R5hc09XNteDdd7cPeCKEMwTpe6lekcdSikjPM1FrT2cYf8i6FuZzP6JzMfWAKyQMPHY4w3+sTXJR3
	98BsjfrPklqg2xRUtIEp3TDOlIcdNvcwy5+EvCFhTrfuuNl9CYcynd5M6xBQSW+x80whFX3bfncsi
	wOiPEi6ai2bLInLy8GFw8vdpUZ6L8insaDi161nB05RfKCrV3J1ofhdiWzStjhyhrfQvjmrf8KWNd
	3ktZ0UYc1HjaJK4DSyjs8LHjt5yi6s2YWsqgxpDPeCHHQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1802) id 6BF5XIMM2577893; Tue, 15 Dec 2026 14:33:19 +0900
X-Iguazu-Qid: 2yAc0F2nhKWqoiRwMY
X-Iguazu-QSIG: v=2; s=1; t=1797312798; q=2yAc0F2nhKWqoiRwMY; m=USwICP+PY70Hbj6yLazRK1cijRwMRhYxX8rpvC8rktA=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jpQgf4Gf1z1xnZ; Tue, 15 Dec 2026 14:33:18 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dauDRQM6bpsn9/mAY2EpkOtAkOgwdObSEOw3NrNisG3KbZ9nAJCKAEMnkj2WBeX0tsztwR+en58+CFALk068fVAuQN1j+5hPZZohXnvEzwFhExcxiCy2f0hArmJv0FuqWDfYscvy4djSTJzi/yanewWPXtb7XNyjotloEcAJ5qtgu3Y+EpV77LmN6ajlkoutU+0cabXnvLyFvKUNHL2spNKciLjbk02eYePKyZJlZSytyW7eseH4ZT8+bfcnMgEa4qWg2mCB5SqxmM74E/hlzi4CB9aaqVPK0uFaoGNwReqQFL4bSq2m4qyEXGt773j+QF7qqEUATeYIU/Ns6VLdEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gmu/ZPRAUUyyjnxFDmt5lpmqn4RrdbNjKMc4J8IRfwc=;
 b=cfqqaJkzKh+qj7pdRP1QPVm3is2uTO4QEilWIu2iXDz0KESB2/lMdkhvA93BNhzUBVXCPrh9pzTOok8/UJGB7y/Lb6q+Iuq/VBM9i2ObAvzMqPsA+//eGFONNprNWR6ni9bZHW1WwadBXt3LhGUYXYpqD+SUEp6R45zwFOJQZ9Z5ZD5UXa66mCQp6Gity6sZMMvtCPZxvRS2wkvcN9grXWXEIahTwAbX/y6n3hR9pLmhM41q60x91+wX4Fa7xZfljxBDtvU6M9NSzeF9bnuV9EpvQlxh86wbiJkmhrpXL/YKR08W8SaTSrnCi5Z1jpSxMVzKkTayx28ZcPncQcNFLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <shivanand.kunijadar.v45@mail.toshiba>
To: <jan.kiszka@siemens.com>, <cip-dev@lists.cip-project.org>
CC: <kumar.dinesh.h95@mail.toshiba>, <kazuhiro.hayashi.f74@mail.toshiba>
Subject: RE: [cip-dev] [isar-cip-core][PATCH] ssh-pam-remote.conf: Remove
 deprecated ChallengeResponseAuthentication option
Thread-Topic: [cip-dev] [isar-cip-core][PATCH] ssh-pam-remote.conf: Remove
 deprecated ChallengeResponseAuthentication option
Thread-Index: AQHdi6pjHcIO7vCdz0iyVbcFuConirdchnKAgAEI4iCAAAQxQA==
Date: Tue, 15 Dec 2026 05:33:13 +0000
X-TSB-HOP2: ON
Message-ID: <TY3PR01MB11075FB95EDED04634C4F2545C55F2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
References: <20261214085123.3225184-1-shivanand.kunijadar.v45@mail.toshiba>
 <26f41087-138b-4ff4-8160-190f5056d4b3@siemens.com>
 <TY3PR01MB1107546BE659441A9012ECFC6C55F2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
In-Reply-To: <TY3PR01MB1107546BE659441A9012ECFC6C55F2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY3PR01MB11075:EE_|OSOPR01MB12169:EE_
x-ms-office365-filtering-correlation-id: 3c99ca89-d6fb-4c2d-61bf-08df5a6ce99f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261022115727099003|261022075727099003|261022105027099003|261026140227099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: IqQnZkgtZdDE+KikcwfdQ/0DjKDzH/2XnvDjBEFkCp7xg65ZU5PYqdzsKEpZyhr0i3LXOVCu453Fu9VnI4gapXYy+nOSyEBzVpSu2ZmlHfkhUjmkXcIAJpBtZfiHcySd/wDkd2Q643BqxN9Ghl3L6mudDs5Jo0WG7Nu25zuYiPb11xobQ0RhoH8YUzcyqovThDg+8MZF30KBbeqSQL0SzjrCF7/IwdsLZIZLZU2sQOabIGxCGxCR7xb+RfixmPIkM5mDWie9L5mMf3E7R7tm+64Q1whfYc6i/48XcFre40ut6SUFjV4XMV9op4VNr6UMmUgYlLKM+L261sZLBNOfcSHuT0txrEYR6vZoqzHlNheKEmbp7M44x2v9pH8tNAwJicMdnts7OO0w+4d3n44JnWo/BSZdtu0G5E0DAxw/9f+YcC87at6srrxAQ0ZD0HhfUlzaczYHCtvt5TtiAva4dYF5LykS7uty8UUItfOlRszNUp0ndfYkC6hn97yZNlnKYxxr6jSrEW1vcOgt7PXPcPyF6rHyPp6H+P4v3oq9ngOaL3FK8nzB9KXgPzY8xSvbC2JZfbRFofRYv9ZBo2LAqWVyapE6dfK1Gs2270Ea+onWj8XjCCPCh9gxflSJ9qSmTcNm/Ft5RbJIcFO63Qw5QDlsU+kjZII0SiMGhRiTHSdjD+4TzHsTn8nn3ruR1olE
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY3PR01MB11075.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022075727099003)(261022105027099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QXlkZlZUVi9XZmJjRnB3OHpGMnlzUTQrUFNiU0Rmd0w5V3hjU3hOU2d2WmVW?=
 =?utf-8?B?OE5pT0JpSHM1ak9RblozRXZQT3lkcVBaK3E2ZVFQQmFzRGtNVWVqaDBDNzlU?=
 =?utf-8?B?YUpLQ2h0L3MyNVh5Zyt1Uit1ZlZvNWZZdFk3N1hxbnlDTGtPMUg4K3FmTGZS?=
 =?utf-8?B?MktPVWs1S0dGcmw4eURFOVBOU3lkdlBuY0dEMFVyeXU1SjF2S3RnU3JvS1Nq?=
 =?utf-8?B?eWs2VnJIeG1LOXVhODRFQ0pSbk1uTHdiejhzYzNiSG5TSTJnMHI1eWFlTDAy?=
 =?utf-8?B?TzlKOHkyK2U3UHk3YTdVSitJdWowOVN1Kzh0VG5WN3hIRkk4VFNKanFqbDJL?=
 =?utf-8?B?Mjk0Q0JKMFk2eGdZZFJSTld4dGROR0QvTndwVGpzRHkyOURCTDkwSEZuYk5F?=
 =?utf-8?B?U0xmWjlOM0tMQmJRaE9YY0IxTVMrejRXNk9YTll4RWNKZWFUNFgyKzBrZVUr?=
 =?utf-8?B?L3NnSVAxRVhsOTRBT20ySFBvWll3aHlNblpDM3pKVjRFVHpadHhyS2xiTHJW?=
 =?utf-8?B?Nk43YzRjaXZqZmtoR1llVU9LZkNOZ1RkZHU1Yndadk1IZDdaVzd4WU9jNlFu?=
 =?utf-8?B?TjA4MC8vdDVmUmtUVno5NWdudlFKbXJoNkdLb2M0Q3A3cTQ0bE1kOXczT1di?=
 =?utf-8?B?cFNxd1ZGQUZJT1RHNzZLMVJhSVlFTHhBbVp5YVkwL3hrL1l2S1dRcEQ5aFFQ?=
 =?utf-8?B?c0FEaTJYdjRHVHgrN2psamhEYWJhTmNYdU9hQlB6blNKN2FaU3kyRUJQbjBU?=
 =?utf-8?B?TUJDcllYRU1XNkJ4REkyNmhnSXpJdE9vdGdxZHBXUnA3LzU3cHZ6R3ArVWFP?=
 =?utf-8?B?TDhpamhaWUR2aFJlQVRINWowbHBxT2M4RzBlSEoxUC9rOUpqdEI0ZWpPOVda?=
 =?utf-8?B?WHhBelZNNHRHbXhlajRFZzBJY001SnRianA5SUwrd0o5MEdoVnZ4WkhOb1lp?=
 =?utf-8?B?QjFKTXRuK3dTdWRJbCt0SmhYdlk1VEd5eWFSSUpHaCt2QnpjSXJnTlVjQkM3?=
 =?utf-8?B?eEJEU3dOUlBTdUpETWVUNHVtbHFJQjU2Y1lXVlFNckZQaEhWSU1FaUJyTWVR?=
 =?utf-8?B?cFJaREFnWVVFV0J2blc5RERGQzg2Tk5TZUxZYkR0akZkWEFRK3p3aExuaUQ0?=
 =?utf-8?B?VldZWkZkR1BnZmxoRVpVRk44Y0hnYmkvQkV1OHE0OTFzMXdDTVg0QnpJaGFu?=
 =?utf-8?B?M3JZWU9STFh2MldWV0t4TFRZaEdlN0dFaVZhTHNNcHhOaXVQYWFFRGpZa3Ry?=
 =?utf-8?B?QTRyUXJmWkdwZ0RYUHVFdWV6TjNyUDdEcXY1WEYxblpMeWl2MTdSY1JUa1BS?=
 =?utf-8?B?UERLK0N6aFN5dEIxNlh0WUl1UHJCTjQ3SHFNQmJwRlFiVkJUd2pZeDdWRVY1?=
 =?utf-8?B?RU4xUlNJUTJjYzkzNWlrWGttL1hxSkMzM3RoTjQ1TGxFNi9NTG1FTkoyakVW?=
 =?utf-8?B?bzVOZzhnajM3QUVTUmRMcHBrU00vU2VydWp2NExmZEFRNnF3TVlNb1h3Uldl?=
 =?utf-8?B?a2o3eVlBald2UC9rY2RqTEVFb2xNS3RYL2FxUkVQNmhjb2JjY3BNRDJnK3lQ?=
 =?utf-8?B?ZlhWMVY5QUhmRElNYTNORkE3THhENlMxUXNyQVE3TTlDeUFQSjdrVUgwVjFZ?=
 =?utf-8?B?MXphclVvQzI1NkFSYTFGQU1yRFIzcFEyTWNCTHZ6Zk1UV09qYmRiWXAyVE54?=
 =?utf-8?B?R3QvKy9lcm8xVC92c3haWWwyRmlYM2J1Wk1Fb2xxcEJqSGNrOW9NcmlXdWU1?=
 =?utf-8?B?S1RSY1dyNy9zcWwyR0NXSmZ2ZnZITGhJNk5LSzhJK2RwTmN4S2FpTEVobUVF?=
 =?utf-8?B?Kzg1d3RydTZESElBeEc4dmQ3ZXZMZ0NrKzYxUzRBeGUxaEZVajRWTjlwSFRo?=
 =?utf-8?B?c3FaQ0h6SnlGMHlmUHdhOFQ5NW1lVjV2SVhvTzR2OGNIdGNXT0JpMlZad1l0?=
 =?utf-8?B?SUM3RW1aOHVaUGlwczdyVktKNWZxV29yY1ZGaGtBUGd1Nmd6aEg3N3FCbzVF?=
 =?utf-8?B?UEdpUUN3VndFNmVMeDdxandFaFhDZW4wdXYyUWJZZ21tNUhPVWhsRGVNRXZn?=
 =?utf-8?B?NjRkK1RhTGtWbHhMZ2JRV3pxY0RpQ2gvMjVEUXhoWlZ0T3N0Yk92WGNTV05u?=
 =?utf-8?B?dVkwMHJUQ0xlak9kOEJqWU1STnFHdWRBTytsb0FlNkhDbjVIYTNNMVBXLzVD?=
 =?utf-8?B?bmNOUGpTMkJMZGd4b1FqK3cxZG9TUlZneHgxV05kd3AyZXFXVkp2ekZVbHRC?=
 =?utf-8?B?MnF0MUZINkRTcFZpRE8xOG00TWVWR1dKbkllQ2JVRTdmeGdMc0dyOEJYWjlz?=
 =?utf-8?B?czBac29LRTE3QVA4eVhCVDNiTURydTVka08yVjQyS3o1WUVxNU9LTitJejlR?=
 =?utf-8?Q?5m7lTHDA/dCrbtNg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NThywGpyzKIcpzsFdis6lzz+bHFW+KZGDWFf0Fy0ArgjJjOAy7sijdeWm1gm+01jsLa7JK0SsQkKlbyi1akbECh2pm4k/ZN0IfeGJMBoObrfIfbXCLS8AFYfEvAPQN8UGlIn9bIs631JXIH+hjW1juOq2E1aZRhWaK1dmRZRHIJuSa59sKegMurDoWME8N2/c/vOCrA1BK+zS8f//Su7RJ2HLfgt3f/xsf1osIw7buk0VvChRuvl99SYYf72fibmO70hMkZ4Yfxh45AFT78v7O6bvi3hvJL+SD/555QQHpra4kWd8/EsMVWyB0LNX0kZ8Mb43eX8BPYghpT3wEQStQ==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY3PR01MB11075.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c99ca89-d6fb-4c2d-61bf-08df5a6ce99f
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 05:33:13.2030
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: r/M237sm2PMRzDnJBoXFaiwiV6o4WBj7HkKI+HrsNbrC1txbcbxWmTjjZ0Jsxe/JbQzFwzOW2DrFcZW497JPcT0OcCv7u09XBshPsTaG+3KyAZ+JSeMq/0nxUPB8UQI6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB12169
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 05:33:34 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25393

PiBBbG9uZyB3aXRoIGthcy1jb250YWluZXIgY2hhbmdlcw0KDQpKdXN0IHRvIGNsYXJpZnksIGl0
IG1lYW5zIEtjb25maWcgKGthcy1jb250YWluZXIgbWVudSkgY2hhbmdlcy4NCg0KVGhhbmtzICYg
UmVnYXJkcw0KU2hpdmFuYW5kIEsNCg0KLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCkZyb206
IGt1bmlqYWRhciBzaGl2YW5hbmQo77y077yz77yp77ywIERJVENfRElULU9TVCkgDQpTZW50OiBU
dWVzZGF5LCBEZWNlbWJlciAxNSwgMjAyNiAxMDo1NCBBTQ0KVG86ICdqYW4ua2lzemthQHNpZW1l
bnMuY29tJyA8amFuLmtpc3prYUBzaWVtZW5zLmNvbT47IGNpcC1kZXZAbGlzdHMuY2lwLXByb2pl
Y3Qub3JnDQpDYzogZGluZXNoIGt1bWFyKO+8tO+8s++8qe+8sCBESVRDX0RJVC1PU1QpIDxrdW1h
ci5kaW5lc2guaDk1QG1haWwudG9zaGliYT47IGhheWFzaGkga2F6dWhpcm8o5p6XIOWSjOWujyDi
lqHvvKTvvKnvvLTvvKPil4vvvKPvvLDvvLQpIDxrYXp1aGlyby5oYXlhc2hpLmY3NEBtYWlsLnRv
c2hpYmE+DQpTdWJqZWN0OiBSRTogW2NpcC1kZXZdIFtpc2FyLWNpcC1jb3JlXVtQQVRDSF0gc3No
LXBhbS1yZW1vdGUuY29uZjogUmVtb3ZlIGRlcHJlY2F0ZWQgQ2hhbGxlbmdlUmVzcG9uc2VBdXRo
ZW50aWNhdGlvbiBvcHRpb24NCg0KSGkgSmFuLCANCg0KPiBCdXQgaXQgYWxzbyByYWlzZXMgdGhl
IHF1ZXN0aW9uIGlmIHdlIHNob3VsZCBhY3RpdmVseSBkZW55IGJ1aWxkaW5nIHRoZSBzZWN1cml0
eSBpbWFnZXMgZm9yIGFueXRoaW5nIG9sZGVyIHRoYW4gYm9va3dvcm0uIEtjb25maWcgc2hvdWxk
IGRlLWxpc3QgdGhpcywgYW5kIG1heWJlIHRoZSBjdXN0b21pemF0aW9uIHNob3VsZCByZWplY3Qg
b2xkZXIgcmVsZWFzZXMgYXMgd2VsbC4NCj4gVGhvdWdodHM/DQoNCklmIHRoZXJlIGFyZSBubyBv
YmplY3Rpb25zIGZyb20gdGhlIG1lbWJlcnMsIHdlIGNhbiBwcm9jZWVkIHdpdGggZW5kaW5nIHN1
cHBvcnQgZm9yIEJ1c3RlciBhbmQgQnVsbHNleWUtYmFzZWQgc2VjdXJpdHkgaW1hZ2UgYnVpbGRz
IGluIGthcy1jb250YWluZXIuDQpBbG9uZyB3aXRoIGthcy1jb250YWluZXIgY2hhbmdlcywgd2Ug
bWF5IGhhdmUgdG8gcmVtb3ZlIHRoZSBzZWN1cml0eSByZWxhdGVkIHJlY2lwZSBjaGFuZ2VzIHdo
aWNoIGFyZSBzcGVjaWZpYyB0byBidXN0ZXIgJiBidWxsc2V5ZS4gDQoNCkl0IGlzIGJldHRlciB0
byBoYW5kbGUgdGhpcyBpbiBhIHNlcGFyYXRlIHBhdGNoIHNlcmllcy4gV2hhdCBkbyB5b3UgdGhp
bms/DQoNClRoYW5rcyAmIFJlZ2FyZHMNClNoaXZhbmFuZCBLDQoNCi0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQpGcm9tOiBKYW4gS2lzemthIHZpYSBjaXAtZGV2IDxqYW4ua2lzemthPXNpZW1l
bnMuY29tQGxpc3RzLmNpcC1wcm9qZWN0Lm9yZz4NClNlbnQ6IE1vbmRheSwgRGVjZW1iZXIgMTQs
IDIwMjYgNjo1OCBQTQ0KVG86IGt1bmlqYWRhciBzaGl2YW5hbmQo77y077yz77yp77ywIERJVENf
RElULU9TVCkgPHNoaXZhbmFuZC5rdW5pamFkYXIudjQ1QG1haWwudG9zaGliYT47IGNpcC1kZXZA
bGlzdHMuY2lwLXByb2plY3Qub3JnDQpDYzogZGluZXNoIGt1bWFyKO+8tO+8s++8qe+8sCBESVRD
X0RJVC1PU1QpIDxrdW1hci5kaW5lc2guaDk1QG1haWwudG9zaGliYT47IGhheWFzaGkga2F6dWhp
cm8o5p6XIOWSjOWujyDilqHvvKTvvKnvvLTvvKPil4vvvKPvvLDvvLQpIDxrYXp1aGlyby5oYXlh
c2hpLmY3NEBtYWlsLnRvc2hpYmE+DQpTdWJqZWN0OiBSZTogW2NpcC1kZXZdIFtpc2FyLWNpcC1j
b3JlXVtQQVRDSF0gc3NoLXBhbS1yZW1vdGUuY29uZjogUmVtb3ZlIGRlcHJlY2F0ZWQgQ2hhbGxl
bmdlUmVzcG9uc2VBdXRoZW50aWNhdGlvbiBvcHRpb24NCg0KT24gMTQuMTIuMjYgMDk6NTEsIHNo
aXZhbmFuZC5rdW5pamFkYXIudjQ1QG1haWwudG9zaGliYSB3cm90ZToNCj4gRnJvbTogU2hpdmFu
YW5kIEt1bmlqYWRhciA8c2hpdmFuYW5kLmt1bmlqYWRhci52NDVAbWFpbC50b3NoaWJhPg0KPiAN
Cj4gRnJvbSBib29rd29ybSwgQ2hhbGxlbmdlUmVzcG9uc2VBdXRoZW50aWNhdGlvbiBpcyByZXBs
YWNlZCBieSANCj4gS2JkSW50ZXJhY3RpdmVBdXRoZW50aWNhdGlvbiBpbiBzc2hkIGNvbmZpZy4N
Cj4gDQo+IGh0dHBzOi8vbWFucGFnZXMuZGViaWFuLm9yZy9ib29rd29ybS9vcGVuc3NoLXNlcnZl
ci9zc2hkX2NvbmZpZy41LmVuLmgNCj4gdG1sI0tiZEludGVyYWN0aXZlQXV0aGVudGljYXRpb25+
Mg0KPiANCj4gU2lnbmVkLW9mZi1ieTogU2hpdmFuYW5kIEt1bmlqYWRhcg0KPiA8c2hpdmFuYW5k
Lmt1bmlqYWRhci52NDVAbWFpbC50b3NoaWJhPg0KPiAtLS0NCj4gIHJlY2lwZXMtY29yZS9zZWN1
cml0eS1jdXN0b21pemF0aW9ucy9maWxlcy9zc2gtcGFtLXJlbW90ZS5jb25mIHwgMSAtDQo+ICAx
IGZpbGUgY2hhbmdlZCwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdA0KPiBhL3JlY2lw
ZXMtY29yZS9zZWN1cml0eS1jdXN0b21pemF0aW9ucy9maWxlcy9zc2gtcGFtLXJlbW90ZS5jb25m
DQo+IGIvcmVjaXBlcy1jb3JlL3NlY3VyaXR5LWN1c3RvbWl6YXRpb25zL2ZpbGVzL3NzaC1wYW0t
cmVtb3RlLmNvbmYNCj4gaW5kZXggZWExMjBiMi4uYzJlZTFmMyAxMDA2NDQNCj4gLS0tIGEvcmVj
aXBlcy1jb3JlL3NlY3VyaXR5LWN1c3RvbWl6YXRpb25zL2ZpbGVzL3NzaC1wYW0tcmVtb3RlLmNv
bmYNCj4gKysrIGIvcmVjaXBlcy1jb3JlL3NlY3VyaXR5LWN1c3RvbWl6YXRpb25zL2ZpbGVzL3Nz
aC1wYW0tcmVtb3RlLmNvbmYNCj4gQEAgLTIsNiArMiw1IEBADQo+ICAjIFNQRFgtTGljZW5zZS1J
ZGVudGlmaWVyOiBNSVQNCj4gICMNCj4gICMgRW5hYmxlIFBBTSBjb25maWd1cmF0aW9uIGZvciBS
ZW1vdGUgU2Vzc2lvbiANCj4gLUNoYWxsZW5nZVJlc3BvbnNlQXV0aGVudGljYXRpb24geWVzICBL
YmRJbnRlcmFjdGl2ZUF1dGhlbnRpY2F0aW9uIHllcyANCj4gQXV0aGVudGljYXRpb25NZXRob2Rz
IGtleWJvYXJkLWludGVyYWN0aXZlDQoNClJlYXNvbmFibGUgY2xlYW51cC4NCg0KQnV0IGl0IGFs
c28gcmFpc2VzIHRoZSBxdWVzdGlvbiBpZiB3ZSBzaG91bGQgYWN0aXZlbHkgZGVueSBidWlsZGlu
ZyB0aGUgc2VjdXJpdHkgaW1hZ2VzIGZvciBhbnl0aGluZyBvbGRlciB0aGFuIGJvb2t3b3JtLiBL
Y29uZmlnIHNob3VsZCBkZS1saXN0IHRoaXMsIGFuZCBtYXliZSB0aGUgY3VzdG9taXphdGlvbiBz
aG91bGQgcmVqZWN0IG9sZGVyIHJlbGVhc2VzIGFzIHdlbGwuDQoNClRob3VnaHRzPw0KDQpKYW4N
Cg0KLS0NClNpZW1lbnMgQUcsIEZvdW5kYXRpb25hbCBUZWNobm9sb2dpZXMNCkxpbnV4IEV4cGVy
dCBDZW50ZXINCg==

