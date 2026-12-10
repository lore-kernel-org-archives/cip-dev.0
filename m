Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.40])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23476.1796916769925354174
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 07:32:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=ehJ/0ekn;
 spf=pass (domain: siemens.com, ip: 52.101.69.40, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tVdaMXr0mVgoa9OGmQTqYneKpm3NjC4kZzD7TH5azFh6aagEk9M6ZEffJhWatGigGwWHr8PwVoXY1XXKkQK0kjlVHh9mxiioy08yObEGFEiIk6iYQ8MUrs7qqGQGS18IPrKJe8GssRtzxCuarayK8Yi7PSjAqcThTcfgoIdq5POkV4H9pLP9RQ9X6yzjYdXNltDZEeAYDi6uPEjbgewzIIfJAKiqHnWvqznryDPORoxzQWeJ5e/qEvczVy1J4hmttuC1buKidDvf+C0lwoJUczTCdiqPxL8Y62EufORNAOaqgWWXjBoO5IlnmuKR9xaZs5BtkH/grintAwroxqx3Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KPKJuw5qFOK/nikhwo1vAqzWyu3zl8wl4SgQNxqhSbE=;
 b=kidsHe5vvNBdzMt048cbFnyvfIf4mD4Nb69B5l+P/q2K1tQIOD+FWmvfQ7qHP+g5fc3w8UINPoOlGrkSJFXUfW20GJVgEe04DMA7em3zy47RlWcnGnY9iwzcRL1Hryh1UfYvpJIjMdHiMp0oD+r7QOgKY8fdqGQlpPZ8RuVMXaMuZdIVG65qacfyFGjNN7kHMct3y5EJEFSPeiRfqIqPoie84PsHi2MpoeQ6bzpl1ObYnEH4s+MZyXUKZGGoakS/36NBBUqZY+bH/ntfbmyGJ/Pgb0zY7vp+cqnbkZIeAoubeild+LyVe+dTO9H5Ln6jm1XsQ/e/3XHmyTpVmMCA3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KPKJuw5qFOK/nikhwo1vAqzWyu3zl8wl4SgQNxqhSbE=;
 b=ehJ/0eknhKXj3ZWbagOmUIL0cOgzTDP0xi4NjOP6RifI/tbFqmHFTN4vrmETQ0IONKhLm9Cq3YyuiKoBg2YHblqjmtpGYvX4IS34tgjqQlsvOBEZgBcTfmgljNLDqZW1xQIlTduEEbBnO5JV1mEA7c53XZl7SXyOE3BM2BdYxlyN227BV+s4y6vUR1e8IDI6fc0Rq7RGO+tNXJx8QM4cIjIHF7cORQkTyeYR0a3gOYOFVdnE8iYpFkUUaVuEqePMdo1PT+BiXZLCA4ukHaWCLxNRqbAtO+RahMcM9gFUpAKyxxpJA1vCjML15HMg1gg/SvxwJnGVOwCAKpPoTeFlnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB7554.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 15:32:46 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 15:32:46 +0000
Message-ID: <27abcfe6-c535-40fa-9816-9cc11c48aad3@siemens.com>
Date: Thu, 10 Dec 2026 16:32:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 05/10]
 scripts/Dockerfile.lavacli: add Jinja2 and YAML, pin to trixie
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-6-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201141553.379881-6-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN0PR10CA0023.namprd10.prod.outlook.com
 (2603:10b6:408:143::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB7554:EE_
X-MS-PublicTrafficType: Email
client-request-id: e6aee331-8043-4e08-acaa-848e670f4272
request-id: edb29c4c-717c-4a9b-9947-08df56d2d70b
X-MS-Office365-Filtering-Correlation-Id: edb29c4c-717c-4a9b-9947-08df56d2d70b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|6133799003|55112099003|22082099003|18002099003|261022075727099003|10067099003|261022115727099003|261102123227099003|261026121527099003|261026130827099003|261021130227099003|261021123027099003|261021133027099003|261022105027099003|261021121427099003|261021135927099003|261028144727099003|261026140227099003|261022113327099003|261026135527099003;
X-Microsoft-Antispam-Message-Info: QKeHuiLmUKcssqUntJJ1AtnPcGvs8oCL1r/Q+jRAWjlyspAsdPltIO9tgrJiOxdfTrYWB7gdyAUJqC6g4Q9U73viZintEHceh2SgOChqU7cnmcdO53Y6gSYOPnrN7FKm+3OVsUW/AyvUUO1orRWjTaFYOkrcM1TBIyYW85ie6kT4rYCqYL8LkQPlEA/rhC9uF4NA+Nl1HoWnFcUGmlL65hSLpdHWQIWN84yfBTEyINppXr2AwKvnRFbxtGjMNsNPN83G1W8zOCBmowz2CU84Zx6fykeLC5JysZlw1I/s9Rj7AW7OVjXqmDvTWEnp6KsAl4jKoj92X7nnf4ZN0CQzo6VW0UdLDl9yUGtxvD6WEI4PDl2jC/sziT6Aw1agVVn2XH4i/0KMDSYtOGX3Jn/SERiXZqb8AqDxLvFps4IJfB2OrJNx4g4MgViBgVUydXc5q6MzdiVToiost0yhqKOIvVu9dQkkbssT449YRIXJeUIPhTGrtSUwpU4K8C1XEmtSTiM4trlubEPWncfcI/KMj/V9jd3hm01hI5rCi5KTH5geo5VLPBQsJszJL3aXCEcjoi1FTt1K9AFVuYskLOrBYhRxsb3KINdLk3VLrp6RMV5EhrPZrevdPQ9xhb8yB5sTJ6NMdS3XCdlE0M7OyH6X5wCem59vmrgwV2Pk8o+9SXA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(6133799003)(55112099003)(22082099003)(18002099003)(261022075727099003)(10067099003)(261022115727099003)(261102123227099003)(261026121527099003)(261026130827099003)(261021130227099003)(261021123027099003)(261021133027099003)(261022105027099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026140227099003)(261022113327099003)(261026135527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ny9GWDR0dVpVblpCWnVORVhHTWhEanFUc0VtbHE3RkdPQUloQm1Fem04QWxH?=
 =?utf-8?B?Y1JIZGkyQ1hEMTZTYzNUbTBkaXhzN0NkTVZFd0loWVVjQW9pUVQ3Y29ZN3E3?=
 =?utf-8?B?UmxBQit0bU1kUGZpYW1ncFhDallLSTBubXZxRk1WSjlwQ2pURHIrSEFoNU95?=
 =?utf-8?B?ZlVkMU9oc2pzUUIvNWZGMkV5SFlNaHlsV3JxRnc2aS94SHZtaUF5S3BoODFJ?=
 =?utf-8?B?Um10clJPWUg2bTFqQWRoLzMzUThXalJHQTJTYWN3b2Vyd3Y2TUMyWlJIQ0lu?=
 =?utf-8?B?MGlxMDdheWNHM3NmeS9mRVRRUjc0TXcwd1QvY2hQV1pQUitOM2VBYnYxV3U5?=
 =?utf-8?B?dTNVYUs4aHpWQmZjcWZ5dm5JV05rOUpqOHdYRnF2Tk1ITFNYbjB0bkhET3py?=
 =?utf-8?B?ZUUxOFJjRHZBTXplKzc3cjJTUkFTMHFkN1czNUJsbUZobEl4dmw0QkVlaDgz?=
 =?utf-8?B?OE5iOFNnSVkwWnhOOE1ESmJ2UHRWeEVrZHBkWWNIdTZPZFBYWldnSjNJZkh1?=
 =?utf-8?B?b1NKcGFPOEpMZ3dDdkFCcFpDUkQ4amhhVktvNzIyZldFcHNTd1loR3pLZzJ4?=
 =?utf-8?B?V1lnY000M0RScDFJMWV1cGUycHF1RC9OMGlqQjhLcFVWbWFoVzZPYk8yeUFK?=
 =?utf-8?B?UURLYnFSZDdKSmsvL2JhRGY1Rm03Ty9EY2hzY3VPVXB1OEpJNWdaUEhwOE85?=
 =?utf-8?B?TEVvV2FyWGlyRGUwTkZQY2ZMb1p4eE85emtzd0cwV01pR2hCNUh6OEVVNmtO?=
 =?utf-8?B?SGF2S3RXZnduRmIxRnJvQ1VlVis1OHFYa3pISFN6TGxiMHVOSmFYSndoU1VF?=
 =?utf-8?B?TzZobGJwQjZ3UTMvaDM1NGVVZXRveGxiRXFsTldDaEk4ekRja25xU3IxQ2JM?=
 =?utf-8?B?aS9DZVRhcGFxOGo1MmxPMjAyV0hCM0RGM2FQcmxLN3F0WnEyVjJWbU9QdjZw?=
 =?utf-8?B?NlNMd2FuWGpWYzZSWG9aY2hMdVZ3aHJQVzdxMWI0RnZyQ0FZR21nb1lrWTRM?=
 =?utf-8?B?bWYwRDJVL24yR1Y5WGdvL3U5SlZ5WE1yMFBtZStyQjE1OU5Lb0FuN0x1UVdu?=
 =?utf-8?B?WU0zLzJBT2F2aUpMZGNZZkozaHh1bmxKRlhRRjh3L0JISURhSmtudi90KzRp?=
 =?utf-8?B?U2JHSnVod3NZRTZhOG9mSVJ2aGZCU3R6TDBraEVNZnA4blVEZ2dYaGwrT2FM?=
 =?utf-8?B?M3RSeTk3TW40Y2dXdDV3R25nalczcHRMdkxVVWRlS05oRFY4REt6aDJwRkRk?=
 =?utf-8?B?RG9DWkQ4eHFSeEJyZnpGRThIbzN5QkYyY1hRaGlHVjdsRUpneCt2RDRXZmNS?=
 =?utf-8?B?V0FyVk9zSlkvS2JNdGhnMTNPUit5QmgxbmFQUFl1L3YyNDd1ZHorM05kMGJ6?=
 =?utf-8?B?VWs0NCtscXVEazB4ZXE4Y3Yrc3JKV0h1VmNKTHZFT21EcEltbVhUYWhWV2ZX?=
 =?utf-8?B?bWlQSzFUMjErenRMMzBrL0l2M2VDSk11V0RsMVI3VTZPRkRjbFU0QWZXWTdJ?=
 =?utf-8?B?VlJYb3RpbmJ3R1BsdVhqOEZYN1NrVnIwalRtQWxsZkNjSWplNitRTVQ4bFhj?=
 =?utf-8?B?SUwvbDY5c1czWmVlc20zSmVHSVJ6SXNFQVNjZGE1MWp3WGFab01NZlBKSWQ1?=
 =?utf-8?B?b1ZCMmNrV2RqMDhGb0RaU1F0enNOWGhMTzVqRVZMZFRsOFhVN0ordzFlbkhW?=
 =?utf-8?B?OFBBbExNd1dVQjhBYS9DcFY1SFVPdU8ycWEzcjE0MnRrWm1FQnlEbGVyejdh?=
 =?utf-8?B?blhqak5GQytNQVBQa0J5elZkWXpaYk1oNGEraWlEQnl2SUdITXdpMzRkREpS?=
 =?utf-8?B?eCtJeHlFZnRuUXRqYUo1ZzdRRGI3NHNSQ2JFeEo3NWtrZUcyRnl0QVY0Qm1l?=
 =?utf-8?B?ekxDYWtGUTFXZkJ6cjVDSVpNTkhSK1VIZFVhSDFkcVNkZDVUUWZ3WDNxYllG?=
 =?utf-8?B?TlZEQUQwaXpDWW9Cb1BXRlRIMjJDcW0vYytTU0JmcjJnTHFFbTJqazB4a1l4?=
 =?utf-8?B?OFhydjM0VlpiUW9GLzZXMkJTU083ZWtHd1lycHlQMXNIZmJTNlc1V2ZaWi8v?=
 =?utf-8?B?SHhZVmE0aDFNcFZkYVp2Rk1mSDJqRzc0MURHY1pPZ1B6NFZhQUt1bFFDU1hS?=
 =?utf-8?B?VXpDdFZvSG5Kd21GZEhnQ2JDcm9pTDUyUWdtRGMrcWozcHd6cXFCZDdzU3c4?=
 =?utf-8?B?U0NhV0NVNVpKOEtQc2FObmU3Y0FRQWRneHdlczNFdWdWQ3lTZ0VSRU9YeWt4?=
 =?utf-8?B?ZTJPM2dYZWgxT011OU9HdHRlTkdmUlhqcUo2N3kySEUrS0xNczZMa0VlSE1a?=
 =?utf-8?B?c2NsZFByM0xuNXliZGVLUHUxRHRiNG9Hbis2eGxuYmpzUmRqcjJidz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edb29c4c-717c-4a9b-9947-08df56d2d70b
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:32:46.2573
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IA4sPF/h9Cta5ICeU7PwvL5krqKE2yWnoNlAnwLE7q+k46qY+a/x4h7cIjY8fCFvQ/SxW7zfyUc0FPPLl6gXFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7554
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 15:33:00 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25327

On 01.12.26 15:15, Quirin Gylstorff wrote:
> The LAVA job generator added by the next commits needs python3-yaml and
> python3-jinja2 in the lavacli image.
> 
> Base the image on debian:trixie instead of the moving debian:stable, so
> that it has the same Python modules as the CI job that runs the unit
> tests of the generator.

Now, who will take care of moving this image to latest Debian in the
future then? Can't we turn it around?

Jan

> 
> Rebuild and push the image (see lavacli-container) before submit_lava.sh
> uses the generator.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  scripts/Dockerfile.lavacli | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/scripts/Dockerfile.lavacli b/scripts/Dockerfile.lavacli
> index 763ed4dd..b1c89ca9 100644
> --- a/scripts/Dockerfile.lavacli
> +++ b/scripts/Dockerfile.lavacli
> @@ -9,9 +9,9 @@
>  # SPDX-License-Identifier: MIT
>  #
>  
> -FROM debian:stable
> +FROM debian:trixie
>  
>  ARG DEBIAN_FRONTEND=noninteractive
>  
>  RUN apt-get update && \
> -    apt-get install -y --no-install-recommends gettext-base curl xmlstarlet lavacli
> +    apt-get install -y --no-install-recommends gettext-base python3-yaml python3-jinja2 curl xmlstarlet lavacli

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
