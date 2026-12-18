Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5653.1797577157023546779
 for <cip-dev@lists.cip-project.org>;
 Thu, 17 Dec 2026 22:59:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=uD6VDpeS;
 spf=pass (domain: siemens.com, ip: 52.101.83.70, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gDiSWALBsQYMAkeQjI0n3byJH+9kJZCdANRZjkoRTSgRQFvuhfovLAm0sNvjhSdRL0UAn1TqxD2iU+tsk750jZknMIwHkB+VtFlF8U9iuuCoquo+N+KrF1Ecerj2QWjQsILP7n8iBFVWGRtYvHKp7Rkr+S4KdN1+6B8Q1yKDSX9ZpqyT9sbEr8yZFvqP4V2AExxaU/c5k2BU9Mu2ZQROuLXGQk7wJ6gfH81QXHI/aZ/Nf1Z55iow0Ji4KKpzoRAGeCQd39lZRg+u8PYohT6kLus9F5iO2HhyV9ziTYroFJlKdD5GaTI+27rx2gxqYMsRfjMxRMIkoka07Lc6bfnDtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QTEY7Az5HGdIP72tDPU7WfIiC9pyKXeVXLY9cOJ9te4=;
 b=b7WvQpMQKTyKKnUst9k7fDFr1VSbhUx/e8C/aKygAh/lOHhCXYvVNXNgUvIZn8qcnQwe6DbHCOzlnZzP0AFxL1488DpeXlJCfgq8gPFvCs46iYRDpPIJ1gk3U4cQSBIWVL2uraearovlHWOSWTj5VGIpid5C7rUTvB0mqUBzOuBYc0CGCqlK8dU6OfF5fDTcnT3tVESlI69EyBr5qgYTCxnFSo3wP2RAg6aHNF77jV13RAcWf0bJeejUy8N9ARGaJmq1zSdtEsacQpZea176yC8/aE7d3ObO+Rq04gZPEd8gCiyyBWzxYjxcccQtpogNqrmTJv403XguLGhTIUHOOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QTEY7Az5HGdIP72tDPU7WfIiC9pyKXeVXLY9cOJ9te4=;
 b=uD6VDpeS/GwYr6/tYzuYc8G+eauw+kvfLzncrWQJCt1B7rCBGIxkiqhHy+BFOqm6ndqseYc8SZt5aQdR4CcWqzSCHhko4MkeywJJa4Rotbwa1X+/31+tP5RP+TsmalOOPSsX2WCOMS8KQuRClKJg21vo1OWwWq/QVbqYpabnx3KnXHfMhuSTw266XTw7JoO7IRz5S+t26pqzTRYpRaIF64gRzRFr7M8BI4O4uFNZqqO/YcSwvNcXqjDYkCSwy7cOHMf59uLz30C77jyEj4IKWbQLsi/e72g6kysu3QDWrvIZEMT96OoBUyu6MdAv1pbQOffCJ5hZTaZVPBQQu4SRFw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA1PR10MB8585.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 18 Dec 2026 06:59:12 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 06:59:12 +0000
Message-ID: <6241618a-550c-4241-8c7a-eb714b0a1f18@siemens.com>
Date: Fri, 18 Dec 2026 07:59:11 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: [ANNOUNCE] isar-cip-core v1.14-rc1
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM9P195CA0016.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:21f::21) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA1PR10MB8585:EE_
X-MS-PublicTrafficType: Email
client-request-id: 706dcd81-c299-4235-8a32-c6abf0d95404
request-id: d83bd79c-9b48-40d7-d757-08df5cd46bf0
X-MS-Office365-Filtering-Correlation-Id: d83bd79c-9b48-40d7-d757-08df5cd46bf0
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|55112099003|10067099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: oxEIV4EBEFedWkbPmdpnOrwF/JHuOrVy2FYLM/wYg84ctnpGBE5w+pMez4foSmN9ewzcq7LpDYpgZbkxBKemycz1jLCsoOXUWEMj+Fd/mGJuzkkSHqhmYb1TrPS/UIcdD+NDBwrPfJGQshyoAHJruAmGoUsAqVU6tl+0wheJVePFxa2a2p9ltCB/bMcOW4G5XOrB+eSEVhlZaQCitC2XDFcYWprzALQf8psIyzEJMVdu/8zvMtOyIWogo/tQRHnzy4kdAchIubbYua8Jw311cgDBkGMtgECyKwNq4UVkC8TSGlChXOoI8thgSL2iVlD8HLAylwNjdksUlAQkPpGqluWSOV8uij0kN0L8+NW4kXiFiuXf1C6l3C1cRNNVtwdI0OaTrbOf6jrhOXIont/7CROImsWGkoET5CBeFplNdFHn0t9odJy9y2CvkshCqQ2XAc7tAgnxiwAX6ncslWhEH8U2QdvKH4RivDG7DBMo/9fK4zKfC28B47t6RIpo87wqYYzO78lXcgy2mxJsoXX6H0ZqFohHhh4zYwRDOuICLEdDSrd+RhGu7EXXP2k+k2E6iHulqL8RmDf4D+bRK3lfejKdB2rb66kGr5qlUxPijmmqclJlYl4XP05Vv2gscLfG
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(55112099003)(10067099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R2hiSWRhOFZqdTFpWTR4Nk91bk9IK3FTRk90RThLbzlhNXMwamNyUmNYRk1T?=
 =?utf-8?B?R2JxVFZvWHg3aGo5emRYUEdoSVRJa0J2OWpKYS84UHlHeGVvdVRJL0MzT3JO?=
 =?utf-8?B?alEveXpVZWFhdlFOWDNXZUxnL0Znc29Pa092Z05PWGVzSHJ2dFhZcTV4bGVE?=
 =?utf-8?B?T2Q0L2hkRGVDM2RVSEFmczF3d3d3L1hNaHhvdlFyR2hvUGlzVzZHVTZsZHcr?=
 =?utf-8?B?RW1RT0xZVnhXamUyZmVCSlYwWDJ2ZzFHTUF0UGZ3UUpRbFNHREE0N3RwdmNM?=
 =?utf-8?B?TkdER3RTZDdETHVvVUhhMlA4dmx3SGVIUS9MYjNXU0Z2T2xiTmtNdm1CRDFD?=
 =?utf-8?B?ait6R2ZCSEl2TjNsdk1qM2g4NXF5REJNaVBHRENIOHBrYk5ESmhpRVZlZHFL?=
 =?utf-8?B?TjMrVWxtTll5VHhvaGRsZkdaMHUvVE92MkhMdm5RU2gwbXczZ0loRzQ4YVU3?=
 =?utf-8?B?dEg1aU5FbHg2SmpRYlZ2REFqQ1FsU093NmJidTUrQmdnbFdnYWNpaTkyR2g3?=
 =?utf-8?B?cEgvdExEc3d5Nng1UHpML1VSc0YyMlFEQzdGNm4yanduNUw2Q1RaazFRSGxI?=
 =?utf-8?B?NHRrd1l2ZjJWKzJ6cVZ2SHFyRE9SSXV0UnF0WkhpUXArcnQ2ZTZaN1BVRzk5?=
 =?utf-8?B?d204MVAxVmd0b2JIV0YzWXlORERQVmdxSzRKdTFoV0J1YnQ3Slg4NVJuaGh5?=
 =?utf-8?B?MDRIeGdQYnZQRzNPT3ZXWit2OGY2UU91Z29GT0NJUnNvWnZGNm54R3lFSDRl?=
 =?utf-8?B?MWExMVRtTzVHZ2ZKZUNZeGx0SURxcFNxZkxwdC9mdTYzTzZjYjk1K1BLeFZa?=
 =?utf-8?B?bWl1MHB2TzBkK2VBb1R3Tmt1U1ZtSzIydkZqMmw3cGxLakl2ckhTNmlETWhu?=
 =?utf-8?B?U3NVM2tXeU9rWklHODBsYVBWVlZjbXIyL0hBZnpWY0MzeDR6OFp3d1U4dmJu?=
 =?utf-8?B?QVdCTDJRM0hiVityQjlyMG1KbGV3ZVFJOXkrTXlXYnl2MTVKb2lybE1MYzNh?=
 =?utf-8?B?SUQ5bC95Y3BiWmlpYnhXdGJJQTlXTSszTGZWZFFUYy9xZVhyRzN0citlQmpH?=
 =?utf-8?B?TjZHRks2aW5JOTg4UTVEZDNYV3F3dmpLRG5sVUdGdFhZeGtZald2a2hwVGl5?=
 =?utf-8?B?aEl3SThPSWRBZTZ0aFNGT0NkY2dGUmsyWFdOb0hOaDArVW5ZUGhqaVI1aVM4?=
 =?utf-8?B?clJCbGozWGJrN2dYbDk1bUdHUkxxUXlmNVBpTFd4QXVHR245ckhRSWptcHFt?=
 =?utf-8?B?SVRibW44anE2NkpTUmFvWXJQcGsvcjJNaHZBS3RjNEZjMThPUEQ0WGx3MzhL?=
 =?utf-8?B?RndLNkVJVGpRaFRjNXYvU2pvMjdrNno1OHV6cWwrdk1PWExyQTBmWEtWUUlE?=
 =?utf-8?B?ZTF1a2JpOU1aK3lETkNnMmVSUkhnY1ViZm11Rk1aS2lMeldIVmt4Z3lnc1Z6?=
 =?utf-8?B?cHI2WHNpMUpxVVMrVnhMYlR3WDdjaW55Y2F1a2Npa2dEMS9SclJRTHNzd2hN?=
 =?utf-8?B?SjRYckhDN1FYVVF6YXY4QWhxVXhJNmc3NXJxQW9leVdSMElxRm8rblVMdVN3?=
 =?utf-8?B?M3pDVjZnTExkNm5kSzFYd3pNcUpZbW0wOFNKRVY3ZytWTG5yT1Q5SExmU1VB?=
 =?utf-8?B?TFBaL2Y5dkQvSE96Rm9PZGtidVF6a3hBSEt4TW8rRTNrakRnTFZzNi8wSnF2?=
 =?utf-8?B?b3BRdzA2aUd4STVYQmprb2FXY1JLUFY3L0dLOVpnRWNwSytaSWx5Qk1lK0dx?=
 =?utf-8?B?MHZxTk1ERFpwL25JaEErdU5WazZ1NEdKeWo1d3dmdmIwRUIrQ3VQL0FBYXNE?=
 =?utf-8?B?NEdLZ2U5YzFEbllIVEZYbENndE9ob29TQlRITmE2b0d2Q21zNkljTWF0YlBN?=
 =?utf-8?B?OUlJaXpBR1drN3NtUzhrTUJraUxkUUZpdjJLM2R6K0FQbmJJaWRlakpGczFP?=
 =?utf-8?B?a2VGU3QyN1ZNUlZZWENXWk80dnltS1h1YkdycG1KQ0lGeEpZRy9aeWJySHQv?=
 =?utf-8?B?a1BwMDhOMVl2NVZpWkgvYVpVN3NjZktwUWE2SDB4UjZ1eUI1RjAzS0dNbUN6?=
 =?utf-8?B?ZlFRSXVWck1mczh1SG1NVGhKU1RCOXMyaTdwTlh2dm5oRjVmQVBTQmFHZWc5?=
 =?utf-8?B?YlM3TEg3QytLNVF2emZMMWkwTmxhc3VTK2p0RmhadEdobG9MNWdKeDVHc3lK?=
 =?utf-8?B?T3diRE1OUUtpMzdkM0ZXM2JWKzNsckNLT1R6Q2NVTzBzaHBVS3Y2aDFCc05G?=
 =?utf-8?B?UCtpY3FGMDhhQ3ZRVGdCME9hWG1VS0djQVJ6Tlk5ZnZ6OUlSMlRCb3FzdUFk?=
 =?utf-8?B?TldhYkRRNjB4YUhpN2Jud3c5aE9jdlNUUnRnVDZZQlROQmlKN3pGZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d83bd79c-9b48-40d7-d757-08df5cd46bf0
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:59:12.4332
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n2JQTAjr0OjKr6wvVcWeD5C9ti/6aA/rEJXeeseLykeDPpecSWkXsOLkJnzD/Nr6WNx9FwWtQf5tbAdr96i8PQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8585
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 18 Dec 2026 06:59:20 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25438

Hi all,

v1.14-rc1 has just been tagged and is ready for final testing.

https://gitlab.com/cip-project/cip-core/isar-cip-core/-/archive/v1.14-rc1/isar-cip-core-v1.14-rc1.tar.bz2
https://gitlab.com/cip-project/cip-core/isar-cip-core/-/commits/v1.14-rc1?ref_type=tags

This was later than planned, but I still hope we can get the final 1.14 
out this year, otherwise very early next year. Please try the -rc1 and 
then enjoy holidays!

Jan

-- 
Siemens AG, Technology
Linux Expert Center
