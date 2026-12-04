Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1656.1796342562403811813
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 16:02:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=o1VWOSUK;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1796342560;x=1797552160;bh=u6r3mId0xsCa1qaWtZfYFe5EaX3a2CVh7ayZ5
	OM/gyU=;b=o1VWOSUKs8xh94rcxGZgUU+7udl4VsuEjmkh49teE8T8y+5Za4OG2DPotVQxSP4M1do
	zBwIPRE2T2ouILE94B/CCIictTC2XCZMR6BJ5BLqKRFra4eR2dLiWBRAriYpGI3FaJr6WoNshFweN
	quUTT0vrsbXE5zCvyevdOv+O5K8lOZLeSH6oTrS1bsKcdY19Cyr2F8B+sjRTeiV79cCwK904cmCH5
	15ALBpALe8QSPnnMiq4sV4eTVaaOvL72hRaMGoiX/AOoF+jrjGNpI8HawzvnJ//VlzxSdmtI9+0dv
	HxzesqyUulzrmn53TnAjDyAUN1c2UlVfMwb+GCVqDQhA==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6B402dFR682942; Fri, 4 Dec 2026 09:02:39 +0900
X-Iguazu-Qid: 2yAbofA4lOdjQHVFD9
X-Iguazu-QSIG: v=2; s=1; t=1796342559; q=2yAbofA4lOdjQHVFD9; m=++diXjhT0dimLb5SIcboIQr2RGW0AUKgha/vGzPrPuQ=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jgWs95Hb5zyPQ; Fri,  4 Dec 2026 09:02:37 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jr4hskgnQVXjqPkU+V+rxFeCUNsb0/65NClR8OeQyHLetjH2k8a/3KbXFoTLLIlV7cMrL8nLVH36ozU8/tj1UuxrqHeBt7NDn4GtRgVNbXHzMGB827zho0yWBfabSos6nkm9nuJ2vY2zIUgjSTVFtvgw6eoZtyYqJlTwk8HE2xq+0JEqiFWeAqbCmET8uLlOXwfaf2mRicjADWvucATPQkyInIaOn3AIwVen/MHld094xPwCoKLoZLkVAQeD+F1ZRLJIFv2r8ogXHFEcwXSIsa5dw19ToSeYJ8v9MXuikS7mmcMEHokj38KzNd5FaDxSZGp4VUO4kVoValb3fbHVFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u6r3mId0xsCa1qaWtZfYFe5EaX3a2CVh7ayZ5OM/gyU=;
 b=KAOP8w1vb7m/ZdzQ8fndX3f41BPYLTu5MdNQDUUgFJPPhajXGn0NdS3Tm5F9FaYtoniPLfT+84CxXmcEBBNOofSxDMARJ9D+bKjge4KT506XnhsNRKhsHaEtUDsaSdyYyxUrWf0TNnWh3bgEPs1hQQsyy2kjuAwgHKxxffDKZnXpfSZ7pYAVFHl0XvnkENWgjbAPNHLMBFoX9SRaCQb7QL4OJIPXnxaIEulCaLPk4JesdKskjhUZKbLLRylH2ukuHpBeQTNnCNU6mEvnDMOX1HC+jTgL8B59SLmAOerorBCvnIsJ25KjA/FPQFPCsJKe4dnJD/lru20jPNmXsiGXPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <claudiu.beznea@tuxon.dev>, <pavel@nabladev.com>
CC: <cip-dev@lists.cip-project.org>
Subject: RE: [cip-dev] [PATCH 5.10.y-cip 00/69] i3c: Backport I3C support for
 Renesas RZ/G3S
Thread-Topic: [cip-dev] [PATCH 5.10.y-cip 00/69] i3c: Backport I3C support for
 Renesas RZ/G3S
Thread-Index: AQHddok9jnhS2BPEv0mDi2aejVq0vLdKoVaAgADRlICAAKK0YA==
Date: Fri, 4 Dec 2026 00:02:28 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB14818C6F5F88631B0345455ECCD4A2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
References: <20261117114553.1484215-1-claudiu.beznea@tuxon.dev>
 <TY7PR01MB148181FCF588DAFADE5E80A90CD4B2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
 <19ec489c-567a-4ab3-a611-b462eb7212bc@tuxon.dev>
In-Reply-To: <19ec489c-567a-4ab3-a611-b462eb7212bc@tuxon.dev>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|TYCPR01MB6654:EE_
x-ms-office365-filtering-correlation-id: da8f8e68-4f5f-45a1-916a-08df5199e2e8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|38070700021|56012099006|261028144727099003|261022105027099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|22082099003|18002099003|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info: m0RcXx+xPstw3O+IGXakuuAL9yLYN2kjTW5FgCCMAe0kpA7FzgwlWNz1u6OPMTuvymHGqqWbIWP9Kgoiz8BzgsM6NTmCCjgpuxPIQej4FL+BdhJHGNYuFTki8clJ5GAmbpv27zBNsv/WCrXv6OUzopG9yJmZGdK2uCa4lQvzvcCm3ZqCgkZx07ZW0yaY08OLZnESUOgXDiMHlBVnam8waYaL+FVyXyGZQPpFbIWH5HPVJBSkAvT2wvBqa1rk7kWzO1InCEUe+JScqrPHx/X8XQCNuj14k8TQixoXoWYiqHDVB3HChPZ0q89lxJpFWggUDUntdTW5+1LFbHgSPpsPGpHemS7nKVsFlLiO61RSX+RmiGNPUwm5ZpTv4tHeuBg/y3ROJaoKagVpWx7vcCw54qlRn1OIdywHLZvhgvfftqeatKkgeYjoI+i843g1fLRkNUpkzXPyaaCSp6tG9EyayKKu5In3HDs0GgyVPdPQfI+BS2z1LnrgjYz8ISXzGA3ZqHBXOytj4jmZgqyuLA4/o9BOWdGamdlXKhHqZwGTlvXPDVRzXOL4ewXv0xGvaiwU3j9hOU4XiYqLCrkGCFoCXOdDgsBYJ0dc6MjUhUsMnXaUXZVeM3qOso7MBckhj6MtSMAy3CxP2gqFYSPNlpoUchQXgNZaUvLNhWOadPFdKqYdIjnixPRbc/6jC1/h5qusVrtXaOwwpZf7lji6xJohx3OW+im3Nj51B9j6888PHz4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(38070700021)(56012099006)(261028144727099003)(261022105027099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?akpiWFFqeTBnTU1nUUJXUU9qZHh5TzB0ZE0rNUl6bDNpSkl0RFRBK0s5TzFk?=
 =?utf-8?B?WmFPc1lHOWdsc2wrS2lQRmRFbGg3YWpKSG5Qb3lyK2FCQlJtYzI1dm55ek9m?=
 =?utf-8?B?Y1RUekxSbFdFQ3hUaGYzemJXSUxCWkdyN0Q4NmxnVGp4U25ZMlQyYjB4NFFZ?=
 =?utf-8?B?b2ZqVFVScXU1V2F6b2diakQvbUxiYkNkOHdhNE1SU3E4anA2SGZVZTUzRzJu?=
 =?utf-8?B?MGxwZlhvNVFQNmJaNFhRUVdEdldUOHd5R21sL2JVbStGS1R6QVpNdXhaaEE4?=
 =?utf-8?B?VTQyelRPVUVMaWNuN1NXVEw1ZXhhV0kxOUc5ODFjckcwb0dOeERwbjRaMjhp?=
 =?utf-8?B?NXNBRzhzeHZxK2xrUlV5S3FRYXIvVU1BSXBlY0hRaXpTOENpOXIxd1o3N1pP?=
 =?utf-8?B?ZkhIMFNZT0NjampheW0vTGk2a3dFNXFrdW14UWdJTWh2VzZXV1lOak9jL0VC?=
 =?utf-8?B?VDBIK2dRN0VPTWVQa1ViVjAwUzhIN3E1UUZjMDB1MXlRSUxxazR6dnF0UitI?=
 =?utf-8?B?OEJ6a1BFeEE0YmZ5MGFIc2NjRkExZXhXR0p2dmZmMGtFbERoYUdsbUZmUVRT?=
 =?utf-8?B?OWIvWE8xV0x4WHpPSUl1L1A4b2F5a3ptNTY0S0RONFhOa2x2QXltakNEL1lI?=
 =?utf-8?B?Z1R6dVJJcy93OTlhU3dYV1ZMcXVZOFZVaG9mb1VhbzBJUUlUQWpWbFk0RzE1?=
 =?utf-8?B?RkMxQ21XMldwT1VHdElwSEE5dUdLaWNaUDRlUSt0UmdDeDRMdUFuYS9qWHF2?=
 =?utf-8?B?VEV2UFJ0TWw3aHNOYVFiV09CcEhoRG1ueHJqV254TU9zdzNTUnYyQVJad0dy?=
 =?utf-8?B?KzMrNUtGQ0VFSFBKelN3OWErWkhOdzFZZXJhaURIVkFNdHdwb1J2SjZDbUxG?=
 =?utf-8?B?bk93YUI4ZUU4aExVejRsQXJmOUhINGtDazN6WjErMm5panVQd04wVXBOQkhn?=
 =?utf-8?B?ckw5cG9WR0N0Ui9tVG5MNG5Dc3JJaWhmak00R2dJRG5BaWhuMnFyYkRkMlRn?=
 =?utf-8?B?SzlYdHY0eUxNUFlWMG5QVE0zN1JzbWhQWDJUQVhheW1xdFVINWUxS1FvUEpq?=
 =?utf-8?B?enNtdE83TXJ1RThpMklUTVNDVkd5WVBDTnAwOGdsbEQzSHZYRGhGNU9SZHg2?=
 =?utf-8?B?dkNReExwWWVLTXZIcGZwYkRmdmdSelE1T29CcGRPdkdqVzFXZG92cnpmbjFm?=
 =?utf-8?B?Q1RCMWsxMUdnNGhnTU5vb0RtMmJhb2t0bmZsczl5TUl1NENrdys5ejZSMzVo?=
 =?utf-8?B?R1FkdWZ5QSsxby9UNmpIRVh2UjNmWVlLdHJPQm1odTNkWlhDbUxXWS9IanRj?=
 =?utf-8?B?SGx4WGxtQnYwekZ3clYybWEvMkdjQVY0bloxdWhqZmhKUHZCdGwvdTdKM28x?=
 =?utf-8?B?ZHNtcWMwK3dlTjdWSzY0UWtIdjdnQ0FDWFkvU0RoN1RYVXdheDZZUWdXTUMr?=
 =?utf-8?B?LzQ1TnRhenNLY3NJaFJXbCtzNlRUK3ZZYWxRTGhhN1hXQk55UkxVa1JyVGhU?=
 =?utf-8?B?ZVNtVXR3a0FLeXpkVnhvQTM0b1JRcFJLZTVKZG43bExpalNNcHNqUFRYZ0Zp?=
 =?utf-8?B?TEd0TG0xWFJuUDVaRVdhbUUxRVFDZGdDZC8xenplNlpZT2RxTnordGduUXdG?=
 =?utf-8?B?eGE4MHRzT1BBTzRDbWhwRXNaNTQ1RHRWV2ErMkVjQVlJK3FZZXRmY3c5WnBW?=
 =?utf-8?B?bTZTUGN3WjdSQnl2NGJwZmExcFhyR3VWMWovYzNpbng1QlplMmNudXJFSFhU?=
 =?utf-8?B?Z1lPcWlwTjFOejd4bWdaQkhWcElQdmdKcmUwWXhiQlRjaWE2U3IvRXNwWEZK?=
 =?utf-8?B?TFN1T2o1YnN0ODJnZXMwMS96SHVDcEFuT0NkMnBhL3Z0T0JoY1JpRTFDTHFo?=
 =?utf-8?B?RzkyS0lFa1NEWW9rdTVWUUtsUDcvQ2hTNFovOWp0eDRRVWdnRmxXNWllU2dj?=
 =?utf-8?B?YjQ3YS93Rm9uSzhpTWJwYTlLL1NGTGJFd1hzTlF1SXp1aUdVRjU4QWsyZGtt?=
 =?utf-8?B?YmFBSlVvTGNUQ2hzYWVLbGt1QTNVNmJvUUo5VTZYenJxWEZlUTZNTmwwSXF0?=
 =?utf-8?B?OThsam9Ubndack5GMVpmTjdqT1VWN0RxMHZEcU84UlF4Slc2TkxTdWhzbXVH?=
 =?utf-8?B?b1lBVHNKOWx5TjlqaGxNODVhQU52WDFoemhCQm5JYVdrQjM1TUoxM2E1cVlx?=
 =?utf-8?B?Q2lkRWpaZGxyUjF6N2YvWmNDVjV6NVNqdExDMGl3dEV2UU9FUERBT1NxR3Bk?=
 =?utf-8?B?dUxiZ2l4b09BTjMvb1loT0VhVUpBQ3lLZVhLMzY3WG1CNVdpNVZubTd5UWQz?=
 =?utf-8?B?YWl0ZCtUS0JLT0pqb3FYM1Q0Szd0VTBvcWtFb3AwRWlFRHp4THJGa29Wb2sz?=
 =?utf-8?Q?17xUpi6NV5SFqD2E=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: UWW8APHmvAfz0lV3xX9+ngGiwgCzXb52AmsgR0X4/8P5dozdJ5fpE/meblvNwnPLs9KKpce9tfG5pjhBxPw/ph2Yeezi4N0g3+SuEUoT1moFxVzvXM0ZtOhb9hzefeawfPECgsePRlsZnJNAnRqCILVRzs/V1x1AueysPTf76FjgSwfp9K5r1OmoDXggkJscIWgGlk/0KijrV4tY8H68033+OqTE18yFoQFla5T9iihmIPd+WugpU3XRT0fxzgxXoBbaU+n+ofyJ8zOhe0WLp8JIYkruVFDYJ8jbI4295+c5jFurf6ecmQg9MCtLMI+cNyJbJUK5xGKK0ZS3cUA4HA==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da8f8e68-4f5f-45a1-916a-08df5199e2e8
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 00:02:28.7907
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +c31j6CcH0jfLmTrgEl4EgSVf33TJeGcka7p6pOvfkeiHZSur09/ajxztLRk+RRlARH6286JrMhDA4F9edVUwn3SwtF6mG2ln8tdOrKz0bAnnQnVrhUxYMXuY3J7x25R
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB6654
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 00:02:52 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25297

SGkgQ2xhdWRpdSwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBjbGF1
ZGl1IGJlem5lYSA8Y2xhdWRpdS5iZXpuZWFAdHV4b24uZGV2Pg0KPiBTZW50OiBUaHVyc2RheSwg
RGVjZW1iZXIgMywgMjAyNiAxMToxMCBQTQ0KPiBUbzogaXdhbWF0c3Ugbm9idWhpcm8o5bKp5p2+
IOS/oea0iyDilqHvvKTvvKnvvLTvvKPil4vvvKPvvLDvvLQpDQo+IDxub2J1aGlyby5pd2FtYXRz
dS54OTBAbWFpbC50b3NoaWJhPjsgcGF2ZWxAbmFibGFkZXYuY29tDQo+IENjOiBjaXAtZGV2QGxp
c3RzLmNpcC1wcm9qZWN0Lm9yZw0KPiBTdWJqZWN0OiBSZTogW2NpcC1kZXZdIFtQQVRDSCA1LjEw
LnktY2lwIDAwLzY5XSBpM2M6IEJhY2twb3J0IEkzQyBzdXBwb3J0IGZvcg0KPiBSZW5lc2FzIFJa
L0czUw0KDQpbLi4uXQ0KDQo+ID4+IEZyYW5rIExpICgzKToNCj4gPj4gICAgaHdtb246ICh0bXAx
MDgpIEFkZCBOWFAgcDN0MTA4NSBzdXBwb3J0DQo+ID4+ICAgIGh3bW9uOiAodG1wMTA4KSBBZGQg
aGVscGVyIGZ1bmN0aW9uIHRtcDEwOF9jb21tb25fcHJvYmUoKSB0bw0KPiBwcmVwYXJlDQo+ID4+
ICAgICAgSTNDIHN1cHBvcnQNCj4gPj4gICAgaHdtb246ICh0bXAxMDgpIEFkZCBzdXBwb3J0IGZv
ciBJM0MgZGV2aWNlDQo+ID4NCj4gPiBEdWUgdG8gY2hhbmdlcyBpbiB0aGUgTFRTLCB0aGlzIHBh
dGNoIGNhbm5vdCBhcHBsaWVkLg0KPiA+IENvdWxkIHlvdSBwbGVhc2UgcmViYXNlIGl0IGFuZCBy
ZXN1Ym1pdD8NCj4gDQo+IEkgdHJpZWQgcmUtYXBwbHlpbmcgdGhpcyBzZXJpZXMsIGFzIGlzLCBv
biB0b3Agb2YgdGhlIGxhdGVzdCBsaW51eC01LjEwLnktY2lwIFsxXQ0KPiBicmFuY2ggYnV0IEkg
c2VlIG5vIGZhaWx1cmUuIFRoaXMgaXMgdGhlIGdpdCBsb2cgSSBoYXZlIGFmdGVyIGFwcGx5aW5n
Og0KDQpUaGFuayB5b3UgZm9yIGNoZWNraW5nLg0KSW4gbXkgZW52aXJvbm1lbnQsIHRoaXMgaXNz
dWUgb2NjdXJzIHdoZW4gSSBhcHBseSB0aGlzIHBhdGNoIHNlcmllcyByZXRyaWV2ZWQgZnJvbSBw
YXRjaHdvcmsgDQp1c2luZyBgZ2l0IGFtYC4NCg0KU2luY2UgSSBjYW5ub3QgYXR0YWNoIHRoZSBw
YXRjaCBzZXJpZXMgdG8gYW4gZW1haWwsIEkgaGF2ZSBwbGFjZWQgaXQgaW4gdGhlIGZvbGxvd2lu
ZyBnaXRMYWIgc25pcHBldC4NCiAgaHR0cHM6Ly9naXRsYWIuY29tLy0vc25pcHBldHMvNjA5Nzk5
OA0KDQpgYGANCnpjYXQgc2VyaWVzLnBhdGNoLmd6IHwgZ2l0IGFtIA0KQXBwbHlpbmc6IGJpdG9w
czogYWRkIGdlbmVyaWMgcGFyaXR5IGNhbGN1bGF0aW9uIGZvciB1OA0KQXBwbHlpbmc6IGkzYzog
U3RhbmRhcmRpemUgZGVmaW5lcyBmb3Igc3BlY2lmaWNhdGlvbiBwYXJhbWV0ZXJzDQpBcHBseWlu
ZzogaTNjOiBBZGQgbW9yZSBwYXJhbWV0ZXJzIGZvciBjb250cm9sbGVycyB0byB0aGUgaGVhZGVy
DQoNClsuLi5dDQoNCkFwcGx5aW5nOiBod21vbjogKHRtcDEwOCkgQWRkIHN1cHBvcnQgZm9yIEkz
QyBkZXZpY2UNCmVycm9yOiBwYXRjaCBmYWlsZWQ6IGRyaXZlcnMvaHdtb24vdG1wMTA4LmM6MTMN
CmVycm9yOiBkcml2ZXJzL2h3bW9uL3RtcDEwOC5jOiBwYXRjaCBkb2VzIG5vdCBhcHBseQ0KUGF0
Y2ggZmFpbGVkIGF0IDAwNjYgaHdtb246ICh0bXAxMDgpIEFkZCBzdXBwb3J0IGZvciBJM0MgZGV2
aWNlDQpoaW50OiBVc2UgJ2dpdCBhbSAtLXNob3ctY3VycmVudC1wYXRjaD1kaWZmJyB0byBzZWUg
dGhlIGZhaWxlZCBwYXRjaA0KaGludDogV2hlbiB5b3UgaGF2ZSByZXNvbHZlZCB0aGlzIHByb2Js
ZW0sIHJ1biAiZ2l0IGFtIC0tY29udGludWUiLg0KaGludDogSWYgeW91IHByZWZlciB0byBza2lw
IHRoaXMgcGF0Y2gsIHJ1biAiZ2l0IGFtIC0tc2tpcCIgaW5zdGVhZC4NCmhpbnQ6IFRvIHJlc3Rv
cmUgdGhlIG9yaWdpbmFsIGJyYW5jaCBhbmQgc3RvcCBwYXRjaGluZywgcnVuICJnaXQgYW0gLS1h
Ym9ydCIuDQpoaW50OiBEaXNhYmxlIHRoaXMgbWVzc2FnZSB3aXRoICJnaXQgY29uZmlnIHNldCBh
ZHZpY2UubWVyZ2VDb25mbGljdCBmYWxzZSINCmBgYA0KDQpCZXN0IHJlZ2FyZHMsDQogIE5vYnVo
aXJvDQo=

