Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10146.1796288966648192094
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 01:09:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=s/sm2hXf;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	i=nobuhiro.iwamatsu.x90@mail.toshiba;s=key2.smx;t=1796288956;x=1797498556;bh=
	zvavji1o/bu6RF6gAyYNiQ2VWnfxaNria3pjQMMd5JM=;b=s/sm2hXfHq9ihDqadicNsyBK4ujM+d
	+4Uj5qnkEGvGUTLDcWDblcg80E5n9NK6EOtIPjFfClahXAd7C6forWsWC/LKf8rTypPosFP6LkFIn
	q3oFkyKCsvA09Mvxnnq496hk1jsOgJH6FU9zEHKNJnJTJn/2wQzQqNrmDlcrIG4vELW+9qKu8PDU/
	a9bWbZQNw/TA8vQq287Re4dYOYVJB52YhstVng4UqyhSul0xSdj7x/votEx9OUbpcpzJT+uxYOLhh
	nmGRhkravYxN+Fy1RgtrNUfEgZCoXX5QoKTl2JiqSO8gPbLvWXDySu3mKUZMxccdnqVq4wkmKQaSh
	9x/w==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6B399Gfa3745311; Thu, 3 Dec 2026 18:09:16 +0900
X-Iguazu-Qid: 2yAbd8Qg7X1dRB4xZo
X-Iguazu-QSIG: v=2; s=1; t=1796288955; q=2yAbd8Qg7X1dRB4xZo; m=TJbLA7WiocXqaQU3aswXFLkN+dJ7V1D4qV4Oxkiduag=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jg82M0fJTz1xnh; Thu,  3 Dec 2026 18:09:14 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZRu2LCLjEnuH4IV+TUtpDKTzZmbler+NmQBQ4hcDY0GeUiqBjDY6mTOS/OPr2rw9ju8FUOQ6WplN6P2GIg9SoHOrNdEmLg/2vgyZWBH/f/Glia16fZQvxw/cjjZJNy2nxgQawnpT++H7hJsa5QwRq3mSLwjE8hqc7dGzbr3na1dqhXGp1dQsJo7iV3kaM3DfBHpQCc98Il99wU243SE+fiablEZj//N+ryuseCdJJh1fMVVDIDSBEkxo+VWmRN3lHNqqw0wirYe2cX0lTTLoemNGs5oSS6xCCfncbEASBju7JAfYTJTB9tHflKje1zPne7DU8s3pK643WaVVvI2f5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zCKKYwu+xcGKaCkpCo6A8ffFHWy4k1tgp+4mwGD03dc=;
 b=elGTXFWmvAOnEa6q3T6hOg9jf/xNL1xBnwvEfxh+lzl6eBP5WNTnsipWqO/Ver9EJCavOeoiUO7FAXMGltzsCGM3/iCtv90GgQ4l3rBoVwD6LZuHwZ2Bn0L7vczt/Fz5xvRunu4PLX9vQCWnyh+YkYCORX8VPwbsZIDax22+bGQWOrJExBI7PENUcpZqzrDjsRbwsIDeXN5Y85XkT9VzZq3tEl7vW5xOGQEVnt4YmZ1omjTWGBuJDa3h4Bm8f6z8+qtvOE581d5L/XNcXBo+IH2dljRSX56bmQ7bBY+Veor0l95wlVAc/S3oyZ6QPL8TkQMN1llkl8oOXNIFlY68uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <cip-dev@lists.cip-project.org>
CC: <jan.kiszka@siemens.com>, <masami.ichikawa@miraclelinux.com>,
        <uli@fpond.eu>, <chris.paterson2@renesas.com>, <pavel@nabladev.com>
Subject: [ANNOUNCE] Release v6.1.193-cip63
Thread-Topic: [ANNOUNCE] Release v6.1.193-cip63
Thread-Index: Ad2DBSpIWZzUP6NwRUCFZeFcYJN5VQ==
Date: Thu, 3 Dec 2026 09:09:07 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB148185E7EAD62CE3001390E7DCD4B2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|OS7PR01MB11443:EE_
x-ms-office365-filtering-correlation-id: b4052b61-98ef-4463-4a06-08df511d1645
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|4022899009|38070700021|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261102124527099003|261021135927099003|261021130227099003|261026135527099003|261022105027099003|261022075727099003|261022113327099003|261102130727099003|261022115727099003|261028144727099003|261102124227099003|261026130827099003|261021133027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261013131602099003|261009223027099003|29003799003|17096099006|261009223327099003|261009221727099003|8076099006|25016099003|261009221227099003|261009220027099003|18002099003|18096099006|5023799004|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: PRg24pcPqPtg1jrMz1i3JDKS7t4Tg1Ov+TQxfuCzCLiQtUB507wA++rc4Laj+KpFd8kBZJ1CUCMp+xcIQiFMQCKiSbVS1aTGk8cSWExy2xuHgeHSrU2459iF8NMJ+xlptFuE9nT3IuTkOt0KLteopEgrmLFk0HJhoZ6qXBsu8z4Wim+bF1ntD14+AzpIC4+74w9I3vMHcj4dNvotzpCVAeLyjdt58OewWVrys0ikRh/v5qgqI8lxESAVfsgO4D6ARJrnr4B8uG6IP4QMqZjaDskwJ+rjBKnkLfP1VtMlEaEc3V2cS2vEhRS4R7d1mV7ruJkMP7i6Q12ehf6D30S/eY1t9rDrq1G/6G6y9alpflwoIEEnmNfmWi8/ecPXz8NuYl7jvs96GmPmIMzqdFaRQ6K7sW99NR2s1puahP5tJGBaWqsddOlO64pgxXg7jmZxcg1HQzAE4Kg6HVG/zH3ogiv47RybEK0dfWv5/SvYHfwWYXCr0zHLM5rMt25IkLBdZfgS6UG7oDWEM+cinT94QOfH4QcB3YOjgs2qTp4AUTGpIYhNuslHPab5JJdSfxHI3b7uMZz9ixAR23aGeaHr34XA3IhKBn7BMwzpuJqWmmCtVnKImOu38yZw9W2ZqkbBtXprJED/jidhtuBCV2ndpXFn0EgwCFf4RPzA2FdIGEQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4022899009)(38070700021)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261102124527099003)(261021135927099003)(261021130227099003)(261026135527099003)(261022105027099003)(261022075727099003)(261022113327099003)(261102130727099003)(261022115727099003)(261028144727099003)(261102124227099003)(261026130827099003)(261021133027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261013131602099003)(261009223027099003)(29003799003)(17096099006)(261009223327099003)(261009221727099003)(8076099006)(25016099003)(261009221227099003)(261009220027099003)(18002099003)(18096099006)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?ODgvRVBiNlZRTE1BUHVNY25lbnBPRDhiaVAvZHJPRmpyNmZETjN5Tm5J?=
 =?iso-2022-jp?B?cXNiQ2tSOTdqa282QkljYUhGMCswazJORlpSOGdySG03ell6c1VwSDNE?=
 =?iso-2022-jp?B?YXVtamplRXVxNkRibk40UHNzdit5OXlqdnFaeUFwclFyR3FKWTVkVSts?=
 =?iso-2022-jp?B?WXh1RFhvbEhXQXEza3hmMkRWaVlZYWhPVHpBQ0VmaHc3QjZuQjl0bXIv?=
 =?iso-2022-jp?B?enZQQ3lHa0dpaVZ0VWlKamR1VUJBaFZNaUhsWjMzMFF3QXlzc29kczJD?=
 =?iso-2022-jp?B?UlZvazBIcTJOVTlac1duLzdDdTl4ZDZNbnBmMWFZLzIvQk53blBIbVVt?=
 =?iso-2022-jp?B?YVM3UTRDRHlYdXZlcWI3d25kd3hQT3k1OFduL3ZmTmw3eW1vSGt4cDZr?=
 =?iso-2022-jp?B?NHpiSzJHQmxLNWdhcm9RNnNZaUtKZm5BRUlpT1FuUGtSVnBqTzd6UU8z?=
 =?iso-2022-jp?B?dEMrVzNCejZUbmZjVEJaTEZ1YWtucUk5aE5jSHY1Zk50NThtb0d5aExv?=
 =?iso-2022-jp?B?ZzVCclBGVGpOZ3dWd2hNQ2RJd0llSDk0ZmZodjdacUl1bWhDaUx3SnZT?=
 =?iso-2022-jp?B?WVRPbm5UUHV2eFlybDY4VWJscEZjZ0tZQ1Q2SXNkZEM2bUhOSFVmaHJC?=
 =?iso-2022-jp?B?ckJNT0E2M2tBcWlRdFFuYzFoZjFON2FZdERYNTVOMkVmK0o1MXpMQklq?=
 =?iso-2022-jp?B?cUJQZFBSUk52S1FmaG9UbktPMWZ2bW93aDBLaGVGNnQ1NjV6d3gxUmZE?=
 =?iso-2022-jp?B?dDAyVFNycmV6ZTN4MXBndVRpWVJTSkdUeXg4MUl3YXNjN1RLa1NNb1NM?=
 =?iso-2022-jp?B?Rjl5ZEZPN1hTWmM1N0JTZUFqTXBqbjZlUk5EcEJJOUxlN2pBS2h2OEVG?=
 =?iso-2022-jp?B?MnJOMU02R3pVYmQ5Ni8yMWRkNXRnWFpTSVg0Nnc0QklrMnhrUUtYbVZN?=
 =?iso-2022-jp?B?dkIyYXJnekNPckoyK0tPdXhzVWNWUnloaFIxb2E5SmFKMW0yT3BONFl3?=
 =?iso-2022-jp?B?akRMazRNcmhIUnpNTXUrTUI2QVBOdjkvSENXNTRjS1NaV3VUdThsUDA2?=
 =?iso-2022-jp?B?U3VFcWhrVG40d1ZlYlpQSHdQakc1djV2K3QxVzhWdUZlZTdhdkVQb084?=
 =?iso-2022-jp?B?cFFQaUsvQnVsemdkdU9vTlBxbUFDN0svaWV5aVBpV2NYUGtjYmxhdkNX?=
 =?iso-2022-jp?B?ajZJT2hGamtteUlnaUZWalZHN21paWRxUTV6NTNPa3lMU2JlTnVzMVNS?=
 =?iso-2022-jp?B?M3ExMlB2SHBrK3hPOTJGclp1L0hBK2JFZzZwM0VHOHZKNGw3ZDJHMStv?=
 =?iso-2022-jp?B?aDBYYlFjamcxd1N0eVEweGFaN0hJcU5IMEZDL3dBWUxTdnhPSGpMTllW?=
 =?iso-2022-jp?B?NGN6ZXJRRnRKaVJOZE1MTFAwQWx5bmxwS3htaFJaRHhVL3ZVZFBIQ0lu?=
 =?iso-2022-jp?B?TnpkQ3JVYXpxYXlCRllvYTZiR2oxSDJoOGh1a2dRSmdmbzZ1YVpleEV3?=
 =?iso-2022-jp?B?T2xFQTljNVFnZitTNTlyS0JscS9mKzZGVGo4Q25qNjJaWXJWdWRuYks3?=
 =?iso-2022-jp?B?NFozVVVZVXhycjFjZEhKSEdOMWZvaWtTWjFZdHgyRlRyM0hsOGZmVVF3?=
 =?iso-2022-jp?B?MnRBKzcycllhUUhTT21Uc1hRMjZVN1NLbXUzb1pCSklJVEhDNWVPTE96?=
 =?iso-2022-jp?B?QU9YOW54aVliaktiRU0ramtpeVBTYlNwR2crU2RqVnpRajhUSlQ4UTUy?=
 =?iso-2022-jp?B?WG9sTmlyeFBQZzVSdzNhTEJXbnZvSDFNYk9CRE11VEpXRDNKUHFRY1hk?=
 =?iso-2022-jp?B?WHkvaHIwSUNtN3hHWU9Ca1p6dVc5QlVOY0QwUkp5Y1FOTVJwQ1N1ZGYx?=
 =?iso-2022-jp?B?Rkd6MmY0VnZ3dmlNNThxZkliSlp6WE5iZWZ2SEVZOTN5bUVlbTZyWDdY?=
 =?iso-2022-jp?B?cXM3OS9yN0szNnhoK29qdlFuU2xFYlRWWmxLZi9iMzFRdFZyL0xGTXU0?=
 =?iso-2022-jp?B?bjZYeWYxSmdBVUR0cm5IMHIrNUNRNzdtUTBNaTZZRFdjaXZhUzI2bkJ5?=
 =?iso-2022-jp?B?KzZFb0tHNjhUcW1IY0ZjQXE2eURJZDVwR1hSclh4eElFb2syNzF2dmpD?=
 =?iso-2022-jp?B?MmJ1YUZ5Y2FkbEU5WDNSRVpxd0JUWVovVjRreUlybVlJOENUV2JVd2tH?=
 =?iso-2022-jp?B?SzRDSVJPMHY3TVB3Vy9aTS95UndwNzl2ZjUwVnBQSHJvTXYzVklJSldP?=
 =?iso-2022-jp?B?NkQvNEZhL0ZXQjBQVTNJa2RTeC81dnhHNkdpT1Q5TmpMQXNsdnQwcUpF?=
 =?iso-2022-jp?B?K1RJaTQ2clpsV1BnNHFBVnQ1V3phQWFTTGZDMGxXa2lPQVhPUEZYaFZm?=
 =?iso-2022-jp?B?T0hST1gwakRIWVBVc3lHNzlOakF6a00rd1p6NGcrL3pwR3FNSEVDOFc5?=
 =?iso-2022-jp?B?T1FFVTc5UXJJK0I1Q2dFV3lIbkNqb2xEQTU5Vi8rQzFTMWFTOFNMVCsz?=
 =?iso-2022-jp?B?elBLeUxNZTZmeXRwZ0FsRlRUQmxob0NuRklPcEoyUDltR2pCbUdxY2pP?=
 =?iso-2022-jp?B?YWh5UHNxST0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gHVy6QxsqfdOgxVxXUrclujOMnU4wtrM/fBYnh3hRNR872V+aKqwmrbBPUKsqdhnC9bmk+HRTsLt83nomfpafuMeKScZ2DIzajCxsGtwIAUURxeJ83pOJk3MIKcVXs7t6wBJRYxJx80wqh9tusGfMZ6LrvH9yXkRA+gW8fMoaPX1CNvPD4Z3tRZrTgVaVxd+NqEQsdiVeHEQSC13Rx/hh/XMScKiF2VDL4XEbVtHzbpWJScIroUIqUqkeeyG5C4AiQhtK3hz3iebGRbpimsoV3i3qNq6SmCkF4TvRQ8zvC8V8uABIi76uadMhe6LHqPJO9tg8vSP5U83h4IsZqmf0w==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4052b61-98ef-4463-4a06-08df511d1645
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 09:09:07.8531
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FOr3JTUZVOV38H/lcCv/FJXh74zkOf5Zm/3p2U4Ww+vK388P09PBw57T3LGu+sLEJr6lpKsdD5psexRcsBBuVLtxvXEu78AUiUyizAdHepxrOD7CLNSDFuTRvPCqo7RU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11443
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 09:09:29 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25292

Hi all,

CIP kernel team has released Linux kernel v6.1.193-cip63.
The linux-6.1.y-cip tree has been updated base version from v6.1.190 to v6.=
1.193.
And this update has been added PCIe and I3C support along with power manage=
ment
(suspend/resume) enhancements and driver refactoring for DMA, audio, and SP=
I across
Renesas RZ series SoCs (RZ/G2L, RZ/G3S, and RZ/V2H).

Information about this release is as follows:

  v6.1.193-cip63:
    repository:
      https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git
    branch:
      linux-6.1.y-cip
    commit hash:
      4475c3488304042ce071a1ba36402f8ec4c4dcb6
    fixed CVEs:
      CVE-2023-52452: bpf: Fix accesses to uninit stack slots
      CVE-2023-52490: mm: migrate: fix getting incorrect page mapping durin=
g page migration
      CVE-2023-52496: [REJECTED]: mtd: maps: vmu-flash: Fix the (mtd core) =
switch to ref counters
      CVE-2023-52586: drm/msm/dpu: Add mutex lock in control vblank irq
      CVE-2023-52590: ocfs2: Avoid touching renamed directory if parent doe=
s not change
      CVE-2023-52591: reiserfs: Avoid touching renamed directory if parent =
does not change
      CVE-2023-52653: SUNRPC: fix a memleak in gss_import_v2_context
      CVE-2023-52671: drm/amd/display: Fix hang/underflow when transitionin=
g to ODM4:1
      CVE-2023-52751: smb: client: fix use-after-free in smb2_query_info_co=
mpound()
      CVE-2023-52761: riscv: VMAP_STACK overflow detection thread-safe
      CVE-2023-52770: f2fs: split initial and dynamic conditions for extent=
_cache
      CVE-2023-52771: cxl/port: Fix delete_endpoint() vs parent unregistrat=
ion race
      CVE-2023-52888: media: mediatek: vcodec: Only free buffer VA that is =
not NULL
      CVE-2023-53149: ext4: avoid deadlock in fs reclaim with page writebac=
k
      CVE-2023-53261: coresight: Fix memory leak in acpi_buffer->pointer
      CVE-2023-53394: net/mlx5e: xsk: Fix crash on regular rq reactivation
      CVE-2023-53523: can: gs_usb: fix time stamp counter initialization
      CVE-2023-53750: pinctrl: freescale: Fix a memory out of bounds when n=
um_configs is 1
      CVE-2023-53781: smc: Fix use-after-free in tcp_write_timer_handler().
      CVE-2023-53823: block/rq_qos: protect rq_qos apis with a new lock
      CVE-2024-14040: net: nexthop: Increase weight to u16
      CVE-2024-26661: drm/amd/display: Add NULL test for 'timing generator'=
 in 'dcn21_set_pipe()'
      CVE-2024-26662: drm/amd/display: Fix 'panel_cntl' could be null in 'd=
cn21_set_backlight_level()'
      CVE-2024-26669: net/sched: flower: Fix chain template offload
      CVE-2024-26670: arm64: entry: fix ARM64_WORKAROUND_SPECULATIVE_UNPRIV=
_LOAD
      CVE-2024-26677: rxrpc: Fix delayed ACKs to not set the reference seri=
al number
      CVE-2024-26690: net: stmmac: protect updates of 64-bit statistics cou=
nters
      CVE-2024-26740: net/sched: act_mirred: use the backlog for mirred ing=
ress
      CVE-2024-26794: [REJECTED]: btrfs: fix race between ordered extent co=
mpletion and fiemap
      CVE-2024-26799: ASoC: qcom: Fix uninitialized pointer dmactl
      CVE-2024-26841: LoongArch: Update cpu_sibling_map when disabling nonb=
oot CPUs
      CVE-2024-26866: spi: lpspi: Avoid potential use-after-free in probe()
      CVE-2024-26869: f2fs: fix to truncate meta inode pages forcely
      CVE-2024-26873: scsi: hisi_sas: Fix a deadlock issue related to autom=
atic dump
      CVE-2024-26876: drm/bridge: adv7511: fix crash on irq during probe
      CVE-2024-26902: perf: RISCV: Fix panic on pmu overflow handler
      CVE-2024-26947: ARM: 9359/1: flush: check if the folio is reserved fo=
r no-mapping addresses
      CVE-2024-26948: drm/amd/display: Add a dc_state NULL check in dc_stat=
e_release
      CVE-2024-26953: net: esp: fix bad handling of pages from page_pool
      CVE-2024-27005: interconnect: Don't access req_list while it's being =
manipulated
      CVE-2024-27010: net/sched: Fix mirred deadlock on device recursion
      CVE-2024-27011: netfilter: nf_tables: fix memleak in map from abort p=
ath
      CVE-2024-27041: drm/amd/display: fix NULL checks for adev->dm.dc in a=
mdgpu_dm_fini()
      CVE-2024-27057: ASoC: SOF: ipc4-pcm: Workaround for crashed firmware =
on system suspend
      CVE-2024-27062: nouveau: lock the client object tree.
      CVE-2024-27408: dmaengine: dw-edma: eDMA: Add sync read before starti=
ng the DMA transfer in remote setup
      CVE-2024-35784: btrfs: fix deadlock with fiemap and extent locking
      CVE-2024-35799: drm/amd/display: Prevent crash when disable stream
      CVE-2024-35860: bpf: support deferring bpf_link dealloc to after RCU =
grace period
      CVE-2024-35904: selinux: avoid dereference of garbage after mount fai=
lure
      CVE-2024-35924: usb: typec: ucsi: Limit read size on v1.2
      CVE-2024-35942: pmdomain: imx8mp-blk-ctrl: imx8mp_blk: Add fdcc clock=
 to hdmimix domain
      CVE-2024-35945: net: phy: phy_device: Prevent nullptr exceptions on I=
SR
      CVE-2024-35946: wifi: rtw89: fix null pointer access when abort scan
      CVE-2024-35951: drm/panfrost: Fix the error path in panfrost_mmu_map_=
fault_addr()
      CVE-2024-36881: mm/userfaultfd: reset ptes when close() for wr-protec=
ted ones
      CVE-2024-36911: hv_netvsc: Don't free decrypted memory
      CVE-2024-36968: Bluetooth: L2CAP: Fix div-by-zero in l2cap_le_flowctl=
_init()
      CVE-2024-38557: net/mlx5: Reload only IB representors upon lag disabl=
e/enable
      CVE-2024-38564: bpf: Add BPF_PROG_TYPE_CGROUP_SKB attach type enforce=
ment in BPF_LINK_CREATE
      CVE-2024-38570: gfs2: Fix potential glock use-after-free on unmount
      CVE-2024-38594: net: stmmac: move the EST lock to struct stmmac_priv
      CVE-2024-38608: net/mlx5e: Fix netif state handling
      CVE-2024-38622: drm/msm/dpu: Add callback function pointer check befo=
re its call
      CVE-2024-38625: fs/ntfs3: Check 'folio' pointer for NULL
      CVE-2024-38630: watchdog: cpu5wdt.c: Fix use-after-free bug caused by=
 cpu5wdt_trigger
      CVE-2024-40909: bpf: Fix a potential use-after-free in bpf_link_free(=
)
      CVE-2024-40975: platform/x86: x86-android-tablets: Unregister devices=
 in reverse order
      CVE-2024-40998: ext4: fix uninitialized ratelimit_state->lock access =
in __ext4_fill_super()
      CVE-2024-40999: net: ena: Add validation for completion descriptors c=
onsistency
      CVE-2024-41008: drm/amdgpu: change vm->task_info handling
      CVE-2024-41023: sched/deadline: Fix task_struct reference leak
      CVE-2024-41031: mm/filemap: skip to create PMD-sized page cache if ne=
eded
      CVE-2024-41045: bpf: Defer work in bpf_timer_cancel_and_free
      CVE-2024-41082: nvme-fabrics: use reserved tag for reg read/write com=
mand
      CVE-2024-41935: f2fs: fix to shrink read extent node in batches
      CVE-2024-42107: ice: Don't process extts if PTP is disabled
      CVE-2024-42123: drm/amdgpu: fix double free err_addr pointer warnings
      CVE-2024-42128: leds: an30259a: Use devm_mutex_init() for mutex initi=
alization
      CVE-2024-42139: ice: Fix improper extts handling
      CVE-2024-42155: s390/pkey: Wipe copies of protected- and secure-keys
      CVE-2024-42156: s390/pkey: Wipe copies of clear-key structures on fai=
lure
      CVE-2024-42158: s390/pkey: Use kfree_sensitive() to fix Coccinelle wa=
rnings
      CVE-2024-42239: bpf: Fail bpf_timer_cancel when callback is being can=
celled
      CVE-2024-42241: mm/shmem: disable PMD-sized page cache if needed
      CVE-2024-42243: mm/filemap: make MAX_PAGECACHE_ORDER acceptable to xa=
rray
      CVE-2024-42279: spi: microchip-core: ensure TX and RX FIFOs are empty=
 at start of a transfer
      CVE-2024-43819: kvm: s390: Reject memory region operations for ucontr=
ol VMs
      CVE-2024-43824: PCI: endpoint: pci-epf-test: Make use of cached 'epc_=
features' in pci_epf_test_core_init()
      CVE-2024-43850: soc: qcom: icc-bwmon: Fix refcount imbalance seen dur=
ing bwmon_remove
      CVE-2024-43872: RDMA/hns: Fix soft lockup under heavy CEQE load
      CVE-2024-43899: drm/amd/display: Fix null pointer deref in dcn20_reso=
urce.c
      CVE-2024-43913: nvme: apple: fix device reference counting
      CVE-2024-44941: f2fs: fix to cover read extent cache access with lock
      CVE-2024-44942: f2fs: fix to do sanity check on F2FS_INLINE_DATA flag=
 in inode during GC
      CVE-2024-44951: serial: sc16is7xx: fix TX fifo corruption
      CVE-2024-44963: btrfs: do not BUG_ON() when freeing tree block after =
error
      CVE-2024-46681: pktgen: use cpus_read_lock() in pg_net_init()
      CVE-2024-46728: drm/amd/display: Check index for aux_rd_interval befo=
re using
      CVE-2024-46730: drm/amd/display: Ensure array index tg_inst won't be =
-1
      CVE-2024-46765: ice: protect XDP configuration with a mutex
      CVE-2024-46775: drm/amd/display: Validate function returns
      CVE-2024-46787: userfaultfd: fix checks for huge PMDs
      CVE-2024-46808: drm/amd/display: Add missing NULL pointer check withi=
n dpcd_extend_address_range
      CVE-2024-46811: drm/amd/display: Fix index may exceed array range wit=
hin fpu_update_bw_bounding_box
      CVE-2024-46813: drm/amd/display: Check link_index before accessing dc=
->links[]
      CVE-2024-46834: ethtool: fail closed if we can't get max channel used=
 in indirection tables
      CVE-2024-46860: wifi: mt76: mt7921: fix NULL pointer access in mt7921=
_ipv6_addr_change
      CVE-2024-47141: pinmux: Use sequential access to access desc->pinmux =
data
      CVE-2024-47658: crypto: stm32/cryp - call finalize with bh disabled
      CVE-2024-47661: drm/amd/display: Avoid overflow from uint32_t to uint=
8_t
      CVE-2024-47664: spi: hisi-kunpeng: Add verification for the max_frequ=
ency provided by the firmware
      CVE-2024-47677: exfat: resolve memory leak from exfat_create_upcase_t=
able()
      CVE-2024-47752: media: mediatek: vcodec: Fix H264 stateless decoder s=
match warning
      CVE-2024-47794: bpf: Prevent tailcall infinite loop caused by freplac=
e
      CVE-2024-49569: nvme-rdma: unquiesce admin_q before destroy it
      CVE-2024-49901: drm/msm/adreno: Assign msm_gpu->pdev earlier to avoid=
 nullptrs
      CVE-2024-49906: drm/amd/display: Check null pointer before try to acc=
ess it
      CVE-2024-49914: drm/amd/display: Add null check for pipe_ctx->plane_s=
tate in dcn20_program_pipe
      CVE-2024-49918: drm/amd/display: Add null check for head_pipe in dcn3=
2_acquire_idle_pipe_for_head_pipe_in_layer
      CVE-2024-49919: drm/amd/display: Add null check for head_pipe in dcn2=
01_acquire_free_pipe_for_layer
      CVE-2024-49920: drm/amd/display: Check null pointers before multiple =
uses
      CVE-2024-49921: drm/amd/display: Check null pointers before used
      CVE-2024-49922: drm/amd/display: Check null pointers before using the=
m
      CVE-2024-49923: drm/amd/display: Pass non-null to dcn20_validate_appl=
y_pipe_split_flags
      CVE-2024-49940: l2tp: prevent possible tunnel refcount underflow
      CVE-2024-49945: net/ncsi: Disable the ncsi work before freeing the as=
sociated structure
      CVE-2024-49970: drm/amd/display: Implement bounds check for stream en=
coder creation in DCN401
      CVE-2024-50009: cpufreq: amd-pstate: add check for cpufreq_cpu_get's =
return value
      CVE-2024-50135: nvme-pci: fix race condition between reset and nvme_d=
ev_disable()
      CVE-2024-50226: cxl/port: Fix use-after-free, permit out-of-order dec=
oder shutdown
      CVE-2024-50285: ksmbd: check outstanding simultaneous SMB operations
      CVE-2024-50289: media: av7110: fix a spectre vulnerability
      CVE-2024-52559: drm/msm/gem: prevent integer overflow in msm_ioctl_ge=
m_submit()
      CVE-2024-52560: fs/ntfs3: Mark inode as bad as soon as error detected=
 in mi_enum_attr()
      CVE-2024-53050: drm/i915/hdcp: Add encoder check in hdcp2_get_capabil=
ity
      CVE-2024-53051: drm/i915/hdcp: Add encoder check in intel_hdcp_get_ca=
pability
      CVE-2024-53056: drm/mediatek: Fix potential NULL dereference in mtk_c=
rtc_destroy()
      CVE-2024-53068: firmware: arm_scmi: Fix slab-use-after-free in scmi_b=
us_notifier()
      CVE-2024-53090: afs: Fix lock recursion
      CVE-2024-53091: bpf: Add sk_is_inet and IS_ICSK check in tls_sw_has_c=
tx_tx/rx
      CVE-2024-53094: RDMA/siw: Add sendpage_ok() check to disable MSG_SPLI=
CE_PAGES
      CVE-2024-53095: smb: client: Fix use-after-free of network namespace.
      CVE-2024-53114: x86/CPU/AMD: Clear virtualized VMLOAD/VMSAVE on Zen4 =
client
      CVE-2024-53134: pmdomain: imx93-blk-ctrl: correct remove path
      CVE-2024-53147: exfat: fix out-of-bounds access of directory entries
      CVE-2024-53168: sunrpc: fix one UAF issue caused by sunrpc kernel tcp=
 socket
      CVE-2024-53178: smb: Don't leak cfid when reconnect races with open_c=
ached_dir
      CVE-2024-53179: smb: client: fix use-after-free of signing key
      CVE-2024-53187: io_uring: check for overflows in io_pin_pages
      CVE-2024-53195: KVM: arm64: Get rid of userspace_irqchip_in_use
      CVE-2024-53201: drm/amd/display: Fix null check for pipe_ctx->plane_s=
tate in dcn20_program_pipe
      CVE-2024-53216: nfsd: release svc_expkey/svc_export with rcu_work
      CVE-2024-53224: RDMA/mlx5: Move events notifier registration to be af=
ter device registration
      CVE-2024-54683: netfilter: IDLETIMER: Fix for possible ABBA deadlock
      CVE-2024-56538: drm: zynqmp_kms: Unplug DRM device before removal
      CVE-2024-56565: f2fs: fix to drop all discards after creating snapsho=
t on lvm device
      CVE-2024-56566: mm/slub: Avoid list corruption when removing a slab f=
rom the full list
      CVE-2024-56583: sched/deadline: Fix warning in migrate_enable for boo=
sted tasks
      CVE-2024-56588: scsi: hisi_sas: Create all dump files during debugfs =
initialization
      CVE-2024-56592: bpf: Call free_htab_elem() after htab_unlock_bucket()
      CVE-2024-56611: mm/mempolicy: fix migrate_to_node() assuming there is=
 at least one VMA in a MM
      CVE-2024-56641: net/smc: initialize close_work early to avoid warning
      CVE-2024-56692: f2fs: fix to do sanity check on node blkaddr in trunc=
ate_node()
      CVE-2024-56712: udmabuf: fix memory leak on last export_udmabuf() err=
or path
      CVE-2024-56729: smb: Initialize cfid->tcon before performing network =
ops
      CVE-2024-56742: vfio/mlx5: Fix an unwind issue in mlx5vf_add_migratio=
n_pages()
      CVE-2024-57804: scsi: mpi3mr: Fix corrupt config pages PHY state is s=
witched in sysfs
      CVE-2024-57888: workqueue: Do not warn when cancelling WQ_MEM_RECLAIM=
 work from !WQ_MEM_RECLAIM worker
      CVE-2024-57974: udp: Deal with race between UDP socket address change=
 and rehash
      CVE-2024-57976: btrfs: do proper folio cleanup when cow_file_range() =
failed
      CVE-2024-57982: xfrm: state: fix out-of-bounds read during lookup
      CVE-2024-57999: powerpc/pseries/iommu: IOMMU incorrectly marks MMIO r=
ange in DDW
      CVE-2024-58006: PCI: dwc: ep: Prevent changing BAR size/flags in pci_=
epc_set_bar()
      CVE-2024-58012: ASoC: SOF: Intel: hda-dai: Ensure DAI widget is valid=
 during params
      CVE-2024-58096: wifi: ath11k: add srng->lock for ath11k_hal_srng_* in=
 monitor mode
      CVE-2025-21635: rds: sysctl: rds_tcp_{rcv,snd}buf: avoid using curren=
t->nsproxy
      CVE-2025-21656: hwmon: (drivetemp) Fix driver producing garbage data =
when SCSI errors occur
      CVE-2025-21658: btrfs: avoid NULL pointer dereference if no valid ext=
ent tree
      CVE-2025-21673: smb: client: fix double free of TCP_Server_Info::host=
name
      CVE-2025-21696: mm: clear uffd-wp PTE/PMD state on mremap()
      CVE-2025-21714: RDMA/mlx5: Fix implicit ODP use after free
      CVE-2025-21723: scsi: mpi3mr: Fix possible crash when setting up bsg =
fails
      CVE-2025-21729: wifi: rtw89: fix race between cancel_hw_scan and hw_s=
can completion
      CVE-2025-21732: RDMA/mlx5: Fix a race for an ODP MR which leads to CQ=
E with error
      CVE-2025-21768: net: ipv6: fix dst ref loops in rpl, seg6 and ioam6 l=
wtunnels
      CVE-2025-21801: net: ravb: Fix missing rtnl lock in suspend/resume pa=
th
      CVE-2025-21831: PCI: Avoid putting some root ports into D3 on TUXEDO =
Sirius Gen1
      CVE-2025-21870: ASoC: SOF: ipc4-topology: Harden loops for looking up=
 ALH copiers
      CVE-2025-21872: efi: Don't map the entire mokvar table to determine i=
ts size
      CVE-2025-21885: RDMA/bnxt_re: Fix the page details for the srq create=
d by kernel consumers
      CVE-2025-21886: RDMA/mlx5: Fix implicit ODP hang on parent deregistra=
tion
      CVE-2025-21888: RDMA/mlx5: Fix a WARN during dereg_mr for DM type
      CVE-2025-21892: RDMA/mlx5: Fix the recovery flow of the UMR QP
      CVE-2025-21894: net: enetc: VFs do not support HWTSTAMP_TX_ONESTEP_SY=
NC
      CVE-2025-21927: nvme-tcp: fix potential memory corruption in nvme_tcp=
_recv_pdu()
      CVE-2025-21955: ksmbd: prevent connection release during oplock break=
 notification
      CVE-2025-21961: eth: bnxt: fix truesize for mb-xdp-pass case
      CVE-2025-21967: ksmbd: fix use-after-free in ksmbd_free_work_struct
      CVE-2025-21969: Bluetooth: L2CAP: Fix slab-use-after-free Read in l2c=
ap_send_cmd
      CVE-2025-21972: net: mctp: unshare packets when reassembling
      CVE-2025-22037: ksmbd: fix null pointer dereference in alloc_preauth_=
hash()
      CVE-2025-22048: LoongArch: BPF: Don't override subprog's return value
      CVE-2025-22053: net: ibmveth: make veth_pool_store stop hanging
      CVE-2025-22057: net: decrease cached dst counters in dst_release
      CVE-2025-22070: fs/9p: fix NULL pointer dereference on mkdir
      CVE-2025-22074: ksmbd: fix r_count dec/increment mismatch
      CVE-2025-22109: ax25: Remove broken autobind
      CVE-2025-22115: btrfs: fix block group refcount race in btrfs_create_=
pending_block_groups()
      CVE-2025-22127: f2fs: fix potential deadloop in prepare_compress_over=
write()
      CVE-2025-37747: perf: Fix hang while freeing sigtrap event
      CVE-2025-37750: smb: client: fix UAF in decryption with multichannel
      CVE-2025-37806: fs/ntfs3: Keep write operations atomic
      CVE-2025-37807: bpf: Fix kmemleak warning for percpu hashmap
      CVE-2025-37842: spi: fsl-qspi: use devm function instead of driver re=
move
      CVE-2025-37853: drm/amdkfd: debugfs hang_hws skip GPU with MES
      CVE-2025-37856: btrfs: harden block_group::bg_list against list_del()=
 races
      CVE-2025-37860: sfc: fix NULL dereferences in ef100_process_design_pa=
ram()
      CVE-2025-37861: scsi: mpi3mr: Synchronous access b/w reset and tm thr=
ead for reply queue
      CVE-2025-37952: ksmbd: Fix UAF in __close_file_table_ids
      CVE-2025-37956: ksmbd: prevent rename with empty string
      CVE-2025-37957: KVM: SVM: Forcibly leave SMM mode on SHUTDOWN interce=
ption
      CVE-2025-37977: scsi: ufs: exynos: Disable iocc if dma-coherent prope=
rty isn't set
      CVE-2025-38006: net: mctp: Don't access ifa_index when missing
      CVE-2025-38029: kasan: avoid sleepable page allocation from atomic co=
ntext
      CVE-2025-38041: clk: sunxi-ng: h616: Reparent GPU clock during freque=
ncy changes
      CVE-2025-38042: dmaengine: ti: k3-udma-glue: Drop skip_fdq argument f=
rom k3_udma_glue_reset_rx_chn
      CVE-2025-38045: wifi: iwlwifi: fix debug actions order
      CVE-2025-38059: btrfs: avoid NULL pointer dereference if no valid csu=
m tree
      CVE-2025-38064: virtio: break and reset virtio devices on device_shut=
down()
      CVE-2025-38069: PCI: endpoint: pci-epf-test: Fix double free that cau=
ses kernel to oops
      CVE-2025-38081: spi-rockchip: Fix register out of bounds access
      CVE-2025-38096: wifi: iwlwifi: don't warn when if there is a FW error
      CVE-2025-38127: ice: fix Tx scheduler error handling in XDP callback
      CVE-2025-38132: coresight: holding cscfg_csdev_lock while removing cs=
cfg from csdev
      CVE-2025-38182: ublk: santizize the arguments from userspace when add=
ing a device
      CVE-2025-38195: LoongArch: Fix panic caused by NULL-PMD in huge_pte_o=
ffset()
      CVE-2025-38204: jfs: fix array-index-out-of-bounds read in add_missin=
g_indices
      CVE-2025-38234: sched/rt: Fix race in push_rt_task
      CVE-2025-38244: smb: client: fix potential deadlock when reconnecting=
 channels
      CVE-2025-38246: bnxt: properly flush XDP redirect lists
      CVE-2025-38248: bridge: mcast: Fix use-after-free during router port =
configuration
      CVE-2025-38261: riscv: save the SR_SUM status over switches
      CVE-2025-38272: net: dsa: b53: do not enable EEE on bcm63xx
      CVE-2025-38283: hisi_acc_vfio_pci: bugfix live migration function wit=
hout VF device driver
      CVE-2025-38359: s390/mm: Fix in_atomic() handling in do_secure_storag=
e_access()
      CVE-2025-38429: bus: mhi: ep: Update read pointer only after buffer i=
s written
      CVE-2025-38507: HID: nintendo: avoid bluetooth suspend/resume stalls
      CVE-2025-38524: rxrpc: Fix recv-recv race of completed call
      CVE-2025-38531: iio: common: st_sensors: Fix use of uninitialize devi=
ce structs
      CVE-2025-38544: rxrpc: Fix bug due to prealloc collision
      CVE-2025-38582: RDMA/hns: Fix double destruction of rsv_qp
      CVE-2025-38590: net/mlx5e: Remove skb secpath if xfrm state is not fo=
und
      CVE-2025-38595: xen: fix UAF in dmabuf_exp_from_pages()
      CVE-2025-38597: drm/rockchip: vop2: fail cleanly if missing a primary=
 plane for a video-port
      CVE-2025-38615: fs/ntfs3: cancle set bad inode after removing name fa=
ils
      CVE-2025-38632: pinmux: fix race causing mux_owner NULL with active m=
ux_usecount
      CVE-2025-38636: rv: Use strings in da monitors tracepoints
      CVE-2025-38692: exfat: add cluster chain loop check for dir
      CVE-2025-38705: drm/amd/pm: fix null pointer access
      CVE-2025-38709: loop: Avoid updating block size under exclusive owner
      CVE-2025-38722: habanalabs: fix UAF in export_dmabuf()
      CVE-2025-38734: net/smc: fix UAF on smcsk after smc_listen_out()
      CVE-2025-39677: net/sched: Fix backlog accounting in qdisc_dequeue_in=
ternal
      CVE-2025-39705: drm/amd/display: fix a Null pointer dereference vulne=
rability
      CVE-2025-39720: ksmbd: fix refcount leak causing resource not release=
d
      CVE-2025-39726: s390/ism: fix concurrency management in ism_cmd()
      CVE-2025-39744: rcu: Fix rcu_read_unlock() deadloop due to IRQ work
      CVE-2025-39754: mm/smaps: fix race between smaps_hugetlb_range and mi=
gration
      CVE-2025-39767: LoongArch: Optimize module load time by optimizing PL=
T/GOT counting
      CVE-2025-39797: xfrm: Duplicate SPI Handling
      CVE-2025-39810: bnxt_en: Fix memory corruption when FW resources chan=
ge during ifdown
      CVE-2025-39829: trace/fgraph: Fix the warning caused by missing unreg=
ister notifier
      CVE-2025-39850: vxlan: Fix NPD in {arp,neigh}_reduce() when using nex=
thop objects
      CVE-2025-39851: vxlan: Fix NPD when refreshing an FDB entry with a ne=
xthop object
      CVE-2025-39859: ptp: ocp: fix use-after-free bugs causing by ptp_ocp_=
watchdog
      CVE-2025-39886: bpf: Tell memcg to use allow_spinning=3Dfalse path in=
 bpf_timer_init()
      CVE-2025-39910: mm/vmalloc, mm/kasan: respect gfp mask in kasan_popul=
ate_vmalloc()
      CVE-2025-39932: smb: client: let smbd_destroy() call disable_work_syn=
c(&info->post_send_credits_work)
      CVE-2025-39933: smb: client: let recv_done verify data_offset, data_l=
ength and remaining_data_length
      CVE-2025-39952: wifi: wilc1000: avoid buffer overflow in WID string c=
onfiguration
      CVE-2025-39989: x86/mce: use is_copy_from_user() to determine copy-fr=
om-user context
      CVE-2025-40003: net: mscc: ocelot: Fix use-after-free caused by cycli=
c delayed work
      CVE-2025-40057: ptp: Add a upper bound on max_vclocks
      CVE-2025-40065: RISC-V: KVM: Write hgatp register with valid mode bit=
s
      CVE-2025-40067: fs/ntfs3: reject index allocation if $BITMAP is empty=
 but blocks exist
      CVE-2025-40071: tty: n_gsm: Don't block input queue by waiting MSC
      CVE-2025-40075: tcp_metrics: use dst_dev_net_rcu()
      CVE-2025-40077: f2fs: fix to avoid overflow while left shift operatio=
n
      CVE-2025-40136: crypto: hisilicon/qm - request reserved interrupt for=
 virtual function
      CVE-2025-40137: f2fs: fix to truncate first page in error path of f2f=
s_truncate()
      CVE-2025-40158: ipv6: use RCU in ip6_output()
      CVE-2025-40160: xen/events: Return -EEXIST for bound VIRQs
      CVE-2025-40170: net: use dst_dev_rcu() in sk_setup_caps()
      CVE-2025-40180: mailbox: zynqmp-ipi: Fix out-of-bounds access in mail=
box cleanup loop
      CVE-2025-40268: cifs: client: fix memory leak in smb3_fs_context_pars=
e_param
      CVE-2025-40289: drm/amdgpu: hide VRAM sysfs attributes on GPUs withou=
t VRAM
      CVE-2025-40311: accel/habanalabs: support mapping cb with vmalloc-bac=
ked coherent memory
      CVE-2025-40325: md/raid10: wait barrier before returning discard requ=
est with REQ_NOWAIT
      CVE-2025-40328: smb: client: fix potential UAF in smb2_close_cached_f=
id()
      CVE-2025-40337: net: stmmac: Correctly handle Rx checksum offload err=
ors
      CVE-2025-40338: ASoC: Intel: avs: Do not share the name pointer betwe=
en components
      CVE-2025-68183: ima: don't clear IMA_DIGSIG flag when setting or remo=
ving non-IMA xattr
      CVE-2025-68188: tcp: use dst_dev_rcu() in tcp_fastopen_active_disable=
_ofo_check()
      CVE-2025-68209: mlx5: Fix default values in create CQ
      CVE-2025-68219: cifs: fix memory leak in smb3_fs_context_parse_param =
error path
      CVE-2025-68236: scsi: ufs: ufs-qcom: Fix UFS OCP issue during UFS pow=
er down (PC=3D3)
      CVE-2025-68320: lan966x: Fix sleeping in atomic context
      CVE-2025-68324: scsi: imm: Fix use-after-free bug caused by unfinishe=
d delayed work
      CVE-2025-68342: can: gs_usb: gs_usb_receive_bulk_callback(): check ac=
tual_length before accessing data
      CVE-2025-68378: bpf: Fix stackmap overflow check in __bpf_get_stackid=
()
      CVE-2025-68379: RDMA/rxe: Fix null deref on srq->rq.queue after resiz=
e failure
      CVE-2025-68745: scsi: qla2xxx: Clear cmds after chip reset
      CVE-2025-68755: staging: most: remove broken i2c driver
      CVE-2025-68809: ksmbd: vfs: fix race on m_flags in vfs_cache
      CVE-2025-68822: Input: alps - fix use-after-free bugs caused by dev3_=
register_work
      CVE-2025-71068: svcrdma: bound check rq_pages index in inline path
      CVE-2025-71073: Input: lkkbd - disable pending work before freeing de=
vice
      CVE-2025-71074: functionfs: fix the open/removal races
      CVE-2025-71109: MIPS: ftrace: Fix memory corruption when kernel is lo=
cated beyond 32 bits
      CVE-2025-71138: drm/msm/dpu: Add missing NULL pointer check for pingp=
ong interface
      CVE-2025-71152: net: dsa: properly keep track of conduit reference
      CVE-2025-71184: btrfs: fix NULL dereference on root when tracing inod=
e eviction
      CVE-2025-71193: phy: qcom-qusb2: Fix NULL pointer dereference on earl=
y suspend
      CVE-2025-71198: iio: imu: st_lsm6dsx: fix iio_chan_spec for sensors w=
ithout event detection
      CVE-2025-71227: wifi: mac80211: don't WARN for connections on invalid=
 channels
      CVE-2025-71273: wifi: rtw88: Use devm_kmemdup() in rtw_set_supported_=
band()
      CVE-2025-71285: net: qrtr: Drop the MHI auto_queue feature for IPCR D=
L channels
      CVE-2025-71289: fs/ntfs3: handle attr_set_size() errors when truncati=
ng files
      CVE-2025-71313: PCI: endpoint: Add missing NULL check for alloc_workq=
ueue()
      CVE-2026-100076: staging: rtl8723bs: fix xmit_frame/xmit_buf leaks on=
 mgnt-frame error paths
      CVE-2026-100077: drm/msm: Recover HW before retire hung submit
      CVE-2026-13087: A heap out-of-bounds write vulnerability was found in=
 the Linux kernel's ....
      CVE-2026-139745: virtio_ccw: always take irq_lock in the classic inte=
rrupt handler
      CVE-2026-23004: dst: fix races in rt6_uncached_list_del() and rt_del_=
uncached_list()
      CVE-2026-23050: pNFS: Fix a deadlock when returning a delegation duri=
ng open()
      CVE-2026-23118: rxrpc: Fix data-race warning and potential load/store=
 tearing
      CVE-2026-23137: of: unittest: Fix memory leak in unittest_data_add()
      CVE-2026-23138: tracing: Add recursion protection in kernel stack tra=
ce recording
      CVE-2026-23171: bonding: fix use-after-free due to enslave fail after=
 slave array update
      CVE-2026-23207: spi: tegra210-quad: Protect curr_xfer check in IRQ ha=
ndler
      CVE-2026-23208: ALSA: usb-audio: Prevent excessive number of frames
      CVE-2026-23213: drm/amd/pm: Disable MMIO access during SMU Mode 1 res=
et
      CVE-2026-23214: btrfs: reject new transactions if the fs is fully rea=
d-only
      CVE-2026-23226: ksmbd: add chann_lock to protect ksmbd_chann_list xar=
ray
      CVE-2026-23247: tcp: secure_seq: add back ports to TS offset
      CVE-2026-23327: cxl/mbox: validate payload size before accessing cont=
ents in cxl_payload_from_user_allowed()
      CVE-2026-23330: nfc: nci: complete pending data exchange on device cl=
ose
      CVE-2026-23361: PCI: dwc: ep: Flush MSI-X write before unmapping its =
ATU entry
      CVE-2026-23371: sched/deadline: Fix missing ENQUEUE_REPLENISH during =
PI de-boosting
      CVE-2026-23374: blktrace: fix __this_cpu_read/write in preemptible co=
ntext
      CVE-2026-23383: bpf, arm64: Force 8-byte alignment for JIT buffer to =
prevent atomic tearing
      CVE-2026-23385: netfilter: nf_tables: clone set on flush only
      CVE-2026-23419: net/rds: Fix circular locking dependency in rds_tcp_t=
une
      CVE-2026-23465: btrfs: log new dentries when logging parent dir of a =
conflicting inode
      CVE-2026-23472: serial: core: fix infinite loop in handle_tx() for PO=
RT_UNKNOWN
      CVE-2026-31410: ksmbd: use volume UUID in FS_OBJECT_ID_INFORMATION
      CVE-2026-31432: ksmbd: fix OOB write in QUERY_INFO for compound reque=
sts
      CVE-2026-31462: drm/amdgpu: prevent immediate PASID reuse case
      CVE-2026-31486: hwmon: (pmbus/core) Protect regulator operations with=
 mutex
      CVE-2026-31502: team: fix header_ops type confusion with non-Ethernet=
 ports
      CVE-2026-31505: iavf: fix out-of-bounds writes in iavf_get_ethtool_st=
ats()
      CVE-2026-31531: ipv4: nexthop: allocate skb dynamically in rtm_get_ne=
xthop()
      CVE-2026-31557: nvmet: move async event work off nvmet-wq
      CVE-2026-31560: spi: spi-dw-dma: fix print error log when wait finish=
 transaction
      CVE-2026-31568: s390/mm: Add missing secure storage access fixups for=
 donated memory
      CVE-2026-31573: media: verisilicon: Fix kernel panic due to __initcon=
st misuse
      CVE-2026-31592: KVM: SEV: Protect *all* of sev_mem_enc_register_regio=
n() with kvm->lock
      CVE-2026-31606:  usb: gadget: f_hid: don't call cdev_init while cdev =
in use
      CVE-2026-31655: pmdomain: imx8mp-blk-ctrl: Keep the NOC_HDCP clock en=
abled
      CVE-2026-31663: xfrm: hold dev ref until after transport_finish NF_HO=
OK
      CVE-2026-31675: net/sched: sch_netem: fix out-of-bounds access in pac=
ket corruption
      CVE-2026-31677: crypto: af_alg - limit RX SG extraction by receive bu=
ffer budget
      CVE-2026-31706: ksmbd: validate num_aces and harden ACE walk in smb_i=
nherit_dacl()
      CVE-2026-31707: ksmbd: validate response sizes in ipc_validate_msg()
      CVE-2026-31722: usb: gadget: f_rndis: Fix net_device lifecycle with d=
evice_move
      CVE-2026-31723: usb: gadget: f_subset: Fix net_device lifecycle with =
device_move
      CVE-2026-31724: usb: gadget: f_eem: Fix net_device lifecycle with dev=
ice_move
      CVE-2026-31725: usb: gadget: f_ecm: Fix net_device lifecycle with dev=
ice_move
      CVE-2026-31767: drm/i915/dsi: Don't do DSC horizontal timing adjustme=
nts in command mode
      CVE-2026-31771: Bluetooth: hci_event: move wake reason storage into v=
alidated event handlers
      CVE-2026-43009: bpf: Fix incorrect pruning due to atomic fetch precis=
ion tracking
      CVE-2026-43010: bpf: Reject sleepable kprobe_multi programs at attach=
 time
      CVE-2026-43016: bpf: sockmap: Fix use-after-free of sk->sk_socket in =
sk_psock_verdict_data_ready().
      CVE-2026-43022: Bluetooth: hci_sync: hci_cmd_sync_queue_once() return=
 -EEXIST if exists
      CVE-2026-43036: net: use skb_header_pointer() for TCPv4 GSO frag_off =
check
      CVE-2026-43042: mpls: add seqcount to protect the platform_label{,s} =
pair
      CVE-2026-43048: HID: core: Mitigate potential OOB by removing bogus m=
emset()
      CVE-2026-43049: HID: logitech-hidpp: Prevent use-after-free on force =
feedback initialisation failure
      CVE-2026-43083: net: ioam6: fix OOB and missing lock
      CVE-2026-43091: xfrm: Wait for RCU readers during policy netns exit
      CVE-2026-43101: ipv6: ioam: fix potential NULL dereferences in __ioam=
6_fill_trace_data()
      CVE-2026-43107: xfrm: account XFRMA_IF_ID in aevent size calculation
      CVE-2026-43118: btrfs: fix zero size inode with non-zero size after l=
og replay
      CVE-2026-43119: Bluetooth: hci_sync: annotate data-races around hdev-=
>req_status
      CVE-2026-43125: dlm: validate length in dlm_search_rsb_tree
      CVE-2026-43126: ALSA: mixer: oss: Add card disconnect checkpoints
      CVE-2026-43129: ima: verify the previous kernel's IMA buffer lies in =
addressable RAM
      CVE-2026-43153: xfs: remove xfs_attr_leaf_hasname
      CVE-2026-43167: xfrm: always flush state and policy upon NETDEV_UNREG=
ISTER event
      CVE-2026-43170: usb: dwc3: gadget: Move vbus draw to workqueue contex=
t
      CVE-2026-43185: ksmbd: fix signededness bug in smb_direct_prepare_neg=
otiation()
      CVE-2026-43204: ASoC: qcom: q6asm: drop DSP responses for closed data=
 streams
      CVE-2026-43213: wifi: rtw89: pci: validate sequence number of TX rele=
ase report
      CVE-2026-43215: cifs: Fix locking usage for tcon fields
      CVE-2026-43234: team: avoid NETDEV_CHANGEMTU event when unregistering=
 slave
      CVE-2026-43239: smb: client: prevent races in ->query_interfaces()
      CVE-2026-43244: kcm: fix zero-frag skb in frag_list on partial sendms=
g error
      CVE-2026-43248: vhost: move vdpa group bound check to vhost_vdpa
      CVE-2026-43249: 9p/xen: protect xen_9pfs_front_free against concurren=
t calls
      CVE-2026-43250: usb: chipidea: udc: fix DMA and SG cleanup in _ep_nuk=
e()
      CVE-2026-43253: iommu/amd: move wait_on_sem() out of spinlock
      CVE-2026-43258: alpha: fix user-space corruption during memory compac=
tion
      CVE-2026-43271: md-cluster: fix NULL pointer dereference in process_m=
etadata_update
      CVE-2026-43299: btrfs: do not ASSERT() when the fs flips RO inside bt=
rfs_repair_io_failure()
      CVE-2026-43308: btrfs: don't BUG() on unexpected delayed ref type in =
run_one_delayed_ref()
      CVE-2026-43310: media: verisilicon: Avoid G2 bus error while decoding=
 H.264 and HEVC
      CVE-2026-43338: btrfs: reserve enough transaction items for qgroup io=
ctls
      CVE-2026-43344: perf/x86/intel/uncore: Fix die ID init and look up bu=
gs
      CVE-2026-43352: i3c: mipi-i3c-hci: Correct RING_CTRL_ABORT handling i=
n DMA dequeue
      CVE-2026-43353: i3c: mipi-i3c-hci: Fix race in DMA ring dequeue
      CVE-2026-43413: scsi: hisi_sas: Fix NULL pointer exception during use=
r_scan()
      CVE-2026-43414: scsi: qla2xxx: Completely fix fcport double free
      CVE-2026-43419: ceph: fix memory leaks in ceph_mdsc_build_path()
      CVE-2026-43443: ASoC: amd: acp-mach-common: Add missing error check f=
or clock acquisition
      CVE-2026-43456: bonding: fix type confusion in bond_setup_by_slave()
      CVE-2026-43490: ksmbd: validate inherited ACE SID length
      CVE-2026-45855: ata: libata-scsi: avoid Non-NCQ command starvation
      CVE-2026-45859: netfilter: nfnetlink_queue: do shared-unconfirmed che=
ck before segmentation
      CVE-2026-45877: HID: intel-ish-hid: fix NULL-ptr-deref in ishtp_bus_r=
emove_all_clients
      CVE-2026-45893: apparmor: Fix & Optimize table creation from possibly=
 unaligned memory
      CVE-2026-45894: iommu/vt-d: Clear Present bit before tearing down PAS=
ID entry
      CVE-2026-45917: ipvs: do not keep dest_dst if dev is going down
      CVE-2026-45934: btrfs: fix EEXIST abort due to non-consecutive gaps i=
n chunk allocation
      CVE-2026-45940: net: stmmac: fix oops when split header is enabled
      CVE-2026-45942: ext4: fix e4b bitmap inconsistency reports
      CVE-2026-45943: erofs: fix inline data read failure for ztailpacking =
pclusters
      CVE-2026-45944: iommu/vt-d: Clear Present bit before tearing down con=
text entry
      CVE-2026-45949: hwrng: core - use RCU and work_struct to fix race con=
dition
      CVE-2026-45957: rcu: Fix rcu_read_unlock() deadloop due to softirq
      CVE-2026-45961: gfs2: fix memory leaks in gfs2_fill_super error path
      CVE-2026-45985: ext4: don't set EXT4_GET_BLOCKS_CONVERT when splittin=
g before submitting I/O
      CVE-2026-46000: rxrpc: Fix conn-level packet handling to unshare RESP=
ONSE packets
      CVE-2026-46012: rxrpc: Fix memory leaks in rxkad_verify_response()
      CVE-2026-46032: KVM: nSVM: Triple fault if restore host CR3 fails on =
nested #VMEXIT
      CVE-2026-46059: KVM: nSVM: Always use NextRIP as vmcb02's NextRIP aft=
er first L2 VMRUN
      CVE-2026-46071: KVM: nSVM: Avoid clearing VMCB_LBR in vmcb12
      CVE-2026-46148: spi: microchip-core-qspi: control built-in cs manuall=
y
      CVE-2026-46157: ALSA: pcm: oss: Fix data race at accessing runtime.os=
s.trigger
      CVE-2026-46175: f2fs: fix fsck inconsistency caused by FGGC of node b=
lock
      CVE-2026-46181: RDMA/mlx4: Fix mis-use of RCU in mlx4_srq_event()
      CVE-2026-46194: [REJECTED]: f2fs: fix node_cnt race between extent no=
de destroy and writeback
      CVE-2026-46200: spi: mpc52xx: fix controller deregistration
      CVE-2026-46204: drm/amdgpu/vcn4: Prevent OOB reads when parsing IB
      CVE-2026-46225: spi: rspi: fix controller deregistration
      CVE-2026-46226: spi: fsl: fix controller deregistration
      CVE-2026-46229: drm/amdkfd: Clear VRAM on allocation to prevent stale=
 data exposure
      CVE-2026-46241: spi: mpc52xx: fix use-after-free on registration fail=
ure
      CVE-2026-46254: AppArmor: Allow apparmor to handle unaligned dfa tabl=
es
      CVE-2026-46302: selinux: allow multiple opens of /sys/fs/selinux/poli=
cy
      CVE-2026-46312: media: videobuf2: Set vma_flags in vb2_dma_sg_mmap
      CVE-2026-46324: netfilter: nf_tables: use list_del_rcu for netlink ho=
oks
      CVE-2026-46330: Revert "net/smc: Introduce TCP ULP support"
      CVE-2026-52936: crypto: jitterentropy - replace long-held spinlock wi=
th mutex
      CVE-2026-52937: tap: fix stack info leak in tap_ioctl() SIOCGIFHWADDR
      CVE-2026-52956: libceph: Fix potential out-of-bounds access in __ceph=
_x_decrypt()
      CVE-2026-52961: ceph: fix BUG_ON in __ceph_build_xattrs_blob() due to=
 stale blob size
      CVE-2026-52990: fsnotify: fix inode reference leak in fsnotify_recalc=
_mask()
      CVE-2026-52991: sched/psi: fix race between file release and pressure=
 write
      CVE-2026-53000: netfilter: nat: use kfree_rcu to release ops
      CVE-2026-53009: ice: fix double-free of tx_buf skb
      CVE-2026-53015: erofs: unify lcn as u64 for 32-bit platforms
      CVE-2026-53017: f2fs: fix data loss caused by incorrect use of nat_en=
try flag
      CVE-2026-53018: f2fs: avoid reading already updated pages during GC
      CVE-2026-53024: greybus: raw: fix use-after-free if write is called a=
fter disconnect
      CVE-2026-53025: greybus: raw: fix use-after-free on cdev close
      CVE-2026-53027: fs/ntfs3: fix missing run load for vcn0 in attr_data_=
get_block_locked()
      CVE-2026-53053: iommu/amd: Fix clone_alias() to use the original devi=
ce's devid
      CVE-2026-53070: sctp: disable BH before calling udp_tunnel_xmit_skb()
      CVE-2026-53076: bpf: Fix OOB in pcpu_init_value
      CVE-2026-53083: bpf: Fix RCU stall in bpf_fd_array_map_clear()
      CVE-2026-53102: wifi: mt76: Fix memory leak after mt76_connac_mcu_all=
oc_sta_req()
      CVE-2026-53108: powerpc/64s: Fix unmap race with PMD migration entrie=
s
      CVE-2026-53122: btrfs: fix deadlock between reflink and transaction c=
ommit when using flushoncommit
      CVE-2026-53129: fs/mbcache: cancel shrink work before destroying the =
cache
      CVE-2026-53220: netfilter: revalidate bridge ports
      CVE-2026-53224: sctp: validate embedded INIT chunk and address list l=
engths in cookie
      CVE-2026-53229: net/mlx5e: xsk: Fix DMA and xdp_frame leak on XDP_TX =
xmit failure
      CVE-2026-53230: net/mlx5: Fix slab-out-of-bounds in mlx5_query_nic_vp=
ort_mac_list
      CVE-2026-53232: net: phy: clean the sfp upstream if phy probing fails
      CVE-2026-53237: gpio: mvebu: fix NULL pointer dereference in suspend/=
resume
      CVE-2026-53258: wifi: fix leak if split 6 GHz scanning fails
      CVE-2026-53262: l2tp: pppol2tp: hold reference to session in pppol2tp=
_ioctl()
      CVE-2026-53267: netfilter: nft_ct: bail out on template ct in get eva=
l
      CVE-2026-53272: erofs: fix use-after-free on sbi->sync_decompress
      CVE-2026-53284: btrfs: only release the dirty pages io tree after suc=
cessful writes
      CVE-2026-53292: net: phonet: do not BUG_ON() in pn_socket_autobind() =
on failed bind
      CVE-2026-53297: net: mana: Guard mana_remove against double invocatio=
n
      CVE-2026-53313: drm/amd/display: Avoid NULL dereference in dc_dmub_sr=
v error paths
      CVE-2026-53317: wifi: mt76: mt7921: Place upper limit on station AID
      CVE-2026-53330: drm/amd/display: Fix out-of-bounds read in dp_get_eq_=
aux_rd_interval()
      CVE-2026-53345: KVM: Don't WARN if memory is dirtied without a vCPU w=
hen the VM is dying
      CVE-2026-53353: hsr: Remove WARN_ONCE() in hsr_addr_is_self().
      CVE-2026-53368: f2fs: fix fsck inconsistency caused by incorrect nat_=
entry flag usage
      CVE-2026-53376: drm/amdkfd: Add upper bound check for num_of_nodes
      CVE-2026-53377: drm/msm: always recover the gpu
      CVE-2026-53401: fbdev: omap2: fix use-after-free in omapfb_mmap
      CVE-2026-63825: gcov: use atomic counter updates to fix concurrent ac=
cess crashes
      CVE-2026-63826: fbdev: fix use-after-free in store_modes()
      CVE-2026-63845: drm/amdgpu/jpeg: set no_user_fence for JPEG v4.0 ring
      CVE-2026-63846: drm/amdgpu/jpeg: set no_user_fence for JPEG v3.0 ring
      CVE-2026-63847: drm/amdgpu/jpeg: set no_user_fence for JPEG v2.5 ring
      CVE-2026-63848: drm/amdgpu/jpeg: set no_user_fence for JPEG v2.0 ring
      CVE-2026-63853: drm/amdgpu/vcn: set no_user_fence for VCN v4.0 enc ri=
ng
      CVE-2026-63854: drm/amdgpu/vcn: set no_user_fence for VCN v3.0 enc/de=
c rings
      CVE-2026-63855: drm/amdgpu/vcn: set no_user_fence for VCN v2.5 enc/de=
c rings
      CVE-2026-63856: drm/amdgpu/vcn: set no_user_fence for VCN v2.0 enc/de=
c rings
      CVE-2026-63871: Bluetooth: ISO: Fix data-race on iso_pi fields in hci=
_get_route calls
      CVE-2026-63940: KVM: SEV: Ignore Port I/O requests of length '0'
      CVE-2026-63959: usb: typec: tcpm/tcpci_maxim: validate header NDO aga=
inst RX_BYTE_CNT
      CVE-2026-63962: usb: typec: tcpm: bound altmode_desc[] per iteration =
in svdm_consume_modes()
      CVE-2026-63963: usb: typec: tcpm: validate VDO count in Discover Iden=
tity ACK handlers
      CVE-2026-63974: Bluetooth: hci_sync: Set HCI_CMD_DRAIN_WORKQUEUE duri=
ng device close
      CVE-2026-64006: netfilter: nf_tables: fix dst corruption in same regi=
ster operation
      CVE-2026-64017: blk-mq: pop cached request if it is usable
      CVE-2026-64025: bpf, skmsg: fix verdict sk_data_ready racing with ktl=
s rx
      CVE-2026-64036: cgroup/rstat: validate cpu before css_rstat_cpu() acc=
ess
      CVE-2026-64038: hwmon: (lm90) Stop work before releasing hwmon device
      CVE-2026-64076: netfilter: bridge: eb_tables: close module init race
      CVE-2026-64077: netfilter: ebtables: move to two-stage removal scheme
      CVE-2026-64136: smb: client: protect tc_count increment in smb2_find_=
smb_sess_tcon_unlocked()
      CVE-2026-64138: ksmbd: validate SID in parent security descriptor dur=
ing ACL inheritance
      CVE-2026-64144: Bluetooth: btmtk: fix urb->setup_packet leak in error=
 paths
      CVE-2026-64146: erofs: fix metabuf leak in inode xattr initialization
      CVE-2026-64163: test_kprobes: clear kprobes between test runs
      CVE-2026-64190: net: team: fix NULL pointer dereference in team_xmit =
during mode change
      CVE-2026-64213: hwmon: (lm90) Add lock protection to lm90_alert
      CVE-2026-64305: crypto: qat - protect service table iterations with s=
ervice_lock
      CVE-2026-64319: nvmet-auth: validate reply message payload bounds aga=
inst transfer length
      CVE-2026-64320: nvmet: fix pre-auth out-of-bounds heap read in Discov=
ery Get Log Page
      CVE-2026-64341: USB: iowarrior: fix use-after-free on disconnect race
      CVE-2026-64345: usb: gadget: f_printer: take kref only for successful=
 open
      CVE-2026-64348: usb: free iso schedules on failed submit
      CVE-2026-64388: smb/client: fix chown/chgrp with SMB3 POSIX Extension=
s
      CVE-2026-64389: ksmbd: validate NTLMv2 response before updating sessi=
on key
      CVE-2026-64391: ksmbd: use opener credentials for ADS I/O
      CVE-2026-64392: ksmbd: use opener credentials for delete-on-close
      CVE-2026-64400: ksmbd: prevent path traversal bypass by restricting c=
aseless retry
      CVE-2026-64424: netpoll: fix a use-after-free on shutdown path
      CVE-2026-64463: usb: typec: tcpci_rt1711h: unregister TCPCI port with=
 devres
      CVE-2026-64481: ALSA: hda/cs35l41: Fix firmware load work teardown
      CVE-2026-64556: perf/core: Detach event groups during remove_on_exec
      CVE-2026-68081: KVM: nVMX: Put vmcs12 pages if nested VM-Enter fails =
due to invalid guest state
      CVE-2026-68083: ksmbd: fix path resolution in ksmbd_vfs_kern_path_cre=
ate
      CVE-2026-68098: ksmbd: bound DACL dedup walk to copied ACEs
      CVE-2026-68102: drm/amdgpu: fix aperture mapping leak
      CVE-2026-68118: tcp: challenge ACK for non-exact RST in SYN-RECEIVED
      CVE-2026-68185: LoongArch: Move jump_label_init() before parse_early_=
param()
      CVE-2026-68203: media: vivid: fix cleanup bugs in vivid_init()
      CVE-2026-68233: drm/vc4: Shut down BO cache timer before teardown
      CVE-2026-68238: drm/amdgpu: Release VFCT ACPI table reference
      CVE-2026-68241: drm/i915/mst: limit DP MST ESI service loop
      CVE-2026-68242: drm/i915/gt: Fix NULL deref on sched_engine alloc fai=
lure
      CVE-2026-68247: drm/i915/bios: range check LFP Data Block panel_type2
      CVE-2026-68258: drm/amdkfd: Check bounds on CRIU restore queue type a=
nd mqd size
      CVE-2026-68273: drm/amdgpu: Fix context pstate override handling
      CVE-2026-68290: rds: tcp: unregister sysctl before tearing down liste=
n socket
      CVE-2026-68293: net/mlx5: Fix MCIA register buffer overflow on 32 dwo=
rd reads
      CVE-2026-68303: drm/vc4: hvs/v3d: Fix null dereference in unbind
      CVE-2026-68312: cifs: fix cifsFileInfo leak on kmalloc failure in def=
erred close drain paths
      CVE-2026-68323: tipc: serialize udp bearer replicast list updates
      CVE-2026-68329: iommu/amd: Wait for completion instead of returning e=
arly in iommu_completion_wait()
      CVE-2026-68381: ksmbd: pin conn during async oplock break notificatio=
n
      CVE-2026-68396: scsi: core: wake eh reliably when using scsi_schedule=
_eh
      CVE-2026-68399: bpf: Fix UAF in sock clone early bailouts
      CVE-2026-68401: firmware: arm_ffa: Fix out-of-bound writes in ffa_set=
up_and_transmit()
      CVE-2026-68404: wifi: cfg80211: use wiphy work for socket owner autod=
isconnect
      CVE-2026-68408: wifi: cfg80211: convert pmsr_free_wk to wiphy_work to=
 fix deadlock
      CVE-2026-68409: wifi: mac80211: defer link RX stats percpu free to RC=
U
      CVE-2026-68416: mtd: fix double free and WARN_ON in add_mtd_device() =
error paths
      CVE-2026-68418: RDMA/irdma: Prevent user-triggered null deref on QP c=
reate
      CVE-2026-68426: xfrm: fix stale skb->prev after async crypto steals a=
 GSO segment
      CVE-2026-68435: LoongArch: Fix address space mismatch in kexec comman=
d line lookup
      CVE-2026-68441: net/sched: Handle TC_ACT_REDIRECT from qdisc filter c=
hains
      CVE-2026-68445: drm/vc4: Prevent shader BO mappings from becoming wri=
table
      CVE-2026-68448: ovl: check access to copy_file_range source with src =
mounter creds
      CVE-2026-68449: ata: sata_dwc_460ex: fix infinite loop in NCQ tag com=
pletion bit-scanning
      CVE-2026-68453: s390/zcrypt: Fix buffer over-read in cca_cipher2protk=
ey
      CVE-2026-68471: wifi: ieee80211: validate MLE common info length
      CVE-2026-72007: pmdomain: imx: Fix i.MX8MP VC8000E power up sequence
      CVE-2026-72009: pmdomain: imx93-blk-ctrl: Extract PHY as shared domai=
n for DSI/CSI
      CVE-2026-72028: riscv: probes: save original sp in rethook trampoline
      CVE-2026-72098: dm-verity: fix buffer overflow in FEC calculation
      CVE-2026-72106: dm-ioctl: fix a possible overflow in list_version_get=
_info
      CVE-2026-72130: nvmet-auth: reject short AUTH_RECEIVE buffers
      CVE-2026-72144: platform/x86: dell-laptop: fix missing cleanups in in=
it error path
      CVE-2026-72147: dmaengine: dw-edma-pcie: Reject devices without drive=
r data
      CVE-2026-72162: ocfs2: fix UBSAN array-index-out-of-bounds in ocfs2_s=
um_rightmost_rec
      CVE-2026-72198: ntfs: reject non-resident records for resident-only a=
ttributes
      CVE-2026-72200: ntfs: detect mapping-pairs LCN accumulator overflow
      CVE-2026-72203: ntfs: skip extent mft records in writeback to prevent=
 deadlock
      CVE-2026-72210: ntfs: fix off-by-one in mapping pairs decoding bounds=
 checks
      CVE-2026-72213: mm/hugetlb: fix hugetlb cgroup rsvd charge/uncharge m=
ismatch
      CVE-2026-72254: netfilter: nft_fib: reject fib expression on the netd=
ev egress hook
      CVE-2026-72288: KVM: arm64: vgic: Handle race between interrupt affin=
ity change and LPI disabling
      CVE-2026-72320: netfilter: nft_lookup: fix catchall element handling =
with inverted lookups
      CVE-2026-72321: ipv4: igmp: Fix potential memory leaks in igmp_mod_ti=
mer() and igmp_stop_timer()
      CVE-2026-72325: perf/x86/amd/core: Avoid enabling BRS from the SVM re=
load path
      CVE-2026-72329: net/liquidio: drop cached VF pci_dev LUT
      CVE-2026-72336: Bluetooth: 6lowpan: hold L2CAP conn across debugfs co=
ntrol
      CVE-2026-72337: Bluetooth: 6lowpan: avoid untracked enable work
      CVE-2026-72338: net/sched: act_pedit: fix TOCTOU heap OOB write in tc=
 offload
      CVE-2026-72341: net/mlx5e: Fix publication race for priv->channel_sta=
ts[]
      CVE-2026-72375: afs: Fix reinitialisation of the inode, in particular=
 ->lock_work
      CVE-2026-72379: fs: refuse O_TMPFILE creation with an unmapped fsuid =
or fsgid
      CVE-2026-72380: xen/pvcalls: bound backend response req_id before ind=
exing rsp[]
      CVE-2026-72382: ksmbd: reject undersized DACLs before parsing ACEs
      CVE-2026-72383: sctp: fix addr_wq_timer race in sctp_free_addr_wq()
      CVE-2026-72398: sctp: add INIT verification after cookie unpacking
      CVE-2026-72404: tipc: fix UAF in cleanup_bearer() due to premature ds=
t_cache_destroy()
      CVE-2026-72405: net: udp_tunnel: prevent double queueing in udp_tunne=
l_nic_device_sync
      CVE-2026-72416: netfilter: nft_compat: ebtables emulation must reject=
 non-bridge targets
      CVE-2026-72420: md/raid5: avoid R5_Overlap races while breaking strip=
e batches
      CVE-2026-72423: bpf: Guard conntrack opts error writes
      CVE-2026-72438: md/raid10: fix writes_pending and barrier reference l=
eaks on discard failures
      CVE-2026-72439: md/raid10: fix writes_pending leak on write request f=
ailures
      CVE-2026-72440: md/raid1: fix writes_pending and barrier reference le=
aks on write failures
      CVE-2026-72470: fs/ntfs3: resize log->one_page_buf when adopting on-d=
isk page size
      CVE-2026-72472: nfs: use nfsi->rwsem to protect traversal of the file=
 lock list
      CVE-2026-72488: soundwire: fix bug in sdw_add_element_group_count fou=
nd by syzkaller
      CVE-2026-72494: RDMA/irdma: Replace waitqueue and flag with completio=
n
      CVE-2026-74257: sockmap: Fix use-after-free in udp_bpf_recvmsg()
      CVE-2026-74261: ALSA: seq: avoid stale FIFO cells during resize
      CVE-2026-74264: net: watchdog: fix refcount tracking races
      CVE-2026-74269: bnxt: fix head underflow on XDP head-grow
      CVE-2026-74278: ALSA: seq: Fix kernel heap address leak in bounce_err=
or_event()
      CVE-2026-74291: ASoC: topology: Check PCM and DAI name strings before=
 use
      CVE-2026-74302: Bluetooth: hci_core: Fix UAF in hci_unregister_dev()
      CVE-2026-74307: ext4: validate donor file superblock early in EXT4_IO=
C_MOVE_EXT
      CVE-2026-74308: ext4: fix kernel BUG in ext4_write_inline_data_end
      CVE-2026-74317: ixgbe: do not configure xps for XDP queues
      CVE-2026-74318: btrfs: fix deadlock cloning inline extent when using =
flushoncommit
      CVE-2026-74338: bpf: Reject sleepable BPF_LSM_CGROUP programs at load=
 time
      CVE-2026-74345: RDMA/siw: Fix endpoint/socket association handling
      CVE-2026-74347: netfilter: cttimeout: detach dataplane timeout policy=
 and repurpose refcount
      CVE-2026-74350: ocfs2: validate fast symlink target during inode read
      CVE-2026-74356: vhost: fix vhost_get_avail_idx for a non empty ring
      CVE-2026-74386: nvmet-tcp: fix page fragment cache leak in error path
      CVE-2026-74388: ALSA: seq: oss: Fix UAF at handling events with embed=
ded SysEx data
      CVE-2026-74389: RDMA/hns: Fix log flood after cmd_mbox failure
      CVE-2026-74391: tracing: Bound synthetic-field strings with seq_buf
      CVE-2026-74397: IB/mlx5: Fix transport-domain rollback and initialize=
 lb mutex earlier
      CVE-2026-74401: dlm: fix add msg handle in send_queue ordered
      CVE-2026-74405: OPP: Fix race between OPP addition and lookup
      CVE-2026-74407: wifi: ath11k: cancel SSR work items during PCI shutdo=
wn
      CVE-2026-74417: drm/radeon: fix integer overflow in radeon_align_pitc=
h()
      CVE-2026-74445: drm/vmwgfx: reject DX_BIND_QUERY without a DX context
      CVE-2026-74466: s390/zcrypt: Close speculative mem read possibility
      CVE-2026-74527: octeontx2-af: Block VFs from clobbering special CGX P=
KIND state
      CVE-2026-74537: Bluetooth: ISO: hold sk properly in iso_conn_ready
      CVE-2026-74543: net: udp_tunnel: fix memory leak in udp_tunnel_nic_un=
register()
      CVE-2026-74544: net/sched: cls_u32: validate offshift to prevent shif=
t-out-of-bounds
      CVE-2026-74571: btrfs: skip global block reserve accounting for rescu=
e mounts
      CVE-2026-74599: mm/ptdump: always stabilise against page table freein=
g using init_mm
      CVE-2026-74600: mm/page_table_check: skip special zero mappings
      CVE-2026-74611: tls: rx: restore msg_iter before TLS 1.3 optimistic r=
etry
      CVE-2026-74684: net: tap: set skb->dev before parsing virtio net head=
er in tap_get_user_xdp()
      CVE-2026-74687: watchdog: at91sam9_wdt: prevent timer rearm during te=
ardown
      CVE-2026-74690: s390/ism: Fix UAF of sba and ieq during ism_dev_exit(=
)
      CVE-2026-74695: netfilter: nf_flow_table: drop existing skb dst befor=
e skb_dst_set_noref()
      CVE-2026-74700: net/sched: cls_api: Always acquire rtnl_lock when des=
troying locked classifiers
      CVE-2026-74713: vhost_iotlb: bound map allocation in add_range
      CVE-2026-74715: bpf: Fix netns reference imbalance in conntrack kfunc=
s
      CVE-2026-74723: btrfs: lzo: reject inline extents without valid heade=
rs
      CVE-2026-74729: soc: aspeed: lpc-snoop: Fix usercopy overflow in snoo=
p_file_read
      CVE-2026-74733: gpio: pca953x: fix pca953x_irq_bus_sync_unlock regmap=
 lock
      CVE-2026-74735: l2tp: fix tunnel and session refcount leak on seq_fil=
e release
      CVE-2026-74740: net/sched: act_api: fix TOCTOU NULL deref on a->goto_=
chain
      CVE-2026-74747: ipvs: revalidate ihl to prevent out-of-bounds access
      CVE-2026-74754: scsi: core: pair EH runtime PM get and put
      CVE-2026-80526: ASoC: tas2562: Validate values for volume writes
      CVE-2026-80551: s390/vfio_ccw: Ensure first IDAW remains constant
      CVE-2026-80554: s390/vfio_ccw: Limit the number of channel program se=
gments
      CVE-2026-80576: drm/amdgpu: reject oversized IBs with per-ring packet=
 limits
      CVE-2026-80587: mptcp: avoid combining some incoming suboptions
      CVE-2026-80602: perf/x86/amd/lbr: Fix kernel address leakage
      CVE-2026-80611: ACPI: processor_idle: Mark LPI enter functions as __c=
puidle
      CVE-2026-80616: ieee802154: Avoid calling WARN_ON() on -ENOMEM in cfg=
802154_switch_netns()
      CVE-2026-80623: coresight: ete: Always save state on power down
      CVE-2026-80628: ALSA: seq: oss: Serialize readq reset state with q->l=
ock
      CVE-2026-80629: octeontx2-af: npc: Fix size of entry2cntr_map
      CVE-2026-80631: btrfs: lzo: reject compressed segment that overflows =
the compressed input
      CVE-2026-80634: netfilter: flowtable: avoid num_encaps underflow on b=
ridge VLAN untag
      CVE-2026-80637: netfilter: synproxy: fix unaligned memory access in t=
imestamp adjustment
      CVE-2026-80643: EDAC/igen6: Fix call trace due to missing release()
      CVE-2026-80650: media: atomisp: gc2235: fix UAF and memory leak
      CVE-2026-80653: scsi: hisi_sas: Add slave_destroy interface for v3 hw
      CVE-2026-80654: soc: xilinx: Shutdown and free rx mailbox channel
      CVE-2026-80668: netfilter: nf_conntrack_expect: use conntrack GC to r=
eap expectations
      CVE-2026-80694: net: ethernet: mtk_eth_soc: pass eth to mtk_handle_ir=
q_rx in poll_controller
      CVE-2026-80695: hwmon: (sht3x) Fix unaligned accesses
      CVE-2026-80698: dmaengine: idxd: fix double free of wq, engine, and g=
roup structs
      CVE-2026-80710: s390/dasd: Fix undersized format-check buffer
      CVE-2026-80729: mm/huge_memory: initialise workingset state before fo=
lio split
      CVE-2026-80738: bpf: Check sk_state before sk_protocol in bpf_tcp_*_s=
yncookie
      CVE-2026-80739: net/mlx5e: TC, Check if flow is PEER before acquiring=
 devcom lock
      CVE-2026-80747: drm/amdkfd: Add bounds check for CRAT subtype length
      CVE-2026-80755: selinux: reject a permission value exceeding the clas=
s permission count
      CVE-2026-80761: Bluetooth: ISO: zero the sockaddr before returning it=
 in getname
      CVE-2026-80771: HID: nintendo: register input device after capabiliti=
es are set
      CVE-2026-80786: fbdev: Wrap user-invoked calls to fb_set_var() in hel=
per
      CVE-2026-80836: crypto: virtio - bound the akcipher result length
      CVE-2026-80837: netfilter: nf_tables: don't queue packet path object =
notifications
      CVE-2026-80841: net/packet: defer vmalloc TX_RING free until skbs fin=
ish
      CVE-2026-80847: tcp: clamp route advmss to TCP_MIN_MSS
      CVE-2026-80851: gtp: serialize PDP context updates
      CVE-2026-80861: usb: xhci: bail out of setup if the controller is ina=
ccessible
      CVE-2026-80864: RDMA/rxe: Fix responder UAF on IB_QP_MAX_DEST_RD_ATOM=
IC modify_qp
      CVE-2026-80866: tipc: avoid busy looping in tipc_exit_net()
      CVE-2026-80883: drm/tegra: gr2d/gr3d: Initialize address register map=
 before HOST1X client is registered
      CVE-2026-80884: ntb: Store original DMA address for future release
      CVE-2026-80905: net: tap: fix wrong transport_header when sending VLA=
N-tagged frame
      CVE-2026-80907: drm/amdgpu: Fix UVD dpb min size calculation for H264
      CVE-2026-80925: vlan: fix skb_under_panic and races when toggling HW =
VLAN offload
      CVE-2026-80937: wifi: mt76: mt7915: bound the device EEPROM address b=
efore the EFUSE copy
      CVE-2026-80947: wifi: rtl8xxxu: fix use-after-free from rx_urb_wq on =
stop
      CVE-2026-80948: wifi: iwlwifi: dvm: fix memory leak in iwl_op_mode_dv=
m_start()
      CVE-2026-80974: mfd: sm501: Fix potential memory leaks during remove
      CVE-2026-80980: net/smc: stop killed, freed and out_of_sync sharing a=
 byte
      CVE-2026-80989: net: thunderbolt: Mark the connection down when bring=
ing it up fails
      CVE-2026-80990: net: thunderbolt: Release the Rx HopID that was hande=
d out on mismatch
      CVE-2026-80991: net: ravb: serialize PTP clock teardown
      CVE-2026-80996: net: l2tp: do not propagate multicast notification er=
rors
      CVE-2026-81016: platform/x86/amd/pmc: Propagate SMU errors and valida=
te S2D address
      CVE-2026-89437: platform/x86: int1092: Fix potential memory leak in s=
ar_probe()
      CVE-2026-89441: mmc: via-sdmmc: cancel card-detect work on remove
      CVE-2026-89448: iommu/vt-d: Force requesting ACS when tboot is enable=
d
      CVE-2026-89452: iommu/msm: Unwind probe state on registration failure
      CVE-2026-89462: power: supply: max17040: propagate register read erro=
rs
      CVE-2026-89465: power: supply: rt9455: quiesce delayed work before te=
ardown
      CVE-2026-89468: power: supply: lp8788-charger: fix use-after-free on =
remove
      CVE-2026-89472: power: supply: charger-manager: register regulators b=
efore exposing sysfs
      CVE-2026-89484: lockd: fix NULL dereference on lockowner allocation f=
ailure
      CVE-2026-89492: ocfs2: validate directory-index entry counts when rea=
ding metadata
      CVE-2026-89520: sched/core: Make core-sched flips wait for in-flight =
selections
      CVE-2026-89526: svcrdma: Validate Read chunk positions before reconst=
ruction
      CVE-2026-89527: svcrdma: Use svc_xprt_put to free listener on create =
failure
      CVE-2026-89528: svcrdma: Reject Read lists that exceed the page budge=
t
      CVE-2026-89530: svcrdma: Reject inline replies that overflow the pull=
-up buffer
      CVE-2026-89531: svcrdma: Reject connection when transport allocation =
fails
      CVE-2026-89537: SUNRPC: Reject short RFC 4121 MIC tokens in gss_krb5_=
verify_mic_v2
      CVE-2026-89539: SUNRPC: reject duplicate CREDS_VALUE options
      CVE-2026-89543: sunrpc: fix use-after-free in __rpc_clnt_handle_event=
 and __rpc_clnt_remove_pipedir
      CVE-2026-89544: SUNRPC: fix gssx_dec_option_array error path bugs
      CVE-2026-89545: sunrpc: defer rq_argp and rq_resp free until after RC=
U grace period
      CVE-2026-89550: SUNRPC: svcauth_gss: enforce krb5 token minimum lengt=
h
      CVE-2026-89552: params: fix charp corruption on allocation failure
      CVE-2026-89553: nouveau/gem: reserve the bo in the info ioctl around =
the vma lookup
      CVE-2026-89561: ipv6: rpl: fix NULL dereference of idev in ipv6_rpl_s=
rh_rcv()
      CVE-2026-89564: ip: orphan prefetched skbs before multicast forwardin=
g
      CVE-2026-89574: dm array: validate array block headers on read
      CVE-2026-89580: bpf: Disable preemption in __bpf_get_stack
      CVE-2026-89598: fbdev: ssd1307fb: defer I2C transfers from damage cal=
lbacks
      CVE-2026-89601: ext2: Fix lost inode updates for IS_SYNC inodes
      CVE-2026-89610: ntfs: verify run length exceeding volume boundary
      CVE-2026-89611: ntfs: validate non-resident attribute offsets
      CVE-2026-89622: HID: mcp2221: clear rxbuf after I2C/SMBus transfer co=
mpletes
      CVE-2026-89625: HID: sony: fix UAF of ghl_poke_timer / ghl_urb at dri=
ver unbind
      CVE-2026-89631: smb: client: reject a tree connect response whose byt=
e count is too small
      CVE-2026-89633: smb: client: fix OOB read/write from unvalidated Data=
Offset in coalesce_t2()
      CVE-2026-89638: smb: client: clear setuid/setgid bit on write with ci=
fsacl/modefromsid/posix extensions
      CVE-2026-89642: cifs: call pagecache_isize_extended() in cifs_setsize=
() when extending
      CVE-2026-89644: btrfs: fix extent map leak in NOCOW direct I/O write
      CVE-2026-89645: btrfs: drop recovered reloc root refs on recovery fai=
lure
      CVE-2026-89647: ceph: do not repeat ceph_trim_dentries() if no progre=
ss possible
      CVE-2026-89648: ceph: cap delegated inode count in ceph_parse_deleg_i=
nos()
      CVE-2026-89652: ceph: bound copied dentry name length in NFS export g=
et_name
      CVE-2026-89654: ceph: fix UAF in check_new_map() on session freed dur=
ing unlock
      CVE-2026-89659: NFSD: Prevent client use-after-free during delegation=
 revoke
      CVE-2026-89666: nfsd: reject out-of-range nseconds in NFSv3 SETATTR a=
nd create ops
      CVE-2026-89671: nfsd: gate nfs3 setacl by argp->mask
      CVE-2026-89672: nfsd: gate nfs2 setacl by argp->mask
      CVE-2026-89676: nfsd: fix stale s2s_cp_stateids IDR entry for async C=
OPY
      CVE-2026-89680: nfsd: fix nfsd_file leak on inter-server COPY setup f=
ailure
      CVE-2026-89682: nfsd: fix fcache_disposal UAF by inlining dispose sta=
te into nfsd_net
      CVE-2026-89685: nfsd: fix clock domain mismatch in clients_still_recl=
aiming()
      CVE-2026-89686: nfsd: fix BUG_ON in nfsd4_alloc_layout_stateid on rac=
ing delegation revoke
      CVE-2026-89693: nfsd: check nfsd4_acl_to_attr() return value in nfsd4=
_create()
      CVE-2026-89702: nfsd: size fh_verify server sockaddr slot by xpt_loca=
llen
      CVE-2026-89707: nfsd: release path refs on follow_down() error
      CVE-2026-89709: lockd, nfsd: RCU-protect nlmsvc_ops dispatch
      CVE-2026-89713: NFSD: check truncate permission under inode lock
      CVE-2026-89718: zram: fix out-of-bounds access in writeback_store()
      CVE-2026-89719: zram: fix out-of-bounds access in read_block_state()
      CVE-2026-89738: usb: gadget: at91_udc: drain polled-VBUS timer/work b=
efore udc is freed
      CVE-2026-89740: serial: imx: serialize imx_uart_ports[] lifetime
      CVE-2026-89757: mm/mglru: fix and remove redundant unevictable folio =
handling
      CVE-2026-89759: mm/kmemleak: avoid soft lockup when scanning task sta=
cks
      CVE-2026-89761: apparmor: fix out-of-bounds write when null terminati=
ng a label vec
      CVE-2026-89762: apparmor: fix cred UAF caused by begin_current_label_=
crit_section()
      CVE-2026-89763: KEYS: trusted: Fix TPM teardown ordering
      CVE-2026-89788: ksmbd: fix tree connection use-after-free in smb2_tre=
e_connect()
      CVE-2026-89794: ksmbd: zero pipe read compound padding
      CVE-2026-89795: PCI: Allow per function PCI slots to fix slot reset o=
n s390
      CVE-2026-89799: bpf: Disable preemption in bpf_get_stackid
      CVE-2026-89803: drm/nouveau: unsubscribe the channel-kill event befor=
e the fence context
      CVE-2026-89808: drm/amdkfd: Fix the case that vm range is hole at svm=
_migrate_copy_to_vram
      CVE-2026-89810: drm/amdkfd: Fix error path at svm_migrate_copy_to_ram
      CVE-2026-89811: drm/amdkfd: Add TLB flush after MES queue eviction/su=
spension
      CVE-2026-89813: drm/amdgpu: force complete the KIQ ring fences on res=
et
      CVE-2026-89832: f2fs: fix to clear dirty flag on folio in error path
      CVE-2026-89833: f2fs: fix to avoid potential deadloop in f2fs_fsync_n=
ode_pages()
      CVE-2026-89834: f2fs: fix to migrate all curseg types during free_seg=
ment_range
      CVE-2026-89835: f2fs: avoid NULL checkpoint thread access in sysfs
      CVE-2026-89837: f2fs: fix dentry folio leak in find_in_level
      CVE-2026-89838: f2fs: limit recovery filename logging to stored lengt=
h
      CVE-2026-89840: f2fs: validate MOVE_RANGE destination size
      CVE-2026-89848: scsi: qla2xxx: Quiesce response IRQ before freeing re=
quest queue
      CVE-2026-89859: scsi: qla2xxx: Zero dport diagnostics buffer to avoid=
 info leak
      CVE-2026-89860: scsi: qla2xxx: Initialize NVMe abort_work once at sub=
mission
      CVE-2026-89884: media: platform: mtk-mdp3: fix NULL deref on failed S=
CP lookup
      CVE-2026-89912: KVM: arm64: vgic-its: Don't dereference a NULL collec=
tion on ITT save
      CVE-2026-89920: KVM: s390: Fix memory corruption by not reinjecting C=
K machine checks
      CVE-2026-89921: KVM: s390: Zero initialize data structures for inject=
_pfault_token
      CVE-2026-89933: iio: pressure: dps310: fix NULL pointer dereference o=
n ACPI probe
      CVE-2026-89934: iio: light: ltrf216a: fix runtime PM reference leak i=
n error path
      CVE-2026-89944: ASoC: hdac_hda: Fix hlink refcount leak on component =
registration failure
      CVE-2026-89955: s390/vfio-ap: Fix NULL deref in status_show() during =
queue probe
      CVE-2026-89956: s390/vfio-ap: Fix missing lock required to access lis=
t of ap_matrix_mdev objects
      CVE-2026-89958: s390/vfio-ap: Fix dereference matrix_mdev->kvm withou=
t checking for NULL
      CVE-2026-89960: s390/vfio-ap: fix stale pqap_hook pointer on error in=
 vfio_ap_mdev_set_kvm()
      CVE-2026-89962: powerpc/kexec_file: Prevent kexec range truncation
      CVE-2026-89972: nvme: add missing SRCU grace period in error path
      CVE-2026-89975: nvme-fabrics: fix DHCHAP secret leak on parse failure
      CVE-2026-89987: mm/huge_memory: transfer the pmd dirty bit to the fol=
io on zap
      CVE-2026-89995: dma-direct: return struct page from dma_direct_alloc_=
from_pool()
      CVE-2026-89996: dma-buf: dma-heap: don't publish fd before copy_to_us=
er() succeeds
      CVE-2026-90002: ftrace: Take trace_array reference before accessing i=
ts ftrace_ops
      CVE-2026-90013: tracing: Take trace_array reference when opening opti=
ons file
      CVE-2026-90016: staging: rtl8723bs: fix OOB read in rtw_restruct_wmm_=
ie()
      CVE-2026-90021: usb: gadget: f_midi: initialize work in f_midi_alloc(=
)
      CVE-2026-90023: usb: gadget: f_mass_storage: fix null pointer derefer=
ence in fsg_common_set_num_buffers()
      CVE-2026-90029: usb: storage: realtek_cr: fix use-after-free on disco=
nnect
      CVE-2026-90037: NFSD: Prevent client use-after-free during close_lru =
reaping
      CVE-2026-90041: HID: sony: clean up device list on probe failure
      CVE-2026-90044: usb: gadget: f_fs: Fix Use-After-Free in AIO error pa=
th
      CVE-2026-90045: USB: gadget: ffs: fix mm lifetime handling
      CVE-2026-90048: fs/ntfs3: fix slab-out-of-bounds write in ni_create_a=
ttr_list()
      CVE-2026-90061: netfilter: nf_tables: skip double clone set expressio=
ns on element insert
      CVE-2026-90066: samples/ftrace: Fix kthread_stop() on ERR_PTR in ftra=
ce-direct-multi-modify
      CVE-2026-90076: net/sched: fq: add overflow bounds to quantum and ini=
tial quantum
      CVE-2026-90083: net/sched: act_ife: Only operate on Ethernet frames
      CVE-2026-90084: octeontx2-vf: fix workqueue and netdev race in probe/=
remove
      CVE-2026-90087: Bluetooth: do not leak an hci_conn when a second LE c=
onnect is rejected
      CVE-2026-90093: Bluetooth: L2CAP: access chan->conn safely in get/set=
sockopt
      CVE-2026-90097: Drivers: hv: vmbus: Skip VMBus module cleanup for non=
-nested root partition
      CVE-2026-90099: net/sched: account classifier filter allocations to m=
emcg
      CVE-2026-90104: NFSv4.1: zero referring call lists before decoding
      CVE-2026-90105: vxlan: fix reading neigh ha
      CVE-2026-90106: net: bridge: arp/nd proxy: fix reading neigh ha
      CVE-2026-90109: net: sched: fix 32-bit backlog wrap in gred, bfifo an=
d plug enqueue
      CVE-2026-90111: ip6mr: do not clone dst in ip6mr_cache_report()
      CVE-2026-90112: net: qlcnic: validate unified ROM sections before loa=
ding
      CVE-2026-90116: ALSA: mtpav: shut down output timer before card teard=
own
      CVE-2026-90125: smb: client: fix request buffer leak in smb2_new_read=
_req()
      CVE-2026-90135: net: add missing ref_tracker_dir_exit() to alloc_netd=
ev_mqs()
      CVE-2026-90138: vsock: don't check the listener's sk_err in vsock_acc=
ept()
      CVE-2026-90139: fuse: check for NULL root inode in fuse_fill_super_su=
bmount
      CVE-2026-90146: bpf, xdp: move offload check into dev_xdp_install()
      CVE-2026-90148: NFSv4: Fix incorrect argument passed to nfs4_delete_l=
ease() in nfs4_add_lease()
      CVE-2026-90149: NFSv4/flexfiles: fix NULL dereference for NFSv4.0 dat=
a servers
      CVE-2026-90150: pnfs/blocklayout: Fix device leaks on parse failure
      CVE-2026-90152: smb/server: fix session leak in ksmbd_session_registe=
r()
      CVE-2026-90153: ksmbd: bound smb_check_perm_dacl() ACE walks by DACL =
size
      CVE-2026-90155: ksmbd: detach blocked lock requests before freeing
      CVE-2026-90156: ksmbd: safely discard unregistered deferred locks
      CVE-2026-90161: erofs: fix interlaced ztailpacking pclusters
      CVE-2026-90162: ksmbd: defer publishing granted locks to prevent UAF/=
double-free race
      CVE-2026-90166: smb/server: fix null-ptr-deref in ksmbd_ipc_tree_conn=
ect_request()
      CVE-2026-90167: ksmbd: serialize oplock close with pending break owne=
rship
      CVE-2026-90169: ksmbd: free preauth sessions on connection teardown
      CVE-2026-90174: ksmbd: fix slab-out-of-bounds read in ksmbd_alloc_use=
r()
      CVE-2026-90179: apparmor: fix deadlock in complain-mode change_hat
      CVE-2026-90182: blk-iocost: clear delay state when freeing policy dat=
a
      CVE-2026-90183: blk-iolatency: clear delay state when freeing policy =
data
      CVE-2026-90187: null_blk: free zones array on device power-off
      CVE-2026-90200: fs/ntfs3: fix integer overflow in MFT cluster validat=
ion
      CVE-2026-90204: ocfs2: validate DIO orphan slot during inode read
      CVE-2026-90205: ocfs2: validate orphan slot during inode read
      CVE-2026-90206: nvmet: fix max_qid race between configfs and controll=
er allocation
      CVE-2026-90208: clocksource/drivers/samsung_pwm: Switch to raw_spinlo=
ck_t type
      CVE-2026-90213: firewire: core: fix memory leak in error path of buil=
d_tree()
      CVE-2026-90220: ALSA: seq: Don't leak the extension cell pointer in t=
he bounce payload
      CVE-2026-90229: nvme-apple: Destroy the admin queue on removal
      CVE-2026-90232: amt: Don't support cross-netns setup.
      CVE-2026-90234: NFS: Return a delegation the client fails to record
      CVE-2026-90235: sunrpc: xprtsock: annotate shared socket callbacks wi=
th READ_ONCE/WRITE_ONCE
      CVE-2026-90247: bpf: Fix mmap_lock leak in irq_work path
      CVE-2026-90250: bpf, cgroup: Fix storage null-ptr-deref after replaci=
ng prog
      CVE-2026-90259: btrfs: qgroup: fix a wrong length calculation in qgro=
up_free_reserved_data()
      CVE-2026-90263: btrfs: check if root is readonly when setting posix a=
cl
      CVE-2026-90264: btrfs: always wait for ordered extents to avoid OE ra=
ces
      CVE-2026-90265: btrfs: defrag: fix deadlock between defrag and delall=
oc space reservation
      CVE-2026-90267: scsi: sd: Fix special_vec mempool leak when scsi_allo=
c_sgtables() fails
      CVE-2026-90273: coresight: etm4x: missing cscfg_csdev_disable_active_=
config() in perf enable
      CVE-2026-90289: drm/amd/display: Resize MST HDCP per-connector arrays=
 to 32
      CVE-2026-90300: bpf: Clear buf on error in __bpf_get_task_stack
      CVE-2026-90301: ocfs2: o2hb: quiesce negotiate handlers and timeout w=
ork
      CVE-2026-90308: RDMA/erdma: Hold QP references for AE and CM processi=
ng
      CVE-2026-90311: thermal: hwmon: Remove hwmon class device along with =
its parent
      CVE-2026-90313: bpf, cgroup: Fix invalid storage access after __cgrou=
p_bpf_attach failed
      CVE-2026-90322: ocfs2/cluster: keep heartbeat local node stable
      CVE-2026-90328: HID: steam: Reject short reads
      CVE-2026-90330: HID: logitech-hidpp: Fix FF device cleanup on init fa=
ilure
      CVE-2026-90335: tty: skip cdev_del() when no cdev is registered
      CVE-2026-90336: serial: core: clear freed pointers on uart_register_d=
river() failure
      CVE-2026-90337: serial: core: do fallible allocations before the cons=
ole can be registered
      CVE-2026-90343: wifi: cfg80211: stop PMSR before P2P and NAN teardown
      CVE-2026-90345: wifi: brcmfmac: fix P2P action frame handling without=
 device vif
      CVE-2026-90346: wifi: nl80211: clean up color-change beacon data on e=
rrors
      CVE-2026-90347: arm64: ptrace: Keep 'orig_x0' in-sync with x0 on sysc=
all entry
      CVE-2026-90358: bpf, x86: Fix trampoline stack size for 128-bit argum=
ents
      CVE-2026-90365: wifi: mt76: cancel reset and rc work on device unregi=
ster
      CVE-2026-90368: wifi: mt76: mt7915: unwind state on add_interface fai=
lure
      CVE-2026-90375: wifi: mt76: fix non-AQL packet accounting for MLO sta=
tions
      CVE-2026-90383: misc: sgi-gru: remove interrupt-context page-table wa=
lks
      CVE-2026-90385: md/raid1: create serial pool adding rdev to array wit=
h serialize_policy=3D1
      CVE-2026-90392: bpf: Fix potential UAF when reading bpf link info
      CVE-2026-90398: wifi: ath11k: fix stride mismatch in mac_phy_caps_par=
se()
      CVE-2026-90407: wifi: ath11k: fix overreads in ath11k_wmi_process_csa=
_switch_count_event()
      CVE-2026-90410: spi: davinci: switch to managed controller allocation
      CVE-2026-90417: RDMA/cxgb4: Fix dereg_skb leak and double free in wri=
te_tpt_entry()
      CVE-2026-90418: nilfs2: fix BUG in nilfs_copy_dirty_pages() on dirty =
state mismatch
      CVE-2026-90421: PCI: Fix UAF when probe runs concurrent to dyn ID rem=
oval
      CVE-2026-90433: spi: oc-tiny: switch to managed controller allocation
      CVE-2026-92480: scsi: ufs: core: Validate string descriptors
      CVE-2026-92482: pinctrl: mediatek: use devm_gpiochip_add_data() for G=
PIO chip
      CVE-2026-92485: bpf: Fix WARNING in bpf_tracing_link_release
      CVE-2026-92488: RDMA/erdma: complete object teardown when the destroy=
 command fails
      CVE-2026-92490: firmware: arm_scmi: Unrequest devices if driver regis=
tration fails
      CVE-2026-92503: ext4: fix ABBA deadlock in ext4_xattr_inode_cache_fin=
d()
      CVE-2026-92506: firmware: arm_scmi: Fix requested device removal race
      CVE-2026-92520: bpf: Zero queue and stack outputs on lock failure
      CVE-2026-93042: dmaengine: dw-edma: Terminate all descriptors without=
 callbacks
      CVE-2026-93058: drm/msm: Only fini scheduler after successful init
      CVE-2026-93062: wifi: iwlwifi: guard against division by zero in iwl_=
dbg_tlv_alloc_fragments
      CVE-2026-93081: firmware: arm_scmi: Fix SCMI device destroy lifetimes
      CVE-2026-93084: firmware: arm_scmi: Drop handle on protocol bind fail=
ures
      CVE-2026-93085: firmware: arm_scmi: Reject out of range DT protocol I=
Ds
      CVE-2026-93086: firmware: arm_scmi: Avoid IDR updates while cleaning =
channels
      CVE-2026-93089: firmware: arm_scmi: Free transport channel on IDR fai=
lure
      CVE-2026-93092: firmware: arm_scmi: Unregister device notifier before=
 IDR teardown
      CVE-2026-93093: firmware: arm_scmi: Publish channel state before call=
backs
      CVE-2026-93100: fs/resctrl: Prevent use-after-free in rdtgroup_kn_put=
()
      CVE-2026-93104: RDMA/rvt: Return NULL after port allocation failure
      CVE-2026-93105: esp: do not unref managed frag pages in esp_ssg_unref=
()
      CVE-2026-93116: platform/x86: asus-wmi: fix resource leaks on probe f=
ailure
      CVE-2026-93122: usb: gadget: uac: validate rate list length before st=
oring
      CVE-2026-93125: bpf: Reject rdonly/rdwr_buf_size kfunc arguments that=
 exceed u32 max
      CVE-2026-93128: platform/x86: lg-laptop: Fix LED resource handling
      CVE-2026-93129: platform/x86: dell-wmi-base: Fix handling of ultra pe=
rformance key
      CVE-2026-93146: time/namespace: Validate nanosecond field in proc_tim=
ens_set_offset()
      CVE-2026-93150: cgroup/cpuset: Make nr_deadline_tasks an atomic_t
      CVE-2026-93155: crypto: keembay - Fix AEAD unregister count in error =
path
      CVE-2026-93163: hwrng: core - fix rng list on registration error
      CVE-2026-93168: dmaengine: xilinx_dma: Fix CPU stall in xilinx_dma_po=
ll_timeout
      CVE-2026-93172: mm/mm_init: handle alloc_percpu failure in free_area_=
init_core_hotplug
      CVE-2026-93174: bpf: Copy per-CPU map value padding in copy_map_value=
_long()
      CVE-2026-93175: drm/amd/display: Fix dangling pointer in CRTC reset f=
unction
      CVE-2026-93176: drm/amd/display: Fix dangling pointer in plane reset =
function
      CVE-2026-93179: drm/amd/powerplay: fix VoltageObjectInfo zero-stride =
loop and OOB read
      CVE-2026-93186: cxl/mbox: Clamp mailbox output allocation to the payl=
oad size
      CVE-2026-93192: drm/v3d: Clear queue->active_job when v3d_fence_creat=
e() fails
      CVE-2026-93196: nvdimm: virtio_pmem: refcount requests for token life=
time
      CVE-2026-93199: i3c: master: Do not treat master device as a duplicat=
e target
      CVE-2026-93200: i3c: master: Fix use-after-free of master->this
      CVE-2026-93202: i3c: master: Fix recursive locking during device regi=
stration
      CVE-2026-93205: iommu/arm-smmu-v3: Manage teardown with devm
      CVE-2026-93208: kasan: fix cache shrink race with CPU hotplug
      CVE-2026-93228: svcrdma: Reject Write/Reply chunks with segcount 0
      CVE-2026-93231: lockd: fix swapped arguments in nlmsvc_match_ip()
      CVE-2026-93239: arm64: mm: Fix the lockless page-table walk in show_p=
te()
      CVE-2026-93243: mm/secretmem: properly account locked pages
      CVE-2026-93244: drm/sysfb: simpledrm: Improve stride validation
      CVE-2026-93251: ACPI: bus: Introduce acpi_bus_get_primary_device()
      CVE-2026-93260: powerpc/xive: propagate IPI init errors to prevent us=
e-after-free
      CVE-2026-93269: ext4: fix circular lock dependency in ext4_ext_migrat=
e
      CVE-2026-93272: remoteproc: qcom_wcnss: Fix handling the lack of PD r=
egulators in v3
      CVE-2026-93282: ksmbd: fix maximum allowed access checks
      CVE-2026-93285: f2fs: embed f2fs_gc_kthread in f2fs_sb_info
      CVE-2026-93786: ksmbd: preserve VFS inherited POSIX ACL mask
      CVE-2026-93790: wifi: iwlwifi: mvm: fix out-of-bounds tid_data access=
 in BA notif
      CVE-2026-93791: wifi: iwlwifi: mvm: add a check on the tid coming fro=
m the firmware
      CVE-2026-93792: wifi: iwlwifi: mvm: fix a possible underflow
      CVE-2026-93793: wifi: iwlwifi: mvm: validate TX_CMD response layout
      CVE-2026-93794: smb/client: flush dirty data before punching a hole
      CVE-2026-93796: wifi: iwlwifi: pcie: null RX pointers after free
      CVE-2026-93804: wifi: mac80211: ibss: wait for in-flight TX on discon=
nect
      CVE-2026-93817: perf: Fix addr_filter_ranges lifetime
      CVE-2026-93823: drm/amdkfd: Let driver decide buffer size at AMDKFD_I=
OC_GET_DMABUF_INFO ioctl
      CVE-2026-93828: exfat: fix handling of damaged volume in exfat_create=
_upcase_table()
      CVE-2026-93829: smb: client: fix races in cifsd thread creation
      CVE-2026-97409: nvme-fc: Do not cancel requests in io target before i=
t is initialized
      CVE-2026-97422: drm/amdkfd: fix SMI event cross-process information l=
eak
      CVE-2026-97425: drm/amdgpu: fix buffer overflow during vBIOS update
      CVE-2026-97477: RDMA/counter: Fix num_counters leak on bind_qp failur=
e in alloc_and_bind()
      CVE-2026-97478: virt: acrn: Fix irqfd use-after-free during eventfd s=
hutdown
      CVE-2026-97479: driver core: Avoid warning when removing a device whi=
le its supplier is unbinding
      CVE-2026-97480: tty: serial: 8250: protect against NULL uart->port.de=
v in register
      CVE-2026-97493: drm/amdgpu: Bound GPIO I2C table entry count from VBI=
OS
      CVE-2026-97494: drm/amdgpu: validate and share PSP fw_pri_buf copies =
via psp_copy_fw
      CVE-2026-97500: wifi: rtw89: phy: check length before parsing PHY sta=
tus IE
      CVE-2026-97501: pinctrl: mediatek: paris: bypass pinctrl GPIO layer i=
n set GPIO direction
      CVE-2026-97505: PCI/sysfs: Add CAP_SYS_ADMIN check to __resource_resi=
ze_store()
      CVE-2026-97512: spi: spi-qcom-qspi: Fix incomplete error handling in =
runtime PM
      CVE-2026-97518: wifi: cfg80211: reject duplicate wiphy cipher suite e=
ntries
      CVE-2026-97529: scsi: qla2xxx: Validate BSG request_len before readin=
g vendor_cmd[]
      CVE-2026-97530: scsi: qla2xxx: Fix soft lockup polling continuation I=
OCB signature
      CVE-2026-97531: scsi: qla2xxx: Skip vport under deletion in report ID=
 acquisition
      CVE-2026-97532: scsi: qla2xxx: Null out freed pointers in qla2x00_mem=
_alloc() error path
      CVE-2026-97534: f2fs: accurately adjust free_sections during free_seg=
ment_range
      CVE-2026-97535: scsi: qla2xxx: Bound VP index against VP_CTRL IOCB bi=
tmap size
      CVE-2026-97536: scsi: qla2xxx: Fix use-after-free of qpair work on qu=
eue teardown
      CVE-2026-97537: scsi: qla2xxx: Fix queue teardown NULL dma_free and b=
itmap locking
      CVE-2026-97554: smb: client: avoid using uninitialized SIDs in cifs_p=
osix_to_fattr()
      CVE-2026-97555: smb: client: fix heap overflow in DACL owner/group re=
write
      CVE-2026-97558: smb: client: fix cifsFileInfo reference leak in defer=
red close
      CVE-2026-97559: smb: client: fail DACL rewrite when the new DACL exce=
eds 64K
      CVE-2026-97561: smb: client: honor forceuid/forcegid when mapping SID=
s to uid/gid
      CVE-2026-97566: mptcp: pm: kernel: drop pending ADD_ADDR when removin=
g ID0
      CVE-2026-97567: mptcp: prevent race between disconnect() and rtx
      CVE-2026-97587: perf: RISC-V: store available counter mask as bitmap
      CVE-2026-97594: landlock: Fix use-after-free of the source's parent d=
irectory
      CVE-2026-97597: ipv6: flowlabel: cap duplicate leases per socket
      CVE-2026-97599: ieee802154: hwsim: serialize pib updates to fix doubl=
e-free
      CVE-2026-97605: erofs: preserve LZMA decoders on resize failure
      CVE-2026-97609: netfilter: cttimeout: prevent UAF during module unloa=
d
      CVE-2026-97613: net: mana: Reserve extra CQ slot for the fence comple=
tion CQE
      CVE-2026-97615: net: bridge: use option bits for CFM/MRP frame handle=
rs
      CVE-2026-97616: net/sched: act_api: release all action references on =
NEWACTION failure
      CVE-2026-97901: genetlink: pin family module during policy dump
      CVE-2026-97908: Bluetooth: btqcomsmd: destroy RPMsg endpoints before =
freeing hci_dev
      CVE-2026-97924: tracing/user_events: Don't destroy fields when event =
removal fails
      CVE-2026-97935: tracing: Set the trace clock before registering the h=
istogram trigger
      CVE-2026-97939: ipmr: account multicast table and route memory
      CVE-2026-98170: smb: client: fix OOB struct field reads in move_smb2_=
ea_to_cifs()
      CVE-2026-98173: smb: client: fix use-after-free of iface in cifs_try_=
adding_channels()
      CVE-2026-98192: wifi: wcn36xx: Fix potential use-after-free in TX ack=
 timer teardown
      CVE-2026-98193: wifi: libipw: reject TKIP frames without a full MIC
      CVE-2026-98198: hwmon: (pwm-fan) Stop RPM timer before freeing tach d=
ata
      CVE-2026-98245: btrfs: take commit root semaphore when iterating in m=
ark_block_group_to_copy()
      CVE-2026-98260: exec: Cleanup POSIX timers right after de_thread()
      CVE-2026-98265: ALSA: usb-audio: Clamp implicit feedback packet count=
 to URB capacity
      CVE-2026-98297: Bluetooth: hci_core: Fix queuing tx_work after workqu=
eue is drained
      CVE-2026-98373: mm/hugetlb: preserve mremap address delta when skippi=
ng page tables
      CVE-2026-98375: xen/netfront: drop RX packets with a short Ethernet h=
eader
      CVE-2026-98377: vlan: require the MAC header to be present in __vlan_=
insert_inner_tag()
      CVE-2026-98386: scsi: qla2xxx: Use memset_io() to clear QLAFX00 reque=
st ring slot
      CVE-2026-98409: watchdog: rtd119x: Avoid division by zero
      CVE-2026-98443: xfs: fix cursor and pointer handling when recovering =
iunlink buckets
      CVE-2026-98450: smb: client: close completed creates on compound wait=
 errors
      CVE-2026-98451: smb: client: use finish_no_open() for non-regular ino=
des
      CVE-2026-98453: smb: client: close handle after create-context parsin=
g failure
      CVE-2026-98454: smb: client: fix create context out-of-bounds reads
      CVE-2026-98456: Bluetooth: mgmt: fix race in read_unconf_index_list()
      CVE-2026-98484: netfilter: nf_tables: skip expired catchall elements =
on insert and delete
      CVE-2026-98486: net: ena: fix MMIO read buffer leak on probe failure
      CVE-2026-98490: net: openvswitch: conntrack: fix helper UAF due to ex=
tensions realloc
      CVE-2026-98493: net: ipconfig: bound DHCP option construction
      CVE-2026-98502: HID: alps: unregister DualPoint Stick input device on=
 remove
      CVE-2026-98507: mm/rmap: fix missing barrier between anon_vma init an=
d vma->anon_vma publish
      CVE-2026-98544: bna: prevent IOC timer rearm during teardown
      CVE-2026-98549: tcp: prevent collapsing skbs across boundary in rtx q=
ueue
      CVE-2026-98568: vxlan: use one headroom snapshot for neighbour replie=
s
      CVE-2026-98655: perf: Require kernel access for text poke events
      CVE-2026-98656: iio: trigger: cancel reenable_work before freeing tri=
gger
      CVE-2026-98657: iio: proximity: pulsedlight: fix iio_device left regi=
stered on PM setup failure
      CVE-2026-98660: iio: pressure: bmp280: fix out-of-bounds access in sa=
mpling frequency lookup
      CVE-2026-98662: iio: light: gp2ap020a00f: drain irq_work after free_i=
rq
      CVE-2026-98663: iio: imu: adis16480: fix unprotected debugfs reads
      CVE-2026-98664: iio: imu: adis16400: fix unprotected debugfs reads
      CVE-2026-98666: iio: gyro: adis16136: fix unprotected debugfs reads
      CVE-2026-98668: iio: buffer: Ensure bounce buffer used for unaligned =
case is zeroed.
      CVE-2026-98669: iio: buffer: serialize buffer teardown with mode clai=
ms
      CVE-2026-98670: iio: adc: xilinx-xadc: free IRQ before cancelling the=
 unmask worker on unbind
      CVE-2026-98671: iio: adc: sun4i-gpadc-iio: clean up on thermal zone r=
egistration failure
      CVE-2026-98672: iio: adc: stm32-adc: fix possible division by zero in=
 processed channel
      CVE-2026-98677: iio: adc: ad_sigma_delta: fix use-after-free on unbin=
d
      CVE-2026-98679: iio: accel: kxcjk-1013: reject duplicate event disabl=
e
      CVE-2026-98681: smb: client: split cifsFileInfo bitfields to avoid sh=
ared-byte RMW races
      CVE-2026-98686: smb: client: discard post-EOF pagecache when extendin=
g a file via zero range
      CVE-2026-98687: thunderbolt: Reject oversized XDomain properties resp=
onses
      CVE-2026-98694: thunderbolt: Fix KASAN reported use-after-free when r=
equest is canceled
      CVE-2026-98695: USB: serial: fix ioctl hangup race
      CVE-2026-98696: USB: serial: fix driver deregistration order
      CVE-2026-98697: USB: serial: fix dynamic id driver deregistration rac=
e
      CVE-2026-98698: wifi: mac80211: handle empty FILS association request=
 payload
      CVE-2026-98700: wifi: mac80211: set info->band for 802.3 encap offloa=
d frames
      CVE-2026-98701: wifi: mac80211: release mesh path quota on failed add=
itions
      CVE-2026-98703: wifi: mac80211: minstrel_ht: validate fixed rate inde=
x
      CVE-2026-98704: wifi: mac80211: keep fallback association elements al=
ive
      CVE-2026-98705: wifi: mac80211: account proxy paths against the mesh =
path limit
      CVE-2026-98706: wifi: mac80211: drain PS delivery work during station=
 teardown
      CVE-2026-98707: wifi: mac80211: shut down RX BA session timer on tear=
down
      CVE-2026-98708: wifi: mac80211: keep paired old chanctx alive
      CVE-2026-98709: wifi: mac80211: count only matching reservations in r=
eserved switch
      CVE-2026-98710: wifi: iwlegacy: 3945: free EEPROM data on remove
      CVE-2026-98711: wifi: cw1200: fix TX padding OOB read leaking heap da=
ta to device
      CVE-2026-98716: KVM: SVM: Use the active VMCB's MSR bitmap when check=
ing if MSR is intercepted
      CVE-2026-98721: mtd: rawnand: cadence: Initialize IRQ state before re=
questing IRQ
      CVE-2026-98722: mtd: block2mtd: Fix divide error when erase_size is z=
ero
      CVE-2026-98725: nvmet-auth: fix out-of-bounds write in nvmet_auth_cha=
llenge()
      CVE-2026-98726: nvme-multipath: fix underflow in ANA log bounds check=
s
      CVE-2026-98732: Bluetooth: btintel: fix buffer over-read in btintel_h=
w_error()
      CVE-2026-98733: Bluetooth: hci_core: Serialize fragmented ISO packet =
queueing
      CVE-2026-98735: Bluetooth: hci_core: Serialize ACL scheduling with ch=
annel deletion
      CVE-2026-98736: Bluetooth: hci_conn: Lock parent access during enhanc=
ed SCO setup
      CVE-2026-98739: Bluetooth: RFCOMM: Fix initial port reference race
      CVE-2026-98741: ALSA: ua101: reject mismatched capture/playback packe=
t sizes
      CVE-2026-98742: ALSA: seq: Serialize compat port-info ioctls
      CVE-2026-98745: arm64/fpsimd: signal: Forbid non-streaming SVE payloa=
d on SME-only systems
      CVE-2026-98748: serial: 8250_bcm7271: fix use-after-free in brcmuart_=
remove()
      CVE-2026-98749: tty: serial: max3100: shut down timer before freeing =
port
      CVE-2026-98750: tty: fix saved termios reset race
      CVE-2026-98751: tty: abort break signalling on hangup
      CVE-2026-98752: tty: port: fix tty_port_tty_vhangup() race
      CVE-2026-98753: tty: tty_port: restore TTY_IO_ERROR on activation fai=
lure
      CVE-2026-98754: tty: vcc: hold port lock when clearing tty pointer in=
 vcc_cleanup
      CVE-2026-98755: tty: vcc: zero-initialize control packet in vcc_send_=
ctl()
      CVE-2026-98756: usb: cdns3: Fix NULL pointer dereference in cdns3_pci=
_probe
      CVE-2026-98757: usb: cdns3: fix use-after-free in cdns3_gadget_exit()
      CVE-2026-98760: usb: typec: tipd: fix uninitialized typec_partner_des=
c in tps6598x_connect()
      CVE-2026-98761: usb: typec: tcpm: recover after failure to start the =
frs ams
      CVE-2026-98762: USB: dwc2: shut down wakeup timer before freeing HCD =
state
      CVE-2026-98763: usb: core: clear both ep_in and ep_out for non-ep0 co=
ntrol endpoints
      CVE-2026-98764: usb: gadget: f_fs: Fix NULL pointer dereference in FU=
NCTIONFS_ENDPOINT_DESC
      CVE-2026-98765: USB: gadget: dummy-hcd: Fix wait for outstanding requ=
est completions
      CVE-2026-98766: usb: gadget: aspeed-vhub: cancel wake work on device =
removal
      CVE-2026-98767: usb: dwc3: gadget: fix IRQ storm on invalid event buf=
fer count
      CVE-2026-98768: usb: typec: anx7411 - stop the IRQ before destroying =
the workqueue
      CVE-2026-98769: usb: gadget: f_uac1_legacy: validate bRequest index i=
n generic_{set,get}_cmd
      CVE-2026-98771: usb: storage: sierra_ms: reject short SWoC info trans=
fers
      CVE-2026-98772: USB: serial: fix port tear down use-after-free
      CVE-2026-98773: USB: cdc-acm: skip URB restart in port_shutdown if di=
sconnected
      CVE-2026-98775: nitro_enclaves: fix use-after-free on SLOT_ALLOC fail=
ure
      CVE-2026-98777: binder: fix leaked fd fixups on TF_UPDATE_TXN superse=
de
      CVE-2026-98778: binder: fix is_failure flag for superseded transactio=
n cleanup
      CVE-2026-98779: drm/amdgpu: fix ACP MFD device leak on init failure
      CVE-2026-98780: drm/amdgpu: fix IP instance memory leak on kobject ad=
d failure
      CVE-2026-98784: drm/amdgpu/gfx6: fix firmware leak on teardown
      CVE-2026-98785: drm/amd/display: check dc_state_create_copy() for NUL=
L in dm_suspend
      CVE-2026-98790: perf: Fix race between perf_event_exit_task() and per=
f_pending_task()
      CVE-2026-98793: netfilter: bpf: reject invalid NAT manipulation types
      CVE-2026-98794: ipvs: filter some flags received in the backup server
      CVE-2026-98798: net: bcmgenet: fix NULL dereference in set_coalesce b=
efore first open
      CVE-2026-98805: tipc: prevent GCM nonce reuse on peer key changes
      CVE-2026-98809: Bluetooth: hci_sync: don't drain cmd_sync backlog on =
unregister
      CVE-2026-98811: net/sched: cls_api: reclaim an empty proto on the err=
or path
      CVE-2026-98812: net/mctp: publish the mctp_dev only after it is initi=
alised
      CVE-2026-98819: Bluetooth: btintel: validate DDC record lengths
      CVE-2026-98823: wifi: cfg80211: preserve hidden-group beacon IE owner=
ship
      CVE-2026-98825: rtc: mpfs: fix unchecked devm_clk_get() error pointer=
 in probe()
      CVE-2026-98830: wifi: wfx: validate MIB read length before copying to=
 caller
      CVE-2026-98831: of/overlay: don't leak fragment references when chang=
eset init fails
      CVE-2026-98833: mtd: core: call _get_device() with the master MTD
      CVE-2026-98836: ALSA: line6: reject oversized playback packets
      CVE-2026-98837: ALSA: caiaq: unregister the input device when probe f=
ails
      CVE-2026-98838: vt: skip screen update for DEC alignment test on back=
group consoles
      CVE-2026-98840: vc_screen: reload vc pointer before if (ret) in vcs_w=
rite() to avoid UAF
      CVE-2026-98846: sctp: check RCV_SHUTDOWN after the sendmsg connect wa=
it
      CVE-2026-98847: rtc: spear: initialize IRQ state before requesting al=
arm IRQ
      CVE-2026-98850: net/packet: prevent TX_RING byte count overflow
      CVE-2026-98851: netfilter: nft_flow_offload: drop flowtable reference=
 on init error path
      CVE-2026-98854: of/overlay: only treat a positive changeset id as reg=
istered
      CVE-2026-98855: of/overlay: put property on deadprops only after chan=
geset add succeeds
      CVE-2026-98856: kprobes: Skip disarmed probes when checking optkprobe=
 overlap
      CVE-2026-98857: ipvs: bound LBLCR and LBLC cache growth
      CVE-2026-98862: audit: fix exe mark UAF in kill_rules()
      CVE-2026-98931: mtd: spinand: fix NULL pointer dereference with no EC=
C engine
      CVE-2026-98933: usb: hub: use shorter 120ms post resume hold for SS r=
oot hubs
      CVE-2026-98934: ipv6: sr: use skb_get_hash_net() in seg6_make_flowlab=
el()
      CVE-2026-98935: rtc: dev: zero-initialize struct rtc_wkalrm to preven=
t information leak
      CVE-2026-98936: wifi: ath11k: reset ar->num_stations on hardware star=
t
      CVE-2026-98940: ASoC: qcom: lpass-cpu: use DAI table index for playba=
ck constraints
      CVE-2026-98943: [REJECTED]: HID: steam: Clean up locking
      CVE-2026-98944: HID: steam: Refactor registration
      CVE-2026-98945: HID: steam: Rearrange teardown sequence
      CVE-2026-98950: flow_dissector: avoid u16 truncation of hlen in bpf_f=
low_dissect()
      CVE-2026-98955: flow_dissector: avoid u16 truncation of skb->len when=
 computing thoff
      CVE-2026-98956: ASoC: adau1372: allow sleepy powerdown GPIOs
      CVE-2026-98964: nvmet: use the local P2P device on metadata allocatio=
n failure
      CVE-2026-98967: cxgb4/ch_ktls: disable softirqs around tid_list erase=
s
      CVE-2026-98968: amt: send the relay's General Query directly from the=
 receive path
      CVE-2026-98969: net/sched: em_text: reject unterminated algo before a=
utoload
      CVE-2026-98970: drm/vc4: Free the BO cache size list on teardown
      CVE-2026-98971: gpio: exar: initialize the ID before registering its =
cleanup
      CVE-2026-98977: namespace: handle mount locking for automounts correc=
tly
      CVE-2026-98979: namespace: refuse an automount below a mount that is =
in no namespace
      CVE-2026-98981: namespace: unhash a dentry before detaching the mount=
s on it
      CVE-2026-98984: dcache: don't put a mountpoint on a dentry that's bei=
ng removed
      CVE-2026-98985: namespace: check the mounts before reading their pare=
nts in pivot_root()
      CVE-2026-98990: namespace: check a submount for references right befo=
re unmounting it
      CVE-2026-98992: namespace: don't copy an unmounted mount tree
      CVE-2026-98993: namespace: don't inherit MNT_UMOUNT in clone_mnt()
      CVE-2026-99002: drm/vmwgfx: validate pitch coming from userspace
      CVE-2026-99005: drm/i915/gt: Unmask interrupts only when ACTIVE is tr=
ue
      CVE-2026-99006: drm/i915/gem: Prevent overstepping exec array boundar=
y
      CVE-2026-99007: drm/fb-helper: defer setup when fbdev_probe() fails, =
not just on -EAGAIN
      CVE-2026-99008: Bluetooth: RFCOMM: Fix NULL tty_dev dereference in rf=
comm_dev_shutdown
      CVE-2026-99009: Bluetooth: RFCOMM: connect the session socket without=
 rfcomm_mutex
      CVE-2026-99010: Bluetooth: RFCOMM: free the skb when the DLC has no o=
wner
      CVE-2026-99012: Bluetooth: ISO: Serialize concurrent connect calls
      CVE-2026-99015: Bluetooth: hci_sock: Serialize dead-device detachment
      CVE-2026-99019: scsi: ch: Do not keep references to data transfer ele=
ment devices
      CVE-2026-99022: regulator: ltc3676: don't read the write-only HRST an=
d CLIRQ registers
      CVE-2026-99024: optee: register TEE devices only once fully initializ=
ed
      CVE-2026-99025: openvswitch: fix soft lockup in the netlink flow dump
      CVE-2026-99027: net: team: stop reusing skb after queue override
      CVE-2026-99031: net: bridge: avoid recursive multicast port cleanup
      CVE-2026-99032: net/smc: protect clcsock lifetime in smc_getname
      CVE-2026-99033: net/packet: guard the ll header push in packet_rcv_sp=
kt()
      CVE-2026-99034: mmc: sdhci-sprd: disable runtime PM on remove
      CVE-2026-99035: mmc: mtk-sd: Cancel request timeout work on remove
      CVE-2026-99036: dm: fix reading free memory in do_resume
      CVE-2026-99037: dm-crypt: reject the lmk IV mode with AEAD ciphers
      CVE-2026-99038: memstick: rtsx_usb_ms: complete requests after eject =
instead of dropping them
      CVE-2026-99039: memstick: core: wait for request completion before fr=
eeing card
      CVE-2026-99040: KEYS: Fix add_key() race with keyring restriction
      CVE-2026-99041: ip6_gre: remove obsolete ERSPAN PMTU update
      CVE-2026-99043: ice: fix metadata_dst refcount handling on represento=
r teardown
      CVE-2026-99045: ibmveth: h_free logical LAN on open-fail after regist=
er
      CVE-2026-99049: gpio: xilinx: fix runtime PM leak on request error pa=
th
      CVE-2026-99052: selinux: preserve NATIVE_LABELS on already-initialize=
d sb in set_mnt_opts
      CVE-2026-99053: tipc: hold a reference to nodes found by link name
      CVE-2026-99054: tipc: destroy topsrv workqueues before closing connec=
tions
      CVE-2026-99056: strparser: make sure __strp_recv isn't running before=
 tearing down the parser
      CVE-2026-99057: xen/netfront: don't leak the skb when xennet_fill_fra=
gs() fails
      CVE-2026-99058: workqueue: Fix NULL current_pwq deref in chained work=
 check
      CVE-2026-99059: wireguard: noise: reject response consumption after i=
ntermediate initiation
      CVE-2026-99061: wifi: brcmfmac: fix P2P device removal race in brcmf_=
detach()
      CVE-2026-99063: dm ioctl: don't let data_start run past the buffer
      CVE-2026-99067: btrfs: scrub: fix local_root reference leak in scrub_=
print_warning_inode()
      CVE-2026-99070: ipv6: do not warn on route notification size race
      CVE-2026-99071: ipv4: do not warn on route notification size race
      CVE-2026-99072: ipv4: stop route notification sizing when nexthop gro=
up shrinks
      CVE-2026-99074: ipv4: stop PMTU walk when nexthop group shrinks
      CVE-2026-99077: ipv4: udp: Create exceptions before socket matching
      CVE-2026-99080: fs: Free any excess xarray nodes in clear_inode()
      CVE-2026-99081: bnxt_en: fix DMA mapping length for padded small pack=
ets
      CVE-2026-99082: KVM: x86: Use active memslots for the per-vCPU MMIO c=
ache
      CVE-2026-99083: ksmbd: fix heap out-of-bounds write in krb5_authentic=
ate()
      CVE-2026-99088: net: openvswitch: validate transport header presence =
in set_ipv6_addr
      CVE-2026-99089: ASoC: samsung: i2s: enable op_clk in probe to balance=
 runtime PM
      CVE-2026-99091: Bluetooth: MGMT: Fix status of pending commands flush=
ed on power off
      CVE-2026-99095: drm/vc4: drain the hangcheck timer and works on V3D u=
nbind
      CVE-2026-99100: wifi: p54: validate firmware record lengths
      CVE-2026-99112: net/sched: cls_flower: validate mask pointer after nl=
a_next()
      CVE-2026-99113: ksmbd: zero the FS_OBJECT_ID_INFORMATION buffer befor=
e filling it in
      CVE-2026-99114: ksmbd: initialize FileSystemControlFlags in FS_CONTRO=
L_INFORMATION
      CVE-2026-99115: ksmbd: fill in FileSysIdentifier in FS_POSIX_INFORMAT=
ION
      CVE-2026-99117: net: bridge: mcast: don't truncate the port group wal=
k on teardown
      CVE-2026-99118: drm/i915/dmc: Harden DMC firmware payload parsing
      CVE-2026-99121: ipv4: avoid divide by zero in fib_rebalance
      CVE-2026-99123: vsock/virtio: validate packet source for connected so=
ckets
      CVE-2026-99124: s390/pci: Fix leak of uninitialized kernel data in SC=
LP report
      CVE-2026-99126: s390/ctcm: Prevent XID null dereference
      CVE-2026-99127: page_pool: keep frag_offset aligned for odd-sized req=
uests
      CVE-2026-99128: sctp: validate chunk length in the inqueue parser
      CVE-2026-99131: xfs: fix capability check in xfs
      CVE-2026-99132: xfs: don't hold buffer locks across sync transaction =
commit in xfs_sync_sb_buf
      CVE-2026-99133: net/iucv: fix the recvmsg window update
      CVE-2026-99135: dm-integrity: fix infinite loop on discard with large=
 tag size
      CVE-2026-99136: dm-crypt: fix a tiny race condition in crypt_dec_pend=
ing
      CVE-2026-99138: tcp: fix use-after-free in do_tcp_getsockopt(TCP_CC_I=
NFO)
      CVE-2026-99139: tcp: fix use-after-free in do_tcp_getsockopt(TCP_CONG=
ESTION)
      CVE-2026-99140: tracing: Fix hist trigger timestamps for buffered eve=
nts
      CVE-2026-99150: drm/amdgpu: don't drop the runtime PM reference twice=
 in amdgpu_gpr
      CVE-2026-99152: scsi: libiscsi: Validate the task named by a manageme=
nt response
      CVE-2026-99153: scsi: libiscsi: Validate the ITT reflected in a Rejec=
t PDU
      CVE-2026-99154: scsi: libiscsi: Reject a negative task index from par=
se_pdu_itt
      CVE-2026-99155: scsi: xen/scsifront: Check for a NULL shadow entry on=
 a backend response
      CVE-2026-99156: scsi: st: Fix use-after-free race between st_remove()=
 and st_open()
      CVE-2026-99161: i2c: viai2c-wmt: Fix clock leak in wmt_i2c_probe()
      CVE-2026-99163: tracing/histograms: Reject non-stacktrace fields for =
synthetic stacktrace fields
      CVE-2026-99165: sctp: revalidate output stream after association conn=
ect wait
      CVE-2026-99166: net: rds: fix uninitialized trans dereference in CM e=
vent handler
      CVE-2026-99167: net/sched: fix use-after-free in __tcf_action_put()
      CVE-2026-99169: futex: Fix mm reuse handling for FUT_OFF_MMSHARED
      CVE-2026-99174: ext4: free the sbi after a grace period
      CVE-2026-99175: fsnotify: prevent mark additions during connector tea=
rdown
      CVE-2026-99176: KVM: nVMX: Reset MMU back to the root MMU if loading =
L2 state fails for !VM-Entry
      CVE-2026-99179: watch_queue: Fix note pool publication race in watch_=
queue_set_size()
      CVE-2026-99180: unicode: free the map after a grace period
      CVE-2026-99181: autofs: ignore notification errors from a replaced pi=
pe
      CVE-2026-99192: net: bcmgenet: unshare the skb before writing the con=
trol block
      CVE-2026-99201: netlink: avoid hashing the network namespace pointer
      CVE-2026-99202: scsi: libsas: Fix SMP IO deadlock during HA resume
      CVE-2026-99203: pipe: preserve existing fasync readers on writer setu=
p failure
      CVE-2026-99204: ocfs2/dlm: Protect the recovery list during debugfs r=
eads
      CVE-2026-99206: scsi: target: iscsi: Fix race in discovery auth updat=
es
      CVE-2026-99212: net/rds: don't let the rdma_cm destroy an id RDS stil=
l owns on route failure
      CVE-2026-99213: vsock: treat TCP_CLOSING as once-established
      CVE-2026-99216: Drivers: hv: Don't reset VMBus connection state on er=
ror/exit paths
      CVE-2026-99218: coredump: hold RCU while releasing parked threads
      CVE-2026-99219: ftrace: Initialize modname and offset in print_rec()
      CVE-2026-99220: asymmetric_keys: reject trust keys without IDs
      CVE-2026-99221: keys/trusted_keys: return immediately after TPM unsea=
l failure
      CVE-2026-99222: keys: Protect the read method check against type remo=
val
      CVE-2026-99223: keys: make keyring indexes independent of kernel addr=
esses
      CVE-2026-99224: keys: Protect the type name while describing a key
      CVE-2026-99225: keys: Check the authorization payload in process keyr=
ing searches
      CVE-2026-99226: keys: Avoid the owner account dereference in named ke=
yring lookup
      CVE-2026-99228: io_uring/io-wq: don't lose the signal that ends work
      CVE-2026-99233: tracing/histograms: Verify event_call identity when u=
pdating synth_event refcount
      CVE-2026-99234: tracing: Unregister field variable histograms when th=
e command fails
      CVE-2026-99235: tracing: Save the event file instead of the compatibl=
e histogram
      CVE-2026-99236: tracing: Reject incomplete event filter expressions
      CVE-2026-99239: Bluetooth: L2CAP: refuse __l2cap_chan_add if chan alr=
eady has conn
      CVE-2026-99243: [REJECTED]: io-wq: order the exit bit against worker =
creation task work
      CVE-2026-99244: pid_namespace: prevent TIF_NOTIFY_SIGNAL from interru=
pting the reaper
      CVE-2026-99245: KEYS: Fix key_reject_and_link() race with keyring res=
triction
      CVE-2026-99246: tipc: protect node reset trace dump with node lock
      CVE-2026-99247: tracing: Do not initialize tracefs work if tracing is=
 disabled
      CVE-2026-99249: pid_namespace: make zap_pid_ns_processes() freezable
      CVE-2026-99251: Drivers: hv: Avoid infinite retry loop in init_vp_ind=
ex()
      CVE-2026-99254: io_uring: don't flood a cancelling task with task_wor=
k
      CVE-2026-99255: io_uring/io-wq: don't hide a link from cancellations
      CVE-2026-99256: dm cache: fix issue with background work locking
      CVE-2026-99262: [REJECTED]: io_uring/timeout: don't lose a cancel as =
io-wq arms a timeout
      CVE-2026-99263: [REJECTED]: io_uring/poll: avoid retry wakeup loss wh=
en dropping ownership
      CVE-2026-100080: xen-netback: Fix UAF when reading statistics data
      CVE-2026-100081: xen-netback: defer xenvif_mcast_addr_list_free()
      CVE-2026-100082: xen-blkback: Avoid UAF when reading I/O statistics
      CVE-2023-4133: cxgb4: fix use after free bugs caused by circular depe=
ndency problem
      CVE-2024-21963: iommu/amd: Force device table to maximum size
      CVE-2024-26823: irqchip/gic-v3-its: Restore quirk probing for ACPI-ba=
sed systems
      CVE-2026-100015: l2tp: snapshot sequencing state when building transm=
it headers
      CVE-2026-100017: net: gro: don't chain linear parts larger than gso_s=
ize into frag_list
      CVE-2026-100018: netdevsim: reject cls_bpf programs bound to another =
device
      CVE-2026-100019: cgroup: fix cgroup.kill for exited thread group lead=
er
      CVE-2026-100023: f2fs: flush SIT journal during filesystem resize
      CVE-2026-100024: bnxt_en: don't leave an XDP program installed when t=
he open fails
      CVE-2026-100026: netfilter: nf_reject: initialize IPCB at inet ingres=
s
      CVE-2026-100028: hwmon: (corsair-cpro) Make wait_input_report_lock IR=
Q safe
      CVE-2026-100032: alpha: do not skip TLB shootdown IPIs for kthread-bo=
rrowed mms
      CVE-2026-100033: alpha: invalidate the local context in flush_tlb_mm(=
)
      CVE-2026-100034: alpha: fix the local TLB invalidate in the UP flush_=
tlb_page()
      CVE-2026-100035: alpha: fix the local TLB invalidate in flush_tlb_pag=
e()
      CVE-2026-100036: alpha: invalidate the local context in flush_tlb_pag=
e()
      CVE-2026-100037: alpha: only use a targeted tbi() when the target mm =
is really current
      CVE-2026-100038: alpha: run check_mmu_context() from finish_arch_post=
_lock_switch()
      CVE-2026-100039: alpha: load the MMU context when switch_mm() switche=
s the current task
      CVE-2026-100041: KVM: arm64: vgic-its: Don't map an LPI from more tha=
n one event
      CVE-2026-100042: ALSA: seq: oss: Skip events until fully initialized
      CVE-2026-100046: virtiofs: validate fixed-output response length
      CVE-2026-100047: fuse: don't launder folios of a bad inode
      CVE-2026-100048: net: bgmac: enable interrupts only after NAPI is rea=
dy
      CVE-2026-100049: RDS/IB: validate receive fragment completions
      CVE-2026-100050: ipv6: defrag: orphan skb before queuing
      CVE-2026-100051: rds: fix out-of-bounds conn_path walks via handshake=
 exthdrs
      CVE-2026-100052: net: skbuff: don't BUG() on a bad csum_start in skb_=
copy_and_csum_dev()
      CVE-2026-100058: dax: Return errors from dax_core_init()
      CVE-2026-100060: spi: amd: fix len=3D=3D0 underflow and FIFO overflow
      CVE-2026-100061: spi: bcm-qspi: reject oversized dummy bytes in mspi =
exec_mem_op
      CVE-2026-100063: mfd: tps65217: Use devres for IRQ domain and wake te=
ardown
      CVE-2026-100064: KVM: arm64: Turn vcpu->arch.pause into a counter
      CVE-2026-100065: KVM: arm64: Move IN_GUEST_MODE ahead of state being =
loaded
      CVE-2026-100066: KVM: arm64: Move OUTSIDE_GUEST_MODE publication past=
 context being saved
      CVE-2026-100069: ARM: 9491/1: alignment: restore uaccess state on emu=
lation fault
      CVE-2026-100084: nvme: make the DH-HMAC-CHAP secret attributes readab=
le by root only
      CVE-2026-100090: lib: decompress_bunzip2: fix integer overflow in run=
-length decoding
      CVE-2026-100092: f2fs: fix to use bio_in_atomic() in f2fs_read_end_io=
()
      CVE-2026-100093: f2fs: disallow mmap write and data-modifying falloca=
te on atomic files
      CVE-2026-100094: f2fs: fix defragment writeback range truncation on 3=
2-bit
      CVE-2026-100095: f2fs: check every cur_*_segno[] entry on readonly im=
ages
      CVE-2026-100098: nvmet: zns: don't leak stale memory in zone manageme=
nt receive
      CVE-2026-138813: nvmet: free the bvec on file namespace range errors
      CVE-2026-138814: nvme-auth: fail when the controller does not authent=
icate itself
      CVE-2026-138816: nvme-rdma: don't complete a request after a bogus re=
mote invalidation
      CVE-2026-138817: iomap: don't lose a fiemap iteration error when emit=
ting the last extent
      CVE-2026-138819: serial: 8250_exar: store the GPIO platform device in=
 struct exar8250
      CVE-2026-138821: fbdev: sh_mobile_lcdc: check for fb_deferred_io_init=
() error
      CVE-2026-138822: fbdev: smscufx: check for fb_deferred_io_init() erro=
r
      CVE-2026-138823: fbdev: udlfb: check for fb_deferred_io_init() error
      CVE-2026-138824: fbdev: xen-fbfront: check for fb_deferred_io_init() =
error
      CVE-2026-138825: fbdev: core: Initialize modelist in framebuffer_allo=
c()
      CVE-2026-138828: platform/x86: asus-wmi: Serialize WMI method evaluat=
ions with a mutex
      CVE-2026-138831: mm/shmem: report RCU-tasks quiescent states while un=
doing a range
      CVE-2026-138834: xprtrdma: trim head iovec when the payload arrives v=
ia a Write chunk
      CVE-2026-138835: arm64/efi: Clear PTE_WRITE when applying EFI_MEMORY_=
RO
      CVE-2026-138836: ACPI: APEI: accumulate the queued flag across error =
sections
      CVE-2026-138837: dm-snapshot: fix crash if dm_io_client_create fails
      CVE-2026-138838: USB: serial: sierra: fix urb leak on write completio=
n
      CVE-2026-138840: mailbox: qcom-ipcc: Guard against NULL con_priv in s=
end_data()
      CVE-2026-138843: usb: typec: ucsi: ccg: Validate altmode index in GET=
_CURRENT_CAM response
      CVE-2026-138846: vfio/mlx5: Fix boundary check in set_report_output()
      CVE-2026-138847: xen-blkfront: Fix IO race during unplug
      CVE-2026-138848: slimbus: messaging: fix leaked PM vote on tid alloca=
tion failure
      CVE-2026-138851: USB: cdc-acm: fix urb leak on disconnect
      CVE-2026-138853: drm/ttm: return an error when kmapping a BO without =
pages
      CVE-2026-138854: iommu/dma: Catch scatterlist length overflows
      CVE-2026-138855: xen/pcifront: check that an AER callback exists befo=
re calling it
      CVE-2026-138856: xen/gntdev: Fix gntdev_dmabuf ref leak in dmabuf_exp=
_wait_released()
      CVE-2026-138858: soc: fsl: dpio: Free the IRQ before releasing the I/=
O object
      CVE-2026-138859: soc: fsl: dpio: Fix cleanup on IRQ registration fail=
ure
      CVE-2026-138861: xen/gntdev: prevent private mappings from becoming w=
ritable
      CVE-2026-138867: mm/memory: constrain generic_access_phys() to page b=
oundary
      CVE-2026-138869: md: don't hand out the array before md_alloc() has a=
dded mddev->kobj
      CVE-2026-138871: nilfs2: validate directory position after llseek in =
readdir
      CVE-2026-138872: ext4: fix out-of-bounds read in ext4_get_group_info(=
)
      CVE-2026-138873: ext4: fix ABBA deadlock in ext4_rmdir()
      CVE-2026-138874: ext4: don't report delalloc data as a hole on indire=
ct-mapped inodes
      CVE-2026-138875: jbd2: don't advance j_fc_off before the buffer is re=
corded
      CVE-2026-138876: fanotify: report names longer than NAME_MAX
      CVE-2026-138877: ALSA: hda/hdmi: clamp sad_count in ELD proc write ha=
ndler
      CVE-2026-138878: ALSA: hda/hdmi: clamp num_cvts against cvt_nids[] in=
 hdmi_read_pin_conn
      CVE-2026-138879: crypto: algif_skcipher - rewind rounded output bytes
      CVE-2026-138880: PCI/sysfs: Pass the device name length in UTF-16 cod=
e units
      CVE-2026-138881: aoe: pull in the headers each received packet type r=
eads
      CVE-2026-138883: wifi: mt76: mt7615: cancel reset work during unregis=
ter
      CVE-2026-138886: wifi: mt76: fix memory leak in USB TX path
      CVE-2026-138887: wifi: mt76: mt792x: fix UAF in SDIO TX path when out=
 of memory
      CVE-2026-138888: wifi: mt76: mt7615: do not tear down BSS/STA state f=
or monitor vifs
      CVE-2026-138889: ocfs2: restrict OCFS2_INVALID_SLOT suballoc slot to =
system inodes
      CVE-2026-138890: ocfs2: free replay slots in ocfs2_recovery_exit()
      CVE-2026-138891: ocfs2: exit recovery thread on mount error path
      CVE-2026-138892: USB: gadgetfs: do not WARN about excessively large m=
emory allocations
      CVE-2026-138893: fault-inject: fix dentry leak
      CVE-2026-138894: resource: fix lost wakeup when waiting for a muxed r=
egion
      CVE-2026-138900: mm/mempolicy: take a cpuset cookie for the interleav=
e node count
      CVE-2026-138904: media: hantro: disable runtime PM before hardware te=
ardown
      CVE-2026-138905: media: vicodec: fix NULL deref on oversized frame
      CVE-2026-138907: media: mediatek: jpeg: Avoid context access after jo=
b finish
      CVE-2026-138908: media: mediatek: vcodec: destroy core workqueue on r=
emove
      CVE-2026-138911: media: mediatek: vpu: free IRQ before destroying wat=
chdog workqueue
      CVE-2026-138912: media: amphion: prevent unbind while video instances=
 are open
      CVE-2026-138913: media: amphion: drain message work before releasing =
core state
      CVE-2026-138914: media: meson: vdec: size capture planes from the ali=
gned canvas
      CVE-2026-138917: media: rockchip: rga: quiesce IRQ before releasing m=
2m state
      CVE-2026-138920: hwrng: ba431 - fix reported byte count
      CVE-2026-138921: crypto: caam - fix double-free in caam_rsa_set_priv_=
key_form()
      CVE-2026-138923: media: uvcvideo: Fix NULL deref on events for uninit=
ialized controls
      CVE-2026-138925: dm-writecache: fix REQ_FUA processing
      CVE-2026-138926: dm: fix a bug in dm_accept_partial_bio
      CVE-2026-138927: media: rtl28xxu: fix SDR platform device leak
      CVE-2026-138928: media: tw686x: fix V4L2 device lifetime on probe fai=
lure
      CVE-2026-138932: staging: rtl8723bs: fix RX buffer OOB write from dev=
ice-reported length
      CVE-2026-138933: drm/msm/dsi: Fix VM leak in dsi_tx_buf_alloc_6g()
      CVE-2026-138934: drm/msm/hdmi_bridge: Correct poweroff/audio cleanup =
order in post_disable
      CVE-2026-138936: nilfs2: ignore non-fatal signals during synchronous =
log write wait
      CVE-2026-138940: pseries/plpks: clear sensitive PLPKS buffers
      CVE-2026-138941: powerpc/bpf: fix buffer overflow in JIT for large BP=
F programs
      CVE-2026-138945: media: qcom: camss: vfe: Fix VFE reset while another=
 line is streaming
      CVE-2026-138946: cxl/acpi: Check ACPI companion before use
      CVE-2026-138947: fs/ntfs3: fix integer overflow in find_log_rec() cau=
sing OOB read
      CVE-2026-138967: ALSA: mpu401: shut down timer before freeing MPU
      CVE-2026-138969: MIPS: mm: do not write a huge TLB entry when the pro=
be misses
      CVE-2026-138972: peci: aspeed: Initialize state before requesting IRQ
      CVE-2026-138973: dcache: report a Tasks-RCU quiescent state in dentry=
_kill()
      CVE-2026-138974: mtd: maps: l440gx: Fix double put of the PM device i=
n init_l440gx()
      CVE-2026-138975: mtd: maps: l440gx: Fix double put of the ISA bridge =
in init_l440gx()
      CVE-2026-138976: fuse: don't drop destination page cache on a zero by=
te copy reply
      CVE-2026-138978: regulator: core: Fix coupled regulators reference le=
ak on removal
      CVE-2026-138982: ASoC: Intel: atom: Fix platform device leak on probe=
 failure
      CVE-2026-138983: nilfs2: fix deadlock between nilfs_evict_inode() and=
 find_inode()
      CVE-2026-138984: mfd: da903x: Cancel IRQ work during teardown
      CVE-2026-138986: media: atmel-isi: release unregistered video device =
on remove
      CVE-2026-138987: media: go7007: unregister the I2C adapter on USB pro=
be failure
      CVE-2026-138988: media: marvell: manage the MMP camera clock provider
      CVE-2026-138989: media: v4l2-ctrls: do nothing if controls[0] =3D=3D =
NULL in cluster functions
      CVE-2026-138991: md: validate bblog_size when loading v1.x badblocks =
metadata
      CVE-2026-138992: nilfs2: fix checkpoint root lifetime on sysfs errors
      CVE-2026-138993: media: ir_toy: Validate the maximum tx carrier
      CVE-2026-138994: media: serial_ir: Fix race condition where timer can=
 be re-armed
      CVE-2026-138996: seccomp: restore knotif->state when SECCOMP_ADDFD_FL=
AG_SEND is interrupted
      CVE-2026-138997: signalfd: don't dequeue the forced fatal signals
      CVE-2026-139002: ACPI: CPPC: Propagate errors from cross-CPU FFH call=
s
      CVE-2026-139005: md/raid5: validate payload size before calculating p=
ayload_len
      CVE-2026-139006: md/raid5: track disks array size to fix extra_page l=
eak on error paths
      CVE-2026-139007: usb: fotg210: validate endpoint index in ep0 handler=
s
      CVE-2026-139008: crypto: atmel-tdes - sync output bounce buffer befor=
e DMA
      CVE-2026-139011: ata: libata: Do not leave ata_host_stop() registered=
 when activation fails
      CVE-2026-139012: f2fs: compress: fix to handle race between truncate =
and writeback
      CVE-2026-139013: f2fs: force out-place update for all writes on compr=
essed file
      CVE-2026-139017: affs: validate blocks before freeing them
      CVE-2026-139018: PCI: endpoint: pci-epf-vntb: Manage virtual NTB and =
PCI bus lifetime
      CVE-2026-139019: PM: CPU: Restore synchronize_rcu() to cpu_pm_unregis=
ter_notifier()
      CVE-2026-139020: gfs2: reject invalid inode sizes
      CVE-2026-139021: lib/842: require a complete history block for repeat=
 templates
      CVE-2026-139022: lib/842: reject output overflows from index and shor=
t data
      CVE-2026-139023: crypto: atmel-tdes - zero-initialize device state
      CVE-2026-139024: media: vicodec: zero-initialize stateful decoder hea=
p buffers
      CVE-2026-139026: media: cx231xx: preserve I2C transfer length
      CVE-2026-139027: media: vivid: round the height down to the vertical =
subsampling factor
      CVE-2026-139028: power: supply: bq27xxx: Ensure poll work is cancelle=
d on remove
      CVE-2026-139030: ACPI: pfr_update: zero-initialize capability query r=
esult
      CVE-2026-139032: media: stv0900: bound DiSEqC reply length to msg[] s=
ize
      CVE-2026-139033: media: stv090x: bound DiSEqC reply length to msg[] s=
ize
      CVE-2026-139034: media: adv7604: avoid negative array index in log_st=
atus when cp_read fails
      CVE-2026-139036: media: microchip-isc: fix PM runtime leak in AWB wor=
k handler
      CVE-2026-139037: media: microchip-isc: do not touch WB registers when=
 not streaming
      CVE-2026-139039: media: microchip-isc: synchronize the IRQ before dis=
abling clocks on stop
      CVE-2026-139040: media: vidtv: fix frontend reference leak on unbind
      CVE-2026-139041: media: vicodec: make encoder CAPTURE dimensions read=
-only
      CVE-2026-139042: media: vicodec: fix out-of-bounds write on under-rou=
nded coded dimensions
      CVE-2026-139043: media: vim2m: keep transaction buffer count stable w=
hile streaming
      CVE-2026-139044: media: go7007: bound EZ-USB I2C transfers to the usb=
_buf size
      CVE-2026-139045: media: au0828: Free URBs when starting DVB streaming=
 fails
      CVE-2026-139046: media: cx231xx: Fix cleanup path on failure
      CVE-2026-139050: mtd: rawnand: ndfc: use devm_platform_ioremap_resour=
ce()
      CVE-2026-139053: mtd: spi-nor: sfdp: check the length of the xSPI Pro=
file 1.0 table
      CVE-2026-139056: wifi: rtw89: cap firmware section_num before parsing
      CVE-2026-139057: wifi: rtw88: fix out-of-bounds CAM write when key ta=
ble is full
      CVE-2026-139058: memory: brcmstb_dpfe: Bounds check DCPU-supplied MSG=
_ARG_COUNT
      CVE-2026-139059: microblaze: preserve the MSR carry flags across sign=
als
      CVE-2026-139060: microblaze: don't clobber r3/r4 restored by rt_sigre=
turn
      CVE-2026-139061: udf: validate the device specification EA before usi=
ng it
      CVE-2026-139063: remoteproc: elf_loader: Bound the section header tab=
le
      CVE-2026-139064: ipc/mqueue: release notification resources during in=
ode eviction
      CVE-2026-139065: udf: Make sure there's enough space for LVID impleme=
ntation use field
      CVE-2026-139066: media: imx-jpeg: finish the job on device_run() erro=
r paths
      CVE-2026-139067: media: ir-hix5hd2: Ensure rdev is setup before inter=
rupts are enabled
      CVE-2026-139070: media: redrat3: Ensure we don't read beyond the end =
of the packet
      CVE-2026-139072: drm/amdgpu: recompute the dw estimate after allocati=
ng a new VM update job
      CVE-2026-139076: drm/nouveau/svm: drain fault handler before freeing =
svmm
      CVE-2026-139077: drm/nouveau: reject zero-size notifier object alloca=
tion
      CVE-2026-139086: nvmet-auth: reject incomplete DHCHAP messages
      CVE-2026-139088: fs_pin: do not trust the pin after a spurious wakeup=
 in pin_kill()
      CVE-2026-139089: ucount: read the parent ucounts before dropping the =
rlimit count
      CVE-2026-139090: watch_queue: keep info_id separate from rcu_head
      CVE-2026-139091: tun: drop batched packets while the device is down
      CVE-2026-139092: netlink: check sk_rcvbuf before charging the dump sk=
b
      CVE-2026-139093: openvswitch: use eth_type_trans_careful() in interna=
l_dev_recv()
      CVE-2026-139094: net: use eth_type_trans_careful() in __dev_forward_s=
kb2()
      CVE-2026-139095: loopback: use eth_type_trans_careful()
      CVE-2026-139099: net: bgmac: fix TX DMA unmapping and slot cleanup
      CVE-2026-139100: gro: do not GRO GSO packets with inconsistent payloa=
d
      CVE-2026-139101: eth: bnxt: hand XDP frags over to the copybreak skb
      CVE-2026-139102: eth: bnxt: free XDP frags when xdp_do_redirect() fai=
ls
      CVE-2026-139112: rnbd-srv: publish the sess_dev at the end of OPEN
      CVE-2026-139113: rnbd-srv: fix use-after-free on two CLOSE messages
      CVE-2026-139114: block/rnbd-srv: drop the sess_dev kobject unlocked
      CVE-2026-139115: block/rnbd-srv: don't free the device on a sysfs err=
or
      CVE-2026-139116: drbd: take req_lock to skip the initial sync as peer
      CVE-2026-139119: block: partitions/mac: compute the sectors in 64 bit=
s
      CVE-2026-139123: blk-mq: don't forget a timer the driver has restarte=
d
      CVE-2026-139124: blk-mq: don't bring back flags of a completed reques=
t
      CVE-2026-139125: blk-mq: keep sharing tags fairly after a queue updat=
e
      CVE-2026-139127: block: don't lose the status of a failed flush reque=
st
      CVE-2026-139128: block: fix use-after-free of the disk in sync_bdevs(=
)
      CVE-2026-139137: ice: set in_use only after preparing Tx timestamp in=
dex
      CVE-2026-139141: net: dcb: initialize PFC value before calling getpfc=
cfg
      CVE-2026-139146: blk-throttle: don't truncate the cgroup v1 iops limi=
ts
      CVE-2026-139149: nvmet: don't clear sq->ctrl for a Connect with sqsiz=
e 0
      CVE-2026-139150: nvmet-rdma: fix double puts after a failed RDMA WRIT=
E
      CVE-2026-139151: nvmet-rdma: disable interrupts under rsp_wr_wait_loc=
k
      CVE-2026-139152: nvmet-tcp: don't read a removed port at Connect time
      CVE-2026-139153: nvmet-tcp: stop listening when a port is removed
      CVE-2026-139155: nvmet-auth: take only AUTH_Negotiate for a negotiati=
on
      CVE-2026-139157: nvmet: use the enabled transport when disabling a po=
rt
      CVE-2026-139158: nvmet: protect nvmet_ports_list with nvmet_config_se=
m
      CVE-2026-139159: nvmet: prevent double-free after metadata SGL alloca=
tion failure
      CVE-2026-139169: net: lan966x: release the in-flight slot of a stale =
TX skb
      CVE-2026-139178: net: lan966x: do not inject uninitialised bytes past=
 skb->len
      CVE-2026-139179: net: xps: bound the cleanup loop by the old map's nu=
m_tc
      CVE-2026-139182: net: tun: hold napi_mutex when deleting NAPI in tun_=
detach_all()
      CVE-2026-139183: net: usb: cdc_mbim: don't enable BHs in tx_fixup und=
er netpoll
      CVE-2026-139184: net: usb: cdc_ncm: don't enable BHs in tx_fixup unde=
r netpoll
      CVE-2026-139185: net: atlantic: Unregister before clearing RXNFC rule=
s
      CVE-2026-139187: tipc: fix refcount panic in tipc_rcv() when receivin=
g shared skb
      CVE-2026-139189: net/sched: taprio: unwind the netdevice notifier if =
register_qdisc() fails
      CVE-2026-139191: ASoC: codecs: wsa883x: disable runtime PM on unbind
      CVE-2026-139195: libceph: reject bad connect_seq in msgr1 READY reply
      CVE-2026-139196: ceph: don't keep a mon_addr string that failed to pa=
rse
      CVE-2026-139201: netlink: fix out-of-bounds bitmap access clearing st=
ale mc groups
      CVE-2026-139205: bpf: Propagate btf_add_type() errors in btf_check_al=
l_metas()
      CVE-2026-139206: net/sched: etf: initialise the sock_exterr_skb befor=
e filling it
      CVE-2026-139209: net: sparx5/lan969x: do not read past skb->len when =
injecting a frame
      CVE-2026-139211: sctp: reject forged cookie peer_addr with unknown ad=
dress family
      CVE-2026-139212: regulator: irq: freeze deferred hardware access duri=
ng suspend
      CVE-2026-139213: ASoC: amd: raven: Fix memory leak in acp3x_dma_close=
()
      CVE-2026-139215: nsproxy: Fix cred leak in the error path of prepare_=
nsset()
      CVE-2026-139218: tipc: fix use-after-free of broadcast reception link=
 at node release
      CVE-2026-139219: net: shrink the payload-only part of skb dataref to =
one bit
      CVE-2026-139222: ionic: fix port_info use-after-free on firmware reco=
very
      CVE-2026-139223: nvme-fabrics: clear the poll map if no poll queues a=
re mapped
      CVE-2026-139224: nvme-fabrics: reset io_queues before computing the q=
ueue mapping
      CVE-2026-139228: ocfs2: initialize status waiters before publishing t=
hem
      CVE-2026-139229: ksmbd: reject foreign RPC pipe handles on IPC$ read =
and write
      CVE-2026-139232: ksmbd: fix link speed query in fsctl_query_iface_inf=
o_ioctl()
      CVE-2026-139236: ibmveth: wait for in-flight transmits in ibmveth_clo=
se()
      CVE-2026-139240: ibmveth: fix netpoll races with RX replenish
      CVE-2026-139241: team: reject CAN, IEEE 802.15.4 and 6LoWPAN devices =
in team_port_add
      CVE-2026-139242: ipv6: Hold RCU when emitting route hardware flags no=
tification
      CVE-2026-139243: net: axienet: release every RX buffer in axienet_dma=
_bd_release()
      CVE-2026-139246: net: hix5hd2: serialize timeout recovery with interf=
ace teardown
      CVE-2026-139249: tls: device: protect async RX resync state during de=
vice-down
      CVE-2026-139250: tcp: tcp_metrics: use the socket netns, not the dst =
device netns
      CVE-2026-139268: net/sched: act_api: reject duplicate actions in a ba=
tch
      CVE-2026-139272: ALSA: aloop: Keep the timer source alive until card =
release
      CVE-2026-139277: ALSA: pcm: Remove channel-map controls before freein=
g substreams
      CVE-2026-139279: netfilter: xt_dccp: handle reserved options as singl=
e-byte
      CVE-2026-139281: netfilter: nf_conntrack: avoid truncating IPv6 nexth=
dr offset
      CVE-2026-139282: octeontx2-af: Fix CQ enable state tracking after AQ =
writes
      CVE-2026-139283: ALSA: oss: Keep emulation modules loaded until objec=
t teardown
      CVE-2026-139284: ALSA: pcm: Protect the unregister notifier traversal
      CVE-2026-139287: RDMA/usnic: Bound buffer size to sizeof(buf) in flow=
info_read()
      CVE-2026-139288: RDMA/rxe: Clear pkt->qp before the early drop exits =
in rxe_rcv()
      CVE-2026-139289: RDMA/core: Free unpublished port statistics after in=
itial-read failure
      CVE-2026-139294: bpf: Use the socket of a sk_lookup test run under RC=
U
      CVE-2026-139298: bpf: Don't take a program with a target program for =
an iterator
      CVE-2026-139302: bpf: Don't take an extension for an iterator program
      CVE-2026-139309: bpf: Bound the nesting that the BTF show code follow=
s
      CVE-2026-139313: bpf: Clear sk_refcnt of a clone before its storage i=
s linked
      CVE-2026-139314: bpf: Update the SRH state if End.B6 fails late
      CVE-2026-139315: bpf: Pull the inner header for End.DT6 in End.BPF
      CVE-2026-139316: bpf: Validate the SRH which End.DT6 uncovers in End.=
BPF
      CVE-2026-139319: bpf: Don't let bpf_skb_adjust_room() use up the MSS
      CVE-2026-139327: bpf: Fix verifier WARN on narrow read of bpf_tcp_soc=
k u64 fields
      CVE-2026-139336: usbnet: fix smp_processor_id() use in preemptible co=
ntext
      CVE-2026-139337: ima: reject a kexec buffer whose declared size excee=
ds the buffer
      CVE-2026-139338: blk-iocost: account zone append completions in laten=
cy stats
      CVE-2026-139344: macsec: prevent AES-GCM nonce reuse after packet num=
ber wrap
      CVE-2026-139348: net/smc: hold a reference on net_device returned by =
pnet_find_base_ndev()
      CVE-2026-139350: IB/rdmavt: Fix error unwind path for qp_priv_init() =
in rvt_create_qp()
      CVE-2026-139351: ALSA: core: Serialize snd_refcount put and sync
      CVE-2026-139354: RDMA/rxe: bound the WQE opcode before indexing rxe_w=
r_opcode_info[]
      CVE-2026-139356: RDMA/rxe: validate inline sge_offset in finish_packe=
t() before indexing inline_data[]
      CVE-2026-139358: RDMA/rxe: reject IB_WR_REG_MR from user QPs in rxe_r=
eg_fast_mr()
      CVE-2026-139359: RDMA/rxe: refuse to destroy a QP with type 2 MWs sti=
ll bound
      CVE-2026-139361: ALSA: pcm: Add refcount for races between drain and =
unlink
      CVE-2026-139365: irqchip/gic-v3-its: Clear vpt_page after freeing the=
 pending table
      CVE-2026-139366: IB/IPoIB: Cancel normal flush work on device stop
      CVE-2026-139367: net: axienet: free outstanding TX buffers in axienet=
_dma_bd_release()
      CVE-2026-139368: scsi: libsas: Fix out-of-bounds memcpy() in sas_ssp_=
task_response()
      CVE-2026-139369: net/mlx5e: use skb_share_check() in the loopback sel=
ftest hook
      CVE-2026-139370: net: selftests: use skb_share_check() in the loopbac=
k receive hook
      CVE-2026-139371: Bluetooth: MSFT: Serialize handle map cleanup with e=
vent processing
      CVE-2026-139372: Bluetooth: btintel: Zero version data before parsing=
 TLVs
      CVE-2026-139373: Bluetooth: hci_sync: Protect IRK identity reads with=
 RCU
      CVE-2026-139375: Bluetooth: 6lowpan: Drain RCU readers on registratio=
n failure
      CVE-2026-139376: Bluetooth: msft: Lock failed probe cleanup against f=
eature readers
      CVE-2026-139377: Bluetooth: ISO: Hold the listener during disconnect =
notification
      CVE-2026-139378: Bluetooth: hci_sync: Serialize devcoredump reset dur=
ing device open
      CVE-2026-139379: Bluetooth: hci_core: Keep RCU protection through LTK=
 filtering
      CVE-2026-139380: Bluetooth: 6LoWPAN: Use RCU-safe device list removal
      CVE-2026-139382: rpmsg: virtio: fix error handling in TX buffer wait
      CVE-2026-139384: ALSA: pcm: Unlink substreams before releasing them
      CVE-2026-139385: ipvs: fix buffer overflow when sending sync messages
      CVE-2026-139386: ALSA: usb-audio: Use fixed control index for us16x08=
 mixer elements
      CVE-2026-139387: ALSA: line6: Use kzalloc() for PCM buffer allocation
      CVE-2026-139388: ALSA: jack: Fix kctl free at error in snd_jack_kctl_=
new()
      CVE-2026-139389: ocfs2: validate chunk and block counts of the local =
quota file
      CVE-2026-139390: ocfs2: fix possible deadlock between nfs_sync_rwlock=
 and fs_reclaim
      CVE-2026-139391: ocfs2: retain all security xattrs during inode creat=
ion
      CVE-2026-139392: lib: validate in-memory LZ4 chunk length
      CVE-2026-139398: ASoC: amd: vangogh: Fix acp5x_dma_close() being skip=
ped on rollback
      CVE-2026-139401: nvmet-auth: reject undersized AUTH_SEND payloads
      CVE-2026-139405: thermal/drivers/ti-soc-thermal: Cancel pending alert=
 work on remove
      CVE-2026-139406: comedi: pcmuio: validate the IRQs supplied by usersp=
ace
      CVE-2026-139407: comedi: pcmmio: validate the IRQ supplied by userspa=
ce
      CVE-2026-139408: comedi: dmm32at: validate the IRQ supplied by usersp=
ace
      CVE-2026-139409: comedi: dt2814: validate the IRQ supplied by userspa=
ce
      CVE-2026-139410: comedi: ni_atmio16d: validate the IRQ supplied by us=
erspace
      CVE-2026-139411: comedi: comedi_parport: validate the IRQ supplied by=
 userspace
      CVE-2026-139412: net: alacritech: fix dma_free_coherent() in error pa=
th
      CVE-2026-139415: RDMA/siw: Enforce IB_ACCESS_REMOTE_READ for read res=
ponses
      CVE-2026-139418: platform/olpc: Reserve space for a string terminator
      CVE-2026-139421: ALSA: jack: Remove debugfs before freeing unregister=
ed jacks
      CVE-2026-139424: wifi: ath11k: avoid IDR mutation during vif mgmt TX =
cleanup
      CVE-2026-139425: wifi: ath11k: avoid IDR mutation during pending mgmt=
 TX cleanup
      CVE-2026-139426: wifi: ath10k: avoid IDR mutation during TX cleanup
      CVE-2026-139429: mtd: rawnand: pl353: fix clk reference leak in pl35x=
_nfc_setup_interface()
      CVE-2026-139431: btrfs: zoned: fix double list add in btrfs_load_bloc=
k_group_zone_info
      CVE-2026-139432: btrfs: refactor read_key_bytes() to remove the dest_=
folio parameter
      CVE-2026-139441: ACPI: PCI: pci_link: clear driver_data before free
      CVE-2026-139445: RDMA/mlx5: Cancel software CQ notifications before t=
eardown
      CVE-2026-139446: RDMA/mlx5: Cancel deferred page-fault EQ work before=
 teardown
      CVE-2026-139447: xhci: dbc: lock the minor IDR on registration failur=
e
      CVE-2026-139458: PCI/P2PDMA: Safely terminate ACS redirect lists
      CVE-2026-139462: wifi: cfg80211: reg: protect regdb pointer with RCU
      CVE-2026-139465: wifi: mac80211: kill wake_txqs_tasklet on unregistra=
tion
      CVE-2026-139466: wifi: mac80211: mesh: use hlist_add_head_rcu()
      CVE-2026-139467: wifi: ath6kl: don't take RTNL in del_virtual_intf
      CVE-2026-139469: ALSA: line6: Fix potential OOB write in line6_captur=
e_copy()
      CVE-2026-139470: ALSA: line6: Reject too small max packet sizes
      CVE-2026-139471: ALSA: caiaq: Fix races at MIDI URB and trigger acces=
ses
      CVE-2026-139473: nilfs2: reject non-regular inodes in dsync recovery
      CVE-2026-139477: ALSA: info: Fix memory leak at card removal
      CVE-2026-139478: ALSA: core: Add missing barriers for power_ref vs ca=
rd->shutdown
      CVE-2026-139479: ALSA: hda: Fix potential UAF for gating jack
      CVE-2026-139492: wifi: mt76: mt7615: validate MCU response lengths
      CVE-2026-139495: wifi: mt76: usb: fix source overread in mt76u_copy
      CVE-2026-139501: wifi: mt76: mt7915: check default EEPROM firmware si=
ze before copying
      CVE-2026-139503: PCI/AER: Fix struct pci_dev reference leak in aer_pr=
ocess_err_devices()
      CVE-2026-139506: ocfs2: reject inconsistent xattr bucket during defra=
g
      CVE-2026-139510: nilfs2: fix link count underflow when removing corru=
pted directory
      CVE-2026-139511: efi/libstub: Fix error unwind freeing fdt in allocat=
e_new_fdt_and_exit_boot()
      CVE-2026-139517: floppy: unregister platform device on add_disk failu=
re
      CVE-2026-139518: floppy: avoid NULL deref in reset_interrupt when con=
t is cleared
      CVE-2026-139521: NFS: filelayout: calculate dense stripe width in 64 =
bits
      CVE-2026-139522: dmaengine: plx_dma: fix NULL pointer deref in plx_dm=
a_isr()
      CVE-2026-139523: dmaengine: ioat: disable relaxed ordering before reg=
istering the device
      CVE-2026-139528: wifi: carl9170: NUL terminate string in debugfs
      CVE-2026-139529: wifi: b43legacy: debugfs: NUL terminate string in de=
bugfs
      CVE-2026-139530: wifi: b43: don't pass unterminated string to sscanf(=
)
      CVE-2026-139534: ASoC: rt711-sdca: always cancel jack work on remove
      CVE-2026-139535: ASoC: rt711-sdw: always cancel jack work on remove
      CVE-2026-139536: ASoC: rt5682-sdw: always cancel jack work on remove
      CVE-2026-139537: power: supply: ab8500_fg: Finalize current measureme=
nts
      CVE-2026-139541: md/raid5: drain released_stripes before destroying t=
he cache
      CVE-2026-139542: md: take reconfig_mutex when enabling PPL on an inac=
tive array
      CVE-2026-139548: platform/chrome: cros_ec_typec: Validate SVID and mo=
de counts in discovery data
      CVE-2026-139549: nvdimm/pmem: Release gendisk on probe failure
      CVE-2026-139551: drm/tegra: Drop reference on postfence
      CVE-2026-139552: drm/tegra: Don't pass an ERR_PTR to drm_syncobj_repl=
ace_fence()
      CVE-2026-139557: misc: enclosure: fix UAF on device_register() failur=
e
      CVE-2026-139562: staging: sm750fb: free cmap on framebuffer release
      CVE-2026-139568: ARM: mvebu: fix Cortex-A9 errata selection for Armad=
a 38x
      CVE-2026-139570: RDMA/hfi1: quiesce SDMA asynchronous cleanup on exit
      CVE-2026-139571: RDMA/hfi1: shut down the trap timer before unregiste=
ring
      CVE-2026-139572: RDMA/siw: Fix length of first chunk in siw_try_1seg(=
)
      CVE-2026-139573: RDMA/rtrs-clt: Validate peer-supplied IO completion =
msg_id
      CVE-2026-139574: RDMA/rtrs-clt: Don't WARN on unexpected info-respons=
e opcode
      CVE-2026-139581: RDMA/rtrs-clt: Reject invalid queue_depth from the p=
eer
      CVE-2026-139582: RDMA/nldev: Fix NULL deref in dumps of objects aband=
oned by DRIVER_FAILURE
      CVE-2026-139583: clk: ti: adpll: unregister OF clock provider on remo=
ve
      CVE-2026-139584: IB/mad: fix UAF and double-free in RMPP receive reas=
sembly
      CVE-2026-139588: media: venus: Drop session events without an instanc=
e
      CVE-2026-139589: RDMA/bnxt_re: Fix the PD and DPI table size
      CVE-2026-139590: IB/isert: Don't share drop_cmd_list across concurren=
t connection teardowns
      CVE-2026-139591: RDMA/mlx5: Restore mr->pi_mr after temporary stack-l=
ocal assignment
      CVE-2026-139592: RDMA/mlx5: Initialize QP/RQ/SQ resource refcount bef=
ore publishing it
      CVE-2026-139594: RDMA/mlx5: Set RQ event handler for raw-packet QP
      CVE-2026-139595: RDMA/mlx5: Set SRQ event handler before xarray inser=
tion
      CVE-2026-139596: RDMA/mlx5: Set WQ event handler before firmware RQ i=
nsertion
      CVE-2026-139598: RDMA/hns: Pin CQ buffer writable to match device DMA=
 write access
      CVE-2026-139600: wifi: mac80211: Fix a race when expiring a mesh path
      CVE-2026-139610: hfs/hfsplus: serialize B-tree close against folio re=
lease
      CVE-2026-139614: mtd: block: prevent reclaim I/O during request proce=
ssing
      CVE-2026-139627: ASoC: fsl_asrc: check the second front-end DMA chann=
el
      CVE-2026-139631: mfd: intel_quark_i2c_gpio: Manage the fixed-rate clo=
ck
      CVE-2026-139642: swim: Fix buffer overflow
      CVE-2026-139643: RDMA/mlx5: Guard steering anchor resource destructio=
n on create error
      CVE-2026-139644: crypto: ccp - kill v5 IRQ tasklet during teardown
      CVE-2026-139645: crypto: ccp - kill v3 IRQ tasklet during teardown
      CVE-2026-139650: RDMA/mlx5: Fix RQ resource reference leak in mlx5_ib=
_wq_event()
      CVE-2026-139651: RDMA/cxgb4: Fix skb reference leak in rx_pkt()
      CVE-2026-139654: wifi: rtl8xxxu: free RX skb when URB submission fail=
s
      CVE-2026-139658: pstore: reject persistent RAM zones too small for th=
e buffer header
      CVE-2026-139661: bpf, lsm: Reject writes into the BPF LSM program con=
text
      CVE-2026-139663: ACPI: CPPC: Validate the _CPC package header
      CVE-2026-139664: RDMA/uverbs: Drop restrack ref on ib_init_ucontext()=
 failure in GET_CONTEXT
      CVE-2026-139666: interconnect: exynos: Remove the PM QoS request on u=
nbind
      CVE-2026-139667: crypto: atmel-sha - reject initialization without a =
device
      CVE-2026-139674: drm/amd/pm: bound SCLK FCW range entries to the tabl=
e size
      CVE-2026-139680: md/raid5: setup_conf: Fix null-ptr-def in error hand=
ling path
      CVE-2026-139682: md/raid5: don't BUG() on an inconsistent reshape sta=
te from the superblock
      CVE-2026-139683: md: reject v0.90 arrays with too many devices
      CVE-2026-139684: md/raid10: fix missing wakeup in wait_barrier_nolock
      CVE-2026-139685: staging: iio: adc: ad7816: Fix DMA safety issues in =
SPI transfers
      CVE-2026-139690: RDMA/uverbs: Make CQ handle mandatory for WQ creatio=
n
      CVE-2026-139691: RDMA/rxe: Use validated num_sge in local buffer
      CVE-2026-139695: wifi: wfx: fix use-after-free of the cooling work on=
 device removal
      CVE-2026-139696: ACPI: video: Fix backlight unregistration ordering
      CVE-2026-139699: virtio: synchronize callbacks after device reset
      CVE-2026-139704: gfs2: Fix journaled truncate range end offset
      CVE-2026-139710: sit: fix UAF in ipip6_tunnel_del_prl()
      CVE-2026-139711: PCI: endpoint: pci-epf-vntb: Serialize virtual PCI b=
us scan
      CVE-2026-139712: dmaengine: dw-axi-dmac: Fix LLI dump out-of-bounds a=
ccess
      CVE-2026-139713: usb: gadget: f_mass_storage: ignore class requests w=
hile inactive
      CVE-2026-139714: usb: gadget: composite: avoid warning on aborted del=
ayed status
      CVE-2026-139716: usb-storage: alauda: fix out-of-bounds zone index
      CVE-2026-139717: usb-storage: alauda: check the return value of alaud=
a_read_map()
      CVE-2026-139718: usb: image: microtek: stop SG processing after trans=
fer errors
      CVE-2026-139720: scsi: mpi3mr: Fix use-after-free of the firmware eve=
nt workqueue
      CVE-2026-139722: scsi: mpi3mr: Fix out-of-bounds read in PCIe topolog=
y change events
      CVE-2026-139723: scsi: mpi3mr: Fix buffer overflow in the BSG target =
device map
      CVE-2026-139724: scsi: mpi3mr: Fix out-of-bounds phy array access on =
link change
      CVE-2026-139725: scsi: mpi3mr: Fix out-of-bounds read of event data
      CVE-2026-139726: scsi: mpi3mr: Fix out-of-bounds read in SAS topology=
 change events
      CVE-2026-139727: scsi: mpi3mr: Fix target device reference leak in de=
vice removal handshake
      CVE-2026-139728: scsi: mpi3mr: Fix out-of-bounds bitmap access during=
 device removal
      CVE-2026-139729: scsi: mpi3mr: Fix out-of-bounds sense buffer access
      CVE-2026-139730: scsi: mpi3mr: Fix out-of-bounds reply frame access
      CVE-2026-139731: scsi: mpi3mr: Fix buffer overflow when caching log d=
ata
      CVE-2026-139732: scsi: mpi3mr: Fix target device reference leak in BS=
G task management
      CVE-2026-139733: scsi: mpi3mr: Fix I/O block counter leak on admin re=
quest post failure
      CVE-2026-139734: scsi: mpi3mr: Fix out-of-bounds read when copying BS=
G MPI requests
      CVE-2026-139735: scsi: mpi3mr: Fix buffer overflow in BSG passthrough=
 request copy
      CVE-2026-139739: wifi: ath11k: fix locking problem in ath11k_dp_rx_ti=
d_del_func()
      CVE-2026-139740: dmaengine: xilinx_dma: Move descriptors to done list=
 based on completion bit
      CVE-2026-139742: dmaengine: sun6i-dma: Fix use-after-free in error ha=
ndling paths
      CVE-2026-139753: ACPI: extlog: Validate elog record length before wal=
king sections
      CVE-2026-139754: efi/cper: Reject an error status block length that w=
raps a u32
      CVE-2026-139755: efi/cper: Reject CPER records with an out-of-range e=
rror_data_length
      CVE-2026-139757: crypto: asymmetric_keys - fix OOB read in pefile_par=
se_binary
      CVE-2026-139760: wifi: mac80211: fix unauthorised port check for enca=
p offload
      CVE-2026-139766: PCI: endpoint: pci-epf-vntb: Pass PF/VF number when =
BAR programming
      CVE-2026-139767: remoteproc: imx_dsp: Acquire runtime PM before addin=
g carveouts
      CVE-2026-139770: dlm: validate lock modes in recovery messages
      CVE-2026-139775: microblaze: prevent ptrace writes to MSR and pt_mode
      CVE-2026-139776: soc: qcom: apr: clean up failed service registration=
s
      CVE-2026-139778: regulator: fixed: reject incompatible platform devic=
es
      CVE-2026-139782: comedi: addi_apci_3xxx: fix subdevice count underall=
ocation
      CVE-2026-139783: ovl: inherit FMODE_NONOTIFY when reading directory l=
ayers
      CVE-2026-139784: ASoC: qcom: q6apm: clear g_apm on driver removal
      CVE-2026-139790: drm/amdgpu: cancel idle work in hw_init failure path=
s for vcn/uvd/vce/jpeg
      CVE-2026-139792: ALSA: pcm: Prevent O_APPEND open on OSS streams
      CVE-2026-139794: f2fs: fix to fetch ino via ino_of_node() under cache=
 lock
      CVE-2026-139796: ocfs2/heartbeat: serialize concurrent writes to a re=
gion's dev attribute
      CVE-2026-139800: 9p/xen: drain response work after unbinding IRQ
      CVE-2026-139801: KVM: nSVM: Check validity of vmcs01 save area copied=
 from SMRAM on RSM
      CVE-2026-72315: smb: client: fix busy dentry warning on unmount after=
 DIO
      CVE-2026-80612: net: lwtunnel: Drop skb metadata before LWT encapsula=
tion
      CVE-2026-89534: svcrdma: Clear sc_cm_id when ADDR_CHANGE replacement =
fails
      CVE-2026-89556: module: validate string table section types
      CVE-2026-89566: jbd2: check need_resched() when skipping busy checkpo=
int buffers
      CVE-2026-89567: jbd2: bound shrinker scans by examined checkpoint buf=
fers
      CVE-2026-89793: ublk: clear VM_MAYWRITE on read-only ublk char device=
 mmap
      CVE-2026-89812: drm/amdgpu: force complete the MES ring fences on res=
et
      CVE-2026-89929: KVM: nVM: Ensure INVVPID is emulated on the correct p=
hysical CPU
      CVE-2026-90036: NFSD: Prevent client use-after-free during blocked-lo=
ck reaping
      CVE-2026-90262: btrfs: retry verity reads for not-uptodate Merkle fol=
ios
      CVE-2026-93221: nfsd: convert nfsd_net boolean flags to unsigned long=
 flags word
      CVE-2026-93240: memcg: make the v1 soft limit knob inert
      CVE-2026-93241: memcg: bypass the reclaim and oom killer for dying ta=
sks once oom_reaper is done
      CVE-2026-97562: smb: client: pin DFS superblock in iterator callback
      CVE-2026-97619: io_uring/rw: end write accounting from ->ki_complete
      CVE-2026-97906: bootconfig: Fix integer overflow in initrd size check
      CVE-2026-97918: tracing: Undo the registration when enabling the hist=
ogram trigger fails
      CVE-2026-97929: ALSA: usbusx2y: validate URB actual_length in interru=
pt callback
      CVE-2026-97933: tracing: Take trace_array reference when opening a tr=
acer options file
      CVE-2026-97938: reboot: fix cad_pid use-after-free race
      CVE-2026-97949: configfs: unhash the dentry before dropping the item =
in rmdir
      CVE-2026-97950: configfs: pin the symlink target's dirent instead of =
chasing ->ci_dentry
      CVE-2026-98109: Bluetooth: hci_core: Fix race condition during device=
 registration
      CVE-2026-98174: smb: client: fix rlist race and missing initializatio=
n
      CVE-2026-98175: smb: client: cancel reconnect work in clean_demultipl=
ex_info()
      CVE-2026-98176: drm/amdkfd: Avoid integer underflow with ffs in EOP r=
ing size calc
      CVE-2026-98177: drm/amdkfd: Avoid integer underflow in EOP ring size =
calculation.
      CVE-2026-98179: drm/amdgpu: fix rmmio iounmap skipped on device remov=
al
      CVE-2026-98180: drm/msm: RCU-free the scheduler-containing ring and V=
M objects
      CVE-2026-98182: wifi: mac80211: refuse to make a monitor active when =
it has no queue
      CVE-2026-98212: mmc: hsq: Fix use-after-free in retry work
      CVE-2026-98216: IB/hfi1: Fix the PIO_CRED credit-return mmap
      CVE-2026-98222: KEYS: encrypted: fix integer overflow of datablob_len
      CVE-2026-98229: xfrm: save input state data before secpath resets
      CVE-2026-98248: arm64: percpu: Fix LSE operations on {8,16}-bit types
      CVE-2026-98254: swiotlb: use the adjusted address for the highmem pag=
e lookup
      CVE-2026-98266: ALSA: core: Fix potential UAF after asynchronous card=
 release
      CVE-2026-98387: s390/crypto: Fix skcipher_walk return code handling i=
n aes_s390
      CVE-2026-98389: drm/amdgpu: skip gfx switch_power_profile during GPU =
reset
      CVE-2026-98435: EDAC/altera: Use parent device for devres in altr_por=
tb_setup()
      CVE-2026-98439: smb/server: cancel async requests when closing connec=
tion
      CVE-2026-98449: smb: client: delete compound mids on send failure bef=
ore unlock
      CVE-2026-98452: smb: client: clean up failed cached directory opens
      CVE-2026-98466: KVM: arm64: Transfer the hyp stack pages out of the h=
ost stage-2
      CVE-2026-98503: packet: use ubuf_info completion for TX_RING packets
      CVE-2026-98505: mm/damon/vaddr: avoid hw-driven pte updates during da=
mon_hugetlb_mkold()
      CVE-2026-98506: mm/hugetlb: do not dissolve gigantic pages without ru=
ntime support
      CVE-2026-98525: mctp: route: iterate socket tag list in mctp_lookup_p=
realloc_tag()
      CVE-2026-98539: fs/ntfs3: use d_instantiate_new() in ntfs_create_inod=
e() and murder syzbot's "WARNING in do_new_mount" saga
      CVE-2026-98665: iio: health: max30102: fix NULL dereference in interr=
upt handler
      CVE-2026-98682: smb: client: drain and invalidate before server-side =
copy/clone
      CVE-2026-98683: smb: client: flush dirty data before zeroing a range
      CVE-2026-98684: smb: client: flush and commit data before querying al=
located ranges
      CVE-2026-98685: smb: client: discard post-EOF pagecache when extendin=
g a file via clone range
      CVE-2026-98714: KVM: SVM: Update control fields on #VMEXIT if and onl=
y if VMRUN succeeded
      CVE-2026-98715: KVM: SVM: Preserve TLB control (i.e. pending TLB flus=
h) on failed VMRUN
      CVE-2026-98720: KVM: nVMX: Force MSR bitmap refresh if runtime eVMCS =
controls are modified
      CVE-2026-98734: Bluetooth: hci_core: Serialize SCO and ISO scheduling=
 with teardown
      CVE-2026-98738: Bluetooth: Serialize SMP remote OOB data access
      CVE-2026-98786: drm/amd/display: guard dc_sink dereferences in MST mo=
de validation
      CVE-2026-98852: net: extend IPv6 exthdr detection of tunneled packets
      CVE-2026-98859: HID: multitouch: stop the release timer from being re=
armed on remove
      CVE-2026-98863: KVM: x86: Re-pend GET_NESTED_STATE_PAGES if getting s=
aid pages fails
      CVE-2026-98978: namespace: never expire a locked mount
      CVE-2026-98989: namespace: check a recursive bind mount for mount nam=
espace loops
      CVE-2026-99021: regulator: of: fill in supply names in of_regulator_b=
ulk_get_all()
      CVE-2026-99026: net: team: free skb when broadcast has no txable port
      CVE-2026-99076: ipv6: udp: Create exceptions before socket matching
      CVE-2026-99086: dm-integrity: validate the superblock on resume
      CVE-2026-99087: dm-integrity: fix NULL pointer dereference when the '=
R' flag is used
      CVE-2026-99090: drm/amdgpu: serialize vblank counter reads against GP=
U reset
      CVE-2026-99109: smb: client: reject SetEA requests that do not fit th=
e request buffer
      CVE-2026-99122: vsock/vmci: validate packet source for connected sock=
ets
      CVE-2026-99146: drm/i915/dmc: Add sanity check for DMC load address
      CVE-2026-99172: ipc: drop the mqueue mount with kern_unmount() on set=
up failure
      CVE-2026-99178: x86/kvm: Don't consume async #PF flags on a kernel #P=
F in NMI context
      CVE-2026-99270: tcp: Fix potential UAF in reqsk_timer_handler().
      CVE-2026-99271: ALSA: line6: Clear prev_fbuf on capture buffer releas=
e
      CVE-2026-99272: smb: client: validate the data area in SMB2_read()
      CVE-2026-99273: ksmbd: reserve space for the UTF-16 terminator in str=
eam info
      CVE-2026-99274: smb: client: fix fiemap wild read on empty truncated =
response
      CVE-2026-99281: tun: Require CAP_NET_ADMIN to attach to an ownerless =
device
      CVE-2026-99282: net/sched: sch_teql: fix use-after-free on lower qdis=
c drop
      CVE-2026-99283: netfilter: conntrack: tcp: use UNACK timeout for non-=
closing RST packets
      CVE-2026-99284: net: skbuff: propagate shared-frag marker in skb_zero=
copy()
      CVE-2026-99286: xen-netback: Fix XenBus connection failure cleanup
      CVE-2026-99287: xen-netback: Zero out sring pointers on unmap
      CVE-2026-99288: inet: reject unhashed sockets during established look=
ups
      CVE-2026-99292: smb: client: fix slab-out-of-bounds write in id_mode_=
to_cifs_acl()
      CVE-2026-99296: libceph: bound mon_command ack decode to front len
      CVE-2026-99297: media: em28xx: fix double free in em28xx_alloc_urbs
      CVE-2026-99298: net: ipv4: add zero check for snd_cwnd_clamp
      CVE-2026-99299: media: em28xx: reject audio endpoint with zero packet=
 size
      CVE-2026-99300: media: go7007: only set audio_enabled if go7007_snd_i=
nit() succeeded
      CVE-2026-99302: nvmet-rdma: reject short connection requests
      CVE-2026-99303: speakup: Fix NULL pointer dereference on VT switch + =
selection
      CVE-2026-99304: ceph: fix integer overflow in the snap trace bounds c=
heck
      CVE-2026-99305: fbdev: udlfb: don't rebuild the mode list while the f=
ramebuffer is in use
      CVE-2026-99306: ceph: reject mdsmaps that claim more than CEPH_MAX_MD=
S ranks
      CVE-2026-99308: usb: xhci: Fix bounce buffer overflow
      CVE-2026-99309: ksmbd: fix overflow in dacloffset bounds check in bui=
ld_sec_desc()
      CVE-2026-99310: nfsd: hold cl_lock in client_has_openowners()
      CVE-2026-99312: KVM: x86: Unconditionally reset MMU context when emul=
ating INIT
      CVE-2026-99314: ALSA: us122l: Add missing NULL check in usb_stream_hw=
dep_mmap()
      CVE-2026-99315: ALSA: us122l: Fix NULL dereference at hwdep open and =
release
      CVE-2026-99316: ALSA: usx2y: Initialize idle URBs before submitting s=
treams
      CVE-2026-99317: ALSA: hwdep: Serialize DSP load requests
      CVE-2026-99318: ALSA: bcd2000: Fix use-after-free of MIDI URBs on fil=
e close
      CVE-2026-99319: ALSA: usx2y: Refuse a retried DSP load after a failur=
e
      CVE-2026-99320: ipv6: raw: fix use-after-free in rawv6_send_hdrinc()
      CVE-2026-99323: ksmbd: fix invalid pointer dereference when get_inode=
_acl() fails
      CVE-2026-99324: ksmbd: fix out-of-bounds read when padding the final =
compound response
      CVE-2026-99327: HID: roccat: kovaplus: reject short button reports
      CVE-2026-99328: HID: picoLCD: check for fb_deferred_io_init() error
      CVE-2026-99331: HID: cp2112: validate response report lengths
      CVE-2026-99332: HID: core: Fix out-of-bounds left shift by 32 in s32t=
on()
      CVE-2026-99333: HID: amd_sfh: Use report type from request node
      CVE-2026-99334: KVM: PPC: Book3S HV: Add preempt_disable() around vir=
tual-mode HPTE bit-lock users
      CVE-2026-99339: KVM: x86: Zero reserved synic flags when delivering m=
essage to avoid stack leak
      CVE-2026-99341: KVM: x86: Request event processing for exception VM-E=
xits
      CVE-2026-99343: KVM: x86/mmu: Bug the VM if KVM attempts to walk more=
 levels than the MMU has
      CVE-2026-99344: KVM: nSVM: Ignore EFER.LMA if EFER.LME=3D0 when prepa=
ring L2 state
      CVE-2026-99345: KVM: nSVM: Reject KVM_SET_NESTED_STATE if L1 has EFER=
.LMA=3D1 && EFER.LME=3D0
      CVE-2026-99346: KVM: SVM: Trigger new ASID allocation in both VMCBs o=
n pCPU switch
      CVE-2026-99347: ALSA: x86: hdmi: fix chmap array missing terminator e=
ntry
      CVE-2026-99348: afs: Fix afs to abort the rxrpc call on send error
      CVE-2026-99350: rxrpc: Fix update of call->tx_pending without holding=
 lock
      CVE-2026-99351: sunrpc: treat empty auth.unix.gid replies as negative=
 entries
      CVE-2026-99352: SUNRPC: trace an accepted transport before publishing=
 it
      CVE-2026-99353: SUNRPC: Reject a socket that already has an svc_sock =
attached
      CVE-2026-99354: sunrpc: pin gss module across auth_domain RCU free
      CVE-2026-99355: SUNRPC: fix oversized GSS proxy token copy
      CVE-2026-99357: SUNRPC: Copy the deferred RPC Call from the head buff=
er
      CVE-2026-99358: nfsd: zero NFSv4 COMPOUND tag padding
      CVE-2026-99361: nfsd: propagate SETXATTR value decode errors
      CVE-2026-99362: nfsd: preflight SEQUENCE replies before accepting a s=
lot
      CVE-2026-99363: NFSD: Map flex file layout IDs through the request's =
user namespace
      CVE-2026-99365: nfsd: Fix id-to-name cache entry leak in idtoname_par=
se()
      CVE-2026-99366: nfsd: don't modify a session slot when replaying its =
cached reply
      CVE-2026-99367: NFSD: Don't complete a cld upcall the daemon has not =
read
      CVE-2026-99368: NFSD: Do not send CB_RECALL_ANY to NFSv4.0 clients
      CVE-2026-99370: NFSD: copy SETXATTR data from all XDR buffer segments
      CVE-2026-99371: nfsd: clear XDR padding in GETXATTR replies
      CVE-2026-99375: NFSv4/flexfiles: fail I/O to the data server once a l=
ock is lost
      CVE-2026-99376: NFSv4/pnfs: Free the netid when draining a data-serve=
r address list
      CVE-2026-99377: NFSv4/pnfs: bound the CB_NOTIFY_DEVICEID array count =
before allocating
      CVE-2026-99378: pnfs/blocklayout: Complete a device upcall when the p=
ipe is closed
      CVE-2026-99379: smb: client: validate SMB1 EA list bounds before pars=
ing
      CVE-2026-99384: smb: client: fix OOB read of the resume name sent in =
TRANS2_FIND_NEXT2
      CVE-2026-99385: smb: client: fix buffer overflow in SMB2_tcon()
      CVE-2026-99387: smb: client: bound POSIX lock data area by response l=
ength
      CVE-2026-99388: smb: smbdirect: fix buffer length underflow in RDMA t=
ransfers
      CVE-2026-99389: smb: server: size directory name conversion buffer co=
rrectly
      CVE-2026-99395: xfs: bound inode fork length against the fork size du=
ring log recovery
      CVE-2026-99396: xfs: bound da-node entry count against the correct ge=
ometry
      CVE-2026-99399: xfs: reject remote xattr entries with an out-of-range=
 value length
      CVE-2026-99400: xfs: reject out-of-range attribute value lengths in x=
fs_attr_copy_value
      CVE-2026-99403: xfs: mark overfull dabtree node blocks as corrupt
      CVE-2026-99404: xfs: check fork type against dabtree block magic numb=
er
      CVE-2026-99414: ovl: skip copy up of empty security.capability
      CVE-2026-99415: ovl: set the revalidate flags after d_instantiate()
      CVE-2026-99416: ovl: read the nlink xattr of every indexed non-dir
      CVE-2026-99417: ovl: fix a torn path in ovl_get_redirect()
      CVE-2026-99418: ovl: do not copy up an xattr value that was never rea=
d
      CVE-2026-99419: ovl: do not copy up a dentry that was removed
      CVE-2026-99420: ovl: check that the parents of volatile/dirty are dir=
s
      CVE-2026-99422: ovl: use the pinned upper dir in ovl_fix_origin()
      CVE-2026-99423: ovl: take a snapshot of the name for copy up
      CVE-2026-99424: ovl: set OVL_WHITEOUTS before publishing the upper di=
r
      CVE-2026-99425: ovl: hold a reference on the parent in readdir
      CVE-2026-99426: smb: client: hold server info until cifsd exits
      CVE-2026-99427: smb: client: fix OOB last_entry pointer from unbounde=
d LastNameOffset
      CVE-2026-99428: ocfs2: snapshot dentry names in file and setattr trac=
es
      CVE-2026-99429: ocfs2: pin refcount trees before dropping the lookup =
lock
      CVE-2026-99430: ocfs2: fix chunk number of the first chunk in a local=
 quota file
      CVE-2026-99431: ocfs2: cancel quota sync work before freeing quota in=
fo
      CVE-2026-99432: ocfs2/dlm: hold the lookup reference across convert A=
ST enqueue
      CVE-2026-99433: ocfs2/dlm: hold a lock reference across grant AST enq=
ueue
      CVE-2026-99434: ocfs2/heartbeat: unlink live slots when their node is=
 missing
      CVE-2026-99438: media: rc: mce_kbd: Fix inconsistent locking of keylo=
ck
      CVE-2026-99441: nvmet-auth: serialize access to DH-HMAC-CHAP state to=
 fix UAF
      CVE-2026-99446: phy: core: Fix race-condition between _of_phy_get() a=
nd try_module_get()
      CVE-2026-99448: ufs: use u64 for directory size in ufs_last_byte
      CVE-2026-99449: usb: gadget: fix refcount underflow in gadgetfs_bind(=
) error path
      CVE-2026-99452: wifi: ath9k: delete channel-context timers on deinit
      CVE-2026-99453: xen-blkfront: unbind irq before tearing down ring and=
 shadow requests
      CVE-2026-99454: staging: rtl8723bs: fix protected RX frame validation=
 in decrypt path
      CVE-2026-99455: serial: core: shut down initialized port on removal
      CVE-2026-99456: scsi: dc395x: sync the waiting_timer before freeing t=
he host
      CVE-2026-99460: mptcp: hold MP_JOIN msk ref when cloning reqsk
      CVE-2026-99461: mm: khugepaged: fix swap entry value to folio_pfn()
      CVE-2026-99465: media: microchip-isc: take a reference on the parsed =
endpoints
      CVE-2026-99466: media: microchip-csi2dc: fix async notifier leak on p=
robe error path
      CVE-2026-99468: media: imx-jpeg: cancel timeout worker when streaming=
 stops
      CVE-2026-99469: media: gspca: use vb2_video_unregister_device() on di=
sconnect
      CVE-2026-99470: media: cx23885: unregister DVB bus when SP2 CI setup =
fails
      CVE-2026-99471: KVM: PPC: Book3S HV: Add SRCU protection for virtual-=
mode HPT hcalls
      CVE-2026-99474: HID: hiddev: keep state alive through disconnect unlo=
ck
      CVE-2026-99475: genirq: Defer kfree(irqaction) until irq_thread_dtor(=
) finishes
      CVE-2026-99479: fbdev: atmel_lcdfb: Prevent FIFO work after removal
      CVE-2026-99484: ALSA: emux: Fix UAF of soundfont zones at note-on
      CVE-2026-99488: klist: avoid accesses after waking klist_remove()
      CVE-2026-99489: HID: wacom: Redesign shared sibling data lifecycle
      CVE-2026-99490: HID: wacom: Fix Use-After-Free in wacom_bamboo_pad
      CVE-2026-99491: HID: wacom: Fix Use-After-Free in wacom_intuos_pad
      CVE-2026-99492: HID: wacom: Advertise SW_MUTE_DEVICE capability prior=
 to registration
      CVE-2026-99494: s390/zcrypt: Fix out-of-bounds ptr advance in cca_que=
ry_crypto_facility()
      CVE-2026-99496: s390/vmcp: Initialize full session info to zero
      CVE-2026-99497: s390/probes: Fix wrong opcode for cgrb fixup
      CVE-2026-99503: ata: sata_fsl: Fix use-after-free of host_priv on pro=
be() failure
      CVE-2026-99505: apparmor: fix a use-after-free in aa_lookupn_ns()
      CVE-2026-99507: mm/hugetlb: fix use-after-free in hugetlb_mfill_atomi=
c_pte()
      CVE-2026-99509: media: imon: fix use-after-free in display_close via =
dev_dbg
      CVE-2026-99510: media: hackrf: fix use-after-free in hackrf_alloc_urb=
s() error path
      CVE-2026-99511: media: cx23885: Fix use-after-free in cx23885_finidev=
 due to race condition
      CVE-2026-99512: media: au0828: fix use-after-free in bulk_timeout tim=
er on disconnect
      CVE-2026-99513: lockd: Fix use-after-free in nlmsvc_retry_blocked
      CVE-2026-99514: landlock: Fix superblock use-after-free in release_in=
ode()
      CVE-2026-99516: nvmet-fc: fix use-after-free in nvmet_fc_ls_create_co=
nnection()
      CVE-2026-99521: rapidio: mport_cdev: fix use-after-free in mport_mm_c=
lose()
      CVE-2026-99525: smb: client: fix use-after-free in cifs_ses_add_chann=
el()
      CVE-2026-99526: smb: client: fix use-after-free infoleak via the read=
dir resume name
      CVE-2026-99528: SUNRPC: fix netns use-after-free in write_gssp()
      CVE-2026-99529: wifi: b43: fix use-after-free in b43_bcma_remove()
      CVE-2026-99531: ksmbd: verify transform SessionId matches the decrypt=
ed header
      CVE-2026-99532: ksmbd: validate security descriptor offsets before po=
inter arithmetic
      CVE-2026-99534: ksmbd: prevent stale data from being written by SMB2 =
WRITE requests
      CVE-2026-99535: ksmbd: prevent share root removal through empty paths
      CVE-2026-99537: ksmbd: preserve unreadable named streams on open
      CVE-2026-99538: ksmbd: ignore network devices of other namespaces
      CVE-2026-99539: ksmbd: fix session reference leak on compounded SESSI=
ON_SETUP
      CVE-2026-99540: ksmbd: fix parent dentry lifetime in directory enumer=
ation
      CVE-2026-99543: backlight: qcom-wled: Fix NULL pointer dereference in=
 wled_remove()
      CVE-2026-99544: Drivers: hv: vmbus: Bounds check the shared ring buff=
er indices
      CVE-2026-99546: net/sched: cls_flower: avoid stale mask references af=
ter delete
      CVE-2026-99547: thunderbolt: Do not RPM complete unrelated subtrees o=
n unplug
      CVE-2026-99548: smb: client: fix early procfs exposure race
      CVE-2026-99549: smb: client: do not pass a NULL buf to is_oplock_brea=
k()
      CVE-2026-99550: ocfs2: pin owning modules for open debugfs files
      CVE-2026-99551: ocfs2: drain quorum work before removing the cluster
      CVE-2026-99552: ocfs2/dlm: drain join handlers before releasing modul=
e text
      CVE-2026-99554: net: usb: pegasus: do not advance rx_skb->data on dro=
pped frames
      CVE-2026-99555: media: usbtv: fix null-pointer dereference on disconn=
ect
      CVE-2026-99556: ksmbd: serialize directory emptiness checks with read=
dir
      CVE-2026-99557: ceph: fail readdir when the MDS reply carries no dirf=
rag
      CVE-2026-99558: blk-crypto: fix NULL deref and UAF in __blk_crypto_ev=
ict_key()
      CVE-2026-99561: fork: don't create io threads once PF_POSTCOREDUMP is=
 set
      CVE-2026-99565: ksmbd: wait for negotiation before receiving another =
PDU
      CVE-2026-99566: assoc_array: keep gc's cleanup out of the live tree o=
n allocation failure
      CVE-2026-99567: assoc_array: don't chain a new shortcut onto an exist=
ing one
      CVE-2026-99568: iommufd/iova_bitmap: Ensure that iova_bitmap_set() ha=
ndles the full IOVA
      CVE-2026-99569: f2fs: release a removed xattr node in roll-forward re=
covery
      CVE-2026-99574: f2fs: bound the SIT/NAT bitmaps by the checkpoint pac=
k
      CVE-2026-99575: f2fs: return -EIO for a lost inode block after cp_err=
or
      CVE-2026-99582: sctp: re-point retained control chunks on association=
 migration
      CVE-2026-99583: sctp: hold shkey across socket migration
      CVE-2026-99587: ata: libata-scsi: reject data-in commands with a data=
-out buffer
      CVE-2026-99588: batman-adv: tt: only update flags for TT events
      CVE-2026-99589: batman-adv: tt: clear ROAM flag when re-adding a pend=
ing local client
      CVE-2026-99590: ceph: clamp the inline data length in ceph_fill_inlin=
e_data()
      CVE-2026-99591: iommu/amd: Force device table to maximum size
      CVE-2026-99593: arm64: sdei: Preserve the interrupted context's excep=
tion registers
      CVE-2026-99594: arm64: kexec_file: Fix elf_headers memory leak in ret=
ry loop
      CVE-2026-99598: MIPS: sgi-ip32: Leave MACE PCI control alone in confi=
g accesses
      CVE-2026-99599: udf: don't use eloc after the end of the unallocated =
space table
      CVE-2026-99600: udf: fix preallocation discarding before an empty all=
ocation extent
      CVE-2026-99602: udf: don't let the extent type hide an exhausted free=
-space table extent
      CVE-2026-99603: mptcp: pm: kernel: use RCU to free endpoint listeners
      CVE-2026-99604: drm/etnaviv: Flush the tile status cache through both=
 the PE and BLT
      CVE-2026-99606: net/smc: don't spin in smc_rx_recvmsg() while a pipe =
holds spliced data
      CVE-2026-99608: ALSA: usx2y: Guard the playback copy
      CVE-2026-99609: ALSA: usx2y: Require a buffer of two URBs
      CVE-2026-99610: ALSA: caiaq: free the EP4 URB when input setup fails
      CVE-2026-99611: ALSA: line6: Reject capture buffers smaller than two =
packets
      CVE-2026-99613: ALSA: cs46xx: Handle SCB creation failures before der=
eferencing
      CVE-2026-99616: ovl: look up the index by the decoded origin
      CVE-2026-99617: arm64: mm: validate /dev/mem mmap ranges without over=
flow
      CVE-2026-99618: nvmet: don't return memory contents beyond valid data=
 when reading ANA log page
      CVE-2026-99620: drm/amdgpu: don't walk the CS chunks when allocating =
them failed
      CVE-2026-99628: drm/amd/display: Avoid closing unowned DDC pins
      CVE-2026-99629: drm/amdgpu: clear RB_OVERFLOW bit when enabling inter=
rupts for navi10_ih
      CVE-2026-99632: drm/amdkfd: use the queue's process info for the WPTR=
 BO eviction fence
      CVE-2026-99633: drm/amdgpu: keep the CS user fence BO in GTT
      CVE-2026-99635: vhost/vsock: size receive SKBs from declared payload
      CVE-2026-99637: ovl: inherit FMODE_NONOTIFY when opening directory re=
alfiles
      CVE-2026-99638: net/sched: clamp skb->queue_mapping before indexing t=
he tx queue
      CVE-2026-99644: mm/memory-tiers: unregister empty tiers outside memor=
y_tier_lock
      CVE-2026-99646: mm/vma: don't leak the charge for stack growth
      CVE-2026-99650: mm/ksm: fix use of a freed anon_vma at swap-in
      CVE-2026-99651: mm/ksm: reset the unstable trees of all nodes
      CVE-2026-99654: mm: fix unmap_mapping_range() beyond 4 GiB on 32-bit
      CVE-2026-99655: mm/memory: reject remote COW faults on PFN mappings
      CVE-2026-99656: mm/madvise: fix data loss from MADV_FREE on a KSM pag=
e
      CVE-2026-99657: mm/mmu_notifier: set ->mm only after mmgrab()
      CVE-2026-99658: mm/mmu_notifier: finish non-blocking interval invalid=
ation on error
      CVE-2026-99659: mm/mmu_gather: fix flushing ranges with 4 GiB or larg=
er
      CVE-2026-99661: mm/gup: check for overflow when converting nr_pages t=
o bytes in GUP-fast
      CVE-2026-99662: mm/gup: fix out-of-bounds write for nr_pages =3D=3D 0=
 in GUP-fast
      CVE-2026-99669: mm/huge_memory: fix truncate racing with PMD zapping
      CVE-2026-99670: can: dev: can_fill_info(): don't wake up controller i=
f interface is down
      CVE-2026-99671: can: raw, isotp: copy socket options outside of lock_=
sock()
      CVE-2026-99672: can: protect the receive lists with a per-device lock
      CVE-2026-99673: can: replace ARPHRD_CAN type checks with can_get_ml_p=
riv()
      CVE-2026-99674: can: dev: can_dropped_invalid_skb: drop CAN XL frames=
 on non-CAN XL devices
      CVE-2026-99675: nvmet: reject keep-alive timeouts that would overflow
      CVE-2026-99677: xfs: clamp the pNFS layout range to the maximum file =
size
      CVE-2026-99678: xfs: cap the block count of xfs_iomap_write_direct() =
at one extent
      CVE-2026-99680: xfs: mark the inode preallocated for pNFS write layou=
ts past EOF
      CVE-2026-99682: virtio_blk: use synchronous quiesce in virtblk_freeze=
_priv()
      CVE-2026-99683: vduse: fix VA/PA confusion in the coherent page fault=
 path
      CVE-2026-99684: hwrng: virtio - prevent use-after-free after a failed=
 restore
      CVE-2026-99685: iommu/virtio: Reset device before deleting virtqueues=
 on probe failure
      CVE-2026-99688: net/sched: sch_qfq: prevent aggregate self-replacemen=
t
      CVE-2026-99689: xfs: fix temporary cursor leak in btree shift corrupt=
ion paths
      CVE-2026-99690: ocfs2: cache the mount context for dentry lock callba=
cks
      CVE-2026-99691: ocfs2/cluster: unlink socket containers before releas=
ing resources
      CVE-2026-99692: ocfs2: stop recovery before shutting down local alloc=
ators
      CVE-2026-99693: ocfs2/dlm: serialize migration MLE cleanup on failure
      CVE-2026-99694: ocfs2: do not index before the entry array when divid=
ing an empty bucket
      CVE-2026-99695: ocfs2: find the xattr entry again after converting a =
block to a bucket
      CVE-2026-99696: ocfs2: find the xattr entry again after defragmenting=
 a bucket
      CVE-2026-99703: mm/hugetlb: fix mremap deadlock when PMD sharing is p=
ossible
      CVE-2026-99707: mm/khugepaged: flush deferred unmaps before dropping =
a failed folio
      CVE-2026-99709: inet: frags: limit the truesize of a reassembly queue
      CVE-2026-99710: KVM: x86/mmu: Cap number of parent PTEs per SP at 100=
0 (the arbitrary rmap limit)
      CVE-2026-99711: KVM: nVMX: Process each host MSR entry at most once w=
hen unwinding failed VM-Entry
      CVE-2026-99712: KVM: x86: Conditionally resched when restarting REP s=
tring emulation
      CVE-2026-99713: KVM: x86/mmu: Conditionally resched when retrying gPT=
E walk on A/D update failure
      CVE-2026-99717: hwmon: (pmbus/q54sj108a2) Add missing NULL pointer ch=
eck
      CVE-2026-99718: hwmon: (peci/dimmtemp) Fix devres leak and UAF on con=
current unbind
      CVE-2026-99719: hwmon: (lm87) Fix drvdata type confusion in vrm_show(=
) and vrm_store()
      CVE-2026-99721: hwmon: (aquacomputer_d5next) reject short status repo=
rts
      CVE-2026-99722: vringh: bound top-level re-entry into indirect tables
      CVE-2026-99723: vhost-vdpa: fix pinned page leak in vhost_vdpa_pa_map=
() error path
      CVE-2026-99729: mm/rmap: handle device-exclusive entries in folio_ref=
erenced_one()
      CVE-2026-99730: mm/filemap: finish fault cleanup before dropping the =
fault lock
      CVE-2026-99731: mm/filemap: don't lose a folio lock wakeup to a signa=
l
      CVE-2026-99732: mm/filemap: read mapping->a_ops->free_folio under i_l=
ock
      CVE-2026-99734: mm/shmem: make shmem_file() check the file's inode
      CVE-2026-99735: mm/mglru: don't use stack pointers when walking PUD a=
nd PMD tables
      CVE-2026-99736: mm/shmem: fix accounting of swapin-error markers
      CVE-2026-99740: mm/shmem: stop retrying folios that cannot be split
      CVE-2026-99742: mm/mempolicy: charge shared policy nodes
      CVE-2026-99743: ksmbd: grant a POSIX ACL group entry only to the grou=
p's members
      CVE-2026-99744: net: atl1c: drop oversized RX frames instead of panic=
king
      CVE-2026-99749: ksmbd: enforce the read-only share flag when creating=
 a stream
      CVE-2026-99750: ksmbd: require DELETE access for delete-on-close open=
s
      CVE-2026-99751: bpf: Fix skb_pull() BUG in __bpf_redirect_neigh()
      CVE-2026-99754: scsi: target: Verify the iSCSI ISID is null-terminate=
d
      CVE-2026-99756: btrfs: prevent deleting the wrong subvolume by ID
      CVE-2026-99757: btrfs: sysfs: restore NOFS context on early return in=
 btrfs_sysfs_add_block_group_type()
      CVE-2026-99758: sctp: account for chunk padding in sctp_init_cause()
      CVE-2026-99759: batman-adv: tt: don't drop local events queued during=
 TVLV update
      CVE-2026-99760: batman-adv: tt: ignore ROAM flag of received ADD chan=
ges
      CVE-2026-99761: batman-adv: stop originator purge worker before freei=
ng TT
      CVE-2026-99763: 9p: don't decrement a server-owned zero nlink
      CVE-2026-99764: 9p/xen: validate the response size from the backend
      CVE-2026-99765: scsi: target: Fix demo-mode dynamic ACL dev-entry UAF=
 vs LUN teardown
      CVE-2026-99770: drm/vc4: Publish the output fence outside of job_lock
      CVE-2026-99771: wifi: mac80211: reload TDLS header pointer after skb_=
linearize()
      CVE-2026-99773: drm/drm_crtc: ensure dma_fence_ops remain valid durin=
g device unbind
      CVE-2026-99774: xfrm: espintcp: reorder operations within espintcp_in=
it_sk
      CVE-2026-99775: xfrm: interface: validate the IP header on xmit
      CVE-2026-99784: 9p/xen: fix refcount leak in p9_xen_response() on wro=
ng tag
      CVE-2026-99785: 9p/trans_virtio: reject mount tags longer than NAME_M=
AX at probe
      CVE-2026-99786: xfrm: retry inexact policy lookup after node reinsert=
ion
      CVE-2026-99788: ACPI: CPPC: Validate FFH register fields before hardw=
are access
      CVE-2026-99791: xfs: improve dirent bounds checking in scrub and repa=
ir
      CVE-2026-99793: Bluetooth: L2CAP: Only accept connection responses to=
 outstanding requests
      CVE-2026-99794: Bluetooth: L2CAP: Reject signalling responses in inva=
lid states
      CVE-2026-99796: io_uring/poll: cancel all matching requests in one pa=
ss
      CVE-2026-99797: io_uring/cancel: drop sqd->lock while SQPOLL waits
      CVE-2026-99799: io_uring/sqpoll: don't wait for the thread to exit
      CVE-2026-99804: io_uring/io-wq: save worker type before dropping its =
reference
      CVE-2026-99805: net: limit priority VLAN untag depth
      CVE-2026-99806: Bluetooth: L2CAP: Reject mode changes on connected ch=
annels
      CVE-2026-99807: Bluetooth: L2CAP: Reject invalid TxWindow in configur=
ation requests
      CVE-2026-99808: Bluetooth: L2CAP: Use default TxWindow for zero socke=
t option
      CVE-2026-99812: fs/ntfs3: fix slab-out-of-bounds write in attr_insert=
_range()
      CVE-2026-99813: fs/ntfs3: check INDEX_ROOT resident size before use i=
n ntfs_read_mft()
      CVE-2026-99814: fs/ntfs3: validate $SDH entry size in ntfs_insert_sec=
urity
      CVE-2026-99815: fs/ntfs3: validate EA entry layout against ef->size i=
n ntfs_read_ea
      CVE-2026-99816: fs/ntfs3: take run_lock when freeing offs_folio in ni=
_decompress_file
      CVE-2026-99817: fs/ntfs3: zero frame pages on read error
      CVE-2026-99819: ntfs3: fix out-of-bounds read in ntfs_read_mft()
      CVE-2026-99820: ocfs2: fix array out of bound access in __ocfs2_find_=
path()
      CVE-2026-99822: sctp: hold transport reference across connect wait
      CVE-2026-99825: splice: avoid stale f_pos writeback on error
      CVE-2026-99826: backing-file: always end a queued write
      CVE-2026-99829: aio: fix NULL deref when a fault races ring truncatio=
n
      CVE-2026-99832: apparmor: remove fs entries created by a failed polic=
y load
      CVE-2026-99833: apparmor: fix query_data() output overlapping the loo=
kup key
      CVE-2026-99834: tcp: fix reordering addition overflow in MTU probing
      CVE-2026-99835: net/packet: check TX_RING fragments before memory acc=
ounting
      CVE-2026-99838: apparmor: fix refcount leak in aa_get_newest_profile(=
)
      CVE-2026-99840: tcp: check congestion control restriction first
      CVE-2026-99841: proc: don't let an entry below /proc/<pid>/net be a m=
ountpoint
      CVE-2026-99842: blk-iocost: abort weight transfer on invalid donation=
 weights
      CVE-2026-99844: mount: refuse setns() with a shared fs_struct again
      CVE-2026-99846: iomap: don't mark unwritten parts of a folio uptodate
      CVE-2026-99850: fsverity: Explicitly require FMODE_READ to retrieve h=
ashes
      CVE-2026-99851: nvmet: Free the old negotiation state when restarting=
 authentication
      CVE-2026-99852: nvmet: Finish the blk plug when integrity allocation =
fails
      CVE-2026-99854: nvmet-fc: Tear down the association when the admin qu=
eue allocation fails
      CVE-2026-99857: nvmet-fc: only send read data for successful commands
      CVE-2026-99858: nvmet-rdma: fix out-of-bounds write in nvmet_rdma_map=
_sgl_inline()
      CVE-2026-99859: ppp: fix stale pointer access after pskb_may_pull in =
ppp_ccp_peek
      CVE-2026-99861: ntfs3: fix mapping pairs bounds check for alignment
      CVE-2026-99862: fs/ntfs3: bound DeleteAttribute asize against rec->us=
ed in do_action
      CVE-2026-99863: fs/ntfs3: bound CreateAttribute asize against record_=
size in do_action
      CVE-2026-99864: net: hisilicon: hisi_femac: Stop the receiver before =
releasing the RX ring
      CVE-2026-99865: macvlan: fix passthru promiscuity accounting while do=
wn
      CVE-2026-99866: drm/amdgpu: drop the gang leader reference when freei=
ng gang jobs
      CVE-2026-99869: drm/amdgpu: reject CS chunks too large for kvmalloc()
      CVE-2026-99870: drm/amd/display: take a runtime PM reference only whe=
n a CRTC turns on
      CVE-2026-99872: drm/amdkfd: stop restore retries on device unplug
      CVE-2026-99876: cpufreq: stats: Fix potential out-of-bounds access in=
 deferred reset
      CVE-2026-99879: ixgbe: reserve TX timestamp after skb preparation
      CVE-2026-99880: ALSA: hda: Reject codec reset on ASoC (ext_ops) buses
      CVE-2026-99882: ALSA: usb-audio: Bound packet copies by the PCM buffe=
r size
      CVE-2026-99883: loop: check for read-write open mode on LOOP_SET_STAT=
US in lo_compat_ioctl()
      CVE-2026-99884: ipmr, ip6mr: validate packets injected into the regis=
ter vif on xmit
      CVE-2026-99885: ipmr: fully initialize the synthetic IP header in ipm=
r_get_route()
      CVE-2026-99886: net: usb: pegasus: check rx pkt_len against the recei=
ved length
      CVE-2026-99889: ceph: validate encoded xattr name lengths
      CVE-2026-99890: ceph: validate MDS reply fragtree split array length
      CVE-2026-99891: ceph: bound name skips in ceph_mdsmap_decode() by the=
 message end
      CVE-2026-99893: ceph: clamp MDS reply result code to the errno range
      CVE-2026-99894: libceph: initialize CRUSH choose argument weights
      CVE-2026-99895: libceph: fix out-of-bounds reads from repeated CRUSH =
bucket entries
      CVE-2026-99896: ceph: fix 32-bit overflow in readdir reply count chec=
k
      CVE-2026-99897: ceph: Fix mds session leak in __open_export_target_se=
ssion()
      CVE-2026-99898: ceph: Fix xattr buffer leak in __send_cap()
      CVE-2026-99899: libceph: reject an initial monmap with no monitors
      CVE-2026-99900: libceph: reject mismatched CRUSH weight-set sizes
      CVE-2026-99901: libceph: Fix multiple unsafe decodes in ceph_oloc_dec=
ode()
      CVE-2026-99902: libceph: Fix unsafe decode in ceph_redirect_decode()
      CVE-2026-99903: ceph: fix out-of-bounds read in ceph_netfs_issue_op_i=
nline()
      CVE-2026-99905: ceph: avoid pending truncate during nonblocking cap a=
cquire
      CVE-2026-99911: mm/vma: avoid broken uffd merge on mremap
      CVE-2026-99912: riscv: mm: exclude invalid THP PMDs from page table c=
heck
      CVE-2026-99913: mm/mremap: correctly uncharge accountable VMAs in err=
or path
      CVE-2026-99915: mm/page_vma_mapped: continue past nonmatching huge PM=
Ds
      CVE-2026-99918: mm/madvise: atomically clear the young bit on THP MAD=
V_COLD
      CVE-2026-99920: mm/mlock: use a long for the page count in mlock_fixu=
p()
      CVE-2026-99922: mm/madvise: add cond_resched() in THP branch of madvi=
se_cold_or_pageout_pte_range()
      CVE-2026-99924: mm: disallow ioremap'ing ordinary RAM in generic_acce=
ss_phys()
      CVE-2026-99927: mm/hugetlb: fix endless write fault on a leftover uff=
d bit
      CVE-2026-99929: mm/hugetlb: unmap the page where the other VMA maps i=
t
      CVE-2026-99931: ocfs2/cluster: remove zero-address nodes from IP tree=
 on teardown
      CVE-2026-99935: scsi: libiscsi_tcp: Prevent R2T range check overflow
      CVE-2026-99938: scsi: ufs: bsg: Clear the reply buffer before use
      CVE-2026-99942: posix-cpu-timers: Fix pid refcount leak in do_cpu_nan=
osleep() signal path
      CVE-2026-99943: ipmr: only copy pktinfo to cache reports
      CVE-2026-99944: ASoC: tlv320aic32x4: Prevent division by zero in divi=
der callbacks
      CVE-2026-99946: tpm: tpm_nsc: stop using the cleanup callback as dev.=
release
      CVE-2026-99947: i2c: acpi: Fix adapter reference leak in i2c_acpi_new=
_device_by_fwnode()
      CVE-2026-99950: ucount: take the rlimit reference before checking the=
 limit
      CVE-2026-99951: fs: don't lose inodes that another LRU walker is isol=
ating
      CVE-2026-99954: fs: rotate inodes whose page cache could not be dropp=
ed
      CVE-2026-99955: tipc: fix broadcast sender hang on last acker departu=
re
      CVE-2026-99957: net: wwan: iosm: validate msg_head before indexing ms=
g_ring
      CVE-2026-99958: pppoe: delete session hash entries by pointer match
      CVE-2026-99960: nvmet: take subsys->lock while force-reconnecting in =
nvmet_subsys_attr_qid_max_store()
      CVE-2026-99962: writeback: clear old wb dirty state after inode switc=
hes
      CVE-2026-99963: ocfs2/cluster: initialize heartbeat regions before pu=
blishing them
      CVE-2026-99964: ocfs2: use the stored hash when checking xattr bucket=
 collision
      CVE-2026-99965: ocfs2: reserve value tree metadata when moving an xat=
tr into the inode
      CVE-2026-99966: ocfs2: reserve metadata for a new xattr block and its=
 value tree
      CVE-2026-99974: fbcon: Rebuild rotated font buffer on font change
      CVE-2026-99976: ipv6: do not restart DAD for a dead ifaddr
      CVE-2026-99977: ipv6: initialize temporary ifaddr before publication
      CVE-2026-99978: ipv6: serialize address publication with device teard=
own
      CVE-2026-99979: ipv6: remove ifaddr from hash during ifdown list clea=
nup
      CVE-2026-99986: drm/amdkfd: fix doorbell allocation race creating dup=
licate allocations
      CVE-2026-99987: blk-mq: clear stale inactive flag on hctx reuse
      CVE-2026-99988: ALSA: line6: Handle period elapsed calls outside the =
locks
      CVE-2026-99990: ALSA: emux: Stop voices before freeing zones in all c=
ases
    added commits:
      CIP: Bump version suffix to -cip63 after merge from stable
      net: ravb: Add erra_irq and mgmta_irq to struct ravb_private
      arm64: dts: renesas: r9a07g044: Add DMA properties to serial nodes
      spi: rzv2h-rspi: Add suspend/resume support
      ASoC: renesas: rz-ssi: Use generic PCM dmaengine APIs
      ASoC: renesas: rz-ssi: Add pause support
      ASoC: renesas: rz-ssi: Fix playback and capture
      ASoC: renesas: rz-ssi: Drop goto label
      ASoC: renesas: rz-ssi: Drop the & operator in front of function name
      ASoC: renesas: rz-ssi: Drop unnecessary if condition
      ASoC: renesas: rz-ssi: Simplify the logic in rz_ssi_stream_is_play()
      ASoC: renesas: rz-ssi: Remove the rz_ssi_get_dai() function
      ASoC: renesas: rz-ssi: Use guard() for spin locks
      ASoC: sh: rz-ssi: Use SSIFCR_FIFO_RST macro
      ASoC: sh: rz-ssi: Convert to platform remove callback returning void
      dmaengine: sh: rz-dmac: Fix off-by-one in residue lmdesc lookup
      dmaengine: sh: rz-dmac: Set the Link End (LE) bit on the last descrip=
tor
      dmaengine: sh: rz-dmac: Add suspend to RAM support
      dmaengine: sh: rz-dmac: Add runtime PM support
      dmaengine: sh: rz-dmac: Adjust rz_dmac_chan_get_residue() to return e=
rror codes
      dmaengine: sh: rz-dmac: Add cyclic DMA support
      dmaengine: sh: rz-dmac: Drop the update of channel->chctrl with CHCTR=
L_SETEN
      dmaengine: sh: rz-dmac: Refactor pause/resume code
      dmaengine: sh: rz-dmac: Use virt-dma APIs for channel descriptor proc=
essing
      dmaengine: sh: rz-dmac: Add helper to check if the channel is paused
      dmaengine: sh: rz-dmac: Add helper to check if the channel is enabled
      dmaengine: sh: rz-dmac: Save the start LM descriptor
      dmaengine: sh: rz-dmac: Add helper to compute the lmdesc address
      dmaengine: sh: rz-dmac: Use rz_dmac_disable_hw()
      dmaengine: sh: rz-dmac: Use list_first_entry_or_null()
      dmaengine: sh: rz-dmac: Fix incorrect NULL check for list_first_entry=
()
      dmaengine: sh: rz-dmac: Add device_{pause,resume}() callbacks
      dmaengine: sh: rz-dmac: Add device_tx_status() callback
      dmaengine: sh: rz-dmac: Use rz_lmdesc_setup() to invalidate descripto=
rs
      dmaengine: sh: rz-dmac: Drop unnecessary local_irq_save() call
      dmaengine: sh: rz-dmac: Drop goto instruction and label
      dmaengine: sh: rz-dmac: Drop read of CHCTRL register
      dmaengine: sh: rz_dmac: make register_dma_req() chip-specific
      dmaengine: sh: rz_dmac: make error interrupt optional
      dmaengine: sh: rz-dmac: Make channel irq local
      dmaengine: sh: rz-dmac: Avoid format-overflow warning
      dmaengine: sh: rz-dmac: Convert to platform remove callback returning=
 void
      arm64: dts: renesas: rzg3s-smarc-som: Enable I3C
      arm64: dts: renesas: r9a08g045: Move max-frequency to SoC dtsi
      arm64: dts: renesas: r9a08g045: Move interrupt-parent to root node
      arm64: dts: renesas: r9a08g045: Add missing hypervisor virtual timer =
IRQ
      arm64: dts: renesas: r9a08g045: Add I3C node
      clk: renesas: r9a08g045: Add I3C clocks and resets
      pinctrl: renesas: rzg2l: Add RZ/G3S support for selecting I3C power s=
ource
      pinctrl: renesas: rzg2l: Unify power source handling
      pinctrl: renesas: rzg2l: Drop defines present in struct rzg2l_hwcfg
      pinctrl: renesas: rzg2l: Generalize power source code
      pinctrl: renesas: rzg2l: Make QSPI register handling conditional
      pinctrl: renesas: rzg2l: Keep member documentation aligned
      pinctrl: renesas: rzg2l: Fix type in .pin_config_group_get() callback
      i3c: renesas: Don't register devices when ENTDAA times out
      i3c: renesas: Drop unused structure member 'resuming'
      i3c: renesas: Add runtime PM support
      i3c: renesas: Drop unnecessary tab
      i3c: renesas: Use the "dev_name:irq_name" format for the interrupt na=
me
      i3c: renesas: Organize structures to avoid unnecessary padding
      i3c: renesas: Update HW registers after SW computations are done
      i3c: renesas: Drop the explicit memset() call
      i3c: renesas: Follow a unified pattern for transfer and command initi=
alization
      i3c: renesas: Return immediately if there is no transfer
      i3c: renesas: Use reset_control_bulk_{assert, deassert}()
      i3c: renesas: Fix out-of-bounds access for newdevs mask
      i3c: renesas: Clean DATBAS register on detach
      i3c: renesas: Perform Dynamic Address Assignment on resume
      i3c: renesas: Reset the controller on resume
      i3c: renesas: Reconfigure the DATBAS register on re-attach
      i3c: renesas: Follow the reset deassert order used in probe
      i3c: renesas: Restore STDBR and EXTBR registers on resume
      i3c: renesas: Check that the transfer is valid before accessing it
      i3c: master: renesas: Use __free(kfree) for xfer cleanup in renesas_i=
3c_send_ccc_cmd()
      i3c: master: Add i3c_master_do_daa_ext() for post-hibernation address=
 recovery
      watchdog: rzv2h: Avoid division by zero
      clk: devres: fix cleanup in devm_clk_get_optional_enabled_with_rate()
      arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable PCIe
      arm64: dts: renesas: r9a09g057: Add PCIe nodes
      clk: renesas: r9a09g057: Add PCIe clocks and reset
      PCI: rzg3s-host: Add support for RZ/V2H(P) SoC
      PCI: rzg3s-host: Prepare System Controller handling for multiple cont=
rollers
      PCI: rzg3s-host: Use shared reset controls for power domain resets
      dt-bindings: PCI: renesas,r9a08g045-pcie: Add RZ/V2H(P) support

Best regards,
  Nobuhiro

