Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1745.1797442489549642995
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 09:34:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=N1uSdW0M;
 spf=pass (domain: siemens.com, ip: 52.101.65.48, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JMktaKJw+8q/N0EE+bHUGtL5Xo8MSQmNmlKtm/d3Km+hbEVhOrpOiO68jgkrOVYHgiPcb+u9xEps4Y5d2kCtiz1S5XstYyMqbHkcRn0FA2goeVysyYzjTZMrA/oR8dXmZI2fNanXjT+u9/fioINT9YaIgOawdJItVGVjdw0X7U/zDnc4lgz4vA0E9/5dtxEAP3vKCByTVBmvIf5Z6xNlCaEDbUkEeAU2bJPwhl167Md3NRQsCqTSVV0SCMf2Q1A/+ygnIw2D0zMiq/jXFC2M1iUmmjgHwpWH1iFiFD5GZvvB0n2q7Mu9fpl5LKphW+7FMedR8NamUSojEzrTIq12Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y9QTH0xwq16NjjhWoTpg5l1tT1E/wlDDY5oHjHqwQ4o=;
 b=dEJ0zNvSnSlgqVn4rqHj3ijpLU2khJiUzm9dbT2EphkQN9oxOJK+v48wah4yJnQmgNjE7jhGBvTeeO6oHFFxH3d9CgBYbcdHkoZEIR7iuBrf976oqRGU6h3IuWxltzJfeQPdR6oCW6/5nox4e+mzPvzQyWG5FeI6T4xA9kESUcoD5+uok4H5Gx8JyPkPbodpfDbSdDYAN9F3XBvlfYbgjfxMg/hFtyIj+ychMyknVPCAUjAb9HO6UExkyJ7jDnviqqOXx/oyrk9v4FRPEtYQMNpuj37hd2UBf8rYzzVZaP5gpYi1WwF+lpclRkFbAGVcw65N2l+o8d17HCtSrZhP1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y9QTH0xwq16NjjhWoTpg5l1tT1E/wlDDY5oHjHqwQ4o=;
 b=N1uSdW0M6RxDhzshNR8/PdnHe5Ao3V9JdzA+Xoue0f9z4cL9NtsKCOt5P+7GNEn+58MtrqcwUIoH1nWYKNtLWfax1G3C2UxBRAJ7gXABXMBuAZFwhH6M5Xme/zzL0nmtyOeC1RoMDOkyOGYmK2U5XhiA9GBhEnfz5j4sYZ+xGxn/fnzfC2vpP7LGo5WhJ1jKum+krhl8qYxWN3AvRO7OuaRno1VmtTBGzVMngntvBuW+dbT0lpT3HlxxAJzA5nnFCCZf3B5Ykz37XCvH9o1k5TNVdUkNXdx8EU2xen22B15S8Kom8V+voMlPjN+NDsw4iEfVpc1YRARILYpLHprS7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB5PR10MB9715.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 16 Dec 2026 17:34:46 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 17:34:46 +0000
Message-ID: <10955945-b8ef-4595-8d93-19431edb3208@siemens.com>
Date: Wed, 16 Dec 2026 18:34:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: linux-6.12.y-cip: Missing ARM: 9483/1 (CVE-2026-90305)
From: Jan Kiszka <jan.kiszka@siemens.com>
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
 <6a72708f-c896-47f8-bf08-f770ea2dbb7b@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <6a72708f-c896-47f8-bf08-f770ea2dbb7b@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0361.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f8::17) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB5PR10MB9715:EE_
X-MS-PublicTrafficType: Email
client-request-id: 67de69e4-d4fb-4bc1-b1c9-7b6ed3251a3d
request-id: 06f84d72-9322-4d1c-38b9-08df5b9ae0d2
X-MS-Office365-Filtering-Correlation-Id: 06f84d72-9322-4d1c-38b9-08df5b9ae0d2
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|55112099003|261026121527099003|10067099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: D+47K8I+NbfS0F5EZWK/kOyJelQrni7i967sOugUdLcRXMDh2Q5EgWfPtSgwuBQHbquKow99DHQxakFArkxa27O/EFJ6MLISp9hHzA/+DSB8sEDc0R34RfIQ8AKhvuimWE8DJyCpNU8sF7MlnWel6tWQC391m5h4wAyXWdECtOykr3uszghHPd3dOjU8ciTXqRxXHEWv1XJked0cBiZEGTsCxoP63nSCu0sEF98d7wMnOPztvVOI2MwewlmLGvGyiro5ujqofqSpJs1pZR/JBwYyE4+Im/BNKZEJ8BkpQlfQoKh9fIxaIpADWYxR7eYnSF4wrFZ3MEzdwol4kuTIdqEH8jO/bhZnbqJw7rvF21HTQkagyXIeJdH4TU9z3qk88lxXzruPDg+UgyYaluzk7DXD4gwTnb9MDoj9C9Thg5I4ohzXhYJoJLjR7e/7egeNNvKNrJH3Y7Bgpd6Rn8/F/PedWNwAtE3Rya+kyggSOm4Cy/40jYcQeZjhBg80TqUCd5o58i/nZDpWmhQfV3GUpzwMaBTg5BVGYhYb397WZrVTKZPy16OnlbruSLsNUe2fuobc4XUimU+No0XLAESn9x3pNUGcUFid9PVFHX1GHEUGupyDzdbBUhqBvg11kuo+wFp+ZA6S21ak7i1VBmiRKsGXojxESxpv81h0KQCHWww=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(55112099003)(261026121527099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VkhpQ2U5Q0FRRytNdmdkVFRMYmZtOG5GbFB2Sk5JbytMT05SNUpQZUtmZU1F?=
 =?utf-8?B?UjNnWGhVbCtVWjRtVzc1VTMvK2pVT214cVBEamhndGQ3VFlhQ2liajlCcGRu?=
 =?utf-8?B?anR1eDVYbTZ3a2tidkY3b0RZY2N1UXJmellJNFVDSU9FVm51VFh3Qkt4WEEv?=
 =?utf-8?B?bU5BOUZjNU5ZSkJhaTYvYk14Qkh2MjRGQUIyN3dieUhTSnNqN0R4Q2NFRWZy?=
 =?utf-8?B?WTg2S1plcERWUy8wTGFEcjBRaERENU1idy9JdVVqeXpwWGQ3YnRqekdteERV?=
 =?utf-8?B?bnhLb1hzbThtMlVUMXRHR21MeEFaM0ZtbWNHS2YzY1hXWTdqOTFMd3AxTWtT?=
 =?utf-8?B?Nkg1UGVKVGt2VE5xcTB6ZmZxcFptVit4RmwzbE5OallqWVpEZnY1SzNGMGZ3?=
 =?utf-8?B?OEIzVWxVMzJ3anlmZGdkcTV2TThBcU8xQnhMTlJad2hlRFAwWG0vZVBzTjh0?=
 =?utf-8?B?c0Rsek1jTFVRYUsreU9LeXd3TjdxRkFQQzBtM2d0dVU4Rk04aTFJYmkzYVY1?=
 =?utf-8?B?eVUrd0hXdElRUk5Zbk9jeUozcGxFYjI0L0p5UG1IQWFkOWkvZDYzVllUdGdW?=
 =?utf-8?B?YVNQZzFMV0VCRUpraFo0YUMwUUNvOVlXQXo4UDRoczJUbTJxdW53cU91ZVJs?=
 =?utf-8?B?SEtTc1paVlp6eVRuUWtoT1ZyMWFPcGE1b1dzeTNRQmtiQWh1T01kRVJvaFhY?=
 =?utf-8?B?TWIyVUR4UkJzYzgwV25ia3RmeDQyeE90M253NXoyUnN2eUVxcmZtVjVPdldK?=
 =?utf-8?B?YmNBMEpMS2xwaHhYeDc2MnllRVF1aGFkdkVOY0tMbDBKaHc5K0ZybCt0NjRX?=
 =?utf-8?B?cWp6Z3JyU3JkN3RhQndwZkdGNDg1dXNxbjFWZ2FKbi9WSTlVazcrbFJpOW9F?=
 =?utf-8?B?TUp1T2hZZ21jdWVlMmJDc1JWNHhXdGw1OWs0RjhkK0Y0SFFqMytuTHNQSzdP?=
 =?utf-8?B?WkR0aW9HZG0vaVdKZmtUbGFTSi91TzRFT2dWelFnK25sVHJNKzlSMkF0a1RJ?=
 =?utf-8?B?VzE5c25rYlc5L3J4Tk1IdVZsb1JiM2hwSVQ0VnZXM0lUdUJLVDh3US9uU0dY?=
 =?utf-8?B?WGNTWGFIcTRuczZTakRrSVZzZzM5QkNGZnkwYlpQaVRDdS83NHFkTE9lOWd3?=
 =?utf-8?B?TFJoc2Vuemw2MEJiU3l4eWFxTEs0MGJkcnM3d0U2SnpIWVI5dWRTcXROaXN5?=
 =?utf-8?B?TEc2V3RWc1VJNGd2cjhDbXc4OFJkOS8valJvRXoveFhkS3pQWng0REJ3WTQy?=
 =?utf-8?B?T2QwaklxaEdoaUk4TStPNjVhUENsaHJhQUFxNFQreklmTW5sR2pwNEd1YVhE?=
 =?utf-8?B?ekNXRWlQSU1PZ0pJaXpCVi9RcUx3QXlTMmFEKzdQeW8rZkw4NkdPWDVNVWFy?=
 =?utf-8?B?T0d2cUp2YnNwQVNZbUpNYzlialhIMmxmT0txcHJOQ1NDNFczZTZwM3BPNVZC?=
 =?utf-8?B?Y2xtRjJ6aDF4RzZ2eElvaGh6ZVlYbkhuWFVRZnlvWWFrU1phbHlUc0hWWHJL?=
 =?utf-8?B?MkU4Vk5yQlBTM3JvNDU1Z3B0WC8yWVFqYWdlRnlpdVljc0Z3SHhmNFRVbGxP?=
 =?utf-8?B?TjIzbkxlRVZJcERQZXdzZ0R0V3B3UzhMeDllMTZ4MVlrZHhBYmhOQUJ5bnhi?=
 =?utf-8?B?UlNtUW1hK1dTUHR3Z1d0MUo3b3puV0cxODZDdmJ5SjRvdW5aeExtNVdBdmhw?=
 =?utf-8?B?L3ZwRjFhcm5pdkFDMFlpd2VhVDRuVVl6TGhpOWEwT3UyQ3laNlhMQ2ZDOXlQ?=
 =?utf-8?B?WGZrd1JiMC9CaVltaTB2YlFsWGVoZ1FhSFhSWXhlcE9YbVpadlFZOStZWWhM?=
 =?utf-8?B?QkFQeTFBd1crTkZuV2RSNHQ0TEVIZzVhU2pUaytCOEZrUjhLcXd2ZGpjRmZU?=
 =?utf-8?B?WDVETThnYURoQ0lweWdzTVJPNVhIY1RIUGxpQnRiN3NaWDdSSmFSY2Nrb084?=
 =?utf-8?B?d2crRjRqSEw2QUlGSE01YmN3YnRSV0twL2RWVmdTa01KWVhuOWgxZWRYZ3Qy?=
 =?utf-8?B?TWNhaDEzZjdBcVljWUE1VGlZd1lZR0g4TEhRRHdxYjZyYm4vK2RMMitrL2pJ?=
 =?utf-8?B?cVE0d2IxQkFYeEFOVVBXa0Vla21nU0RyNmZtN3g5VlVoTWs1aGdSRjZtNnlB?=
 =?utf-8?B?c1FiMmZCN0F5S0ZYclp5QTYrcUNOc1BzT3A5ZWxhcDBRdVNMeUxmR1h6TGpt?=
 =?utf-8?B?eFAvNUpPREp5d3k4cU8vQXBJVVJyMEhrYzMxTW55TVozZDB4Q1VOK1pVdmRG?=
 =?utf-8?B?RE9zbWZzcnhueG95Vnc1b1NlRkVsV2lRVWNLdzVZeXpPc2xJZ1d0K0Q2TWRO?=
 =?utf-8?B?NUlaMmNCbWV5MDFXK0pLZ0xGSDVTM2w0OFE1SVpLNkE5OGwxdUlSdz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06f84d72-9322-4d1c-38b9-08df5b9ae0d2
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:34:46.5522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dmHOBSu7/wyzV5Gx7bCfy53pIYAmk5WRs69DeXm5eujV6RrrjpnnnNBD3LY/cpfao+TE+NNLJ5u6wpnqYJeUXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR10MB9715
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 17:34:58 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25428

On 16.12.26 18:26, Jan Kiszka wrote:
> On 16.12.26 06:26, Ryota Kinukawa wrote:
>> Thanks for the replies.
>>
>> For ARM: 9483/1 (CVE-2026-90305 / 8a58a41100ea):
>> Sure, I will prepare, test, and submit a separate [PATCH 6.12.y-cip]
>> backport patch for it.
>>
>> For the ktimers series:
>> With AI-assisted analysis (patch application verified locally), I
>> checked the applicability against v6.12.120-cip37 (89e4cf8b99ed):
>>
>> - Upstream commits (3 patches):
>>   1. 7a7f5065bc1d ("hrtimer: Use __raise_softirq_irqoff() to raise the softirq")
>>   2. a02976cfce4f ("timers: Use __raise_softirq_irqoff() to raise the softirq.")
>>   3. 49a17639508c ("softirq: Use a dedicated thread for timer wakeups
>> on PREEMPT_RT.")
>> - Applying all 3 upstream commits in order succeeds cleanly with
>>   git apply / patch --fuzz=0 (minor line offsets only; not build- or
>>   runtime-tested yet).
>> - Applying 49a17639508c alone without the first two fails with 3 hunks
>>   (2 in kernel/time/hrtimer.c, 1 in kernel/time/timer.c), as Sebastian
>>   noted earlier.
>> - In a quick check of mainline history and lore, I did not find any
>>   subsequent "Fixes: 49a17639508c" commits.
>> - Note that 6.12-rt (e.g. patches-6.12.121-rt26) still carries the older
>>   v2 patch gated on CONFIG_PREEMPT_RT (timersd), whereas mainline
>>   49a17639508c is v3 gated on CONFIG_IRQ_FORCED_THREADING /
>>   force_irqthreads() (ktimerd).
>>
>> Since this analysis was AI-assisted and I do not understand the
>> core softirq/timer internals to properly own and defend a backport
>> during review, I'd like to leave the decision and submission
>> of the ktimers backport to the maintainers if you decide to pick it up.
> 
> I applied the patches locally and asked Fable 5.2 for another
> assessment. It came back with two noteworthy findings:
> 
>  - [1] is fixing a regression of the series when booting with
>    CONFIG_PROVE_RCU=y. While this sounds irrelevant for normal users, it
>    might be better to keep this feature intact for potential future RCU
>    issues in our kernel. Patch applies, I would include it as well.
> 
>  - 6.12-rt only activates the threading under CONFIG_PREEMPT_RT while
>    the upstream version also impacts non-RT when booted with
>    "threadirqs".
> 
> The latter might be the reason why the RT kernel kept v2 of the upstream
> patch. Using the upstream version would come with the risk to affect the
> existing 6.12-cip kernel behavior unexpectedly (and without a need
> because scenarios like [2] are RT-only) - even if that use case might be
> a corner case.
> 
> I'm inclined to adjust the upstream patch, limiting its affect to
> CONFIG_PREEMPT_RT as well (replace CONFIG_IRQ_FORCED_THREADING with it).
> 
> Thoughts?
> 

Oh, and re-reading our thread from back then, Sebastian, I realized only
now that you offered to route the patch via stable back then - I thought
you suggested that I should try, pushed that on a stack of mine which
only grew.

But whoever may suggest that patch(es) for stable (instead of -cip)
should keep that identified side effect in mind. Would you propose a
modified variant then? Should I?

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
