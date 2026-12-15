Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.26])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.94935.1797318445259873436
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 23:07:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=tmZWk9mN;
 spf=pass (domain: siemens.com, ip: 52.101.84.26, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q5c+JmkOP5oeA3KYmIga0naUUmZLw4GtGQc4DcYHMcAXUTCiXR2YrhhH/mZZP9ZQaIvRgJBTcKeaID5GreHwMsJOBZpCCiIrDz06pK4oVaTqLuqLVA4quNW/YsWzZOQ3z2aLTNrEAnb9um5fa78vYYP/+hyHmpB7fp0HvrjRqrSxmospcmfwRVjnAe6LJyZYLPzWXo50VBzqYKpeuDrZ5/j6TCl9EfVnPanJeKXwSIZ+qK4Yflylq58SLxLoPgJOmBzJiylaQQg8z0udiKRxQ5mT30V/gytZ7PqQ67CZwiZ+k2Jz2l+w/KvaU5zaX1kMwa7fLfyNkUtCIasXyW1kLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gz/61Umi/gI214udcs40zRZbXxM/AeYGWgK1BLv4Eu8=;
 b=Ug3/liPK/sC/X6+1Y+wHsfuxvo9syVk7II7/J9W1ZgF+x0pZVHTpWlPAQ/WiDFeSG2T5rIL0WBEbsnB5T4dekuTnsmOXMmHXS1a/PWK9JJP8dxPGLM6rcm5ZoHvwOF+I+sVh6ja1jeJWe/1mxqXX4PEGL9uXqeqNBWyJPvcEKeqL+4N5bkOHxI9z6dOa/AMPnOW5Z3hP0HrggW/ftHdMgD2p+sl7GfbXUiH5Lh033sgZeMtt6HVZxyHOpyhp6c0cXGDIo0bXYOfwP+/bPlPSLBUT+GDNGBlSYiBR8+9gGhulWwJuwYcRwheem+AYZbN9K61W+6SDHHNWbsFSpRFw+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gz/61Umi/gI214udcs40zRZbXxM/AeYGWgK1BLv4Eu8=;
 b=tmZWk9mNznorEOUmMfARiL4soS2COsx47vSwJRo857D87/8+Zm8Le4xIU0Pc+ZVW8/auXfb3Hn2YJkCZb6AztiVcR1XFYnQ70fqLzXmnJI+7mAnlJM5Zwre0vBPAdbooaSZDXAiG5GrfkoAGGSVbSTDy4RV/LFHYvGAFZqD14/rvdO/WnIbGAujUAyHK/y1j9Pii75beRsBotyKGMa77j+SwaxmDZC1607eZc2nkpCu/KcWo++NvDp9FFUcFOsAaWrbGRY2ebiPDaj1PkZTe4cfk1UC1kiskNH6mAhtBCw6OKRuIOWVVMUvNcle8vVyQ4t1A5uM2w2mrPu9lG7S42A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS4PR10MB5197.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Tue, 15 Dec 2026 07:07:21 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 07:07:21 +0000
Message-ID: <2c7e96f0-b8a0-4a85-83ab-415563a619d1@siemens.com>
Date: Tue, 15 Dec 2026 08:07:20 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v2] initramfs-factory-reset: use 1M block
 size for wipe and show progress
To: Badrikesh Prusty <badrikesh.prusty@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: quirin.gylstorff@siemens.com
References: <20261215065143.660557-1-badrikesh.prusty@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261215065143.660557-1-badrikesh.prusty@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR5P281CA0057.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f0::15) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS4PR10MB5197:EE_
X-MS-PublicTrafficType: Email
client-request-id: d2ca3aff-e28d-48d0-b8de-9b6378cd2d26
request-id: 24fa46c1-f68c-4d3c-6a03-08df5a7a105f
X-MS-Office365-Filtering-Correlation-Id: 24fa46c1-f68c-4d3c-6a03-08df5a7a105f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|11063799006|261009223027099003|6133799003|3023799007|55112099003|22082099003|18002099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: nA+xsTMwhMOBWj1s6y7MnYqBDKKlBIM2qHAimbJ851wxa+VdauntsVbvn49WcBOm0CpaxgkDtodLSuV83oO57oa79pK8QZ6Uc22qvzPIfZVcaOaYcwNYP2GacFsrGydYEe3BvwuNqwAgzrS1RB+6Y4tHYKiDWU0hICjQOViLUjgphGbp7WkRVEyY5LYIgA/sMF2l4ylxG82/RqFi5HbdAKveWe0nCc3SujgmN9Vdq5dN1hMvdkKTrKYp09bGNrEG8Id8u7A1MKSvRR6GYeRN7xMmhjFuUEOFFV74wd3aT66zZ+/WyEtbgoLw/cZjHVxhevkeDuN0s/yxduWxekehTneWS2+DTgK/oriIPoNb3v/8Z+b7PertOKNNCfRHCArsYEwl66GfMwT+/jd7Vgq9qIkBH2HgDrEWthgUZUxzWIB7wnu6vlMO1/+4Kd7FGsSoPKZHsgEVEjFyYsUbQNZcpIkjriiLcXLNk4Lsaqw6RrCGhX1zcr+A6pIr54K5jMmqLNegdl6U7SLjNp08QXzAMGj00oruwdVi/OSXqCrhFNfgz7MhExWQj6p5MhZjWHCYnYT1AKKfSQZWAePGoqz6fAyCSYUf47xdviM2Flr76eWWZjcAOQHpZKhqVl4jADP0C79kGwZeCgbDvDzjR1aaIQlKqh6rR9SaD5t8IziZqHA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(55112099003)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aEcvRFdNUHowRUhDU1QzQlo5TTdWcmhpWDFCUitveTM4V0xBT3VDbzFKREFk?=
 =?utf-8?B?Y2t5ZlRoc1ZFZmppclJoSWNObkdYM3QrUjFQQTY3bysrRldpK1NNWmFYNVYz?=
 =?utf-8?B?cEF0WVpvRXRMYWN5dmMyQXdVT0NBR1lXcTZBWTBtZHE1d2ZheDFiaUdNc2VC?=
 =?utf-8?B?ZzlBbXR2RFFhUW1Gb2hXdGlaTDZBc0FFZWhuS2RUN0J1bHVBQSs1RG5TN2RN?=
 =?utf-8?B?eWVtcFRhb21Bb21LWDd3YlNPaDlWMitYYnJaU3FXRG5uTjFQWkNTaFpPU1Vt?=
 =?utf-8?B?a3djUFNIMlRIbjlRSEpLRHB1d3R4S0pMTitObjYwcGZERVZTeHJBV2Z0UkJ3?=
 =?utf-8?B?MTE4bzhVRDUwK2gvNVBxSE4wbXprbEhWNUthZlQxajZsSjYySjUxQ0tOSzJ0?=
 =?utf-8?B?a0p2MFcvcFhEUFB6c3JqNXRHRVIyUGVNcVFadXZiUEhzR2xacXpNRjJabHkw?=
 =?utf-8?B?T09IMnN2ZnlFQWhMcGtMN05CSTVnSFhzd1lvbGwrSXdYZGlPcmxkRmpYVXcr?=
 =?utf-8?B?MG1DbDQzKzVEMDI4dWxxRjBhZEVqdkxRMEd5M2duaTRQVldtaVJGT1UzZ0Mv?=
 =?utf-8?B?QWR3OVIzK0duK2M3TjhUTUxIZDlvQSt3SldNbHpoOXlGNkV4VGFBSWM2YXZs?=
 =?utf-8?B?V3ZFNGQxbFQrNzdRMUp2RnBBc1k2ZTlnOGR3RE1tRkZmRHRXSlRRaFpSdDNO?=
 =?utf-8?B?dU9mcmMyNGFESitFWG5talA0Mk82cUE5ZWVqSS8vYjFiV0RiSUFIRmNlcXJD?=
 =?utf-8?B?dm1DQlJTUVkrRzNKamdTT3RSdldlRHN4T1dWOUxWNnR4UDdvVXowTHlrWDVG?=
 =?utf-8?B?TStLOTVDMEJvNXNhSEVQOXZlbmpRRTVVOEgwMitPblIra3J2eTlkNHlrS2Mw?=
 =?utf-8?B?WlFCKzBYUE8xYklMVVZ0VWZWZmpLTkV2bzd2R0dZeVlVSGxsc3Jjeno3RE9r?=
 =?utf-8?B?Zm9TUEVOR3lPRTZBSHd0WmtnU2hQVENnaStEci92UTRmbys4aXNFdEliY281?=
 =?utf-8?B?bm1QdHMwbmdsdExjc0JYc0YxNHorTGxUQkdrOTdSSDliWEhIVG5lY0k5RXFY?=
 =?utf-8?B?UjFFQVpaTEphZGhVUTU3YTBzTGJCSkp4bzAvdWhQU2xuQ21OVGZkVXhtRVpp?=
 =?utf-8?B?V0VmR1Q4ZHFGV0RpTnFGZCtyQVZDVUlOOU5HSzd4Ny9ad05jTm9zMXBxR1Az?=
 =?utf-8?B?QTNPcTdLdVMyL1ptVGxQMTltOWpVc0Q4clRFV2lXTkNhd0E3QWNITUtVNGVH?=
 =?utf-8?B?WWNzVTB2U1ZvN3A5RWFJcXpsZWhONUVFRGJWOUdJd000VldsRGo5RDNoWkZx?=
 =?utf-8?B?SHRqRzBPUUdKd1hRdE9Ja0JJTjE1VXB5eElRc2VHN3k0ZWVyQVQrRUpQVzJt?=
 =?utf-8?B?SW00RWFqU3JlTXBpN3IxTk9RYm9walVUdGdyTCtOM1Z4OXFlaW0wcHRkUnM5?=
 =?utf-8?B?Q2dNQVl0OGdMOXM5OUlETC9DOGlqeTBqTGZLTUphMGlHRzJUQ2NLT2ZDRmUz?=
 =?utf-8?B?RGZ5bGtyT3BCdVpCRDBMcFZlUEdRa2pRZ1k0TktNTTdoTVA5cFZaRGVQVDRM?=
 =?utf-8?B?ckZvWVFveXZYODdINlNNQk4zNHhFN2kxcTBmRExJNEhlc3ZwSkU0dE1OU0Rr?=
 =?utf-8?B?Qld1STZnLzNwRE9QYzNhODlQS0IyblRHWUZoTXpqUnVDNy8vVTU2RHhkUkRU?=
 =?utf-8?B?QWtRa3Z2UG5iajJnd1ExVERLY2NOcW5zbGdwQ1puaEpVcVpWejZZREh5b0h1?=
 =?utf-8?B?aDAyTHlQVGsyNkxTTWsyN0pnK2M2QXBPcEk5UW9WRnllSEdJTTI3QmVGWWtS?=
 =?utf-8?B?Q2lJemJTMU9CSUY0QUxuTzRFaGtlaDZXbTZLS0ZQcTQxeFVmTTd1OWVmVU9k?=
 =?utf-8?B?RnBUWHkyV2NTNzNyYzdmZmF0RjdxU3JCeXBqVnQ1OEZqMGIyV2F1SVJjTmVI?=
 =?utf-8?B?dDQ5Mm8zK2NnK2l2eWlNQkJ0UEhFeWhaVEIvZzB1ZnlVQnlWeGMvTVBTaWhy?=
 =?utf-8?B?TkFWU1c0SGNQRmNLMDYrMDFtL0xodUYzZlFuc0FodzdoTFppb3BxZENqcGtF?=
 =?utf-8?B?T1MrQnhSd2xybS9SMjZ1UjkrOFRKNEpod05wSFJKZ2ZvSWs5S3pEUUo2ZzI1?=
 =?utf-8?B?ZW5WVmlyQUt2U0s3OWkvdEoybW42MjduekEzUlNsM2xPTEdFMTVFYXplMHll?=
 =?utf-8?B?YW1OeFdpakFka2FnVWtIbGRUOEtMbVdKSSs2aVdOZGZPZEdDVXpMcTV6QjRm?=
 =?utf-8?B?VnJCdFNGNUVkVFhpMzhzMUVqNllmbm9zT2xlS2hKMUY0YXE5NzgwRVdiUW1j?=
 =?utf-8?B?TFNTNGpDWFFucHpuMGRTeVRadjUwRm5YTHNvWm93Lzc4SWtWRUNWUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 24fa46c1-f68c-4d3c-6a03-08df5a7a105f
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:07:21.8231
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Tky7KizizzebySmw25z5H/uzTaLXo1r2cuaP3cmbfsBrhZToYiHzh5pDc6pCvlBAdVIc7CThw93aPgIDef7XNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5197
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 15 Dec 2026 07:07:35 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25395

On 15.12.26 07:51, Badrikesh Prusty wrote:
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
>  .../files/factory-reset-script.tmpl                  | 12 ++++++++++--
>  ...ok_0.4.bb => initramfs-factory-reset-hook_0.5.bb} |  0
>  2 files changed, 10 insertions(+), 2 deletions(-)
>  rename recipes-initramfs/initramfs-factory-reset-hook/{initramfs-factory-reset-hook_0.4.bb => initramfs-factory-reset-hook_0.5.bb} (100%)
> 
> diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> index e9c76d9..27201d4 100644
> --- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> +++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> @@ -73,10 +73,18 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "factory-reset"; then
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
> +            if [ "${rem_sectors}" -gt 0 ]; then

This is redundant, dd count=0 is a nop anyway.

> +                if ! dd if=/dev/zero of="${target_device}" bs=512 \
> +                        seek=$(( count_1m * 2048 )) count="${rem_sectors}" conv=fsync; then
> +                    log_warning_msg "Could not clear remaining sectors on $target_device"
> +                fi
> +            fi
>              log_end_msg "Finished clearing device $target_device"
>          fi
>  
> diff --git a/recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.4.bb b/recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.5.bb
> similarity index 100%
> rename from recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.4.bb
> rename to recipes-initramfs/initramfs-factory-reset-hook/initramfs-factory-reset-hook_0.5.bb

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
