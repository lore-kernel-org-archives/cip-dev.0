Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.132])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.63759.1797903550649456155
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 17:39:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=aDZU8+eN;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.132, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	i=nobuhiro.iwamatsu.x90@mail.toshiba;s=key2.smx;t=1797903540;x=1799113140;bh=
	XZv1T0cRCcad9SGV6U6UknDIqqW8VducbX1T7apILAw=;b=aDZU8+eN297x7JuunfC9XAbVb2O5c2
	++aQRyzyCCeL+FFIEi0z/+1zBfeETwB8xgPEv5j7IvJOtYBuTN7z/R4ybjYmqNxp2K8XHrH1okZAj
	xCqxOf17HJF2ui3OjYmF+dVMei0EzKV5IHJWxRoO5T2XiEXvt2XRGQHQlZDs4/0EgjnDixGdxV0G7
	pQWWudqNZs5tfBA9Ui/LG/6A5CxtKYJl495HxP31gSu02VSd4IBn+5/UKRQRMYFUA6WwJcoMjVoZ0
	UE0FzaOEcr9Kd/w9uXa4nl2H2+0H/4da2zEyifoVhEPS31Pn4jC8HD5AMgt2irMYiSLeeh9ZwmSNe
	dHmQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1121) id 6BM1cxVJ3040908; Tue, 22 Dec 2026 10:38:59 +0900
X-Iguazu-Qid: 2rWhTexGtUxZHcc0Vk
X-Iguazu-QSIG: v=2; s=1; t=1797903539; q=2rWhTexGtUxZHcc0Vk; m=3I6cI2HVKYi/xwNIfa58XFEGmFT7wt+rBv/7I/VlVcY=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jtd821wFMz1xnj; Tue, 22 Dec 2026 10:38:57 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQcmmXDvzOBfuXcDimcJxlnKsGpqqyknb+ALU73YEyPfRu556aMmVGsPSmrsnhT2SZfiQ/svQxnHXQ1GapQ9IVsLyLmH++SBvP9QXjqAe8+B5AkvULjqRyNvAt2eVp6MIj+ew8HDvGJ4v+i9qweXWaxBSRQdJ3W8pLdpkYKoax6a1B8RQFSGogRyLgpifP+5PFRN49WYj1ffzosT6bkk7oFF4BkjYZGu/uFRU8NhPcbkvk25DwO3K9BaTZSaQPeSaj9Bet1UgyyUjrcD389WkwgfzxqvnNAnIiI8OfHBaFDEwD/A715FNvrORDyTCovuUFKLIDU5akyT03trxwWR0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DkWTraoOhbWl7gVDbMl6Bd0/yko1UothfP31YGONxPI=;
 b=Z4bHHv8FmlDRpy9un82Uac3h0gfE/ELqjxWJoGpnYrlzd3RHBR6YGRwJQB69KBxfbw4fTuODO/OsbFT68YhzzHd65oHMMPzmwIq/vnxeiZ/NBEgYDbV6yW1N5PUWTN6CucFem5Opi/lBxbs5Uh52UDDNEanjMjr5pRdOk2UFWRSP0LYi3zCtGSGSVTzUAQDs8TNpRu187c1SEHtxZeheUEmn6JlMGElKELwqmVUAAzJ3d7s+R8+IKEp1q+u6C/5ybpmpeNRrb7fgG9xBOBXI1472KPxXTY6F8FeGkXjvBxmihixq+naG5rFyYRrEZ2hGHlUTjgJ1YbNXWg0lFQrAzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <cip-dev@lists.cip-project.org>
CC: <pavel@nabladev.com>, <masami.ichikawa@miraclelinux.com>, <uli@fpond.eu>,
        <jan.kiszka@siemens.com>, <chris.paterson2@renesas.com>
Subject: [ANNOUNCE] Release  v6.12.122-cip38
Thread-Topic: [ANNOUNCE] Release  v6.12.122-cip38
Thread-Index: Ad2OvhVK+pS231gmS723UnYe88ySsA==
Date: Tue, 22 Dec 2026 01:38:54 +0000
X-TSB-HOP2: ON
Message-ID: <TY5PR01MB134997321DB01E1B3D6E5FC9DDCD58A@TY5PR01MB134997.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY5PR01MB134997:EE_|OS9PR01MB18242:EE_
x-ms-office365-filtering-correlation-id: 75f2674f-d6b9-43a5-ca26-08df5fcc5710
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|38070700021|10067099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261022113327099003|261022115727099003|261026121527099003|261028144727099003|261021121427099003|6133799003|56012099006|11063799006|5023799004|3023799007;
x-microsoft-antispam-message-info: vz+qzZMf3ocVIZJ3UNvR+7km5acc8TBtb1wHGv840d16tDOARNY1ipoY61RQVO9eKYmDaMMxr8NWolt8gNgjE9ezCuiBIKA+AA+aUVvUJAiKk/kawrIuOPn70hMhdXve0tyiIeBnE80au/maHqOgszKTP5Od4SRFVj6NWU9l3UGhFJPXlQq3mD949dDbcaqNOoIdiIZQKuAJP1XfrT/zId3+xeoxrmJXlN41b0PEOhsa5yYZ5TrnQ2Wzid+2sFa4wNgWuK3gbWsEvvsNhRiMmruK07ZdPY+qCJSdOD/6shDZhohnq1T1DnQ8WyPAkiyqTukpPUzzsW0HxUmb4AiuM02eysFypFmoy8gFbq4x1nB9DQrx1IEEuG6pRjh5AXmoqPg21A1bCQhLf3TxEfOsvrkUe0858SlXMKgOGdlvM4LkkAkaZhOGS8gHRQwlLBcTekz9NdaawEWde/g3iRHHpGKlY0MOPniExvLTw6Ct3ANtYOtVUl8nBaeOmqBnIg5fyJ/u3hFtFRgKrA9otuDXiG+/tVK36dZx/p1+9ga5n5c/yIlUVej8TqHNDIMez6TYfjgSdBJmixYrsce1jzZ3lmLLYRIg6INL7cbLZ6cECXGzIAaK1YibWQ7fhEVmP3vzsSi0YIx6pvG7EA9eku1P+mCESmazdauBe11QzsigtjFHb2mtRbznexkPCD0wQ4aq
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5PR01MB134997.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(38070700021)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022115727099003)(261026121527099003)(261028144727099003)(261021121427099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?OEJLZVVNRFRjTXBLS3A0TDJycDFyd1pzODI2MDV4Q0s3SVVXbnd4OTZz?=
 =?iso-2022-jp?B?dmRDUytuMTBKTitTWGxiOTBIYXdOdi9GTnFWcnF2TjQ3UkxEUC9uQXlB?=
 =?iso-2022-jp?B?NVdmdWNtalphU0VNSFhQTVo0WkQya2ljK0dSM0M3Sm5DZWVPblV3Y29z?=
 =?iso-2022-jp?B?T2NKNXJpVVZwUHFVU1RPWW1aOW5uemxBeHdzK3ptNlhWL1JVZTJzM29q?=
 =?iso-2022-jp?B?Z0tUekFXSWRJbUFVSmNCSE1xd3pkMFRqd3hPSklZTzY2QmEzOUtVUjBr?=
 =?iso-2022-jp?B?eEtBbnRFS0JrbzZMcjVweWw1MGdVTzlMdmxDRnhNbGRJa2RRN3pPVzFG?=
 =?iso-2022-jp?B?aHVlU1RoMU4xUSszanFiaXV3OGlVaWZmekpHVVNvVTkwMVBIMzMvMmpa?=
 =?iso-2022-jp?B?SWlEeW00U1c3T1QrN1BJekx3YVNKdktzeUVBSDdacThsdjRYbHhLRm8y?=
 =?iso-2022-jp?B?UjcwYzFQRlBBdkRjNGVGRThLRlBoWXNmekpmWjkzWGNkUzJzNGw0RDVC?=
 =?iso-2022-jp?B?RmtGeGZsaERGVjVDdDM0UUxsMDVGV1I4aUIwbXlYRUljRGhkalg1a1d2?=
 =?iso-2022-jp?B?RG0yMm4vd3hUNHNxcjhkMG5oL2k1cmh5S0NDQi9PZjhUN00wa1JFaEtq?=
 =?iso-2022-jp?B?ZW9sYzF2b1hSNzRLTXNNdGpvYmhqU3ArTytlcWVtV3NEZ1IrNDgzVDRa?=
 =?iso-2022-jp?B?ZS9sZnJuY1hXTmg5ajlTbS9HSTlDQWVxOFR2R0JjVU9OTjdGeVpSSU1u?=
 =?iso-2022-jp?B?a0FoTmVLcThkbWxrcTNxWG9YeWM2SlhSZWIvVUVaOEp4S2VJa1BFQ0hJ?=
 =?iso-2022-jp?B?V3EyWWJVVzRsVXhqZFdjTGZhZFFpbDUxVlZoTVJHaFppM2FnbUZRWnB3?=
 =?iso-2022-jp?B?Y2JZbTVSSEREMkVXTW1peTJIdFlOeVA1Qk9TOXRmSjA1bGIxVWc0enhh?=
 =?iso-2022-jp?B?UmtRbXNGQWJwME5sVmVuM3E1QjVDcllwdnliaTBvZWx5WG9CNWp2d0JU?=
 =?iso-2022-jp?B?M3E3NjJuNWxYSmNEWHhLdUswd0NYeDVNTDZFNXhIN2Rjd3A1eEZ6OXE5?=
 =?iso-2022-jp?B?bnhCS2x4ZFhibndBS2doOFZXMk05bGhFWlJkb0c5WGpQTjh0U0Z6dmZI?=
 =?iso-2022-jp?B?UnUyWFVnSFNuR3FTSTBWNHBmNlYwOUpRdmlSd3pIMHlXbk1YQ3Fjb21r?=
 =?iso-2022-jp?B?VTJFWWwvVWJBZERFbEFSVWp2TEh4d0xsb0VVZitiTTZPQ1V2K0FtQk1K?=
 =?iso-2022-jp?B?QURTejV2aEJNTExzbWQvU1V0cE1SeHpYZzY4S3FhM2FEeG5wNDFFSjha?=
 =?iso-2022-jp?B?MGZUL3cvajhRL2JqRHY2WlVETElIMnUzcTZPK2ZMTy9YQUM1b0djc1d0?=
 =?iso-2022-jp?B?NXBjYU5OVUlnKy9MUGcvQ1RYTXJNNTJycnlIMms0OE9Td0JaKzlQSFlt?=
 =?iso-2022-jp?B?alZYSEo4N1V0Nk82L3N5M0xIYTZXRVlHYWNXYkErTnE0RGJ4bXlkQlR6?=
 =?iso-2022-jp?B?a2ZubUpDK1lTZjNVVFR6U2gzT3ZKbEVYdENEdGFzWE9TUmt5dThGZVdh?=
 =?iso-2022-jp?B?TUErd0x1ZGQvZk9EcTJONy9RaE0ybG5ZRmEwcjdscXZydkhkUTh1d3E1?=
 =?iso-2022-jp?B?eHhhMjJzL1hnU0VGS0tvaDhHS1ljczVRdjZDNFFBK1lDSnlnNlJRMFZE?=
 =?iso-2022-jp?B?dUpwWEVIWUZNTDVQT2NETy83UUdFbmdLNmRlY3hneDN5NVF5YWpNS0o3?=
 =?iso-2022-jp?B?OGNtaEJINXA3R2F2M005Ky9BOUZLcnBJWnBkYTFxTHZxcG4zTmxXNU5M?=
 =?iso-2022-jp?B?Nmc4YTdIQ2V0UCtsSlNoeE5sQVRRQnpuY1NIV0JBYVAxeFNSWkkybWY0?=
 =?iso-2022-jp?B?dzJjNVI1M2tBZW9TcktZVzVrdnlITlJrQ1UwZlUxazRTaW1lalBWUVlx?=
 =?iso-2022-jp?B?L2hEZ0xjdG9haGhzWjgybStJTnZPVjA4NUtEU1hrWkYvRk1BcUJjN3ls?=
 =?iso-2022-jp?B?MWVKZ0gxNlpndUNHSnFZMW9ockZXdTduU1ZpT3NpQzFSRlJvQkd3b095?=
 =?iso-2022-jp?B?OTYwR3hvVGFSR3VkZlg3TUllZmlGMmYzM1dINHlRV1kwTmhYaUFnb1hu?=
 =?iso-2022-jp?B?TForYkRCZ2xZRXVBWXdxUks3bTBPZll5Q0tDTTVObDFlNUxaVERqR0Yy?=
 =?iso-2022-jp?B?MmVKbTQzcGpvNEVlb0xTaGtUZ0prSU12ZDJ5M1M4ZTdxbUV0aGJpeEpG?=
 =?iso-2022-jp?B?V1JFOU5aVk5CVDJBcU1VU1E5c2hWa2wxVUtDZVlyaHM2QStNWjIwaXk2?=
 =?iso-2022-jp?B?T3g0REZ1VDBkY1VVOWZ3YWM2TmRiUDYrb3EzTWlUZjYxcDVQbkQyV2FD?=
 =?iso-2022-jp?B?bmcxTURKa2ZDa2R2TlNHR1pSTElzcEJPS2dpUWpMcVVDRmtLVnl3SlJ4?=
 =?iso-2022-jp?B?Z2FQWmhraERHaDc3UEkrWkdaanhEajh2eC9rQWM2MjNHSGFFcHFVUkcw?=
 =?iso-2022-jp?B?QmJ2NXRHSWJSUFR3Z2s4TUQzcHVIMHBIdmNiRW10SjZycTVEaFRkYWx0?=
 =?iso-2022-jp?B?K1JxeGhVWT0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eJMhs5yxTVaUXq77rDPmDfZbdrnzaUZl8Lf++W45RbbgeuXifd5KCh6sTn9fo/vgs7yhkwOqdPmUa2LlDswrnIDQW+p6c5VweDifznRp/i5v4Bb/sSESKzchj++a8YN5HAOBYt37rMhsFuDzGSn1Du31bCKC+5MjrCa8r+Ctf7fAlVcuWOaRCCIt9Qh0QnpHdhmhMqJTIlCvlRoTPCFYg88JF8V3AJ7lpMsC0/NJLZw8+shHqBEVlK5IuZjL7SFt784+mAnPPW0+/FoN4mVs51/lNp1SOTz4etyE2usbvgPDkvi1IlOggRs7SBxkicYoIdCN2oCColpAYYHofTovIw==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY5PR01MB134997.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75f2674f-d6b9-43a5-ca26-08df5fcc5710
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 01:38:54.7974
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DxBn+7xtGHKJycvDL/Po9r1zRtiiHmMxJkaoKLYN+gDA5TNcoPYY8INE4e7GXc3i2G54Z6bfvp2Gqde66ODGJ3paTuxAoqAS1aaIEktHFSeVjmeXPhF7gzCZM3Ixy+jp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB18242
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 01:39:20 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25460

Hi all,

CIP kernel team has released Linux kernel v6.12.122-cip38.
The linux-6.12.y-cip tree has been updated base version from v6.12.120 to v=
6.12.122.

Information about this release is as follows:

  v6.12.122-cip38:
    repository:
      https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git
    branch:
      linux-6.12.y-cip
    commit hash:
      b407c2d2afafd37ec708524845f9c7ccbdf865ce
    fixed CVEs:
      CVE-2025-71117: block: Remove queue freezing from several sysfs store=
 callbacks
      CVE-2026-142957: iio: temperature: hid-sensor-temperature: Use per-in=
stance callbacks
      CVE-2026-142958: iio: proximity: sx9500: ignore event config writes t=
hat don't change state
      CVE-2026-142961: iio: humidity: hid-sensor-humidity: Use per-instance=
 callbacks
      CVE-2026-142999: serial: core: respect runtime PM when sending x_char
      CVE-2026-143028: dm: fix use-after-free when dm_get_device() widens t=
he open mode
      CVE-2026-143029: dm: fix infinite loop in dm_blk_do_report_zones()
      CVE-2026-143032: smb: client: don't write back through O_DIRECT handl=
es
      CVE-2026-143035: smb: client: validate descriptor headers before quer=
y result allocation
      CVE-2026-143042: smb: client: hold server ref while queueing reconnec=
t work
      CVE-2026-143051: ovl: fix leak of lowerdata redirect on ovl_get_inode=
() failure
      CVE-2026-143052: ovl: do not read the flags of a put upper dentry in =
lookup
      CVE-2026-143063: wifi: mac80211: fix use-after-free on TTLM disconnec=
t
      CVE-2026-143073: wifi: mac80211_hwsim: ignore non-generic netlink rel=
eases
      CVE-2026-143075: tracing/probes: Fix BTF bitfield parsing and out-of-=
bounds buffer write
      CVE-2026-143095: spi: tegra210-quad: Track DMA mapping state
      CVE-2026-143097: tpm: flush timeout work outside buffer_mutex to avoi=
d deadlock
      CVE-2026-143120: Bluetooth: btusb: fix use-after-free in force_poll_s=
ync
      CVE-2026-143128: net: wait for in-flight device unregistrations befor=
e netns dismantle
      CVE-2026-143135: netfilter: nf_dup: preserve guard across NFQUEUE rei=
njection
      CVE-2026-143136: net: gro: invalidate frag0 after a pull
      CVE-2026-143150: tcp: fix request_sock use-after-free during Fast Ope=
n accept()
      CVE-2026-143152: tcp: do not coalesce segments after FIN
      CVE-2026-143153: tcp: free saved_syn after an RCU grace period
      CVE-2026-143156: xprtrdma: serialize unmap_sync with xprt_disconnect
      CVE-2026-143159: net/smc: fix link group ownership in handshake abort
      CVE-2026-143163: net/mlx5e: Fix queue stats access to queues without =
stats
      CVE-2026-143168: mm/page_alloc: snapshot the preferred zone against s=
hrink rebuilds
      CVE-2026-143170: mm/page_alloc: don't undo another isolation in alloc=
_contig_range
      CVE-2026-143175: pidfd: restrict task access ioctls to the caller's p=
id namespace
      CVE-2026-143176: errseq: don't let errseq_check_and_advance() hide la=
ter errors
      CVE-2026-143179: mmc: omap: synchronize clock timer before disabling =
fclk
      CVE-2026-143466: ipv6: Remove IPV6_ADDRFORM.
      CVE-2026-143473: gpiolib: free the label of lines released after thei=
r chip was removed
      CVE-2026-143474: gpiolib: don't overwrite the entire flags field in g=
piod_free_commit()
      CVE-2026-143477: ext4: fix OOB memmove in ext4_xattr_set_entry
      CVE-2026-143478: KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()
      CVE-2026-143479: KEYS: serialise key instantiation against keyctl_cho=
wn_key()
      CVE-2026-143480: KEYS: Fix userspace buffer overflow in keyctl_pkey_e=
_d_s()
      CVE-2026-143481: KEYS: Fix crash on big_key read
      CVE-2026-143485: ALSA: oss: Fix deadlock at unregistering (again)
      CVE-2026-143486: ALSA: fireworks: Abort the transaction on a bus rese=
t
      CVE-2026-143487: ALSA: firewire-lib: Abort the FCP transaction on a b=
us reset
      CVE-2026-143488: usb: gadget: f_uac1_legacy: fix double close of the =
ALSA devices
      CVE-2026-143489: i915/vma: use kfree_rcu to make sure vma are freed a=
fter a rcu grace period
      CVE-2026-143492: ipv6: Flush exception route while replacing nexthop.
      CVE-2026-143493: tracing: Take trace_access_lock() in tracing_buffers=
_ioctl()
      CVE-2026-143494: tracing: Ignore .function on the function trace even=
t
      CVE-2026-143496: tracing: Drop the synthetic event ref when clearing =
hist triggers
      CVE-2026-143497: tracing/filters: Treat zero-length dynamic strings a=
s empty
      CVE-2026-143498: tracing/filters: Check for missing operand after ope=
rator in parse_pred()
      CVE-2026-143499: tracing/user_events: Don't free an event that a dyna=
mic event still references
      CVE-2026-143500: tracing/osnoise: Don't start a kthread in timerlat u=
ser-space mode
      CVE-2026-143501: smb: client: fix times assignments in cifs_posix_to_=
fattr()
      CVE-2026-143507: scsi: target: iscsi: Check for existing sessions onl=
y after authentication
      CVE-2026-143508: scsi: target: Fix NULL pointer dereference in target=
_dev_alua_lu_gp_store()
      CVE-2026-143509: scsi: target: Fix NULL pointer dereference in core_a=
lua_do_port_transition()
      CVE-2026-143511: nvmet: use overflow-safe range checks in the file ba=
ckend
      CVE-2026-143513: nvmet: handle short reads and writes in the file bac=
kend
      CVE-2026-143514: nvmet-tcp: only wait for in-capsule data for inline =
SGLs
      CVE-2026-143516: nvmet-fc: reject duplicate queue IDs on Create Conne=
ction
      CVE-2026-143517: nvme: stop asynchronous event work before ANA teardo=
wn
      CVE-2026-143518: nvme-loop: release the target request when SG setup =
fails
      CVE-2026-143519: net: usb: smsc75xx: reject frames without a full hea=
der and FCS
      CVE-2026-143520: net: stmmac: honour Rx checksum errors in the AF_XDP=
 zero-copy path
      CVE-2026-143522: net: prevent receive header offset overflow during d=
ecapsulation
      CVE-2026-143523: net: openvswitch: use skb_set_transport_header_caref=
ul() in parse_ipv6hdr()
      CVE-2026-143524: net: gianfar: clear the pending Rx skb when freeing =
the Rx ring
      CVE-2026-143525: net: bridge: fix skb leak of reinjected link-local f=
rames
      CVE-2026-143526: xfs: wait for direct I/O before swapping extents
      CVE-2026-143527: xfs: break layouts before swapping extents
      CVE-2026-143528: xarray: fix index jumping backwards in xas_find()
      CVE-2026-143529: virtiofs: fix use-after-free of fs->tag on device re=
moval
      CVE-2026-143532: tcp: Fix the SO_REUSEPORT bind cache admitting a con=
flicting socket
      CVE-2026-143533: selinux: check MAP_SHARED_VALIDATE mappings as share=
d
      CVE-2026-143534: sctp: do not free a new asoc peeled off while sendms=
g slept
      CVE-2026-143535: ocfs2: serialize inode journal access with shutdown
      CVE-2026-143536: ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when w=
rite_end fails
      CVE-2026-143537: ocfs2: advance locking_state through the live cursor
      CVE-2026-143538: ocfs2/dlmfs: keep the superblock alive during lock w=
ork
      CVE-2026-143539: parisc: Fix register corruption in 32-bit dynamic ft=
race
      CVE-2026-143540: scsi: sd_zbc: Cap zone report count by buffer size
      CVE-2026-143541: scsi: rdac: Keep the error status when controller lo=
okup fails
      CVE-2026-143542: scsi: mpi3mr: Validate reply frame size bounds
      CVE-2026-143543: s390/dcssblk: Initialize device semaphore before sys=
fs registration
      CVE-2026-143544: s390/appldata: Fix error handling in appldata_generi=
c_handler()
      CVE-2026-143547: riscv: Fix SR_SUM leakage across context switches
      CVE-2026-143549: powerpc32/modules: Reserve a PLT entry for ftrace_re=
gs_caller
      CVE-2026-143550: powerpc/eeh: NUL-terminate force recovery input
      CVE-2026-143551: RDMA/srpt: widen the indirect RDMA context counters
      CVE-2026-143552: RDMA/srpt: reject zero-length buffer descriptors
      CVE-2026-143553: RDMA/srpt: bound the indirect descriptor table to th=
e IU
      CVE-2026-143554: RDMA/siw: Fix use-after-free in siw_mem_id2obj()
      CVE-2026-143555: RDMA/rtrs: Register client event handler after capab=
ility check
      CVE-2026-143556: mm/mmu_gather: flush pending references early before=
 the folio limit
      CVE-2026-143557: mm/gup: limit pagecache folio refcount when grabbing=
 references
      CVE-2026-143558: mm: limit pagecache folio refcount when splicing int=
o pipes
      CVE-2026-143559: mm: limit pagecache folio refcount when mapping page=
s
      CVE-2026-143567: mm/khugepaged: don't map folios that are not uptodat=
e in MADV_COLLAPSE
      CVE-2026-143568: mm/filemap: stop fault-around when the walk steps ba=
ck
      CVE-2026-143570: KVM: PPC: Book3S HV: XICS: Update irq_type for clean=
up to work
      CVE-2026-143571: KVM: PPC: Book3S HV: Take SRCU read lock around kvmp=
pc_h_page_init() call
      CVE-2026-143572: KVM: PPC: Book3S HV: Ensure that calls to idr_alloc =
are synchronized
      CVE-2026-143573: KVM: PPC: Book3S HV: Disable preemption around host-=
side HPT lock users
      CVE-2026-143575: ipvs: validate cport in received sync records
      CVE-2026-143577: ipvs: reject FTP control ports as data ports
      CVE-2026-143578: ipvs: ftp: skip conntrack templates in ip_vs_ftp_out
      CVE-2026-143580: net/tls: serialize context removal in tls_device_dow=
n()
      CVE-2026-143581: maple_tree: fix rcu reader NULL dereference after th=
e tree is emptied
      CVE-2026-143582: mac802154: llsec: reject secured frames with securit=
y level 0
      CVE-2026-143583: ip6mr: prevent info-leak in ip6mr_cache_report()
      CVE-2026-143585: Input: goodix - reject a bak_ref length that cannot =
hold the checksum
      CVE-2026-143586: Input: da7280 - do not advertise FF_GAIN
      CVE-2026-143587: hwmon: (w83792d) Fix incorrect struct cast in show_t=
emp1() and store_temp1()
      CVE-2026-143588: hwmon: (w83791d) Fix incorrect struct cast in show_t=
emp1() and store_temp1()
      CVE-2026-143590: iavf: fix ASQ command buffer leak on init failure
      CVE-2026-143592: ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR
      CVE-2026-143595: gpiolib: don't overwrite the entire flags field in g=
piod_get_direction()
      CVE-2026-143597: gpio: virtio: compute the line names size in a size_=
t
      CVE-2026-143598: gpio: virtio: bound the line names block by its conf=
igured size
      CVE-2026-143600: gpio: ljca: Validate the pin index of interrupt even=
ts
      CVE-2026-143602: fuse: skip dcache instantiation for readdirplus name=
s with embedded NUL
      CVE-2026-143603: fuse: limit name size in listxattr
      CVE-2026-143604: fuse: fix possible UAF in fuse_direntplus_link()
      CVE-2026-143606: fbdev: vfb: Validate framebuffer geometry and memory=
 size
      CVE-2026-143607: fbdev: sstfb: Error out if pixclock equals zero
      CVE-2026-143608: fbdev: smscufx: keep the usb_device alive while ufx_=
data is in use
      CVE-2026-143609: fbdev: smscufx: don't free registered framebuffer on=
 probe error
      CVE-2026-143610: fbdev: radeonfb: reject a zero pixclock in radeonfb_=
check_var()
      CVE-2026-143611: fscrypt: Initialize ->ci_master_key before publicati=
on
      CVE-2026-143613: dma: swiotlb: Serialize restricted DMA pool initiali=
zation
      CVE-2026-143615: dma: swiotlb: Properly tear down the default pool on=
 exit
      CVE-2026-143617: dma-coherent: serialize reserved memory pool initial=
ization
      CVE-2026-143620: Bluetooth: hci_qca: clear qca_memdump when discardin=
g dump packets
      CVE-2026-143622: blk-iocost: Fix overflow in donation weight calculat=
ion
      CVE-2026-143623: ASoC: qcom: q6dsp-lpass-clocks: Set driver data befo=
re registering clocks
      CVE-2026-143624: ASoC: qcom: q6asm-dai: reject compress rings larger =
than the DMA buffer
      CVE-2026-143625: ASoC: qcom: q6apm-dai: reject compress rings larger =
than the DMA buffer
      CVE-2026-143629: ALSA: pcm: oss: Restore params flag after failed rec=
onfiguration
      CVE-2026-143630: drm/vmwgfx: close TOCTOU on guest_memory_bo in surfa=
ce reference ioctl
      CVE-2026-143632: drm/vmwgfx: validate command body sizes before parsi=
ng
      CVE-2026-143634: drm/vmwgfx: return an error when a shared GB surface=
 has no backup buffer
      CVE-2026-143635: drm/vmwgfx: log MOB limits outside the manager spinl=
ock
      CVE-2026-143637: drm/vmwgfx: fix NULL pointer dereference in vmw_vali=
dation_bo_fence()
      CVE-2026-143638: drm/vmwgfx: Erase the detached resource entry on res=
ource release
      CVE-2026-143639: drm/vmwgfx: do not hand the embedded sg_table to the=
 PRIME core
      CVE-2026-143642: drm/vc4: Fix off-by-one in the shader record BO hand=
le check
      CVE-2026-143644: drm/vc4: Check for a validated shader before reading=
 its thread mode
      CVE-2026-143645: drm/amdkfd: wait for the queue quiesce in concurrent=
 SVM evictions
      CVE-2026-143646: drm/amdkfd: keep the DMA addresses of a range intact=
 if splitting fails
      CVE-2026-143647: drm/amdkfd: Don't reuse a VRAM page that is still re=
ferenced
      CVE-2026-143649: drm/amdkfd: Acquire cwsr buffer during CRIU resume
      CVE-2026-143654: drm/amdgpu: Fix VCE buffer size check for DPB and in=
put surface
      CVE-2026-143662: drm/radeon: only unregister the ATPX handler if we r=
egistered it
      CVE-2026-143663: drm/radeon: Bound GPIO I2C table entry count from VB=
IOS
      CVE-2026-143665: block: fix BLKSECDISCARD zero-length range causing p=
age cache invalidation
      CVE-2026-143668: bpf, sockmap: Clear the redirect target after the st=
ream parser runs
      CVE-2026-143673: perf: Fix sigtrap for software events
      CVE-2026-143674: perf: Prevent duplicate sigtrap task work enqueue
      CVE-2026-143675: tg3: Fix heap overflow in unbuffered NVRAM write pat=
h
      CVE-2026-143678: bpf, sockmap: Hold the psock of the work in sk_psock=
_backlog()
      CVE-2026-143680: bpf: Keep the MAC header in bpf_skb_change_tail()
      CVE-2026-143681: bpf: Take a neighbour of the L3 master in bpf_redire=
ct_neigh()
      CVE-2026-143682: bpf: Clear family and port of a short address for cg=
roup sockaddr hooks
      CVE-2026-143684: bpf: Fail loads from a network header that was not s=
et
      CVE-2026-143685: bpf: Clear the data that bpf_msg_push_data() adds
      CVE-2026-143690: bpf: Zero bpf_list_head in copies of map values
      CVE-2026-143691: bpf: Require CAP_PERFMON for dumps of xlated insns
      CVE-2026-143693: bpf: Give syscall programs without CAP_PERFMON the b=
ase helpers only
      CVE-2026-143694: bpf: Fix reads past an enum in prints of BTF data
      CVE-2026-143698: bpf: Fix NULL dereference in XDP redirect from async=
 callbacks
      CVE-2026-143704: bpf: Do not allow bpf_d_path() by an id of another B=
TF
      CVE-2026-143705: tcp: Don't clear saddr before ->put_port().
      CVE-2026-143706: ipv6: mcast: do not pass uninitialized bytes to dev_=
mc_add()
      CVE-2026-143707: net: dsa: felix: fix NULL pointer dereference in fel=
ix_port_enable()
      CVE-2026-143709: bpf: Save irq flags on the stack when freeing a list=
 head or rb root
      CVE-2026-143711: tun: bound the NAPI receive queue
      CVE-2026-143712: net: systemport: restart DIM from the default profil=
e on start
      CVE-2026-143713: net: bcmasp: avoid refcount drain on probe
      CVE-2026-143714: net: dsa: b53: fix mirror port encoding on BCM5325 a=
nd BCM5365
      CVE-2026-143717: net: sock_reuseport: Check program type on the migra=
tion path
      CVE-2026-143718: bpf: Let the bpf_fastcall boundary cover the longest=
 pattern
      CVE-2026-143719: btrfs: abort transaction on failure to update inode =
after hole punching
      CVE-2026-143722: btrfs: fix race between concurrent sync direct IO wr=
ites
      CVE-2026-143723: btrfs: remove devid kobject when deleting a missing =
device
      CVE-2026-143725: ASoC: fsl_easrc: fix context ownership on repeated h=
w_params
      CVE-2026-143726: ASoC: fsl_asrc: fix pair ownership on repeated or fa=
iled hw_params
      CVE-2026-143729: btrfs: wait for a grace period before freeing a new =
device
      CVE-2026-143730: btrfs: send: fix invalid access to inline extents in=
 clone_range()
      CVE-2026-143731: tun: flush uc and mc addresses in TUNSETLINK
      CVE-2026-143732: s390/cert_store: Only allow the kernel to create cer=
t_store_key keys
      CVE-2026-143733: s390/cert_store: Allocate keyring with link restrict=
ion
      CVE-2026-143734: tun: complete the zerocopy buffer of packets consume=
d by XDP
      CVE-2026-143736: net: do not run out of frags in alloc_skb_with_frags=
()
      CVE-2026-143737: net: qrtr: ns: keep notifying local servers after a =
failed send
      CVE-2026-143741: net/mlx5: DR, Fix out-of-bounds write when sync to H=
W fails
      CVE-2026-143743: net: clear skb->mac_len in skb_unset_mac_header()
      CVE-2026-143744: net/mlx5e: Release FIB event work flows before dropp=
ing RTNL
      CVE-2026-143746: ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_ac=
tion_nonatomic()
      CVE-2026-143747: HID: sensor: custom: Serialize misc device reads
      CVE-2026-143748: HID: sensor: custom: Fix state lifetime during remov=
al
      CVE-2026-143749: usb: gadget: f_hid: fix get_req leak when usb_gstrin=
gs_attach() fails
      CVE-2026-143750: usb: gadget: f_hid: fix report_list entries leak
      CVE-2026-143751: dmaengine: rcar-dmac: Add missing dma_descriptor_unm=
ap()
      CVE-2026-143754: net: bcm4908_enet: order the TX ring index accesses
      CVE-2026-143755: net: bcm4908_enet: publish the buffer address before=
 OWN
      CVE-2026-143756: net: bcm4908_enet: release the TX ring on stop
      CVE-2026-143757: net: bcm4908_enet: fix the TX ring wrap
      CVE-2026-143758: cxgb4: allocate the full ethtool filter location arr=
ay
      CVE-2026-143760: HID: sensor-hub: Synchronize callback removal with r=
aw events
      CVE-2026-143761: HID: magicmouse: disable the multitouch work on remo=
val
      CVE-2026-143764: Bluetooth: MSFT: Free the response of the monitor co=
mmands
      CVE-2026-143765: Bluetooth: hci_core: Hold hdev->lock when removing a=
dvertisement monitors
      CVE-2026-143767: Bluetooth: MSFT: Protect the event prefix with hdev-=
>lock
      CVE-2026-143768: Bluetooth: MGMT: Fix use-after-free in mgmt_powering=
_down()
      CVE-2026-143769: Bluetooth: mgmt: Fix mesh transmission locking and l=
ifetime
      CVE-2026-143770: Bluetooth: L2CAP: Don't use uninitialized EFS in l2c=
ap_parse_conf_rsp()
      CVE-2026-143771: Bluetooth: mgmt: Reject zero multi advertising rotat=
ion duration
      CVE-2026-143772: s390/cert_store: Do not search the process keyrings =
for the cert_store keyring
      CVE-2026-143773: s390/cert_store: Fix error handling of get_user_sess=
ion_keyring()
      CVE-2026-143774: s390/cert_store: Fix potential use-after-free caused=
 by find_cs_keyring()
      CVE-2026-143776: Bluetooth: SMP: Don't create the BR/EDR channel whil=
e unregistered
      CVE-2026-143777: Bluetooth: SMP: Serialize link key updates from smp_=
notify_keys()
      CVE-2026-143778: Bluetooth: hci_sync: Hold hdev->lock in hci_schedule=
_adv_instance_sync()
      CVE-2026-143779: Bluetooth: hci_sync: Lock the lookup in hci_disable_=
ext_adv_instance_sync()
      CVE-2026-143780: Bluetooth: hci_core: Take req_sync lock in hci_power=
_on()
      CVE-2026-143781: Bluetooth: mgmt: Fix read_index_list() buffer overfl=
ow
      CVE-2026-143785: scsi: ch: Remove the minor from ch_index_idr after d=
evice_destroy()
      CVE-2026-143786: scsi: lpfc: Fix race conditions in ELS retry handlin=
g
      CVE-2026-143788: drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_m=
etadata()
      CVE-2026-145902: irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() al=
located on failure
      CVE-2026-145903: irqchip/gic-v4: Clear the domain and fwnode pointers=
 after freeing them
      CVE-2026-145904: memory: tegra: Shut down Tegra210 EMC timers before =
teardown
      CVE-2026-145905: firmware: arm_scmi: Unregister notifier on enable fa=
ilure
      CVE-2026-145906: firmware: arm_scmi: imx: Validate MISC control respo=
nse size
      CVE-2026-145908: w1: w1_therm: lock the list of slaves for the bulk r=
ead
      CVE-2026-145911: gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio=
_level_irq_mask()
      CVE-2026-145912: ksmbd: skip metadata-only opens in sharing checks
      CVE-2026-145913: pNFS: avoid repeatedly cancelling I/O for the same l=
seg
      CVE-2026-145914: kprobes: Switch ftrace ops when adding probe with po=
st_handler
      CVE-2026-145917: ksmbd: refuse to read a handle that is not open for =
reading
      CVE-2026-145918: ksmbd: pin parent dentries in SMB2 CREATE ACL path
      CVE-2026-145919: Bluetooth: L2CAP: Only accept LE responses to outsta=
nding requests
      CVE-2026-145920: gve: Block invalid ring sizes when device options ar=
e 0
      CVE-2026-145921: gve: Fix race between stats query and queue reconfig
      CVE-2026-145922: mm/page_alloc: retry allocations that raced with a z=
onelist rebuild
      CVE-2026-145928: fbdev: smscufx: allocate the size advertised in smem=
_len
      CVE-2026-145938: dm cache: validate the discard block size before nar=
rowing
      CVE-2026-145941: sched/core: Do not touch SMT siblings that have not =
joined the core yet
      CVE-2026-145942: arm64: suspend: Only track cpuidle context for idle =
tasks
      CVE-2026-145945: mm/mmzone: read each zoneref slot once when filterin=
g by nodemask
      CVE-2026-145969: gpiolib: wait for pending label frees before cleanin=
g up desc_srcu
      CVE-2026-145972: xfrm: interface: drop non-IP packets before pskb_ine=
t_may_pull()
      CVE-2026-145973: KEYS: trusted: Update static calls before init
      CVE-2026-145974: net: e1000: fix warning in iounmap on probe failure
      CVE-2026-145975: vgacon: Fall back to the dummy console if mapping VG=
A memory fails
      CVE-2026-145976: parisc: irq: Trace hardirq state in do_cpu_irq_mask(=
)
      CVE-2026-145979: EDAC/i5000: Fix slot number passed to determine_mtr(=
)
      CVE-2026-145982: bpf: Add the symbol of a prog before its id
      CVE-2026-145984: riscv: efi: Map runtime MMIO with device attributes
      CVE-2026-145985: ipv6, calipso: fix data-race in calipso_cache_add() =
bucketsize check
      CVE-2026-145986: Bluetooth: SMP: Check smp_data before using SMP_DEV(=
)
      CVE-2026-145987: reset: scmi: Set the device for the reset controller
      CVE-2026-63805: crypto: nx - fix nx_crypto_ctx_exit argument
      CVE-2026-89935: iio: light: apds9306: fix PM reference leak in apds93=
06_read_data()
      CVE-2026-90129: virtio_balloon: quiesce balloon work before device sh=
utdown
      CVE-2026-93044: bpf: Disallow interpreter fallback for arena-related =
insns
      CVE-2026-93135: bpf: Reject programs with inlined helpers if JIT is n=
ot available
      CVE-2026-93270: bpf: Disallow interpreter fallback for BPF_ADDR_PERCP=
U insn
      CVE-2026-98427: net/sched: codel: bound the dropping loop per dequeue=
 call
      CVE-2026-98570: net: ipv6: keep room for the mac header in dst_dev_ov=
erhead()
      CVE-2026-98598: ipv6: Prevent rt6_insert_exception() for dying fib6_i=
nfo.
      CVE-2026-98834: mtd: core: avoid double-free of OTP NVMEM device
      CVE-2026-143053: gpiolib: synchronize updates of descriptor labels
      CVE-2026-143094: spi: tegra210-quad: Unmap DMA buffers on transfer ti=
meout
      CVE-2026-143166: btrfs: fix bio counter and bioc leak when async chec=
ksumming fails
      CVE-2026-143187: tls: Consume empty data records in tls_sw_splice_rea=
d()
      CVE-2026-143188: tls: Break the connection after a burst of empty dat=
a records
      CVE-2026-143194: sched_ext: Reject DSQ iterator kfuncs in tracing pro=
grams
      CVE-2026-143206: net/mlx5e: Block E-Switch mode changes during IPsec =
state creation
      CVE-2026-143207: net/mlx5e: Block E-Switch mode changes during IPsec =
policy creation
      CVE-2026-143208: net/mlx5e: Fix ipsec core device access during profi=
le changes
      CVE-2026-143214: net: mana: fix XDP_REDIRECT of pre-allocated RX buff=
ers
      CVE-2026-143223: af_unix: Convert unsigned long to u64 for GC.
      CVE-2026-143225: net: raw: fix ICMP unreachable sent when receive que=
ue is full
      CVE-2026-143227: ice: xsk: free stashed Rx frame when cleaning the ri=
ng
      CVE-2026-143230: ice: xsk: do not free in-flight frags on XDP_TX comp=
letion
      CVE-2026-143231: ice: xsk: fix leaking Rx buffers in multi-buffer pat=
h
      CVE-2026-143232: i40e: xsk: fix xsk_buff_add_frag() error handling in=
 Rx
      CVE-2026-143240: tcp: rate limit receive queue collapsing
      CVE-2026-143242: btrfs: zoned: fix possible UAF in wait_eb_writebacks=
()
      CVE-2026-143245: ASoC: qcom: x1e80100: recreate the headset jack on c=
ard rebind
      CVE-2026-143246: gpiolib: fix GPIO descriptor leak in gpiod_get_array=
()
      CVE-2026-143250: drm/xe/guc: Protect timeout handling from device unp=
lug
      CVE-2026-143251: drm/xe: Prevent VF memory IRQ from accessing a torn-=
down engine
      CVE-2026-143259: sched/deadline: Fix this_bw on class change of a dyi=
ng task
      CVE-2026-143268: netfilter: nft_set_rbtree: check catchall_sync retur=
n before queue_done
      CVE-2026-143271: bonding: fix missing down path on speed/duplex failu=
re after FAIL->UP
      CVE-2026-143278: ipv6: Flush rt->from in rt6_uncached_list_flush_dev(=
).
      CVE-2026-143286: nvmet-auth: keep the old keys if the new ones fail
      CVE-2026-143288: nvme-loop: delete the controller if a reset fails
      CVE-2026-143289: ipmr, ip6mr: queue netlink route queries out of band
      CVE-2026-143291: can: dev: can_tdc_fill_info(): don't read automatic =
TDCV if interface is down
      CVE-2026-143293: virtio_blk: freeze the virtqueue layout at probe tim=
e
      CVE-2026-143297: blk-mq: reset queue state on scheduler teardown
      CVE-2026-143302: vhost-scsi: do not count PI bytes in the data length
      CVE-2026-143311: Bluetooth: SMP: Protect LTK encryption with RCU
      CVE-2026-143312: Bluetooth: SMP: Protect link keys during LTK derivat=
ion
      CVE-2026-143316: Bluetooth: L2CAP: Hold incoming data until encryptio=
n key size is known
      CVE-2026-143323: sched_ext: Reject scx_bpf_destroy_dsq() in tracing p=
rograms
      CVE-2026-143324: bpf: Don't move a MAP_FIXED address in arena_get_unm=
apped_area()
      CVE-2026-143329: vduse: avoid infinite loop when no affinity CPU is o=
nline
      CVE-2026-143339: erofs: apply the stacked fs check to extra file-back=
ed devices
      CVE-2026-143341: net: stmmac: fix XDP RX buffer DMA sync length
      CVE-2026-143342: net: stmmac: fix VLAN tag stripping on short and non=
-linear RX frames
      CVE-2026-143344: net: stmmac: drop multi-buffer frames in XDP mode
      CVE-2026-143346: net: stmmac: take ownership of saved RX state at pol=
l entry
      CVE-2026-143353: bpf: Don't let lwt_in progs call into IPv6 when it i=
s disabled
      CVE-2026-143358: bpf: Set a dst for test runs of lwt_in progs
      CVE-2026-143363: bpf: Don't let bpf_arena_free_pages() see a half-set=
 user range
      CVE-2026-143377: bpf: Drop percpu_counter from the htab element count
      CVE-2026-143470: ipvs: avoid stack overflow from recursive connection=
 expiration
      CVE-2026-143471: ipvs: fix problems during connection deletion
      CVE-2026-143472: i40e: avoid resetting BQL state when freeing tempora=
ry Tx rings in set_ringparam
      CVE-2026-143483: ALSA: timer: Protect the slave instance flags with t=
he timer lock
      CVE-2026-143484: ALSA: usb-audio: Don't queue playback URBs after sto=
p
      CVE-2026-143490: vhost: reject used ring batches larger than the ring
      CVE-2026-143502: smb: client: fix busy dentry on unmount from persist=
ent handle reopen
      CVE-2026-143503: smb: client: fix busy dentry and inode on unmount fr=
om late oplock break
      CVE-2026-143504: smb: client: fail SMB2 responses with a bad signatur=
e
      CVE-2026-143505: smb: client: don't use read data that failed signatu=
re verification
      CVE-2026-143506: smb: client: do not let the server grow a write subr=
equest
      CVE-2026-143510: nvmet: zero the entire Get Log Page transfer buffer
      CVE-2026-143521: net: stmmac: drop the rest of the frame when napi_bu=
ild_skb() fails
      CVE-2026-143530: userfaultfd: clear uffd state in child PTEs if uffd =
is released during fork
      CVE-2026-143545: riscv: signal: protect regs->status RMW from concurr=
ent preemption
      CVE-2026-143546: riscv: mm: reserve the DTB before scanning reserved =
memory
      CVE-2026-143560: mm/vma: undo userfaultfd unmap preparation when unma=
pping fails
      CVE-2026-143566: mm/memfd: handle GUP pins more reliably when write-s=
ealing
      CVE-2026-143576: ipvs: skip cport 0 connections in ip_vs_conn_out_get=
()
      CVE-2026-143579: ipv6: gro: limit the number of extension headers
      CVE-2026-143594: gve: fix RX page refcount overflow from INT_MAX page=
cnt_bias
      CVE-2026-143599: gpio: mlxbf2: Disable interrupts around the chip loc=
k in direction ops
      CVE-2026-143605: fuse: clear the old EOF tail before writeback-cache =
writes
      CVE-2026-143612: fgraph: Allocate shadow stacks inline with GFP_NOWAI=
T
      CVE-2026-143614: dma: swiotlb: Round restricted DMA pool size down to=
 IO_TLB_SEGSIZE
      CVE-2026-143616: dma-pool: release CMA pages on atomic_pool_expand() =
error path
      CVE-2026-143618: cpufreq: Skip inactive policies in cpufreq_driver_ta=
rget()
      CVE-2026-143626: ASoC: amd: acp: fix PDM ring buffer address on ACP7.=
x resume
      CVE-2026-143633: drm/vmwgfx: validate backup buffer size in command b=
uffer processing
      CVE-2026-143640: drm/vc4: Look up the async page flip fence before co=
mmitting the flip
      CVE-2026-143641: drm/vc4: Complete async page flips from an ordered w=
orkqueue
      CVE-2026-143643: drm/vc4: Drop BO usecnt before releasing the old FB
      CVE-2026-143650: drm/amdkfd: Acquire buffers in CRIU queue restore (a=
gain)
      CVE-2026-143652: drm/amdgpu: unwind module init on failure
      CVE-2026-143653: drm/amdgpu: release the IMU firmware with the other =
GFX microcode
      CVE-2026-143660: drm/syncobj: Limit the number of handles and use kvm=
alloc for user-sized arrays
      CVE-2026-143661: drm/sched: Ensure stopped entity cannot be re-added =
to the run-queue
      CVE-2026-143664: sched/core: Rank DL server picks as deadline in the =
core-wide pick
      CVE-2026-143676: tcp: fix negative sk_forward_alloc after MSG_ZEROCOP=
Y append
      CVE-2026-143679: bpf, sockmap: Keep the parser and sk_data_ready in s=
ync
      CVE-2026-143683: bpf: Fix slices behind the end of an XDP packet
      CVE-2026-143686: bpf, arm64: Restore the shadow call stack pointer af=
ter an exception
      CVE-2026-143687: bpf: Require CAP_PERFMON for the dump of all storage=
s of sockets
      CVE-2026-143689: bpf: Require CAP_PERFMON to read pinned maps with sp=
ecial fields
      CVE-2026-143692: bpf: Limit reads of variables of the kernel
      CVE-2026-143697: bpf: Check the attach type when a cgroup link gets a=
nother program
      CVE-2026-143699: bpf: Do not trust the neighbour of tp_btf/neigh_crea=
te
      CVE-2026-143700: bpf: Check that a program and a struct_ops map are f=
or the same struct
      CVE-2026-143701: bpf: Reserve cookie and ip in the trampoline for tai=
l calls
      CVE-2026-143702: bpf: Compare what a hook tells next to its prototype=
 at tail calls
      CVE-2026-143703: bpf: Check that an extension fits the hook of its ta=
rget
      CVE-2026-143715: net: dsa: b53: clear stale state when creating an AR=
L entry
      CVE-2026-143716: x86/efi: Disregard the INITRD and MEMATTR config tab=
les after kexec
      CVE-2026-143720: btrfs: fix double release of space when cloning comp=
ressed inline extent
      CVE-2026-143721: btrfs: zstd: fix UAF due to race between putting wor=
kspace and reclaim
      CVE-2026-143738: scsi: ufs-mediatek: Use devm_regulator_get() for the=
 va09 regulator
      CVE-2026-143745: af_packet: avoid waiting for TPACKET_V3 copies at re=
tirement
      CVE-2026-143752: tcp: initialize ir_rmt_addr and ir_loc_addr in cooki=
e_v6_check()
      CVE-2026-143753: net/mlx5e: SHAMPO: Do not merge packets with differe=
nt kTLS RX state
      CVE-2026-143759: xsk: reject TX checksum requests that overflow skb->=
csum_start
      CVE-2026-143763: Bluetooth: hci_sync: Fix remaining advertising insta=
nce UAFs
      CVE-2026-143766: Bluetooth: hci_debugfs: Fix racy toggling of debugfs=
 controlled flags
      CVE-2026-143775: s390/cert_store: Fix potential use-after-free in inv=
alidate_keyring_keys()
      CVE-2026-143783: Bluetooth: L2CAP: Use a reserved ident for L2CAP_LE_=
CREDITS
      CVE-2026-143784: Bluetooth: L2CAP: return LE credits from recvmsg und=
er the conn lock
      CVE-2026-145915: sched_ext: make DSQ iterator stay drained after NULL
      CVE-2026-145923: xen/events: take xenbus device reference for events
      CVE-2026-145924: xen/pciback: fix config space access validation
      CVE-2026-145925: xen-netback: serialise multicast filter list updates=
 across queues
      CVE-2026-145926: xen-netback: reset the hash configuration when the c=
ontrol ring goes away
      CVE-2026-145927: xen/blkback: avoid freeing xenbus-device before end =
of use
      CVE-2026-145930: tls: set the copy cursor before cloning plaintext
      CVE-2026-145931: ntfs3: fix OOB write in attr_wof_frame_info()
      CVE-2026-145947: kprobes: Fix double free and NULL deref in unregiste=
r_kretprobes()
      CVE-2026-145948: net/mlx5e: Fix false WARN_ON_ONCE in flow steering c=
leanup on RX init failure
      CVE-2026-145955: ASoC: amd: ps: guard adata->sdw dereferences with NU=
LL check in IRQ handler
      CVE-2026-145956: drm/xe/pat: Return error from xe_pat_init_early() on=
 unknown platform
      CVE-2026-145971: userfaultfd: clear the inherited uffd bit in move_sw=
ap_pte()
      CVE-2026-145978: fgraph: Do not mark index 0 in every shadow stack fr=
ame
      CVE-2026-145980: ASoC: qcom: audioreach: use a 32-bit container for S=
24_LE PCM
      CVE-2026-145983: bpf: Leave nothing behind in the frame of bpf_throw(=
)
      CVE-2026-145988: i40e: fix freeing of TX rings on RX allocation failu=
re
      CVE-2026-145992: usb: renesas_usbhs: link URBs with interrupts disabl=
ed
      CVE-2026-145993: usb: isp1760: wait for the TT clear in endpoint_disa=
ble
      CVE-2026-145994: usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
      CVE-2026-145995: usb: gadget: snps_udc_plat: lock out the interrupt
      CVE-2026-145996: usb: gadget: bdc: the resume callback is optional
      CVE-2026-145997: usb: dwc2: wait for the TT clear in endpoint_disable
      CVE-2026-145998: usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_d=
isconnected
      CVE-2026-145999: usb-storage: onetouch: Fix potential use-after-free =
on input failure
      CVE-2026-146000: usb-storage: ene_ub6250: don't let the card-type pro=
be hang forever
      CVE-2026-146001: usb: gadget: f_fs: let the request keep its fence
      CVE-2026-146002: usb: gadget: pch_udc: don't call pch_udc_remove() fr=
om the probe error path
      CVE-2026-146003: usb: gadget: u_ether: Protect dev->gadget access wit=
h dev->lock
      CVE-2026-146004: parisc: Let RCU watch interrupts taken from idle
      CVE-2026-146006: mptcp: push pending data after a sendmsg copy fault
      CVE-2026-146008: mptcp: initialize drop_req in subflow_init_req()
      CVE-2026-146010: mptcp: fix dummy mapping of overlapping segments
      CVE-2026-146011: mptcp: drain the queues of a listen() that fails
      CVE-2026-146012: mptcp: don't send a FIN before the pending data on f=
allback
      CVE-2026-146013: mptcp: don't leak an orphan when the PM closes its l=
ast subflow
      CVE-2026-146014: mptcp: clear inet_opt in the child of an IPv6 listen=
er
      CVE-2026-146015: vsock/bpf: release sock lock while waiting for data =
in recvmsg
      CVE-2026-146016: vsock/bpf: fix zero-length, MSG_OOB and MSG_ERRQUEUE=
 reads
      CVE-2026-146017: virtio: Release the OF node when unregistering the d=
evice
      CVE-2026-146018: workqueue: fix cancel_work_sync() on ordered workque=
ues
      CVE-2026-146020: x86/CPU: Fix FPDSS on Hygon
      CVE-2026-146021: usb: gadget: composite: pass the validated interface=
 index
      CVE-2026-146026: selinux: reject a 65535-byte xfrm context that ctx_l=
en cannot hold
      CVE-2026-146027: xfrm/compat: pass on the translated length of a sock=
et policy
      CVE-2026-146028: xfrm: fix IPv6 first-fragment protocol decode
      CVE-2026-146032: netfilter: bridge: detach conntrack template on inva=
lid IP frames
      CVE-2026-146033: netfilter: conntrack: skip unconfirmed entries in /p=
roc/net/nf_conntrack
      CVE-2026-146034: netfilter: conntrack: wait for RCU readers before fr=
eeing the hash
      CVE-2026-146035: netfilter: xt_IDLETIMER: restrict to init_net
      CVE-2026-146044: xfs: force all shared extent swap to use rmap shared=
 path
      CVE-2026-146046: xfrm: esp: reset outer TCP GSO metadata on espintcp =
input
      CVE-2026-146047: cgroup: Fix divide error on long fractions in cgroup=
_parse_float()
      CVE-2026-146048: usb: storage: shuttle_usbat: set the ATA sector size=
 at device init
      CVE-2026-146050: scsi: target: core: Disable protection processing fo=
r zero-block transfers
      CVE-2026-146053: tracing/histograms: Reject non-string fields for syn=
thetic string fields
      CVE-2026-146054: tracing: Fix crash on lseek of recursed_functions fi=
le in WRONLY mode
      CVE-2026-146057: tracing: Hold file reference in splice buffer_ref
      CVE-2026-146062: firewire: core: fix use-after-free in build_tree() e=
rror path
      CVE-2026-146064: lib/buildid: Limit the number of ELF notes per parse
      CVE-2026-146065: lib/buildid: Check the file type before __kernel_rea=
d()
      CVE-2026-146066: lib/buildid: Check the offset before __kernel_read()
      CVE-2026-146068: bpf: Reject kprobe_multi links on coming modules
      CVE-2026-146069: bpf: Reject raw tracepoint links on coming modules
      CVE-2026-146070: tcp_metrics: fix zero snd_cwnd_clamp from a half upd=
ated entry
      CVE-2026-146071: gpio: pxa: Publish the legacy IRQ domain after GPIO =
setup succeeds
      CVE-2026-146072: gpio: avoid undersized array bitmap in get fastpath
      CVE-2026-146074: tcp: do not BUG on an unreadable urgent byte
      CVE-2026-146075: bpf: Use the checked TCP header length in the syncoo=
kie helpers
      CVE-2026-146077: drm/mediatek: dsi: Don't let a signal cut the IRQ wa=
it short
      CVE-2026-146079: drm/xe/guc: Reject a duplicate deregister-done G2H
      CVE-2026-146080: drm/xe: Unplug the drm device on probe failure
      CVE-2026-146082: drm/xe: Hold a fence reference while waiting for mig=
ration
      CVE-2026-146084: pfcp: drop packets until the device is initialised
      CVE-2026-146086: net: keep skbs that carry a socket out of gro_cells =
gro
      CVE-2026-146087: net/mlx5e: TC, use the owner eswitch for encap neigh=
 updates
      CVE-2026-146088: xsk: parse Tx batches in packet units for all shared=
-UMEM pools
      CVE-2026-146089: genetlink: Reject joining multicast groups no family=
 owns
      CVE-2026-146090: tipc: free the tunnel packets when failover tunnelli=
ng stops early
      CVE-2026-146091: vlan: drop the promisc/allmulti references on the re=
al device on delete
      CVE-2026-146092: sctp: keep the port of a bound socket when adding an=
 address fails
      CVE-2026-146093: net/mlx5e: TC, Fix parse_attr leak on branch attr al=
loc failure
      CVE-2026-146095: iomap: disable I/O polling when direct I/O must wait
      CVE-2026-146098: bpf: Prevent reopening BPF token inodes
      CVE-2026-146099: watchdog: arm_smc_wdt: Set .owner =3D THIS_MODULE in=
 watchdog_ops
      CVE-2026-146100: netfilter: nf_tables: only disable tables on a dorma=
nt transition
      CVE-2026-146102: netfilter: nft_synproxy: only handle pure SYN and AC=
K packets
      CVE-2026-146103: nvme-fc: initialize result on transport failure
      CVE-2026-146104: drm/panthor: Fix NULL pointer dereference in sync si=
gnal cleanup
      CVE-2026-146105: nvme-auth: validate DH value length when reusing a g=
roup
      CVE-2026-146106: nvme-tcp: fix use of a released socket in nvme_tcp_p=
oll()
      CVE-2026-146107: nvmet-fc: put queue ref after FCP IOD cleanup
      CVE-2026-146108: net/ncsi: bound channel walks by a valid Channel Cou=
nt
      CVE-2026-146109: net/mlx5e: fix NULL pointer dereference in arfs_crea=
te_groups()
      CVE-2026-146110: gpio: xlp: Unregister the GPIO chip on unbind
      CVE-2026-146111: gpio: sifive: Unregister the GPIO chip on unbind
      CVE-2026-146112: gpio: loongson: Fix potential use-after-free on unbi=
nd
      CVE-2026-146113: tcp: fix CA module refcount underflow in tcp_v4_syn_=
recv_sock()
      CVE-2026-146114: net/mlx5: fix a stack over-read in the QP debugfs
      CVE-2026-146117: xfrm: Give GC list nodes their own storage
      CVE-2026-146118: tipc: compute the rekeying delay without wrapping
      CVE-2026-146119: net: tn40xx: terminate the PHY software node propert=
y array
      CVE-2026-146121: net: marvell: prestera: Fix skb leak on error in pre=
stera_rxtx_xmit()
      CVE-2026-146122: netfilter: synproxy: prevent unbounded recursion in =
transmit path
      CVE-2026-146123: ext4: don't use the kiocb after a direct read was qu=
eued
      CVE-2026-146124: signal: fix lockup in complete_signal() racing with =
mt exec
      CVE-2026-146125: btrfs: fix return value to report partial success fo=
r direct IO writes
      CVE-2026-146126: btrfs: zoned: don't release active zone reservations=
 for conventional zones
      CVE-2026-146127: btrfs: zoned: don't treat a negative zone reservatio=
n as free zones
      CVE-2026-146129: btrfs: fix double free of anon_dev in btrfs_get_root=
_ref() on -EEXIST
      CVE-2026-146130: btrfs: fix anon_dev leak when snapshot creation race=
s with a root read
      CVE-2026-146131: mac802154: look up children by extended address
      CVE-2026-146132: mac802154: free a replaced child
      CVE-2026-146133: mac802154: Cancel scan work synchronously during har=
dware teardown
      CVE-2026-146135: Bluetooth: hci_conn: Terminate a BIG before its peri=
odic advertising
      CVE-2026-146137: Bluetooth: hci_event: Terminate a PA sync nobody acc=
epts
      CVE-2026-146139: Bluetooth: RFCOMM: Close the socket before transferr=
ing its DLC
      CVE-2026-146140: Bluetooth: RFCOMM: Hold the listener across child un=
link
      CVE-2026-146141: Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm=
_dev_add()
      CVE-2026-146142: Bluetooth: hci_sync: invoke destroy callbacks outsid=
e lock
      CVE-2026-146145: drm/mediatek: mtk_crtc: Pick the connector route on =
every CRTC enable
      CVE-2026-146146: nvme-pci: handle the missed doorbell write due to pa=
ssthrough req
      CVE-2026-146148: virtio_balloon: drain update works on probe error pa=
ths
      CVE-2026-146149: virtio_console: defer HVC polling out of the virtque=
ue callback
      CVE-2026-146150: xfrm: replay: Fix late packet handling with ESN cryp=
to offload
      CVE-2026-146152: xfrm: keep old state references until migration dele=
tion completes
      CVE-2026-146153: xfrm: serialize SA activation with state deletion
      CVE-2026-146157: lsm: put the copy up creds when an LSM hook fails
      CVE-2026-146159: ata: libata-core: Disable LPM on ADATA SU650 with fi=
rmware XD0R3C0F
      CVE-2026-146161: selinux: initialize sport/dport in __ad_net_init()
      CVE-2026-146162: mptcp: pm: don't let listeners pin their netns
      CVE-2026-146164: l2tp: reject short IPv6 address attributes
      CVE-2026-146165: kcm: reject TLS on attached TCP sockets
      CVE-2026-146166: inet: release newly acquired port on inet_csk_listen=
_start() hash error
      CVE-2026-146170: user: don't let a chrooted task join a user namespac=
e
      CVE-2026-146174: usbip: clear actual_length after a failed receive
      CVE-2026-146175: usbip: vudc: free the unlink item if the send fails
      CVE-2026-146176: USB: cdc-acm: refuse writes after disconnect
      CVE-2026-146177: net: skbuff: limit folio refcount when splicing page=
s into skbs
      CVE-2026-146188: mm: flush stale TLB entries before installing a CoW'=
ed folio
      CVE-2026-146190: mm/mmu_gather: delay rmap removal on UP as well
      CVE-2026-146195: mm/hugetlb: fix mremap() racing with page migration
      CVE-2026-146197: hugetlbfs: fix unmapping folios from private VMAs
      CVE-2026-146198: hugetlbfs: fix integer overflow in fallocate()
      CVE-2026-146199: fork: clear p->mm when copy_process() fails
      CVE-2026-146200: net/sched: act_csum: reject over-long packets before=
 adding the offset
      CVE-2026-146201: net/sched: sch_teql: unshare the header before writi=
ng and fix retry strip
      CVE-2026-146202: net: zero the tail of ha->addr when allocating addre=
ss list entries
      CVE-2026-146203: net: xfrm: interface: restore dst_orig on every xfrm=
 interface
      CVE-2026-146204: net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_R=
EUSEPORT_BPF
      CVE-2026-146205: net: release netpoll dev_lock when NETDEV_PRE_UP vet=
oes an open
      CVE-2026-146206: net: openvswitch: make transport checksums writable
      CVE-2026-146209: net: af_key: fix use-after-free in dump_sp() on poli=
cy migrate
      CVE-2026-146210: net/x25: inherit the listening socket's security lab=
el on accept
      CVE-2026-146213: nvmet-tcp: reserve connect header digest and align P=
DUs
      CVE-2026-146215: ocfs2: don't free a NULL chunk in ocfs2_local_quota_=
add_chunk()
      CVE-2026-146216: phonet: fix use-after-free in can_respond()
      CVE-2026-146218: r8169: clear RxOverflow before unmasking interrupts
      CVE-2026-146220: tcp: fix shift-out-of-bounds in inet_csk_rto_backoff=
()
      CVE-2026-146221: tcp: do not pass a BPF reqsk to an MPTCP listener
      CVE-2026-146222: tipc: restore write readiness when a socket's group =
goes away
      CVE-2026-146223: btrfs: fix barrier usage in btrfs_record_root_in_tra=
ns()
      CVE-2026-146224: KVM: arm64: vgic: Linearise AP list pruning process
      CVE-2026-146225: KVM: arm64: vgic-its: Add signal checks in scan_its_=
table()
      CVE-2026-146226: irqchip/gic-v4: Contain VMAPTI vINTID to the expecte=
d boundaries
      CVE-2026-146227: KVM: arm64: vgic-its: Bound PINTID during ITE table =
restore
      CVE-2026-146228: KVM: VMX: Ensure pCPU is valid before sending IPI to=
 deliver posted IRQ
      CVE-2026-146229: x86/fpu: Ensure guest FPU is resident in hardware wh=
en updating actual XFD MSR
      CVE-2026-146230: x86/fpu: Clear XSTATE_BV[i] in guest XSAVE state if =
guest FPU isn't in-use
      CVE-2026-146231: KVM: Invalidate all GFN=3D>PFN caches when VM and/or=
 its process is dying
      CVE-2026-146232: KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if=
 the unmap may block/yield
      CVE-2026-146233: KVM: x86/mmu: Flush all TLB entries, not a precise r=
ange, when yielding
      CVE-2026-146234: LoongArch: KVM: Flush TLBs *before* dropping mmu_loc=
k
      CVE-2026-146236: KVM: x86: Reset local APIC timer metadata on RESET, =
INIT, and KVM_SET_LAPIC
      CVE-2026-146237: KVM: x86: Disable hypervisor (VMX Preemption) timer =
if TSC deadline wraps
      CVE-2026-146238: KVM: x86/mmu: Flush TLBs if child SPTE is zapped whe=
n splitting a huge SPTE
      CVE-2026-146239: nvmet: synchronize DH-CHAP secret removal
      CVE-2026-146240: drm/amdgpu: clear the entire mapping when partially =
unmapping
      CVE-2026-45951: bpf: Fix a potential use-after-free of BTF object
      CVE-2026-74702: vhost-scsi: reject feature changes after endpoint
      CVE-2026-89518: sched_ext: Fix this_rq() assumptions in dispatch kfun=
cs
      CVE-2026-90059: net: stmmac: restore NET_IP_ALIGN in the RX DMA offse=
t
      CVE-2026-98364: xfrm: hold net_device reference under RCU in bundle c=
reation
      CVE-2026-98571: net: stmmac: clear stale buf->page after recycling on=
 skb build failure
      CVE-2026-99522: RDMA/irdma: avoid use-after-free in icrdma_remove
    added commits:
      CIP: Bump version suffix to -cip38 after merge from stable

Best regards,
  Nobuhiro


