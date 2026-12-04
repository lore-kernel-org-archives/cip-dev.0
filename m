Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.135])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2369.1796345140811534228
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 16:45:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.s=key2.smx header.b=KiP0LhsT;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.135, mailfrom: nobuhiro.iwamatsu.x90@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	i=nobuhiro.iwamatsu.x90@mail.toshiba;s=key2.smx;t=1796345131;x=1797554731;bh=
	tppjy32BSMkB/TzbOvLoHgMEJeBnykV9Wm6MnhYC5Jg=;b=KiP0LhsTrsgX/qkq8oCy1XksOqRrAx
	y/c7ETk0Tc14P+bZlWwDE8DzLWzSAOkkYRniXF6wqFIkV2mFCaXpXd6dXCqJYlSFfL+lOsURj6I7M
	W2s7xFgRCgeOqWuXhANsgdgplxSJhplsPMsTsxR2teuMB102hntIS1aBr5KR+D6wwqC3rdupHehRF
	Vw4mlwknXy+u4db4FwxIU4CFTlt1Z+F5hfhqdE5Af2po/6sTrlU5pUzfM+p1qMlNELpqBSAM9Qu9T
	SbnShP1Inh9K8jRTfakp+fFjfEbL+YYD7qNq3FDN+2J9ggxF0bv8RrNmkJBMH9HmkEep0LmrTobw2
	HMew==;
Received: by mo-csw.securemx.jp (mx-mo-csw1801) id 6B40jUD9845410; Fri, 4 Dec 2026 09:45:30 +0900
X-Iguazu-Qid: 2yAbofA4lOgrkpB5J9
X-Iguazu-QSIG: v=2; s=1; t=1796345130; q=2yAbofA4lOgrkpB5J9; m=vYznQbOQPHj5TmdXoxWOjxm7AvXZp79Lodr4upM3aTI=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jgXpd0n4rz1xnh; Fri,  4 Dec 2026 09:45:28 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kY3/Xlob48KfXYGVAgZ6TNg6qONJd1IFL70DGjElUfFHgpLkrkdf5LHL1IehqZhzGmmQVQ7EvdUdkUCP19QdIYm1N2PrrEGPkA/upLHHERv6DREakBSBDmVz1BQMxaAUIQjwWyROswriRYbvwt9SrFabkVMxx5x/0H7PWucIPe+68I0vzkv2ZTANMop4Ra/I/KOq39dRkYoZQwLVQD4pLeOy2k06dP6Y9GiPvyaVI3JcfKe28FMmz2FRnusAGwbbIaMn1R9p8eTm0mPN4axvZEmu620ah64vGr3QLsrUKJgN1hx9X0YK74cPLc1IPMHTh32duxu+LA4UVmCNc0irQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HOi779s3h3m2+8FaGk1e4MAPhlKC5CNbutqUrgA2NCQ=;
 b=n8MNCJxM+HyUFv2Revj9GfrZs79Dx3eo/qwZ5yosnC9iotIrmjdNjRm2vVAX4wQe4h0ROCqGTl+bEK2+yuMoKNfzGcMVD9KaVk7IvPRlAMQRMGQu1v9aSdnEWqpNpeOtsdAJ90HaE4OwnlNaXJu5LST1uo4uI3YGwuwt1ZbEbbF3NoccHE2Pdwb3tATK7B7z+FTB1dUneZLaGQr/h2rWow8MO7wKm78LJjv/mJQ0ShFTLCCRC93eHgvI3gRCLUkYYZU9GZ4gDzdCS/LZ+dvu/ljpybVoUWn9EG4rl39A75oUGZp0tZ34MCyEsL99Fg8WA/l5WJb1PbH50OhN5m+tog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <cip-dev@lists.cip-project.org>
CC: <jan.kiszka@siemens.com>, <masami.ichikawa@miraclelinux.com>,
        <uli@fpond.eu>, <pavel@nabladev.com>, <chris.paterson2@renesas.com>
Subject: [ANNOUNCE] Release v6.12.120-cip37
Thread-Topic: [ANNOUNCE] Release v6.12.120-cip37
Thread-Index: Ad2DiK+GbL+Ndca3QMGJbsEFCZ28Ww==
Date: Fri, 4 Dec 2026 00:45:23 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB14818C47048E9D29BD8883A45CD4A2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|TYCPR01MB10117:EE_
x-ms-office365-filtering-correlation-id: db5cb6c7-97ce-44f6-8b55-08df519fe1b6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|38070700021|10067099003|56012099006|261102123227099003|261022115727099003|261021133027099003|261021123027099003|261021130227099003|261021121427099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026130827099003|261026135527099003|261026121527099003|261021135927099003|261009223027099003|29003799003|8076099006|25016099003|18002099003|11063799006|5023799004|6133799003|3023799007;
x-microsoft-antispam-message-info: 1Rwo3G8+ROBOyxNBn+GfQ3xLGkdS6bZwANK+JGF9ijSUiT1DxAkm5v7guwMFTarmAnsRbM4V0zVEyTVD7hfF2E3NQ/35Xkf0wGU7cVd4IB57eRSLjEjAVjbX7nswFV4Flvh7qV4UokNmM2D/3vtHoVMiYVJn04x6RU5LytNjfH8b2c7PxYRrIGgjJFfQBCxUsWiV1bI4pn7u9IrEDQL+sqVO5pFHxVMB5jh0Cxt2wTo/Ijv7GnB8fi/uyZY0EmCoKeyAq+Gw5WXLy3lVEPdfXSJOW/rMEgbHFifaRDbBHmeIwGErXl/B+1Xe79xU6HBV4kIdFDIIvnV+n9Jq3GSPS241ZGgD0jxIc9OymyERO0It8MFUfv197U2fo/5wJHTotfUBC3xtRwNTXWuDokNyjKkBg+dSPwUEvm7NQzRDGH8hgYlFlY5/lvI8/pqXUCXgloIgHrke9EyEa76Amm0LDLVGumMBJOTYInDPAIyCGo0n7PlqeXNoQ0cEJ0HUPkzpxk2EJQdiVWu2z0fEeaUaer/FSk1xRBChzhLpKyq2fpr7m+qJnJbWMH8K54W7kK5dP2ciM3orLO4+7SOgcsVww8NmlQcIpHsZsqVnpi1qMo/jKBGVcmL1/xxSbG2lBuNpty29KRKLQACnR0Byrc9ThidAlWvNWayUZzaDh2/OSPgqPbKLsDb8yKkjRDNzx2+e
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261021133027099003)(261021123027099003)(261021130227099003)(261021121427099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026130827099003)(261026135527099003)(261026121527099003)(261021135927099003)(261009223027099003)(29003799003)(8076099006)(25016099003)(18002099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?MEJyZHhkWDVwWVJ4MUhWMWdRNlAzL3U0SXZVS3V1MUVRQ3cxRmxtc0xK?=
 =?iso-2022-jp?B?eVlLU2NUVlJBcmVhNndud2tvcml1WUxRd3h6TVpFdzFZZnozL3Foc0x6?=
 =?iso-2022-jp?B?ZEJmT0s2SmIyekdrYWdWbFBWa3NMc2lFYmtXZWtXeVNmZTBDWFpDelFV?=
 =?iso-2022-jp?B?anRTMjI1NVJFWmxVb1RyUVhDazJNcy83SGE0NG8wOVVMeTE0U09IekNZ?=
 =?iso-2022-jp?B?eUozZmdWcUNEZjA2YjFFcXY2U2RoeUowT3F2V0xtNXMxOHNKMmVQVURL?=
 =?iso-2022-jp?B?WGdEM01IYUR5MWdEQ1hrQ2c4b1liaHQ0VHdITHlVR1lzSDY5TWhLMGd6?=
 =?iso-2022-jp?B?SSs3SFJVeEduZC9YdDE3WjFma2lJa2xvdkVIS0xvV3VMYnBpaWFDRkR0?=
 =?iso-2022-jp?B?cFFmQUEyZFBYTGFwbGhLdlFDbnNZclREYVA4ZW4rUDlHdHR2bUhRV3lP?=
 =?iso-2022-jp?B?OHpMclFCS0tUZW9uNnFRQkxVUkxiL3dweVNWMnRwVTBiSHJheDIvZU9B?=
 =?iso-2022-jp?B?QldnRm94b0hzMjhtZUhYczU3SzVEVzhONWRHaUtNaVViL1M0Q01nN3F4?=
 =?iso-2022-jp?B?aXNoSkt6UE8vZkR5RjZDeG4ySXdHM3NoTWo4RGIrNmEvZTZGTXRNQnNt?=
 =?iso-2022-jp?B?Zk0yT2RwdUJCN2pFRThKK3FKbkg1eENUaXViMTh5MVdwS093eSs2cm52?=
 =?iso-2022-jp?B?VHhOSUkxVG9ZNkYzMDlRVDdaOXF6OFo3dG5RZVVCd1MwU1ljTDlGa2hn?=
 =?iso-2022-jp?B?bGJrclJOSjduRUFDdXpLb1UrdTkvcjFrNG52bTQrMGRGUkZXMTlOSHRx?=
 =?iso-2022-jp?B?clAvZThOUGFaV1lzenFBM2JSTEtDaGtXL0owZUhIZUVlS2RUcklDZUpF?=
 =?iso-2022-jp?B?UnEvVHBmenU0M05kWFE3MFkxelI0ejA5bURKUVV1V3JFSGZObGN1VUc0?=
 =?iso-2022-jp?B?TE5MTUU3bjhWQXJ1MzAzVmtFekE4V2g5OHVDOFdRdzQwbFBvSXVjTE5T?=
 =?iso-2022-jp?B?NTZhUVZmTDczTFNIaFZGSERCdFlsa25Ub2Z5YlJmelZqazBLSDR4TDJQ?=
 =?iso-2022-jp?B?Q0JJNGNGM3JacXp4dFFQWWRwTlppSTg5RDlOS3FsSXZaeXI5TnZDcDVR?=
 =?iso-2022-jp?B?aHNkNTlCZi9zS3BiOFVjVS9lME5GT2ZaQXBldVFQKzNWYm04cy9rTmdn?=
 =?iso-2022-jp?B?WGtxNEdNdy85dTNNaFF0ZEZnZmV0WWl5dzI2L3gvWk43MW9YbDNMMXFl?=
 =?iso-2022-jp?B?RHVOYXU1aDBDTEkvQXByeE9JbUV2K1h0Z3NwMmVaYVRCL1htb3dhZW5Z?=
 =?iso-2022-jp?B?WnY2NjAydVFMMDVsTjFaSktYMUhPYzNaRDgraVQrNlV4RkRheThlQzFN?=
 =?iso-2022-jp?B?d3dleFNlc2E0ejB0alNXZjFBbFFkdWVjRE1CMllNNDlRNnFvR0ZLZzdi?=
 =?iso-2022-jp?B?cE4wOWJYMTJwdjFkWExkVUJId0dpSkdvN05UTk1abityeWZMNE5ZbEZi?=
 =?iso-2022-jp?B?aGQ4bXNBUHE4dDgzUTg5OEc1THMvNmRQVVBUNzUxSVU1U3ZYejJqd2w1?=
 =?iso-2022-jp?B?WVVwQTVsSDJBa0VHcmpkZFVuTURwdERUSWMrdVlvZE0wSGNxRmtJciti?=
 =?iso-2022-jp?B?aXhEWWg2RWhaR1BFajB5dEdjZGxYWGIyNEY2VlNMVFc3K2FSdUFNeEt6?=
 =?iso-2022-jp?B?ZnpqeXF3U2d0QzNkUGZhRUd1QlRheXp0TUZFNldZSFcwMjAraERWZnVj?=
 =?iso-2022-jp?B?akZWVjZSRk5BQ0gxdnBDeGlMOWhkWVcwY3d1NkJ6cmVpUUMxQXpJcU55?=
 =?iso-2022-jp?B?STFLU2NwWTRseE1PWWJZcERVZlc4bVZOWTYvRkwxUi9GL3pueUpuMzcx?=
 =?iso-2022-jp?B?bDRGblQ4Mlp0Tk1TajAzQnpNcXNCT3pFek0wM2wvU09Ydy9DOWRPQVFN?=
 =?iso-2022-jp?B?Z2kwQXY4MWIxZUw5NmdNTkNTbVIvWnFBclByRGdiZTN5WUNiVGh5MFZl?=
 =?iso-2022-jp?B?aUZVcTFoUFRhcUN4UHlVQjBHbzdCTitUOWRmcUhib3dFeHVIY1JrR0JC?=
 =?iso-2022-jp?B?YkdYL1ZmcVByY3E0TnpVWjFWOE9ZZi9QMmIvNnFCcXFZMlZDMG9SS0RV?=
 =?iso-2022-jp?B?dlc3T1FLa2NEd01zZk56VlRnZzNFcjYrUHhwVnRzdXBGNGcrVTdvcXpq?=
 =?iso-2022-jp?B?eXFzdEtVZ1NTT0szMTdNeFNwZlJBQVh0VFJoY25McmlJYUt6ZzJMT1hN?=
 =?iso-2022-jp?B?T2RVUmpVTWh1QVBOb1hzREZnOVVBOHFGSExxTTFTTitvNEJlRGtKRHJG?=
 =?iso-2022-jp?B?akVVNW9LTlpKcFpIZExtTWF2Zms4N043T2NqVHpoc0dxamZ5Z1Q5RHgz?=
 =?iso-2022-jp?B?b2JJK1pSSU9YUUNJcFJsNCtRcjc5ZjZQTE1jNGpGeis0SzNSeVpKcHNH?=
 =?iso-2022-jp?B?VVJoaVI3NGpWbHAvZ1dzNWJlZUZJUGJoVzFxWnMwZHFpNUNPYW5DQjUr?=
 =?iso-2022-jp?B?ZWRBdE9SUFZ6LzZ5VFJZWWUySWtWTCtkbi8xbzB1M3NjL2RCU1lPUGVK?=
 =?iso-2022-jp?B?TUpWVWZ4dz0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: h+DIIxWYUwAVoV5C8iLyWuNAh/hPXEndu8lGF89A4qamLkF4KzE0p8opSgFYamstlfq2jEbF5sVqoyuXVBsRwJhh45PkmVjAvR7257ofbjNbuPmdbkSPoPSQpnidMEFjlVyIJPY9EvMVsFiCdelyOCL7OidWzl3DWshanqf4NGx112/AKCLJmzhicju3tK51jDWjjkIriQUbiebGi9wYNEqnz9Q3oGa2QkMju9vsRsr09ILsG9Pqa+iExrQ0lzU7WoIJEC1pLibCrH84P8wsp+0+USUNREyu3QEfsbOo2E5u+FehQJ+qaLLn2zXMq+MF/GUbDlrE9mEIPfMozqyBeQ==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db5cb6c7-97ce-44f6-8b55-08df519fe1b6
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 00:45:23.8153
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 94PN8TK/SnllJ6VCbeEvuqFK4SXCSOogTX6DGJdu1eJ1jShBSsSgErnj0SUym33+qwxhIKOvaRSA8F6xP/SglxYuMmCuUdXhiDLiw3ADd+RM1iTOtYPGr7dZrd4oNwOg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10117
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 00:45:43 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25298

Hi all,

CIP kernel team has released Linux kernel v6.12.120-cip37.
The linux-6.12.y-cip tree has been updated base version from v6.12.118 to v=
6.12.120.
And this update has been added I3C support for Renesas RZ/G3S and enhance p=
ower
management, cyclic DMA, and audio capabilities across Renesas RZ platforms.

Information about this release is as follows:

  v6.12.120-cip37:
    repository:
      https://git.kernel.org/pub/scm/linux/kernel/git/cip/linux-cip.git
    branch:
      linux-6.12.y-cip
    commit hash:
      89e4cf8b99eda81da3d61ad866b07bf83c03ffc4
    fixed CVEs:
      CVE-2025-37939: libbpf: Fix accessing BTF.ext core_relo header
      CVE-2025-71309: fs/ntfs3: fix deadlock in ni_read_folio_cmpr
      CVE-2026-100015: l2tp: snapshot sequencing state when building transm=
it headers
      CVE-2026-100041: KVM: arm64: vgic-its: Don't map an LPI from more tha=
n one event
      CVE-2026-138882: wifi: mt76: mt7996: fix PCI device reference leak in=
 mt7996_pci_init_hif2()
      CVE-2026-139081: mm/hugetlb: disable PMD sharing for UFFD missing mod=
e
      CVE-2026-139086: nvmet-auth: reject incomplete DHCHAP messages
      CVE-2026-139087: minix: reject rmdir of a directory with a corrupted =
link count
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
      CVE-2026-139096: tcp: initialize mapped children before route lookup
      CVE-2026-139097: apparmor: fix check SCTP bind, and connect permissio=
n checks
      CVE-2026-139098: tcp: avoid double destroy in tcp_abort() of an unacc=
epted child
      CVE-2026-139099: net: bgmac: fix TX DMA unmapping and slot cleanup
      CVE-2026-139100: gro: do not GRO GSO packets with inconsistent payloa=
d
      CVE-2026-139101: eth: bnxt: hand XDP frags over to the copybreak skb
      CVE-2026-139102: eth: bnxt: free XDP frags when xdp_do_redirect() fai=
ls
      CVE-2026-139106: apparmor: check connect permission for SCTP
      CVE-2026-139107: apparmor: convert duplicated dfa transitions to matc=
h_char()
      CVE-2026-139108: apparmor: fix table_size() integer overflow on 32 bi=
t
      CVE-2026-139111: blk-iocost: publish hweights as one atomic value
      CVE-2026-139112: rnbd-srv: publish the sess_dev at the end of OPEN
      CVE-2026-139113: rnbd-srv: fix use-after-free on two CLOSE messages
      CVE-2026-139114: block/rnbd-srv: drop the sess_dev kobject unlocked
      CVE-2026-139115: block/rnbd-srv: don't free the device on a sysfs err=
or
      CVE-2026-139116: drbd: take req_lock to skip the initial sync as peer
      CVE-2026-139117: drbd: stop the start_resync timer of a dying device
      CVE-2026-139119: block: partitions/mac: compute the sectors in 64 bit=
s
      CVE-2026-139121: blk-mq: exit the hctxs of a queue under tag_list_loc=
k
      CVE-2026-139122: blk-mq: quiesce a queue that joins a quiesced tag se=
t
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
      CVE-2026-139129: xattr: always invoke cap_convert_nscap() for securit=
y.capability writes
      CVE-2026-139131: fork: Let nobody keep a task that may not come to li=
fe
      CVE-2026-139134: net: mctp: free reassembly head skb when key_add fai=
ls on SOM
      CVE-2026-139137: ice: set in_use only after preparing Tx timestamp in=
dex
      CVE-2026-139141: net: dcb: initialize PFC value before calling getpfc=
cfg
      CVE-2026-139142: net: bcmgenet: recover from a failed resume
      CVE-2026-139144: blk-iolatency: flush enable_work after going offline
      CVE-2026-139145: blk-cgroup: don't free a blkg with its punt work que=
ued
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
      CVE-2026-139160: nfp: flower: fix use-after-free in neighbour update =
work
      CVE-2026-139166: devlink: region: fix snapshot id leak on kernel-allo=
cated ids
      CVE-2026-139168: net: microchip: fdma: fix DCB corruption under susta=
ined load
      CVE-2026-139169: net: lan966x: release the in-flight slot of a stale =
TX skb
      CVE-2026-139170: net: lan966x: fix the DB dataptr of frames from ndo_=
xdp_xmit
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
      CVE-2026-139186: gtp: hold RCU in gtp_genl_send_echo_req()
      CVE-2026-139187: tipc: fix refcount panic in tipc_rcv() when receivin=
g shared skb
      CVE-2026-139189: net/sched: taprio: unwind the netdevice notifier if =
register_qdisc() fails
      CVE-2026-139191: ASoC: codecs: wsa883x: disable runtime PM on unbind
      CVE-2026-139195: libceph: reject bad connect_seq in msgr1 READY reply
      CVE-2026-139196: ceph: don't keep a mon_addr string that failed to pa=
rse
      CVE-2026-139197: ceph: fix writeback_count leak when a bounce page al=
location fails
      CVE-2026-139199: ceph: fix error handling when the OSD client is stop=
ping in ceph_submit_write()
      CVE-2026-139200: ceph: fix page vector leak on encrypted netfs read E=
IO path
      CVE-2026-139201: netlink: fix out-of-bounds bitmap access clearing st=
ale mc groups
      CVE-2026-139203: ALSA: ump: Drain sequencer callbacks before freeing =
their client
      CVE-2026-139205: bpf: Propagate btf_add_type() errors in btf_check_al=
l_metas()
      CVE-2026-139206: net/sched: etf: initialise the sock_exterr_skb befor=
e filling it
      CVE-2026-139207: net/mlx5e: IPsec, Fix out-of-bounds comparison of ne=
ighbour keys
      CVE-2026-139208: net: sparx5: fix tx DCB index drift in fdma xmit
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
      CVE-2026-139221: ionic: free port_info when probe fails after the por=
t is set up
      CVE-2026-139222: ionic: fix port_info use-after-free on firmware reco=
very
      CVE-2026-139223: nvme-fabrics: clear the poll map if no poll queues a=
re mapped
      CVE-2026-139224: nvme-fabrics: reset io_queues before computing the q=
ueue mapping
      CVE-2026-139227: Drivers: hv: vmbus: Check ACPI companion before use
      CVE-2026-139228: ocfs2: initialize status waiters before publishing t=
hem
      CVE-2026-139229: ksmbd: reject foreign RPC pipe handles on IPC$ read =
and write
      CVE-2026-139230: ksmbd: fix fd_limit accounting across durable reconn=
ects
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
      CVE-2026-139244: bridge: mcast: Delete empty MDB entry when port grou=
p creation fails
      CVE-2026-139245: net: bcmasp: unmap previous DMA mappings on TX map f=
ailure
      CVE-2026-139246: net: hix5hd2: serialize timeout recovery with interf=
ace teardown
      CVE-2026-139247: net: qede: initialize extack in qede_flow_spec_to_ru=
le()
      CVE-2026-139248: octeontx2: Fix use-after-free of qos node in delete =
path
      CVE-2026-139249: tls: device: protect async RX resync state during de=
vice-down
      CVE-2026-139250: tcp: tcp_metrics: use the socket netns, not the dst =
device netns
      CVE-2026-139252: vhost: vringh: use get_user()/put_user() for IOTLB 1=
6-bit accesses
      CVE-2026-139268: net/sched: act_api: reject duplicate actions in a ba=
tch
      CVE-2026-139271: block, bfq: initialize active lists for all actuator=
s
      CVE-2026-139272: ALSA: aloop: Keep the timer source alive until card =
release
      CVE-2026-139275: pNFS/flexfiles: make pg_init retry loops killable
      CVE-2026-139277: ALSA: pcm: Remove channel-map controls before freein=
g substreams
      CVE-2026-139278: ALSA: pcmtest: Pin the module while pattern files ar=
e open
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
      CVE-2026-139295: bpf: Keep the symbols of a program until it has ende=
d
      CVE-2026-139298: bpf: Don't take a program with a target program for =
an iterator
      CVE-2026-139300: bpf: Don't take an extension for a writable raw trac=
epoint program
      CVE-2026-139302: bpf: Don't take an extension for an iterator program
      CVE-2026-139307: bpf: Don't bind a program to a netdev that goes away
      CVE-2026-139308: bpf: Fix stale offload->prog pointer after realloc
      CVE-2026-139309: bpf: Bound the nesting that the BTF show code follow=
s
      CVE-2026-139313: bpf: Clear sk_refcnt of a clone before its storage i=
s linked
      CVE-2026-139314: bpf: Update the SRH state if End.B6 fails late
      CVE-2026-139315: bpf: Pull the inner header for End.DT6 in End.BPF
      CVE-2026-139316: bpf: Validate the SRH which End.DT6 uncovers in End.=
BPF
      CVE-2026-139318: bpf: Read the probe of a perf event under event_mute=
x
      CVE-2026-139319: bpf: Don't let bpf_skb_adjust_room() use up the MSS
      CVE-2026-139320: bpf: Look at all 64 bits of a BPF_JSET mask on 32-bi=
t
      CVE-2026-139322: bpf: Reject sleepable programs for task_vma iterator
      CVE-2026-139327: bpf: Fix verifier WARN on narrow read of bpf_tcp_soc=
k u64 fields
      CVE-2026-139329: ALSA: jack: Protect the index scan against control r=
emoval
      CVE-2026-139332: bpf: Claim the per-CPU send_signal irq_work before f=
illing it
      CVE-2026-139333: btrfs: update the inode item when removing a free sp=
ace inode
      CVE-2026-139334: btrfs: drop the extent maps of the written part of a=
 failed ordered extent
      CVE-2026-139335: platform: cznic: turris-omnia-mcu: stop button emula=
tion producers
      CVE-2026-139336: usbnet: fix smp_processor_id() use in preemptible co=
ntext
      CVE-2026-139337: ima: reject a kexec buffer whose declared size excee=
ds the buffer
      CVE-2026-139338: blk-iocost: account zone append completions in laten=
cy stats
      CVE-2026-139342: net: use the full socket in sk_mc_loop()
      CVE-2026-139343: ipv4: use RCU protection in inet_netconf_get_devconf=
()
      CVE-2026-139344: macsec: prevent AES-GCM nonce reuse after packet num=
ber wrap
      CVE-2026-139348: net/smc: hold a reference on net_device returned by =
pnet_find_base_ndev()
      CVE-2026-139349: f2fs: quota: fix quota flush failure during filesyst=
em freeze
      CVE-2026-139350: IB/rdmavt: Fix error unwind path for qp_priv_init() =
in rvt_create_qp()
      CVE-2026-139351: ALSA: core: Serialize snd_refcount put and sync
      CVE-2026-139354: RDMA/rxe: bound the WQE opcode before indexing rxe_w=
r_opcode_info[]
      CVE-2026-139355: RDMA/rxe: Hold netdev reference for transmit skbs
      CVE-2026-139356: RDMA/rxe: validate inline sge_offset in finish_packe=
t() before indexing inline_data[]
      CVE-2026-139358: RDMA/rxe: reject IB_WR_REG_MR from user QPs in rxe_r=
eg_fast_mr()
      CVE-2026-139359: RDMA/rxe: refuse to destroy a QP with type 2 MWs sti=
ll bound
      CVE-2026-139360: spi: omap2-mcspi: handle DMA setup failures
      CVE-2026-139361: ALSA: pcm: Add refcount for races between drain and =
unlink
      CVE-2026-139363: irqchip/gic-v3: Don't register a redistributor that =
was never counted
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
      CVE-2026-139374: Bluetooth: btmtk: fix skb double free on ISO padding=
 failure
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
      CVE-2026-139381: Bluetooth: L2CAP: hold l2cap_conn::lock in l2cap_con=
nect_cfm()
      CVE-2026-139382: rpmsg: virtio: fix error handling in TX buffer wait
      CVE-2026-139383: platform/x86: hp-bioscfg: validate SPM state returne=
d by firmware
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
      CVE-2026-139393: scsi: scsi_debug: Fix a locking bug in resp_write_sa=
me()
      CVE-2026-139398: ASoC: amd: vangogh: Fix acp5x_dma_close() being skip=
ped on rollback
      CVE-2026-139399: ASoC: amd: ps: Fix acp63_sdw_dma_close() being skipp=
ed on rollback
      CVE-2026-139400: nvme: pass partition flags to passthrough checks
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
      CVE-2026-139414: RDMA/efa: Fix race between admin command timeout and=
 completion
      CVE-2026-139415: RDMA/siw: Enforce IB_ACCESS_REMOTE_READ for read res=
ponses
      CVE-2026-139416: ALSA: rawmidi: Drain input work before freeing the r=
untime
      CVE-2026-139417: platform/x86/amd/pmc: clear devm-managed pointers on=
 remove to prevent stale reuse
      CVE-2026-139418: platform/olpc: Reserve space for a string terminator
      CVE-2026-139420: ALSA: hda: intel: Don't free card in the probe work
      CVE-2026-139421: ALSA: jack: Remove debugfs before freeing unregister=
ed jacks
      CVE-2026-139422: wifi: ath12k: avoid IDR mutation during vif mgmt TX =
cleanup
      CVE-2026-139424: wifi: ath11k: avoid IDR mutation during vif mgmt TX =
cleanup
      CVE-2026-139425: wifi: ath11k: avoid IDR mutation during pending mgmt=
 TX cleanup
      CVE-2026-139426: wifi: ath10k: avoid IDR mutation during TX cleanup
      CVE-2026-139429: mtd: rawnand: pl353: fix clk reference leak in pl35x=
_nfc_setup_interface()
      CVE-2026-139430: btrfs: fix lost error return value in btrfs_alloc_lo=
gged_file_extent()
      CVE-2026-139431: btrfs: zoned: fix double list add in btrfs_load_bloc=
k_group_zone_info
      CVE-2026-139432: btrfs: refactor read_key_bytes() to remove the dest_=
folio parameter
      CVE-2026-139438: block: use iomap_dirty_folio for block devices
      CVE-2026-139441: ACPI: PCI: pci_link: clear driver_data before free
      CVE-2026-139442: ALSA: control_led: Fix deadlock between sysfs writes=
 and card disconnect
      CVE-2026-139445: RDMA/mlx5: Cancel software CQ notifications before t=
eardown
      CVE-2026-139446: RDMA/mlx5: Cancel deferred page-fault EQ work before=
 teardown
      CVE-2026-139447: xhci: dbc: lock the minor IDR on registration failur=
e
      CVE-2026-139457: vfio/pci: Drain eventfd RCU callbacks on module exit
      CVE-2026-139458: PCI/P2PDMA: Safely terminate ACS redirect lists
      CVE-2026-139462: wifi: cfg80211: reg: protect regdb pointer with RCU
      CVE-2026-139463: wifi: mac80211: fix mbssid/rnr allocation in beacon =
data
      CVE-2026-139464: wifi: mac80211: limit injected HT/VHT MCSes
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
      CVE-2026-139476: ALSA: hda: Don't free card at probe error in vga_swi=
tcheroo handler
      CVE-2026-139477: ALSA: info: Fix memory leak at card removal
      CVE-2026-139478: ALSA: core: Add missing barriers for power_ref vs ca=
rd->shutdown
      CVE-2026-139479: ALSA: hda: Fix potential UAF for gating jack
      CVE-2026-139485: wifi: mt76: mt7996: disable the RX NAPIs before the =
DMA cleanup
      CVE-2026-139492: wifi: mt76: mt7615: validate MCU response lengths
      CVE-2026-139493: wifi: mt76: fix wcid->pktid corruption in mt76_wcid_=
cleanup()
      CVE-2026-139495: wifi: mt76: usb: fix source overread in mt76u_copy
      CVE-2026-139497: wifi: mt76: fix wcid teardown ordering in mt76_reset=
_device()
      CVE-2026-139498: wifi: mt76: mt7925: fix lock inversion between dev->=
mutex and iflist_mtx
      CVE-2026-139500: wifi: mt76: mt7996: validate firmware event lengths =
before parsing
      CVE-2026-139501: wifi: mt76: mt7915: check default EEPROM firmware si=
ze before copying
      CVE-2026-139503: PCI/AER: Fix struct pci_dev reference leak in aer_pr=
ocess_err_devices()
      CVE-2026-139506: ocfs2: reject inconsistent xattr bucket during defra=
g
      CVE-2026-139507: ocfs2: allow xattr bucket entries to span multiple b=
locks
      CVE-2026-139510: nilfs2: fix link count underflow when removing corru=
pted directory
      CVE-2026-139511: efi/libstub: Fix error unwind freeing fdt in allocat=
e_new_fdt_and_exit_boot()
      CVE-2026-139513: ipv4: reserve one IP ID per segment for UDP GSO pack=
ets
      CVE-2026-139514: dmaengine: ste_dma40: Fix memcpy channel parsing
      CVE-2026-139515: dmaengine: ste_dma40: Init hardware before registrat=
ion
      CVE-2026-139516: wifi: ath12k: Reserve space for a string terminator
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
      CVE-2026-139531: ASoC: rt722-sdca: always cancel jack work on remove
      CVE-2026-139533: ASoC: rt712-sdca: always cancel jack work on remove
      CVE-2026-139534: ASoC: rt711-sdca: always cancel jack work on remove
      CVE-2026-139535: ASoC: rt711-sdw: always cancel jack work on remove
      CVE-2026-139536: ASoC: rt5682-sdw: always cancel jack work on remove
      CVE-2026-139537: power: supply: ab8500_fg: Finalize current measureme=
nts
      CVE-2026-139539: md: Fix the null-ptr-deref of 'mddev->private' while=
 submitting IO
      CVE-2026-139540: md/raid5: protect big_stripe_tree lookup with RCU
      CVE-2026-139541: md/raid5: drain released_stripes before destroying t=
he cache
      CVE-2026-139542: md: take reconfig_mutex when enabling PPL on an inac=
tive array
      CVE-2026-139544: phy: rockchip: usbdp: Only enable USB3 when not in h=
igh-speed mode
      CVE-2026-139545: phy: rockchip: usbdp: Avoid xHCI SErrors
      CVE-2026-139546: iommu/arm-smmu-v3: Ensure L2 tables are visible befo=
re L1 ptrs
      CVE-2026-139548: platform/chrome: cros_ec_typec: Validate SVID and mo=
de counts in discovery data
      CVE-2026-139549: nvdimm/pmem: Release gendisk on probe failure
      CVE-2026-139551: drm/tegra: Drop reference on postfence
      CVE-2026-139552: drm/tegra: Don't pass an ERR_PTR to drm_syncobj_repl=
ace_fence()
      CVE-2026-139553: mm/memory_hotplug: fix missing rollback in __add_pag=
es()
      CVE-2026-139557: misc: enclosure: fix UAF on device_register() failur=
e
      CVE-2026-139559: seg6: fix HMAC validation when an extension header p=
recedes the SRH
      CVE-2026-139562: staging: sm750fb: free cmap on framebuffer release
      CVE-2026-139563: drm/msm/dp: Initialize the debugfs connector pointer
      CVE-2026-139567: ice: skip stats handling for channel VSIs on rebuild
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
      CVE-2026-139575: RDMA/cxgb4: Do not allow userspace to write the stat=
us page
      CVE-2026-139576: RDMA/mlx4: Do not allow the user to write to the clo=
ck page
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
      CVE-2026-139619: powerpc/ftrace: Don't restore r13 during ftrace_regs=
_caller
      CVE-2026-139627: ASoC: fsl_asrc: check the second front-end DMA chann=
el
      CVE-2026-139628: bpf: Adjust bpf_func to account for CFI offset in bp=
f_jit_free on riscv
      CVE-2026-139631: mfd: intel_quark_i2c_gpio: Manage the fixed-rate clo=
ck
      CVE-2026-139633: ext2: drain in-flight DIO before buffered write fall=
back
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
      CVE-2026-139662: ACPI: HMAT: preserve hmat_adist_nb notifier block
      CVE-2026-139663: ACPI: CPPC: Validate the _CPC package header
      CVE-2026-139664: RDMA/uverbs: Drop restrack ref on ib_init_ucontext()=
 failure in GET_CONTEXT
      CVE-2026-139665: RDMA/core: Fix swapped list_add_tail() arguments in =
ib_add_sub_device()
      CVE-2026-139666: interconnect: exynos: Remove the PM QoS request on u=
nbind
      CVE-2026-139667: crypto: atmel-sha - reject initialization without a =
device
      CVE-2026-139668: crypto: qat - fix active_devs leak on crypto alg reg=
istration failure
      CVE-2026-139670: cxl/port: Fix uninitialized coordinates reported for=
 RCDs
      CVE-2026-139673: drm/amdgpu/atom: bound the VBIOS date, part number, =
version and build getters
      CVE-2026-139674: drm/amd/pm: bound SCLK FCW range entries to the tabl=
e size
      CVE-2026-139679: md/raid5: reject a per-device size smaller than one =
chunk
      CVE-2026-139680: md/raid5: setup_conf: Fix null-ptr-def in error hand=
ling path
      CVE-2026-139681: md/raid5: reject raid4/5 arrays with too few disks
      CVE-2026-139682: md/raid5: don't BUG() on an inconsistent reshape sta=
te from the superblock
      CVE-2026-139683: md: reject v0.90 arrays with too many devices
      CVE-2026-139684: md/raid10: fix missing wakeup in wait_barrier_nolock
      CVE-2026-139685: staging: iio: adc: ad7816: Fix DMA safety issues in =
SPI transfers
      CVE-2026-139686: ASoC: SOF: imx: Prevent stack OOB read in DSP panic =
dump
      CVE-2026-139687: cxl/hdm: Reject switch decoder interleave ways that =
overflow targets
      CVE-2026-139688: wifi: rtw88: sdio: zero the padding added to a TX tr=
ansfer
      CVE-2026-139690: RDMA/uverbs: Make CQ handle mandatory for WQ creatio=
n
      CVE-2026-139691: RDMA/rxe: Use validated num_sge in local buffer
      CVE-2026-139694: f2fs: quota: fix stale lock holder on remount failur=
e
      CVE-2026-139695: wifi: wfx: fix use-after-free of the cooling work on=
 device removal
      CVE-2026-139696: ACPI: video: Fix backlight unregistration ordering
      CVE-2026-139697: ACPI: fan: Fix memory leak due to leftover devm_kcal=
loc() argument
      CVE-2026-139698: virtio_pci_modern: move avq cleanup from reset to de=
l_vqs
      CVE-2026-139699: virtio: synchronize callbacks after device reset
      CVE-2026-139700: bpf: Fix program BTF use-after-free in sleepable pro=
grams
      CVE-2026-139704: gfs2: Fix journaled truncate range end offset
      CVE-2026-139705: crypto: mxs-dcp - handle zero-length skcipher reques=
ts
      CVE-2026-139707: crypto: qat - release instance on DH fallback alloca=
tion failure
      CVE-2026-139710: sit: fix UAF in ipip6_tunnel_del_prl()
      CVE-2026-139711: PCI: endpoint: pci-epf-vntb: Serialize virtual PCI b=
us scan
      CVE-2026-139712: dmaengine: dw-axi-dmac: Fix LLI dump out-of-bounds a=
ccess
      CVE-2026-139713: usb: gadget: f_mass_storage: ignore class requests w=
hile inactive
      CVE-2026-139714: usb: gadget: composite: avoid warning on aborted del=
ayed status
      CVE-2026-139715: firmware: arm_scmi: Protect xfer->async_done with xf=
er->lock
      CVE-2026-139716: usb-storage: alauda: fix out-of-bounds zone index
      CVE-2026-139717: usb-storage: alauda: check the return value of alaud=
a_read_map()
      CVE-2026-139718: usb: image: microtek: stop SG processing after trans=
fer errors
      CVE-2026-139719: scsi: mpi3mr: Fix NULL pointer dereference on PCI er=
ror recovery
      CVE-2026-139720: scsi: mpi3mr: Fix use-after-free of the firmware eve=
nt workqueue
      CVE-2026-139721: scsi: mpi3mr: zero out diagnostic buffer status memo=
ry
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
      CVE-2026-139736: wifi: ath12k: Free allocated external IRQs on reques=
t_irq() failure
      CVE-2026-139737: wifi: ath12k: Free allocated CE IRQs on request_irq(=
) failure
      CVE-2026-139739: wifi: ath11k: fix locking problem in ath11k_dp_rx_ti=
d_del_func()
      CVE-2026-139740: dmaengine: xilinx_dma: Move descriptors to done list=
 based on completion bit
      CVE-2026-139741: dmaengine: at_hdmac: Fix use-after-free by proper ta=
sklet cleanup
      CVE-2026-139742: dmaengine: sun6i-dma: Fix use-after-free in error ha=
ndling paths
      CVE-2026-139745: virtio_ccw: always take irq_lock in the classic inte=
rrupt handler
      CVE-2026-139747: remoteproc: imx_rproc: Allow mappings ending at regi=
on boundary
      CVE-2026-139751: ACPI: APEI: GHES: Bound CXL event record copy to the=
 firmware section length
      CVE-2026-139753: ACPI: extlog: Validate elog record length before wal=
king sections
      CVE-2026-139754: efi/cper: Reject an error status block length that w=
raps a u32
      CVE-2026-139755: efi/cper: Reject CPER records with an out-of-range e=
rror_data_length
      CVE-2026-139757: crypto: asymmetric_keys - fix OOB read in pefile_par=
se_binary
      CVE-2026-139758: wifi: mac80211: drop encap offload frames with a tai=
nted key
      CVE-2026-139759: wifi: mac80211: don't send encap offload frames unen=
crypted
      CVE-2026-139760: wifi: mac80211: fix unauthorised port check for enca=
p offload
      CVE-2026-139763: wifi: ath11k: disable interrupts during firmware cra=
sh recovery
      CVE-2026-139765: RDMA/hns: Fix missing CQE when UD QP use different S=
L
      CVE-2026-139766: PCI: endpoint: pci-epf-vntb: Pass PF/VF number when =
BAR programming
      CVE-2026-139767: remoteproc: imx_dsp: Acquire runtime PM before addin=
g carveouts
      CVE-2026-139768: dlm: fix buffer overflow from negative len in dlm_se=
arch_rsb_tree
      CVE-2026-139769: dlm: fix NULL pointer dereference in dlm_dump_rsb_na=
me()
      CVE-2026-139770: dlm: validate lock modes in recovery messages
      CVE-2026-139775: microblaze: prevent ptrace writes to MSR and pt_mode
      CVE-2026-139776: soc: qcom: apr: clean up failed service registration=
s
      CVE-2026-139777: remoteproc: xlnx: Initialize mailbox work before req=
uesting channels
      CVE-2026-139778: regulator: fixed: reject incompatible platform devic=
es
      CVE-2026-139782: comedi: addi_apci_3xxx: fix subdevice count underall=
ocation
      CVE-2026-139783: ovl: inherit FMODE_NONOTIFY when reading directory l=
ayers
      CVE-2026-139784: ASoC: qcom: q6apm: clear g_apm on driver removal
      CVE-2026-139786: mm/vma: avoid spurious write locks when mm->mm_lock_=
seq overflows
      CVE-2026-139788: cipso: stop modifying live ip_options_rcu
      CVE-2026-139789: hugetlbfs: enforce F_SEAL_EXEC in setattr
      CVE-2026-139790: drm/amdgpu: cancel idle work in hw_init failure path=
s for vcn/uvd/vce/jpeg
      CVE-2026-139792: ALSA: pcm: Prevent O_APPEND open on OSS streams
      CVE-2026-139793: inet: frags: bound the wmem charge of the socket com=
pleting a reassembly
      CVE-2026-139794: f2fs: fix to fetch ino via ino_of_node() under cache=
 lock
      CVE-2026-139796: ocfs2/heartbeat: serialize concurrent writes to a re=
gion's dev attribute
      CVE-2026-139797: ocfs2/cluster: hold a reference on the heartbeat thr=
ead
      CVE-2026-139800: 9p/xen: drain response work after unbinding IRQ
      CVE-2026-139801: KVM: nSVM: Check validity of vmcs01 save area copied=
 from SMRAM on RSM
      CVE-2026-72457: apparmor: fail policy unpack on accept2 allocation fa=
ilure
      CVE-2026-72458: apparmor: fix NULL pointer dereference in unpack_pdb
      CVE-2026-80612: net: lwtunnel: Drop skb metadata before LWT encapsula=
tion
      CVE-2026-89646: ceph: fix leaked inode reference on writeback abort a=
t umount
      CVE-2026-98353: RDMA/erdma: Use IRQ-safe XArray helpers for QP and CQ=
 tables
      CVE-2026-98574: net: bcmgenet: stop Tx NAPI before disabling the queu=
es
      CVE-2026-99620: drm/amdgpu: don't walk the CS chunks when allocating =
them failed
      CVE-2026-99632: drm/amdkfd: use the queue's process info for the WPTR=
 BO eviction fence
      CVE-2026-99637: ovl: inherit FMODE_NONOTIFY when opening directory re=
alfiles
      CVE-2026-99643: khugepaged: fix readahead lock inversion in collapse_=
file()
      CVE-2026-99644: mm/memory-tiers: unregister empty tiers outside memor=
y_tier_lock
      CVE-2026-99646: mm/vma: don't leak the charge for stack growth
      CVE-2026-99650: mm/ksm: fix use of a freed anon_vma at swap-in
      CVE-2026-99660: mm/userfaultfd: write-lock the VMA before waking wait=
ers when unregistering
      CVE-2026-99669: mm/huge_memory: fix truncate racing with PMD zapping
      CVE-2026-99674: can: dev: can_dropped_invalid_skb: drop CAN XL frames=
 on non-CAN XL devices
      CVE-2026-99675: nvmet: reject keep-alive timeouts that would overflow
      CVE-2026-99682: virtio_blk: use synchronous quiesce in virtblk_freeze=
_priv()
      CVE-2026-99687: vhost-scsi: zero misaligned I/O bounce pages
      CVE-2026-99698: mm/cma: accept memory of CMA areas reserved at a fixe=
d address
      CVE-2026-99703: mm/hugetlb: fix mremap deadlock when PMD sharing is p=
ossible
      CVE-2026-99706: mm: fix address wraparound when scanning large folio =
PTEs
      CVE-2026-99709: inet: frags: limit the truesize of a reassembly queue
      CVE-2026-99716: hwmon: (coretemp) Set nr_cores only after core_data a=
llocation succeeds
      CVE-2026-99720: hwmon: chipcap2: fix IRQ teardown ordering
      CVE-2026-99729: mm/rmap: handle device-exclusive entries in folio_ref=
erenced_one()
      CVE-2026-99732: mm/filemap: read mapping->a_ops->free_folio under i_l=
ock
      CVE-2026-99734: mm/shmem: make shmem_file() check the file's inode
      CVE-2026-99736: mm/shmem: fix accounting of swapin-error markers
      CVE-2026-99748: ksmbd: revert fsids on durable reconnect and replay f=
ailure
      CVE-2026-99749: ksmbd: enforce the read-only share flag when creating=
 a stream
      CVE-2026-99756: btrfs: prevent deleting the wrong subvolume by ID
      CVE-2026-99765: scsi: target: Fix demo-mode dynamic ACL dev-entry UAF=
 vs LUN teardown
      CVE-2026-99809: vfio/platform: prevent read-only region mappings from=
 becoming writable
      CVE-2026-99810: vfio/fsl-mc: prevent read-only region mappings from b=
ecoming writable
      CVE-2026-99811: vfio/cdx: prevent read-only region mappings from beco=
ming writable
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
      CVE-2026-99818: fs/ntfs3: do not mark frame pages uptodate on read er=
ror
      CVE-2026-99819: ntfs3: fix out-of-bounds read in ntfs_read_mft()
      CVE-2026-99821: ceph: fix off-by-one NUL termination in decode_encryp=
ted_symlink()
      CVE-2026-99828: backing-file: enforce append-only and immutable backi=
ng inodes
      CVE-2026-99831: apparmor: fix profile leak when a policy load fails
      CVE-2026-99833: apparmor: fix query_data() output overlapping the loo=
kup key
      CVE-2026-99837: apparmor: avoid potential double free when remapping =
DFA tables
      CVE-2026-99841: proc: don't let an entry below /proc/<pid>/net be a m=
ountpoint
      CVE-2026-99866: drm/amdgpu: drop the gang leader reference when freei=
ng gang jobs
      CVE-2026-99874: drm/amdkfd: Validate the control stack of a restored =
queue
      CVE-2026-99894: libceph: initialize CRUSH choose argument weights
      CVE-2026-99927: mm/hugetlb: fix endless write fault on a leftover uff=
d bit
      CVE-2026-99928: mm/hugetlb: don't clear the resv_map of a VMA whose l=
ock is held
      CVE-2026-99974: fbcon: Rebuild rotated font buffer on font change
      CVE-2026-138849: misc: fastrpc: Allocate entire reserved memory for A=
udio PD in probe
      CVE-2026-138885: wifi: mt76: take rcu_read_lock in the USB/SDIO tx co=
mpletion path
      CVE-2026-139078: media: rc: Add missing locking for keymap
      CVE-2026-139103: eth: bnxt: don't leak buffers when XDP agg buffer al=
location fails
      CVE-2026-139105: netdev-genl: ignore NETDEV_UNREGISTER rebroadcasts
      CVE-2026-139126: blk-mq: don't trust the cookie in blk_mq_poll()
      CVE-2026-139139: ppp: linearize and segment bridged packets when requ=
ired
      CVE-2026-139143: block: don't enter reclaim under rq_qos_mutex
      CVE-2026-139161: tls: keep TX and RX hardware offload on the same dev=
ice
      CVE-2026-139198: ceph: wait for pending fscache write in write_folio_=
nounlock()
      CVE-2026-139233: ksmbd: fix iface_list use-after-free during server r=
eset
      CVE-2026-139234: exfat: fix used_clusters accounting during cluster a=
llocation
      CVE-2026-139255: xsk: freeze deferred pool teardown without blocking =
unregister
      CVE-2026-139267: RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREA=
TE handler
      CVE-2026-139273: ALSA: aloop: Keep shared timer callbacks alive throu=
gh close
      CVE-2026-139286: bpf: Zero-extend the index in inlined bpf_get_func_a=
rg()
      CVE-2026-139290: bpf: Follow the head if an skb is written from a sli=
ce
      CVE-2026-139291: bpf: Don't take a dynptr argument for a local dynptr
      CVE-2026-139292: bpf: Let bpf_dynptr_write() mark a global function
      CVE-2026-139293: bpf, cpumap: Hold the device of frames in the queue
      CVE-2026-139297: bpf: Don't let an extension reach further into the c=
ontext than its target
      CVE-2026-139301: bpf: Assume no bounds for a writable tp with tail ca=
lls
      CVE-2026-139303: bpf: Assume no bounds for buffers behind a tail call
      CVE-2026-139305: bpf: Count sleepable callbacks as sleepable map user=
s
      CVE-2026-139306: bpf: Keep a program until its bpf_wq callback has en=
ded
      CVE-2026-139323: bpf: Don't hand out a linked element as extra elemen=
t
      CVE-2026-139326: bpf: Use the frame mem type in devmap egress XDP
      CVE-2026-139347: ublk: use global index for reported zones
      CVE-2026-139353: ASoC: rt5645: Shut down the button timer on removal
      CVE-2026-139364: irqchip/mst-intc: Validate the DT interrupt range
      CVE-2026-139423: wifi: ath12k: avoid IDR mutation during pending mgmt=
 TX cleanup
      CVE-2026-139433: btrfs: roll back sprout setup after device add failu=
re
      CVE-2026-139448: RDMA/core: Clear driver_udata before destroying obje=
cts in rdma_core
      CVE-2026-139449: RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_r=
q
      CVE-2026-139451: bpf, arm64: Fix racy plt target update in bpf_arch_t=
ext_poke()
      CVE-2026-139460: PCI/P2PDMA: Do not tear down the allocate attribute =
on registration failure
      CVE-2026-139461: dma-direct: Restore arch_dma_alloc() for the DMA_ATT=
R_NO_KERNEL_MAPPING case
      CVE-2026-139481: net: stmmac: fix TX coalesce race and div-by-zero in=
 XDP/legacy path
      CVE-2026-139482: fs/ntfs3: check return values in indx_delete_entry()
      CVE-2026-139519: dlm: validate node weights before building member ar=
ray
      CVE-2026-139527: drm/msm/a5xx: don't read the GPMU registers on GPUs =
without a GPMU
      CVE-2026-139538: iommu/arm-smmu-v3: Don't rb_erase() a never-inserted=
 stream node
      CVE-2026-139543: scsi: scsi_debug: Avoid 32-bit overflow in WRITE SCA=
TTERED offsets
      CVE-2026-139556: mei: vsc-tp: initialize IRQ state before requesting =
interrupt
      CVE-2026-139564: s390/ism: Zerorize dmb at allocation
      CVE-2026-139593: RDMA/mlx5: Set QP event handler before firmware QPC =
insertion
      CVE-2026-139597: RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to ma=
tch device DMA write access
      CVE-2026-139607: bpf: Rebase the exception callback subprog when dead=
 subprogs are removed
      CVE-2026-139618: bpf: Fix uninit read for helper mem args on partiall=
y spilled slots
      CVE-2026-139620: bpf: Fix uninit read for non-fetch atomics on partia=
lly spilled slots
      CVE-2026-139621: bpf: Don't converge a loop on an iterator that was c=
reated anew
      CVE-2026-139622: bpf: Fix overflow of jump offset in may_goto expansi=
on
      CVE-2026-139623: bpf: Adjust pc-relative insn copied into its own pat=
ch
      CVE-2026-139629: bpf: Check fastcall stack contract once for all stac=
k accesses
      CVE-2026-139635: bpf: Keep target extended until its last freplace li=
nk detaches
      CVE-2026-139637: serial: sh-sci: Unregister UART on sysfs setup failu=
re
      CVE-2026-139647: crypto: qat - hold cfg->lock when accessing config s=
ections
      CVE-2026-139653: wifi: rtl8xxxu: unwind incomplete receive startup
      CVE-2026-139657: mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_lo=
cked()
      CVE-2026-139669: cxl/region: Unregister the pmem region when the brid=
ge is unbound
      CVE-2026-139676: ASoC: SOF: amd: fix amd_sof_acp_remove() teardown or=
dering
      CVE-2026-139708: crypto: inside-secure - Zeroize temporary arrays on =
stack with sensitive data
      CVE-2026-139709: sit: charge ip_tunnel_prl_entry allocations to memcg
      CVE-2026-139749: ACPI: APEI: GHES: Validate memory error section leng=
th before payload access
      CVE-2026-139762: wifi: ath11k: fix NULL dereference in ahb remove whe=
n QMI init incomplete
      CVE-2026-139787: nvme-tcp: fix use-after-free in nvme_tcp_free_ctrl()
      CVE-2026-45903: bpf: Fix memory access flags in helper prototypes
      CVE-2026-52906: 9p: fix access mode flags being ORed instead of repla=
ced
      CVE-2026-74260: netfilter: nf_dup_netdev: add nf_dev_xmit_recursion*(=
) helpers and use them
      CVE-2026-90237: netfilter: nft_ct: move custom expectation support to=
 helper
      CVE-2026-99294: netfilter: nft_fwd_netdev: use recursion counter in n=
eigh egress path
      CVE-2026-99349: rxrpc: Fix lack of short-send handling in rxrpc_kerne=
l_send_data()
      CVE-2026-99383: smb: client: reclaim credits for decrypted reads with=
 no matching mid
      CVE-2026-99495: s390/zcrypt: Fix and improve zcrypt reply message ver=
ification checks
      CVE-2026-99571: nvme-tcp: Validate the queue state under the queue lo=
ck in the address attribute
      CVE-2026-99665: mm/khugepaged: preserve dirty bits when collapsing PT=
E-mapped THPs
      CVE-2026-99679: xfs: refuse a pNFS LAYOUTCOMMIT of a range without bl=
ocks
      CVE-2026-99701: mm/ksm: fix userfaultfd protection during merge and u=
nmerge
      CVE-2026-99881: ALSA: ua101: Bound packet copies by the PCM buffer si=
ze
    added commits:
      CIP: Bump version suffix to -cip37 after merge from stable
      arm64: dts: renesas: r9a07g044: Add DMA properties to serial nodes
      spi: rzv2h-rspi: Add suspend/resume support
      ASoC: renesas: rz-ssi: Use generic PCM dmaengine APIs
      ASoC: renesas: rz-ssi: Add pause support
      ASoC: renesas: rz-ssi: Fix playback and capture
      ASoC: renesas: rz-ssi: Drop goto label
      ASoC: renesas: rz-ssi: Drop the & operator in front of function name
      ASoC: renesas: rz-ssi: Drop unnecessary if condition
      ASoC: renesas: rz-ssi: Simplify the logic in rz_ssi_stream_is_play()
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
      dmaengine: sh: rz-dmac: Make channel irq local
      arm64: dts: renesas: rzg3s-smarc-som: Enable I3C
      arm64: dts: renesas: r9a08g045: Move max-frequency to SoC dtsi
      arm64: dts: renesas: r9a08g045: Move interrupt-parent to root node
      arm64: dts: renesas: r9a08g045: Add I3C node
      clk: renesas: r9a08g045: Add I3C clocks and resets
      pinctrl: renesas: rzg2l: Add RZ/G3S support for selecting I3C power s=
ource
      pinctrl: renesas: rzg2l: Unify power source handling
      pinctrl: renesas: rzg2l: Drop defines present in struct rzg2l_hwcfg
      pinctrl: renesas: rzg2l: Generalize power source code
      pinctrl: renesas: rzg2l: Add SD channel POC support for RZ/G3L
      pinctrl: renesas: rzg2l: Use raw_spinlock_irqsave() on power source u=
pdate
      pinctrl: renesas: rzg2l: Use tab instead of spaces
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
      Add SECURITY.md for the CIP kernel

Best regards,
  Nobuhiro

