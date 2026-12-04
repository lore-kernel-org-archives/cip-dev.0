Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.55])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8693.1796392577094813891
 for <cip-dev@lists.cip-project.org>;
 Fri, 04 Dec 2026 05:56:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=UElFaisl;
 spf=pass (domain: siemens.com, ip: 52.101.84.55, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e+FcnNgKbXYARWy6M6i5O0VaC/cheM4qbwrVwGZDOuQjLNpS93UCZbkn9E+V1h0tMn96/UnDBofH7Adv5Oxd52ugi6PjrHRI50pdtVB9SXoqDgss0NNiE4xa+eYSlnQpg4OXf5Zl7ARUHQzcfLHPXKMM+GsqqyqkreOeZn9Kjydp84/dYUBZ+pYitIfSfqhXHCR0EnOrCUDmfTBkklrO60c+E30Ijsf+bfByAw2NozhgD4cIP43tu+yZsDJ/t+6JhUcm1UlNMGrkl1hqFNO964iNXtHmxaBpaaDtT5a34lEqlFCBy1e6Y4ZBGhV6Rn/uGA/+8ZDvDz6F/V6pnHR6OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4kDOQHk36vyc9xcH9METGddChdpr64TYUXO65Q45+/I=;
 b=Qzqa4JOxorIN+R9d/reMt+awky5OLDEy8gjRjT96d88maRuPGc4j+9coyIXIKm82c6a+MTuGQqd8mj6fJhcM6Bii6Ho55ayr003IxQ280b5xlIh0/wxrJZxsEIonKoNdl1QifmuU7W4v8MyKgsHRQ5yTHEqHXxtuEEkbn44VtA/S4LEPrT2uOKA+aJ5hJh7vyFpZuZgwb1Xc5Xc+i6mfpoWEQDxG0EX5yizMVeOqcHmKeJuV2eFKn5BSfDTpwew14j8OLTHAd7dvzwgDU/efflIriF5orOnk7LCL0nl9wRDH1djrAQXT42tBuHSn+Y58QeEYV7cr67Py72htg7CcJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4kDOQHk36vyc9xcH9METGddChdpr64TYUXO65Q45+/I=;
 b=UElFaisl3w+MgdfPg42Wl3+OHTwLD3YIpZAFVuxQmuS40dptZ4DTux/GCoMrPbrj6fHFoIdikTSLn1Cm8OnscvSZCYO6UHn43G1U4xWmeMM05D7SdfMQj/sXaZNckEpljuW8Cpd7J6BEs8YMVauDS5r/hMK8SasTT+eWRxbVfW4V0zUppaYiI+H+fSCze8BDBn469Rek4SssX8koJv4xzKJnpzQg4hfBdg2hrR8maCHdV22rODz+g4bqLRE1Nn0D35nXlqFu1uRdhInre8V3vPrDtOFoVEx+PlRQWunHA+iNxJ4aGuXHnYEjTt5zPez0jdmZ3/RjofLV5KQEIqErew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AM7PR10MB3954.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:176::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 13:56:13 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 4 Dec 2026
 13:56:13 +0000
Message-ID: <4e39be4e-6ec9-4135-8fa2-ff3440fbabf6@siemens.com>
Date: Fri, 4 Dec 2026 14:56:12 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-cip: Update to 5.10.275-cip80,
 6.1.193-cip63[-rt33], 6.12.120-cip37
To: Badrikesh Prusty <badrikesh.prusty@siemens.com>,
 cip-dev@lists.cip-project.org
References: <20261204075516.175850-1-badrikesh.prusty@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261204075516.175850-1-badrikesh.prusty@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0084.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1e::23) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AM7PR10MB3954:EE_
X-MS-Office365-Filtering-Correlation-Id: 77ff4a4e-8f8a-4dc7-911f-08df520e5bf8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|55112099003|56012099006|10067099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: HQGoNW/ZPOGgXMor2uRkhdT/VblZIAh4GYkYxFq5LrWVGJbSEIOOYkpKMHSCRKtFmZ+UDtBV36slilcEPafiG13FQx7VCGaw+lpEvpMLnpz4SKJ/aTdh8APfg3SHNaVAt4TzSTU6gPx8CicIfPalei24keenmJqa4A96WcyPT6xaJ4ViAW5B8Sn9gHjR0+x3k8a8Fc5m8aH803h+1dNxgqr2mOSsU5KYEaZxg1w3kBo5ZvvuGJXnBNEDk6yglmYieGxUwvw3K2J4nTWtysl/lHgVOrLO/5YW/EmEbBoTUPk+eHWksMYyxqFYrX1t0yRgobT2r4pK9qFmq6VenPO0zgNvEZh9zOkVin8zLSERwnTdeQQ6X9/af+hW375XKKMGsE5xruK8tM4d+V1LiuGPM3p1lE1VcFjA+r2EvpgCJCEAD1alSte15EdBDmDoK6gzI80WLNt2uoJWyzXZyGToJme4QoJsbW+7/hi8bQHSxQ+qglnQQCK9WBV2xERKRgDgw9Ijr7WwHcvFswXrQqGJceOMXs0n03ivN4mox6mUMTDf5h8ywR6qI18ubSqjW28RZ2gX2UcdDx4GGjLWT5r6dNj9ih8OtZoQjr8EY4Xj+NvR0FYYl7AqNuzuCL/rGXqcA31Grd740eWwYXS8JPlb+MONKXaMc1PWobDrGTIkEVU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(55112099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWhnK3k1M2RpV2lRK3ZhUnBqbm9nbzJidWMvcmFpZGtXZi9SeEJLTStBdGVH?=
 =?utf-8?B?a2g2V0MrbWw1eDVtTE9Rc1AyZEVaUk93bVJBYXpZcjk5YjZmcjd4R2d0K0dv?=
 =?utf-8?B?V0RLOGRaN005SUVmMjRWTzQ4ZXJJOFNQQks1L3lNVm1iaWhKSURyNXJYNTdx?=
 =?utf-8?B?NDBBS2tabFZHcU9Zci9XOGJ2SXRKWVpwejJuZTltYjV3OStvak0rVGF2OEp3?=
 =?utf-8?B?MWFqYmNSWU5vRWt5UkV0QlBkbXprajJmNVF6WUhOSmpnK0pjSFZZaWdSKzhY?=
 =?utf-8?B?b3dQL1JMRVpFMnlMUnJTYjJxRWN0QUZLYktqWGVHaDJRZFFwMEJ4NEdabFBu?=
 =?utf-8?B?UkZEbVRtZnFIdTNYd2RIbzd5ODlhb2lRUkVVUjh3cjdYWVROQnhQWWQzMytP?=
 =?utf-8?B?bzBGRzJMSWptMHBPaXNSVFNqWlYrUDJHdlJyWUtNRW1DOUs5TFlua0lvZWxZ?=
 =?utf-8?B?SkRyMk9rQW8xempESVlWcEtLTHhjMGY0dk1tUFRlcXZlMjhWL3plNmpxVWdh?=
 =?utf-8?B?b3EvVWNWUWM1SEZ4RGVKM1UzSjl2ajRqK3Qzby9EUnNRM0x2VGVGT2h3NmF4?=
 =?utf-8?B?OFZuT2hkNElsbnZFRWxpYnNwZDk3Nk45RUI0eVJNajNuazFIMDA0Ty9IYW8w?=
 =?utf-8?B?VEJKdG5FcWpZMzNWMjUrMGFGYWhYLzg4MmFhMTE2TFc2NGwra2F1OXpubWtu?=
 =?utf-8?B?RG5JdWppMVVkK1ZxL3g4S2RCVzFFc05od0VnNW1yV09naFZxcld1YnNIdlBF?=
 =?utf-8?B?WEdXTm4reVRUdGxaeFVKVzBHaXhCRy9IN29TVGtDM1gwMm1tK0pINFNJRlph?=
 =?utf-8?B?U29CRWRvU1pPVEJuUGVIMGIraE84bW9xZlJnaHBaQkR3ZnZwVlVydkMrQnpE?=
 =?utf-8?B?U2dCMS85VlZ0ZkxSeCtlOG1vWUpUTHgyT1paY2dDMXd2YlB0NmIyRWlUYmVN?=
 =?utf-8?B?Q09BNWljVXEvRFZHaDRMdDNXd1daWUVGMFhzQ0duWGMvRWtMQ0MxWXpnckVj?=
 =?utf-8?B?MHQ2YXFYUUFKSUloRUpwbEtJSjNKRUtjYTlEUUZxR3drTjFRaFlvU3hRSTgv?=
 =?utf-8?B?MGNuTzVyeHh5em5PZEwwSkRmUFpjUk9VN2FnL3NDN0tIaGpKV3RUek9IMy8y?=
 =?utf-8?B?SmdJRFFOL0lLSk4zN1FFYnphR0JVZXAxU1N1NHpKYVVaRzNVLzRqeGgyRGlP?=
 =?utf-8?B?V3ZQVUFJLzRKN3ZOZWFhcFdNcE8zbmxaUTQwYTFKM0FiQkhUTjJ5c3ViT2dl?=
 =?utf-8?B?WkNheFdWam9IOFM0K3RnZkdEVHhqcEJ6eWdydFZuMDBmWlhTbDd2VlZ0cEtU?=
 =?utf-8?B?UUNld2lMckFzbEwvdDJRNFlkVG0rM2UwOUdFT21rUHhuQWI3VjYrQ2pSdnF6?=
 =?utf-8?B?Z2lpcnFscXJ4c2g5NjVxNWpyUGcrZ083Ry9tZVNhaFBBdnVuY21lcGduMXQ3?=
 =?utf-8?B?eHN2cjk5cndxRldWZmh6bEZiNGRidG8vUTJsckJNRWFnVHZONjJDS1huK1Zr?=
 =?utf-8?B?SmFHNHJka3F3R1JYVUU2aWY4ZjBnemJ4eGlQNGFReGpjSTQrNUxzK2lVV0xh?=
 =?utf-8?B?cjJhWHBqNnZNdVhwSWtEK3dVODJIZVdXclRjb1lNdUN5bGNXZzZIODQ5Mlo0?=
 =?utf-8?B?RUpKRkVRcUNpYmMrYXFqTGNRTmZiY2tkVnNBT2FpUzVPdnY2bUdKSXJKM0JG?=
 =?utf-8?B?T3dNdXBXbStmZkZYV1dXOUVhc0wxanFoYTUxSUdkUDZkbXF5WkJCR1hVOURY?=
 =?utf-8?B?NHBUQzhrV3grVmd4NlZGSFdNQ1FyeVhGdUxvVTFtYlJCRnkvZUMyRzZWWnNO?=
 =?utf-8?B?a1pVd250aFVNaDlDei9ycWVLZmM4UTBHN1BmcmxhZjROWjlhZFBYeFR0UmNj?=
 =?utf-8?B?TkpsS3ZaSk44ZUdjai83QTZUeDZDZmNvQXA0R2Rwb2pjaFc5ZmMwR1dPeWs4?=
 =?utf-8?B?L0Q4OFYzYjR0aHR2K3RjVVI4RnZQd3Jyb3NlVXdYd0ZEa1VtVUR2Vk8weEQz?=
 =?utf-8?B?cVN3dzF4Y0IrRjc0TFExRGFiUk9NUXh1eTE2b0tEclRPdkhaT1dBa09YZkpB?=
 =?utf-8?B?OVQyMk5JejJqSDREdS9vdVQ5NXg2bkdQT2UrKzJWVnp6elBGeFd4aWFKM0tF?=
 =?utf-8?B?bVYxc2RWWFMwSUNFSEprTytEN0cwL1FTT1h1SjJhYjdLbDh2U25VWXlPYURO?=
 =?utf-8?B?TWNBRm5UNjBGQVBETFgzR21IN2xKdHlvM2gvc2VwM0I4TEplT1FYNEo5YnZF?=
 =?utf-8?B?VENENEZla2ZUTGFSZjF0enBZSE9kbG5Obk03Q2tkVnFZTHRiY3Z6VGlSQ3dM?=
 =?utf-8?B?ZEx0UmJrMUJaenJUNjdOUUVwdk5GVFlqWkR6K25jdGtPUS9meVpEUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77ff4a4e-8f8a-4dc7-911f-08df520e5bf8
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:56:13.6804
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ug6vBbgmro7H3JIlp3G40Ag6BgkFo8H55epaNnIyZX9sY0vKkFB0UCq8Spm8GeJV3hAe9O9o/su6YATAxmYfhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3954
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 04 Dec 2026 13:56:23 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25308

On 04.12.26 08:55, Badrikesh Prusty wrote:
> Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
> ---
>  ...6.1.189-cip61-rt32.bb => linux-cip-rt_6.1.193-cip63-rt33.bb} | 2 +-
>  recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb             | 1 -
>  recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb             | 1 +
>  ...{linux-cip_5.10.272-cip79.bb => linux-cip_5.10.275-cip80.bb} | 2 +-
>  .../{linux-cip_6.12.118-cip36.bb => linux-cip_6.1.193-cip63.bb} | 2 +-
>  .../{linux-cip_6.1.190-cip62.bb => linux-cip_6.12.120-cip37.bb} | 2 +-
>  6 files changed, 5 insertions(+), 5 deletions(-)
>  rename recipes-kernel/linux/{linux-cip-rt_6.1.189-cip61-rt32.bb => linux-cip-rt_6.1.193-cip63-rt33.bb} (59%)
>  delete mode 120000 recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb
>  create mode 120000 recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
>  rename recipes-kernel/linux/{linux-cip_5.10.272-cip79.bb => linux-cip_5.10.275-cip80.bb} (68%)
>  rename recipes-kernel/linux/{linux-cip_6.12.118-cip36.bb => linux-cip_6.1.193-cip63.bb} (59%)
>  rename recipes-kernel/linux/{linux-cip_6.1.190-cip62.bb => linux-cip_6.12.120-cip37.bb} (59%)
> 
> diff --git a/recipes-kernel/linux/linux-cip-rt_6.1.189-cip61-rt32.bb b/recipes-kernel/linux/linux-cip-rt_6.1.193-cip63-rt33.bb
> similarity index 59%
> rename from recipes-kernel/linux/linux-cip-rt_6.1.189-cip61-rt32.bb
> rename to recipes-kernel/linux/linux-cip-rt_6.1.193-cip63-rt33.bb
> index 8da2d14..7d80ea4 100644
> --- a/recipes-kernel/linux/linux-cip-rt_6.1.189-cip61-rt32.bb
> +++ b/recipes-kernel/linux/linux-cip-rt_6.1.193-cip63-rt33.bb
> @@ -7,4 +7,4 @@
>  
>  require linux-cip-release.inc
>  
> -SRC_URI[sha256sum] = "805490d21893c71af2fe8dcc4e45fa5a1c53619414894072390d6b3ad9fc79b6"
> +SRC_URI[sha256sum] = "0e876a9ef7af01f59b83429cd24966b640fbc9fe77682ba2a7ec515d7a563cd3"
> diff --git a/recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb b/recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb
> deleted file mode 120000
> index fd2ee35..0000000
> --- a/recipes-kernel/linux/linux-cip-rt_6.12.118-cip36.bb
> +++ /dev/null
> @@ -1 +0,0 @@
> -linux-cip_6.12.118-cip36.bb
> \ No newline at end of file
> diff --git a/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb b/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
> new file mode 120000
> index 0000000..cc6011f
> --- /dev/null
> +++ b/recipes-kernel/linux/linux-cip-rt_6.12.120-cip37.bb
> @@ -0,0 +1 @@
> +linux-cip_6.12.120-cip37.bb
> \ No newline at end of file
> diff --git a/recipes-kernel/linux/linux-cip_5.10.272-cip79.bb b/recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
> similarity index 68%
> rename from recipes-kernel/linux/linux-cip_5.10.272-cip79.bb
> rename to recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
> index dad120e..f50b0c5 100644
> --- a/recipes-kernel/linux/linux-cip_5.10.272-cip79.bb
> +++ b/recipes-kernel/linux/linux-cip_5.10.275-cip80.bb
> @@ -11,4 +11,4 @@
>  
>  require linux-cip-release.inc
>  
> -SRC_URI[sha256sum] = "d3a621032b579b47692c9127b3e2c643d508e394c5e25f6a6a2606a6571892ca"
> +SRC_URI[sha256sum] = "ff914f7cc46f1dea726c32e490c4f246ffb885dc52d94bf49c7e6eb835bb7453"
> diff --git a/recipes-kernel/linux/linux-cip_6.12.118-cip36.bb b/recipes-kernel/linux/linux-cip_6.1.193-cip63.bb
> similarity index 59%
> rename from recipes-kernel/linux/linux-cip_6.12.118-cip36.bb
> rename to recipes-kernel/linux/linux-cip_6.1.193-cip63.bb
> index fe927ac..45795e3 100644
> --- a/recipes-kernel/linux/linux-cip_6.12.118-cip36.bb
> +++ b/recipes-kernel/linux/linux-cip_6.1.193-cip63.bb
> @@ -7,4 +7,4 @@
>  
>  require linux-cip-release.inc
>  
> -SRC_URI[sha256sum] = "44f217dad9f40bf17cbcda7e5ef62940ce05f35347e036a65b90a8094c76f4bc"
> +SRC_URI[sha256sum] = "0a47d209adb099db4082b73def1cda1c07267cf465c14a62f376503e2e5f1239"
> diff --git a/recipes-kernel/linux/linux-cip_6.1.190-cip62.bb b/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
> similarity index 59%
> rename from recipes-kernel/linux/linux-cip_6.1.190-cip62.bb
> rename to recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
> index 831fbc0..be528a9 100644
> --- a/recipes-kernel/linux/linux-cip_6.1.190-cip62.bb
> +++ b/recipes-kernel/linux/linux-cip_6.12.120-cip37.bb
> @@ -7,4 +7,4 @@
>  
>  require linux-cip-release.inc
>  
> -SRC_URI[sha256sum] = "404a492ac47b321f2657e1345821e9aac16bb07f8d8703ca1774f59016fa6c3c"
> +SRC_URI[sha256sum] = "ccd4efa9830142f8f9d094ca610f767f39b6b7aaf790ed0565f2f09dcab3911e"

Thanks, applied.

I will also follow up with patch to our update script so that it is not
trying to downgrade 6.12 to the recent bogus release number again.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
