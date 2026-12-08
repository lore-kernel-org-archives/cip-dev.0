Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7630.1796715554346973001
 for <cip-dev@lists.cip-project.org>;
 Mon, 07 Dec 2026 23:39:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=NX80DVy2;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1796715551;x=1797925151;bh=8gJIMWWPU53RRSEjAn6J0LpF3rmVCz/xmjeJc
	ZkjrnU=;b=NX80DVy2LFVjDDuZcVAD4C1bSUoFm6YR/zZdQyMblnyCRzixbtBer6ZrLKK+mA/5aOv
	PWwtt6eG4v2L6LhtebsAubr6WdI2gZHtiH2Ntc0mfOR7paAHGSFfq2A+PzeWbdjtBWBFBsUJ3d0yE
	0vIK0KhZiqgpM1cspWVIE6jxu/foW04L7VFI78kvofK0dHZd0pFGZNopgjtod/CFQb8scjJvfvxvr
	14PvxCTjbeHooebxb0XihvFt9K4u+Pum7y4NXVu+V/Jm34X88xxerfwtgGFYYGiU3GH0uEIO6HISJ
	13tu51QhL47RxxhpDjX6a5HK2uaixs+6bfdhZFOlsXcg==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6B87dAFh2871306; Tue, 8 Dec 2026 16:39:11 +0900
X-Iguazu-Qid: 2yAbd8Qg7fPuY8TJG6
X-Iguazu-QSIG: v=2; s=1; t=1796715550; q=2yAbd8Qg7fPuY8TJG6; m=nlGBXP45LsSl0JtYhwfklhOqQ09NLBQ7mCtZbDpmxYg=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jk9p62Jbtz1xnZ; Tue,  8 Dec 2026 16:39:10 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UdYz/feoV2Y+IXoC67Rk3EOZ55PNQdF/iX+wjHMzGt/5Meuxu03xGmUl4tgp4bCEqkE2L5Stjp+66G9G1i6+RtrcO+ahBtdhSJLGXKwVBP/7zp/6jDeT3Qm07aO3jgTV64W4nsHhmtz3eJDexSiiJqxfnitueWlNlJyFPKSk9eajhZqRKJq9PZh/F2uFclgVaxKZH+ZRB4augDXszWXpKyvM12TpF89gYOEZOtRltnGNtFMgWPbxqfckDlC6DCn5/eng/KSVkZqMJ/Yjol+MOzlDFXQ5TGwrevMe06iSjE3QPwClksENdKo96+MuiLL+WY76xv2HwyFJls/slMH6Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MpcSDqPhKwfXp38DKtayWQKfLoyYAjawEX5X2hZ6UJ8=;
 b=tOE1HF+7kVITaqbSkNZkvQ17R5Qbo+Sor75WRfF9bq0Wwl1D3qoyDDOyCWRF5kcE/UNkP7p1I5SmcV0TiEZYcOcNSjGrOaRPqKvZ8itkywqH91qa1hz1tgayXS2De/BKWC9blK2PfD7BUGOZNBmNmqwt+pw9IuDnEhvUagyEeI+7IIcHQpi+ns/vHDPja46rKAuuYHs0GMJhIGAyt2Mip4lZfOvecbL/6Xv9Bk0rjQofTsMHah+hV79VLcJggurFjOr6Rtcl+N6VYcfCK8xZ94XCBM6gZymKv4bHsUyRZja3SkWPl7Cjc48hAVfgGWeNmuiwKT5KVxKGSEtVpaoEAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <claudiu.beznea@tuxon.dev>
CC: <cip-dev@lists.cip-project.org>, <pavel@nabladev.com>
Subject: RE: [PATCH v2 5.10.y-cip 0/3] hwmon: (tmp108): Add I3C support
Thread-Topic: [PATCH v2 5.10.y-cip 0/3] hwmon: (tmp108): Add I3C support
Thread-Index: AQHdg9yWYCj75ehTPU+lKxxUqI6+eLdSxjIA
Date: Tue, 8 Dec 2026 07:39:04 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB14818CD0B933CCA189BB7B2A8CD562@TY7PR01MB14818.jpnprd01.prod.outlook.com>
References: <20261204104518.1192293-1-claudiu.beznea@tuxon.dev>
In-Reply-To: <20261204104518.1192293-1-claudiu.beznea@tuxon.dev>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|TY5PR01MB18336:EE_
x-ms-office365-filtering-correlation-id: 1fb6d979-ca20-4e2e-1917-08df54fe55b2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|261009223027099003|11063799006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|10067099003|261026121527099003|261021123027099003|38070700021|56012099006|261102123227099003|261021121427099003;
x-microsoft-antispam-message-info: xYJMND3MhYdeEHiEZ23S3DBJ0hT45zTP9PHqHAUKh+3yLr4KoqqS34yZUqMWHf9D7bNVA2NcMHwtQdqHDlcd6ySU3iFrvYBMZO71xd35XVnMasFCRsSa4qx7ouGn7jlF7KaqZAkHZCRh98h3HacnPAK72enljZ0GSBQh1BD3Sz8guBU/HxGSskX+qgEnisMvv967pwwio8idA+ykMh+XKuflAR8hhQvR+N316g9WLQDok2+hP0f+jF0Ql0ATzDFvybuDwYax+Uc2L90jneU9jEsTU90PIgyExNLb5i9pXzq2K0uBasb/Zy0e04PUGa8179fJ4NODCEOXsLrIlQ8KnklxJSMFIIPvw6Ceb1iHJ9xr763EN7RwHoFIsKBhYSNzWC9ER4adDGgYv/2sgbA0ZlmJoTxUhHg4M5JKIiJcdISORi/JdoueqYJcp/uW1aQocBJOdZ8kNKR3B1Z7XzL6d5WqssIqCe1yhe9PTDgSCz8nnxPX+F8T4oPz8wub5gDfArf83zAeOzdHWA2UISIO2I++Ho1yEDaeOXCN0H9WUAyEGoh14BYFyQWh0V405JmXCCTgMW+XwWVVPy6QDANVYKh8qLWxVVFWE/lYXDWFf6Aty4Ps/9INrdIOqt3J8nZpnU9FIAp33fT75w+UX5Tn+xmqJ9wpeh8QXSrW8w8vrWw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(261009223027099003)(11063799006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(261026121527099003)(261021123027099003)(38070700021)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?UEpYZmhtSUNZRnN3VUJqN3hVV1RzOXpjd0c0YXB1SzlTdldrQTFKVG56?=
 =?iso-2022-jp?B?WUNiSWwzWndtS3FoN1Z0ZWM2SkREMkRIK003MTN5ZkNtVmx1NzRFSUNZ?=
 =?iso-2022-jp?B?Ky9MTm1xbVBqZXNXWUZSMUN3bzg4TDVHY3NqTFdMVDFhb1lBdU0zRlEy?=
 =?iso-2022-jp?B?bTJybnZtazFERjQzRGEvNU1lVmMzMGFSbnNMTVpHbStnd09ZRDIvRE5o?=
 =?iso-2022-jp?B?eFVIS1FTaVdqQ25aczJtVEs2WFlWOEt3azU0eVZFWGlVOUtNZFkvVkNo?=
 =?iso-2022-jp?B?VjZJTmo1N2F0RUYyaGFHdzdoQ09KNE4rQWpNOGViT3h2RHBYczAxYXBs?=
 =?iso-2022-jp?B?bmF2djEwUjFwUDYyZFY3OUhNVFlPQjRKT3lHaXBiZ3k4eHZmVzJ6Y2RJ?=
 =?iso-2022-jp?B?QlZVZ0JVUTl5V0RYK05abDVWWFNqSUhFcmJZemhVb3FoWC80MDBmOXRn?=
 =?iso-2022-jp?B?aCsrMDgzN0lBQWFvWHBrOVVTY0RaWFgyQkRpZ0RPSXk4cEtsNGFSOEdG?=
 =?iso-2022-jp?B?VWdhMDd4RE9UZXZJUFZJN1FXakxsVjRoOFZsTGhvZlNjaGZ5ZnNqRVQ1?=
 =?iso-2022-jp?B?NlV2dm1oVWI5RmpYN0tHVnR5S0d1Y01SZWpPNW0yd2daMy9ZNWpvUTNW?=
 =?iso-2022-jp?B?dlViMlZDSWJSWGFuenRKVllqcnIzMlpHdjBmdzVFU3hVMWVaVG1MRlFH?=
 =?iso-2022-jp?B?aG5uRXU1SDB4NzNLTnZOMU9SdVVZK1RLWUNmdUQ0S1J2eUFNVWd2Z0RS?=
 =?iso-2022-jp?B?VkpVWGo5OVZJVTBTNnFzcFF5Y3VBTkM2TmRwOElrWk1jWGh1T0tjR0Nr?=
 =?iso-2022-jp?B?cTdTSWhVZncyRTVieUFpdU5zY2czczM1SmxmV0huZU5ENXJvV2xwbUpj?=
 =?iso-2022-jp?B?SGg3NkEyNHh4VU9hRHB6TjZ2ZDhoN0RSak1TQUZzd1RuN2RCbjNNbnlI?=
 =?iso-2022-jp?B?Q0Z3dU10V2Y2MjBhS1hpRVk2ejc4QVNXdXFYaFM2T3Rrb09zZHo2K29w?=
 =?iso-2022-jp?B?dVdlS1N1MUtmcE0wTkxyNVpSeWs0UnloVnZ3TW1lQ2xGZjhsaVdEV09a?=
 =?iso-2022-jp?B?ODJKSHZkcU9udS9rWnBqbVJWODlsOTZna0ljTXpMRmdYcHByTDk5Ujcw?=
 =?iso-2022-jp?B?ZUxnQWZLUmIvRkgyNkpDNHp3UFQzMkF5ekVQNlRFTGlKZW5INVVqM2RY?=
 =?iso-2022-jp?B?N1hqckwxdWNtdllZazFSVWUxV1Uvb2NWbmExMmk5RnJxaGgwWHJYd1Fn?=
 =?iso-2022-jp?B?MGcyRW9mSzNib0M4VUJnOXdOVCtZRGhabU1VeWZHd0tHWktaVkZCTlph?=
 =?iso-2022-jp?B?VHVZYSsyNFZRYUNQbGFyRm9nbUd6NnFlakdkY0hGb1R5QVpoRWpMZE9z?=
 =?iso-2022-jp?B?RllVU2YrNGZFbWNJa0t1TXpTN2QzdytZV3l2MHdkMTM2TFNMbDNra1I0?=
 =?iso-2022-jp?B?NTdZZDYrQ0pjaEFHOFQvZjBuUXd4NE1iZGRBQy9QTEJPMFlSQU0rYUF3?=
 =?iso-2022-jp?B?UFdEYnc2U01kWDBGbmlVRnNEdVBpU2s2azlJWWt0NGpXaEVCbng5d0pa?=
 =?iso-2022-jp?B?ZGlHZmU1dnNIelJvRWt4TFBTZEw4UDFPYjhNTkxIUVo3N016WEJxS2sy?=
 =?iso-2022-jp?B?NnhEVjlNdVNUR3dQUlBtY1F2aGVnQTkycnhXWTdaSGRPcVZ0TmMxa3Bj?=
 =?iso-2022-jp?B?Z0ZMR0Z6NTZ4QWVrTHI5K21ZNkREVWtFZGtPOG40RkF4SGQ3TUFqb01w?=
 =?iso-2022-jp?B?cVpObzJqbW5tWWxpYjhuTXJKMTYzT05FQzJ1WEV2SythL29TY3hmM2hh?=
 =?iso-2022-jp?B?bVJYTDhMQmdjVHV3bm9sQy9rRTcxamFOSU1uSDRJOXQwS1h2ellWUXgx?=
 =?iso-2022-jp?B?NGUrd0xIOGM1Ty9VTU5SbHZ3S1FUWVdMczFpMXN5K2FHK0wvRDU3M2lv?=
 =?iso-2022-jp?B?V0pNQ1lVLzBjRnpzcDRHOXJFYW5aNEhxZ2hLMHAveHlsOHVpc3M4Z0pU?=
 =?iso-2022-jp?B?MFIyemRaQ1lKQlBQdXA2czQ2RzRCZzBXNU0rS1VHMjE2T2dVY3lWRU9Q?=
 =?iso-2022-jp?B?ZCtScUhaeS9ndkIvOVN3OGpaNEN5dDJVMmNqU3RYWEJzNUEwNnJNREFW?=
 =?iso-2022-jp?B?eVdvcUdONFJSZnY4bW1OM0VibHVVQkFSZG9KREgybU5hYTJncmpPSDda?=
 =?iso-2022-jp?B?eFZhVnY4eTJYbzFWOG1MbExWMno3ZEJFTXNhN3RkYWxNcnNtN3J3TTRh?=
 =?iso-2022-jp?B?R3U3NXhtNVp5encwQU1wNHAza2krOU9nOXdWWFdJWXdzblduYWVMQzVH?=
 =?iso-2022-jp?B?WHVncUlmQ0JmZUo5cHRvTVp4aVF2ZnNNY0czT0F2N2pXL3JNdDhCSjk0?=
 =?iso-2022-jp?B?dEJQNlhSVlVsRG1QVXNERms1RTFQaW96cHVHc01hMjJVOGpHWjdKelN4?=
 =?iso-2022-jp?B?Vk9zeUFLaCs2bEhUK09iYjkrK0tBWjlTeXUvNEJJbmdKZnhrN3BaYnB2?=
 =?iso-2022-jp?B?MWtpZVpscTEvU3BLbExrU0lsK0ZXUDN6Z285YTFLRTFMbGVQWXZOSHNB?=
 =?iso-2022-jp?B?ZWNXcUtiVT0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gr6Se9JnPbv2hlR+phgB/O1lvhzI5VofgF86wEvnUDB9G6JGcF+ItpSpRnsh4vsG1Hjns4x1MTKxLkcQhdUIufzbhbctkWZR46bXdXxHQzj2HTrtltEWGz6voD7PXQyvLkJ3UwKkotrhvPBj96PqfWjSFTH0VNsidCsA3F/UedWTH6C6enNhcZOpHspRVaW1mNGPNBKZi3WkANqBDNc1tkdU9HrAU56A7X6DprEQJ4J5YAjOkCvjSXaJvkUvJ88lgjXXvLp5W06Z1eMz+RWIZE3RraHP4YpYxEF8qk3JSCVNelNpKW1BfA3B+viMUaCDA3adxZpSrSjvtIQgPMEVbg==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fb6d979-ca20-4e2e-1917-08df54fe55b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:39:04.5851
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fP2WFY0akUceOmi1afPRe1CWZCo6os8XEp3h4LdxA16e9RXYPhAzd/HVJAjqtaNlDpK4mcYiQTG3AuXA+QsJBKBHMGrq6XNdKNYHI7JbSeqUgblq9AuHoYj6nZbuqPfv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18336
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 08 Dec 2026 07:39:21 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25312

Hi Claudiu,

> -----Original Message-----
> From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
> Sent: Friday, December 4, 2026 7:45 PM
> To: iwamatsu nobuhiro(=1B$B4d>>=1B(B =1B$B?.MN=1B(B =1B$B""#D#I#T#C!{#C#P=
#T=1B(B)
> <nobuhiro.iwamatsu.x90@mail.toshiba>; pavel@nabladev.com
> Cc: cip-dev@lists.cip-project.org
> Subject: [PATCH v2 5.10.y-cip 0/3] hwmon: (tmp108): Add I3C support
>=20
> From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
>=20
> Hi,
>=20
> Patches in this series add I3C support for the tmp108 driver. The initial=
 version
> was posted at [1]. The patches in this version are rebased on top of the =
latest
> v5.10 CIP as requested in [1].
>=20
> Thank you,
> Claudiu
>=20
> Changes in v2:
> - rebased on top of the latest v5.10 CIP
>=20
> [1]
> https://lore.kernel.org/all/20261117114553.1484215-1-claudiu.beznea@tuxon
> .dev
>=20
> Frank Li (1):
>   hwmon: (tmp108) Add support for I3C device
>=20
> Jarkko Nikula (1):
>   hwmon: (tmp108) Do not fail in I3C probe when I3C regmap is a module
>=20
> Stanislav Jakubek (1):
>   hwmon: (tmp108) Add basic regulator support
>=20
>  drivers/hwmon/Kconfig  |  1 +
>  drivers/hwmon/tmp108.c | 35
> ++++++++++++++++++++++++++++++++++-
>  2 files changed, 35 insertions(+), 1 deletion(-)
>=20
Looks good to me.
I will apply this and ' i3c: Backport I3C support for Renesas RZ/G3S ' seri=
es.

Best regards,
  Noburhiro

