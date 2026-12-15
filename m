Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.96182.1797324202647478243
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 00:43:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=u2m3J+Dz;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=nobuhiro.iwamatsu.x90@mail.toshiba;
	s=key2.smx;t=1797324189;x=1798533789;bh=XqDnKdZfeX/pbwybQvUrJX8+CCYc+6P8X7AGY
	mhuSN4=;b=u2m3J+Dz6okELaEpssUrH2c8UrhhXFWy5gaaKaDWmANSbiTdLIMVGYIqScEAhUZMPv7
	lBWVR37TakoyTlm2svnfQRsUvw8dfxWSlMztoMNg4jDtdALLgorrHj8qsE11VzyqdiXFtX8++fM13
	9YOj/e2h8+Dy447RfvxZ93CFq8IrtclTjE3zNjq8IddoF1piGWttQvUv3ZXwMVwLf6T+fvHQr2WCm
	vLG9ZY64+ZKla8fKE01vwg2T9ayA73cZlRMkOniiJHK0K78Sdf7ZeNCgkJfbhejI2XkZqOSHJmrOa
	dDKK7tGGHXgw4wiG7cx5li82OcRChq5DJ2kQ3uyIrThw==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6BF8h8wR413446; Tue, 15 Dec 2026 17:43:08 +0900
X-Iguazu-Qid: 2yAbd8Qg7rOCp83QIv
X-Iguazu-QSIG: v=2; s=1; t=1797324187; q=2yAbd8Qg7rOCp83QIv; m=HQvXtRTwtTWwdKgWljqPJr3aMRbn28rQvhUBme5ovME=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jpVtf3LJnz1xnk; Tue, 15 Dec 2026 17:43:06 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jG6QlzJ2gmugaNi5StPd/XMvUzPQgELTBjACczv2M05dPw+TXXMtoHDT65V7JVkbg4kKReho+AX0z/IVuk8ROA4l9vhlw247S43622JptVreKOSzpN0IHfRRqN4CrxZbChcAFIDX5qZY63wTxyfbj74UHtmO02Q6RibqjvQvH6Dnt9/7TNuCRqEqlgYZyvUKo0a72pYeToNaBvuVzOXOmZcWOdSH+1bRU8OWDnuUBq1nW0ZPL1O8qEdxQlPxqeCTr0OGVtY3lZ6KQW3EyebU6WusF33WSaD6F4x7ZK/jQoqt1qmH7Jemm4KJMMfEDYKRjPHg+x2vBSXzcVdgUL4tmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XZMjVQUxo/INLD9vQ/IJwihHiWxehFLDWHxPYdblek0=;
 b=ZiMRx+zrYkvUe66koubDrINYwBA0wTKKhYbfVdclG0vHQUSAHjSiY50OEYSwfECKtR4h6c/T67PoUS1QGnrwyrptLgTSOYT03g6ZIGG54l9AamYG9spvgGqYMChyGeE3nBsYsHf/heG0mdMXnk7/SkN2gS0DVrr1rMEl9i3n9IbBS40Pd4HS+C36Z/TQdqWMPN7kzyWwdf/aRUzzcXdgK2HMRI53aHw5kHPnkoloaO+Wzy3cxZVeQwBreIIhAEsRAm77RiMvTXSqffJw2EhyoP2uGR57poopKpgCSZwX/fzQRJefk7Wta0aMWKxa29XmocrPsHpyh+YLmrIuNtrLPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <pavel@nabladev.com>, <dickson.wu@certik.com>
CC: <cip-dev@lists.cip-project.org>, <uli@fpond.eu>, <pointerliu@126.com>,
        <netdev@vger.kernel.org>
Subject: RE: [PATCH 5.10.y-cip] net: skbuff: propagate shared-frag marker in
 skb_zerocopy()
Thread-Topic: [PATCH 5.10.y-cip] net: skbuff: propagate shared-frag marker in
 skb_zerocopy()
Thread-Index: AQHdfnDQgHnRaVBBc06HBqZ/rvYUPrdbXlqAgAJ8anA=
Date: Tue, 15 Dec 2026 08:43:03 +0000
X-TSB-HOP2: ON
Message-ID: <TY5PR01MB13499712B46D680EFD4F63E592CD5F2@TY5PR01MB134997.jpnprd01.prod.outlook.com>
References: <20261127-cip-nfq-510-v1-1-100519287635@certik.com>
 <ax7gObYH063kZ-Oe@duo.ucw.cz>
In-Reply-To: <ax7gObYH063kZ-Oe@duo.ucw.cz>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY5PR01MB134997:EE_|TY7PR01MB534583:EE_
x-ms-office365-filtering-correlation-id: ef5445b8-5fec-495c-6ba8-08df5a876ee3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|261026121527099003|10067099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: cfzIwpt7bVMaw1NhmxiMV86MnpJAV2oX83Fjg7tTwQ+nxbPoFY9FMv2NmPr+oHdGOlKUFY6m3EiJyqZo9B+emNPyft06PMS2PPXWZMHAXOn4Q4guA0pKFf7STEvAtaBMMiJ1FX0Oi/stJGtCLE0kzEpRnjG/QFHYmo6iuWPKS6OW8AXDmobM6ASIB0MpnaES3U/iGfeJ7UwhIPAYYaIieR/rsZxPBp6qe6H9eDSZ65DwOaKAvb6RjJNl9LdtX+lK/W+0kQfkF4SodWO2OuQ584008P5dJ7B5U68VUmALlEunQKYh+Ij/w7V7zDcxHPyjRKh2nFnu1s9oYPQGv5a9hy/jE/QD2hB27shwfnIclH5wKsl54wPPd8asFQEUzRcGpPhGTqWNw9Uq1HcA7OYA5L2jEStSDYxjcUwTWTRpsabwVRcg1IoG/ASziC12ckcA+5dfS2iIX2hYsuXvKbNZ9Bv2mx73sHxp85iL5AoP9y8s+7WvcjpXOs2tG9w+GQVz1A419O4RqHmxOhfZORe2pVIk5gydkzJWgPLZ7rpKFHhjY2tWJbSOsP8nIaYWTssJDKFaYZ2/7htlEx1J++h7qRswYQQVpWhiQ6fwy3BmSV/JAS3VMshldP3BzY6vurtaTu7izvLwesKUVzFCCjX3djabGD8Wj9I531xvz9paVjmlK04KWzNOPBQ9I3+9ZuHfmVVt9dqlOx0hb3iJx+u6BA==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5PR01MB134997.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(261026121527099003)(10067099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?WVlEZXltMkVJRFBhR21xaFBqTFE5TXlOa3I0R0F4QnEwVWZGUlkxVW1h?=
 =?iso-2022-jp?B?ZTE0eHd0OEVqVGZpVG4xd3NTdkRnM3RzclN3L2dmOTQzczllUTd5UnVo?=
 =?iso-2022-jp?B?by9xQVM4U05hVDNLRjk5UTRKa3pISVJYcUh6bjV3UGpxUGdYTlg3ckdt?=
 =?iso-2022-jp?B?M0ZoY0FTeE1MRzViR0VCS1JDUkEvU09GMjNwc0hTMzNIT3FldTFhUkln?=
 =?iso-2022-jp?B?cm5oR1I2OTVHTHR3VllzNDBLaE5xdXZ3UFgvZTRQYit3aTBCWlI3Um4x?=
 =?iso-2022-jp?B?Nm50WFQrQm4vbU94MW9YSXllVlhhdzlGbG1JQzFKS1Y2V1Q0UlA2ZXZs?=
 =?iso-2022-jp?B?em04S1hrS3pkTjFTK2M5alUrU0RXYS84MDhFS2dQdUEwYkdQMEs2dlJ3?=
 =?iso-2022-jp?B?QjJ6ZlVKQjVNNVBxenBEREFIcWkzOFFZUjJHZXlUZGhEbEU4ZmI1WnVT?=
 =?iso-2022-jp?B?am93elJGL09rNDZsV1lrbm01akJkN0RmT0R4OFRIdmlFN05MVmtDeWdw?=
 =?iso-2022-jp?B?T2pZd3RpR2hYSHM2c3BhNFp4bzNBTUt1MVkzYTRZNjh2M212Wlc3Vnpq?=
 =?iso-2022-jp?B?WE5qMlB0RER4bGpOd1pRTFhUcXpDV0tJYjVvSmYzbkc5VHN0ZlE2U1Vm?=
 =?iso-2022-jp?B?MWtRb0dMRkdCaW9Ya1p2M0pBeW1EeHFiVEFRTkdZL0JubUh5MUNVZmNQ?=
 =?iso-2022-jp?B?cVk0NjUzM0lGVVNoRkUvZzkwcHFaRVpldzdxdVZQdFNUUkNiREpOWGhE?=
 =?iso-2022-jp?B?c2VoR0tkaWQ4aTlsVElwSEE5aDA1OVRwZzNIU0Z6eWJXTXcvc3dwZEJt?=
 =?iso-2022-jp?B?KzBDSU96ejhya1J5MTdxQjh2WWw5cHBRUkZqRE55ekxVcHF5WndSRi9r?=
 =?iso-2022-jp?B?U09OdkZrL3RpdkNUNFM3QjRoaUVvbjJSOFFPRE1MTDFUTTM2ekx1dVpQ?=
 =?iso-2022-jp?B?ZStmcERXRGRtc1M0RWRxT1hwaTMwYzMxenYySVhKQ0pmbDFtNm5uMDhh?=
 =?iso-2022-jp?B?YkdZUWg0dy9ENWJHUUQ5MnduODVBa1JoOEQ4QTI1OGNlUzQ4ekxPVnE0?=
 =?iso-2022-jp?B?Rmk5TmJWREpPUnRpR2VKU0pVQjEwejR2eStvTERNSzFSNy9vcks3VjlI?=
 =?iso-2022-jp?B?RjBUcHFNeGJsKzEzQm5XNFdQaU5IZEZlQitwTFpxMkJFQ2EvbzRnOE11?=
 =?iso-2022-jp?B?NDhTbE8rWEZyYTlyMEVNRDNuS3FKVHhRblZJUitwcWV6YnZ5S3pCQ3FP?=
 =?iso-2022-jp?B?MGVody81S0svaDlwUU1tWkhLaTIxOHBCNEFQR05GRjVoNFJHcFEyZmw2?=
 =?iso-2022-jp?B?TGl2cmhuNXM1d0EzL3VJNXkrMHhNbS9mU3pNanQ3SUxRcmRTSmFaSHlN?=
 =?iso-2022-jp?B?ZTY0R0xFcG1Mbk1VWktNN2U1NjdrYzQ1NFJCeTF3WWxwdU1jTVNyNUJw?=
 =?iso-2022-jp?B?Q1plUlZ5SGM3L1hmcXJnQXlwZnFIS2VHOFJQUWhuUlhMQlpkZUswZjVY?=
 =?iso-2022-jp?B?QUNmejZrL3RTRUN6dnF3OWFMcXRHYjdDVFFFeUtONnhNWkM1aUR3NFlq?=
 =?iso-2022-jp?B?aXRncWwvYXhEWDc3WFNURENoeUd3N1Y3MkV0d2xDZC8wN09rMnZiVy9I?=
 =?iso-2022-jp?B?Vy9VNytaSjlOSHVnQzV1VFpyK0s2Ni9wTjJJK2IwWk9sZHZaTUdKY0xj?=
 =?iso-2022-jp?B?QWlaZWR4NkpCampuVzVGT05lbklKdDhWWGdTQlY3WFVYV1lZVzQ1TDlH?=
 =?iso-2022-jp?B?dzlBNUMvaEZkeXFrVnFrTlpnS2FpTkQ1eWptVEV0TjM5RXhCa3FFYWJ0?=
 =?iso-2022-jp?B?S21zVW14MGpGelAxLzErTXIyNitRakhYTzlHcThlNUpUYWpxRVJ3S0FK?=
 =?iso-2022-jp?B?RzRBd0lUNkFYTmdXckQ5UDYzWHFTUXpaNEtsNVZ2NjVwZU8rNUpTQVVS?=
 =?iso-2022-jp?B?dVdOamNTKzliall5UDFObEszSVB3aUdTS2RuOFJTNGFCc2VyWk9zNDZr?=
 =?iso-2022-jp?B?WEdVNVVVdktxVEx1ZW5YT2FGSHNNTDBtNE5jYlY0VlVMYlQ4QXhWNSto?=
 =?iso-2022-jp?B?TjVIVE1waXVJYnRoY1hJeVh6MXEzcjBqVVhQaHhEeWgzd2VnWGExamVu?=
 =?iso-2022-jp?B?Z1BkZkpGdUMwMlNIMTZlSDQrbXBYTW0raUtJRVRzYzR2Ymo0Wk8zbkU0?=
 =?iso-2022-jp?B?MFd1YStZc1JWYUthWXg5N244ODhZMG96NU9iMjhKMHpOUldZZ3QzR3J6?=
 =?iso-2022-jp?B?cXdnWlBwUVNkS0IzTzkwVW1SYkJjSTdCeUNPeUxqUEVTeDk5TXN6dzhM?=
 =?iso-2022-jp?B?SGpJNk1idFVKVG9MR2lEeTM2WkZDbFhQSTR2RUZFMjExT1ZqSkt6amV4?=
 =?iso-2022-jp?B?ZHZSS2FpRXIwMUpSMkgydmJWQmw1dDMvOFZyU0NtV3BMTEhPYXRtQXhV?=
 =?iso-2022-jp?B?b0pPSmlhZ0dFZlF5dHhLa2hHSVVuajFDSXFUM0xNalpCR1cybXVUN0JM?=
 =?iso-2022-jp?B?ZlBEMzFhaENiOWFaZlJJS3dZd29Uc0FubXY4UTlaaHlxc2Y2U1Y5MC94?=
 =?iso-2022-jp?B?K0dWbHg4Yz0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: N6dKBxRU9/9I0nO35nW3j5WJmwE8DeUFwfEIXccX8wEMzVNeWyjoDHKunzKbsAFi84OLdg/vsEwpO6wcuzpryLsBFH7mi0s4KIG0yRVvu5CQ5a6wY1muk9DyPwUpurymlDweC3PSO2y8fs2nFxq3dzdTSwbEzyZEtugKrwUqXw0jOd13f+jxIMA//vKRbc4VMQMEs85hM8ZIq1MXkADQiyCjPJZuiu49cv1GRKwg4uR+bcGtfSVgfrmyF20dLAyv6bIFpJT2HaeqoJuGU34D1pCVGc6o3eM3tGSm++joOckZ8XANR7VrGX0XPxtIK4HPajdmh0VE6/UA7C0tzibvNw==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY5PR01MB134997.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef5445b8-5fec-495c-6ba8-08df5a876ee3
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:43:03.6869
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: i1ZAfAFhL4JQIuVV3XRt5jnFdXLmUQYCr+FNGeCkFaE2ocYWP66G4JguQhzEMSmgBH9dg1E/nbzLBvf9zl87P+GYZoO/jLI8TTudhP+v+51MVL51w9Hc8fl28zpZCLEB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB534583
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 08:43:38 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25398

Hi all,

> -----Original Message-----
> From: Pavel Machek <pavel@nabladev.com>
> Sent: Monday, December 14, 2026 3:13 AM
> To: dickson.wu@certik.com
> Cc: cip-dev@lists.cip-project.org; Pavel Machek <pavel@nabladev.com>;
> iwamatsu nobuhiro(=1B$B4d>>=1B(B =1B$B?.MN=1B(B =1B$B""#D#I#T#C!{#C#P#T=
=1B(B)
> <nobuhiro.iwamatsu.x90@mail.toshiba>; Ulrich Hecht <uli@fpond.eu>;
> Zizhen Liu <pointerliu@126.com>; netdev@vger.kernel.org
> Subject: Re: [PATCH 5.10.y-cip] net: skbuff: propagate shared-frag marker=
 in
> skb_zerocopy()
>=20
> Hi!
>=20
> > skb_zerocopy() moves frag descriptors from @from into @to and takes a
> > reference on each frag, but it does not copy skb_shinfo(from)->flags
> > into skb_shinfo(to)->flags.  A destination skb holding the same
> > page-cache backed frags as the source therefore reports
> > skb_has_shared_frag() as false.
> >
> > That breaks the invariant relied on by later in-place writers.  ESP
> > input checks skb_has_shared_frag() before deciding whether an uncloned
> > nonlinear skb can skip skb_cow_data(); with the marker lost, an skb
> > that
> > skb_zerocopy() built for nfnetlink_queue or for an openvswitch upcall
> > is decrypted in place, letting an unprivileged user write into the
> > page cache of a root-owned read-only file.
> >
> > Propagate SKBFL_SHARED_FRAG when frag descriptors are copied, as
> done
> > for the other frag-transfer helpers.
>=20
> This looks okay to me.
>=20
> Reviewed-by: Pavel Machek <pavel@nabladev.com>
>=20
> I can apply it if it passes testing and there are no other comments.
>=20
Looks good to me too.

I think this should be merged into the -st branch, not the -cip branch, so =
I have pushed it to 5.10.y-st-rc.

Best regards,
  Nobuhiro

