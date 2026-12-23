Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.27])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9750.1798030322420957812
 for <cip-dev@lists.cip-project.org>;
 Wed, 23 Dec 2026 04:52:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=f0N93/IE;
 spf=pass (domain: siemens.com, ip: 52.101.72.27, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MDsK9U0pd6OGdCoCFXiv8cl/2mTBWND8RDohZ6fw/B1G4PDv94HOBLU5P3RhRXK+0ilDH5R6rNOuZjW5TdrspL1rKvbPSWd+CoeVvjJD9p7X+aBWSqv6tCXEW+TI7T1fqIfEA3N9Hh59S/f29WoS54b8pA9KC6v2OEBvAIQSvDa52M6GE7FmlUm+jwKr/7M2UOTxxF+2jao6q/k/9WGkGE1is1L6xpW8wjGXICSuqOT3jU2Ethg857Cufuv3dnOxdMJxPNQ2NK3v7IFVrn/U1sKEb8rx7zW680E3SK2m+fXTteEOMMRiY/0j3bCDgnHlsLH2SOJqRqpkuT5cfCHsxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RxbPM0m8Eie1kED7X6Yg27iiwOI+h6BIG07Q3haekuA=;
 b=it0eFhptAYSiD4vqfaOCB1yOk5fvq/Uank66kcftsqsB5AOf5AZG88jjFQtY2qxkfNSbE9XC2a77DTdNES35iG/dXnF9EF+WJb+f0/TfHQ8zVuH4xV57QOEEguEeOZwN3pYhRlItduTb/0lvtMCsXDL4ImAPibXUvv5z3MFZHDrlX9YNP2qtHBtz0tTamOF5CRDwZaqvG/tOhrjEmEkFppkm1KPiu83hzoC5sNLFxZt5qK92fxQr0ZGo3wQZYa2Kxq9fRqv0zrvEFJkjy67f0A+G9vGWTJEY+QStr8u3LStwQpnJAJ2JScb7iQ9N962brLGDbepbfsb1t4dIHb0SJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RxbPM0m8Eie1kED7X6Yg27iiwOI+h6BIG07Q3haekuA=;
 b=f0N93/IExMpKa55jJMBaJybL+zvcNBpZvC3EgSdDfcUSTfOhDU2B/65ZltMyE/Tr0+rNVNs3DuHswAzHCX/OT6mbpJqj8e7xh17dN8y50EQYi1dqpGyvwJGGxKqg0qXsfCAek3fAB070YjzZrTSwJN8H257vB4CqBuhljFZdo+8Gtl1H5kgC+me00Ske7vsaEPfpSPOlmR4wlOhOIls6zrRLDkE+fnr5/MeN4XP50CiEPAxknF42YzwWp8yCod7j7V/PAi2nBzU6tVk9/SV1HC0TXyPVRa+6J9WONjGdsV0FSRkPsAMeYn0MTIgpkW0ft1wNi8/MKXXAJnaphyQq3w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB7490.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 23 Dec 2026 12:51:58 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 12:51:58 +0000
Message-ID: <308bc585-a1f1-4c69-95cc-5b289ab77539@siemens.com>
Date: Wed, 23 Dec 2026 13:51:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v3] initramfs-crypt-hook: emit TPM DA
 lockout metric
To: Sercan Sari <sari.sercan@siemens.com>, cip-dev@lists.cip-project.org
References: <20261223073309.3266720-1-sari.sercan@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261223073309.3266720-1-sari.sercan@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0151.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::14) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAVPR10MB7490:EE_
X-MS-PublicTrafficType: Email
client-request-id: e634c0bf-bc6a-41a9-ae22-8175d91a2296
request-id: 2e3676e3-10b9-4864-433d-08df60f387fe
X-MS-Office365-Filtering-Correlation-Id: 2e3676e3-10b9-4864-433d-08df60f387fe
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|11063799006|6133799003|261009223027099003|18002099003|55112099003|22082099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261022113327099003|261022075727099003|261026121527099003|261021135927099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: JncwOuRmzp4bmI/tkFGsq2JHVun7K6dhuGswfXGAyfyPQkujMSVVD2bFCjAxEEWg6i6v6sAHYuTcvljpdxFCvW+4jhNqDIDvMKskZo5d3KShJanB7kul+jS1ZJI1xdIRHtTZ6FQNUaS35D3mZVsOyD+Xun+7J3Ik8unUXmyr3RddzrjsbgFMczKeF1ennau/49MHFr4vfAQcv7fVoNf0eKmt94jbC3de3FSTk0+JRjUqPzo1Vt6vqD/kE3zA+gN9unW+Np1Xj8fwAqGiI1jfW1BP0IwEr825dLDh970uetVDwktiMh7AzgEneUttc33w40QuGzomVIugFtn9gRgnCpOuyX0Hg7XD6//9/qrQwyBdwVXBiDcFtx2lLL7XaOsqspwIFK4ohEKrlhfmsIcmlaCDueLT+kKGqsWezx4OjblmPwOTxeVnDcb4Xy0QD5cGW/8bNJ4ofCE7DPHMOemwRkDlFzua+oQJQVvOcVTtkYOdAk3uRsZMG/+zAnUDD7/o1STqkUh7pPPRb0XxhjsYjA8M4K1Kt0czBCqG0faG3wmZS+lcLcaGmocWr4dO/ST4ZiTkdyvSAsHHCucDd502G5gi8gOG3wXBQC7s3DbhE0QULR/Z1hgHACL6TEWtg1yo/VBCRunI+lalXXIEksknoVA61GDGLemHObJfj0s5oKk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(55112099003)(22082099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261026121527099003)(261021135927099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MzVTN1VGY3hhakV1Q0lBL2xNYWp1RDdmYjZyWUFBcmFWWnBjTnYrU1piTHVt?=
 =?utf-8?B?MFhmWXU2aFczTkZYUExrSm9TemhrU3FRTCtObWxwNVZHNmRpZkxVZUFMZWx6?=
 =?utf-8?B?Zm1SSWhaYi9SZE9kdXhsK0ZXN0lKUnJiRXR2L2JGR1A2Njk5dDFGUU81dzRL?=
 =?utf-8?B?NXNuM3NGQ0UvZ0MvcmVnd1RrNWZJSEMwWmZQTXJkWDJpVW9JcFZXWStHTjBw?=
 =?utf-8?B?UWRyNW8xbG1JYW9xRnA0a2UyM1lMbFFOcWZ1eTRHSG1vRXdFYmkvRmJoeDBS?=
 =?utf-8?B?TkNQNkpaRmZtRWNDUlF0c05QNHJqbm5FV053WkplNFl5QTNqZkdHSy80ODF6?=
 =?utf-8?B?Q0NqMU5OVEQxd3JmZEJ0ekJ2djlNTGQ2SXRJa0wxYVVVVWlHUnRLYTJsUmUv?=
 =?utf-8?B?YjNKNVZ1Zlg0cHdDZm05U0dXMWdmT1lGc3lYODNjZUtLcWlWVlNjNHFUTGha?=
 =?utf-8?B?YTZ1OFNZYnVGZHV6bnd4NERNSmRqVkRzUUpzV3BoMHptY2ZkYUpsTjIzRVJl?=
 =?utf-8?B?cmN3VHlIR0F5QlZkSXNPcEZMdHJVN0dMdm1ETmM3QUNDQVpYamhOcVVMZTB0?=
 =?utf-8?B?SjdvNDVlVmxFS2p4UVBhY016Q3VSNitjTjJLRU9SN1V5OG4xNi9FYzdOTGt4?=
 =?utf-8?B?UnJRVEM0Qk53eGFwSGlETk5VSEo2Y2ZFdGppc3EzZkROSUg0cGRoTS9YMisx?=
 =?utf-8?B?bUh4dXArNHlML25KZ3ZWSngrR084YmJSSTFlOVJkeUh6bUNTdEpUQ3ViRE9r?=
 =?utf-8?B?ZFVOWXNuNmhYSGVzRlZMWitkUjQ0TVV6ZWhzQUpGNDR4NkwxbXlrMUhUMUFF?=
 =?utf-8?B?bjBSZklUZHExTnVPSWJYK3ZtRXNINVgvMG1YVENHRENBdi9OWS9nQW5GV2ly?=
 =?utf-8?B?Lzd1b1FIVW1hWm1VdkdFcEYyK3pHMm0zZlB6d3lYZHp1T1dXdnMwdGNraXJy?=
 =?utf-8?B?SmU1ODRaVDM4Wjk0UnlHc210VTdNMnVmMXJBbkY1TkFkcVVJM0JDSVRDb1Ja?=
 =?utf-8?B?QzZZbXJGL0tQeXpDTlRHQi8rVkhQVGh2VzFWb2t2QktpRjJNT0NmNTlQNEQz?=
 =?utf-8?B?a0E3TWIvQlZsU2Q2U3JldkRuSDZsYTVEM0pRY0d1Rjhpalhzc0hJUlFFcXky?=
 =?utf-8?B?Ry9oRVRacjdFbDFmKytReUpVTytVRlY1RUErUUlJNVlISFFvcWFnTm5ZazBs?=
 =?utf-8?B?bno3Ni9Qb0ZNT0V1TWNMOG9yeGVvYlVmbUVmY0ErZ1VZbGg0U0IwSjA3OVdx?=
 =?utf-8?B?Q3pPUmI1Yy9JSmtrZ1lqUWJlMDVEQW9VaHRIK3d4bTRZT3JoMlQxbXdPZ0dI?=
 =?utf-8?B?bjF0TjZsTG04NnV5UXdGM1dQbTFpSnNJUERXenUvWkZ3R1hDRmtNMGFzdHVu?=
 =?utf-8?B?SUhxSGJiWjNhWXp0TC9GKzV2V2pHenNmRE5wbEcwUW5YT0tmMmZCSDFJZk13?=
 =?utf-8?B?Q0hKVzNScVZhR3FYdkMvWDBjUjlSc2ovYW1KeDR3OFd2bXhRYzBKem83Y0Ev?=
 =?utf-8?B?NmtvWFJFOXpCSks0UHF4a3E0NEQ1MVZTbUJqYXNEZS92ajgwRXltSFB0Ujlr?=
 =?utf-8?B?aUdBRVRINUtLdVZnM0lmMDNQK29tOHc4cG9JQVF5eGQ4ZGg1dlFnNTFOK3dT?=
 =?utf-8?B?eExQRnVKNHR4eDM0aHdMNWVzeHV6U3VJOHNheGg4alh1QjhTOGJiVVgwd3Bk?=
 =?utf-8?B?cjgzUHE3bCsxS2JnMitRQWVMNTFMQ3kyZnVxMjdOYXlzb0ZnQ1N6WGFQTnlj?=
 =?utf-8?B?RUVRbkVlNUt6TGlYSmNiR2diRGdvQ1o0ZnN6b2drdEwrZCtPQ2Z3bHlzNysy?=
 =?utf-8?B?RWVqUVlrNnY0Sy9RVmYwbUQvRE5qcjNwTm9oRWZuU2JhSzVQUEE4aWVSWW5s?=
 =?utf-8?B?bkRDc1NOTmRlMjBuUVFISnYrSW1QSWtQYitXbXVOcFhVTmhCaUJYQTlvbkJ6?=
 =?utf-8?B?aFlCRUZHd1c3WGcwY255d2p2MGhLV2l0dm5nY2JWTXJ4NytCcHBmV1psMWVt?=
 =?utf-8?B?eERoWEhmbDQwakk5TE1PQkZONnh6OElPSWE5cWZoZTEvQTRrTSsxaC8rL3RL?=
 =?utf-8?B?cERCZEY3em1XeFIxRzI4OC9UVC9jUVo4ZllFZ2tQcUVVUEdZVW03R0dFZndr?=
 =?utf-8?B?UlJoYVdLSitTdWwzMXhkdkhqM2tQK2VUU2x0UzVBbGdLOVBtaEJ6eHdYWkRW?=
 =?utf-8?B?MlRVYTRlZDJCVVJ0RlJqbC9ta3hlVDNGRUxiYk9aOVdlU3VWUkFNUTFvaWxP?=
 =?utf-8?B?dEkwTnlGaklzeHRTcXF5QXFPWVgxSWlUeGVhNFc4UEMvQUVreGhnQW4zdkd4?=
 =?utf-8?B?dS9FbGZSdkx4T1Mvdk9TZXBuUlc2MDB1QXNPWDh5VWVPWFNUUmpRUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e3676e3-10b9-4864-433d-08df60f387fe
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:51:58.5397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pimCU8/IqNgESObQfohZdU1gnZpVs+7mOHgqZij9w8BMuaYhVuGPe7LC93YxCgq+FjsCHMGJby3zXFgBct8wdw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7490
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 12:52:10 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25488

On 23.12.26 08:33, Sercan Sari wrote:
> The TPM dictionary-attack (DA) lockout counter increments on unclean
> shutdowns and failed unlock attempts, and eventually locks the TPM.
> Its trajectory cannot be observed from the running system without
> querying the TPM again.
> 
> After each unlock attempt, when the lockout counter is non-zero, emit
> the DA counters (lockoutCounter, maxAuthFail, lockoutInterval,
> inLockout) as a single 'tpm-da:' key=value line to /dev/kmsg, so a
> rootfs service can track them via journald without touching the TPM.
> The metric is emitted on both the success and the failure path, so a
> lockout is still reported before the hook panics.
> 
> Signed-off-by: Sercan Sari <sari.sercan@siemens.com>
> ---
> Changes since v2:
> - Bump the initramfs-crypt-hook recipe version.
> - Unroll the one-line case statements in tpm2_report_da_metric.
> 
>  .../files/encrypt_partition.clevis.script     |  2 ++
>  .../files/encrypt_partition.systemd.script    |  2 ++
>  .../initramfs-crypt-hook/files/tpm2_functions | 27 +++++++++++++++++++
>  .../files/tpm2_functions.buster               |  5 ++++
>  ...k_0.12.bb => initramfs-crypt-hook_0.13.bb} |  0
>  5 files changed, 36 insertions(+)
>  rename recipes-initramfs/initramfs-crypt-hook/{initramfs-crypt-hook_0.12.bb => initramfs-crypt-hook_0.13.bb} (100%)
> 
> diff --git a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
> index ceeacd1..e473dfb 100644
> --- a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
> +++ b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.clevis.script
> @@ -16,8 +16,10 @@ open_tpm2_partition() {
>  	tpm_device="$3"
>  	if ! TPM2TOOLS_TCTI="device:$tpm_device" usr/bin/clevis luks unlock -n "$crypt_mount_name" \
>  		 -d "$partition_device"; then
> +		tpm2_report_da_metric
>  		panic "Can't decrypt '$partition_device' !"
>  	fi
> +	tpm2_report_da_metric
>  }
>  
>  enroll_tpm2_token() {
> diff --git a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
> index 94346a8..40eeb4d 100644
> --- a/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
> +++ b/recipes-initramfs/initramfs-crypt-hook/files/encrypt_partition.systemd.script
> @@ -15,8 +15,10 @@ open_tpm2_partition() {
>  	tpm_device="$3"
>  	if ! /usr/lib/systemd/systemd-cryptsetup attach "$crypt_mount_name" \
>  		 "$partition_device" - tpm2-device="$tpm_device"; then
> +		tpm2_report_da_metric
>  		panic "Can't decrypt '$partition_device' !"
>  	fi
> +	tpm2_report_da_metric
>  }
>  
>  enroll_tpm2_token() {
> diff --git a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
> index 1c6bbff..05cc53a 100644
> --- a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
> +++ b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions
> @@ -65,3 +65,30 @@ tpm2_key_get() {
>  tpm2_key_del() {
>  	tpm2_evictcontrol -C o -c "$TPM2_HANDLE"
>  }
> +
> +# Extract a TPM2_PT_<name> property value from the capability dump in $2
> +tpm2_da_prop() {
> +	echo "$2" | awk -v k="TPM2_PT_$1:" '
> +		$1 == k { if (NF > 1) { print $NF; exit } f = 1; next }
> +		f && /0x/ { print $NF; exit }'
> +}
> +
> +# Emit the DA counters to the kernel log when the lockout counter is non-zero, once per TPM device.
> +tpm2_report_da_metric() {
> +	case " $tpm2_da_reported " in
> +	*" $tpm_device "*)
> +		return ;;
> +	esac
> +	da="$(tpm2_getcap -T "device:${tpm_device}" properties-variable 2>/dev/null)"
> +	da_counter="$(tpm2_da_prop LOCKOUT_COUNTER "$da")"
> +	case "$da_counter" in
> +	""|0x0|0)
> +		return ;;
> +	esac
> +	tpm2_da_reported="$tpm2_da_reported $tpm_device"
> +	da_maxfail="$(tpm2_da_prop MAX_AUTH_FAIL "$da")"
> +	da_interval="$(tpm2_da_prop LOCKOUT_INTERVAL "$da")"
> +	da_inlockout="$(echo "$da" | sed -n 's/.*inLockout:[[:space:]]*\([0-9]\).*/\1/p')"
> +	echo "tpm-da: counter=${da_counter} maxfail=${da_maxfail:-?} interval=${da_interval:-?} inlockout=${da_inlockout:-?}" \
> +		> /dev/kmsg 2>/dev/null || true
> +}
> diff --git a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
> index 453ba97..09338ef 100644
> --- a/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
> +++ b/recipes-initramfs/initramfs-crypt-hook/files/tpm2_functions.buster
> @@ -22,3 +22,8 @@ tpm2_key_get() {
>  
>  tpm2_key_del() {
>  }
> +
> +# tpm2_getcap is not in the buster initramfs, so no DA metric is emitted.
> +tpm2_report_da_metric() {
> +	:
> +}
> diff --git a/recipes-initramfs/initramfs-crypt-hook/initramfs-crypt-hook_0.12.bb b/recipes-initramfs/initramfs-crypt-hook/initramfs-crypt-hook_0.13.bb
> similarity index 100%
> rename from recipes-initramfs/initramfs-crypt-hook/initramfs-crypt-hook_0.12.bb
> rename to recipes-initramfs/initramfs-crypt-hook/initramfs-crypt-hook_0.13.bb

Thanks, applied locally so that it will be there right after 1.14.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
