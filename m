Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.2])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1575.1797442004596035178
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 09:26:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Fv+5exlq;
 spf=pass (domain: siemens.com, ip: 40.107.159.2, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OSc/pxrbJCVYkVHORiAOLOcT9iLXPsL+n0M0uMeMn4mS2LlNTyD/8G9+vX3h1A/oGrbTvyh8g05xvSUM2YYBCiCKIFuhsHMZco/1ppn7qHfyLHlFBtgO+SjOV1ZjXZJfMbDjgiTKLsIF8Q5KeSA8fR1lFomgXpyVgKibK4SbOhOLME7tFFzLeMSwEXQCaWNL1tAz1YkLU9/yFN/fLwYIu52ffpHQ+MH6x767ThNc5bOIbXlPcXQbZKUooIAZTJya2m/h/R+BOHVHvtWplhmb9QcPoS75YNzCefZB2Dhy0QH/sTAWuRpGv52vrG9toBpQb3ARRDrS/1KjVB0Y9M33IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dZMmVMvWb6w8cozO9Dp//Q/5NeCAf5mA+cTzCvsiFzE=;
 b=Ye7E6JSpBaXoCvvO3HKRo4/AOr77SxrcqI00w61IdFuLc1YrV/5+IWYKkYqZwdAv47FktBQxI4VrSpkjEQRrXoul42X1vcjY0Hk+Kk1OXjoRK3s/5833oiMkrj6ncSKLiQoUIdBR3fxs5KbLVDqUQcMegkBIdiLxLr7e4lXpaNfKybXzBnTN9HGsp3nYGUIPNpfB9q/AnU81/xQze3dvISyyOIy1bEblBqVKz7tOZHHCYrwj9Sy+ni/sx2PvuaSvXUEgfswH7XfOgqU5rqXZWlqr76K0UnnUpqHQs5oU04lTcCg1MEcHSbD9/Tm/ac7XLfC2/lx5PnQwWVefaMxqXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dZMmVMvWb6w8cozO9Dp//Q/5NeCAf5mA+cTzCvsiFzE=;
 b=Fv+5exlqk7tPB+b6oAiBusNPqwdwXdfLpDmhIDXSkGy88TvT3eB4ebwEJ0WWJIbKbyx4iylO9WqLRRZYOILiP7K1IXVXU8W0gm9sRYtR6mJqgKk2PQiP8gJNi35q519M+YZXzxNNLx9LrOJJ13Yw2K1rb0rxDLdsanyJ3KDVGaIPcEHNmK6P1G0DYC0i304MRZ/68qooOKSYInQwFIvRFBVa3VgvKxuTaGd0s6vnZppGD+R+lo7WG1PK3QL02aqbmLDh4rABBv0K5XrJQOhRnCFF6UhRXW9XAj/HzmQutHzpIgPj2qpt9shj4sZftx7RU1xaNTjPBx+76aseR8fOHw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB9PR10MB5551.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 16 Dec 2026 17:26:39 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 17:26:39 +0000
Message-ID: <6a72708f-c896-47f8-bf08-f770ea2dbb7b@siemens.com>
Date: Wed, 16 Dec 2026 18:26:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: linux-6.12.y-cip: Missing ARM: 9483/1 (CVE-2026-90305)
To: Ryota Kinukawa <pojiro.jp@gmail.com>, Pavel Machek <pavel@nabladev.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: cip-dev@lists.cip-project.org,
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
 Florian Bezdeka <florian.bezdeka@siemens.com>
References: <CAALxPJ1APC3voPhFn1L0N-VWu_0gVd4CnZKRz=O2EqVDXgp79g@mail.gmail.com>
 <fe0eaa5b-0acd-4c2f-989e-2925aa39d91d@siemens.com>
 <ayFmZKplzUI9Cvxh@duo.ucw.cz>
 <8321b638-b490-48da-9e86-a46e4eed9caa@siemens.com>
 <CAALxPJ2n0RVhP7kj3hoT8LPCHb63ybRdmD-RjfyKENwCO+gSwg@mail.gmail.com>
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
In-Reply-To: <CAALxPJ2n0RVhP7kj3hoT8LPCHb63ybRdmD-RjfyKENwCO+gSwg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0371.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f8::7) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB9PR10MB5551:EE_
X-MS-PublicTrafficType: Email
client-request-id: 87246eeb-2856-43ba-a132-a3bf6e808bee
request-id: be98e284-db54-4873-4560-08df5b99be82
X-MS-Office365-Filtering-Correlation-Id: be98e284-db54-4873-4560-08df5b99be82
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|55112099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|6133799003|261022075727099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: Gn7Tk5h74yXdnxcL8tARM7CG/9CvvP4uPffe/hB3uy02jJS+og2rdrNqstOIQJZ0TjqJ4rZS+EZ+14Lla7JNavCw8gyxCb6x8iZICmDMwvoWYUj52jnsrbT8FcOvd7yE0iRJ1jb8dwzL1uUqdPrGrVEbqT54pqUGkdk+goRqb1im8KlT2dOcmNbgKfSGu6+JJERgtIb/QGqVmyEEVGfBFJPu4JEleOUKo3XY+KBMyVtH9IurMOD36gflhhGg22iXzQ2X3V5ecJW0d21y7gCN8Kiw7HB8QolCPmsOMDMtswG7mqJZkOJ+T0HPAtE2anEpylFoCAiC9XdtbPRryLXFgUOSRsLhW4QCyhYsrtvMLcViW3UxONUMgbywsDdi7OHUuoDLAg3obwatqYl4tNpR+U5YEHjUPno5Av9XvoBK4wFQeUmGkOHIBkvMEbZ8x/OZhkIGWJiLIOqD39fkGgsBSdPToxTjHaMwZiKyD5TBZHnR9NTeZWa8QCxQcTRyImD7qcsOkwaNYzEmWkqTZgzGf/HbKa5QW2zVHjuE29K5L5IrQuphtkz8VsVI4L68eWWLnO3y/evftPlMQjbufzclFLPCXf+1dCi5FIzjHrDGWvY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(55112099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(6133799003)(261022075727099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WDNsczg1SGRDdlpnSDMzbWpqSWhMVU9HT2VVcUh5ZUZwYnAwaHZhWTUzeWhB?=
 =?utf-8?B?NnZHZ2Uvb3hBQSs3NlRRRU85OUwzb1VpbGtwY2p2aGxlWSs2c3c4cE1iejFD?=
 =?utf-8?B?QXh4YUpnckl0R0F1ajZFekJtMzg4Q09sbWRjN2UwK0FoL3R4K0ovWG5rVTh6?=
 =?utf-8?B?aEFIa0YxKzlzdHNQMkNJU2ZiQ3ZSa3hUMXRVa1FiUC9tS2I5ZUswYkIweVBS?=
 =?utf-8?B?RnpseWVMVytvY2IxYWRWeVQyR1JIb2tGdmFsUVhxZlIwQWh2ZUJzR09YVzlO?=
 =?utf-8?B?RU5wQnBYRVJaNUdZSURkcDNvRVI4K1hoSkV3UDMzNmhqdjU4MkppOElvcS9J?=
 =?utf-8?B?cVZOOEYyN1IyS1M2V2dkK0tjK0NWRm9GeGRxendTbjhmRW5jY2g1aFRaOExr?=
 =?utf-8?B?NnRhUGlCa1Z2TWxkQ0Z2TWtMYzZqK3lFUjF2S0hlcVJHaWtGcWxIMEVFRjVs?=
 =?utf-8?B?YUk4WDg0YWdjaUtnSENESTd1TFQ2RXdTamJVT0NlT2IvNC95VmpMS1p6ZGth?=
 =?utf-8?B?S0dCVWFlMWNONndNZmk5bzhZSmR1T3F4Q1R6c3VVcGlpOUFJWkhLc2pkR3pU?=
 =?utf-8?B?eUJOVWczY2RBY3RKa3dXaTRqQnNzM1ZYK3NBbFlqTnJQdGxobE9nb25CVlZQ?=
 =?utf-8?B?eE1SaGRJbWdZYTc4bEo2S2hLV0hhWFBuNVJZZFhTMkhLSFBCS2dHeGl3RGRI?=
 =?utf-8?B?TXVkY1NJZmpSSDhnbXRqUXNJT2VIamFuRWwyYi8rVGQzeUIyeCt5Z29ubjZS?=
 =?utf-8?B?N3RCV2Z0clpOcW9VTmY5c2pWWUpuOXdvZ1VlNXN3ZEJPem5mTTIxbTArZ1pK?=
 =?utf-8?B?cEpKVExPTFFzUFJWK29uaGdWQVZtYUtCa2YyOVFIRm8yQ2svZWRwKzE4Zjlx?=
 =?utf-8?B?ZlQwQmp4Y3paL2F3VnVrYzBxWHF2Q2lyVWRSamJXZ1hNZnU1K3lSSTZmWVZx?=
 =?utf-8?B?TmFZRW1oM1pyZkFGamlSL1kySlJwcWZ4bEJZN2xjeHM3ck43M3I5MjNwOGw2?=
 =?utf-8?B?Z2ZNT0REaml0d2hHdStBYWc1U3VQa1hnRzV2ZjRaamFGbW1NWVJLYU1EUWVF?=
 =?utf-8?B?V3RqdWI1QkZRdW9vV2FMbTQ4bDBxcjAxT2FsK2lpd3QzY0Vlb090VkF6QWU3?=
 =?utf-8?B?YjN6SlhnWU9XVDJXRkR5T2dwWHN4eENtclVrUWxLdXhYSTVUdk9LTWlTSllN?=
 =?utf-8?B?d3VnNm5jYjVIVHBSTTF4Wlp3aXJwdVRXRWRyUVhBcUIycmd1ODVibnFlN2RN?=
 =?utf-8?B?OWdSdnphSEFYaFJ4NFZPVWhraDBOQkJ3Z2VoTGsrSzMrU0hiTHRRZmtxN2Vi?=
 =?utf-8?B?VzVmc29MWkgvQjFqYWp2K1RGd1dxaGp4anJnY0M5dWNKNDhWTlN4c1NTUDFh?=
 =?utf-8?B?MUtiMStkZlhoY1Rwa1d6OS96M1NWZmJzaEZQYjZSZFJUZThZRzRDOExDcFp5?=
 =?utf-8?B?SFlyYmVkYVVJL0pnVlUxTFpnUFJqYWFFdHlwSU80N1k3ZXRZZkVNN0luSzBW?=
 =?utf-8?B?NEM1TFJkN3dDT3F3RndKdGFRZ01KbHFZdk0vdE5XNVE1UUpCY3VtOG1vZ2Fz?=
 =?utf-8?B?bWVaL3VkTUUySzlUeE1uSVRYSHZhWlRlNEZUd3I0aUVKRlVENTVmeUc3dkpx?=
 =?utf-8?B?VWlXOXVjaGZKY2VNalZiU25XNDUwRmsyaWt2SUpqcENGL0VWbUs0OFQ0R0hw?=
 =?utf-8?B?bk5UOFJnSElNRUQrYlFpMjNLU0JZeTBKOFVNUUFVK1F2cnRBME1UcGgybWVj?=
 =?utf-8?B?bHZqVzlrZTFQTDE1SFZjMzNOVklESzNEZTY0OGJyVHZzcVNXWUVlaXZITmMx?=
 =?utf-8?B?SnQyWnlzT2RXTG5ZNjhyZDJrT3paY2hLNzdOUEJNT2Q1T3Jsd2JodGVpakE5?=
 =?utf-8?B?VzY4QzdZeHZRUnYxSWRJZDAxbG5TVEhmQjBheUxTMHEveDZYTGZKOGMwWnB3?=
 =?utf-8?B?Kyt1U1VRTnFvc2luc2ZjS2p2TkMvU2NDRXM1VGI3TnFUU1U5d0RwaGZxUUFn?=
 =?utf-8?B?bE1rdkVTdkRxWHZUNXZERTlqblZIV3VtdW1HaHNjZUlLNzV0V0NvTTFsaWRD?=
 =?utf-8?B?WGhrL0VtcUlGSkZPNEZ2bnVaRm83dG9KWGM5T3dEQ2VNampnQldsb296VW9j?=
 =?utf-8?B?aWpqd3kwNHg3Ump4Sk1IV05MWmJpTDhhSXFoSWI5NFQveDBKVFFVemtUeXNC?=
 =?utf-8?B?ZmcyZEtReWlwUS9WYXJObjFOc2pjb3BFdXl4T0Nwd3MwU3V5R09kRXMySCta?=
 =?utf-8?B?VVhOTnRNcUp2dE4rcDZCTk5aa1BpdFBKWng0ekdYMXQ2c3dsVzY0bkVUMlkv?=
 =?utf-8?B?Nm14K3BFZE13bENGNkFLSzhCckUreTNkUEJyVzFKQlVHSkd6UysrQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be98e284-db54-4873-4560-08df5b99be82
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:26:39.5234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kIJaXlcwj+kmG1t5D1+VHTAbQJvkZyT7iS7pgFe0s1rpIzWtGVBdzBAd1DD8KYlKn41GBzd8mwrPrAe55uqcZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5551
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 17:26:48 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25427

On 16.12.26 06:26, Ryota Kinukawa wrote:
> Thanks for the replies.
> 
> For ARM: 9483/1 (CVE-2026-90305 / 8a58a41100ea):
> Sure, I will prepare, test, and submit a separate [PATCH 6.12.y-cip]
> backport patch for it.
> 
> For the ktimers series:
> With AI-assisted analysis (patch application verified locally), I
> checked the applicability against v6.12.120-cip37 (89e4cf8b99ed):
> 
> - Upstream commits (3 patches):
>   1. 7a7f5065bc1d ("hrtimer: Use __raise_softirq_irqoff() to raise the softirq")
>   2. a02976cfce4f ("timers: Use __raise_softirq_irqoff() to raise the softirq.")
>   3. 49a17639508c ("softirq: Use a dedicated thread for timer wakeups
> on PREEMPT_RT.")
> - Applying all 3 upstream commits in order succeeds cleanly with
>   git apply / patch --fuzz=0 (minor line offsets only; not build- or
>   runtime-tested yet).
> - Applying 49a17639508c alone without the first two fails with 3 hunks
>   (2 in kernel/time/hrtimer.c, 1 in kernel/time/timer.c), as Sebastian
>   noted earlier.
> - In a quick check of mainline history and lore, I did not find any
>   subsequent "Fixes: 49a17639508c" commits.
> - Note that 6.12-rt (e.g. patches-6.12.121-rt26) still carries the older
>   v2 patch gated on CONFIG_PREEMPT_RT (timersd), whereas mainline
>   49a17639508c is v3 gated on CONFIG_IRQ_FORCED_THREADING /
>   force_irqthreads() (ktimerd).
> 
> Since this analysis was AI-assisted and I do not understand the
> core softirq/timer internals to properly own and defend a backport
> during review, I'd like to leave the decision and submission
> of the ktimers backport to the maintainers if you decide to pick it up.

I applied the patches locally and asked Fable 5.2 for another
assessment. It came back with two noteworthy findings:

 - [1] is fixing a regression of the series when booting with
   CONFIG_PROVE_RCU=y. While this sounds irrelevant for normal users, it
   might be better to keep this feature intact for potential future RCU
   issues in our kernel. Patch applies, I would include it as well.

 - 6.12-rt only activates the threading under CONFIG_PREEMPT_RT while
   the upstream version also impacts non-RT when booted with
   "threadirqs".

The latter might be the reason why the RT kernel kept v2 of the upstream
patch. Using the upstream version would come with the risk to affect the
existing 6.12-cip kernel behavior unexpectedly (and without a need
because scenarios like [2] are RT-only) - even if that use case might be
a corner case.

I'm inclined to adjust the upstream patch, limiting its affect to
CONFIG_PREEMPT_RT as well (replace CONFIG_IRQ_FORCED_THREADING with it).

Thoughts?

Jan

[1]
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=23c22d91561dd555d07381fb1f567539769c2ea0
[2]
https://lore.kernel.org/lkml/0d66a966-0b89-416a-8712-6a6131af355e@siemens.com/

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
