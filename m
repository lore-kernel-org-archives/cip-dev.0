Received: from TYDPR03CU002.outbound.protection.outlook.com (TYDPR03CU002.outbound.protection.outlook.com [52.101.127.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9405.1796987134499559270
 for <cip-dev@lists.cip-project.org>;
 Fri, 11 Dec 2026 03:05:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=SjjM50N7;
 spf=pass (domain: siemens.com, ip: 52.101.127.47, mailfrom: gouravsingh@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SLhYriG2vQ67ootFKWbC9XR2QsemlGF7L3zmHYiStGaUpSYXwOWPgQxhXO1IGOlJqAfOtynBm2PjdPIFNQ1bXlicd4+az1XYKXryIvffP9VSn/4NN0wyPBCvzq4XPCjKpgZF5ejqpBoU3oMAKprOV3WUC7fcgCSPC9sSUUInOs7dOmi2xvDeF/CbYsK30OJ2NvHyzzh9NdcJsCb7/6iRZx2nwlgoRz8nCPBT2b7tDc8TQ5RAnTWUDRAZf4Utfj7z/H3wpNC6qVhMhjLNnpQOPPXPh+ENcrOSAB6A/Z3+LpZK2wnZ4LIRXFBmBZA7g2eBxo1nwb/136p0bP5E/TIEgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UHFW4u9bLshlzEg3nsZAN3jX+LBvpEjj9EA3LNGi7Nw=;
 b=RMquLZNPQTy8w5ED+bsAXCp2n6tg9EoHzg3BWoWH2qdzYKOpKegFqE+MS9QtXcCFPP57DjCQm7Q9eZEWm5QpU2k3UC4vKhZ78eaaOYKM2LxSQxSRhkxhJ3xR7BBoHwkFHGuUEkn+dT1D6nGkVXld5orZ/8ejTfquR9A82NbDszYc2ycxodHa/2FgQ0mFlHTfH07Muai+8hS1K7xOZJkEuNoQMCP9fJcv2q8dXW6Uk7zYWiumdqmwCq6HEuc/eM6g8SB72h2kcTC48zm8kT5FIoSPrJ4ja3gknuJQh4VxqzN1SoJrJ6gsyL5CvI4SrbA5IcnCVqktxaM73IuC4BkDgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UHFW4u9bLshlzEg3nsZAN3jX+LBvpEjj9EA3LNGi7Nw=;
 b=SjjM50N7UorbTDrZ//d1F98GkH0qkUyDWCz3+qW7yZlcaXXoQEhnXrboL3WjRcmAU3CKnHiE8u+Fm/UhKBPN77mTuslOZ5NN/lbqMxwtF/xsR0aklVsxzyBejb/DGIROnxbqpAG2MFUAQ7HB9aGg1aA60/1NSXitDacBgBH/5QogxPOqw84RgrE6/CusN9rLR7zjOSVbrmEIz6ggDu0mYN03pH8p77w6o6lzvxJLdjzt66HQacIr1NTkF5ETqpchb2tkM7QKN8Pgh/ACe7AOqzfFFcJh49jDP7ZLajlxNtNNMQtsNfSNkqYTOTyDTmOxzX3/wNFTbsXPNEE9ASI7sA==
Received: from KL1PR0601MB4697.apcprd06.prod.outlook.com
 (2603:1096:820:85::12) by SI4PR06MB8874.apcprd06.prod.outlook.com with HTTP
 via P2P; Fri, 11 Dec 2026 11:05:29 +0000
Received: from KL1PR0601MB4697.apcprd06.prod.outlook.com
 ([fe80::f0fe:9f43:b3e0:4a1d]) by KL1PR0601MB4697.apcprd06.prod.outlook.com
 ([fe80::f0fe:9f43:b3e0:4a1d%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 11:05:28 +0000
From: "Singh, Gourav" <gouravsingh@siemens.com>
To: "Kiszka, Jan" <jan.kiszka@siemens.com>,
	"shivanand.kunijadar.v45@mail.toshiba"
	<shivanand.kunijadar.v45@mail.toshiba>, "cip-dev@lists.cip-project.org"
	<cip-dev@lists.cip-project.org>, "adithya.balakumar.f33@mail.toshiba"
	<adithya.balakumar.f33@mail.toshiba>
Subject: RE: [cip-dev] [isar-cip-core][RFC][PATCH] security-customizations:
 Fix CR 2.6 remote session idle termination
Thread-Topic: [cip-dev] [isar-cip-core][RFC][PATCH] security-customizations:
 Fix CR 2.6 remote session idle termination
Thread-Index: AQHdiKYxXbjn2lmjtkmdGRcYdgkrIrdWPhAAgAEmnICAAAYEgIAAJioQ
Date: Fri, 11 Dec 2026 11:05:28 +0000
Message-ID: <KL1PR0601MB4697FF1CBF5AF99BEEF1FC02BC532@KL1PR0601MB4697.apcprd06.prod.outlook.com>
References: <20261210125807.350053-1-gouravsingh@siemens.com>
 <4b955d74-fb00-4715-87b8-30ceb801c2b0@siemens.com>
 <99bf3fc4-384e-45ee-8de8-10a06eb5f71d@siemens.com>
 <TYWPR01MB11063837CC53B6E7D2D11CB53C5532@TYWPR01MB11063.jpnprd01.prod.outlook.com>
In-Reply-To: <TYWPR01MB11063837CC53B6E7D2D11CB53C5532@TYWPR01MB11063.jpnprd01.prod.outlook.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=297d037d-1907-4e8f-98e4-fee341eeb273;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-11T09:22:00Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: KL1PR0601MB4697:EE_|SI4PR06MB8874:EE_
x-ms-publictraffictype: Email
client-request-id: eddae22b-cd34-431a-a217-15b0e6878990
request-id: 4527d0b9-748f-45c0-7282-08df5776aa90
x-ms-office365-filtering-correlation-id: 4527d0b9-748f-45c0-7282-08df5776aa90
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|6133799003|261009223027099003|261009221227099003|4133799003|3023799007|22082099003|55112099003|18002099003|261102123227099003|261021121427099003|261026135527099003|56012099006|261021123027099003|261021133027099003|261028144727099003|261102130727099003|261026140227099003|261026121527099003|261022075727099003|261021135927099003|261026130827099003|261022105027099003|261022115727099003|10067099003|261022113327099003|261021130227099003|38070700021;
x-microsoft-antispam-message-info: ShhQjzRwBvDn8rwYFZHUxpYxmXbVo8VceQa+wzYkDbAfl2PxX/jnwMuCJhEze3Lxr1/zxz7ND1ktp7L63EkiNPc368rKGVXXcRaw/RAMZytZrqSGEYVyN909ZgMaoN5aBvFRsQGWDNp4xCiPaEdEqcTB86aX1xuNroZeHo8ymSpecJTE9LbJ+A4AWXsbjxLo4exBuecpwae6osnYa32dieGBTB2I7fk0N+F5ksf6V6ahh2uj1eIT2QdBnQK1n9+f+OcWldIT1PF5btk8yHqxIENZOp94Ok96GRz962sm4ugq7LbIvu/t5WBteXGLCh8PaqA4N885dWcPULiYorDgBqXMGktj4WupZ4jf+nGkYSk1GLQ4x0ClPlAnyNJfq5VaR/masob4vBi7tGmRxR5We9zZblPS/MBbWoXEN9KJ/49aYcf8BwVACo1EmnoFW5d/tjKb396gjtEgG9ehNDDhpwaXp35C7Wpa3Zz0/WdqHnq/8pS2lj/TdUswEQT9bmPXdNadzqJ7tdUzJZ3/0vf9qIoVjFpibldjn76yplnz/UkfgHtXVCuLOo8szfkJzMnbHf1PrsGAZNIOyv0+SEdjuasCeJhRC0QasqFbqEA2OvAJ6mV+HwAKAG7wm9ZE9Xnd1MJLgzvn/kaXH5kXsbVPEviUD+83ZpYWsSb/g88PNU1hJAafibxJ+Vo6m47+Csdh
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(261009221227099003)(4133799003)(3023799007)(22082099003)(55112099003)(18002099003)(261102123227099003)(261021121427099003)(261026135527099003)(56012099006)(261021123027099003)(261021133027099003)(261028144727099003)(261102130727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021135927099003)(261026130827099003)(261022105027099003)(261022115727099003)(10067099003)(261022113327099003)(261021130227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?bVkrMFJiS3ErbVhXa1hUMFlWOGVrbVFOWjBtTTZLMGp6elc1UUV6WVlo?=
 =?iso-2022-jp?B?Y0EyOVFrZkpJQ2V2RXlWWkNoV1FPb0RFaDRubUhtcVpUOG5HWEpEY2ZZ?=
 =?iso-2022-jp?B?NFpFVkxxL0s0dTIzVGIwcnY0VzJ5OFR2OWw1SlowT2FlckRDdlhKVFBa?=
 =?iso-2022-jp?B?Y2pUT1pjZnlhWks2VlJFMm03c3I1YW9rdHZPNWc0Wm1FeEx2cnJQTWdY?=
 =?iso-2022-jp?B?ckYyVFpMeDRUNWViT3BQdnpoV3BRbS8yZUdFME1XWk9CUGlveFF6eVZm?=
 =?iso-2022-jp?B?YkY5MEw4SGN2QnJielZuaWJrMDcvSG1VT1FZK2YvYjZqVVpUNE1FZkNO?=
 =?iso-2022-jp?B?STgrNGdiSVVVam5WOUdrR2NzdUVnTUJSL3d6aVl2N2V6cHh4N1Y1aUdO?=
 =?iso-2022-jp?B?dEN4MG1PM2NPd0hjSXRuUk1uQW4xWWpHck5kQzQ0SlVPMlR6VG9SbGow?=
 =?iso-2022-jp?B?ZXRaR1laaElvbU1Td2xLeDJaSlAwei9hdlNvL0xEZ1gzcStXYUVCNkZk?=
 =?iso-2022-jp?B?dU9zWmF5SzNNUTB6WTc3czVvN2ZlWXY0UTNmWktJcFFRWEVydkxuQmMr?=
 =?iso-2022-jp?B?RHpRbTcyTVBFZzFxZ2NxRUZ5dWFVZDk2T0IzVEJONm1YV3BmNFRXM1lF?=
 =?iso-2022-jp?B?OU1CVUxUUjQ3bEUrT2hZc01XNnN0eTNHZmJ6dlRsamRPTWpwdU9aTG5a?=
 =?iso-2022-jp?B?YmFmT25CM1h5Vm5tbzZxSVZ2WjEyRUViMUJjakZhU2ZHTHNmOWhlNXVy?=
 =?iso-2022-jp?B?MVdRU3MvQnhrMnpOM2IyMmpHZUxGNWs5VVd0ck1PcDRkWVA3aU4vaEtx?=
 =?iso-2022-jp?B?bVpydU1MMWNKYUxMV2l6UmpYVUxFTTlsczNQK1hlb2hwYTJrVisyZzly?=
 =?iso-2022-jp?B?N2d0QnFFNWFUS2NibkNZRmpTdUkwWTBoOVVQVVRSeG1OWW9YQ2xZL2p3?=
 =?iso-2022-jp?B?TEtMRE1ZajBjdHJySmlZa09hY3hZb3E3eWl6Y3JIVmczTlNSdERtMTcy?=
 =?iso-2022-jp?B?UjRFQmxmVURCQjJBb0F1QTVsVE40K2N3MXhhWDBoNjNldDFUSkpCTXlh?=
 =?iso-2022-jp?B?d210bjd6RHlmclUrZmM1T0U1YVhBZjB3anBXMVBMSXNrQkxXbTFoTTA5?=
 =?iso-2022-jp?B?REx6MVJNbmhDaElLekFVbzRHYVlVV20yUXhBSnNoZERMZ0wxMkFJOFpT?=
 =?iso-2022-jp?B?NUE4Q0x5WFdwV3lmVWtLbzduNGNoTngySnMxZitUNU1YM0hhWDM0ZldD?=
 =?iso-2022-jp?B?dzdPUXBhbjZaZlVlYklEWWtHZmFuSmNjNVhTRWNLcGhxdmxXcEp4elJl?=
 =?iso-2022-jp?B?clBmYitOYjBLMzBMSk4wZ1VQSVQrNVB5WkdWMGRUWURTVzZHVnE5dGw5?=
 =?iso-2022-jp?B?Wm5FQ1pONDA5MEF4SkkzNnJqZ0NCb3BBU1VEYmcxakFweGp3cnpwR054?=
 =?iso-2022-jp?B?WVhBUEtrWjRJWGpvcjYzMEFYRit6ZEVtTGp4bGtBK1NMRVkwcmEydWFN?=
 =?iso-2022-jp?B?VlNvNUFINFQ2ZXM4VEJtc3BFdlQ1Njk5dlhHaStRV0t2NklYN1RvQnY4?=
 =?iso-2022-jp?B?b29mMG1LVXBsTGJOci9zRlNaOEtuQitvTnNjK3ZBdmRrclhtbW16dXFM?=
 =?iso-2022-jp?B?emhieFJlMnROSzFnemZWUWpKZncrRnhOODVKVTdMUDFwUzU2RVMyL3Vr?=
 =?iso-2022-jp?B?WGxRWDc4eHp6SUxsakJhQnNGd09yYkNkZEU0YlptV0J2VTZqSUtMYjZy?=
 =?iso-2022-jp?B?R09vQm1xaFF6c3N0c09JYThYcDl4SExYeGUxdHhKOFZEclNUNi8vMGIx?=
 =?iso-2022-jp?B?UVdPUmNMNE1OTU0yM1ppU1pBMjkzN3BTdUdxbVV0OWU0NHBmeTNDSUFJ?=
 =?iso-2022-jp?B?QURjZTRuekVSQmR2MkU0OUpXSnlZMWQ2VjYxUmxWMjNPZk8rUzh3Z04r?=
 =?iso-2022-jp?B?U3E3WHZyellGOW1xbmkrZWZKb09pSlFma1hPZ3VSYlE5RGdDeXVKakJM?=
 =?iso-2022-jp?B?ZUxWTWZBME51Q01DTGVKSTR3RVo2b2ZaTEpOSERwTmdUQThRU3pwblJ4?=
 =?iso-2022-jp?B?UGxPS2dzdUF0ZVQveC93MzVWbUh1VWhYeTluS3Q3Q2VnK2p5WmhFOS9m?=
 =?iso-2022-jp?B?aUh1b3VCNTBHSkFmT1RGQURpWURaS0hYTTlKeG5vaFVjcUtWRXZQS0ls?=
 =?iso-2022-jp?B?Q2M2RFhxUnFobXRPblJuUUZVRWNEUzNJWjdhWDRYRWpGK1NLWDFreTNk?=
 =?iso-2022-jp?B?ajk4NXErOUJHTjhRM0ZrYWZLMFpZWkQ4c2hzSTA1dSszYjlvT2tWdXho?=
 =?iso-2022-jp?B?ZUNUaFZZMlVMd1k0U2dTYit3ZDZ2Yzg0N1lOSGR1Rzd2dUFXKy9ZWStH?=
 =?iso-2022-jp?B?THBIQ2RmYXBzWllRVGdBRXJ6NTFWdURmQlc4bU9KMkxYS0R5VlRhVjND?=
 =?iso-2022-jp?B?Y0QyTEVKM0hCK1hrcWF3Znh1MndHdXFhWURFTGRXelNtUUhvblNuZ1Ay?=
 =?iso-2022-jp?B?RzFSUzBJSmd3REZJL2RyOGRST0V6Z0loL0liUT09?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR0601MB4697.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4527d0b9-748f-45c0-7282-08df5776aa90
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 11:05:28.9203
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UKhBfu7vdK1u6McBNWg98Rt/d4IddUu5qZKX2vwyEN7D794iGSYr40h9AtXMW/Kf9a0OTut0U+TCs2oAjPPP1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI4PR06MB8874
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 11:05:42 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25354

Hi Jan,

Yes, TMOUT is Bash-specific and is ignored by Dash.

When investigating shell-independent alternatives:
- OpenSSH 9.2 introduced `ChannelTimeout`, which terminates idle session
  channels at the SSH protocol layer regardless of the shell. I tested
  `ChannelTimeout session:shell=3D...` on Trixie and confirmed it works as
  expected; Bookworm also supports it [1].
- However, Buster (OpenSSH 7.9) and Bullseye (OpenSSH 8.4) do not have
  `ChannelTimeout`. Furthermore, `ClientAlive*` options do not detect idle
  users on Bullseye and newer due to the behavior change in OpenSSH 8.2 [2]=
[3].

[1] https://manpages.debian.org/bookworm/openssh-server/sshd_config.5.en.ht=
ml
[2] https://gitlab.com/cip-project/cip-testing/cip-security-tests/-/issues/=
1
[3] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1000621


Hi Shivanand,

Thanks for the suggestion. Moving the `ClientAlive*` settings into
`ssh-hardening.conf` makes complete sense, as they serve dead-peer
detection rather than idle user termination. I will include this in v2.

Regarding test suite execution time: I tested `TC_CR2.6_1` with `TMOUT`
set to readonly. The test case sets `TMOUT=3D5` in the test user's
environment during initialization and passed in ~5.3 seconds:

  # time -p ./runTest.sh run
  runTest: TC_CR2.6_1: Remote session termination
  INFO: User can access the remote session
  INFO: Remote session is closed by host, after timeout
  INFO: PASS
  real 5.30
  user 0.04
  sys 0.03

So, the test suite already manages its own short timeout without waiting
for the 5-minute system default.

Best Regards,
Gourav

-----Original Message-----
From: shivanand.kunijadar.v45@mail.toshiba <shivanand.kunijadar.v45@mail.to=
shiba>
Sent: 11 December 2026 12:35
To: Kiszka, Jan (FT RPD CPC) <jan.kiszka@siemens.com>; Singh, Gourav (FT FD=
S CES LX PBU 2) <gouravsingh@siemens.com>; cip-dev@lists.cip-project.org; a=
dithya.balakumar.f33@mail.toshiba
Subject: RE: [cip-dev] [isar-cip-core][RFC][PATCH] security-customizations:=
 Fix CR 2.6 remote session idle termination

[You don't often get email from shivanand.kunijadar.v45@mail.toshiba. Learn=
 why this is important at https://aka.ms/LearnAboutSenderIdentification ]

Hi Gourav,

Thanks, I understand that setting the TMOUT satisfies the IEC CR 2.6 requir=
ement.
As you mentioned it is already considered in the IEC test suite.

Also, with TMOUT now read-only, we should explore how to temporarily reduce=
 the timeout during testing to avoid the five-minute wait.

Regarding the other SSH settings, I would suggest keeping them as it serves=
 different purpose, which helps to detect unresponsive SSH clients. There i=
s a ssh hardening config file[1] so we can move these settings under that f=
ile. What do you think?

[1] https://gitlab.com/cip-project/cip-core/isar-cip-core/-/blob/master/rec=
ipes-core/security-customizations/files/ssh-hardening.conf?ref_type=3Dheads

Thanks & Regards
Shivanand K

-----Original Message-----
From: Jan Kiszka via cip-dev <jan.kiszka=3Dsiemens.com@lists.cip-project.or=
g>
Sent: Friday, December 11, 2026 12:14 PM
To: Gourav Singh <gouravsingh@siemens.com>; cip-dev@lists.cip-project.org; =
balakumar adithya(=1B$B#T#S#I#P=1B(B =1B$B#D#I#T#C!2#D#I#T=1B(B-=1B$B#O#S#T=
=1B(B) <adithya.balakumar.f33@mail.toshiba>
Subject: Re: [cip-dev] [isar-cip-core][RFC][PATCH] security-customizations:=
 Fix CR 2.6 remote session idle termination

[repost, correcting Adithya's email]

On 10.12.26 14:09, Jan Kiszka wrote:
> On 10.12.26 13:58, Gourav Singh wrote:
>> OpenSSH ClientAlive probes detect unresponsive network peers rather
>> than idle users at the terminal prompt [1]. Consequently, the
>> existing ClientAlive configuration fails to terminate idle SSH
>> sessions when the client host remains connected, leaving IEC 62443-4-2 C=
R 2.6 unsatisfied.
>>
>> Fix this by replacing the sshd ClientAlive configuration with an
>> /etc/profile.d/ script that sets and exports a readonly TMOUT for
>> interactive SSH sessions. This aligns with the CIP security test
>> suite expectations [2].
>>
>> [1]
>> https://bug/
>> zilla.mindrot.org%2Fshow_bug.cgi%3Fid%3D2627%23c4&data=3D05%7C02%7Cgour
>> avsingh%40siemens.com%7C2b53b8946d32486afbcf08df5755285d%7C38ae3bcd95
>> 794fd4addab42e1495d55a%7C1%7C0%7C639325695461109474%7CUnknown%7CTWFpb
>> GZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIk
>> FOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DWDdTDQsgvtGicsj3n%2
>> F5scOxsDsB6H%2BVTlgeZMypu7nY%3D&reserved=3D0
>> [2]
>> https://git/
>> lab.com%2Fcip-project%2Fcip-testing%2Fcip-security-tests%2F-%2Fcommi&
>> data=3D05%7C02%7Cgouravsingh%40siemens.com%7C2b53b8946d32486afbcf08df57
>> 55285d%7C38ae3bcd95794fd4addab42e1495d55a%7C1%7C0%7C63932569546113343
>> 3%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCI
>> sIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3D
>> OpuDEPDydCljIZD26xfaVZlRY8k26EunOkDHVvMbMNo%3D&reserved=3D0
>> t/13a574222450323951c4ead8b02bc8f3d4b231f4
>>
>> Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
>> ---
>>  .../files/ssh-remote-session-term.conf                |  8 --------
>>  .../files/ssh-remote-session-term.sh                  | 11 +++++++++++
>>  .../security-customizations.bb                        |  6 +++---
>>  3 files changed, 14 insertions(+), 11 deletions(-)  delete mode
>> 100644
>> recipes-core/security-customizations/files/ssh-remote-session-term.co
>> nf  create mode 100644
>> recipes-core/security-customizations/files/ssh-remote-session-term.sh
>>
>> diff --git
>> a/recipes-core/security-customizations/files/ssh-remote-session-term.
>> conf
>> b/recipes-core/security-customizations/files/ssh-remote-session-term.
>> conf
>> deleted file mode 100644
>> index 171ea9b..0000000
>> ---
>> a/recipes-core/security-customizations/files/ssh-remote-session-term.
>> conf
>> +++ /dev/null
>> @@ -1,8 +0,0 @@
>> -#
>> -# SPDX-License-Identifier: MIT
>> -#
>> -# CR2.6: Remote session termination
>> -# Terminate remote session after inactive time period
>> -
>> -ClientAliveInterval 120
>> -ClientAliveCountMax 0
>> diff --git
>> a/recipes-core/security-customizations/files/ssh-remote-session-term.
>> sh
>> b/recipes-core/security-customizations/files/ssh-remote-session-term.
>> sh
>> new file mode 100644
>> index 0000000..566f237
>> --- /dev/null
>> +++ b/recipes-core/security-customizations/files/ssh-remote-session-t
>> +++ erm.sh
>> @@ -0,0 +1,11 @@
>> +#
>> +# SPDX-License-Identifier: MIT
>> +#
>> +# CR2.6: Remote session termination
>> +# Terminate idle interactive SSH sessions after inactive period.
>> +
>> +if [ -n "${BASH_VERSION:-}" ] && [ -n "${SSH_TTY:-}" ]; then
>
> This is limiting to bash sessions, right? TMOUT is bash-only? Then
> what do we do for dash shells?
>
>> +    TMOUT=3D"${TMOUT:-300}"
>> +    readonly TMOUT
>> +    export TMOUT
>> +fi
>> diff --git
>> a/recipes-core/security-customizations/security-customizations.bb
>> b/recipes-core/security-customizations/security-customizations.bb
>> index e5855a4..68c06a4 100644
>> --- a/recipes-core/security-customizations/security-customizations.bb
>> +++ b/recipes-core/security-customizations/security-customizations.bb
>> @@ -16,7 +16,7 @@ MAINTAINER =3D "cip-dev <cip-dev@lists.cip-project.org=
>"
>>  DESCRIPTION =3D "CIP Security configuration for IEC62443-4-2 evaluation=
"
>>
>>  SRC_URI =3D "file://postinst \
>> -           file://ssh-remote-session-term.conf \
>> +           file://ssh-remote-session-term.sh \
>>             file://ssh-pam-remote.conf \
>>             file://ssh-hardening.conf"
>>
>> @@ -31,9 +31,9 @@ DEBIAN_DEPENDS:append =3D ", libpam-passwdqc | libpam-=
cracklib"
>>  # Append systemd PAM package to limit concurrent sessions in Debian
>> trixie  DEBIAN_DEPENDS:append:trixie =3D ", libpam-systemd"
>>
>> -do_install[cleandirs] +=3D "${D}/etc/ssh/sshd_config.d/"
>> +do_install[cleandirs] +=3D "${D}/etc/ssh/sshd_config.d/ ${D}/etc/profil=
e.d/"
>>  do_install () {
>> -    install -m 600 ${WORKDIR}/ssh-remote-session-term.conf ${D}/etc/ssh=
/sshd_config.d/
>> +    install -m 644 ${WORKDIR}/ssh-remote-session-term.sh
>> + ${D}/etc/profile.d/
>>      install -m 600 ${WORKDIR}/ssh-pam-remote.conf ${D}/etc/ssh/sshd_con=
fig.d/
>>      install -m 600 ${WORKDIR}/ssh-hardening.conf
>> ${D}/etc/ssh/sshd_config.d/  }
>> --
>> 2.39.5
>>
>
> Jan
>

--
Siemens AG, Foundational Technologies
Linux Expert Center
