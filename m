Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9726.1798030193309444777
 for <cip-dev@lists.cip-project.org>;
 Wed, 23 Dec 2026 04:49:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=HNYUWT2s;
 spf=pass (domain: siemens.com, ip: 52.101.72.56, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Txr7kHBeHJP5MEji5yz5CEUbQhHcspgkLg3h62EBmrXwgiUKr9E7rR7UYK1dc+1dnbLWC7Snuwsd1EMahyr8LFDY/tiqBZDolsO/x6Yg1ulm0WUx8MxZrD8J6bXeT/x8JrxxboUs6TcbI1pAwRN6lRXKdFFVCCxZ+wB9zVaWWTU0DTpLXVqGkgUFHYCyjiKTp9TWbXxfCNdAiIfRacUeW0NpbL7TCaUGohK0alirz9Gd3zEMsf/83Wr9qLuI2QwymZXy2Aa2q+uYRU0AG7mbpFBr6pKqn3h7HU9CTaXplfjfLH27iU9MV9bJafQMkQAjqLG0aSE+dTIftaE5GqZhUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ct5OPpPH3Dn569lucaGYTspJ8Zm2fuJ6e2z+NDEuFxw=;
 b=W0E8PsFiSt4+b1KVax2TG184yZJ8BULwUhCiFs9Z1uovMpmszkY7BIstuB8uiycly2ojyuRSULfsrCm1phSGQNiXXFHEo778FOhYjzlPr0n2SRH4lEvvSLvAxirhFQUZ0B6FBPEhhgIwkv0lmxdJLxmc8j1Ee7Wn0c518Hl9uVp77Xdj9I0QvZwjStu1glPPc9P8gA3/NGSzDBw0lEFAmstB8SCdYX849u/x09bUYDkaJDsHjQUV7DCyIUtvcvmhCtQp4yU1aHOC/NcmzfMDlZKrINnoRNAEMHFg6v5/EnAzCmshthMKXsoZTYvewiptPbsKdh42JwmE8x4wKCkXYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ct5OPpPH3Dn569lucaGYTspJ8Zm2fuJ6e2z+NDEuFxw=;
 b=HNYUWT2sVVWXHCp9PLYQ2E/Nsvvun+byjeVMjW9xvKralQJAie4ms4u4J+pJMJNKr3VyivGs7TAuzgfv5y3nlF52C/c1vesx/dQjnsD3ODLbCq0Wn9li6z/1cJoj4Nh9FxejcqWhhV2q6t9cQwsuRWy/zd3uY+8zWYiBy7Rvi+rPrSmoRQxQusaSGOQLd79goPpkgzFxI5H0f6CwoEDZ/vKXzXKNCPfnc7DGWwaufo+3MszYfaLaTMtLon7zOOQImDyA9kVz5AFWqXBZQ77zCzwRlYa3eTQ2m0AMsTK9zu6S0cf+GfcrBRz2uaPqBppQ7xL7Czxk3M1rTg12VvmX1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AMDPR10MB992317.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Wed, 23 Dec 2026 12:49:50 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 12:49:50 +0000
Message-ID: <d0f80109-8dc9-4c92-b2ac-a3b747de7e37@siemens.com>
Date: Wed, 23 Dec 2026 13:49:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH] linux-cip: Update to 5.10.276-cip81,
 6.12.122-cip38
To: Gourav Singh <gouravsingh@siemens.com>, cip-dev@lists.cip-project.org
References: <20261223093628.971147-1-gouravsingh@siemens.com>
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
In-Reply-To: <20261223093628.971147-1-gouravsingh@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0228.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e9::9) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AMDPR10MB992317:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1e5bfcb9-a476-4a95-89aa-b374490341ba
request-id: 6097451c-8e6c-4c9f-67c1-08df60f33b67
X-MS-Office365-Filtering-Correlation-Id: 6097451c-8e6c-4c9f-67c1-08df60f33b67
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|6133799003|55112099003|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: MBTd/7ocNrfL0d/CKg2Yw0yWGaHRHLRpW0zYu0fNlTmOJNp8Ep6BpEfKbYsKhc+ZYD0zBJlVI1WUMtePYkxWnta3YR1zVHGkVzSmHxQ91kMoof46RS0IatZ7JFezKdcsI2oh1G2MWLwcaDbPc1mUXm8ZC18KOw20/7gbhZLzghBmUNDEmeqO2AjeZJJ/0ia9Q/IfCFn/pDMNNNtp6+HAFxEGvMCR0mcHMfd2BwgBokFVhGo1yNwH1HF8eZlN4pxHiY0Q437tRCwjiTOlrWVAovEvpzf9QLyWm41CWWcVmZzDGEZ5YWYOJEa/LB1HfWE1RwjUPV52kW2zokYSAj/X9sYqDAd1Rf7deNHjG/AIA2x/e2hqU2yVXlopNXbbfatCxM8NgTSMvs62kOQld31kDjOk2imx1cWO7+PsxB7aDiCOZSXyRcNP8jTAD55PB0MVw8pjo/FlCgCUInobaragEFyfHZ/egpgFsVQbdvfAzxMWjZI+WITEoDYass6WhymX4ZC80frOtTgh07azaphVyphHrvIv2Z9OqUwL3jOCvU/R/U4bK9/1QV3dL81ClZj9fGvECnsiwWvpb3VssYboRx8+u58P8FGmkwYby2f+M4lDcUZQIXhgCUucfevquRy4Z0ZBcsvLREllETPkPsLbgeucYyOprKADtBX7+pP4EOE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(55112099003)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Zi96UzR2d2EzeHV3VDVkbGpGOVlxS0lmUFA5Q0JvZ3pMZlp1dEQrN3RqSEdZ?=
 =?utf-8?B?SUlKMTVYYUkwSm5DVU43SW9jeXBwNmZTVCtDeVUvWGxWTFJEMUx3UW82a0lL?=
 =?utf-8?B?ZzF1cG5FNTducm9VYXJZNGhiVjZKVnFoRmNaSENEdHFvVXFnR3hJY1RBZmho?=
 =?utf-8?B?Q080V3JBT2dZZEpCdGZQQUFUd1daaWlKWmVSV2pqYVZ3Z3VpcHl2UE1EbXFF?=
 =?utf-8?B?VXJzREJxdGt4NytXNWRSS1EvRHFvUXNKOG1JV0FPSHljVkcrWjRjVGs3U1FJ?=
 =?utf-8?B?dXZrT3hJbEhzWE9kSmhOcUM4Vzd3TEZ0eEpOSWdkSUhSNWFyT1ZKdS9tRWph?=
 =?utf-8?B?eTFNOVl0YStVSGpBcm14cERNSk9SSmpaZ0tJdmZCbDNEL2tUZlNrVHJsVGNO?=
 =?utf-8?B?S28rMGZEYmtlZGVzK3h1dS85eXJ2dEszWldHT3JRWWlqUE4rQ2ZaWEhRbnd0?=
 =?utf-8?B?bGNoME01dGFDTUhMSjRtMXY1MVpkYktSMUVWVTVvWWtRanhrYTl0czVyWkEz?=
 =?utf-8?B?c0NOQmlKdyswckRMVEhDdkpKTnlqUkw0N2hYUlJGSE94VzJ2N1h2VG1oWGVO?=
 =?utf-8?B?N3ZSb2loRnpDdmc3dlZXVC8xbjlZRlVPUzBZQVlRd1BrZ3V5VEw3YUtrKzFH?=
 =?utf-8?B?SEVsOXk0SUwwQjAzclhxMytIcjlCRzFiYlhOT09xM2pkOUZ0UWNUVUcrcElF?=
 =?utf-8?B?MlJYN05Vb1lZL0JKdHBpWmM0b3JGUE5ZUlMxVVhiWDZJN1kzQ0wwZVpKN2dY?=
 =?utf-8?B?c2tQbitTY09xTUsxVml6TXVsenZHZzAxdjBUNitlc01hZDlXSmYvcHJQemV2?=
 =?utf-8?B?cWxsMFY4ajFEMjRGNnd0Tng3eWx4MjVQdWNBclh4K2xpNWpiWHFSYWdLUWhC?=
 =?utf-8?B?bDh5ZTd0eXhDNnQvVzh3amxzc1I5MU8xU3V0cWh2ZlR1STNoNDQzNFFPYnhC?=
 =?utf-8?B?MDRxTllFbStBSTJDZmNvTEpxWXlTQ2tJbmJkbS9UMFQ0U1BtZmNHa2lNdkJN?=
 =?utf-8?B?bENRWXZTUWhiY1FpY1Flc1pidGdZaml0bHFMVkg3TjJBM0hzdU9HUFQwWkpw?=
 =?utf-8?B?WmhBR3JzcmZXVzEzeGlBRG05eGtvRnBHVWdkbEFBUXU5a2ZyK0VEZE5oSiti?=
 =?utf-8?B?RXFiaEw0OUI0Y3o1VElWYWd4ZG1PYmpoUDNGRXlhMGZubGRGd2dGVnlqWTA0?=
 =?utf-8?B?cEpPOVlJelNHYSt0RnNhVE96OERYNlJBUTFVN0NQYlpjTys2TFVsWDBJZlpu?=
 =?utf-8?B?SWZrYUNHYm9YV1FqT0NCUnNnQ0x0MTJwTUhNeGVpbGNWNDl6cWUzNDB5Szla?=
 =?utf-8?B?ZnJmUVFPdXVzVnhSYVZJU01jek0xS3NmRnlZTnZJcnpMTmUyVFBUNlpNZmNi?=
 =?utf-8?B?c2w2dlZLS3NPQ09Pd1A1TlQ0TVVXbTk0SUIzeW5rU3ZpUEFVWTMyRTUvcGZI?=
 =?utf-8?B?RG85b0IyTXVnY09iSS9XdTZXUm9qNVdDbUpUNXR2L2c0M2lwdU9aNUtWZ3Vs?=
 =?utf-8?B?R1kzckpxQTFudFFrUXM4N2J0b3lpR1VMdzBHMkExTkFROW55TW1hSEl5TVFs?=
 =?utf-8?B?eHBNSmJRdkJiWU52ZEdNY1JhWUJPNTNEYzA3SXZJRlNVQVdxTTJUVVhlSnc4?=
 =?utf-8?B?YlRVYWlqSFZJd3BoS1cyVlFyeVBWR3Fqd3RvcWhTOHZhSmZyVnRyVC9LRDJ2?=
 =?utf-8?B?eXNKajhpMUxNZ2FNZk5uT09WMzZSR2VTakNNdGdCY2labFF2dWhxZE9lMjdo?=
 =?utf-8?B?MGV4enVpTGh3dDZyUCtMVy96bzltSzJTVHhlUDJrWk5IVzBPdlVJWEpRMSs1?=
 =?utf-8?B?R0o0Tkg3TjJWbGlJQ2tFTStnRllKKysyRTlzNlJydHRSbllWeWF4bWNyNTZu?=
 =?utf-8?B?Zkx3U0xTVGwxbHZRbTVNVHh0WVhqcURKazBBZ0RpRHBkcTVrajNKRzBrOTJL?=
 =?utf-8?B?dk9vQXhZNEUrN2R4dnB2WVJod0xoM3lYM3NMM3poRjJXNEhGUjJqbWcxWU8z?=
 =?utf-8?B?aU1NMU5OVjFwaktKSG9mclJOYWdQY2orVXlNbFRWV3JINWVFdHVPUGZVY2xG?=
 =?utf-8?B?ZzlWdSt0RVNEcTd1WlhldGpURVBVV2Z0dEZmdzF6Vjl1d0srZ2dSWVQ4aVJu?=
 =?utf-8?B?Syt3TTRKa0d1bys4SFVRWkZlUEZESWwyL0lPSGdsZjRMOTlYNmNoM2R6amlF?=
 =?utf-8?B?ckhCd2R1b3U5UC9UZTZwdm9zNFdXNE1rbXYrNi9HNjhoSGViWWlJUW1BdXNE?=
 =?utf-8?B?cUl6Q0cvdXcvSkorQUtNaGwrLy9SdHEzV3RCWFlESUt4Q00zOXlXSFVrdmht?=
 =?utf-8?B?VkQxanRVTkYrTGVCMDcrdDJNenR4dFN3UzY3VTdSTVZaclMvV3FRdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6097451c-8e6c-4c9f-67c1-08df60f33b67
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:49:50.0520
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FOf3wbfKb0SKtSyuJQWH0r+WkuM8Cc50apohZYMEON7WsaNbADVScqJZBCxlNEggnVX3kUKkiBu5o6SVB+RMlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR10MB992317
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 12:50:00 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25486

On 23.12.26 10:36, Gourav Singh wrote:
> Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
> ---
>  recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb             | 1 -
>  recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb             | 1 +
>  ...{linux-cip_5.10.275-cip80.bb => linux-cip_5.10.276-cip81.bb} | 2 +-
>  ...{linux-cip_6.12.120-cip37.bb => linux-cip_6.12.122-cip38.bb} | 2 +-
>  4 files changed, 3 insertions(+), 3 deletions(-)
>  delete mode 120000 recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
>  create mode 120000 recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb
>  rename recipes-kernel/linux/{linux-cip_5.10.275-cip80.bb => linux-cip_5.10.276-cip81.bb} (68%)
>  rename recipes-kernel/linux/{linux-cip_6.12.120-cip37.bb => linux-cip_6.12.122-cip38.bb} (59%)
> 
> diff --git a/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb b/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
> deleted file mode 120000
> index cc6011f..0000000
> --- a/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
> +++ /dev/null
> @@ -1 +0,0 @@
> -linux-cip_6.12.120-cip37.bb
> \ No newline at end of file
> diff --git a/recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb b/recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb
> new file mode 120000
> index 0000000..071b9d2
> --- /dev/null
> +++ b/recipes-kernel/linux/linux-cip-rt_6.12.122-cip38.bb
> @@ -0,0 +1 @@
> +linux-cip_6.12.122-cip38.bb
> \ No newline at end of file
> diff --git a/recipes-kernel/linux/linux-cip_5.10.275-cip80.bb b/recipes-kernel/linux/linux-cip_5.10.276-cip81.bb
> similarity index 68%
> rename from recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
> rename to recipes-kernel/linux/linux-cip_5.10.276-cip81.bb
> index f50b0c5..e480e1f 100644
> --- a/recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
> +++ b/recipes-kernel/linux/linux-cip_5.10.276-cip81.bb
> @@ -11,4 +11,4 @@
> 
>  require linux-cip-release.inc
> 
> -SRC_URI[sha256sum] = "ff914f7cc46f1dea726c32e490c4f246ffb885dc52d94bf49c7e6eb835bb7453"
> +SRC_URI[sha256sum] = "ca0b0acbe6b363fc8bba1b2fc559cb48c8eb56bb1b1b22c288b04103ab6dbc0d"
> diff --git a/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb b/recipes-kernel/linux/linux-cip_6.12.122-cip38.bb
> similarity index 59%
> rename from recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
> rename to recipes-kernel/linux/linux-cip_6.12.122-cip38.bb
> index be528a9..6907638 100644
> --- a/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
> +++ b/recipes-kernel/linux/linux-cip_6.12.122-cip38.bb
> @@ -7,4 +7,4 @@
> 
>  require linux-cip-release.inc
> 
> -SRC_URI[sha256sum] = "ccd4efa9830142f8f9d094ca610f767f39b6b7aaf790ed0565f2f09dcab3911e"
> +SRC_URI[sha256sum] = "f276af263f00f06c15d0b98c445e17352688413e3665db524671c1d99f178f01"
> --
> 2.39.5
> 

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
