Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10686.1797428973524414456
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 05:49:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=kumar.dinesh.h95@mail.toshiba header.s=key2.smx header.b=js26oNiw;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: kumar.dinesh.h95@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=kumar.dinesh.h95@mail.toshiba;s=
	key2.smx;t=1797428971;x=1798638571;bh=KbL9tJgsCQDJXJrAkQnQyppYU5qXhiogIAlObup
	kQSY=;b=js26oNiwkhue6LTpJxns606Up2Ob9O5VIHGMN4DgxnXH/u+TF9FqY3lZnfgOO+hKEofmJ
	+bE2MawrDaRApBP+WiEhr6vLBRGI3OXn9B/Fs016DyDrres/ZxaT1alxSRzLWke+tiTKz3NYD72nv
	tWh5V0YStLCPy8ZpzNENGXT/rEx6UL1wUxpZudhbxRPrjpEW/T8hWQX9TluqKvkizx3qhoCjeHLhT
	cOer3kvVrWZHUIK4dbRKJwaDbGyjYvwv6+yP/6SHB2EEEcyEaX8T2kATZfm6OWk7FCwsSpP9oCi2e
	huA8ZiwT18G+MrECr+klTwVCxj4fjqHxTZNlggHe/w==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6BGDnUqw3925918; Wed, 16 Dec 2026 22:49:31 +0900
X-Iguazu-Qid: 2yAb6Z6JwOVnBeAkNc
X-Iguazu-QSIG: v=2; s=1; t=1797428970; q=2yAb6Z6JwOVnBeAkNc; m=riMUwz1tlH3OvU/byT9OXNPFbJ3NO8tlWVqRcDjYhJQ=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jqFdk1FyNz1xnZ; Wed, 16 Dec 2026 22:49:29 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eKi4iyK3NPOoCmOmpfWAWZtkO+4T5v9r79Zla77RYtv4NHaulaNC1lHN00cmbHa3Wtq92wBBgesAwlk5Xi1SZvOjZDYrjQuIO0J7eAw+WsHaDM0rQr8SZXmHCLVzfwFS+ai658Nsd77dQNxjmA19RsAarUc8QAy7SVCKAGidWIgemNkDHjuuRlcsa0CjuLENFQ/4lNj/17Sw8owkifAF92+gwhIv1oX3V5us0m2MTKhHhg1GYLLxttMqgJKZU/st+/GcTP93/swnWEZfP8/VrtV2N+iWhY58riDS4fKQ+xkeIi6sKTI9xfu58BCE4CoC6+UQ/b2WYu1T+jCXwwdg8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KbL9tJgsCQDJXJrAkQnQyppYU5qXhiogIAlObupkQSY=;
 b=pHQzHa/KnfjnDyv7TBSuWx0EjMCUOlufmUJAIqJ1rhk+nE4S6FO62qf06YrOFepTDGGErTb2t2THRdC3UuobgHl2D1KGvj/uZCyv0qYcZsn4IL7PI+07pNJfchl1UClACqliYNd/QzhnkgALN2o2KQy8gcj36DEHjQXqSbjkBdj5sJ51cwRjfSWigStNM8U+AYwG/tu9Cc610TUB6D0PjzpHVemq4IMQ0+fsqRruH4rhHg9As5yjUSDUnXDRKH6cizgF1EE3EnHnkAfzxp5F+1qJwY0m5AoAHTO3XkBwYCY0gxmNZCYbtYYqgMMKpspZppDOuIfnl1QLKMJWlhue3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <kumar.dinesh.h95@mail.toshiba>
To: <jan.kiszka@siemens.com>
CC: <shivanand.kunijadar.v45@mail.toshiba>,
        <kazuhiro.hayashi.f74@mail.toshiba>, <cip-dev@lists.cip-project.org>
Subject: RE: [isar-cip-core][RFC][PATCH] Kconfig: Exclude security image from
 buster and bullseye builds
Thread-Topic: [isar-cip-core][RFC][PATCH] Kconfig: Exclude security image from
 buster and bullseye builds
Thread-Index: AQHdjJs7VjH7tL31r02hngVHmqAcg7dfriGA
Date: Wed, 16 Dec 2026 13:49:27 +0000
X-TSB-HOP2: ON
Message-ID: <OSZPR01MB8515FF1D3DDDEA9E345CCEEAAE5E2@OSZPR01MB8515.jpnprd01.prod.outlook.com>
References: <95b21354-93ee-4c8e-8825-3b5e9e95923a@siemens.com>
In-Reply-To: <95b21354-93ee-4c8e-8825-3b5e9e95923a@siemens.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: jan.kiszka@siemens.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OSZPR01MB8515:EE_|OS9PR01MB15443:EE_
x-ms-office365-filtering-correlation-id: a4c4725a-7c5c-4baa-bb80-08df5b7b66c3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|11063799006|6133799003|38070700021|18002099003|22082099003|261021121427099003|261022075727099003|261102123227099003|261022115727099003|261021135927099003|10067099003;
x-microsoft-antispam-message-info: cLofu8idFNZBfRDBwEArU3dF9AH8tat+YqXayUUSvgSecx4nfTJVqKLwaaZLVgBuDkAwvnjjQn+uFB/GPUzsfxKhsxCd8GceBNbHoV2hkpQopgvPtjEvkZNg8nqnW50EqxN1iCkH+EZkV6C4JNPE27yri/ccThyAkQWFjaYvFKRYQXUVgdXIuRAZoMFM72CPJ+Lu0l2ls4gWTCarHV/9BIlnjXHVrGeKP4kFW/5+etEGjTlAGq6JFIl2kKN7f4pWN9PmCOs2sdjg5dUQxcapW44alLuuIAdlsc7tk7EGjxE5u1WLf11Nfz1Kt4Nx6cMSl2lBjJF8yrMOHFp7b7egbgqvnY/85zetMRYyJ5mTcK0wM1dc2JpEhHXuS6WaFgXUMU/h27ackSDJBwqEmrpnlGVaEmzVsVjjJvaRvAP5Fnve2/M9DuEPMC9XNQ0oQhNnd4TuXO4EIDhz4TbxiTta1axj3iHbFE3BT7t9LGSJ0wpkKmDVxFcSmmZB6NGgguTdpIepVBIRb7kKxsC7S/H3KOpHN0XYEvjye6xYbUyQ6DNIrX48XrmQIgyqUR/2E4uM+IcRmUKKZupgAmGVyJpU9GCGJSPpkJdEQxQCB/VvPPODOx/Cd74XSj92RXvmLlBphmwKmRymvNeeS+HdUOl1QHuPLX2wOIgb2OeWXc0Qkz6Vz7A1dkgf+eeBZ/mc6UGkbD1BUYWTAi31x1IOZrpMAO8Wka2KRIU+80EgS20TwoQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSZPR01MB8515.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(6133799003)(38070700021)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022115727099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dktid2Z2cDJ4SFQzN2ViSTZaT1Z4cUthdHpuakZwM1Z1WGVrYTJRa05Rb21U?=
 =?utf-8?B?cndlL2JmeGJONHVMSEhMaWxJMmMza2NCQ3RPVk1pOE1KTllCS1NFbW4zMk9k?=
 =?utf-8?B?M0VYV0ZFcDZNeVZPbEZxRHp5bDNRaHJKdmN1aEcrM3lNNEJTRGM1clNUbm14?=
 =?utf-8?B?YlQ5dWZmNGRYMFIwUXlvVDBSbG85OFlmcTNRMUZYWnd6MFRkZGFUaGZqNGZn?=
 =?utf-8?B?WjVQOWtYN3VBck9LZGFzNUxoRDJER0h5TUc0TEhTVGNUdFcvRXNzbXlac1A0?=
 =?utf-8?B?OGhuV2JuMWhWOUcrRXI3K2U1M3Y5UVYwa0U5VnB1Wkx1UHFxelgvYVZiQlNV?=
 =?utf-8?B?eFE5akdtUnMrbzl2MGRPT01tL1VNVURTY1REcW1wSnJZVlU3T0lXeDJZSk80?=
 =?utf-8?B?eDI0QWRENG1SV3ZaOXlWM2lja3JLWVl6bDE1Tmx4VG9LT1RpYm9UalllSVhK?=
 =?utf-8?B?Qk14MlkyMXhyMjNncUcyc0VEYU02NStVTzVoVCt3N2t6bDBDNk12R2ZiTDNQ?=
 =?utf-8?B?TnNGalJiUlV3WXFHZFNRcDJ4akt1VTg2N0p6UGVBRXl0ZGc3dkFMWklqak1p?=
 =?utf-8?B?aUtxenZDaW1wYmpvQVdIQjNJSXpXQ3hTWVFZSmJBampyNWxwL2dKUjFPcXZl?=
 =?utf-8?B?d1U4MVhWbS9lMkF2TWk0U1BYb0V2TmE3ZHhyUDVwaXRON3Y5MXdnc1VZMnh1?=
 =?utf-8?B?bVhOb3BjYTA4YzlmbU9UdGg1NndGM0Fqd2lHbXdhVGN6OFdNZXRUUzhOZjR1?=
 =?utf-8?B?dEJYTlNEQ2NlN3VGaUl1ZVUxeEZpbkRQRzRwWm5aSXY0VTVCdWkyOTVqUUtj?=
 =?utf-8?B?R1hzOFZpeExXaTkxUkVzWGRob2hjZTZiYWhpcUl0MGNobE5IcmtnTUNXZmhu?=
 =?utf-8?B?QlBzWkl5S2Y2eklkVS8rYklpU2V2K1JJS1N2YXNQQUppb3VWVWJVSHBWVWgv?=
 =?utf-8?B?MXVLTEkyditQb29VRlh4cjlpc3lkbDVUb1F0U0cvRU4zOVFDUzNQWHJIOTVZ?=
 =?utf-8?B?eFdSaXdnVlRlRGRNajNPZHZGOXJIek9raWpFd0dXb29TNzNUR0syR0o2QVN2?=
 =?utf-8?B?RWt4Q29DNzg2Qmpod0c3Z2RTRE9KcTQwTHRFVWo3azR6ZFhmaThtU2VuU2pN?=
 =?utf-8?B?b3BpUTFGTTFtN210VmdjVGpoL3lsdjBVLzJKQjd4cUxaU1FoWWkzbVQrNTN6?=
 =?utf-8?B?ZitWazZDaFhzZmE1VXFYYVBmclZZQ2dJd092cC9TeFlpdlgzejhJVmtBL1dt?=
 =?utf-8?B?WXZLQnZXbUdBR1FwRzRyWU1jVmltQUlEeVlYOTdSQTA4azJGc1BBbHFVU3Uv?=
 =?utf-8?B?WHhocHE0bHhsaTVBUWZVa1YvU2VGZDVPYVVRUVdXbk42eXRjaDVVNDJSdHBt?=
 =?utf-8?B?dlFmeWJjOFkxYW41VG5WV2l1cnJGL3JoQ2tacXRwME84R2VWT1VGemhMV1Zx?=
 =?utf-8?B?ZElBMWFhaXZoUFpnb0FUYUROVTBYS0hLeVhrOW1aNmxGTDdhOTNWaXFUUGpB?=
 =?utf-8?B?YzNvaFNraDdZUjhuRG40YjRTdkRTeHlvM0Z5UUxUN1MrL2c5NGpqaGVBVXBE?=
 =?utf-8?B?ZzN1R2R6cEN4RHRxMlBmNnQ0bkdOdnMrUTg1SHVlVFZQZUR0VTdjZlFSdEtE?=
 =?utf-8?B?UFk1NDVxTThHVnUvMVcrQWZvdmZPSENWc1dMOFAyNTZLZ2dFcEd4TTk1WXdM?=
 =?utf-8?B?YXprVTkreklNMjJjM1V6L24vcjdnSjBtbXJvajcrK2lDMkI3eno4TExOeWg3?=
 =?utf-8?B?THRrK2h6ZENLVGUvcHozbkZNSExieHJ6L2ZHZms2c2hNM0xUd0wxOVF0eC95?=
 =?utf-8?B?Z2ZkRE1HVDVOdlpKRnRPV1p2bCs1TGd0YUJhYjUxQjN4cmRsQkErTlk4K0NX?=
 =?utf-8?B?MGF6OFQwSXgvYjliaEhzbDVsMTdFeXlwRWI4ZW9VUi9pNHF3OEdranZzZmZt?=
 =?utf-8?B?NFBITU1iNjArUzdnN0swVGZmcmtGVjJEV21VS1J6NWxFd2J1YXA0QUpzMy9I?=
 =?utf-8?B?aWVxYWxWeXBJaEwwMzErVjI3NzdTM0c0YlpRVEhwRGRiOHpTb1NWMWFWWGVZ?=
 =?utf-8?B?ckx0aXNnZC9qYStkYWd4Q3NiSmtRbVBHcTBBTFdhVGtDRVBtWkQ3R0RVQ3pj?=
 =?utf-8?B?Tmh4Y1dnSGUxSFdhMVRTeTFTUG9iclErUEJMd0J1eDBuenZSZGZDaUxxZnds?=
 =?utf-8?B?V2N2WkcvN2ZqMGpadlU5TkdldkZqTnBPWldIYlN3S0JuMmZPRVVEQTBPU2ph?=
 =?utf-8?B?UFZEV3ZxSXNsbjR6OWdoZFQrSUZqWVR2WHNLa3dFQ29BUWhEejVnaVl6Vmwy?=
 =?utf-8?B?eGtrVW5DSy93dmFVa2hsa01YaXNXVDBRS2tXMjBLSWxtMm1GSWhvRGFldkw4?=
 =?utf-8?Q?xOrbZectjVF/cIlg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PHpEPiBJhVImtNo4ldnRgjGATg1BsuOqXcf8jkFTuXYZOLKwe1TVX29xK7R3vkC6OUoYoipPa2enzsFKAVJb8h1mFUVOC9nPiynOFWzTbZt9zB8Bi1oY0dNDcKB4jaAaPOlqDPJa/EeaUpRic9eAJk0vbIAXx4StACCxuB74VV4ui1VDwa6a3TiUy74vqhsWDIAz5nX/I1FqkSwbAaA75XfjQfY7mX/UhTKzDJC3tLMgkKzsEK51inlT0s96FvcdxO4MtCZoC1eR05Jon4TJHIdjTWgmU/Nb3x/+bI/HSBEQZG33AsKM/uY8zgfpHzxdi7weiYlglik1n77Mh+qHMQ==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSZPR01MB8515.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4c4725a-7c5c-4baa-bb80-08df5b7b66c3
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:49:27.2689
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: J60NX0tS97IcIXOwQcYy9eocuJKNAcvHB43t+CsC2g4c8m9BabsM96Z+sLQKnZ4Er2l3XpejlHeO2cNtEEHS+kzEIJbgSRevbMRpNp32kp8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB15443
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 13:49:40 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25421

SGkgQWxsLA0KDQpJIGFncmVlIHRvIGFwcGx5IHRoaXMgY2hhbmdlIGFuZCBkcm9wIGZ1cnRoZXIg
c3VwcG9ydGluZyBzZWN1cml0eSBpbWFnZSBmb3Igb2xkZXIgdmVyc2lvbnMgb2YgRGViaWFuIGJl
Zm9yZSBCb29rd29ybS4NClNXRyBhbHNvIHBsYW5zIHRvIG9ubHkgc3VwcG9ydCBib29rd29ybSBh
bmQgbGF0ZXN0IHN0YWJsZSBEZWJpYW4gdmVyc2lvbiBmb3IgSUVDLTYyNDQzIGNvbXBsaWFuY2Ug
YXJ0ZWZhY3RzLg0KDQpUaGFua3MgQEphbiBLaXN6a2EgZm9yIHBvc3RpbmcgdGhlIHBhdGNoLg0K
DQpSZWdhcmRzLA0KRGluZXNoIEt1bWFyDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpG
cm9tOiBKYW4gS2lzemthIDxqYW4ua2lzemthQHNpZW1lbnMuY29tPiANClNlbnQ6IFR1ZXNkYXks
IERlY2VtYmVyIDE1LCAyMDI2IDc6MjAgUE0NClRvOiBjaXAtZGV2IDxjaXAtZGV2QGxpc3RzLmNp
cC1wcm9qZWN0Lm9yZz4NCkNjOiBrdW5pamFkYXIgc2hpdmFuYW5kKO+8tO+8s++8qe+8sCBESVRD
X0RJVC1PU1QpIDxzaGl2YW5hbmQua3VuaWphZGFyLnY0NUBtYWlsLnRvc2hpYmE+OyBkaW5lc2gg
a3VtYXIo77y077yz77yp77ywIERJVENfRElULU9TVCkgPGt1bWFyLmRpbmVzaC5oOTVAbWFpbC50
b3NoaWJhPjsgaGF5YXNoaSBrYXp1aGlybyjmnpcg5ZKM5a6PIOKWoe+8pO+8qe+8tO+8o+KXi++8
o++8sO+8tCkgPGthenVoaXJvLmhheWFzaGkuZjc0QG1haWwudG9zaGliYT4NClN1YmplY3Q6IFtp
c2FyLWNpcC1jb3JlXVtSRkNdW1BBVENIXSBLY29uZmlnOiBFeGNsdWRlIHNlY3VyaXR5IGltYWdl
IGZyb20gYnVzdGVyIGFuZCBidWxsc2V5ZSBidWlsZHMNCg0KRnJvbTogSmFuIEtpc3prYSA8amFu
Lmtpc3prYUBzaWVtZW5zLmNvbT4NCg0KVGhlcmUgYXJlIHVwY29taW5nIHBhdGNoZXMgdGhhdCBy
ZWx5IG9uIGZlYXR1cmVzIG9ubHkgcHJlc2VudCBpbiBib29rd29ybSBmb3J3YXJkLCBwbHVzIHdl
IGFyZSBub3QgdGVzdGluZyBvciBldmVuIHF1YWxpZnlpbmcgb2xkZXIgRGViaWFuIHZlcnNpb25z
IHdpdGggdGhpcyBjb25maWd1cmF0aW9uLiBTZWxlY3Rpbmcgc2VjdXJlIGJvb3Qgb3IgZGlzayBl
bmNyeXB0aW9uIGlzIG5vdCBhZmZlY3RlZCBieSB0aGlzLCBqdXN0IHRoZSBzZWN1cml0eSBpbWFn
ZSBpbnRlZ3JhdGlvbi4NCg0KU2lnbmVkLW9mZi1ieTogSmFuIEtpc3prYSA8amFuLmtpc3prYUBz
aWVtZW5zLmNvbT4NCi0tLQ0KDQpUaGlzIGlzIGp1c3QgdGVjaG5pY2FsIGVuY29kaW5nIG9mIHdo
YXQgd2Ugd2VyZSBkaXNjdXNzaW5nIGluIHRoZSBUU0MgY2FsbC4gQ291bGQgYmUgYXVnbWVudGVk
IGJ5IGNoZWNrcyBpbiB0aGUgc2VjdXJpdHktY3VzdG9taXphdGlvbiByZWNpcGUsIHRoYXQncyB3
aHkgaXQncyBhbHNvIFJGQy4NCg0KIEtjb25maWcgfCAxICsNCiAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKykNCg0KZGlmZiAtLWdpdCBhL0tjb25maWcgYi9LY29uZmlnDQppbmRleCAxNjM4
MTNiOS4uYmU3YTc4M2EgMTAwNjQ0DQotLS0gYS9LY29uZmlnDQorKysgYi9LY29uZmlnDQpAQCAt
Mjg3LDYgKzI4Nyw3IEBAIGNvbmZpZyBJTUFHRV9TRUNVUklUWQ0KIAlzZWxlY3QgSU1BR0VfU0VD
VVJFX0JPT1QNCiAJc2VsZWN0IElNQUdFX0RBVEFfRU5DUllQVElPTg0KIAlkZXBlbmRzIG9uIEhB
U19TV1VQREFURSAmJiBIQVNfU0VDVVJFX0JPT1QgJiYgSEFTX0RJU0tfRU5DUllQVElPTg0KKwlk
ZXBlbmRzIG9uICFERUJJQU5fQlVMTFNFWUUgJiYgIURFQklBTl9CVVNURVINCiAJaGVscA0KIAkg
IFRoaXMgZW5hYmxlcyBzZWN1cml0eSwgZW5jcnlwdGlvbiwgc2VjdXJlYm9vdCBhbmQgc3d1cGRh
dGUgZm9yIElFQyA2MjQ0My00LTIuDQogDQotLQ0KMi40Ny4zDQo=

