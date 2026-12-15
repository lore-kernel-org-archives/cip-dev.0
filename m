Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.101625.1797346552747978815
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 06:55:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=FTRg4YxW;
 spf=pass (domain: siemens.com, ip: 52.101.84.29, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NxgEQKHphjeXw1B07oKRpkfuU3zO97naJVzVd5B62UfMcXIFJPqatdj7hJ15D+fU5sr7avJCeB1HY4UfY0FYjoQIbKetqlZM+aZTYfedOZAkYRAVckw5QuInBP6igY4YxEJKfwPMYkP+U6vOP2FWF9wyIbwSHGK1s1P10y0WXY/JZqqYhpmPT5PcPkO4Dl2M0KDFv1yJePupWZzyoFfquU90jpclGP4xJVy6wrlBdnNGSO/eCeaz7dcEIRReZEx5FTSfB5DIE4a8wXypIQvMPFeok60TKsvQtuspPt+z5UW7zA44qfbz0Mb2knCHZ7xvkiT9S0lWuBZvsAVUQk4ujw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jXYOU5jqm3yHJrjgntjPo3zTrwGFiPy0ddChH6B3HU8=;
 b=mEZ64ehgqwq59EsLnkR0LU5NqfxGq9zcQNhlC8FrGWfJOvoAupmM61/ruofS01U71rlLal1AsRcyhkR82yTs3ttSmE22JEB7m+aLrIokeXaCCTW/n0JQmbvsWVWvXjh9Nfw+R0GsPXoTx7n9xoI2p6V4nJh562lX5rGY6+/1plfwXowQ/gh0CFUxEzjVa+K+W/z/QcPCq2ATm3rDthu2kNZZpTMnhNWF2jhsbu+76zQTb6vP2xe13kfafjsZWO0qyZDWOtT7VAqwEAgtnluMBpW8H2e8jGn9WuirEAn5eKbqanylW8aq34jItTGo0ZrMRE1MRXGYJ7eO68gFtCszaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jXYOU5jqm3yHJrjgntjPo3zTrwGFiPy0ddChH6B3HU8=;
 b=FTRg4YxWns+vqHPepAoA/lpGr/DkuWbyGfmWuZur/4NtxOBWOjZsthA/4yXLVT7BNoYYmgZPNCbU904wO4gvUCjhbBy8by7SbVnZlxC6frN2n0l0AT1sZsdyY6KJUA8s72vELMz0ZxHj+a4kODBwH7OrGlFOWZnH4cT3UVXmyU+ihuO/KvTQ+7f4toRtdWzkdRAQD/GnrTpddabI0purHKM0nb3lCMYkxDcVZC3EYVbIMGdvJ+EAxItmFLgeUZsN8gSKuKRovfdssFz7lFKrVCrz3i6q2xTh8icKGP1I8kywTpuSrrduuJCCPWHzobt1i2Is8iWjLgm89ERFD9oqCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB9299.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 14:55:49 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 14:55:49 +0000
Message-ID: <1e4bf790-dd2f-4fee-a090-f31eef6166f2@siemens.com>
Date: Tue, 15 Dec 2026 15:55:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v3 3/9] ci: make the lavacli image
 configurable
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
 <20261214141246.1443907-4-quirin.gylstorff@siemens.com>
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
In-Reply-To: <20261214141246.1443907-4-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0261.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB9299:EE_
X-MS-PublicTrafficType: Email
client-request-id: 69f5b00f-8cf1-40fe-ac2c-8bada495958f
request-id: 8aaeba07-d96e-4f9b-0be8-08df5abb8191
X-MS-Office365-Filtering-Correlation-Id: 8aaeba07-d96e-4f9b-0be8-08df5abb8191
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|55112099003|261022105027099003|261021123027099003|10067099003|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261022115727099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: FOPEISz8NV2YSZQxEvsFDxcFxIvUUpQlGnZFjVDc+PSM8dOiLnrHq0Rq/S5oZobs7RXTiaA4v7omRxNw3dOHTqIrpv42r0diS0uuma4UEB9U8dPgQSfAkd0o8uFryNFk5YqhTASvLbvfHFtn/IGWYuR0SSdeaIMiX0gnEiDZfo2vrY43cjrYG2UaOaGZ4l9smB/ZL9q9C9Q4MBtamTFBNuHPMwRhyXPxyGq8kPucHYyoPy0mUqeO5aUwJSm5La4pQPl573eL/lQPKpTtzyDqRzeFqoYW9nc4S9/3t70HjKel2gsElI3ynG87XJLEU8VPRKrTXKH58mB3J1KtKBKxKSWTGKbWy9JbiAzzrI2nAefvE2PWnUwDCdFPZnXusRqURjIkrhRbBj06K21Lg8D5yPFkrfwHv/viooSyOgYeuewW2JrM3NsxCf3UkS60B1TMwoDrk59F9uIkFVj+GTo6y5QEkOht3KvvraEc1ze3NKSLYYKXlZhBvbHEzKI+dpdio+Br9A4LSJIp/DUvO4mmSvsysCc+7APpRt0p3EhbZP9B6/eBYSkrWyoH0ZNAhGlPBIJl2pfsv7rnmKXILma07IRiLpqxODyK+le8C+zp1SgZ1mermEFPMQU+o8CC9nLx9EAdmQJ/mTJeQUfo4I7Kbp8m0T9OSehIHoxNM9YRv2Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(261022105027099003)(261021123027099003)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261022115727099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L2RvSzFEeVlaZ2ZGaGN6bVpEbzhwUmY2NHlvNEE2eCtBQ2FVU0puM3Q1SVBy?=
 =?utf-8?B?cit4T3JLZnRKWXBRaURWeWZVaWdmcG9va3BCeFUyQzZYWjA4VEJHNE5IaTJG?=
 =?utf-8?B?d0p0bzBCNkxldkxSV2owR0k2R0JBdlE3ZlFmcHBpSzZWeDNtYUdSVXYzdVZl?=
 =?utf-8?B?SStZL2EvSmFwbXlTRUN6VnNXMTVMeDFnQWFqREc5UzJuZnRFemdiVHhhUTJV?=
 =?utf-8?B?NVN6QkRzVWxmV2U3eEVseTdWK3ArbXBrV1FsSklGbjMrVHlZS1prYkwxY2hq?=
 =?utf-8?B?VllDSVJQZmViK3lxMVdVdHRQS1hUNVVaQzVmVUNQbXR0QzgrQXpNcDkzWTZS?=
 =?utf-8?B?KzE3aHYrZGVySytTY3o2ejJHbGlSZXRUU1BwQXpBUlhmRTl2VGwwbEJybXVN?=
 =?utf-8?B?RytBeWlWUkNScGU0NkJLbWJ2SzBiQnczM3U1S3lYaWlkWVlrb3VMelZkU3Jr?=
 =?utf-8?B?cmpEVXpOZksranNZZWNXK0p0Z2dOeWo2djE3U3ZnMjUxMkREb2txcDBTNjJO?=
 =?utf-8?B?RWF6TWc5RUxBTFBnY0p2NHpxQU14QmMvc210dmRBYTF5NmNlVEkzVUdOeHVK?=
 =?utf-8?B?bjVEekJOYnBMUVZYYUFYZjJ5NDNyOUNsWTVzNmNqNk5IUFlDS3pObjhnNEZr?=
 =?utf-8?B?L3BwS1p4d0ZoR2xmYUc4bjdZK3d4MGJsdzJ2M2orSDFGb0lSTHhENURoTzJU?=
 =?utf-8?B?eVRoT1dTRWxVd2ptbzRxUnpiOXdxOHVCbzZIb0Z5ak9hMStUZFJJeUxuZG1s?=
 =?utf-8?B?WjhmblRldGdVajB3US9ObVNnY2Nvb0p6eDZZV3REaUNya0w1Y1A5V3lrWTZo?=
 =?utf-8?B?Z0cyWFdjeC9CRnhJTFNpRldoQXRBQ05GYkxsZWhtbXFaZy92bVN6RkNpM3Ji?=
 =?utf-8?B?eEQzMWc5ZHdTL05iSTE0Qlg2Q3EwS2VzeUt1bzk0ZjFSbVQwL1FkbmdDaGND?=
 =?utf-8?B?eW9IdTRqZVpmand3NlYzYXd6eHZDUFVqUEUwSVFRNWtKVzh0NkRrLzdZSXhJ?=
 =?utf-8?B?em56MXkvRFI2OTNXT2F0TnlJNUJJUDZRZWROQ2g4VU9XRmFUYmRMVnFtME56?=
 =?utf-8?B?Tm1UMnBEaGNiaW5oMU9DOVJBV2Nhc01xRzcvdFk2Njh1RlJXN1ExL2t2NnJU?=
 =?utf-8?B?TmZ4VW10Um1nMGxaRE5nSWUxeVhHN05yc3BnenNDTUlhTXNBc2J1RzA0bzEv?=
 =?utf-8?B?c2xoaW40TmV2a3hnWkM1bnlIekhBQjlpaC96NXRCeTRNenFHK3ppdkVLUVZV?=
 =?utf-8?B?Z2UwQmlobWdGdlFTZEVZRTc2UTZLOWlvV1IvVXlNdE1QWnBDbkVJNG91YzBN?=
 =?utf-8?B?cXR4cmYvcnFrMURvQ1J1bG9ia3dETEpLWnhlam1HTmdMbmozOFJSK1E2U29q?=
 =?utf-8?B?RjlUOC9uM2wveHM4YS9vYWQ2ZlZvODJuV2hNOWdrVGU4RjRkakJNVjdtSjRB?=
 =?utf-8?B?SmtsNWZpWDZqekszV0FLMEpyQ201L0Q3bW9rZGM5b2RqUHFjc1V6VmZwWCsr?=
 =?utf-8?B?OUV2dW1WU0Yvc1kvVzY2RW5qbkJ0WHNmVWNNem93UnY5R0tiSUNsRm1BeWJr?=
 =?utf-8?B?M0dlRDJMa045SjM1RGtPR3NHOXNUR1VMV2RVYXQvSmE4UzVyMWkzcng1R1Nt?=
 =?utf-8?B?MCtORmZpVlZKeUR1ZzNYa2s0MjhsUHB3ZFRySUdocWdlSnFzOWI1N0g5akcr?=
 =?utf-8?B?emFLeEE1RTlGMTJOWXpRUGJhcVEyK3U2NnBnMjJZT2dvSldjRlVudC8xeVVX?=
 =?utf-8?B?WHQ4Rmt0a2NwTVNKTFQxYkF3cG1rWWRKeHI4Z0lFbUE2VVNBeDU3eEZUSVJG?=
 =?utf-8?B?cXBubnNBdlVwZE5IWDhCVnlXUW9LUkdBWGgwT3ZXcVpJb0E0UFo1Tk5DZkJ3?=
 =?utf-8?B?ZytmWmtKZnkvdmRZNXYyVnllQnZIM0w4SEFvY1Nta0IwU0pndXhSdmxjdmdx?=
 =?utf-8?B?cjlIOHh0cVBtYlkxYTBSSVRWQlg5c09lbnQ0dnlSWGxyOUR1M2xsRHJrbERl?=
 =?utf-8?B?WlBFYXJxNHJINEpXWWoxcU5JcXJOMFNEeitEeGhkakl2UHZyV01wRjR6emRY?=
 =?utf-8?B?TWZkNWlyb1ZpcG1VK1pVa2NPemp3SlYwY3g0Rk16T0Q1Z2dMQ21xYm9IT2ZJ?=
 =?utf-8?B?NXduSEtUc1dsdGQ4R0R4clkxbFpUN1U2cW44OWYxMXNob3VES21ZdHhIN2Zm?=
 =?utf-8?B?WmpGSHNqcG9semFBMVlLZkdYcXN5eVIzeFlkdXhWNHFZUUhHekdsWm5UMytq?=
 =?utf-8?B?YzJ2Vk1PYnh3V0xuRng0ODRSSVJtV3gxbWR2VXgvRDFzamFGbnNXYzRHOW1R?=
 =?utf-8?B?Q1F0S1lwaEtkMmpIbFIzSUw5VFBMZWpmQzZTbEk2VnJkWXVEL2VYdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8aaeba07-d96e-4f9b-0be8-08df5abb8191
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:55:48.9890
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iHw8zR/AHei9ScyIsKP0+pV4q9mittumBA6tOAc6kwZhCsGfJOhQz/Cdv+UqehnZWpxwNL3n7X7h1kc4uVpnWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB9299
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 14:56:00 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25410

On 14.12.26 15:12, Quirin Gylstorff wrote:
> Build and use the lavacli image under LAVACLI_IMAGE:LAVACLI_TAG. They
> default to $CI_REGISTRY_IMAGE/lavacli and "latest". A branch that
> changes the image can then publish and test it under its own path or
> tag without replacing the image that the other branches use.

Maybe worth to note somewhere that gitlab allows to spawn pipeline with
ad-hoc CI variable values. That would be the way for a contributor to
use those vars (without code patching).

Jan

> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  .gitlab-ci.yml | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
> index bf21e744..b560fc85 100644
> --- a/.gitlab-ci.yml
> +++ b/.gitlab-ci.yml
> @@ -27,6 +27,11 @@ variables:
>    separate_home_partition: disable
>    factory_reset: disable
>    no_kernel: disable
> +  # Repository and tag of the lavacli container image used by the LAVA test
> +  # jobs. Override them to build, push and test an image independently of
> +  # mainline.
> +  LAVACLI_IMAGE: $CI_REGISTRY_IMAGE/lavacli
> +  LAVACLI_TAG: latest
>  
>  stages:
>    - build
> @@ -469,7 +474,7 @@ build:qemu-arm-base-forky:
>  
>  .test-cip-core:
>    stage: test
> -  image: $CI_REGISTRY_IMAGE/lavacli
> +  image: $LAVACLI_IMAGE:$LAVACLI_TAG
>    rules:
>      - if: $CI_COMMIT_TAG
>        when: never
> @@ -957,7 +962,7 @@ lavacli-container:
>    before_script:
>      - echo $CI_REGISTRY_PASSWORD | buildah login -u $CI_REGISTRY_USER --password-stdin $CI_REGISTRY
>    script:
> -    - buildah build -f scripts/Dockerfile.lavacli -t $CI_REGISTRY_IMAGE/lavacli .
> -    - buildah push $CI_REGISTRY_IMAGE/lavacli
> +    - buildah build -f scripts/Dockerfile.lavacli -t $LAVACLI_IMAGE:$LAVACLI_TAG .
> +    - buildah push $LAVACLI_IMAGE:$LAVACLI_TAG
>    rules:
>      - if: '$CI_PIPELINE_SOURCE == "schedule" && $LAVACLI_CONTAINER'


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
