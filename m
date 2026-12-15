Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.101571.1797346270859642878
 for <cip-dev@lists.cip-project.org>;
 Tue, 15 Dec 2026 06:51:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=TF5M49wN;
 spf=pass (domain: siemens.com, ip: 40.107.162.19, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rn8iSP89vuxOrVVXbN7k2QRqkrvQ4HVLE5j1ifEVXMiqyedCYOhKkw44OvihDpOLauF/L0rA5AL474oq9YggDb/NUNqh6mKI+14oZvARnZVvvyVAiOm7x7ekVnZLoRnCaChHoMSXHiyaJpXNbGbuvLiRDeUjrkQAsBv7XXQRS2N5yNZTL28EgJW+k+pBZcsf8yZku7mZBgayg0UYjfT55a+LGj8E2ZVxJb2RrHefrWWCowRFiZzNM0T2Y/I/Hz7BLJye1mOBpzXiSzYvx7+CoM0RS8mj774E6k/+A5cX2i1aqAVcLKSU/Lh+AC41vtYabGorrBO007n+7kTnWUf//A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=krohxBGJwCDQZfprfmzwuPMlYG28dg6SEov9K5vta+w=;
 b=vrf1Uur0ERTVOhnqm4c/9FX2RdPEIZuh1nMhOCp00wcQ9WYp6MuObIHo46QvkBca+eHwtWorkfH5TXHIDBlkHDOSp+MS1iisLll+cJhoi2edmpqoAR2j71eiQ6TIq4g6aippMyM04xawiH+pnHGBk+U3V8nNuvc4wzft8aRQweoy6jgjB+5iD9zHsaotwgA3iuV9sr2yiVTYqMGatFvdzEavmuN9PVGotqg9NigDugM/g+B7iLzcxa8Oxllckol5UcGHc2SVpsOY1U2l4QVm5+WWuQm+8ZwDNWuS++YYBLVqRjhwJHnK0NpjUfAtemm0UdYIs3idyOShVzyTQ0Qm4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=krohxBGJwCDQZfprfmzwuPMlYG28dg6SEov9K5vta+w=;
 b=TF5M49wNItLQzcfXE8DXSxbQiJHrshEo6TCBsHlTJJYgWGrCJJS1Gpg3zQ9O/BZOZtswQnGdt/p85p6ui//VSw47hiUVAqDv6S5ZuWi9ozos/bPg9/o2xZOXrcOwwJ+DRHxG0NJIUHfcV6KuQS+eXgcN9U2uahELXp7JNX/YnFOlMgn5rN+UAuCI+7Oc9MeGpEyp74FSnlb6znONtPTrrxEyQUMefDl9ZjE9QwqWn2W9rJkQiafNpsJcloUDoHsyiAPr4RPCg/n6F/HL20yc2erzK6/VfP4vJIp5Lmf/XUqvr0G7p9kgr0T5s7ygI2DnFKV6Nks5sdPI70BRpQ92PA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB9299.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 14:51:07 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 14:51:07 +0000
Message-ID: <16f5d202-ab48-463b-80e7-86f2165ecc4a@siemens.com>
Date: Tue, 15 Dec 2026 15:51:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v3] initramfs-factory-reset: use 1M block
 size for wipe and show progress
To: Badrikesh Prusty <badrikesh.prusty@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: quirin.gylstorff@siemens.com
References: <20261215072236.661145-1-badrikesh.prusty@siemens.com>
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
In-Reply-To: <20261215072236.661145-1-badrikesh.prusty@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0258.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::12) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB9299:EE_
X-MS-PublicTrafficType: Email
client-request-id: 34b12606-9643-4fa4-8881-090331fc01eb
request-id: e73cd305-1f6b-4dae-ed84-08df5abad9ba
X-MS-Office365-Filtering-Correlation-Id: e73cd305-1f6b-4dae-ed84-08df5abad9ba
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|55112099003|261022105027099003|261021123027099003|10067099003|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 5iVd3GjBIO34KewPQEQAu4PHReyIZrbbjgEmi0VfgyZFNsHScEuzVYhFuH+3MUnOd2qwtiUGCZb1C0iQbWuvWhZ//tvYmomk7KE/YkVMpqykzxVVuyOtQ1s73EJ0LUq1eatLbRHOkpWGPgmFgMQMngVsmE3MPYmscBktoXaPOR35dnpkGcfAc2TMWeGUPyKLaCHo4mEyddClOKkgoDhHDYtJwFQdLIR5+Kd9Rcc4y+IFmk8LikrtpNNG9ZN8ZiSs+l46nZAR2ExsWY275TpGVXdeXfD0j5g15Olifbf84o1LTxKsgls9bEnR//lELf1bg9Df1eI/7tu89PAIDfLWMDUo4jTuUwj4ESDtKBfkmejk3RXbbOiv/jsMsoQN1yGg7XqXsBMsrM7mOziTx2yz/6gXZJ6QjaJLk+R2HmI/350O+p5sngGbrbxYBbEgZt+m8TpR0AsjHzhWTUkAlF6EcHE9dsWoI87SHLlP7KqBfIp1g+WA/BZvkq9SLbdaqwz2RfJkP+QM3rRKycX3luU0qdoPbiYHIi53dAjag3ZUIvesOfkXwRfDAf63rCfJgoSIgYhI1gv3Fcj96YmhhFlCdICy+anVNNauQCy6aAfZuxMrcCpeV7Cr+4J2PoLDZH2N++xxIsvHbduRAf3SHfyj4hnkedPw4Yqw/lr7E/+yJMI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(261022105027099003)(261021123027099003)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0s4clo4bEMzTlRBNUdwdGNrWVFkZnJOZlc5eE83b1I3ZVRZWjNOL3JyLzZv?=
 =?utf-8?B?WmlkT3FRRlE3Q085bzVHS0JJQks1UmhGbkRCbWdINm90MnYxejRyS1hTTjVw?=
 =?utf-8?B?Qk5DbzlLK0JQZk51L1pWWjdnWTMrclBvWHIyRUZNd3FCeVlPamFmVndyeWsx?=
 =?utf-8?B?K1hiS0FFZ2FqKzJEcklUOWhudkZPUU1oQ1ErN3llZXlaQkJzdHlydm5KWUFB?=
 =?utf-8?B?YXRxL1p5QytkNm8rR21wU0pKZWlTWDZlMHY2Q2hBcG1ZczNwNFdTWXFWaFho?=
 =?utf-8?B?dmhtZ0N3bVNPTzdBVCs3THJ3S2U0bzdBUThrN1U3TlVzZmFDWitXSUtVaDdN?=
 =?utf-8?B?cnd3dkU0bzJyRENoeE54TVRrMUs4alo1ckZIdS9CY0hZMjVTekpPYVZDckVU?=
 =?utf-8?B?WHY0eEcvRWZlTGhDdDFZQ1c0TzJZWDdBeitHTUZaYkNEaXJ2R21yNSsxc0JI?=
 =?utf-8?B?T294bHFETEZhdnBOblN3TTBxSTBtUTh3WHdVVHY3L3JSVTBmMTRvdzVFdFEy?=
 =?utf-8?B?bVlHVERONWxUNUhwMllGdTc5SUVTbFR3TEkwNTE1dGd1S1MzV1psRndtaEF6?=
 =?utf-8?B?V0luUy92cWNHU3FaQkxmVmlwOUE0ZzVKYjMwMU9yZSthY1gxYVhtd3Mvcm1N?=
 =?utf-8?B?Ym1aSkNCMXdESkhKRFdMV3BOdUV6cVU4T3JuY1N4aHhWR3I5UjFUWHBmbkxn?=
 =?utf-8?B?and3WjJLRWZ3cmlkUWxjOGMrRE9iSWdrUVQ4Zmd4WkdHZUxkWm1oZktmTEZY?=
 =?utf-8?B?Uk55THZKaDhETlgwUFpqU3NCajAyc0VhRHN1ME1KKzBIN3FPWjVmSXJKUGZT?=
 =?utf-8?B?czFaVXhVaHppVUwyYm5BL21JMW41RWRFU2lzOVQzWCsvV3llM3ZxVkcyNXEw?=
 =?utf-8?B?Rm9ZNEc3OVp4bGpBVWhGUk4zZmtIUnZ0R1BqK2Z6MU9aQ045NEhSbDRCSEVO?=
 =?utf-8?B?TCthaHBlN0ViQkJDWVc4QkxDM3NlbEtPN1ROQ2pEWHlNRngvT0M0dE5lSnVP?=
 =?utf-8?B?VlA2OWI0b2tvN1lQQWY3UGNkZjIxSm1oNm5KUEFzNHdVYnRqb2xUVzFXcUkr?=
 =?utf-8?B?NStvSi9QRFpxYWlNZldBVGlEaUhXbFc3YTRTSzdLckNoTjRtaEEzQ3k2V1A5?=
 =?utf-8?B?ckdaWlVsSXByK24rR0h6M3dFLzdlOTVjZ0FJK2s4T2JES3VJZFZjbmdZTkdT?=
 =?utf-8?B?bWdZVnVjY0FveU1zT2dqVWw1dmxBQkRPTUEvQ1hwejk1ZUYzQVZHVGU3RS9J?=
 =?utf-8?B?czIwSkJRZlp3YTVSS0txbEdqR1Rjcjc4dFl0SkY3bUVWTUhvTjRBV3hjb2FZ?=
 =?utf-8?B?ZXg0d1JuWGtzL1N0Q1hOYWhzRXFRQ1l3d09wcjNvOVlMcW5vY1pFdHRzRmxp?=
 =?utf-8?B?YS9sUnM1WERURlV6TzdYUGc3NGlZZmFZaUYzTkhrS05tODErd1FyOFg1RWVX?=
 =?utf-8?B?cnh3ZFRwQm9RVEVmak5XUEJaWUxuNEZvZ0V6Y21TLzkwNHorZmVsYXZYNVlx?=
 =?utf-8?B?RDhlSW84NGJmdmdpUW0yRnlrK3BGZ1dQazRjRDNWcHN4RFJkbCtwb0JVbkYz?=
 =?utf-8?B?VnppUFZpZEk2aVlYZExXWGpQSXJ0MGNLL0UySDdzUkl3SzdCU0hOek0wR3pE?=
 =?utf-8?B?TEFNbGJqSXFqUzk2RjVSa3NZbS9zd0ltT2k1M0pMTExjaTZxeFoxVG9TVzQ0?=
 =?utf-8?B?SkFSZGY0a3ZjbjJHb3ViQ1orUHFTdnQ1c0NrYUk1TW5BN1F2dURrcG9ML2hr?=
 =?utf-8?B?L3AwNDY2aDA5V3ZnR1QxVEpMZUNvNnl5YksvbG42bXljYmhza0pFOHVpeWxm?=
 =?utf-8?B?Z0pKdGtVbEl6VXh1U1E1VzRWenpWV1ZVTXdFVitQWW15L3hrd3BpbU1FazFz?=
 =?utf-8?B?bEVQMmY0Zk5VbG9UZVRPbzNJbEdjWnF3NGJBc3pnd1VneGt1SGNhS1JZeTNT?=
 =?utf-8?B?emFnSjlhQVRBc2k4NjhWeUcyVFVxdVNIdk1ibmcyVnBlL0d3NTFFNUNBTFZD?=
 =?utf-8?B?TExxWDVpUTEyZjQ0aVFzTTBpMHQwUEVFZkNtZUc2YzBoY2l5K2JpQlZibksv?=
 =?utf-8?B?L1lIM0xVN2FhbnFWNlBiZjZ3RWhRblAzaTVSQmV2Yjg5dldzb3JTcDVJQzlh?=
 =?utf-8?B?eFo1ekxkK2t1TmhUZ3dlK0ZNRzRYYXFDZTZqaWxqT2trT2tLdkRmQ3BZWndZ?=
 =?utf-8?B?OWxEbWtmbEZ5ckFMd2JxeWR5eVN0VFVBa1d0Nkp6dDVCSVE5dEtvS3JrYlF0?=
 =?utf-8?B?N0tDa1dPRCt4TFBMQ2ROYVBzYzFReHFUMFFxOGFXYm5XZ2ZHUDJOK29lTkdP?=
 =?utf-8?B?eVVJWmFEVnVWeWFJR2IxODdURTJMM1pRL0ljNFMvUS9LemNpam1NZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e73cd305-1f6b-4dae-ed84-08df5abad9ba
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:51:07.4137
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1wCf5x8Ozaou664WzYqhwwqe4GZzXV/Cjon0O1sj6B3Vnx4+Ug+5kuy7CwTGbp0Tu1e1kYJQvt+XiHSEAFXNsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB9299
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 14:51:20 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25409

On 15.12.26 08:22, Badrikesh Prusty wrote:
> Commit 810ffbe5 ("initramfs-factory-reset: Wipe partition before
> creating a new fs") introduced partition wiping prior to creating a new
> filesystem during factory reset. However, it used a block size of 512
> bytes (bs=512) directly matching the blockdev --getsz sector count and
> provided no progress output during the operation.
> 
> Writing in 512-byte blocks with conv=fsync causes massive write
> amplification on flash memory and millions of syscalls. On targets like
> the AM62x EVM with 16 GB eMMC, zeroing takes ~15 minutes with zero
> console feedback, making the board appear frozen. On larger media (such
> as SSDs with hundreds of gigabytes), a 512-byte wipe can take hours.
> 
> Switch to bs=1M for dd by converting the sector count to 1 MiB units
> (device_size / 2048) and add status=progress for real-time console
> feedback. Any trailing sectors not 1M-aligned (device_size % 2048)
> are wiped in a secondary 512-byte run using seek. This preserves 100%
> physical data sanitization while reducing wipe duration by ~80% (tested
> down from ~15 min to ~3 min on AM62x EVM).
> 
> Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
> ---
>  .../files/factory-reset-script.tmpl                    | 10 ++++++++--
>  ...hook_0.4.bb => initramfs-factory-reset-hook_0.5.bb} |  0
>  2 files changed, 8 insertions(+), 2 deletions(-)
>  rename recipes-initramfs/initramfs-factory-reset-hook/{initramfs-factory-reset-hook_0.4.bb => initramfs-factory-reset-hook_0.5.bb} (100%)
> 
> diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> index e9c76d9..2599b48 100644
> --- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> +++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> @@ -73,10 +73,16 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "factory-reset"; then
>          if [ "${wipedisk}" = "true" ]; then
>              log_begin_msg "Clear device $target_device"
>              device_size=$(blockdev --getsz "${target_device}")
> -            if ! dd if=/dev/zero of="${target_device}" bs=512 \
> -                    count="${device_size}" conv=fsync; then
> +            count_1m=$(( device_size / 2048 ))
> +            rem_sectors=$(( device_size % 2048 ))
> +            if ! dd if=/dev/zero of="${target_device}" bs=1M \
> +                    count="${count_1m}" status=progress conv=fsync; then
>                  log_warning_msg "Could not clear partition $target_device"
>              fi
> +            if ! dd if=/dev/zero of="${target_device}" bs=512 \
> +                    seek=$(( count_1m * 2048 )) count="${rem_sectors}" conv=fsync; then
> +                log_warning_msg "Could not clear remaining sectors on $target_device"
> +            fi
>              log_end_msg "Finished clearing device $target_device"
>          fi
>  
> diff --git a/recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.4.bb b/recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.5.bb
> similarity index 100%
> rename from recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.4.bb
> rename to recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.5.bb

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
