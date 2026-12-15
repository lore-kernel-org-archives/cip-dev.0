Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.96262.1797324612444939102
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 00:50:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=XLawuSXw;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1797324603;x=1798534203;bh=HqM++vnGh3REmVVglEPCu+yidmd0wcQGtxEG7
	oidgzA=;b=XLawuSXwcwImwMWAgv7IqNDswsFZ4mCXWeXgM/VeETgMhERh8efDfe4ZOadUBA349Af
	9arLx53GPf+XNzKhWq7K/BstFOVfy/lsxCeg/vXEOWVM7IDb8FHUvMr0GLNIOyYOJFo8aLMUIRh23
	xphYoPUV7QpNLPsupqldUmBApeRW1TF36DARhNlloQekFstrRXa3eJfAbTNhS1aoSirCSZD0l7Ac/
	BPD6/LtZODy9Df6gSxByDx4b9MRz+ZdnMphT2kAlQv8jZUe3O7wyNP8iIQeCfomwV0hmRHKPOJhQ9
	HuYRqKPD2MPO386SbpE2tFpiap018Dm/Y4O7DZKYTTnQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6BF8o2SB439357; Tue, 15 Dec 2026 17:50:02 +0900
X-Iguazu-Qid: 2yAbDbq89iALoYCMGH
X-Iguazu-QSIG: v=2; s=1; t=1797324601; q=2yAbDbq89iALoYCMGH; m=naX2nUolTZiKiuLpV1ADwLzxD0ytVIOAyH158j1KRzg=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jpW2d2nvkzyPQ; Tue, 15 Dec 2026 17:50:01 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=en+PrqEiizRQRMMflLHnAHM4AUCBBLWmyaa7XfuPVzO031pFENBkjBZdYksgehZdXth0r+gBHLiinoy7PexQucntYpjGCBdPb/b3UrQMirzX/fF1wpj6RIg0wVGSWq7ePMN9B9YvchqocV0eFWRdL6Qm4bVxFrnso4TmnCQ7kIdf0ct24W+sgGrCMoSh5xc8BTS+M9ROZ0mjrWFg5UAyTB+gOqTQKhVSZPR2B0Q4Q6Ksamy+NGmBhOwFj8CbnUbX7p35lc+YNyojjwWp/e5qZYCllKwWBhchLNOMkSC+MiunjW469dGI/deIvUf5PfidJmU3brRAUR+F1hlfQ4/joQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jQdhzJ4rOapxEe2Vcecs+N/ndfyUgmobgb7sUJM5+FA=;
 b=M+9Mtpjlltd+hK0FA0FY4PcahUERiMeNKRL2X9hhxXoRaQg6gJ8rVSb6/u7TdxoGZVdyp3n+Fte/eGz3dLlkmHJpKpirALRORjkAA5s9vZgA49l04PvrZm/POHhXpv+AHH+8yeQIg91m1LXAA/f7SxfgUkOdsnANDLV6iLiA4bVtK3D775aQsoStBIYy0cHNXpDwG3KFNH/prIvqI+KaiCbLUWBTcbFHlni900Pim9lhkIPKQSksYxnHu0F2UovD+rGI3jtUXN7Ghu+Q77gWEwAQZ0fenyLEMOoJ+XA99vCi35uuNdDPcGk3txJdCWbgdQH/ggur1H1ll20nJb0nAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <pavel@nabladev.com>, <dickson.wu@certik.com>
CC: <cip-dev@lists.cip-project.org>, <uli@fpond.eu>,
        <michael.bommarito@gmail.com>, <linux-usb@vger.kernel.org>
Subject: RE: [PATCH 5.10.y-cip] usb: gadget: f_fs: copy only received bytes on
 short ep0 read
Thread-Topic: [PATCH 5.10.y-cip] usb: gadget: f_fs: copy only received bytes
 on short ep0 read
Thread-Index: AQHdfnEOM5xUJy35l0K+3StMK6q8YbdbXu2AgAKGTsA=
Date: Tue, 15 Dec 2026 08:49:54 +0000
X-TSB-HOP2: ON
Message-ID: <TY5PR01MB13499784129791860EDA09DD22CD5F2@TY5PR01MB134997.jpnprd01.prod.outlook.com>
References: <20261127-cip-ffs-510b-v1-1-740c3a4fb9b3@certik.com>
 <ax7gtahLbrRbbNJY@duo.ucw.cz>
In-Reply-To: <ax7gtahLbrRbbNJY@duo.ucw.cz>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY5PR01MB134997:EE_|TYWPR01MB9292:EE_
x-ms-office365-filtering-correlation-id: 691f91c1-adff-435b-e387-08df5a8863fe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|38070700021|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: PCDy2I8iQVsvt5j8DFnqf1CTeeuVL4qhClTooTc6MOWznrlCSUpxWtY+kXX5xZ3asVngvWqLHe1/vIluRfLBmufpIPVEriG0ySApbNggC1CPMC+M5A/vqzezYd0te9ZtpIgmespxoUX1LWkLP6q/L2MbPyD5fJw7hzLzax/w3IlCGe7LDduL9+6Zwa1UTAMdzqVyq3A1Ysmh6egiEJsqbWkBDEL4e4hXhkXslIjBVFJtuDc6jeHmxGOT4yCtfFET5rivBE6bdNCKBIMjv7ycpluiFBPegyf5NQtbUz0gnxuUl+brlT3vi4C53n6k693zwAA/GisoNClqjqiKMypBLeSl9Br+q3Os8ArZdr0DiR4kMCs16m8jpseSQzpKLqJclheUlZcoueTn0GsoFAUPOwgTv2OLCMkLVZxwB3sXbizSV/tFSv01xTQ/5GBS3djt/ngxPE7Jjvo3mkrNUEklIuDR5+znirS7Z/M5/HrMiXsoJ3UPKCGdEcUAVTwMxE8NvoBTztRdwO5gP/ZVGOCR2Oso4hnSQpdI2IGFSavskMcwt9GGUVe8eFEnWZcbKoVF1GxIAq+jb9IhDQ89pH6uxtlV3BHLVKl+Yp+vawj6foX0HS96QOhIltUnDD7u180yCLJHELAj9BJ+m7Z08599wL9fhMnjl0KSxi/u0ZIJnFhhQgkcpmSxqRt1ZLLMTbIVYeVbMlDKxyqbAVN9vpGEAxJXbDFtTsiuYNXgMdFJZ+c=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5PR01MB134997.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?ckdvMHJaM2NnSU15SkhWc3RPWEhjb1Blb0FVdFhYb2cxYksvOWU5R3dN?=
 =?iso-2022-jp?B?SmQ3SFBFTXBOQnJwN3c4aldqSG5QU2VZak5Udm5wTEV2dnVIdWl5dXQx?=
 =?iso-2022-jp?B?ZVpHSkIyam42Vmg4cGRsT25EZVViTXYrbFl0c00wc09HbTh6MkFYaHFZ?=
 =?iso-2022-jp?B?SXBtM1BkaTk1K29IVFo2U29MY3o2OEJoa1VZZ3A3ZUw1eW4vRGNGRkdO?=
 =?iso-2022-jp?B?Mzd3NFNIa25ORDJTdS9wbm9IUGtidGVtQkFFeHlmRkRnUENGUFJaNEdG?=
 =?iso-2022-jp?B?aWo1MkJoZnRPOFlNbEFsMHp0SlVqRy94RlVHUUNEQXY4TXp4c0FaVHQ3?=
 =?iso-2022-jp?B?ZkRlUEZWcGdZbDU3TEJzemRMRnBrelNJckJiUW1Yb0dHU28va3R3bU9H?=
 =?iso-2022-jp?B?bWdCcnM3eFdETHcyZld3bExhdyt6VlBZak9DR1pLa1AyQ0IwTEtDeGph?=
 =?iso-2022-jp?B?Y25rR1piNWdmR3Bkayt0OGpVUm5tT3NCZ0lYYzNzV3Q0ZUxBQllvdVl0?=
 =?iso-2022-jp?B?UVdVUncycTJXVEVvNlRkd2wyWnNyZ2lzcFpFR3Q3MEZwYUc3VUJPcWlP?=
 =?iso-2022-jp?B?TndJaHZPT0JmRXVCR2JLZTVVV2lOM3phdTNHN3JuQ0xEMTRrbXUxK1Rq?=
 =?iso-2022-jp?B?d3ZQMXhWRTZ4TDJVSEY2cU5qNGlhODFEUVRkR0pMK0dwUmc5Rmhyb0p0?=
 =?iso-2022-jp?B?WkhuN1RoVENJQW81a21Rb1RTRDB6dWUvb2xHWGJsZ1BPbVZNaVJjd0dC?=
 =?iso-2022-jp?B?QkJOcVFGN0xNMzhjU3hORlZCVElvRVFuUVVjRDN5WnBvSU5EaG0wcVdE?=
 =?iso-2022-jp?B?OFh6YmZrU1Bpdm5zbEY3UWc5c0Y2TzNUTFNZNEJ3dlV3V2tkS3E5enhi?=
 =?iso-2022-jp?B?TzVaMDNIcVZFckgyQVJBSFgzb2hvNDF3b216STlVVng2RzFkRmowZ21r?=
 =?iso-2022-jp?B?eGVZMDMxOGVIRnVXYnZPWGdxRlNuQS85K2cyc0R5bWFFUjkyM0hGbzR2?=
 =?iso-2022-jp?B?a1ExdExHekpaanU3ZlRkYlVYcDVzVmM0R0k4YjJWT3RSQ3RXNXdMSk5K?=
 =?iso-2022-jp?B?eHV6Ly9LaHFEL21TTmlXUEVSR3JZZkYrNWI5L3psMU9qVlpOMkxYeDZV?=
 =?iso-2022-jp?B?MWVnRGphT1pNbjZsYmM0RXNtS3lNRk4xb2kxdlhRNzdCeTBOZThyZUk5?=
 =?iso-2022-jp?B?RmVXby9NZnB1NGJXV3QxQkFOSXhrQ1NZTUNrMkN6SlU4YnUrcUVSbEVU?=
 =?iso-2022-jp?B?b3VLVEFHYTVxeGYxUm9wUHNoWS9sUjJWQ3hoTzZRcU1wOUx5VjZJOE9P?=
 =?iso-2022-jp?B?aEpZMHp5SG9kdmx3Ykh3OWtNSkxaQlFkemkxRjM0K3kyMlRVWE95YjhT?=
 =?iso-2022-jp?B?aURWeWpldEVaRzQ4dE0vRnZTdGtldThudEI0NTdTL2s4TkRFU3pVU3dF?=
 =?iso-2022-jp?B?b1hWUXpKL2xHZWhLNlQwZDdvYTU1Nm13N3A1bTlZaGJtUlY2eVNKcUJQ?=
 =?iso-2022-jp?B?MjFMQy9VSFNXTExrVmc4Y2Z3Ym9RSUJEWTVKbXROU3plQXh6eGV3ZGRp?=
 =?iso-2022-jp?B?UEZ2M1YvVkpPYWJnSWNnMjVTVlJ4SHp3Ty95b1ZVOHEwZ01zTFVIVE02?=
 =?iso-2022-jp?B?aHhVQmtMSzBnNmR5NDROWUtlSW1xL0tlVlpJOS9mZzdRMlRGZHdkY1ZB?=
 =?iso-2022-jp?B?RHFpbzZtSmt0QS8xc0ZVdm1iUTlJOWFTaTBXMDkxWGZCaE9Fd3hjVmdV?=
 =?iso-2022-jp?B?Q3NmZE43enhqeWdtVHd1UWNhWDNHaENZUmE1dzVPaEthdFI3Wk43bmt4?=
 =?iso-2022-jp?B?bGtwRkVpVnlNNExGWUZpbFZVeUlyV3hmUXlqSVROaDZCVzFRTDdOWk8r?=
 =?iso-2022-jp?B?NytvdEpMeTBkMUNMSm1QVEFPRWZweVBTZlhmR0JkNWU0RnlPQ3o5T2JY?=
 =?iso-2022-jp?B?WG5EOWxsOWtxeFJVcDMwaGJsbjA0SHg2cUxHZFVuNzVQUmJEYWJqOHow?=
 =?iso-2022-jp?B?cGp4VDhSSGlnMDlnRlpGUytFeEFoR0JzalZuRXlJcC9zSlRzRmMwS2xw?=
 =?iso-2022-jp?B?OG1kVXNXN3U0ZlZtMWMvOTZxWG5Jb0M3QjJFWjhUdzlXeTk4SGI5VmRy?=
 =?iso-2022-jp?B?RjlQMjdQK09YT2dyVUVsN2QxdmcvZU5lSzFadmZGTnMySDAwNElLV1U1?=
 =?iso-2022-jp?B?NWNLSlRmZmhTNHVYZWFTOU9KRCswTC9rL0lnV1VzbCt5WVFRVTdudkUz?=
 =?iso-2022-jp?B?cTV6bW02MXdqNEhuWEdBcTlZNy96T2t2eVY0WHY5S0hqZ1NqaVQ1NGty?=
 =?iso-2022-jp?B?WUg5UFltVkZrU0pDZzNrZ0JOWWViaW1tSXRQQ2FLUkMyYWx1UHVueVJH?=
 =?iso-2022-jp?B?cnJEbXl3T1BUR0tRVVprdXpDclpaZExYSmplR0ZVK0JTdVNFbnpzblJG?=
 =?iso-2022-jp?B?SFA2SzUwc0pxQnZ6d0sybU9LbjZCNzAxRHZWU2VVM29MOEY0MjVLSzBP?=
 =?iso-2022-jp?B?bVoyYTVld3FtY0J3NHcrdU9QS3Bpa2F0d3JRWUpjejkxWGhkNUVWN1Vo?=
 =?iso-2022-jp?B?bmhDRGdiUT0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Yi6JZOLL20ZHZq6NN91Qp55EUROdg6zR7oT+OXKIybYe5nILYL8xobsJAL7IriQt3++H1f+Mgkd5eZv7Sb8qeS9C850NUAudjZx6uU1XZsjEbsH7PHb/RcIOUzisxHIkbS2st2+uBmV1dtONsIVxvF+v1ldYdo4CeM4gZomfaXh44ESYo+bKraBENxR9zXTgrg8m6pGP5A7TjU0nnWZHj2E2tPoOUno4OH6Bu99NgU5dHQhuLY3xnHDmt4tVLGSQ0PydseBVHUxAWjz0sTCeGSuKuAmYrCy0ws92dd7llcl8blxTJbS6BSl0e5/So5hS/oF8j4ygLKBWM43jgP0mTg==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY5PR01MB134997.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 691f91c1-adff-435b-e387-08df5a8863fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:49:54.9016
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AxckOR7YemwmMyPtAPzZe1ldhp2fUjqTyYsDnKHsBmcMiWCCzl7VVdToCtylZewZPhDwcD7JNUFINUq0rtxlVqoHUtqJBItI/7eioimSOmBFeM+/5h1bNH+tTyMamJr3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB9292
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 08:50:18 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25399

Hi all,

> -----Original Message-----
> From: Pavel Machek <pavel@nabladev.com>
> Sent: Monday, December 14, 2026 3:15 AM
> To: dickson.wu@certik.com
> Cc: cip-dev@lists.cip-project.org; Pavel Machek <pavel@nabladev.com>;
> iwamatsu nobuhiro(=1B$B4d>>=1B(B =1B$B?.MN=1B(B =1B$B""#D#I#T#C!{#C#P#T=
=1B(B)
> <nobuhiro.iwamatsu.x90@mail.toshiba>; Ulrich Hecht <uli@fpond.eu>;
> Michael Bommarito <michael.bommarito@gmail.com>;
> linux-usb@vger.kernel.org
> Subject: Re: [PATCH 5.10.y-cip] usb: gadget: f_fs: copy only received byt=
es on
> short ep0 read
>=20
> Hi!
>=20
> > From: Michael Bommarito <michael.bommarito@gmail.com>
> >
> > commit 4e036c10e7f4df5d951c69cc3697bc8e209c6d02 upstream.
> >
> > ffs_ep0_read() allocates its control-OUT data buffer with
> > kmalloc() (not kzalloc) at the Length value from the Setup packet,
> > then copies that full len to userspace regardless of how many bytes
> > were actually received:
> >
> >     data =3D kmalloc(len, GFP_KERNEL);
> >     ...
> >     ret =3D __ffs_ep0_queue_wait(ffs, data, len);
> >     if ((ret > 0) && (copy_to_user(buf, data, len)))
> >             ret =3D -EFAULT;
> >
> > __ffs_ep0_queue_wait() returns req->actual, which on a short control
> > OUT transfer is strictly less than len.  The
> > copy_to_user() call still copies len bytes, so on a short OUT the last
> > (len - ret) bytes of the kmalloc() buffer -- uninitialised slab
> > residue -- are delivered to the FunctionFS daemon.
>=20
> This looks okay to me.
>=20
> Reviewed-by: Pavel Machek <pavel@nabladev.com>
>=20
> I can apply it if it passes testing and there are no other comments.

Looks good to me too
I applied an pushed to 5.10.y-st-rc branch with Pavel's Reviewed-by tag.

Best regards,
  Nobuhiro

