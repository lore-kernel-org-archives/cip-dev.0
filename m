Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.94063.1797312247194374258
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 21:24:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=shivanand.kunijadar.v45@mail.toshiba header.s=key2.smx header.b=iu8OVnna;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: shivanand.kunijadar.v45@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=shivanand.kunijadar.v45@mail.toshiba
	;s=key2.smx;t=1797312244;x=1798521844;bh=QLv01Em4Kp4PU+wmI3tQFMoHXveJaRs9hmvq
	9Wmu64w=;b=iu8OVnnaAojI2LKgM/ekdTf5sqQaFTBRGd8F4lJtZ78tczwurYzFEQ9oT7KxoJPpzQ
	zwly0TyynxPJTVMThBB4HYSeHFLx5cpS67593Fb4BXMUDDEiATiYL61Gqlre5BQgF8UNyza1/IgTy
	CnmKKWMySGk4OSIbrPj98w4qhMPSiekhkAKqCs9fzxcDhgA7Fv5PRuT214eNWdjePDayBEGxENR/+
	xeqzPa7G3C+nq8rLCCtPwv4XfvF6LsJI+URzpBoQSHsVvSao9xMW9wMhSXt81YwOc9xPTjXcvP2Eo
	omE2gUyGoW6d4CIhSkh1JZpphRbJUxP4j8JEIumlhV8eQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6BF5O3N03823829; Tue, 15 Dec 2026 14:24:04 +0900
X-Iguazu-Qid: 2yAbMSk5LiIFkdW9pT
X-Iguazu-QSIG: v=2; s=1; t=1797312243; q=2yAbMSk5LiIFkdW9pT; m=6hpbkg+khMkc/Lc4d8FOTibedsla/WAjRpApc9rGOpo=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jpQSz42BrzyPZ; Tue, 15 Dec 2026 14:24:03 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eKCm2pPlYBG4C/kructRb1PRHcjKzFews6bJrB5gPnolZnlYi/a3+9a7nHtaUkb4aPx76YQb8Ik7gIyoVHapf1ZI9lIR9ZwIsmMSSC3KeaQM+iWl3bqWr2BikPBFMrnfSbGt6cfctsFMiK7ErYTyLAMHDe7HwlEY1cgNrSK7FjuKA9tVu8a+p5nreGZKbUNMWx4lLsbN+uZXRD0cOdgknXJin4bklM1fpzFuZ/IgXMkYZ63QHJTQKpcODC/PMCId9E0hODmb5J+Dn09uNw/OdeLzhnmO/J1S4OPTpHQhQ/u5YVuTJgzSvihMQJkmVRUo7Eo2tfKksY5pEr0ud6rTzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QLv01Em4Kp4PU+wmI3tQFMoHXveJaRs9hmvq9Wmu64w=;
 b=o69tZhDzQJCSq2ArnqbWK5S64H/A/EdxpXrKkHufmBTWdGvgCtUclU3x8iG2n12f+5/KpKW7YGjYMBPolao7nRFktBYVz+8/0eCR0RLhbfEb9iqs/AKjAqajMaIB5N79cxiCljvvbZdAqUrS8TlO19gbolGeOfYQx9zkJy4UBCcRWj0eYYGbje3VYQwOAMITf23cpMA2/j+xRFkL+kxU/ZBGTjC/1zBJ4fzMChKe/i9dbM0akdM0vf1LgwYMzAP54M4/3s3abyG2n6fN1z1YJQnoDItHE43YRLKYp5060WA4W1C/X/VMlKp217rVLzp80dVvacljWZxQi5Uq/wHLoQ==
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
Thread-Index: AQHdi6pjHcIO7vCdz0iyVbcFuConirdchnKAgAEI4iA=
Date: Tue, 15 Dec 2026 05:24:00 +0000
X-TSB-HOP2: ON
Message-ID: <TY3PR01MB1107546BE659441A9012ECFC6C55F2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
References: <20261214085123.3225184-1-shivanand.kunijadar.v45@mail.toshiba>
 <26f41087-138b-4ff4-8160-190f5056d4b3@siemens.com>
In-Reply-To: <26f41087-138b-4ff4-8160-190f5056d4b3@siemens.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY3PR01MB11075:EE_|OSOPR01MB12169:EE_
x-ms-office365-filtering-correlation-id: da172324-31b0-4df4-df40-08df5a6ba00a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261022115727099003|261022075727099003|261022105027099003|261026140227099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: uUiqbKafJaCYWRzlODKcJGglOZ+7kz4vBK4C3FsoEv2v50m0mji2WK3TjB3Lq3CiHWsbSKydg4Lv79g8kzTzdOfD6ULkrezDhR85BdX3/4+gbyfwISDYEBUFH2GPWpE8qWxM64kvsPXqlVvhc0yHdbNcy8VNR8wJRPCo13naIoJ9fGgzhana8+35c8gp85HGVIK9gdTEMkvcC5OBM0JaKIeLEDF9KUc1jhkwlg8gGc02OE+HhiCJFaFh8/Mzc6J7s9SDM7wG2uj/cw4y2mCZGan3BzSjhOUBcykg/kSLNqWT6n67xVgp8sJOqSvKqE6m9ThhcQZ8cOu3ul9jxOi8MSvxgx1zYKCIkwPJZukdYYfDIpkNc6D2Pe4uz3bZisOp6ecLABr9Ak5H7HGYkgL/p/1Y01DeYgZ10I+H5e9h/qEd9d/fFguf23xAfkgvSqwYmuSElkPgEongEbex6cassZ+gTkYPnKLqkWOqvGsdynwRnjkF4wm8VVC0oYji857TvxhWok14qEVNaIbZs6wuz0+094HmjotbdmPcuZftHKrorm5jnzv8EaM3lPbOcpPQ+hsd+ENxksASdhLBkONEeRswaQv1xLbYmRYM/+phplMMne3e0EDIrx50MtCM4xhc1LVnDX3s+QDM46GwDLYTw3qLS0nC6pYJOvGsQ10VapmJHQPMoM2AnbqjIlwGIxnP
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY3PR01MB11075.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022075727099003)(261022105027099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZWRVVkNVUm5sQlNuZTVvTEhPSVh6RGlyRENjaDhHOXFrck95T0xBTGtwNEpu?=
 =?utf-8?B?MFFPSS9LMGpIaW9rMlFrajIySnFRY293eVUvSFAwSDMrNFVWK1hHNkxUd1M1?=
 =?utf-8?B?cEpVSVpzSmF5cExDSGxucEFtb25yMGs2TFFSaTltRW5iZ2ZaM2lhc0ZEYktT?=
 =?utf-8?B?RGE0Nk9YbXk0SGN0Tk53K01nc0hEVlFZeTl6bm9sSzNBK3EvR2xoejJkczdu?=
 =?utf-8?B?TGN1b01vT05BWjFrRWh2cktra05jaU9oSzVoZVBramtMTFl3U0JFZVlLNmFi?=
 =?utf-8?B?ZGhhSTVreW9lZWhZSW55N2JvWXA2M0lSM2ZMdTZaYVdLRlFvYnVjTW9XNTkz?=
 =?utf-8?B?Ry9iMjlDcGZPWkpwakpvaHJjR0VVRGFtRVNIUE1KWHB5cVV4cm5vZUkwNGNF?=
 =?utf-8?B?cVROVkxiRWRsSm5aNFl0ZFRCSEZHcEowOEhXUncyVWl1Y1MxcTJmQnhkcFB3?=
 =?utf-8?B?UWlDT0FHckhvNCtIcTBzZk0zcWRYcytLSC9IM3dmUEszeFR4eC9mbXVablJY?=
 =?utf-8?B?MW5VcEJWVnppR0NFS1l2OWNTN0d4elV6RkluYkNTbko1dnZzdi9ENHpZN2Ew?=
 =?utf-8?B?Zis0STZobW1ydGQxT3dMV2dHSGtlenEzSDZaVS8rS3hBbWp2WGxnWFNURk5V?=
 =?utf-8?B?aEw5SXhnM1FJZmVNTitCR3RsRlBSQjFVVnArakJGOHdYRlN0SGtHS1Q1QWUw?=
 =?utf-8?B?eGlmY3Y2eCtJM0hlSGI3d3VPU2Y4VXh3WXNpQkhSUmF5eVRMS0JRazBDYktI?=
 =?utf-8?B?Mm8yRTE2anBRNnV4VTZncm4wOWNLelZFZ2RQa3RHUHMrVjRuTkp3QktVemQx?=
 =?utf-8?B?a3hvVllSKzZKNmZtWE5PaHV2bTVVMTdwVXdqbjh3MDF3TkhGWHppZUFnYlFN?=
 =?utf-8?B?ODd1SXN0WmNuRUtyb3FzZzgxOHZZcEhWMHNaZjhyZS9vRnRONkhjNFpGNDRt?=
 =?utf-8?B?OUJaSGQ2bTAza1lERHhqK2hMRDVnbWs1UmFHS01RcWV5Y0l5VUsyNlNKOXZu?=
 =?utf-8?B?YWpSZE10bnpnUkJPZmtKTVFheDdOcEp5empQRkNaRlVBWktoL216SFZKMjJ1?=
 =?utf-8?B?Y1IrbmtoL0xwVW9aeURDaytGdVFhaWFlNURvNzQ5UStkTXhTTHdJNEFYS0NK?=
 =?utf-8?B?NGJFWklza1RTbjhMRGhxbDA0SDM1ZENhTUtObG56YmZwVGg3RHZ5NTN0MXM2?=
 =?utf-8?B?V3ZOODBIZjRzOTZxOGUyTFZPQk1FZ3p6TE1SMkFPemxrcGMvRHJEVUVWYWpG?=
 =?utf-8?B?Y2ZXdkU0dHpZVjl0bFhSYzdQSmpVRUM0bG9hbkxJWlcveDlHSGIxSHdoemI2?=
 =?utf-8?B?NFdBYVJFSG5WaDFpYk9mU0ZZN1JmYlVZK3FCYVdiSk42Y21penovRG1HTlVP?=
 =?utf-8?B?L2E2Rzc1c0ROWGRZVVlPU2QvQi9WMUllK0YyZzZRQXhTeUt5UEZqOEl0MjRC?=
 =?utf-8?B?YjNpSnFUZldtaDk2bmZVZ04zNjZ3WWY3ais2UDg5R1dpUCtpN0pobVpwTzEy?=
 =?utf-8?B?OURYa1hnbHk0UXdHQVBHRk1WL1ByTGQ1bXhxaS80YmJxNEtYaG5rTHBOS1dJ?=
 =?utf-8?B?ZmJaUFY2SCtzd0lBQzV1bFEyN2lRb2REc2g0U1paMXI1eFFSellXb3M2NVlz?=
 =?utf-8?B?RERmSXZXdzQ0VnFlOCtzeksvd0lXMDJ2T0tYRjlhTUM0eUJ3K2hMbGFrRFlO?=
 =?utf-8?B?OEpLZC9QVnhGNFVYcUF6cE8vRG40bUVqbjkwS2pZMFBIYlJLczRNcGlHV3J5?=
 =?utf-8?B?cnlIQXNGTTZxWWhNSVR6T1hZZG0rSXFpUUc3YkEzNkcybEgrckZPK1c3ZzEw?=
 =?utf-8?B?OTFDbjE5Um1tOTNZZXRMaU5wbzlaWExrR0dYSG9CVjVCOHBrZG5HeWJsV1ZO?=
 =?utf-8?B?R1djNWsvRUZQQ3lGL2R4cHFhK1RQNmtMTkNwRTBjQ2xQWjB1Q1EvU0s1aHFo?=
 =?utf-8?B?cWhKMXQ2QzVBejFjdGQwU25lMlZXV2MxQ3J3ek5VWGlneFN2V1dtaytMalBH?=
 =?utf-8?B?bERSQXQyMGRYcVBYZDF1bVFKNDZWby9VZ3pYeXBoNGFGd0V6RDNlSHhRVzNW?=
 =?utf-8?B?QTdmVzNhRU1uWWF6ZGRwU2hkRVhNSUd0amJtZEE4WlpRdTZ2cWpKVmR4bHJn?=
 =?utf-8?B?czJoSzFWek9MMXllRUhRNllIRkxRMkp6TXoxZ2hqdThoaDEybFVTdDJyM05y?=
 =?utf-8?B?WGlsYVlxeklaRkZTTkxSc3dIc1JkdUJSaEFnK0FUdFRjbWw3S2w3ZSt2UGdR?=
 =?utf-8?B?eWlZclVNekxOanYzRHA0dDUxMllkWTJ4T0FXUjQ0S2VUdDVrWGtaT1RTaGM5?=
 =?utf-8?B?dFFaMW5sdFJQZkFBaUljbE83WnZoN2JMWWRocllBOW5MK2pRMmtmUmR6b2tP?=
 =?utf-8?Q?GZw2MoOK/+tvKZf+MZMcZObM78HsQu9ouDOB9?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: S1YAngEGhGXwtwPmDO5uXZ031gJHnUe3PmOpFyl6yXXOUYqwUQ6kMqHHjlrSHpqfJPGzjpBVlgSHAYgvuNMixA8LqB33+56jMLWSJnwlNmvOzz+9iJBng9kWxa1CjQ3Ass0TUtwS7vBCEV10tQwmfNvzNM63dqWIrVQ2AQwKLg8PyHf45Z4r+LP1sycwEnG9fkDLK+5MTHTNF8bnLq0GqBLZOFJ4/84lG9ifwmshBogwaCyUOVBIDu6qjDurWfgUfd1FMP/M6/FC4I1UZwZ0PQUR5LRZ/rlU0d30B0gvLKj7MAc8LDhJJY/myrCvyceTJtzVKq8kBTL//odXRa/rAA==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY3PR01MB11075.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da172324-31b0-4df4-df40-08df5a6ba00a
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 05:24:00.2163
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6SoKmQqHtXFulyLLwnDHGif7wb0mWUiR31AJJG0XytXmse2XgvTuajSiKxuv/vOFwE2a41WWgJfgdLSPiDnVrTAbjORuf5NwmfI7YEchr13DCbMX8rUCb9CtSuHa0V1L
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB12169
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 05:24:14 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25392

SGkgSmFuLCANCg0KPiBCdXQgaXQgYWxzbyByYWlzZXMgdGhlIHF1ZXN0aW9uIGlmIHdlIHNob3Vs
ZCBhY3RpdmVseSBkZW55IGJ1aWxkaW5nIHRoZSBzZWN1cml0eSBpbWFnZXMgZm9yIGFueXRoaW5n
IG9sZGVyIHRoYW4gYm9va3dvcm0uIEtjb25maWcgc2hvdWxkIGRlLWxpc3QgdGhpcywgYW5kIG1h
eWJlIHRoZSBjdXN0b21pemF0aW9uIHNob3VsZCByZWplY3Qgb2xkZXIgcmVsZWFzZXMgYXMgd2Vs
bC4NCj4gVGhvdWdodHM/DQoNCklmIHRoZXJlIGFyZSBubyBvYmplY3Rpb25zIGZyb20gdGhlIG1l
bWJlcnMsIHdlIGNhbiBwcm9jZWVkIHdpdGggZW5kaW5nIHN1cHBvcnQgZm9yIEJ1c3RlciBhbmQg
QnVsbHNleWUtYmFzZWQgc2VjdXJpdHkgaW1hZ2UgYnVpbGRzIGluIGthcy1jb250YWluZXIuDQpB
bG9uZyB3aXRoIGthcy1jb250YWluZXIgY2hhbmdlcywgd2UgbWF5IGhhdmUgdG8gcmVtb3ZlIHRo
ZSBzZWN1cml0eSByZWxhdGVkIHJlY2lwZSBjaGFuZ2VzIHdoaWNoIGFyZSBzcGVjaWZpYyB0byBi
dXN0ZXIgJiBidWxsc2V5ZS4gDQoNCkl0IGlzIGJldHRlciB0byBoYW5kbGUgdGhpcyBpbiBhIHNl
cGFyYXRlIHBhdGNoIHNlcmllcy4gV2hhdCBkbyB5b3UgdGhpbms/DQoNClRoYW5rcyAmIFJlZ2Fy
ZHMNClNoaXZhbmFuZCBLDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBKYW4g
S2lzemthIHZpYSBjaXAtZGV2IDxqYW4ua2lzemthPXNpZW1lbnMuY29tQGxpc3RzLmNpcC1wcm9q
ZWN0Lm9yZz4gDQpTZW50OiBNb25kYXksIERlY2VtYmVyIDE0LCAyMDI2IDY6NTggUE0NClRvOiBr
dW5pamFkYXIgc2hpdmFuYW5kKO+8tO+8s++8qe+8sCBESVRDX0RJVC1PU1QpIDxzaGl2YW5hbmQu
a3VuaWphZGFyLnY0NUBtYWlsLnRvc2hpYmE+OyBjaXAtZGV2QGxpc3RzLmNpcC1wcm9qZWN0Lm9y
Zw0KQ2M6IGRpbmVzaCBrdW1hcijvvLTvvLPvvKnvvLAgRElUQ19ESVQtT1NUKSA8a3VtYXIuZGlu
ZXNoLmg5NUBtYWlsLnRvc2hpYmE+OyBoYXlhc2hpIGthenVoaXJvKOaelyDlkozlro8g4pah77yk
77yp77y077yj4peL77yj77yw77y0KSA8a2F6dWhpcm8uaGF5YXNoaS5mNzRAbWFpbC50b3NoaWJh
Pg0KU3ViamVjdDogUmU6IFtjaXAtZGV2XSBbaXNhci1jaXAtY29yZV1bUEFUQ0hdIHNzaC1wYW0t
cmVtb3RlLmNvbmY6IFJlbW92ZSBkZXByZWNhdGVkIENoYWxsZW5nZVJlc3BvbnNlQXV0aGVudGlj
YXRpb24gb3B0aW9uDQoNCk9uIDE0LjEyLjI2IDA5OjUxLCBzaGl2YW5hbmQua3VuaWphZGFyLnY0
NUBtYWlsLnRvc2hpYmEgd3JvdGU6DQo+IEZyb206IFNoaXZhbmFuZCBLdW5pamFkYXIgPHNoaXZh
bmFuZC5rdW5pamFkYXIudjQ1QG1haWwudG9zaGliYT4NCj4gDQo+IEZyb20gYm9va3dvcm0sIENo
YWxsZW5nZVJlc3BvbnNlQXV0aGVudGljYXRpb24gaXMgcmVwbGFjZWQgYnkgDQo+IEtiZEludGVy
YWN0aXZlQXV0aGVudGljYXRpb24gaW4gc3NoZCBjb25maWcuDQo+IA0KPiBodHRwczovL21hbnBh
Z2VzLmRlYmlhbi5vcmcvYm9va3dvcm0vb3BlbnNzaC1zZXJ2ZXIvc3NoZF9jb25maWcuNS5lbi5o
DQo+IHRtbCNLYmRJbnRlcmFjdGl2ZUF1dGhlbnRpY2F0aW9ufjINCj4gDQo+IFNpZ25lZC1vZmYt
Ynk6IFNoaXZhbmFuZCBLdW5pamFkYXIgDQo+IDxzaGl2YW5hbmQua3VuaWphZGFyLnY0NUBtYWls
LnRvc2hpYmE+DQo+IC0tLQ0KPiAgcmVjaXBlcy1jb3JlL3NlY3VyaXR5LWN1c3RvbWl6YXRpb25z
L2ZpbGVzL3NzaC1wYW0tcmVtb3RlLmNvbmYgfCAxIC0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGRl
bGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IA0KPiBhL3JlY2lwZXMtY29yZS9zZWN1cml0eS1j
dXN0b21pemF0aW9ucy9maWxlcy9zc2gtcGFtLXJlbW90ZS5jb25mIA0KPiBiL3JlY2lwZXMtY29y
ZS9zZWN1cml0eS1jdXN0b21pemF0aW9ucy9maWxlcy9zc2gtcGFtLXJlbW90ZS5jb25mDQo+IGlu
ZGV4IGVhMTIwYjIuLmMyZWUxZjMgMTAwNjQ0DQo+IC0tLSBhL3JlY2lwZXMtY29yZS9zZWN1cml0
eS1jdXN0b21pemF0aW9ucy9maWxlcy9zc2gtcGFtLXJlbW90ZS5jb25mDQo+ICsrKyBiL3JlY2lw
ZXMtY29yZS9zZWN1cml0eS1jdXN0b21pemF0aW9ucy9maWxlcy9zc2gtcGFtLXJlbW90ZS5jb25m
DQo+IEBAIC0yLDYgKzIsNSBAQA0KPiAgIyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogTUlUDQo+
ICAjDQo+ICAjIEVuYWJsZSBQQU0gY29uZmlndXJhdGlvbiBmb3IgUmVtb3RlIFNlc3Npb24gDQo+
IC1DaGFsbGVuZ2VSZXNwb25zZUF1dGhlbnRpY2F0aW9uIHllcyAgS2JkSW50ZXJhY3RpdmVBdXRo
ZW50aWNhdGlvbiB5ZXMgIA0KPiBBdXRoZW50aWNhdGlvbk1ldGhvZHMga2V5Ym9hcmQtaW50ZXJh
Y3RpdmUNCg0KUmVhc29uYWJsZSBjbGVhbnVwLg0KDQpCdXQgaXQgYWxzbyByYWlzZXMgdGhlIHF1
ZXN0aW9uIGlmIHdlIHNob3VsZCBhY3RpdmVseSBkZW55IGJ1aWxkaW5nIHRoZSBzZWN1cml0eSBp
bWFnZXMgZm9yIGFueXRoaW5nIG9sZGVyIHRoYW4gYm9va3dvcm0uIEtjb25maWcgc2hvdWxkIGRl
LWxpc3QgdGhpcywgYW5kIG1heWJlIHRoZSBjdXN0b21pemF0aW9uIHNob3VsZCByZWplY3Qgb2xk
ZXIgcmVsZWFzZXMgYXMgd2VsbC4NCg0KVGhvdWdodHM/DQoNCkphbg0KDQotLQ0KU2llbWVucyBB
RywgRm91bmRhdGlvbmFsIFRlY2hub2xvZ2llcw0KTGludXggRXhwZXJ0IENlbnRlcg0K

