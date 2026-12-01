Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7166.1796115579354759763
 for <cip-dev@lists.cip-project.org>;
 Tue, 01 Dec 2026 00:59:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=shivanand.kunijadar.v45@mail.toshiba header.s=key2.smx header.b=R4TeS11y;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: shivanand.kunijadar.v45@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:MIME-Version;i=
	shivanand.kunijadar.v45@mail.toshiba;s=key2.smx;t=1796115576;x=1797325176;bh=
	h+Z4VX/2FBY0MaxJe0tDXe8Gcd8BakgOHGhHNV56TkU=;b=R4TeS11yKteeivVYflkTjWkD5yQm/9
	p0ClcbU5zXhQ3LJX6RV+asESe3BjiImAip121NFc/L9hiWthVgqyjeA3MggIbVmvGKBZPg1WAg34f
	NsMbydxg9kmgeZkyKkDKL3irmQAlkSQgEHMna6A14t/3J2QtlLLtONnVun9neYiA+QnoVYbmFUAgq
	R7p8nXGkysZ/YQMMoLvJNBpCPn5vpeE6ZML4widTuaP6cU4i8bYj+OK914JdhGqUKnZWjrG5uG0ta
	5V0TMOGi3tcI7qxasGCPuUTSyozJn3KZiNp7O20aU6og6bFWwh94PQJytTvRREwoNxodLkhTm+A1/
	e7/Q==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6B18xZ1x1307874; Tue, 1 Dec 2026 17:59:36 +0900
X-Iguazu-Qid: 2yAbofA4lKAtxRxMd8
X-Iguazu-QSIG: v=2; s=1; t=1796115575; q=2yAbofA4lKAtxRxMd8; m=LI/qosSRDyXSEZRAg7Kcip0nkZRY8Mq0SS9w3lo0VOc=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jdvw72hkGz1xnx; Tue,  1 Dec 2026 17:59:34 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m4TNPKuBxFI7p2kknfjvAZVZFpdBmBIjRCrkITppYQ62CEgLRiJvUMrjy9AWjeLG33vtTCc8ZncG/KuiNNjzNac+pxGHQfwVsOAZPrZIucb0JmPVR+WnVrh1cm7UzmMd/5Mjq+zsGChfPwh3DuY/4sUity4rSOqro7YQXGC7TGUiju58df4Jdj+qJ3c9b71rUx7DOa3fsCNwglpxUOOFVF9I03LKx8yRMkbf0mzq3GaU+86cq+7Rovm4qMhxkscgx3b0MLAxZgjI9cr8UJd8xbSCj0bvE1WjM0eZyiboEcUtGEqydqLTEX3kUTz0LoajLHpXu1iuSjO0vCEU5ytw7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YmfLG1zdgx0tErNLtJqWWrBJLG+FuvntSP5L1qbwKBM=;
 b=yftY4DTfox1mf5mfZA7qz9xUH8lhpCwziL/mYsvCGX+0UXKhIj2akwbWIowkR0OZ3xEfdJ+R78rRl8CCuX61/OMJMdiKejvY8z59t1K/dpCUpNI5swj4klxzcR1mJ8w+lcwFfwS1Mtl2W+19yyymhKciwxidM1Hfr8Ezm7EXgk8aXU5fYbBdnaM4HNK8udI/Pj/V2+k50FbQrSO2VSFnPAnvlOFEukV9FkPK/A24SHG87TVKicqUg1OE4zlO1wO4LiXP7QaRhehSpsU59r9degQaTPYeSYaf1zmE5pHCpmANWO2f2k4UiwTDLr4VXrXm9xcxUn6LRQ7fdgvmnxtBDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <shivanand.kunijadar.v45@mail.toshiba>
To: <chris.paterson2@renesas.com>
CC: <cip-dev@lists.cip-project.org>, <kumar.dinesh.h95@mail.toshiba>,
        <kazuhiro.hayashi.f74@mail.toshiba>,
        <adithya.balakumar.f33@mail.toshiba>
Subject: RE: Review request for AWS s3 artifacts lifecycle policy & add
 forky/sid OVMF keys to lava docker
Thread-Topic: Review request for AWS s3 artifacts lifecycle policy & add
 forky/sid OVMF keys to lava docker
Thread-Index: Ad14Duo8+d8o2LadRE+SqxEZ03CrqwJYm7OA
Date: Tue, 1 Dec 2026 08:59:31 +0000
X-TSB-HOP2: ON
Message-ID: <TY3PR01MB11075DA23D3E5E9D24E4917BFC54D2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
References: <TY3PR01MB1107531C6E4E9400A3F5AFAA6C5792@TY3PR01MB11075.jpnprd01.prod.outlook.com>
In-Reply-To: <TY3PR01MB1107531C6E4E9400A3F5AFAA6C5792@TY3PR01MB11075.jpnprd01.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY3PR01MB11075:EE_|OSOPR01MB12299:EE_
x-ms-office365-filtering-correlation-id: 599dd1e0-373e-45c7-36bd-08df4f896a2e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|10070799003|366016|1800799024|23010399003|11063799006|5023799004|261009223027099003|18002099003|13003099007|8096899003|56012099006|10067099003|261021123027099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261022115727099003|38070700021|22082099003;
x-microsoft-antispam-message-info: 1MfzqyocFrkvQztUzSL/7JoYxg/gqGEolm6FBLcC8b71neTe0a0L1vtT66JHpSoB6tDK92piLfJWgMYjnt5q4jjPkpDdpq1mwhBFaXkGrN1IudaNuBvMN+xYug2FjA4RRMd6uzFgEECLb4GQjW/BSaFUnuc9OTYkgCA7XEQjsxjZjt1xXdlWX6TiyAkTm8P49cRK+oEtXf1zsawXrPTgC67SBd6ts96qgXsOj2ifjFlMfBb3BuYTgpl1SG9Uhde373NoeQxRYGd6hDDyA2lI11OGf9I4hQb4swd4acm6bFcKH/1Sdp4DOhki0MMdbpGcAGRn7ejJCJTEehJ0MHz8S2lCOSnYudzQUpW0v8dFy3b1Fnmkg2Eqh9/okEyyrDl77TFEpC5/ck+B5amyjVn1VCU2YiPRwylT8dSQt7O8qVmWmyKO0kZ7qmoHHf08pBNhkYegH2h7ZKL8rXtVZCKIllXZAAyeA4+4LWaCXTkOCpX1djzBP+QbmYuV4pjtEzMlL5qabDwRYtzrXlsV/HAukZGVml2kQYUKJQPEoUCQ0ndhZmeJmwCeMx+FHeSJaYFS8o1IEUBqy+7iTJPue5BobdL18+Z5UK1UOFkPaOHcRUQoCkbMB9/167Z7v9pcau1vDaGg4kMASAq7MP/wIUToFqQeg6aEnfYE7HsGLB2fRUhipTqk2bZOa2OGaeEuoOnQ
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY3PR01MB11075.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(1800799024)(23010399003)(11063799006)(5023799004)(261009223027099003)(18002099003)(13003099007)(8096899003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022115727099003)(38070700021)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?VEpGOUs4TTMzWXE5S1dPSjZMaGo5UkUvTStjZFJUZVkvb1o0QXJEeGhH?=
 =?iso-2022-jp?B?aGwwRmwrdS96Sld0cERocnQzdmR1SVNaeEI1b1pLQ0RxQzRYTGFVVENx?=
 =?iso-2022-jp?B?YURWWjdyVkd2NnJGSWVEWUpLOHQzeWJtRkR6eGw0M1dZa0pqUFhSdHFL?=
 =?iso-2022-jp?B?MTJzK294ZC9BRlM0TjV4WTZmekt6RkJtQW1UZzJ0R0tzUUVBZFFsSGdy?=
 =?iso-2022-jp?B?eklYUGlMajFZdGFBZ1p0alA1WWozcklVaHJYUWU5WTdDYWRYN2FHMUZ2?=
 =?iso-2022-jp?B?cW9oOVMvcE1SMmRjNDFKNW9mSm5FZ3RKV2VaVFBlSjF5OGFYV0x0dExs?=
 =?iso-2022-jp?B?ei9MWWhwM1p0Rk1zTFpibENKdC9oK2kwd3VlUTFBYlYrcWFjUDV6aUpL?=
 =?iso-2022-jp?B?SjcxYUFPL1l0VHMyL2lZTy9XNVNmWVRRb2xqY20yUnBhVE94NDlIcHBj?=
 =?iso-2022-jp?B?R1pza3I1cW9wdndOYXRmeHZXWjNPdGFsTDhEVnA5Zzg0S05PSFFLVzBn?=
 =?iso-2022-jp?B?STM4UFhUOFJnanhpblFKTCtvYUsyUDIxekFLZHZyd01MV3FMNG9wWW1H?=
 =?iso-2022-jp?B?ZHlPaE1qYzZ4WTJFWkRCdWF2TS9TZGpyYVZ6UHRaSXZqcDE0S21yNDl0?=
 =?iso-2022-jp?B?NENoaHVVL3VtelJKZjE3Sm5XOVVrbnMralhEVnhYM2ZYT3h3THhEZmgz?=
 =?iso-2022-jp?B?VWF0VUYzUzVKN1BBbWdrbEV0aHlnTGNUampPVlBVL3VZcGpmZ3QwQ0d0?=
 =?iso-2022-jp?B?NW5ySlNkRHFvODBqc3VuZTk0OXJDM2l6Wkt0bE4xWGxJdlhEcUhZc3Jn?=
 =?iso-2022-jp?B?MEMvbFdDanNKRUdGSFJ1Zk9GL2N0Y2l4QmtBL1VDWXIzYzJ0VFd2Wk1B?=
 =?iso-2022-jp?B?M1pJUWx6RytQSlA0ZzRjRldsRm96QjBKYVRUYVJuUGtHZ0NhWi9YME1t?=
 =?iso-2022-jp?B?bktFM2tzUjgzQXJyRXdIRFBqaVJNRWFjN0c4R25UZkNRMEN6a1ZPTDJF?=
 =?iso-2022-jp?B?VmF2UHNnTndyV0hZb0F4bEJTOTNhNTVVNi8rNTFCUTh4aklJekZUQlJa?=
 =?iso-2022-jp?B?d3E4QmNkNFdnOFFhQlBmS1Vhdm42dnpqYmczSnBlUXlFR2wvTUxaSjU4?=
 =?iso-2022-jp?B?MXkzaGUrTDhLWkkxSlByVUx1aUd6RzJ5aEsrKzZqSDZKUWtvbVIwYzJR?=
 =?iso-2022-jp?B?VXVYaEYxS2l3VzlPR2YxY1QxVmhOUzR2Zkh4eEV5bFBBYXVGc2hIbnEx?=
 =?iso-2022-jp?B?R3N2SHljRlltRnR5R1lzZTZxeHcwTHlSRFg5YlJmenF5OUxZRURteFJR?=
 =?iso-2022-jp?B?QTZFRE14UFJCTzM1OGQwWGw1Ry9jMVNMWlo1dE44NC94V1E5TXF2UUNP?=
 =?iso-2022-jp?B?WXovSytnTWQzc2M0VUQrOE1McjZZYWhjaUpKODJvVnlhNzEzVW5lSGVN?=
 =?iso-2022-jp?B?NCs0cXJOcTRobVdKOFppRE1ubG9HYWFIU2lIQXR3RHJ0MUZNR2d4aGtQ?=
 =?iso-2022-jp?B?c3ZjbW9FY0ZmYklOUWp2cU16L1dZdlpsYmFzcEZnUy9tY2VHTzlEZHBo?=
 =?iso-2022-jp?B?b3VvblVYRUhtbzcyd3RYRG5yNFZFbVlKMTgzYWtKQ0d3dFVWZTdUVmNs?=
 =?iso-2022-jp?B?aFhQODJVQ2VRcVY1UG80RTZuY3JYbFFLTVlKWFRkOWE1Zi9Pc0xINzd2?=
 =?iso-2022-jp?B?OGpQQ0k4MXNvZEwwc1UyVzlwd1VJaTdoRG9Ca2dBV0tNWkprbWVoK2NL?=
 =?iso-2022-jp?B?Zk5mQkJxa2tqVnkvT2tqSkcySG5XMWE4WldjVE9lVWlHdnpNOVdEbEp0?=
 =?iso-2022-jp?B?Z0x4cFhUMnowVXJLdmp6NTEveVN5MGJGS0s2a3NBNGIyUjBzT0Q1dTV1?=
 =?iso-2022-jp?B?Zk9xR25GVjBLNXp3V1U4WmovOGc1V3R1aVlRWG1jRUpzZDQ4aTFDdFRI?=
 =?iso-2022-jp?B?UjBCbWJjdVJyQXBFUTNNaktsVmFIRWpFd0pIMFNoL3FISlVTVDBYNDBi?=
 =?iso-2022-jp?B?Y0pZdm8rT0tpYlcwYWxia3RmUkxkNmsyN0UwaWpySFZKTkJuNWdxRW1k?=
 =?iso-2022-jp?B?NEgxaW54MmxnZ1VodVFLZ2puZ29TdGJwWFlTbzc4Z0p1V1JydVJ2d21h?=
 =?iso-2022-jp?B?OG8vRFY2aisrK2RnRnU3YVFkTWpxOURTT0JMOFY3ckJQb205dUQxQnVU?=
 =?iso-2022-jp?B?VVI3WkNBeDJ3UFBHSW5ydDZ0RURaWFo5eUR3OUhubndQQXZyZU1KSlk4?=
 =?iso-2022-jp?B?VzMxZFBHTGY0QWo4YU5rd3pIKzJwY0wrdndPbDBxNlRlcHl3QmEySXpD?=
 =?iso-2022-jp?B?cy9LeFd0QWdHbmlCak1lUWtZNjlyWnlMbUtOdGRsY0Q5LzJBVDh2VkZp?=
 =?iso-2022-jp?B?RmxGc0RJWkppejNyeWx1czdNeERadDh1SGdKT0UzcjNiWXFYZXhiNjU4?=
 =?iso-2022-jp?B?SCtQSXhhRW1PdVQ0SjJTUW5pd3BsZnczaFpJUFpWbGlDKzVCWE9PaTFG?=
 =?iso-2022-jp?B?YW1Xd05yc2pnWWp0Vy9Ua2dFcXpiRzRLWTZzYmhQdnFhbWhDMXVrTzk1?=
 =?iso-2022-jp?B?blY0T2dZMWlJVDZHbkgyenFSRW9EemRQYjVPSjJaQnR0Ynpx?=
x-ms-exchange-antispam-messagedata-1: NlJTBnXx1ByVGPZquhQ1R8gDUlLcjQkQAcUAobHixd7BQrO2frBqMiFJ
Content-Type: multipart/alternative;
	boundary="_000_TY3PR01MB11075DA23D3E5E9D24E4917BFC54D2TY3PR01MB11075jp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CL9G3wRaDkdQgCHRRg8vQgFpeRsAfO39Tqjncl9Sa5TOkgXro6qLqOxNIAPiCxuAt/UeK/ZKOInrs/1FY8dMkQb00MPlpo4ZHQ1mS7NDP5R8D5jQhswSRuKRfXnBFP90Ki3W/obVDM/n7ZJxCLqJUTfHglnwcomM5GHhDgtvxCr6pcVEuTcEDUlqJULzfNdCyWJZCe1oHCEvfWLQI/c33o7Rml62BifaNQQ2OZZBguOLoEp899IZyfX/1iXyiuX9HDb8nygZoQO3Ma34GIBoLg8jOUdGNlElxy45Phjv35vE3pMV+YQF3+87hXSL3llviBY2TAbs/mxat7B8zfanfg==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY3PR01MB11075.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 599dd1e0-373e-45c7-36bd-08df4f896a2e
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 08:59:31.9739
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BhbYnYPgAPKAOoL/AJwlvufjhVxyr7nGvS6TAgV2gyNdB35E2BUBT68OvXCeHuD5+Yx6W0pv+nx0w4k+u8oZNHi78dW2aoSsJpvqSNUNZjzKpe0zp042bBZ+8DTjwl7h
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB12299
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 01 Dec 2026 08:59:49 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25249

--_000_TY3PR01MB11075DA23D3E5E9D24E4917BFC54D2TY3PR01MB11075jp_
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

Hello Chris,

Gentle reminder.

I would appreciate it if you could review the details and provide your feed=
back and thoughts on the same.

Thanks & Regards
Shivanand K
From: kunijadar shivanand(=1B$B#T#S#I#P=1B(B DITC_DIT-OST)
Sent: Thursday, November 19, 2026 3:46 PM
To: Chris Paterson <chris.paterson2@renesas.com>
Cc: cip-dev <cip-dev@lists.cip-project.org>; dinesh kumar(=1B$B#T#S#I#P=1B(=
B DITC_DIT-OST) <kumar.dinesh.h95@mail.toshiba>; hayashi kazuhiro(=1B$BNS=
=1B(B =1B$BOB9(=1B(B =1B$B""#D#I#T#C!{#C#P#T=1B(B) <kazuhiro.hayashi.f74@ma=
il.toshiba>; balakumar adithya(=1B$B#T#S#I#P=1B(B =1B$B#D#I#T#C!2#D#I#T=1B(=
B-=1B$B#O#S#T=1B(B) <adithya.balakumar.f33@mail.toshiba>
Subject: Review request for AWS s3 artifacts lifecycle policy & add forky/s=
id OVMF keys to lava docker

Hello Chris,

Hope this message finds you well.

I would appreciate your feedback on the following issue and merge request (=
MR) at your convenience.


  1.  issue: CI: Pipelines can race test
https://gitlab.com/cip-project/cip-core/isar-cip-core/-/work_items/134

For this issue, the CI pipeline is already configured to upload artifacts t=
o the AWS S3 bucket using the CI_PIPELINE_ID.

As a result, a large number of artifacts may accumulate over time, leading =
to unnecessary storage consumption and increased costs.
To mitigate this, it would be beneficial to configure an S3 lifecycle polic=
y that automatically deletes older artifacts after a defined retention peri=
od.

Could you please check whether such a lifecycle policy is already in place =
and, if not, apply the appropriate settings if you have the necessary permi=
ssions?
Please ignore this request if the lifecycle policy has already been configu=
red or any past artefacts needs to be maintained for some reasons.


  1.  MR: Deploy OVMF for Debian sid & forky
https://gitlab.com/cip-project/cip-testing/lava-docker/-/merge_requests/57

The isar-cip-core project has already been updated to support Debian Forky =
and Debian Sid based builds, along with minimal validation testing.
This MR adds the required OVMF keys for Debian Forky and Sid to the LAVA Do=
cker image, enabling the execution of Secure Boot (+security) tests within =
the LAVA test environment.

As this MR has been open for a considerable period, I would appreciate it i=
f you could review the proposed changes and share your feedback when you ge=
t time.

Thanks & Regards
Shivanand K

--_000_TY3PR01MB11075DA23D3E5E9D24E4917BFC54D2TY3PR01MB11075jp_
Content-Type: text/html; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-2022-=
jp">
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Aptos;}
@font-face
	{font-family:"MS PGothic";
	panose-1:2 11 6 0 7 2 5 8 2 4;}
@font-face
	{font-family:"\@MS PGothic";}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	font-size:11.0pt;
	font-family:"Aptos",sans-serif;
	mso-ligatures:standardcontextual;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#0563C1;
	text-decoration:underline;}
p.MsoListParagraph, li.MsoListParagraph, div.MsoListParagraph
	{mso-style-priority:34;
	margin-top:0in;
	margin-right:0in;
	margin-bottom:0in;
	margin-left:.5in;
	font-size:11.0pt;
	font-family:"Aptos",sans-serif;
	mso-ligatures:standardcontextual;}
span.EmailStyle20
	{mso-style-type:personal-reply;
	font-family:"Aptos",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;
	mso-ligatures:none;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
/* List Definitions */
@list l0
	{mso-list-id:848561993;
	mso-list-template-ids:1704758030;}
@list l1
	{mso-list-id:1550844552;
	mso-list-template-ids:-1282013522;}
@list l1:level1
	{mso-level-start-at:2;
	mso-level-tab-stop:.5in;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l2
	{mso-list-id:2081369457;
	mso-list-type:hybrid;
	mso-list-template-ids:-323867206 1074331663 1074331673 1074331675 10743316=
63 1074331673 1074331675 1074331663 1074331673 1074331675;}
@list l2:level1
	{mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l2:level2
	{mso-level-number-format:alpha-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l2:level3
	{mso-level-number-format:roman-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:right;
	text-indent:-9.0pt;}
@list l2:level4
	{mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l2:level5
	{mso-level-number-format:alpha-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l2:level6
	{mso-level-number-format:roman-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:right;
	text-indent:-9.0pt;}
@list l2:level7
	{mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l2:level8
	{mso-level-number-format:alpha-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;}
@list l2:level9
	{mso-level-number-format:roman-lower;
	mso-level-tab-stop:none;
	mso-level-number-position:right;
	text-indent:-9.0pt;}
ol
	{margin-bottom:0in;}
ul
	{margin-bottom:0in;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72" style=3D"word-wrap:=
break-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal"><span style=3D"font-size:12.0pt">Hello Chris, <o:p><=
/o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:12.0pt"><o:p>&nbsp;</o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:12.0pt">Gentle reminder.<o:=
p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:12.0pt"><o:p>&nbsp;</o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:12.0pt">I would appreciate =
it if you could review the details and provide your feedback and thoughts o=
n the same.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:12.0pt"><o:p>&nbsp;</o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:12.0pt">Thanks &amp; Regard=
s<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:12.0pt">Shivanand K<o:p></o=
:p></span></p>
<div>
<div style=3D"border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0in =
0in 0in">
<p class=3D"MsoNormal"><b><span style=3D"font-family:&quot;Calibri&quot;,sa=
ns-serif;mso-ligatures:none;mso-fareast-language:JA">From:</span></b><span =
style=3D"font-family:&quot;Calibri&quot;,sans-serif;mso-ligatures:none;mso-=
fareast-language:JA"> kunijadar shivanand(</span><span lang=3D"JA" style=3D=
"font-family:&quot;MS PGothic&quot;,sans-serif;mso-ligatures:none;mso-farea=
st-language:JA">=1B$B#T#S#I#P=1B(B</span><span style=3D"font-family:&quot;C=
alibri&quot;,sans-serif;mso-ligatures:none;mso-fareast-language:JA">
 DITC_DIT-OST) <br>
<b>Sent:</b> Thursday, November 19, 2026 3:46 PM<br>
<b>To:</b> Chris Paterson &lt;chris.paterson2@renesas.com&gt;<br>
<b>Cc:</b> cip-dev &lt;cip-dev@lists.cip-project.org&gt;; dinesh kumar(</sp=
an><span lang=3D"JA" style=3D"font-family:&quot;MS PGothic&quot;,sans-serif=
;mso-ligatures:none;mso-fareast-language:JA">=1B$B#T#S#I#P=1B(B</span><span=
 style=3D"font-family:&quot;Calibri&quot;,sans-serif;mso-ligatures:none;mso=
-fareast-language:JA">
 DITC_DIT-OST) &lt;kumar.dinesh.h95@mail.toshiba&gt;; hayashi kazuhiro(</sp=
an><span lang=3D"JA" style=3D"font-family:&quot;MS PGothic&quot;,sans-serif=
;mso-ligatures:none;mso-fareast-language:JA">=1B$BNS=1B(B</span><span lang=
=3D"JA" style=3D"font-family:&quot;Calibri&quot;,sans-serif;mso-ligatures:n=
one;mso-fareast-language:JA">
</span><span lang=3D"JA" style=3D"font-family:&quot;MS PGothic&quot;,sans-s=
erif;mso-ligatures:none;mso-fareast-language:JA">=1B$BOB9(=1B(B</span><span=
 style=3D"font-family:&quot;Calibri&quot;,sans-serif;mso-ligatures:none;mso=
-fareast-language:JA"> =1B$B""=1B(B</span><span lang=3D"JA" style=3D"font-f=
amily:&quot;MS PGothic&quot;,sans-serif;mso-ligatures:none;mso-fareast-lang=
uage:JA">=1B$B#D#I#T#C=1B(B</span><span style=3D"font-family:&quot;Calibri&=
quot;,sans-serif;mso-ligatures:none;mso-fareast-language:JA">=1B$B!{=1B(B</=
span><span lang=3D"JA" style=3D"font-family:&quot;MS PGothic&quot;,sans-ser=
if;mso-ligatures:none;mso-fareast-language:JA">=1B$B#C#P#T=1B(B</span><span=
 style=3D"font-family:&quot;Calibri&quot;,sans-serif;mso-ligatures:none;mso=
-fareast-language:JA">)
 &lt;kazuhiro.hayashi.f74@mail.toshiba&gt;; balakumar adithya(</span><span =
lang=3D"JA" style=3D"font-family:&quot;MS PGothic&quot;,sans-serif;mso-liga=
tures:none;mso-fareast-language:JA">=1B$B#T#S#I#P=1B(B</span><span lang=3D"=
JA" style=3D"font-family:&quot;Calibri&quot;,sans-serif;mso-ligatures:none;=
mso-fareast-language:JA">
</span><span lang=3D"JA" style=3D"font-family:&quot;MS PGothic&quot;,sans-s=
erif;mso-ligatures:none;mso-fareast-language:JA">=1B$B#D#I#T#C!2#D#I#T=1B(B=
</span><span style=3D"font-family:&quot;Calibri&quot;,sans-serif;mso-ligatu=
res:none;mso-fareast-language:JA">-</span><span lang=3D"JA" style=3D"font-f=
amily:&quot;MS PGothic&quot;,sans-serif;mso-ligatures:none;mso-fareast-lang=
uage:JA">=1B$B#O#S#T=1B(B</span><span style=3D"font-family:&quot;Calibri&qu=
ot;,sans-serif;mso-ligatures:none;mso-fareast-language:JA">)
 &lt;adithya.balakumar.f33@mail.toshiba&gt;<br>
<b>Subject:</b> Review request for AWS s3 artifacts lifecycle policy &amp; =
add forky/sid OVMF keys to lava docker<o:p></o:p></span></p>
</div>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Hello Chris, <o:p></o:p></span>=
</p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Hope this message finds you wel=
l. <o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">I would appreciate your feedbac=
k on the following issue and merge request (MR) at your convenience.<o:p></=
o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<ol style=3D"margin-top:0in" start=3D"1" type=3D"1">
<li class=3D"MsoListParagraph" style=3D"margin-left:0in;mso-list:l2 level1 =
lfo3"><span lang=3D"EN-IN">issue: CI: Pipelines can race test<o:p></o:p></s=
pan></li></ol>
<p class=3D"MsoNormal" style=3D"text-indent:.25in"><span lang=3D"EN-IN"><a =
href=3D"https://gitlab.com/cip-project/cip-core/isar-cip-core/-/work_items/=
134">https://gitlab.com/cip-project/cip-core/isar-cip-core/-/work_items/134=
</a><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">For this issue, the CI pipeline=
 is already configured to upload artifacts to the AWS S3 bucket using the C=
I_PIPELINE_ID.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">As a result, a large number of =
artifacts may accumulate over time, leading to unnecessary storage consumpt=
ion and increased costs.
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">To mitigate this, it would be b=
eneficial to configure an S3 lifecycle policy that automatically deletes ol=
der artifacts after a defined retention period.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Could you please check whether =
such a lifecycle policy is already in place and, if not, apply the appropri=
ate settings if you have the necessary permissions?
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Please ignore this request if t=
he lifecycle policy has already been configured or any past artefacts needs=
 to be maintained for some reasons.
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<ol style=3D"margin-top:0in" start=3D"2" type=3D"1">
<li class=3D"MsoListParagraph" style=3D"margin-left:0in;mso-list:l2 level1 =
lfo3"><span lang=3D"EN-IN">MR: Deploy OVMF for Debian sid &amp; forky<o:p><=
/o:p></span></li></ol>
<p class=3D"MsoNormal" style=3D"text-indent:.25in"><span lang=3D"EN-IN"><a =
href=3D"https://gitlab.com/cip-project/cip-testing/lava-docker/-/merge_requ=
ests/57">https://gitlab.com/cip-project/cip-testing/lava-docker/-/merge_req=
uests/57</a><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">The isar-cip-core project has a=
lready been updated to support Debian Forky and Debian Sid based builds, al=
ong with minimal validation testing.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">This MR adds the required OVMF =
keys for Debian Forky and Sid to the LAVA Docker image, enabling the execut=
ion of Secure Boot (+security) tests within the LAVA test environment.<o:p>=
</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">As this MR has been open for a =
considerable period, I would appreciate it if you could review the proposed=
 changes and share your feedback when you get time.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Thanks &amp; Regards<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span lang=3D"EN-IN">Shivanand K<o:p></o:p></span></=
p>
</div>
</body>
</html>

--_000_TY3PR01MB11075DA23D3E5E9D24E4917BFC54D2TY3PR01MB11075jp_--

