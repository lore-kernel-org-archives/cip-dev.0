Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26001.1796012620955799555
 for <cip-dev@lists.cip-project.org>;
 Sun, 29 Nov 2026 20:23:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=shivanand.kunijadar.v45@mail.toshiba header.s=key2.smx header.b=m8SaAz7n;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: shivanand.kunijadar.v45@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=shivanand.kunijadar.v45@mail.toshiba
	;s=key2.smx;t=1796012617;x=1797222217;bh=JYShEcHh+7BAwv1tR+Mdl/FIpDnFCAPGBxNS
	2+i3dVY=;b=m8SaAz7n39Du00/mom34++nX5cDl5PO31VJtZhnrGBtzXXU4yM44UM5MT4xc0d6oqk
	476mZlzs/XXwtUj9uIIPE8MQ/oLizFxOBL7r0wklAKY7SLan78x1K0MmCXGVWzx/Gx7vZILOZcy1v
	I6j+G0SOc8+sy2er0ZqVTITgl8/6k4OGBONn1uTuEpFEsePRLyF63zEhP5rZoXO4sYYRkkW+QABox
	x387NjzrQcPP22VZ2mDvzxAkyB/cqmlg4TRxY4AJgcMMFpbpGopcUITuzbmYMbjjmW6wQY1Y07Itr
	YeYjxLzDnOGuERMHXS4EidUnV29NOGTEZ0kKe5Du4zwNQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6AU4NbGj736568; Mon, 30 Nov 2026 13:23:37 +0900
X-Iguazu-Qid: 2yAbgtIaJeYmD7SmHw
X-Iguazu-QSIG: v=2; s=1; t=1796012616; q=2yAbgtIaJeYmD7SmHw; m=VFRP3frlYFp3S8g46s2ZPKt/WST9NsEFMz6/hp9Kvx0=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jd9r84s8bzyPQ; Mon, 30 Nov 2026 13:23:36 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gp7bdx6fKAwQN+/Gzn53W6qWO3erIqce6YYc/HYTcwglWufutxU6pEzgdgXNsXcvFqsiiDYhjzV32x402qnTcOswsqoXuLbiLkCAxw8bCATOq10r6ki+/o4GdNXIAl4QA7sW/JxnsqZtCLAY6vXo0E/KAeiJW17ijpGYHkopNxNVffKckgjA3NGAlBqckjMtn0EVn70W/E6iT2HeM6aK6yh4H7Xk8OxspJd6ml3Qxz1a3tgSqFqFiNfZ+gCJPD1fwljcaBeIiLz1u/qP5g2umQHjd9Wfl6+5JdacoPQu2YRpoefua2HsHFmDbQDhWK+rBh34Km7BWQs+375+GxJBuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JYShEcHh+7BAwv1tR+Mdl/FIpDnFCAPGBxNS2+i3dVY=;
 b=l0yw27fopXIWKMSGQR/NcGRdCCgxWdZG7zad0N+efnFJNhSDYMGf0msbqS/8+GZRZRz4SsyMYORlTdmfqaXvCaSkG4dKMqCMsw92WBPncwQ4ehbg1ngzemzk6qJlKYzxEgw8nFS5buPfHUM/ozAVYZFeR9ux8QM9t2JXDXjyWdFbHDvQO3SPwj4jRvJsFlMKV8s/mst3wFXgOVLcDdSmMhxbvHpPUfBVEdG9MTAMY0FtdZrnTTBWk0J+dzv91ktoBIpRQiK2TIxgwLSH+akkgW+wPaabBu0ZlaKrljllhL9Tj6doJrARJ+km7n52CpAMYW7noXqMAE5x19JfDOXUpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <shivanand.kunijadar.v45@mail.toshiba>
To: <jan.kiszka@siemens.com>, <cip-dev@lists.cip-project.org>
CC: <kumar.dinesh.h95@mail.toshiba>, <kazuhiro.hayashi.f74@mail.toshiba>
Subject: RE: [isar-cip-core][PATCH] factory-reset: Fix unconditional
 stop_watchdog() invocation
Thread-Topic: [isar-cip-core][PATCH] factory-reset: Fix unconditional
 stop_watchdog() invocation
Thread-Index: AQHdfnbMj7XeX8T7AEm6wB65OE12JrdB/iSAgAQJgZA=
Date: Mon, 30 Nov 2026 04:23:24 +0000
X-TSB-HOP2: ON
Message-ID: <TY3PR01MB11075D289EFFC305B097C6188C54E2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
References: <20261127133941.368623-1-shivanand.kunijadar.v45@mail.toshiba>
 <77e39003-07dd-4d28-b0f3-a8961f45d149@siemens.com>
In-Reply-To: <77e39003-07dd-4d28-b0f3-a8961f45d149@siemens.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY3PR01MB11075:EE_|TYCPR01MB7919:EE_
x-ms-office365-filtering-correlation-id: d71029ea-a416-412a-1575-08df4e99ad14
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|10070799003|23010399003|1800799024|366016|5023799004|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: cdfrD1qYDLkoN+YGXGzdXrUMUXEOUqLivit1qLG3ntVJshQEu9tesQen92oJyxMLETQucAIaaA8VaOg1Cx8HJtFBBzNDDJAqSg37iaLvMcAbgZEEwsDPjOqzVGqLl6JTdyGpENtPKBAjE851hLSbSCx3He1xR7n3IkQtXLrlTHc7E9XIEy1FzJ1tm/5kEgrPn4h1+jtVrcLVGDpJRaQkeJpqIvZKsA4uoFdLXJOTo1g4dsnPShlVUg5/fiOpJslMJv6P+vJ7TgP8tzUKZwvDtN9u3KtxsnablRIK0zgwfqBHhurdQ3TAxalzqjSYZW7PQaXOT5bvKg9+JZMbQEmoPLA21OpENM5dYFiDnZ4R28Ztse7KsujflbuHnWKQK45I3T6pXcU4MLf4e6DARZIN2Zw3f6iBpF2kG+zOIAIq6SWUfzQ1j/BjMGuGSaeeNiXFh9ij/ZnvUgAftO4O9PTCIzt2EC7Z9HBe2gqcfyZB4foB9b5LKUWTa0IbrhnZS+NUAkw0cWyfQgXasCpJl7+rEoHXFYri06WDQrmb6cRYQ2EN0gMwuGC3mENiYPwsjvVigKMvX7P14B/JkAMdzWacY2rKNLsf/0EVhBlfzKfcFCx/7hT46FqfNPGH6IsYSB8sNb94gLsjKSNGBd8SBkRkZhR4hTO+85C6wp3Jf0aovIQFxiHvw5Mexnp8nW3/mEpzpAbPL0s6fDJp9w77DtYN8rYsbfqmRJP/2hdxmeERQik=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY3PR01MB11075.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(23010399003)(1800799024)(366016)(5023799004)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dGV2eS80WG5WanlkRHBzQ1pqSzZXMkdCWUxSTFlxd3hQRW9MdHJyOVR2SmIv?=
 =?utf-8?B?MXdXMGk1T0Myek1wb2dDZk5zVXY4QUhTYkhwQWwxN09OeGt4bkREVnZockFL?=
 =?utf-8?B?SEl4c1ErZG9uL0NpZHJBYldDblk3MGt1K2Q1ZGU3c2pmUS9DMEI4UmhYZklh?=
 =?utf-8?B?OTFDV1dmbVY5NFNldFZLdWhEYlhsaEowd2psY2pZc1pncWlOVzduYkFzYnBQ?=
 =?utf-8?B?ZnJiMVZzd1A5aitWQ0FOUjRuUGVYR3gwdk1CN1k5U2ZpaHh0YkZJWkFTZEhQ?=
 =?utf-8?B?Wk5pVUI4SGRRVGp2VXlubld0d0VRL05laUZ2WmdjdUlJZWI1ZTBPSUhrVzR6?=
 =?utf-8?B?MGZ0cW16eU1zMFRxREJsUnBtTjZ2WVBGMVZBb0ZBVUtwZjZCL1haNXVPQmRW?=
 =?utf-8?B?RVFONGllcjA4b0ZxWmRSZ2MxU0gxWjZzQURaT01DTWJweXRWUUNiUWNTQllt?=
 =?utf-8?B?OC8zZGdpSlBjdElGVTFST0p1aHgwV2ovV2laUUlDM01FSGpFc1ZuT3prUzJ3?=
 =?utf-8?B?b1R4SlMwQkEvRWdETCtEY3VNMUNIZ2p5R1dMNkJFbHNtRkNWaC93Q2FsZkZj?=
 =?utf-8?B?Zlg1U1Z6TGJOTlhxWnBUdGp0N0IveHdzbzZqZWc3MHo5WUhWeVBCaUdhZEFC?=
 =?utf-8?B?ZWRDczJSaHJ4VzZHNWExcWlRQ3VtK3JnQnVxMDFGNjNjU2VoK2lQTDZpZ2Zl?=
 =?utf-8?B?RTc5MG4vQmRYZHlMR3FDbGdCOU1wRmg3MEVaSHNhZmVNZFQvUHBXTG85TWNa?=
 =?utf-8?B?Z1ZOY1pUWU5Yc0xBMEJ1NVJtc1lwM3FURXQ4T1M1RUp4b3JmK0VZNGZEYVAz?=
 =?utf-8?B?Vm5Zb2JKVVNjSnlXdVJBcm45TDQzbTl4a1drUDllZ0ZHWGpQaEtGdVFNTVo5?=
 =?utf-8?B?OEdUbFl3dURxcnlQcWRIS2ROOEQ4MXpPNk1hWUNVR21HSFg5cytYY2xZTU8z?=
 =?utf-8?B?ZW05cGN5N0JMeWlMaTFEOWYyRitEcms1dE5qYk5BOWNPd2xhUmp0c2UySFM4?=
 =?utf-8?B?SXNHdFZ0ZURBbDVNeGp1aTdLMWF6Skd3ck1TcjJDQlR5MWdzSXVJR2p1VXZs?=
 =?utf-8?B?dHdKanZTVm5DQkFsVzVzd1RRckZFWk9tRnRmZVR3dWJhQ3hQWDlqYVY1cU1a?=
 =?utf-8?B?MjUrWjk2aDBkSWdaL3dyd0ZMc3V2N3lSM2srdGptT3pKeTlBNThVQjlrSzlv?=
 =?utf-8?B?djhBOERBODYxS0xFMGhOMmtFR2lhVTBvd1JIcmFYUzhUZ0lDdTBwWlAwNUlE?=
 =?utf-8?B?d1IxODdWYXQ2MmJvSTlDWDg0aDRMdEc3RlZEdjZMd1pPOGhncEc0S3h3Wk1M?=
 =?utf-8?B?eU05L2d0ZU9MY0tzcWI3RlVwQU40ZXMyclNGYVl1UWlqdWZxMjZBdTJrRGhW?=
 =?utf-8?B?OHR1eTJnWm91azFhWEovL2ZreS9Ia0RQL01Oa0ZKU25UM2t1end6SnJXZkxl?=
 =?utf-8?B?TmI5alp3ZWdUaWlMeklPeGVJUnExT1VkcGwyazY0U2xSZy8xRU9VcFBTOEpS?=
 =?utf-8?B?WnhJa0dtcVI4M0U3bisySE1rOEI5SUNHeStLWkw0WVdNaWw3ZmUxMFRqelQ0?=
 =?utf-8?B?STV3d2M1ejBXNXN0bXFHTGxidllzeC8rUjY5cisvOHJ5MFgycXNieUlsaUd2?=
 =?utf-8?B?T1Z3aXlIOEIyY2puUlJUVjFldHF0aWhXSEtvUnIwOG15UWFIcExCcHJxVnZE?=
 =?utf-8?B?VmRNdS84enlocFRweXJWQXBpT0NyZTRETnVqTXdYckt3WWs4M091OGIzM3Ax?=
 =?utf-8?B?cXZLS1JLbHhqeGZ3bVlTQWtiSVR0SWFyYjladjBuMnkvNE45Z0hMbmtzUDRm?=
 =?utf-8?B?RlEySDFJZnUrNExBVS9MSWRqQXBYdnA5eExRYm9Na1VaRkROTDEwU3FkWmR2?=
 =?utf-8?B?cnBMZVl4aHNZdWpFNzJ2bVZUZ2VrY1hHVlFFbElBbVhYSmJnelo5NHVqNlB3?=
 =?utf-8?B?MStyODRiOEhRdENtby9vNTdFckkwYTVyNFJpbzZqaXpibE55NW56ck1SZnZP?=
 =?utf-8?B?NWF5UGpVdHRySEJ0emZralp6WHZyM3RkNnduN1ZrRW5YeXVSVFJsOXJyd2RN?=
 =?utf-8?B?WEUyN2JEY3dvV0szNjZOdjBtZUI4dkQ3TXY2ejB4am5TRlJzRnBBNy9Fdms3?=
 =?utf-8?B?ZG5uUjQvQnBnR0ljKzVjQnltYXhBZlU0Ym5qaEZDTVFQOTZJUE5CR3VxNDJV?=
 =?utf-8?B?Z2lzQys0MGpNY3pzbkh2OTZRYVlQdS9rajFML1htK3JQSHJjL2trTE9qYm1P?=
 =?utf-8?B?OWNpNEJWYmRQd2FXa1VpSzc0aFRhS3lkd2plbkFyV2hydklseVY2QVhjRjNX?=
 =?utf-8?B?ZmFtSVBzMG5kcXNEWi9OZWRkZUNPNEMzZWJMUWlwbGlzVTdvTUY2clVVT0hC?=
 =?utf-8?Q?Vm2DYzZ1SkPMHXEPHTgbUgKw4FGLBI0ckQNYBHqmkEPJo?=
x-ms-exchange-antispam-messagedata-1: QJOnOUMct2DG8fu18bQyD461BC+1HqzIT4Q=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: iKoBgSU66H8e5WNpop1ZeIDl7Bv/E5L2SMpTo9UoyhYGwvqCIRvhHxu1GPESVG/x9M98fhcVS/+ReQ/kWYpl/+m5LVZ1kq9aAWYde7/y+1tKsBNEnULO4RqcHgxqo9Gu+kW0H6rMHyO8OGOT6qpZopEvC3lwqZtjPNDHdSJNqOSc7TcMaqnTA0uc9vav3nxGRceAIfJenuLE0m69nOI929Ij/7IHrDniqHi2e+BtTCEng79tfu25s9ZBRvkK3Mire2ZKOzFZHm7+B3DFC+USQQfEiW4FiGAiLIh/TcySnr3CwunRf18hA8lRxrwV8KxW2vdtqYSmFn4Y6xS1mfPdmA==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY3PR01MB11075.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d71029ea-a416-412a-1575-08df4e99ad14
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 04:23:25.0343
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TahjZV4o8yLFBzGc5qLWQfkqHRuqgSpbRt7Xcx9OydQM8PzfK0Ol768V/emBCQlml4b/PXwyVU3hHT/Owce6eCk5eAMRJBUDPh7my9mW0tVmASninh7e2o/dLeEj1gsO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB7919
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 30 Nov 2026 04:23:45 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25243

SGkgSmFuLCANCg0KVGhhbmtzIGZvciB0aGUgY29tbWVudC4NCg0KPiBIb3cgYWJvdXQgIkF2b2lk
IHVuY29uZGl0aW9uYWwgc3RvcF93YXRjaGRvZyBpbnZvY2F0aW9uIj8NCg0KSSBhZ3JlZSB3aXRo
IHlvdS4gSSdsbCBzZW5kIHYyIHBhdGNoIGJ5IGNoYW5naW5nIGNvbW1pdCBtZXNzYWdlLg0KDQpU
aGFua3MgJiBSZWdhcmRzDQpTaGl2YW5hbmQgSw0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0t
LQ0KRnJvbTogSmFuIEtpc3prYSA8amFuLmtpc3prYUBzaWVtZW5zLmNvbT4gDQpTZW50OiBGcmlk
YXksIE5vdmVtYmVyIDI3LCAyMDI2IDg6MTMgUE0NClRvOiBrdW5pamFkYXIgc2hpdmFuYW5kKO+8
tO+8s++8qe+8sCBESVRDX0RJVC1PU1QpIDxzaGl2YW5hbmQua3VuaWphZGFyLnY0NUBtYWlsLnRv
c2hpYmE+OyBjaXAtZGV2QGxpc3RzLmNpcC1wcm9qZWN0Lm9yZw0KQ2M6IGRpbmVzaCBrdW1hcijv
vLTvvLPvvKnvvLAgRElUQ19ESVQtT1NUKSA8a3VtYXIuZGluZXNoLmg5NUBtYWlsLnRvc2hpYmE+
OyBoYXlhc2hpIGthenVoaXJvKOaelyDlkozlro8g4pah77yk77yp77y077yj4peL77yj77yw77y0
KSA8a2F6dWhpcm8uaGF5YXNoaS5mNzRAbWFpbC50b3NoaWJhPg0KU3ViamVjdDogUmU6IFtpc2Fy
LWNpcC1jb3JlXVtQQVRDSF0gZmFjdG9yeS1yZXNldDogRml4IHVuY29uZGl0aW9uYWwgc3RvcF93
YXRjaGRvZygpIGludm9jYXRpb24NCg0KT24gMjcuMTEuMjYgMTQ6MzksIHNoaXZhbmFuZC5rdW5p
amFkYXIudjQ1QG1haWwudG9zaGliYSB3cm90ZToNCj4gRnJvbTogU2hpdmFuYW5kIEt1bmlqYWRh
ciA8c2hpdmFuYW5kLmt1bmlqYWRhci52NDVAbWFpbC50b3NoaWJhPg0KPiANCj4gSW52b2tlIHN0
b3Bfd2F0Y2hkb2coKSBvbmx5IHdoZW4gc3RhcnRfd2F0Y2hkb2coKSBoYXMgYmVlbiBjYWxsZWQg
cHJldmlvdXNseS4NCj4gUHJldmVudCB1bm5lY2Vzc2FyeSBzdG9wX3dhdGNoZG9nKCkgZXhlY3V0
aW9uIHdoZW4gdGhlIHdhdGNoZG9nIGlzIA0KPiBpbmFjdGl2ZSBvciB3aGVuIGEgZmFjdG9yeSBy
ZXNldCBoYXMgbm90IGJlZW4gdHJpZ2dlcmVkLg0KPiANCg0KVmFsaWQgcG9pbnQsIGJ1dCB0aGVu
IEkgd291bGQgbm90IGNhbGwgdGhpcyBhICJmaXgiLiBJdCdzIGFuIG9wdGltaXphdGlvbiwgbm8/
IHN0b3Bfd2F0Y2hkb2cgaXMgYSBub3AgaW4gY2FzZSBzdGFydF93YXRjaGRvZyB3YXMgbm90IGlu
dm9rZWQgYmVmb3JlLg0KDQpIb3cgYWJvdXQgIkF2b2lkIHVuY29uZGl0aW9uYWwgc3RvcF93YXRj
aGRvZyBpbnZvY2F0aW9uIj8NCg0KSmFuDQoNCj4gU2lnbmVkLW9mZi1ieTogU2hpdmFuYW5kIEt1
bmlqYWRhciANCj4gPHNoaXZhbmFuZC5rdW5pamFkYXIudjQ1QG1haWwudG9zaGliYT4NCj4gLS0t
DQo+ICAuLi4vZmlsZXMvZmFjdG9yeS1yZXNldC1zY3JpcHQudG1wbCAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgfCAyICstDQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEg
ZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1naXQgDQo+IGEvcmVjaXBlcy1pbml0cmFtZnMvaW5p
dHJhbWZzLWZhY3RvcnktcmVzZXQtaG9vay9maWxlcy9mYWN0b3J5LXJlc2V0LXMNCj4gY3JpcHQu
dG1wbCANCj4gYi9yZWNpcGVzLWluaXRyYW1mcy9pbml0cmFtZnMtZmFjdG9yeS1yZXNldC1ob29r
L2ZpbGVzL2ZhY3RvcnktcmVzZXQtcw0KPiBjcmlwdC50bXBsDQo+IGluZGV4IDMyMTZkYzkuLmU5
Yzc2ZDkgMTAwNjQ0DQo+IC0tLSANCj4gYS9yZWNpcGVzLWluaXRyYW1mcy9pbml0cmFtZnMtZmFj
dG9yeS1yZXNldC1ob29rL2ZpbGVzL2ZhY3RvcnktcmVzZXQtcw0KPiBjcmlwdC50bXBsDQo+ICsr
KyBiL3JlY2lwZXMtaW5pdHJhbWZzL2luaXRyYW1mcy1mYWN0b3J5LXJlc2V0LWhvb2svZmlsZXMv
ZmFjdG9yeS1yZXMNCj4gKysrIGV0LXNjcmlwdC50bXBsDQo+IEBAIC05Myw2ICs5Myw2IEBAIGlm
IC91c3Ivc2Jpbi9nZXQtZmFjdG9yeS1yZXNldC5zaCAtLWRlbGV0ZSB8IGdyZXAgLXEgImZhY3Rv
cnktcmVzZXQiOyB0aGVuDQo+ICAgICAgICAgIGVzYWMNCj4gICAgICAgICAgbG9nX2VuZF9tc2cg
IlJlc2V0IGRldmljZTogJHRhcmdldF9kZXZpY2UiDQo+ICAgICAgZG9uZQ0KPiArICAgIHN0b3Bf
d2F0Y2hkb2cNCj4gICAgICBsb2dfZW5kX21zZyAiRmFjdG9yeSBSZXNldCINCj4gIGZpDQo+IC1z
dG9wX3dhdGNoZG9nDQoNCg0KLS0NClNpZW1lbnMgQUcsIEZvdW5kYXRpb25hbCBUZWNobm9sb2dp
ZXMNCkxpbnV4IEV4cGVydCBDZW50ZXINCg==

