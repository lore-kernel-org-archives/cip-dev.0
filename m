Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6864.1797978135707154495
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 14:22:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=D2fuNQAy;
 spf=pass (domain: siemens.com, ip: 52.101.69.39, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QoQfBI+gVZi/90YhR0gizU5flTn0O5Q4RLKJL6Uh/a30yq0VkPuMoGgUHO1a2goUUIvUd9yU0ZlKdefdMA4K49MiYpT1I0V2K0WrLVIn2qSOFIucyOTE0yI/APA2sWG7gLwqcehs7Cpubi2QnbtqLeDMoTmAVGb16p/FwP6YFc4z6DcvcjZmSJu20bWLu8nHn3yfSevugchTwqnF0R1BNE9pF1YjpI5H7udzGnlwm+2UjMGj2ePQxnBzniM+rIDen9Qk+S06vjwBRJ+dw0tDQ/mpvuKkzHq6F7oYAiyYjiHTc4Ge7vqkL6DFvN89l0vwgH1jE2NOhCA2kLuEmz+OjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l358kBHT32ROReem9D4n+yuTxNxVFcD5ZObB9IfEkwo=;
 b=LwlkVNsq8vLggHbgFXD2mLNutDD1UxKcF2BbBgiWT/lSfBEsG70t7BrP04rzVmUyMf1NHmURI3jmOVUTJDWg+qaBNE8BdG9ZmN1Jo7zNZ+cmP3fdnlTmEz2XM9ZyZHE7U62/HUQAdSuQ3E88gcGKO3yM3PK2WEW6LnIojVhJHhHT0TQOiqOwal77nyJPgRRo1E5ayPeYnYDKcfbmlQdWraX3u5Iv9HQX2E8Ey+1y6UUHcD7ZKFEejC6kVrSaK7TlZtnqnQ1K1k1RzG+rxacueETE5jRcdeJpf6JzHdBu5gHG3MpCA4zi8GlEXnC/8ef6hwkoxUWwRB/QlVffacZcxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l358kBHT32ROReem9D4n+yuTxNxVFcD5ZObB9IfEkwo=;
 b=D2fuNQAyRxLTddhXsevv5H4Ed7HK7xGarY5D7b998yNiXLoOQrz0R/8wcYiuYjfE5hv1t6p1wTOS1sKsb22SJHcP0D41hVsC/pWo9m3zaCGCrLsCj3+D3Up/K7MTQMXpNQEcWqieWDlVbrBRTiqqqygYT4kkWLMJu8bt5XJ4ewYaNQgEU87S9CArEiDfBQXcZxCa7t9mIlIZwrjmuerkOG05JLPGdjNB5t6lZ8Rk7hC9niXuO4g9L4WfznDRNkqDZ+Lcc8xJQo/S7ovvQ+9vow94J6kn4+eJ5b+1PHrWtECdF6EuHBXvAmAboFpklw+adWyJqKa3a5fawPoA9xU/Ng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB8PR10MB3768.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 22 Dec 2026 22:22:11 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 22:22:11 +0000
Message-ID: <6f96fe02-dd1f-4b5f-b46f-ab2f8375bf94@siemens.com>
Date: Tue, 22 Dec 2026 23:22:10 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] initramfs-crypt-hook: emit TPM DA lockout metric
To: Sercan Sari <sari.sercan@siemens.com>, cip-dev@lists.cip-project.org
References: <20260930140029.3767397-1-sari.sercan@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 xsFNBGZY+hkBEACkdtFD81AUVtTVX+UEiUFs7ZQPQsdFpzVmr6R3D059f+lzr4Mlg6KKAcNZ
 uNUqthIkgLGWzKugodvkcCK8Wbyw+1vxcl4Lw56WezLsOTfu7oi7Z0vp1XkrLcM0tofTbClW
 xMA964mgUlBT2m/J/ybZd945D0wU57k/smGzDAxkpJgHBrYE/iJWcu46jkGZaLjK4xcMoBWB
 I6hW9Njxx3Ek0fpLO3876bszc8KjcHOulKreK+ezyJ01Hvbx85s68XWN6N2ulLGtk7E/sXlb
 79hylHy5QuU9mZdsRjjRGJb0H9Buzfuz0XrcwOTMJq7e7fbN0QakjivAXsmXim+s5dlKlZjr
 L3ILWte4ah7cGgqc06nFb5jOhnGnZwnKJlpuod3pc/BFaFGtVHvyoRgxJ9tmDZnjzMfu8YrA
 +MVv6muwbHnEAeh/f8e9O+oeouqTBzgcaWTq81IyS56/UD6U5GHet9Pz1MB15nnzVcyZXIoC
 roIhgCUkcl+5m2Z9G56bkiUcFq0IcACzjcRPWvwA09ZbRHXAK/ao/+vPAIMnU6OTx3ejsbHn
 oh6VpHD3tucIt+xA4/l3LlkZMt5FZjFdkZUuAVU6kBAwElNBCYcrrLYZBRkSGPGDGYZmXAW/
 VkNUVTJkRg6MGIeqZmpeoaV2xaIGHBSTDX8+b0c0hT/Bgzjv8QARAQABzSNKYW4gS2lzemth
 IDxqYW4ua2lzemthQHNpZW1lbnMuY29tPsLBlAQTAQoAPhYhBABMZH11cs99cr20+2mdhQqf
 QXvYBQJmWPvXAhsDBQkFo5qABQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEGmdhQqfQXvY
 zPAP/jGiVJ2VgPcRWt2P8FbByfrJJAPCsos+SZpncRi7tl9yTEpS+t57h7myEKPdB3L+kxzg
 K3dt1UhYp4FeIHA3jpJYaFvD7kNZJZ1cU55QXrJI3xu/xfB6VhCs+VAUlt7XhOsOmTQqCpH7
 pRcZ5juxZCOxXG2fTQTQo0gfF5+PQwQYUp0NdTbVox5PTx5RK3KfPqmAJsBKdwEaIkuY9FbM
 9lGg8XBNzD2R/13cCd4hRrZDtyegrtocpBAruVqOZhsMb/h7Wd0TGoJ/zJr3w3WnDM08c+RA
 5LHMbiA29MXq1KxlnsYDfWB8ts3HIJ3ROBvagA20mbOm26ddeFjLdGcBTrzbHbzCReEtN++s
 gZneKsYiueFDTxXjUOJgp8JDdVPM+++axSMo2js8TwVefTfCYt0oWMEqlQqSqgQwIuzpRO6I
 ik7HAFq8fssy2cY8Imofbj77uKz0BNZC/1nGG1OI9cU2jHrqsn1i95KaS6fPu4EN6XP/Gi/O
 0DxND+HEyzVqhUJkvXUhTsOzgzWAvW9BlkKRiVizKM6PLsVm/XmeapGs4ir/U8OzKI+SM3R8
 VMW8eovWgXNUQ9F2vS1dHO8eRn2UqDKBZSo+qCRWLRtsqNzmU4N0zuGqZSaDCvkMwF6kIRkD
 ZkDjjYQtoftPGchLBTUzeUa2gfOr1T4xSQUHhPL8zsFNBGZY+hkBEADb5quW4M0eaWPIjqY6
 aC/vHCmpELmS/HMa5zlA0dWlxCPEjkchN8W4PB+NMOXFEJuKLLFs6+s5/KlNok/kGKg4fITf
 Vcd+BQd/YRks3qFifckU+kxoXpTc2bksTtLuiPkcyFmjBph/BGms35mvOA0OaEO6fQbauiHa
 QnYrgUQM+YD4uFoQOLnWTPmBjccoPuiJDafzLxwj4r+JH4fA/4zzDa5OFbfVq3ieYGqiBrtj
 tBFv5epVvGK1zoQ+Rc+h5+dCWPwC2i3cXTUVf0woepF8mUXFcNhY+Eh8vvh1lxfD35z2CJeY
 txMcA44Lp06kArpWDjGJddd+OTmUkFWeYtAdaCpj/GItuJcQZkaaTeiHqPPrbvXM361rtvaw
 XFUzUlvoW1Sb7/SeE/BtWoxkeZOgsqouXPTjlFLapvLu5g9MPNimjkYqukASq/+e8MMKP+EE
 v3BAFVFGvNE3UlNRh+ppBqBUZiqkzg4q2hfeTjnivgChzXlvfTx9M6BJmuDnYAho4BA6vRh4
 Dr7LYTLIwGjguIuuQcP2ENN+l32nidy154zCEp5/Rv4K8SYdVegrQ7rWiULgDz9VQWo2zAjo
 TgFKg3AE3ujDy4V2VndtkMRYpwwuilCDQ+Bpb5ixfbFyZ4oVGs6F3jhtWN5Uu43FhHSCqUv8
 FCzl44AyGulVYU7hTQARAQABwsF8BBgBCgAmFiEEAExkfXVyz31yvbT7aZ2FCp9Be9gFAmZY
 +hkCGwwFCQWjmoAACgkQaZ2FCp9Be9hN3g/8CdNqlOfBZGCFNZ8Kf4tpRpeN3TGmekGRpohU
 bBMvHYiWW8SvmCgEuBokS+Lx3pyPJQCYZDXLCq47gsLdnhVcQ2ZKNCrr9yhrj6kHxe1Sqv1S
 MhxD8dBqW6CFe/mbiK9wEMDIqys7L0Xy/lgCFxZswlBW3eU2Zacdo0fDzLiJm9I0C9iPZzkJ
 gITjoqsiIi/5c3eCY2s2OENL9VPXiH1GPQfHZ23ouiMf+ojVZ7kycLjz+nFr5A14w/B7uHjz
 uL6tnA+AtGCredDne66LSK3HD0vC7569sZ/j8kGKjlUtC+zm0j03iPI6gi8YeCn9b4F8sLpB
 lBdlqo9BB+uqoM6F8zMfIfDsqjB0r/q7WeJaI8NKfFwNOGPuo93N+WUyBi2yYCXMOgBUifm0
 T6Hbf3SHQpbA56wcKPWJqAC2iFaxNDowcJij9LtEqOlToCMtDBekDwchRvqrWN1mDXLg+av8
 qH4kDzsqKX8zzTzfAWFxrkXA/kFpR3JsMzNmvextkN2kOLCCHkym0zz5Y3vxaYtbXG2wTrqJ
 8WpkWIE8STUhQa9AkezgucXN7r6uSrzW8IQXxBInZwFIyBgM0f/fzyNqzThFT15QMrYUqhhW
 ZffO4PeNJOUYfXdH13A6rbU0y6xE7Okuoa01EqNi9yqyLA8gPgg/DhOpGtK8KokCsdYsTbk=
In-Reply-To: <20260930140029.3767397-1-sari.sercan@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0291.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB8PR10MB3768:EE_
X-MS-PublicTrafficType: Email
client-request-id: 80a8b8a7-246f-4f5f-a1bc-808e01613e69
request-id: c6e01ee0-4430-4439-ba60-08df607a0629
X-MS-Office365-Filtering-Correlation-Id: c6e01ee0-4430-4439-ba60-08df607a0629
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|56012099006|11063799006|261009221227099003|6133799003|261009223027099003|55112099003|22082099003|18002099003|261026140227099003|261102123227099003|261022113327099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261026121527099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: iFdHjZKuaPiTQCjI6D6p1MOc7m2EBKqkncMjruWlynsXOqbCNJrRUS3R0EMaIXof1PJvp+ATVRzP/2AHM1Y/7yQCI2Ju6UybJ03xS9tPpd/8b2B7gUXsAwmD1T1rn2ToWYjtbEUT0k1tIelXrPFh8xmANt21iWoakYp9aGV9cypAck1IjZa8+fedBahTOJ00GKRNBQmTlRZTyHFW73wnDFQmOUpjXfW19QeETsAwitqDpMZQB71csHSpGOv0tUXWoprVD0nvP1pfd9rhUJu4V1k3s+SH4MEcdbstg+TIk9ZdbbVspfo67WWOZtS6I3MA7M4bBKNx6h8393mm1tzlYmgB5TugdqyWauoN5VIfuiGYIjRwhujQxzPk2nlOnRLoHy7coQsg6fu9hUpSpkEc3lyQJs/97mZIUSbtRGJ0HY3kPaZO3H3I1jxzjkEJ6ESNua4QTCDaD38jMHwZP4tCdCOPspi/9ibbTWJ4pxkRNE/N7CHh+gGNTqjQQ2+rnuGY2A8N00oQ3KQyxYOiZbu0l+kIhOcO8xeEqwB9LTqmJvOd2YYSvCkKT/X7j1QPystVJEqzNyXSBCDkIYXnkjyCMGk0EOoDqyAuDgZTDKguWTjWZLxJsCVOrqhHB9dAbxUVlrkdD14HfLkRdYMXowdonqrhM+KqvTRynVlefziF1lA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(261009221227099003)(6133799003)(261009223027099003)(55112099003)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261022113327099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dFRuUlNhMXVVbVh3dWlib1liSmxVbjg0TFdNYmlDczA1dkpINmpUUEhGaDdN?=
 =?utf-8?B?L1MzQll3N0loWHhsbkNmYW96MnpIV2szTk9iVlZTb01EdHd4bnNDNWw1Z0JB?=
 =?utf-8?B?WFB4c0xEMGF3WlBxcWNHOEFvYXFscENvVHJyRWN3SWJUbGluU2tZRUJQR3ly?=
 =?utf-8?B?TXhNOHhhRGRmVnhzUWt5UmNqMXNyT1dERGg3SUtjNXl1YjRsaU0vZnpvODVr?=
 =?utf-8?B?VEY0WUNONkNXSlUzNkZYd3VYMk5FT0N5RlBKcWF5aEtrSXFkdVVjMmNlQld1?=
 =?utf-8?B?UkxQUXVIZld5WktCejhmcnQ4ekJMMFBkSzJaWERZWlNWeWg2eFZRWXkyL1VE?=
 =?utf-8?B?cy9Gb3h6T0k5MDlUQ1UvOHhpTy92KytBWnk5QWw1Mkk5Vkx5RFQ4TXhndHYv?=
 =?utf-8?B?OHFodkk4NHd6Z0FlbkMxZkdOd2VMWHRDd2NIU1NDQUViZUJLeDdRSlZwUmdj?=
 =?utf-8?B?akdQR3lSRWlxWjdVNFdiVk0rR3lIRWhzTjE2UnNCTThscVpHbzRPbWZRekZt?=
 =?utf-8?B?TFZvdTB1TDJ6eDFxNWV6UXpRcHk1c2dKczdESllSVzVaK0J6WWRDbHdaNVJy?=
 =?utf-8?B?ZHhHeW9nQytmK0FUb0h2NHFPVmVJY01janNMWjE1RURmeEVWcEsyY0NvbW50?=
 =?utf-8?B?bFU4QnRaaVdxUXJkbHZzZnpEV2hLMzRHa0FHL2YxZWphcVdVbUFXZEV6SzNZ?=
 =?utf-8?B?VUlBbWlJbWthVjRISDZxUEx0UE5IVGtUWVRYK2UxbGwweTBWT2pFZEdEcGt5?=
 =?utf-8?B?dTlxOTlCMm0xUGppKzkxeEIxRlQweHlINkpBQlFnN0ZHUTh5czdDKy9ZTGhi?=
 =?utf-8?B?VzBtRmxvVUVTbDNRbldKSXAwZ3RxRjdvSTJoUDlCTDB2TFd0U1dYSjFmMWVH?=
 =?utf-8?B?Y29hN2pGWndGbUllUzArb2hmWTl2T3U2VjB4TmYvUTVwSXU4Z2tmWlNLRHRm?=
 =?utf-8?B?SFBmMi9qWVJ2RzhNWGU0d3hnUlN6Y2QyY0RObTEwb0dZNDY3NUJJZ0hnNmpV?=
 =?utf-8?B?YU1XVzRxSlZYUzhXTVVVU3JKZTFLVzI0aVQ4L2RGaXAxNnpRZ21ibXg5Y1hF?=
 =?utf-8?B?NGVEOGN3YmNBUkRGR3VHVzVPWFhvRGNwWTVzQ09rcGdiNFhrWjU1Y0ZCZzcz?=
 =?utf-8?B?WXl3ZjFab1hscGg0emxsTUZpV2sxSHVYamY2L2gxcHR6VU1PV3RrR2hsZHF0?=
 =?utf-8?B?eDRPOU9pR0dBSjYzY0V1YXZkQWRaN3dZZ0E1Y2ZUOThlZU1JL2pHVjBVWWZN?=
 =?utf-8?B?TThxUW5VRFFHclA2L1ovY2xBVjdyWk9nVXF0c3cwL0FQT2pBdGRjekNJYnpt?=
 =?utf-8?B?NHg1WXg2UG5aSjVDaFFmMkIweW5naVlJOHpMKzBFMml1eFFuNmlCVk1PTDE3?=
 =?utf-8?B?ajM3eEhjeFdMc2pHL3hyYkRxd1FZQVFBS1kvYmxtY2tRQzFCelZRT3VIYzRI?=
 =?utf-8?B?OGxaT08vazhkK0dmY2U4YWtEWHdoOTJkQ1FEZTd2RDZUTkpQL0thSHBZNXV6?=
 =?utf-8?B?aUhNS1dLdHJOZ3QyeGIyNUduQUFvWmdld0lBSHdHcmtId3l4YTdZMXdVYU11?=
 =?utf-8?B?NnhuanhNQ1pCSDNCRDBNMnM2OXZVU09URG5LcFJWS2NIdWk3dWJBaC9rZ3hm?=
 =?utf-8?B?aXZ6ZDZzNVU4YXo5TFh6bkZ0LzBTdkY5dVArOGM5R0F0ZUZ4WFdGR01yeEVv?=
 =?utf-8?B?SkxQVlJ4bVVPN285enQzWnErbld4QzEyRDhhaVJVZmNCY3BPOHllOUZDem4r?=
 =?utf-8?B?ZUZ3RlZTNTNnd1ZrQ0J1cWxmSE1PVUtsRnpERWVvbGlPMTdIbkExWmhoZnp3?=
 =?utf-8?B?STd3cC9VbVgxQkh1bnFmRlFqS0ZxNkFpeDdVWkdvYmt0blJwUm8yN3NXUGxp?=
 =?utf-8?B?UWh4d1NRN3VqSXZtalg0UXdWaGtuRnNmWnNWMUdMRE95aXNpODN5ZXUzZU9y?=
 =?utf-8?B?WWhWNmpLQVFBUXV5SVhHL1pEVXdsZUNuWUU1ejBqN2lXOWlmRFc1MzRRUC9S?=
 =?utf-8?B?SWFwTWlEeWw1QXVTbWJoVXVWR1F4RHBWZzBFNk5UL3lKNUgzV0F3NkNvVG1S?=
 =?utf-8?B?dCtQRWRTZHQ2T2Myb3lRRmdiQVQ3Y2VOeFRwRHdWSDVGbUVDbTlNT2pkNGRm?=
 =?utf-8?B?UEFCSmZDZEhVRnhlRnFYNXZxN0FLWXBDOXN3dUsrRmpoTHRaeUU1dFVseEo0?=
 =?utf-8?B?RWc1S256aGZFUFVEdWZjM0FETFVpWWFLMURsR0xCUWhERVJ0eFNQRG50dzVT?=
 =?utf-8?B?UGVBNEQvTXBDMTMvOFdSSWtrTDZBUGZhNE56VkRiWGg5TFlsd3dwd01Kc3d1?=
 =?utf-8?B?TWpOaDRSQitHV3hJbnJaZnNXSDExMTZ6YzVtREF2ak52VXV3TlhmQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6e01ee0-4430-4439-ba60-08df607a0629
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:22:11.6693
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6M5JI2wY/kJHAEplrTAB44EPCsmbcvdY+0XyCVPakApt1b2yf5aWUtedjpOTg/vv6Rpp//OE4o3wQ69rH7/alQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3768
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 22:22:21 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25482

On 30.09.26 16:00, Sercan Sari wrote:
> The TPM dictionary-attack (DA) lockout counter increments on unclean
> shutdowns and failed unlock attempts, and eventually locks the TPM.
> Its trajectory cannot be observed from the running system without
> querying the TPM again.
> 
> After each unlock attempt, when the lockout counter is non-zero, emit
> the DA counters (lockoutCounter, maxAuthFail, lockoutInterval,
> inLockout) as a single 'tpm-da:' key=value line to /dev/kmsg, so a
> rootfs service can track them via journald without touching the TPM.
> The metric is emitted on both the success and the failure path, so a
> lockout is still reported before the hook panics.
> 
> Signed-off-by: Sercan Sari <sari.sercan@siemens.com>
> ---
> Changes since v1:
> - Emit only when the lockout counter is non-zero, to keep the healthy
>   case silent.
> - Emit at most once per TPM device instead of once per unlocked
>   partition.
> - Pass the capability dump to tpm2_da_prop as an argument instead of a
>   global, and fold the former tpm2_read_da helper into the caller.
> 

Sorry, this one was missed again because it lacks a proper tag
("[isar-cip-core]") and was therefore not visible in patchwork.

>  .../files/encrypt_partition.clevis.script     |  2 ++
>  .../files/encrypt_partition.systemd.script    |  2 ++
>  .../initramfs-crypt-hook/files/tpm2_functions | 21 +++++++++++++++++++
>  .../files/tpm2_functions.buster               |  5 +++++

You should bump the recipe version as well.

>  4 files changed, 30 insertions(+)
> 
> diff --git a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
> index ceeacd1..e473dfb 100644
> --- a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
> +++ b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
> @@ -16,8 +16,10 @@ open_tpm2_partition() {
>  	tpm_device="$3"
>  	if ! TPM2TOOLS_TCTI="device:$tpm_device" usr/bin/clevis luks unlock -n "$crypt_mount_name" \
>  		 -d "$partition_device"; then
> +		tpm2_report_da_metric
>  		panic "Can't decrypt '$partition_device' !"
>  	fi
> +	tpm2_report_da_metric
>  }
>  
>  enroll_tpm2_token() {
> diff --git a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
> index 94346a8..40eeb4d 100644
> --- a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
> +++ b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
> @@ -15,8 +15,10 @@ open_tpm2_partition() {
>  	tpm_device="$3"
>  	if ! /usr/lib/systemd/systemd-cryptsetup attach "$crypt_mount_name" \
>  		 "$partition_device" - tpm2-device="$tpm_device"; then
> +		tpm2_report_da_metric
>  		panic "Can't decrypt '$partition_device' !"
>  	fi
> +	tpm2_report_da_metric
>  }
>  
>  enroll_tpm2_token() {
> diff --git a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
> index 1c6bbff..d88da5b 100644
> --- a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
> +++ b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
> @@ -65,3 +65,24 @@ tpm2_key_get() {
>  tpm2_key_del() {
>  	tpm2_evictcontrol -C o -c "$TPM2_HANDLE"
>  }
> +
> +# Extract a TPM2_PT_<name> property value from the capability dump in $2
> +tpm2_da_prop() {
> +	echo "$2" | awk -v k="TPM2_PT_$1:" '
> +		$1 == k { if (NF > 1) { print $NF; exit } f = 1; next }
> +		f && /0x/ { print $NF; exit }'
> +}
> +
> +# Emit the DA counters to the kernel log when the lockout counter is non-zero, once per TPM device.
> +tpm2_report_da_metric() {
> +	case " $tpm2_da_reported " in *" $tpm_device "*) return ;; esac

Unrolling this line would make the code more readable.
tpm2_report_da_metric currently suggests to unconditionally run completely.

case " $tpm_device " in
    " $tpm2_da_reported ")
        return ;;
esac

> +	da="$(tpm2_getcap -T "device:${tpm_device}" properties-variable 2>/dev/null)"
> +	da_counter="$(tpm2_da_prop LOCKOUT_COUNTER "$da")"
> +	case "$da_counter" in ""|0x0|0) return ;; esac

Same here.

> +	tpm2_da_reported="$tpm2_da_reported $tpm_device"
> +	da_maxfail="$(tpm2_da_prop MAX_AUTH_FAIL "$da")"
> +	da_interval="$(tpm2_da_prop LOCKOUT_INTERVAL "$da")"
> +	da_inlockout="$(echo "$da" | sed -n 's/.*inLockout:[[:space:]]*\([0-9]\).*/\1/p')"
> +	echo "tpm-da: counter=${da_counter} maxfail=${da_maxfail:-?} interval=${da_interval:-?} inlockout=${da_inlockout:-?}" \
> +		> /dev/kmsg 2>/dev/null || true
> +}
> diff --git a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
> index 453ba97..09338ef 100644
> --- a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
> +++ b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
> @@ -22,3 +22,8 @@ tpm2_key_get() {
>  
>  tpm2_key_del() {
>  }
> +
> +# tpm2_getcap is not in the buster initramfs, so no DA metric is emitted.
> +tpm2_report_da_metric() {
> +	:
> +}

Note that this will probably need porting to
https://gitlab.com/cip-playground/embedded-dracut-modules as well,
latest when support for it is merged into isar-cip-core.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
