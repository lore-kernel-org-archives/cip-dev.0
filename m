Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11312.1796294976700247206
 for <cip-dev@lists.cip-project.org>;
 Thu, 03 Dec 2026 02:49:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=U3o67jLK;
 spf=pass (domain: siemens.com, ip: 40.107.159.31, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cm/QKfXIoe2kKixgn+E9uD5TGAPDbZMAfBrb9ccPBdm9HsCZlb4yuDHwv2g1fm8mrW5XyS84Tsmz9EHCzbXCAmlIMQqVOXJrInc5MYn+czzvgr6dpEN5VHAQApU1ATpLvI1Q+Q3+/GHmc04lEL47Tm9UjzCH0hl9saYWhwkojwaH63FCwwNbGxl8Su3NTr5Ebcgp4H8lAm8Q/f78qLjdDYP+H1EDO0SH6jqIZYhRaFlQn3B831Sfat2QoImiV1GqSNox4g+RVsZ4Osg4xfkYf7wdsHYwJX3e8JnaKgw0fZZv+zgGdeZu1rNymUgtnSkLaQSaarESGgMNIZED+HXkjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J/EYFoshwLMLu9p+Rdtii9SN5fRGcX9ln/9md2Hml6k=;
 b=GVNzVIZugigMEN508HPZNUmGR3g5cA3MVVAkdwlbP8B/AoVwiT1kHh1qpPU2jAgLbIsmdRkjE08HYlCs4/l1N61nv1dH2SssHtIc1U4SLRG26AxlnzNIjtR1wkaNPuhCFS9xNnr9ag7B80gCsCD8xRpQ3cPB6RfFbeZnJi6DU1L6ull/oOLGynXkYkodd7pLEH1AhE+jAG+C/7LjwrHaN4dyPXRcUpGR9afYCUTQmdBn2eZezrj9b9kFJHo6a/e7qruOm0QnSl4LAMMXSv0A2gRsBfobHtaZL2UIQmsms/YyTrBqVK2R84jSXsW9uwf4ztgr9Z8NuqOI8mO9XzMTHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J/EYFoshwLMLu9p+Rdtii9SN5fRGcX9ln/9md2Hml6k=;
 b=U3o67jLKFzzhfLp1tZhLFY2nISUxOzNQ05bfAdcWQriguA8BxCVp0XUxhauApWqulJF+Okx7LdGOApnhcs/6wwu9DTGGvyrVCEzMV0kHTy7TzoX+tTsLtOUxfY7BA53bf7QVTCYUQuuCKEGuODd+F15zpZ/4L9Efe7yrdfEd9wiC8yQDMWj6V6Q55JSukP30vL6S4Vz+158+rZuAicMkE8wcQtUSE1LohcIut8erADnD2EuacmS8Mkguzbqo0XTrcvbybAF73MRR0CbkhALHqY+Fymrj83rFAQRLGbnli3yWKOuWAM/8FVCQhskqv2DadphXZ2EIvNYMUJre9SUzgw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVSPR10MB392074.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:713::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Thu, 3 Dec 2026
 10:49:32 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 10:49:32 +0000
Message-ID: <1a502070-6c50-4ce7-86e7-a9addd5fa8bf@siemens.com>
Date: Thu, 3 Dec 2026 11:49:31 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev] CIP IRC weekly meeting today on libera.chat
To: Ulrich Hecht <uli@fpond.eu>
Cc: cip-dev <cip-dev@lists.cip-project.org>
References: <25b015f1-5f6e-4793-a63f-e598f22b5c0d@siemens.com>
 <CAODzB9r03qR=fHUnrrcttpwMD+ygJnwB5LXNE6=hBZMLD4=9tA@mail.gmail.com>
 <2110889743.172785.1796289633420@webmail.strato.de>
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
In-Reply-To: <2110889743.172785.1796289633420@webmail.strato.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0411.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVSPR10MB392074:EE_
X-MS-Office365-Filtering-Correlation-Id: eb4651e9-19e4-44d4-39d1-08df512b1d3b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|6133799003|22082099003|55112099003|10067099003|56012099006|261102123227099003|261021121427099003|18002099003;
X-Microsoft-Antispam-Message-Info: +OO5lgZJcZKsl60M3FXouIAKWQTLpDbVnhxcbElAGEmONfHubXf3Jxl6D3yrVfNesTEy9WFpl2Sxjz4nS+mV0dk4wL46HQHbOHgBBneVa1HAs5H3EUmZ284/XHfiLdkrcFhemRh6MCt3bdcNUOYa5J7VY1ND20eU7cZsdzNUymz/y3dvYk3UqGJLNpdOIji55r2Z9tr7smDFDX7scXnQ0FCtO1EPO1EPJT1EC4sBGlK9lh6nUxambLZcLGyW5JD7EmXtQVq2VIz3857kvhN0nKYRLHPVmlUf8HbTswwPEQL1ruD9iZC+6JOtQfdYIJApinO6HoE+5UNezESa3Xr171n3znVaTWQppEoJhGH/tJuljaQ9OIFB5XGhGDQRceQLQW14FV/VF7pmZJzzGRcsQ96Z0X+NwX03/WZyOnRY4s/APjaG73NahQRBDDfceL1CfMTVUow9B7kbqGROVxcWyencHAcz0F4Z+mzYv+PzjJKHV8P26rd0OrY4HhH3A9RO31qyQyGRbwueWLq0KPyPQ+Inh5Enmnn2HbYX6qxZF00uRPwLlKnfVvU+cZjLR0iEHAdR842/y2QNsZECT2FKiUN/A7u9ciF7A3QvbKIBVQpiIst1kP6I7HZQsGsPV9lHXAJFo0ahmOVZ+9IZUI29Ww==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(22082099003)(55112099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0xzckk1YTVyMTVraURZdktvSDFRQWh0dzlRVU1YSjFsODBHTysrMS90cVB4?=
 =?utf-8?B?d1dxUmZXOHRQU1krek5FcnJ0dXpVUCtraWdNQmVQTEJaNm84Y1FwZVVMUXFq?=
 =?utf-8?B?dGN5cExYNk5FYW1tTDlSbzQ3QnVTUnpwcTRDV0hDMDRkeGx1ZFYvemFtWkhw?=
 =?utf-8?B?Z21keHlsU1R6WUoxV0FvVG9MOE8vU3NtUVZINnBGUGpjdWFCUHZadDlMTTZ1?=
 =?utf-8?B?ZXJIWk5UNUxCSVNwRzFuVnJpOStMai9WREpab05vR3RkMHZUVU1MWkNMa05w?=
 =?utf-8?B?REFtemcyQXl5T3Z5ODNEVjhGTHF4a1RycnhZaWUrUWE3UTBtZC9tMGRTb0J1?=
 =?utf-8?B?MWhZZFkweldYN3pSWVNiMkREdUdVZzdFczVneTFia0lNYVBMQ29hL3F4QVJh?=
 =?utf-8?B?dUQyU2orL1doaUpWczJ4OEF6QU1WUG95QlZwTG1uOGUyd0VSZFNJaTViUEJX?=
 =?utf-8?B?ZGpVWWl5WGQvWGU3a0lPeUhqVGdzcVAyVUhIMlltaGVHZHEwMVFaNjZjNnRi?=
 =?utf-8?B?U1d5N1FWb1B5MWpsa2RwN1lTWGNhem5GYk1Sc2czYTVjdHkweG1DNVBGT3dj?=
 =?utf-8?B?NmNZbUhEQWxEeHMzK1RzanplajkwUHhjVTNPMHJRRnY5ZW9sRkVOd3d3TkpU?=
 =?utf-8?B?blYxYkVuMUgvZnRaM25uZ0w4MElRbU5aV1JtaWVsRlNhY3d5SmMvSU9UTGtz?=
 =?utf-8?B?MkU0L2tpMnhNc1ZIZGJpWW1xU2NETWF2QTBMaDdoR0k0cEZnT1JkMk9kR2hK?=
 =?utf-8?B?UnlPTWFTYTU2N3NxN0IrTVFVMHNhYVkxR0p1RnRaWlplYVlKN0w0MjNnVlk3?=
 =?utf-8?B?WDgzamlNekFYNVVOd3ZJMWJNMTBwMWkzT2ZWdmJtSy9yRE5tMWdwa3lPR2Zk?=
 =?utf-8?B?ZW5nZUF0Tk04ZmlXT0FXSkRlRmdrdTg5NHpzTEN2eXBHdmNEek9oUU1SQU81?=
 =?utf-8?B?ZFM4eVpicEpIMEU4eUt0KzlEeGFkaHhEZk8yMXc4LzNzdXp2UVphWnFnbllC?=
 =?utf-8?B?ajYwM2E3L1B6c1ZhZXBMaHk4ZTNSR2RIVUdZRjJYamI4aDlJOTc4NHFiVzZy?=
 =?utf-8?B?QXNvVDIyUTBpMFM5bHRNRW95bUZ6bmFRMlY4SWJ4K2w5c2JuTVh3NjZQVTVS?=
 =?utf-8?B?V3l3OTQyckNKZlRzY1krZHhFdmlwRzlxK01ueERPdS9WNVk1NzloMmFEYTQw?=
 =?utf-8?B?K0tjOEsxMTZiVmpkL2lpLzVidmJVVmVhZkU4WnVJSGlrMEZnT2N4eWlxcFNz?=
 =?utf-8?B?NERFQ2JiUkNSMFBEQ2xMd0t1RVYzejVwdlkwdW43cXFIdUhxdVdTK0pEQ1hX?=
 =?utf-8?B?WElHaHY2eFhOejJ3RTZHR2hxeHpmWTBlOHlHU2V4MGJ2RndlL1VVdUFiTUZT?=
 =?utf-8?B?TDFrdWhPTDM0K0JITWdyS2V5em1UVk05SC9HUlhYbVdKWDA4VWNvaGVtWFFU?=
 =?utf-8?B?YUprM2hBZnZaMVQzUUpZWU5zSldmZFJLUjZSR3NXU1hpQ3BtSVZqTmtaT2Rl?=
 =?utf-8?B?WjI3Q2ZWZWkwMlduMXFKd3B2OHo3TGNYQVExTWpHVTdhc05pbTd6V1FWcEh5?=
 =?utf-8?B?YWI5WGhRSk9FeGR6c1VRM3F6aXBSR0JVRWhRSS9QVEJTbXlkK09BWDZkeW9w?=
 =?utf-8?B?bWRvaDVCZjd2bHAwbWxsSmpSbTN0NUo3MlMydGs4dktFbDZsZ0VGc0pBMDZk?=
 =?utf-8?B?TEtBVEo3Q0tWK3ZMMVR4UkordXI2TDFUSk9Ha05qK1Z0R2dtQW1rL21pTzlr?=
 =?utf-8?B?VGU3VkJ5ZHVsQ0RwWmY5eDhmU1N5T2g3Zitxbm1vOExBMStVd051eDZWaW1p?=
 =?utf-8?B?YjU1NVhCMkgvNS9xY3QxaVBXVFB5eXFia2ZwRjVDaDBKeEtNaDg1c3JkUTIx?=
 =?utf-8?B?T1AxY251U3pLbG9SWHR4eitYV29NQjVVdGZTRFZTRFIra0Vra2ZYMStIV2lx?=
 =?utf-8?B?SXUzYkFIZHdaVTI1YUpDODZNbkY0T3AzaHowa0FURHJCWUZRSzFJL0ZiMk5V?=
 =?utf-8?B?WEdEWjRVY0tBWWdqTERQS3M0Tm1yUkdEVURwL01VS0pjT1BnTEhjUEFzbWE2?=
 =?utf-8?B?N202azBCSExWaHNOc2hlNko4YmJMU0FFUk9scWpYaXhBK0Y1Tml3UmJtUks0?=
 =?utf-8?B?bzFIbThZN2JZOVRraXFMTGFOWVIra1h5UUhFSVQ1MWVJblQ3cDJoK1NPdVFx?=
 =?utf-8?B?VzZkU3NOV3MwWDJHY05RQ3IvZzdDSHZHUlFPQ3dMNmkzVlN6eEh1TzhPQ00x?=
 =?utf-8?B?SjlRTFdjaU8vT3lkWEpYUmVSalB4Z1lyWTRFb2N0RmJxOWxiK0NkYlFwU21r?=
 =?utf-8?B?TENhekU2M0JPeUpmNit4bnFFZWdBM0t2SEQwVVRlQVg3czNUMUlQUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb4651e9-19e4-44d4-39d1-08df512b1d3b
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:49:32.6348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r4wG8orOWzL9Uwnoccwma4lIlvaEjnFvfNTJpu+sLkly5/8AYsdpoCJHhycr2r7XyQA/wSeIW8tk2Zz+Npc8TA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVSPR10MB392074
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 03 Dec 2026 10:49:46 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25294

On 03.12.26 10:20, Ulrich Hecht wrote:
> 
>> On 12/03/2026 9:27 AM CET Masami Ichikawa via cip-dev <masami.ichikawa=miraclelinux.com@lists.cip-project.org> wrote:
>> Sorry, I'll be absent today.
> 
> I won't be able to attend either.
> 
> One question I would have wanted to ask is when the last 4.4 is supposed to be released. Is it this month, i.e. the one I'm working on ATM?
> 

First release: 2017-01-17
EOL: 2027-01

One may expect "mid of January" as EOL, and that would indeed mean two
more releases. Maybe a topic for the TSC round as well.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
