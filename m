Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26075.1796922919734401973
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 09:15:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=ty9jYkkG;
 spf=pass (domain: siemens.com, ip: 40.107.162.52, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N3xyfI8LTXof9oTKYz//VVSgshEcUXg4crHfXj/SK9J7snYYdkv1W+Hb1jWbWvI/mRvXX0BuHL89SQe9V+zwnx8MWHPnXwiTw2v8wUCu5mSH4OFa42By0Q0cuJHTYB5LlYreTACfRZlVex4kX0A4c6SaELUnlQeK+AOL5h6wXea2Szf4iOprITMF7bu9Xv+15qYL/xAPUiU0Ef0puEGJvJJB4kjLLunOfIKSVDVw89S7+SYREqVBb/kiJ2AQ8MkqW2eFFmqV3PuatlSG/HpPW8om145xE0+EW9MQmrZprcY7cRdlXTzllGpgcwlehkUqQ/GcOVQel8rWmWsEGls66Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tHAkKiVvMAuOfEEobgdI3FcqhBvF1b9N7zTS1Sxr6dg=;
 b=dDn+x5WyAsysWO9ySACHPGfiDAHj5WQJxSluohlW8RmNsNcpL1Q4laSpqc1lRcnRtVtqN6f12/cEfKrw27kQ0nMQbp4I/77dCD6t86yblq4TS5FDKP1zs5atG3XMt+boNlYj9aPyaAUPivl6L7T4U4KlWrITyu3+n1Uq2nUFpNPXIWTlXm8nliT6AvOmcoKvI90pRDsQukKR7keKmnBMeVRES7MdOVexg+iR/IwEDrBJ7UDV1lEp8sjiA0llaMvvvTJBTYam9sg2jlVR2gKdzXrP+rgs99f0Fy2Z17YadKpz7UW59IIun2XS2AbUFzsWsZzP59toAqSPUuNfm9wggQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tHAkKiVvMAuOfEEobgdI3FcqhBvF1b9N7zTS1Sxr6dg=;
 b=ty9jYkkGRLdd7kvTNg/tSrhUq1Il08xjOv4FLRxryaVLg8rUyBa9V8Wa7IISo1L17EBClRR0LM3oRUkPN/78T2alOip+wTVEhLof4eA1SK7DO5lggCss2PzqBNg0JGesWGRebwJCy19fe274BkOUOqUZVpxFII3vytjxLWXvs352hugW2J59FxxtPMMO/qZMgMi+lYQOai2ttNC67KUwXabEPgWo7ZTjEMAYVg5b1LKmqgOFNgKA/iWK44OPVPkNtMq7Zha1v1wc3XcJj63XDEDVALty85jcwMG0EMOhXi4U9sc1sJn7aCf/xb6Q90plQv8YCXMlSgQ4+a/O4fo7zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS4PR10MB5742.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 17:15:15 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:15:15 +0000
Message-ID: <aa1bc681-158b-45e6-94a4-8fa9c0944cfd@siemens.com>
Date: Thu, 10 Dec 2026 18:15:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 19/21] wic: reboot on kernel panic with
 efibootguard
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <20261126103007.2922985-20-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-20-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0285.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::19) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS4PR10MB5742:EE_
X-MS-PublicTrafficType: Email
client-request-id: 98e4ac42-ae12-4955-b1f6-71c41cf12531
request-id: 80b54bee-d534-445d-9f82-08df56e1287b
X-MS-Office365-Filtering-Correlation-Id: 80b54bee-d534-445d-9f82-08df56e1287b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|18002099003|56012099006|6133799003|55112099003|22082099003|261021121427099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261021135927099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: AC0+ZS2FlKRU/hPkeLfjq6EEUMtSCDzaFUuglTOVs6//bvGmFjkkXlndOODnMj5qvuoxv965zISpHPK2uO7BInkovCmRdtAq82DMU/0DLiqWAW5KfRq5AcZv6vo2gjTK+bhyJp/IAieCE8Ka4dGj3M+lmHcDDNjjdg9KijY/EOdjCqv6es8k7T/DaWJrRpudTcITkHXalRUMG6nIs2kzPdF5eAsA8ubon//rCjiWdKfVlSCxMPeuUs2lZ39Tc8E7XzLrBBzJp7QyJYt3Lwsrs1foxOU27MYaEkli0E9X0pD8Iunayi6R8kfjpEsHHVvmgglZqG48BbVy+Hnca4zedjl1O9Zs0VFZqQd/V5twG32M+3KDz595jw+SKuR92IsqVDF45pGeMa4E/iaT3OCy9Y2d/MLFwXEPdnQ4uFND6lMUEU2zqYy0f6vN531iOwhIjV0hmRXPt++kLfbnO7+Z/j0v7aYvLevN5ON05OltTMyAHlX9UZr/iB1opJyB/ZVI2ljvsxm0M79Ez7EdeFHSC+++dBhJps8SwelZQAxaMUetksOrBdit7yxS6D/U3jIcuDKxc7oV0+UeSQ5v3PCyLz72Koe/Z9pezI/I4D6xpOlpWqf1K+YLRVFLmKIgnEOT9TxiNpep7Q5vuCnDo1RmyGUvC/ZWM57soW+KF989QqE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(18002099003)(56012099006)(6133799003)(55112099003)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021135927099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RzB4RDN2d3RoMEswQjJTRVp0ZXV5WjdKem5FREF1TUcvT2J6RVNCV3M3ZXVm?=
 =?utf-8?B?SWl0REhlQVV1U3pjSU9MSUd6ZTJwSFVCN3o0WkpuOWxBYis4bXVPQWdTUksz?=
 =?utf-8?B?bTArK01jcWhoT2t4Y1doQjViT3BiR3VGOFh4dFUvRXFSR3c4bllOOG10STZ1?=
 =?utf-8?B?Nmkxc2dzcU03N2xia0ZaTjBqdERsMWxXYzZuNkhIYWlvM1diK3ZaRnNvbmZa?=
 =?utf-8?B?R2E2MHg1STc1dGRwNXY3TDZvWXllMFVCcHYyRjVrczVoN2RXd28rQitzaGJE?=
 =?utf-8?B?VUdkSmJVcEJwMnl6NUNoNDRJZzA4MGJ0ZUVWWFI3TzNGUDdaNGtYN0djclhT?=
 =?utf-8?B?MlRBUkdhMkViK3VOdms2c0dOZGdqTnM0aW5FeWRzR1NEQkg3WXJxeDFicXR1?=
 =?utf-8?B?THdvZlZJaVI0TlFYQUM5ekhvbCt4dlpYenBYZWdLNERxT1pNRG8vRlczRXgr?=
 =?utf-8?B?RnhVZHhKb2tOQW12RGptc3Q2RlU1dmRBb2JybmNiaDEwS0pUVGxwYStBRElp?=
 =?utf-8?B?d21iUG0xRUVnUFVtUHFrUStYekdZTUoyQ1Y0WWtubWZRc0ViQlN6djY3U3lo?=
 =?utf-8?B?MmdqU0g0OTVRYU14UGFhTDk2YWhsMktGNnZJSjVJVmFCQmVvbVd1bzFBUFV6?=
 =?utf-8?B?N3FRVDNXMGhSSHVWWlNOVmQvbnY5YklFdlBYWk44cmdnTDBTQ0RORVhOSXlp?=
 =?utf-8?B?YWk0R1JQZUQ3Q1Z1bXZ2dlU0b2w0UmdsTUF6S2JlQU9qOXNqTWF0U0t0VWZX?=
 =?utf-8?B?TTJReWtZV25wM1BsbXZkUmMzSlQ3Q3JDZVNjOTBhOXZKaTFGUnVNMWhidVVG?=
 =?utf-8?B?enVRVURIc2QyWjA1MnlBWHpBUWVqdytWRldNcWxuVHliand1Wkg4UkJsYmV5?=
 =?utf-8?B?Ri9YTElYQkFITENEaU8xblVJRyt0dTFpNk9sTmtwMlY2YWhlT05iWk90REdN?=
 =?utf-8?B?VkUraCtBR2FjZk56d0VtbC85bEI0bXJJM3lkYmk0aGFMd1VXcmwyV2dWUWlK?=
 =?utf-8?B?OFMrUmVYamd0d2U3NDA5VmxKbWdjZm9MNFc2bkRBSUVid2h5ZVN2c1ZwbUxj?=
 =?utf-8?B?UzBJeFhrczI4UEZJejF4QzZzZkl2WmZEN2FsQnBJc2NMaW5BNFV0S0FHNlFa?=
 =?utf-8?B?TGIrYTh4WUUvNTNIaWJZRmlxWWNNaU1xNzl5cnRYY3ZFTEh0N3JrS1FYTDZ0?=
 =?utf-8?B?c2ljZWczbWJUNUtMOEQxQW11ZGRpWERkMS9QS3I4d0NTZU1wTW9qMEJUUFZH?=
 =?utf-8?B?UzZjS2E2Vlo0V1UzQ3hPNE52ZXYzeVFLbGlsSzlMcXA5RzdKM0htRW83U3Nt?=
 =?utf-8?B?YisvVkE2eTJ1VzlhRFAzQVpvZE1JS2QxbVEwUU4wQ2ovS010akhCVmpqQ1Nx?=
 =?utf-8?B?bTl4SlVza2RDRzJrY0grK2UrQUM2Ujc1VWtTWkNDYkJrT0FXdDA0UFRGUU41?=
 =?utf-8?B?NHUwODJmQWVFME12cEpYaU83YU1UNlFUcndTYkhNVnd0bkxXYitRc1g2VzZI?=
 =?utf-8?B?eGduS1J0NXZrZm1tcmFGVGcrd1NXTEZhbXZWekx1akpPczlLL2h2ei93Vngx?=
 =?utf-8?B?cnYvajVMNlA5QzF4K2lRWFZWVTFFSmROMWpnY0gzUEtIa0ZMbTNPTzFzbktQ?=
 =?utf-8?B?clNnS09ld2JxWm1JanBTWThwd2VXYlZKVHpZUE0xWTVoOHE2MHN5Q0JmMTZZ?=
 =?utf-8?B?UE1YSHdHaStsMG1mYmhoT1Y5Um5WS2xxT0NiYU93OEMzTnpoM1o0SVRnTGU3?=
 =?utf-8?B?b3dhZkRBMVdjb2FIUDNMRWRzdTlGclpGd3phbFFuUHJ4OXJzNkwwYnVNa211?=
 =?utf-8?B?U1JmQm85ZnY2NnMwSkk3eEV5UnBock4vU0w1NTcvdXVPU25ERzAxa25sTkJO?=
 =?utf-8?B?T0k1bDVxRUpXYkxLT09HTDg2U01FMzlvUTUycDNLcnhHSFplNXk1SjgvYjFV?=
 =?utf-8?B?bzh6a3NoM2NVWXhmcEpBQVJYV3F4cjliV2tieDE2NFFDTm1UdTQ2R0dHeGhw?=
 =?utf-8?B?ZGwzSFBLOWxSYVVoZlZBQzZwOGJqVXVCZ2E1RWs4aWlGWlUvRzJ5ZGVQUmxV?=
 =?utf-8?B?bjNOTXNsdks2WFV4WnBPYmM3ajI2YXBteGIvblJUME9PaUNZb1d6RHFsdnZB?=
 =?utf-8?B?L3IxdG9RZy8wMUx4NkFHbWI5NjlBNTVhSkFjdkh4ZWhMeTlzSnpUSWxPcmsr?=
 =?utf-8?B?QVhZempGZjh0N09pVnp0QTRkTEoyN1MzRTV1VDg2M3hkNVA3R05yYThFMCtF?=
 =?utf-8?B?ZU5LSCt0Zlp2UFVNU1NKYUdJanFCdFlydU81VHlDOEdwM3k0VkF1bVhGaFlW?=
 =?utf-8?B?bkdTMENZVlZaeXcxQmgzSUIrblU2VTdzZzVRajVKTXB6UzBWRXQ1Zz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80b54bee-d534-445d-9f82-08df56e1287b
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:15:15.7331
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5I4zVodwgLADpek17S30dNBOU4RSwNUyCCkA5fqzI/Xm08rSS4y83V00UCJba/t4BpMVe7thIki5iJAzWuxXbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5742
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 17:15:26 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25343

On 26.11.26 11:30, Quirin Gylstorff wrote:
> Without panic= on the kernel command line a kernel panic halts the
> system. EFI Boot Guard only falls back to the other A/B slot after a
> reboot, so a panic early in boot, for example a dm-verity panic on
> corruption or a failing init, leaves the device hanging instead of
> rolling back.

Not needed with a watchdog in place. We will soon have one for all QEMU
targets as well once switching to U-Boot 2027.01.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
